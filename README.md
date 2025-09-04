# Chrome 白名单策略配置指南

> 通过 Windows 组策略限制 Chrome 浏览器只能访问指定的白名单网站，提供自动化脚本和手动配置两种方式。

## 方式一：自动化脚本配置（推荐）

### 1. 复制策略文件

```bash
# 右键以管理员身份运行
copy_admx_policy.bat
```

- **作用**：复制 ADMX 策略文件到系统目录
- **执行频率**：仅需执行一次
- **成功标志**：显示 `Copy completed.`

### 2. 配置白名单

编辑 `whitelist.txt` 文件，添加允许访问的网站：

```text
baidu.com
*.baidu.com
chrome://policy
chrome://settings
```

### 3. 应用策略

```bash
# 右键以管理员身份运行
set_chrome_only_policy.bat
```

- **作用**：设置 Chrome 的 URL 访问策略
- **执行频率**：每次修改 `whitelist.txt` 后都需要执行
- **成功标志**：显示 `Done. Please restart Chrome or open chrome://policy to verify`

### 4. 清除策略（可选）

```bash
# 右键以管理员身份运行
clear_chrome_url_policy.bat
```

- **作用**：清除 Chrome 的 URL 访问策略
- **成功标志**：显示 `[4/4] Done.`

## 方式二：手动配置步骤

### 步骤 1：复制 ADMX 策略文件

**操作步骤**：

1. 以管理员身份打开文件资源管理器
2. 将项目中 `admx` 文件夹内的所有文件复制到对应系统目录：

```text
源文件                           → 目标位置
admx/chrome.admx                → C:\Windows\PolicyDefinitions\chrome.admx
admx/google.admx                → C:\Windows\PolicyDefinitions\google.admx
admx/zh-CN/chrome.adml          → C:\Windows\PolicyDefinitions\zh-CN\chrome.adml
admx/zh-CN/google.adml          → C:\Windows\PolicyDefinitions\zh-CN\google.adml
```

> **提示**：也可以从 [Chrome 企业版官网](https://chromeenterprise.google/download/) 下载最新的 ADMX 文件。

### 步骤 2：打开组策略编辑器

1. 按 `Win + R` 打开运行对话框
2. 输入 `gpedit.msc` 并按回车
3. 导航到：**计算机配置** → **管理模板** → **Google** → **Google Chrome**

### 步骤 3：配置访问策略

#### 3.1 配置白名单（允许访问的网站）

1. 在组策略编辑器中找到：**允许访问指定的一系列网址**
2. 双击该项目打开配置对话框
3. 选择 **已启用**
4. 点击 **显示** 按钮
5. 在弹出的窗口中添加允许访问的网址，例如：

   ```text
   baidu.com
   *.baidu.com
   chrome://policy
   chrome://settings
   ```

6. 点击 **确定** → **应用** → **确定**

#### 3.2 配置黑名单（阻止访问的网站）

1. 找到：**阻止访问网址列表**
2. 双击该项目打开配置对话框
3. 选择 **已启用**
4. 点击 **显示** 按钮
5. 添加 `*`（表示阻止所有网站，只允许白名单中的网站）
6. 点击 **确定** → **应用** → **确定**

### 步骤 4：验证配置

1. 重启 Chrome 浏览器
2. 访问 `chrome://policy/` 查看策略是否生效
3. 验证配置项：
   - **URLBlocklist**: `["*"]` ✅
   - **URLAllowlist**: 显示白名单网址 ✅

### 系统要求

- **操作系统**：Windows 10/11 专业版、企业版或教育版
- **权限要求**：管理员权限
- **浏览器**：Google Chrome（任意版本）

## 项目文件说明

| 文件名                        | 说明                         |
| ----------------------------- | ---------------------------- |
| `copy_admx_policy.bat`        | 复制 ADMX 策略文件到系统目录 |
| `set_chrome_only_policy.bat`  | 应用 Chrome 白名单策略       |
| `clear_chrome_url_policy.bat` | 清除 Chrome 访问策略         |
| `whitelist.txt`               | 白名单配置文件               |
| `admx/`                       | Chrome 组策略模板文件目录    |
