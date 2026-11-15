import { describe, expect, it } from 'vitest'
import { matchAdditive } from './additives'

describe('matchAdditive', () => {
  it('matches a Chinese additive name', () => {
    expect(matchAdditive('苯甲酸钠')?.id).toBe('sodium-benzoate')
  })

  it('matches an E number', () => {
    expect(matchAdditive('E211')?.id).toBe('sodium-benzoate')
    expect(matchAdditive('e 102')?.id).toBe('tartrazine')
  })

  it('matches English aliases case-insensitively', () => {
    expect(matchAdditive('Sodium Benzoate')?.id).toBe('sodium-benzoate')
    expect(matchAdditive('MSG')?.id).toBe('msg')
  })

  it('strips parentheses and spaces', () => {
    expect(matchAdditive('苯甲酸钠（防腐剂）')?.id).toBe('sodium-benzoate')
    expect(matchAdditive(' 柠 檬 黄 ')?.id).toBe('tartrazine')
  })

  it('does not confuse sorbitol with sorbic acid', () => {
    expect(matchAdditive('山梨糖醇')?.id).toBe('sorbitol')
    expect(matchAdditive('山梨酸钾')?.id).toBe('potassium-sorbate')
    expect(matchAdditive('山梨酸')?.id).toBe('sorbic-acid')
  })

  it('returns null for natural ingredients and unknowns', () => {
    expect(matchAdditive('小麦粉')).toBeNull()
    expect(matchAdditive('白砂糖')).toBeNull()
    expect(matchAdditive('某种未知配料')).toBeNull()
    expect(matchAdditive('')).toBeNull()
  })

  it('assigns high risk to nitrites and synthetic colors', () => {
    expect(matchAdditive('亚硝酸钠')?.risk).toBe('high')
    expect(matchAdditive('柠檬黄')?.risk).toBe('high')
    expect(matchAdditive('二氧化钛')?.risk).toBe('high')
  })
})
