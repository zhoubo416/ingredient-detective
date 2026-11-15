/**
 * 高频食品添加剂静态规则表。
 *
 * 目的：让「是否添加剂 / 风险等级 / 依据」可复现，避免完全依赖模型记忆。
 * 这不是产品库，也不需要持续维护——只在发现明显错误时补充条目。
 *
 * 匹配策略：名称去空格与括号后精确匹配，或匹配 E 编号。不做模糊包含匹配，
 * 避免「山梨糖醇」误命中「山梨酸」这类问题。
 */

export type AdditiveCategory =
  | 'preservative'
  | 'color'
  | 'sweetener'
  | 'flavor'
  | 'thickener'
  | 'emulsifier'
  | 'antioxidant'
  | 'acidity'
  | 'phosphate'
  | 'sulfite'
  | 'fortifier'
  | 'other'

export interface AdditiveRule {
  id: string
  names: string[]
  eNumber?: string
  category: AdditiveCategory
  risk: 'high' | 'caution' | 'safe'
  note: string
}

export const ADDITIVE_BASIS = 'GB 2760-2024'

const RULES: AdditiveRule[] = [
  // ---------- 防腐剂 ----------
  {
    id: 'sodium-benzoate',
    names: ['苯甲酸钠', '安息香酸钠', 'sodium benzoate'],
    eNumber: 'E211',
    category: 'preservative',
    risk: 'caution',
    note: '常见防腐剂，部分人群可能过敏；长期大量摄入需注意'
  },
  {
    id: 'benzoic-acid',
    names: ['苯甲酸', 'benzoic acid'],
    eNumber: 'E210',
    category: 'preservative',
    risk: 'caution',
    note: '常见防腐剂，敏感人群可能出现不适'
  },
  {
    id: 'potassium-sorbate',
    names: ['山梨酸钾', 'potassium sorbate'],
    eNumber: 'E202',
    category: 'preservative',
    risk: 'caution',
    note: '常用防腐剂，常规用量安全性较好，长期大量摄入需注意'
  },
  {
    id: 'sorbic-acid',
    names: ['山梨酸', 'sorbic acid'],
    eNumber: 'E200',
    category: 'preservative',
    risk: 'caution',
    note: '常用防腐剂，常规用量安全性较好'
  },
  {
    id: 'sodium-dehydroacetate',
    names: ['脱氢乙酸钠', '脱氢醋酸钠', 'sodium dehydroacetate'],
    eNumber: 'E266',
    category: 'preservative',
    risk: 'caution',
    note: '防腐剂，GB 2760-2024 已收窄允许使用的食品类别'
  },
  {
    id: 'calcium-propionate',
    names: ['丙酸钙', 'calcium propionate'],
    eNumber: 'E282',
    category: 'preservative',
    risk: 'caution',
    note: '面包常用防霉剂，常规用量安全性较好'
  },
  {
    id: 'sodium-propionate',
    names: ['丙酸钠', 'sodium propionate'],
    eNumber: 'E281',
    category: 'preservative',
    risk: 'caution',
    note: '防霉剂，常规用量安全性较好'
  },
  {
    id: 'sodium-nitrite',
    names: ['亚硝酸钠', '亚硝酸盐', 'sodium nitrite'],
    eNumber: 'E250',
    category: 'preservative',
    risk: 'high',
    note: '腌腊肉制品发色剂，过量或高温烹调可能生成亚硝胺'
  },
  {
    id: 'potassium-nitrite',
    names: ['亚硝酸钾', 'potassium nitrite'],
    eNumber: 'E249',
    category: 'preservative',
    risk: 'high',
    note: '腌腊肉制品发色剂，需严格控制用量'
  },
  {
    id: 'sodium-nitrate',
    names: ['硝酸钠', 'sodium nitrate'],
    eNumber: 'E251',
    category: 'preservative',
    risk: 'caution',
    note: '腌腊肉制品发色助剂，可在体内转化为亚硝酸盐'
  },
  {
    id: 'potassium-nitrate',
    names: ['硝酸钾', 'potassium nitrate'],
    eNumber: 'E252',
    category: 'preservative',
    risk: 'caution',
    note: '腌腊肉制品发色助剂，可在体内转化为亚硝酸盐'
  },
  {
    id: 'natamycin',
    names: ['纳他霉素', 'natamycin'],
    eNumber: 'E235',
    category: 'preservative',
    risk: 'caution',
    note: '表面防霉剂，仅允许用于部分食品类别'
  },
  {
    id: 'sodium-diacetate',
    names: ['双乙酸钠', '二醋酸钠', 'sodium diacetate'],
    eNumber: 'E262',
    category: 'preservative',
    risk: 'caution',
    note: '防腐剂，常规用量安全性较好'
  },
  {
    id: 'nisin',
    names: ['乳酸链球菌素', '乳链菌肽', 'nisin'],
    eNumber: 'E234',
    category: 'preservative',
    risk: 'safe',
    note: '天然来源抗菌肽，安全性较明确'
  },

  // ---------- 着色剂 ----------
  {
    id: 'tartrazine',
    names: ['柠檬黄', '酒石黄', 'tartrazine'],
    eNumber: 'E102',
    category: 'color',
    risk: 'high',
    note: '合成色素，部分人群（尤其儿童）可能出现注意力或过敏反应'
  },
  {
    id: 'sunset-yellow',
    names: ['日落黄', 'sunset yellow'],
    eNumber: 'E110',
    category: 'color',
    risk: 'high',
    note: '合成色素，敏感人群可能出现过敏反应'
  },
  {
    id: 'ponceau-4r',
    names: ['胭脂红', '丽春红4R', 'ponceau 4r'],
    eNumber: 'E124',
    category: 'color',
    risk: 'high',
    note: '合成色素，敏感人群可能出现过敏反应'
  },
  {
    id: 'allura-red',
    names: ['诱惑红', 'allura red'],
    eNumber: 'E129',
    category: 'color',
    risk: 'high',
    note: '合成色素，部分人群可能出现过敏或行为反应'
  },
  {
    id: 'brilliant-blue',
    names: ['亮蓝', 'brilliant blue'],
    eNumber: 'E133',
    category: 'color',
    risk: 'high',
    note: '合成色素，敏感人群可能出现过敏反应'
  },
  {
    id: 'indigotine',
    names: ['靛蓝', '靛蓝二磺酸钠', 'indigotine'],
    eNumber: 'E132',
    category: 'color',
    risk: 'caution',
    note: '合成色素，敏感人群需注意'
  },
  {
    id: 'titanium-dioxide',
    names: ['二氧化钛', '钛白粉', 'titanium dioxide'],
    eNumber: 'E171',
    category: 'color',
    risk: 'high',
    note: '白色着色剂，欧盟已不再批准其作为食品添加剂使用'
  },
  {
    id: 'caramel-color',
    names: ['焦糖色', '焦糖色素', 'caramel color'],
    eNumber: 'E150',
    category: 'color',
    risk: 'caution',
    note: '着色剂，部分工艺产品含副产物，长期大量摄入需注意'
  },
  {
    id: 'monascus-red',
    names: ['红曲红', '红曲米', 'monascus red'],
    category: 'color',
    risk: 'safe',
    note: '天然来源着色剂，常规用量安全性较好'
  },
  {
    id: 'beet-red',
    names: ['甜菜红', 'beet red'],
    eNumber: 'E162',
    category: 'color',
    risk: 'safe',
    note: '天然来源着色剂'
  },
  {
    id: 'beta-carotene',
    names: ['β-胡萝卜素', '胡萝卜素', 'beta-carotene'],
    eNumber: 'E160a',
    category: 'color',
    risk: 'safe',
    note: '天然来源着色剂，同时是维生素A前体'
  },
  {
    id: 'paprika-red',
    names: ['辣椒红', '辣椒红色素', 'paprika extract'],
    eNumber: 'E160c',
    category: 'color',
    risk: 'safe',
    note: '天然来源着色剂'
  },
  {
    id: 'lycopene',
    names: ['番茄红素', 'lycopene'],
    eNumber: 'E160d',
    category: 'color',
    risk: 'safe',
    note: '天然来源着色剂'
  },

  // ---------- 甜味剂 ----------
  {
    id: 'aspartame',
    names: ['阿斯巴甜', '天冬酰苯丙氨酸甲酯', 'aspartame'],
    eNumber: 'E951',
    category: 'sweetener',
    risk: 'caution',
    note: '人工甜味剂，苯丙酮尿症人群需避免；长期大量摄入仍有争议'
  },
  {
    id: 'acesulfame-k',
    names: ['安赛蜜', '乙酰磺胺酸钾', 'acesulfame k', 'acesulfame potassium'],
    eNumber: 'E950',
    category: 'sweetener',
    risk: 'caution',
    note: '人工甜味剂，常规用量安全性较好，长期大量摄入需注意'
  },
  {
    id: 'sucralose',
    names: ['三氯蔗糖', '蔗糖素', 'sucralose'],
    eNumber: 'E955',
    category: 'sweetener',
    risk: 'caution',
    note: '人工甜味剂，高温下可能产生副产物'
  },
  {
    id: 'cyclamate',
    names: ['甜蜜素', '环己基氨基磺酸钠', 'cyclamate'],
    eNumber: 'E952',
    category: 'sweetener',
    risk: 'caution',
    note: '人工甜味剂，部分国家限制使用'
  },
  {
    id: 'saccharin',
    names: ['糖精钠', '糖精', 'saccharin'],
    eNumber: 'E954',
    category: 'sweetener',
    risk: 'high',
    note: '早期人工甜味剂，长期大量摄入存在争议'
  },
  {
    id: 'neotame',
    names: ['纽甜', 'neotame'],
    eNumber: 'E961',
    category: 'sweetener',
    risk: 'caution',
    note: '人工甜味剂，常规用量安全性较好'
  },
  {
    id: 'steviol-glycosides',
    names: ['甜菊糖苷', '甜菊糖', 'steviol glycosides'],
    eNumber: 'E960',
    category: 'sweetener',
    risk: 'safe',
    note: '天然来源甜味剂，安全性较明确'
  },
  {
    id: 'monk-fruit',
    names: ['罗汉果甜苷', '罗汉果提取物', 'monk fruit extract'],
    category: 'sweetener',
    risk: 'safe',
    note: '天然来源甜味剂'
  },
  {
    id: 'erythritol',
    names: ['赤藓糖醇', 'erythritol'],
    eNumber: 'E968',
    category: 'sweetener',
    risk: 'safe',
    note: '糖醇类甜味剂，过量可能引起肠胃不适'
  },
  {
    id: 'xylitol',
    names: ['木糖醇', 'xylitol'],
    eNumber: 'E967',
    category: 'sweetener',
    risk: 'safe',
    note: '糖醇类甜味剂，过量可能引起肠胃不适'
  },
  {
    id: 'sorbitol',
    names: ['山梨糖醇', '山梨醇', 'sorbitol'],
    eNumber: 'E420',
    category: 'sweetener',
    risk: 'safe',
    note: '糖醇类甜味剂，过量可能引起肠胃不适'
  },
  {
    id: 'maltitol',
    names: ['麦芽糖醇', 'maltitol'],
    eNumber: 'E965',
    category: 'sweetener',
    risk: 'safe',
    note: '糖醇类甜味剂，过量可能引起肠胃不适'
  },

  // ---------- 香精 ----------
  {
    id: 'flavoring',
    names: ['食用香精', '食用香料', '香精', '香料', 'food flavoring', 'flavoring'],
    category: 'flavor',
    risk: 'caution',
    note: '复合香精的具体成分通常不公开，难以逐个评估'
  },
  {
    id: 'ethyl-maltol',
    names: ['乙基麦芽酚', 'ethyl maltol'],
    category: 'flavor',
    risk: 'caution',
    note: '增香剂，常规用量安全性较好'
  },
  {
    id: 'vanillin',
    names: ['香兰素', '香草醛', 'vanillin'],
    category: 'flavor',
    risk: 'safe',
    note: '常用香料，安全性较明确'
  },

  // ---------- 增稠剂 / 稳定剂 ----------
  {
    id: 'carrageenan',
    names: ['卡拉胶', '角叉菜胶', 'carrageenan'],
    eNumber: 'E407',
    category: 'thickener',
    risk: 'caution',
    note: '增稠剂，部分人群可能出现肠胃不适，长期大量摄入仍有讨论'
  },
  {
    id: 'xanthan-gum',
    names: ['黄原胶', 'xanthan gum'],
    eNumber: 'E415',
    category: 'thickener',
    risk: 'safe',
    note: '常用增稠剂，安全性较明确'
  },
  {
    id: 'guar-gum',
    names: ['瓜尔胶', '瓜尔豆胶', 'guar gum'],
    eNumber: 'E412',
    category: 'thickener',
    risk: 'safe',
    note: '植物来源增稠剂'
  },
  {
    id: 'cmc',
    names: ['羧甲基纤维素钠', '羧甲基纤维素', 'cmc', 'sodium carboxymethyl cellulose'],
    eNumber: 'E466',
    category: 'thickener',
    risk: 'caution',
    note: '合成增稠剂，长期大量摄入对肠道的影响仍有讨论'
  },
  {
    id: 'sodium-alginate',
    names: ['海藻酸钠', 'sodium alginate'],
    eNumber: 'E401',
    category: 'thickener',
    risk: 'safe',
    note: '海藻来源增稠剂'
  },
  {
    id: 'gelatin',
    names: ['明胶', 'gelatin'],
    category: 'thickener',
    risk: 'safe',
    note: '动物来源胶体，安全性较明确'
  },
  {
    id: 'pectin',
    names: ['果胶', 'pectin'],
    eNumber: 'E440',
    category: 'thickener',
    risk: 'safe',
    note: '水果来源胶体'
  },
  {
    id: 'agar',
    names: ['琼脂', 'agar'],
    eNumber: 'E406',
    category: 'thickener',
    risk: 'safe',
    note: '海藻来源胶体'
  },
  {
    id: 'gellan-gum',
    names: ['结冷胶', 'gellan gum'],
    eNumber: 'E418',
    category: 'thickener',
    risk: 'safe',
    note: '微生物发酵来源胶体'
  },
  {
    id: 'modified-starch',
    names: ['羟丙基二淀粉磷酸酯', '乙酰化二淀粉磷酸酯', '磷酸酯双淀粉', '变性淀粉', 'modified starch'],
    category: 'thickener',
    risk: 'caution',
    note: '改性淀粉，常规用量安全性较好，属于高度加工成分'
  },

  // ---------- 乳化剂 ----------
  {
    id: 'mono-diglycerides',
    names: ['单双甘油脂肪酸酯', '单硬脂酸甘油酯', '甘油脂肪酸酯', 'mono- and diglycerides'],
    eNumber: 'E471',
    category: 'emulsifier',
    risk: 'caution',
    note: '常用乳化剂，属于高度加工成分，长期大量摄入需注意'
  },
  {
    id: 'sucrose-esters',
    names: ['蔗糖脂肪酸酯', 'sucrose esters'],
    eNumber: 'E473',
    category: 'emulsifier',
    risk: 'caution',
    note: '乳化剂，常规用量安全性较好'
  },
  {
    id: 'polysorbate-80',
    names: ['聚山梨酯80', '吐温80', 'polysorbate 80'],
    eNumber: 'E433',
    category: 'emulsifier',
    risk: 'caution',
    note: '合成乳化剂，长期大量摄入对肠道菌群的影响仍有讨论'
  },
  {
    id: 'lecithin',
    names: ['卵磷脂', '大豆卵磷脂', 'lecithin'],
    eNumber: 'E322',
    category: 'emulsifier',
    risk: 'safe',
    note: '天然来源乳化剂，大豆来源需注意过敏原'
  },
  {
    id: 'ssl',
    names: ['硬脂酰乳酸钠', '硬脂酰乳酸钙', 'sodium stearoyl lactylate'],
    eNumber: 'E481',
    category: 'emulsifier',
    risk: 'caution',
    note: '面团改良剂，常规用量安全性较好'
  },

  // ---------- 抗氧化剂 ----------
  {
    id: 'tbhq',
    names: ['特丁基对苯二酚', 'tbhq'],
    eNumber: 'E319',
    category: 'antioxidant',
    risk: 'caution',
    note: '合成抗氧化剂，长期大量摄入需注意'
  },
  {
    id: 'bha',
    names: ['丁基羟基茴香醚', 'bha'],
    eNumber: 'E320',
    category: 'antioxidant',
    risk: 'caution',
    note: '合成抗氧化剂，长期大量摄入需注意'
  },
  {
    id: 'bht',
    names: ['二丁基羟基甲苯', 'bht'],
    eNumber: 'E321',
    category: 'antioxidant',
    risk: 'caution',
    note: '合成抗氧化剂，长期大量摄入需注意'
  },
  {
    id: 'ascorbic-acid',
    names: ['抗坏血酸', '维生素c', 'ascorbic acid'],
    eNumber: 'E300',
    category: 'antioxidant',
    risk: 'safe',
    note: '维生素C，安全性明确'
  },
  {
    id: 'sodium-ascorbate',
    names: ['抗坏血酸钠', 'sodium ascorbate'],
    eNumber: 'E301',
    category: 'antioxidant',
    risk: 'safe',
    note: '维生素C钠盐，安全性明确'
  },
  {
    id: 'tocopherol',
    names: ['维生素e', '生育酚', 'tocopherol'],
    eNumber: 'E307',
    category: 'antioxidant',
    risk: 'safe',
    note: '维生素E，安全性明确'
  },
  {
    id: 'rosemary-extract',
    names: ['迷迭香提取物', 'rosemary extract'],
    category: 'antioxidant',
    risk: 'safe',
    note: '天然来源抗氧化剂'
  },

  // ---------- 亚硫酸盐 ----------
  {
    id: 'sulfur-dioxide',
    names: ['二氧化硫', 'sulfur dioxide'],
    eNumber: 'E220',
    category: 'sulfite',
    risk: 'caution',
    note: '漂白与防腐用亚硫酸盐，哮喘人群可能敏感'
  },
  {
    id: 'sodium-sulfite',
    names: ['亚硫酸钠', 'sodium sulfite'],
    eNumber: 'E221',
    category: 'sulfite',
    risk: 'caution',
    note: '亚硫酸盐，哮喘人群可能敏感'
  },
  {
    id: 'sodium-metabisulfite',
    names: ['焦亚硫酸钠', 'sodium metabisulfite'],
    eNumber: 'E223',
    category: 'sulfite',
    risk: 'caution',
    note: '亚硫酸盐，哮喘人群可能敏感'
  },

  // ---------- 酸度调节剂 ----------
  {
    id: 'citric-acid',
    names: ['柠檬酸', 'citric acid'],
    eNumber: 'E330',
    category: 'acidity',
    risk: 'safe',
    note: '常用酸度调节剂，安全性明确'
  },
  {
    id: 'lactic-acid',
    names: ['乳酸', 'lactic acid'],
    eNumber: 'E270',
    category: 'acidity',
    risk: 'safe',
    note: '常用酸度调节剂，安全性明确'
  },
  {
    id: 'malic-acid',
    names: ['苹果酸', 'malic acid'],
    eNumber: 'E296',
    category: 'acidity',
    risk: 'safe',
    note: '常用酸度调节剂，安全性明确'
  },
  {
    id: 'phosphoric-acid',
    names: ['磷酸', 'phosphoric acid'],
    eNumber: 'E338',
    category: 'acidity',
    risk: 'caution',
    note: '碳酸饮料常用酸度调节剂，长期大量摄入需注意磷摄入'
  },
  {
    id: 'sodium-citrate',
    names: ['柠檬酸钠', 'sodium citrate'],
    eNumber: 'E331',
    category: 'acidity',
    risk: 'safe',
    note: '常用酸度调节剂'
  },
  {
    id: 'sodium-bicarbonate',
    names: ['碳酸氢钠', '小苏打', 'sodium bicarbonate'],
    eNumber: 'E500',
    category: 'acidity',
    risk: 'safe',
    note: '膨松剂，安全性明确'
  },
  {
    id: 'calcium-carbonate',
    names: ['碳酸钙', 'calcium carbonate'],
    eNumber: 'E170',
    category: 'acidity',
    risk: 'safe',
    note: '膨松剂/钙强化剂，安全性明确'
  },
  {
    id: 'glucono-delta-lactone',
    names: ['葡萄糖酸-δ-内酯', '葡萄糖酸内酯', 'glucono delta lactone'],
    eNumber: 'E575',
    category: 'acidity',
    risk: 'safe',
    note: '凝固剂，安全性较明确'
  },

  // ---------- 磷酸盐 ----------
  {
    id: 'sodium-tripolyphosphate',
    names: ['三聚磷酸钠', 'sodium tripolyphosphate'],
    eNumber: 'E451',
    category: 'phosphate',
    risk: 'caution',
    note: '保水剂，长期大量摄入会增加磷负荷，肾病及骨质疏松风险人群需注意'
  },
  {
    id: 'sodium-hexametaphosphate',
    names: ['六偏磷酸钠', 'sodium hexametaphosphate'],
    eNumber: 'E452',
    category: 'phosphate',
    risk: 'caution',
    note: '保水剂，长期大量摄入会增加磷负荷'
  },
  {
    id: 'sodium-pyrophosphate',
    names: ['焦磷酸钠', 'sodium pyrophosphate'],
    eNumber: 'E450',
    category: 'phosphate',
    risk: 'caution',
    note: '保水剂，长期大量摄入会增加磷负荷'
  },
  {
    id: 'disodium-phosphate',
    names: ['磷酸氢二钠', '磷酸二氢钠', 'disodium phosphate'],
    eNumber: 'E339',
    category: 'phosphate',
    risk: 'caution',
    note: '磷酸盐，长期大量摄入需注意磷负荷'
  },

  // ---------- 鲜味剂 ----------
  {
    id: 'msg',
    names: ['谷氨酸钠', '味精', 'monosodium glutamate', 'msg'],
    eNumber: 'E621',
    category: 'flavor',
    risk: 'caution',
    note: '增味剂，常规用量安全性较好；部分人群大量摄入后可能不适'
  },
  {
    id: 'disodium-inosinate',
    names: ['呈味核苷酸二钠', '5’-呈味核苷酸二钠', 'disodium inosinate', 'disodium guanylate'],
    eNumber: 'E635',
    category: 'flavor',
    risk: 'caution',
    note: '增味剂，常与味精复配使用'
  },

  // ---------- 其他 ----------
  {
    id: 'glycerol',
    names: ['甘油', '丙三醇', 'glycerol', 'glycerin'],
    eNumber: 'E422',
    category: 'other',
    risk: 'safe',
    note: '保湿剂，安全性较明确'
  },
  {
    id: 'propylene-glycol',
    names: ['丙二醇', 'propylene glycol'],
    eNumber: 'E1520',
    category: 'other',
    risk: 'safe',
    note: '保湿剂，常规用量安全性较好'
  },
  {
    id: 'polydextrose',
    names: ['聚葡萄糖', 'polydextrose'],
    eNumber: 'E1200',
    category: 'other',
    risk: 'safe',
    note: '膳食纤维，过量可能引起肠胃不适'
  },
  {
    id: 'taurine',
    names: ['牛磺酸', 'taurine'],
    category: 'fortifier',
    risk: 'safe',
    note: '营养强化剂，常规用量安全性较好'
  },
  {
    id: 'carnitine',
    names: ['左旋肉碱', 'l-carnitine'],
    category: 'fortifier',
    risk: 'safe',
    note: '营养强化剂'
  }
]

