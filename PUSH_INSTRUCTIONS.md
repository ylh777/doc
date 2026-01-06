# GitHub 推送说明

代码已准备好推送到 GitHub，但需要先配置身份验证。

## 方法一：使用 GitHub CLI（推荐）

如果你已安装 GitHub CLI：

```bash
# 登录 GitHub
gh auth login

# 然后推送代码
git push -u origin main
```

## 方法二：使用 Personal Access Token

1. **创建 Token**：
   - 访问 https://github.com/settings/tokens
   - 点击 "Generate new token" → "Generate new token (classic)"
   - 勾选 `repo` 权限
   - 生成并复制 token

2. **推送代码**：
```bash
# 使用 token 推送（会提示输入用户名和密码，密码处粘贴 token）
git push -u origin main

# 或者配置 credential helper
git config --global credential.helper osxkeychain  # macOS
# git config --global credential.helper wincred     # Windows
# git config --global credential.helper cache       # Linux
```

## 方法三：使用 SSH 密钥

1. **生成 SSH 密钥**（如果还没有）：
```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

2. **添加 SSH 密钥到 GitHub**：
```bash
# 复制公钥
cat ~/.ssh/id_ed25519.pub

# 访问 https://github.com/settings/keys
# 点击 "New SSH key"，粘贴公钥内容
```

3. **更改远程 URL 为 SSH**：
```bash
git remote set-url origin git@github.com:ylh777/doc.git
git push -u origin main
```

## 快速推送命令

配置好认证后，执行：

```bash
cd /Users/admin/workspace/docsify-docs
git push -u origin main
```

## 推送成功后

1. 访问 https://github.com/ylh777/doc 查看代码
2. 进入 Settings → Pages
3. Source 选择 "GitHub Actions" 或 "main" 分支
4. 几分钟后访问：https://ylh777.github.io/doc/

---

**提示**：如果使用 GitHub Actions，推送代码后会自动部署，无需手动配置 gh-pages 分支。
