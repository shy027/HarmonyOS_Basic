# 基础部分学习指南

## 1. 项目简介
这是一个纯学习向的 Demo 应用，目前只实现了：
1. 启动页（AbilitySlice 跳转）
2. 文本/按钮基础组件
3. 跳转日志打印（HiLog）

代码全部写注释，适合同样刚上手的同学对照阅读。

---

## 2. 开发环境
| 工具 | 版本 | 备注 |
|---|---|---|
| DevEco Studio | 5.0.3 | 官网下载，一路 next |
| HarmonyOS SDK | API 12 | 安装时自动勾选 |
| 真机 | Huawei Mate60 | 开启 USB 调试 + 开发者签名 |
| 模拟器 | Local Emulator | 电脑 16G 内存可流畅跑 |

---

## 3. 学习路线（持续更新）
打卡格式：✅ 已完成 / 🚧 进行中 / ❌ 未开始

### 3.1 基础入门
- ✅ 安装 DevEco Studio & 创建 Empty Feature Ability 项目
- ✅ 认识 entry → src → main → java + resources 目录
- ✅ 跑通模拟器 "Hello World"
- ✅ 修改 `main_pages.json` 增加新 Page
- ✅ 使用 `Intent` 做 AbilitySlice 跳转
- ✅ 学会用 `HiLog.info(LABEL, "日志内容")` 并在 Log 窗口过滤

### 3.2 UI 组件
- ✅ Text、Button、TextField 基础使用
- ✅ DirectionalLayout vs DependentLayout 区别
- 🚧 自定义 Component + xml 属性
- ❌ ListContainer & RecyclerView 模板

### 3.3 数据与文件
- ❌ Preferences 轻量存储
- ❌ 文件沙箱路径 `/data/storage/el2/base/hfile/`
- ❌ 网络请求：Retrofit 适配鸿蒙（官方 demo 待跑）

### 3.4 分布式
- ❌ 设备发现 & 跨设备迁移（能力暂时只支持到理论）

---

## 4. 项目结构
entry/
├── src/main/java/com/example/helloharmony/
│   ├── slice/
│   │   ├── MainAbilitySlice.java    // 首页
│   │   └── SecondAbilitySlice.java  // 跳转页
│   ├── MainAbility.java             // 入口 Ability
│   └── MyApplication.java           // 全局 Application
├── resources/base/layout/
│   ├── ability_main.xml
│   └── ability_second.xml
├── resources/base/media/
│   └── icon.png
└── config.json                      // 权限、设备类型等配置