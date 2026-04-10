# 🚀 部署指南

## 文件结构

```
Roadie_Master_Deploy/
├── index.html      # 主页面
├── README.md       # 项目说明
├── .gitignore      # Git 忽略文件
├── deploy.sh       # macOS/Linux 部署脚本
├── deploy.bat      # Windows 部署脚本
└── DEPLOY_GUIDE.md # 本文档
```

## 快速部署（3步完成）

### 第 0 步：准备工作

确保你已安装：
- [Git](https://git-scm.com/downloads)

确保你有：
- GitHub 账号
- 已在高德开放平台创建应用并获取 API Key

---

### 第 1 步：创建 GitHub 仓库

1. 打开 https://github.com/new
2. Repository name: `roadie-master`（或其他名字）
3. 选择 **Public**
4. **不要**勾选 "Add a README file"
5. 点击 **Create repository**

---

### 第 2 步：运行部署脚本

#### macOS / Linux
```bash
cd Roadie_Master_Deploy
chmod +x deploy.sh
./deploy.sh
```

#### Windows
```cmd
cd Roadie_Master_Deploy
deploy.bat
```

按提示输入：
- GitHub 用户名
- 仓库名称（默认 roadie-master）
- 提交信息（默认 Initial commit）

---

### 第 3 步：启用 GitHub Pages

1. 打开 `https://github.com/你的用户名/roadie-master/settings/pages`
2. Source 选择 **Deploy from a branch**
3. Branch 选择 **main**，目录选择 **/ (root)**
4. 点击 **Save**

等待 1-2 分钟，访问：
`https://你的用户名.github.io/roadie-master/`

---

## ⚠️ 重要：API Key 安全配置

部署成功后，必须配置高德 API Key 白名单：

1. 打开 [高德开放平台控制台](https://console.amap.com)
2. 应用管理 → 找到你的应用 → Key 设置
3. 在 **Referer白名单** 中添加：
   ```
   *.github.io/*
   ```
4. 点击保存

---

## 常见问题

### Q: 推送失败，提示 Permission denied
**A:** 需要先登录 GitHub：
```bash
git config --global user.name "你的用户名"
git config --global user.email "你的邮箱"
```
或使用 GitHub CLI 登录：
```bash
gh auth login
```

### Q: 网页打开地图不显示
**A:** 检查：
1. API Key 是否正确
2. Referer 白名单是否配置
3. 浏览器控制台是否有错误

### Q: 天气查询失败
**A:** 天气查询使用 Web 服务 API，需要：
1. API Key 有 Web 服务权限
2. 配置正确的白名单

---

## 更新部署

修改代码后，重新运行部署脚本即可，或手动执行：
```bash
git add .
git commit -m "更新说明"
git push
```
