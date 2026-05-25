# 内购订阅配置手册（RevenueCat + App Store）

> 面向零基础，每一步都有截图级别的描述。
> 预计总耗时：首次操作约 2-3 小时（含 Apple 审核等待）。

---

## 快速理解

```
你的App ──拉取套餐──▶ RevenueCat ──同步产品──▶ App Store Connect
你的App ──发起购买──▶ Apple ──确认收据──▶ RevenueCat ──通知你购买成功
```

- **App Store Connect**：Apple 的 App 管理后台，创建产品、查收据要用它
- **RevenueCat**：中间层，帮你处理订阅逻辑，不用自己写服务端验证

---

## 一、App Store Connect 操作

打开 https://appstoreconnect.apple.com 登录。

### 1.1 签协议（必须做）

没有签协议之前，无法创建内购产品。

1. 点底下 **"协议、税务和银行业务"**（Agreements, Tax, and Banking）
2. 你会看到一条 **"Paid Applications"** 的协议行
3. 点右侧的 **Request**（请求）
4. 填写以下内容：
   - **联系人信息**：填你自己的联系方式
   - **银行信息**：
     - 选银行所在国家/地区
     - 填入银行 SWIFT 码、账号等
     - 注意：收款账户和 Apple 开发者账号必须是**同一国家/地区**，否则会被拒
   - **税务信息**：
     - 如果是中国大陆，输入税务编码（个人就是身份证号）
     - 系统会生成对应的税务表让你签
5. 全部提交后状态会变成 **"处理中"**，通常几个小时内生效

> ⚠️ 协议审核没完成也能继续后面的步骤建产品，但产品最终要通过审核才能上线。

### 1.2 生成 App 专用共享密钥

这个密钥是给 RevenueCat 验证 Apple 收据用的。

1. 左侧点 **"App"** → 选择你的 App
2. 左侧点 **"App 信息"**
3. 往下滚动，找到 **"App 专用共享密钥"**（App-Specific Shared Secret）
4. 点 **"生成"**（或者"管理" → 创建新的）
5. 它会生成一串类似 `abcd1234efgh5678ijkl9012mnop3456` 的密码
6. **立刻复制保存**（离开页面就看不到了）

### 1.3 创建订阅产品

1. 在你的 App 页面中，左侧点 **"订阅"**（Subscriptions）
2. 如果没有这个标签，说明**付费协议还没签**（见 1.1）
3. 点左上角 **"+"** 或者 **"创建"**
4. 填写参考名称（对外不可见，只给你自己看的）：
   - 比如：`月度会员`
5. 填写 **产品 ID**（这个必须记牢，RevenueCat 里要一模一样）：
   - 格式：`com.bighead.ingredientdetective.monthly`
   - 不能有空格，不能和任何其他 App 的产品 ID 重复
6. 点 **"创建"**，然后进入产品详情页
7. 点 **"+"** 添加订阅价格：
   - 选择国家/地区
   - 输入价格（比如 ¥15）
   - 可选：添加免费试用期、推介促销优惠等
8. 点 **"存储"**

> 如果需要多个产品（年订阅、终身等），重复以上步骤。

建议创建的产品 ID：

| 类型 | 产品 ID | 价格参考 |
|------|---------|---------|
| 月订阅 | `com.bighead.ingredientdetective.monthly` | ¥15 |
| 年订阅 | `com.bighead.ingredientdetective.yearly` | ¥128 |
| 终身 | `com.bighead.ingredientdetective.lifetime` | ¥298 |

### 1.4 创建沙盒测试账号

真机测试内购需要沙盒账号，不能用你的真实 Apple ID。

1. App Store Connect 左侧点 **"用户和访问"**（Users and Access）
2. 上方标签页选 **"沙箱技术测试员"**（Sandbox Testers）
3. 点 **"+"**
4. 必填：
   - 邮箱：不能是已注册 Apple ID 的邮箱，可以用 `test+1@你的域名.com` 这种
   - 密码：随意设一个密码
   - 安全提示问题和答案：随便选即可
   - 出生日期：注意年龄至少在 13 岁以上
   - 地区：选你要测试价格的地区
5. 点 **"创建"**

---

## 二、RevenueCat 操作

打开 https://app.revenuecat.com 注册并登录。

### 2.1 创建项目

