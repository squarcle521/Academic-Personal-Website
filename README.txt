BEYOND THE LIGHT V4.0 / 光与未知
===============================
七页：index（门户）、journal（公开档案）、lab（五项教学模拟）、universe（科研星图）、garden（数字花园）、footprints（科研足迹）、admin（管理后台）。

一、本地预览
解压 ZIP，进入目录，在终端运行 python -m http.server 8000（Windows 也可用 py -m http.server 8000）。浏览器访问 http://localhost:8000/ 。不建议直接双击 HTML，因为 file:// 下本地存储及 fetch 的行为因浏览器而异。未配置云端时，后台是本地预览编辑器，不是安全的管理员登录；浏览器内的数据不会同步给他人。新内容默认草稿，勾选公开发布才出现在公开页面。

二、配置 Supabase（需要你自己的账号和项目）
1. 登录 https://supabase.com/dashboard 创建项目。
2. 在 Authentication > Users 中手动创建你的管理员账号（使用你自己的邮箱及强密码），复制用户 UUID。关闭不必要的公开注册功能。无需把密码发给任何人。
3. 用文本编辑器打开 schema.sql，把占位 UUID 00000000-0000-0000-0000-000000000000 替换为真实用户 UUID。复制整个 SQL 到新项目 SQL Editor 执行一次。不要在已有同名表的项目重复执行。若报错，检查用户 UUID 及已创建对象，不要盲目删除现有数据。
4. 在项目 Connect 或 API Keys 设置复制 Project URL 与 publishable key（或旧 anon key），写入 cloud-config.js 的 url 和 key。禁止使用 service_role 或 secret key，也不要将管理员密码写进源码。
5. 将整个目录发布到 GitHub Pages、Cloudflare Pages 或其他 HTTPS 静态托管。进入 admin.html，使用管理员邮箱密码登录。配置云端后需网络访问 Supabase 和 jsDelivr CDN。
6. 测试：未登录只能读 published=true 的记录；普通非管理员不能写入或读草稿；管理员可以保存草稿、发布、删除。建议在无痕窗口和第二设备测试；正式发布前完成权限验收。当前包未连接真实项目。
官方参考：https://supabase.com/docs/guides/database/postgres/row-level-security
https://supabase.com/docs/reference/javascript/auth-signinwithpassword

三、迁移和内容管理
先在 V2/V3 中导出 JSON。V4 后台选择导入备份；导入记录一律作为草稿（同 ID 会覆盖，批量导入不是事务，失败时可能已导入部分内容）。确认后逐条勾选公开发布。后台可导出所有当前可访问的记录（含草稿），备份请自行妥善保存，不能上传到公共仓库。未填写英文标题/正文时显示中文原文。图片暂存于数据库同一行（Base64，原图最多 3MB），受同一 RLS 策略控制；未采用独立对象存储，适合小型站点。不要上传含个人隐私、实验室保密信息或未获授权的照片。

四、数字花园
类型选择 note（笔记）；阶段为种子、生长中、常青。标签和关联笔记标题用逗号分隔（中英文逗号均可）。公开后在 garden.html 浏览，关联笔记按标题双向匹配。标题需尽量唯一。支持基础 Markdown 标题、列表与围栏代码块的安全文本呈现，不支持完整 Markdown/LaTeX/版本历史。星图最多显示最近 24 条公开内容，刷新即可更新。档案重新打开、窗口聚焦时读取最新公开数据；不是 WebSocket 推送。

五、科研足迹与语言
七座城市来自简历。经纬度示意图不是行政区划或实际路线。没有添加未提供的参访照片。右下角 EN/ZH 切换以同一浏览器 localStorage 保存偏好。主要门户与导航、实验介绍、足迹内容有英文翻译；部分动态图表、管理提示与混合标签仍为双语或中文，英文用户内容需自行填写。

六、验收状态
JS 与内联脚本通过 Node 语法检查。静态链接检查通过。当前环境 Chromium 本地 URL 被策略阻止，未完成真实浏览器交互测试，也未对真实 Supabase 做认证/RLS集成测试。请部署后按上述清单测试。V3 的三维棱镜为 Canvas 投影艺术示意，实验模型仅用于教学，不代表实测数据。
