# API 文档

这里是 API 文档的示例。

## 概述

本文档描述了 API 的使用方法。

## 认证

所有 API 请求都需要在请求头中包含认证令牌：

```
Authorization: Bearer <your-token>
```

## 端点

### 获取用户信息

**请求**

```http
GET /api/users/{id}
```

**响应**

```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com"
}
```

### 创建用户

**请求**

```http
POST /api/users
Content-Type: application/json

{
  "name": "Jane Doe",
  "email": "jane@example.com"
}
```

**响应**

```json
{
  "id": 2,
  "name": "Jane Doe",
  "email": "jane@example.com",
  "created_at": "2024-01-01T00:00:00Z"
}
```

## 错误码

| 错误码 | 说明 |
|--------|------|
| 400 | 请求参数错误 |
| 401 | 未授权 |
| 404 | 资源不存在 |
| 500 | 服务器错误 |