1. 登录后，点 **"+ Create Project"**
2. 填写：
   - **Project Name**：`Ingredient Detective`
   - **Platform**：只勾选 **iOS**（Android 如果有需要后续再加）
3. 点 **"Create Project"**

### 2.2 填入 App Store 共享密钥

1. 进入项目后，左侧点 **⚙️ Project Settings**（齿轮图标）
2. 在 **"App Store Connect Private Shared Secret"** 栏
3. 粘贴你在 1.2 步生成的 App 专用共享密钥
4. 点 **"Save Changes"**

### 2.3 创建 Entitlement（权益）

Entitlement 是用来标记用户"有没有 Pro 权限"的东西。代码里检查的就是这个。

1. 左侧点 **"Entitlements"** → 点 **"+ New"**
2. 填写：
   - **Name**（代码读取用）：填 `premium`
   - **ID**（自动生成）：默认也是 `premium`
   - **Display Name**（用户在 App 里看到的）：`配料侦探 Pro 会员`
3. 点 **"Create"**

### 2.4 创建 Product（产品映射）

把 App Store Connect 的产品关联进 RevenueCat。

1. 左侧点 **"Products"** → 点 **"+ New"**
2. 选择 **"App Store"** 类型
3. 填写：
   - **Name**：`月订阅`
   - **App Store Product ID**：填 1.3 在产品创建的产品 ID，**一个字都不能错**
     - 例如：`com.bighead.ingredientdetective.monthly`
4. 点 **"Create"**
5. 重复以上步骤，创建年订阅和终身产品

每个产品创建完成后，RevenueCat 会自动从 App Store Connect 拉取价格、描述等信息。如果价格显示为空，说明：
- 产品 ID 不一致
- 产品还在 Apple 审核中

### 2.5 创建 Offering（套餐组合）

Offering 就是用户看到的"套餐列表"。代码里用 `offerings.current` 获取，它读的就是名为 `default` 的 Offering。

1. 左侧点 **"Offerings"** → 点 **"+ New"**
2. 填写：
   - **Identifier**：`default`（这个名字不要改，必须用 `default`）
   - **Description**：`默认套餐`
3. 点 **"Create"**
4. 点击刚创建的 `default` Offering，进入详情
5. 点 **"+ New Package"**
6. 增加每个套餐项：

   **第一个 Package：**
   - **Identifier**：`monthly`
   - **Product**：选择 2.4 创建的"月订阅"产品
   - 点 **"Create"**

   **第二个 Package：**
   - 同上，Identifier 填 `yearly`，Product 选"年订阅"

   **第三个 Package：**
   - 同上，Identifier 填 `lifetime`，Product 选"终身"

7. 回到 Offering 列表，可以看到 `default` 下面有 3 个 Package

### 2.6 获取 API Key

已配置好 `appl_KUjhnFtYbyigJFnfHPceocJYDZA`，不需要再操作。

如果想确认：
1. **Project Settings → API Keys**
2. 找到 **Public API Key** 栏，确认是以 `appl_` 开头

---

## 三、Xcode 本地配置

### 3.1 启用 In-App Purchase 能力

1. 在项目根目录下找到 `ios/Runner.xcworkspace`，双击用 Xcode 打开
2. 左侧文件树选中 **Runner** 项目 → 选中 **Runner** target
3. 上方标签页选 **"Signing & Capabilities"**
4. 确保 **Team** 里已选择你的 Apple Developer 账号
5. 点左上角 **"+ Capability"**
6. 搜索 **"In-App Purchase"** 并双击添加
7. 确认它出现在 Capability 列表中

### 3.2 检查 Bundle Identifier

1. **Signing & Capabilities** 同一页上方
2. 确认 **Bundle Identifier** 和 App Store Connect 里的一致
3. 比如：`com.bighead.ingredientdetective`

如果 Bundle ID 不一致，产品 ID 会匹配不上，购买会失败。

---

## 四、测试验证

### 4.1 准备

- 必须用 **真机**（iPhone/iPad），模拟器不能测试内购
- 真机上退出你的真实 Apple ID：
  - 打开**设置 → 你的头像 → 退出登录**
  - 或者在**设置 → App Store → 沙箱账户**里切换
- 不要登录真实 Apple ID（否则会真扣款）

