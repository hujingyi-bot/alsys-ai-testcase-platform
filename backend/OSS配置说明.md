# 阿里云 OSS 配置说明（本地上传 → 文档 URL）

本地选择文档后，后端会把文件上传到 **阿里云对象存储 OSS**，并返回 **HTTPS 公网 URL**，自动填入页面「文档 URL」，供扣子工作流 `parameters.input` 使用。

## 你需要准备的内容

| 配置项 | 说明 |
|--------|------|
| **AccessKey ID** | RAM 用户访问密钥 ID（勿使用主账号长期密钥，建议创建仅 OSS 权限的 RAM 子用户） |
| **AccessKey Secret** | 与 ID 配对的 Secret |
| **Bucket 名称** | 已创建的存储空间名称 |
| **Endpoint（地域节点）** | 与 Bucket 同地域，例如华东 2（上海）：`https://oss-cn-shanghai.aliyuncs.com` |
| **读写权限** | 若工作流需 **公网直接访问** 文件 URL，请将 Bucket 或对象设为 **公共读**，或为对象生成带签名的 URL（本实现默认返回 **公共读** 风格的 URL） |
| **自定义域名（可选）** | 若已为 Bucket 绑定 CDN/自定义域名，可配置 `public-url-prefix`，返回的链接将用该前缀拼接对象键 |

## 环境变量（推荐）

在运行后端前设置（或在 IDE 运行配置里填）：

```text
ALIYUN_OSS_ENABLED=true
ALIYUN_OSS_ENDPOINT=https://oss-cn-shanghai.aliyuncs.com
ALIYUN_OSS_ACCESS_KEY_ID=你的AccessKeyId
ALIYUN_OSS_ACCESS_KEY_SECRET=你的AccessKeySecret
ALIYUN_OSS_BUCKET=你的Bucket名
```

可选：

```text
ALIYUN_OSS_OBJECT_PREFIX=case-upload
ALIYUN_OSS_PUBLIC_URL_PREFIX=https://你的自定义域名
```

## application.yml 对应关系

配置前缀为 `alsystem.oss`，与上述环境变量一一对应（见 `application.yml` 内注释）。

## 安全提示

- **不要把 AccessKey 提交到 Git**；生产环境建议使用 **STS 临时凭证** 或 **服务端 RAM 角色**（若部署在阿里云 ECS）。
- 扣子 **API Key** 请使用环境变量 `AI_API_KEY`，勿写入仓库。
