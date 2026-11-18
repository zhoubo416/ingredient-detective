import { describe, expect, it } from 'vitest'
import { pickModel } from './llm-model'

describe('pickModel', () => {
  it('未配置时用 provider 默认模型', () => {
    expect(pickModel('', 'deepseek')).toBe('deepseek-v4-flash')
    expect(pickModel('', 'qwen')).toBe('qwen-plus')
    expect(pickModel('   ', 'qwen')).toBe('qwen-plus')
  })

  it('模型属于当前 provider 时原样使用', () => {
    expect(pickModel('deepseek-chat', 'deepseek')).toBe('deepseek-chat')
    expect(pickModel('qwen-max', 'qwen')).toBe('qwen-max')
  })

  // LLM_MODEL 是单个配置项，切 provider 时很容易忘记一起改，
  // 直接发出去会得到「模型不存在」，所以这里回退到默认模型。
  it('模型属于另一个 provider 时回退到默认模型', () => {
    expect(pickModel('deepseek-v4-flash', 'qwen')).toBe('qwen-plus')
    expect(pickModel('qwen-plus', 'deepseek')).toBe('deepseek-v4-flash')
  })

  it('无法判断归属的自定义模型名保持原样', () => {
    expect(pickModel('my-finetune-v1', 'qwen')).toBe('my-finetune-v1')
    expect(pickModel('my-finetune-v1', 'deepseek')).toBe('my-finetune-v1')
  })
})