### 4.2 登录沙箱账号

这里有**两种方法**：

**方法 A（调试构建，推荐）：**
1. iOS 16+ 的话在 App 运行起来后，触发购买时，Apple 会弹出选项让你"使用沙箱账户"
2. 输入 1.4 创建的沙箱账号
3. 如果没有提示，在**设置 → App Store → 沙箱账户**里手动登录

**方法 B（TestFlight 构建）：**
1. 需要用**非正式** Apple ID（没参与过 TestFlight 购买测试的账号）
2. 不要在"设置"里登录，弹出购买面板时会提示你创建或使用已有 Apple ID

### 4.3 测试购买

1. Xcode run 到真机
2. 打开 App → 登录（已关闭邮箱确认，直接注册登录即可）
3. 点击相机页面的 **"升级"** 按钮或 Profile 页的 **"升级到 Pro"**
4. 应该能看到你在 RevenueCat 配置的套餐卡片（带标题、描述、价格）
5. 点 **"立即订阅"**
6. 弹出 Apple 订阅确认面板 → 双击侧边按钮确认购买
7. 购买成功后页面自动返回

### 4.4 验证结果

1. 在 RevenueCat Dashboard → **"Customers"** 中
2. 应该能看到新用户出现，且 Entitlements 里 `premium` 显示为 **Active**
3. 在 App Profile 页面应该显示"已开通"

### 4.5 沙盒自动续订周期

沙盒环境中订阅的过期速度是加速的：

| 真实时长 | 沙箱时长 |
|---------|---------|
| 1 周 | 3 分钟 |
| 1 个月 | 5 分钟 |
| 2 个月 | 10 分钟 |
| 3 个月 | 15 分钟 |
| 6 个月 | 30 分钟 |
| 1 年 | 1 小时 |
| 终身 | 没有加速 |

所以如果测试月订阅，把自动续订打开，大约每 5 分钟就会自动续订一次，方便测试。

---

## 五、问题排查

| 现象 | 可能原因 | 怎么查 |
|------|---------|--------|
| 显示"无法加载订阅选项" | Offering ID 不是 `default`，或还没创建产品 | RevenueCat Dashboard → Offerings，确认为 `default` |
| 价格为空 | App Store Product ID 和 App Store Connect 不一致 | RevenueCat Products 里复查产品 ID |
| 点击购买没反应 | RevenueCat 未初始化 | 检查 `.env` 里 API Key 是否正确，确认 key 以 `appl_` 开头 |
| 购买弹"无法连接到 iTunes Store" | 在用模拟器 | 换真机 |
| 弹"The operation couldn't be completed" | 沙箱账号没配置或退出不干净 | 重新确认 1.4 沙箱账号，真机设置里退出所有 Apple ID |
| 购买成功但 App 不识别 | Entitlement 名称不匹配 | 确认 RevenueCat Entitlement ID = `premium` |
| 重复提示"订阅已存在"有冲突 | Apple ID 已经关联了活跃订阅 | RevenueCat Customer 列表里找到用户，删除测试订阅 |

---

## 六、上线前检查清单

- [ ] App Store Connect 付费协议审核通过
- [ ] RevenueCat 产品和 App Store 产品 ID 一致
- [ ] RevenueCat Offering ID = `default`
- [ ] RevenueCat Entitlement ID = `premium`
- [ ] `.env` 里是 Public API Key（`appl_` 开头）
- [ ] Xcode 已启用 In-App Purchase Capability
- [ ] 真机沙盒测试：能拉取套餐、能购买、购买后状态正确
- [ ] App Store Connect 产品状态是"已批准"
- [ ] App 要上架（提交审核）才能让真实用户购买

---

## 七、代码相关位置速查

```
assets/.env                                      ← REVENUECAT_API_KEY
lib/services/revenuecat_service.dart              ← 初始化 RevenueCat SDK
lib/pages/subscription_page.dart                  ← 订阅页面 UI + 购买逻辑
lib/services/subscription_manager.dart            ← 全局 Pro 状态管理
lib/pages/camera_page.dart                        ← 相机页"升级"入口
lib/pages/profile_page.dart                       ← Profile 页"升级到 Pro"入口
lib/pages/ocr_review_page.dart                    ← OCR 预览页"升级 Pro"入口
```