const NORMALIZE_PATTERN = /[\s\-_·•,，、;；:：\/\\()（）\[\]【】]/g

function normalizeName(input: string) {
  return input
    .toLowerCase()
    .replace(/[（(][^）)]*[）)]/g, '')
    .replace(NORMALIZE_PATTERN, '')
    .replace(/^食品添加剂/, '')
    .replace(/^复配/, '')
    .trim()
}

interface IndexEntry {
  key: string
  rule: AdditiveRule
}

const NAME_INDEX: IndexEntry[] = RULES
  .flatMap(rule => rule.names.map(name => ({ key: normalizeName(name), rule })))
  .filter(entry => entry.key.length > 0)
  .sort((a, b) => b.key.length - a.key.length)

const E_NUMBER_INDEX = new Map<string, AdditiveRule>()
for (const rule of RULES) {
  if (rule.eNumber) {
    E_NUMBER_INDEX.set(rule.eNumber.toLowerCase(), rule)
  }
}

function extractENumber(input: string) {
  const match = input.toLowerCase().match(/\be\s?(\d{3,4})[a-z]?\b/)
  return match ? `e${match[1]}` : null
}

/** 返回命中的规则；未命中返回 null。只做精确/别名/E 编号匹配。 */
export function matchAdditive(name: string): AdditiveRule | null {
  const normalized = normalizeName(name)
  if (!normalized) {
    return null
  }

  for (const entry of NAME_INDEX) {
    if (normalized === entry.key) {
      return entry.rule
    }
  }

  const eNumber = extractENumber(name)
  if (eNumber) {
    return E_NUMBER_INDEX.get(eNumber) ?? null
  }

  return null
}

export function listAdditiveRules(): AdditiveRule[] {
  return [...RULES]
}
