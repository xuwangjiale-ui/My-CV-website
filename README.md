# Personal job-seeking website (524 Individual Project)

Static one-page site that meets the course PDF requirements:

- **Home / headline:** one-sentence positioning + skill tags  
- **About Me:** 3–8 sentences + education + strengths  
- **Skills:** technical / business / tools + alignment note  
- **Projects:** two project cards (Problem, Data, Approach, Outcome, Contribution, optional links)  
- **Resume:** download link + short on-page summary  
- **Contact:** email + optional GitHub / LinkedIn / phone  

## View locally

Open `index.html` in a browser, or run a local server:

```bash
cd 524-personal-site
python -m http.server 8080
```

Then visit `http://localhost:8080`.

### Demo 导览页（给老师 / 答辩展示用）

打开 **`demo-showcase.html`**：

- 用 **`python -m http.server 8080`** 后访问 `http://localhost:8080/demo-showcase.html`，可看到内嵌的完整 `index.html` 预览 + 六区块中文讲解与直达链接。  
- 若直接双击 `file://` 打开，部分浏览器会隐藏内嵌预览，页面底部会提示改用本地服务器。

## Publish on GitHub Pages（上线说明）

仓库根目录必须是 **`index.html`**（与本文件夹结构一致）。本目录已包含 **`.nojekyll`**，避免 GitHub 用 Jekyll 误处理静态文件。

### 你的站点网址长什么样？

| 仓库类型 | 访问地址 |
|----------|----------|
| 普通仓库名，例如 `524-personal-site` | `https://<你的GitHub用户名>.github.io/524-personal-site/` |
| 仓库名恰好是 `<用户名>.github.io` | `https://<你的GitHub用户名>.github.io/` |

第一次开 Pages 后等待 **1～3 分钟** 再刷新；若 404，确认 Settings → Pages 里分支是 **`main`**、目录是 **`/ (root)`**。

---

### 方式 A：网页上传（不装 Git 也可以）

1. 登录 [GitHub](https://github.com)，右上角 **New repository**。  
2. **Repository name** 填例如 `524-personal-site`，选 **Public**，**不要**勾选 “Add a README”，点 **Create repository**。  
3. 在空仓库页面找到 **uploading an existing file**，或 **Add file → Upload files**。  
4. 把本文件夹里的 **全部内容** 拖到网页里（需包含 `index.html`、`css/`、`assets/`、`.nojekyll` 等），填提交说明后点 **Commit changes**。  
5. 打开该仓库 **Settings → Pages**（左侧菜单最下附近）。  
6. **Build and deployment** → Source 选 **Deploy from a branch** → Branch 选 **`main`**，文件夹选 **`/ (root)`** → **Save**。  
7. 同一页稍后会显示 **Your site is live at `https://…`**，把该 URL 复制到课程要求的 Word 里。

若网页上传后默认分支叫 `master` 而不是 `main`，在 Pages 里把分支改成 **`master`** 即可。

---

### 方式 B：本机 Git + 命令行（适合以后改完一键更新）

1. 安装 [Git for Windows](https://git-scm.com/download/win)，安装时勾选 **“Git from the command line”**。  
2. 打开 **PowerShell**，进入本目录：  
   `cd $env:USERPROFILE\Desktop\524-personal-site`  
3. 先在 GitHub 网页创建一个**空**仓库（同上），复制 HTTPS 地址。  
4. 运行（把 URL 换成你的）：  
   `.\deploy-github.ps1 -RemoteUrl "https://github.com/YOUR_USERNAME/YOUR_REPO.git"`  
5. 首次 `git push` 若要求登录，按提示用 **浏览器登录 GitHub** 或 **Personal Access Token**。  
6. 同样到 **Settings → Pages** 按方式 A 第 6 步开启。

之后每次改完网站：

```powershell
cd $env:USERPROFILE\Desktop\524-personal-site
git add -A
git commit -m "Update site"
git push
```

---

### 开 Pages 后仍 404？

- 确认仓库是 **Public**（免费账号下私有仓库的 Pages 规则可能不同，课程一般用 Public 即可）。  
- 确认根目录有 **`index.html`**，且文件名小写。  
- 等待几分钟；硬刷新 `Ctrl+F5`。  
- 在仓库 **Actions** 里看是否有 Pages 相关报错（使用 “Deploy from a branch” 时一般无构建日志，仅部署）。

### 上线后别忘了

- 上传 **`assets/resume.pdf`**，并在 `index.html` 中替换占位邮箱与链接。  
- 把最终 **网站 URL**、**姓名**、**学号** 写进课程要求的 Word 文档。

## Before submission checklist

- [ ] Replace `yourname@ln.edu.hk` with your real email  
- [ ] Replace GitHub / LinkedIn placeholder links  
- [ ] Add `assets/resume.pdf` or change the download link to Google Drive  
- [ ] Replace “GitHub (replace with repo)” in project cards if you have public repos  
- [ ] Test all links in an incognito window  
