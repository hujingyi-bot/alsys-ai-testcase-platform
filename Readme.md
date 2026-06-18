# ALSys AI Test Case Platform

ALSys is an AI-assisted test case management platform. It helps teams manage testing projects, organize test cases in folder trees, import XMind mind maps, generate test cases with AI workflows, refine generated cases through an agent chat, and keep audit logs for key operations.

The project is a full-stack web application:

- Backend: Spring Boot, Spring Security, MyBatis-Plus, MySQL, JWT, AOP
- Frontend: Vue 3, Vite, TypeScript, Element Plus, Pinia, Axios
- AI and storage: Coze workflow/agent APIs, Alibaba Cloud OSS

## Features

- Project management: create, update, delete, and query testing projects.
- Test case management: create, edit, delete, and organize cases by folders.
- XMind upload: parse XMind files and persist mind map content as test cases.
- AI generation: generate test cases through a Coze workflow.
- Agent refinement: stream AI revisions with SSE and save the adopted result.
- Markdown to XMind conversion: convert AI-generated Markdown into XMind-compatible data.
- Operation audit logs: record important API operations and query audit history.
- Authentication: login, registration, JWT authentication, and Spring Security access control.

## Project Structure

```text
.
├── backend/                  # Spring Boot backend
│   ├── src/main/java/        # Controller, Service, Mapper, Entity, DTO, VO
│   └── src/main/resources/   # application.yml and database init SQL
├── frontend/                 # Vue 3 frontend
│   ├── src/api/              # API request modules and types
│   ├── src/components/       # Layout and business components
│   ├── src/router/           # Frontend routes
│   ├── src/store/            # Pinia stores
│   └── src/views/            # Pages
└── Readme.md
```

## Requirements

- JDK 16 or later
- Maven 3.8+
- Node.js 18 or later
- MySQL 8.x

## Database

Create a MySQL database before starting the backend:

```sql
CREATE DATABASE case_manager DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

The backend runs the initialization script at startup:

```text
backend/src/main/resources/db/init.sql
```

Main tables include:

- `sys_user`
- `sys_operation_log`
- `test_project`
- `test_project_user`
- `test_folder`
- `test_case`
- `ai_chat_session`

## Environment Variables

The backend reads sensitive configuration from environment variables. Set these before starting the application:

```text
DATABASE_PASSWORD=your_mysql_password
JWT_SECRET=your_jwt_secret
COZI_API_KEY=your_coze_api_key
ALIYUN_OSS_ENDPOINT=your_oss_endpoint
ALIYUN_ACCESSKEY_ID=your_access_key_id
ALIYUN_ACCESSKEY_SECRET=your_access_key_secret
ALIYUN_OSS_BUCKET_NAME=your_bucket_name
ALIYUN_OSS_OBJECT_PREFIX=case-upload
ALIYUN_OSS_PUBLIC_URL_PREFIX=
```

Frontend development API base URL is configured in:

```text
frontend/.env.development
```

Default value:

```text
VITE_API_BASE_URL=http://localhost:8080
```

## Run Backend

```bash
cd backend
mvn spring-boot:run
```

Default backend address:

```text
http://localhost:8080
```

## Run Frontend

```bash
cd frontend
npm install
npm run dev
```

Default frontend address:

```text
http://localhost:5173
```

## Core API Modules

Project management:

- `POST /api/project/create`
- `PUT /api/project/update`
- `DELETE /api/project/delete/{projectId}`
- `GET /api/project/list`

Case management and upload:

- `PUT /api/case/update`
- `POST /api/case/upload/xmind`

AI generation:

- `POST /api/case/ai/chat`
- `POST /api/case/ai/chat/stream`

Audit logs:

- `GET /api/system/log/list`

## How AI Case Generation Works

ALSys separates AI case generation into two stages:

1. Workflow generation creates an initial test case draft.
2. Agent refinement streams follow-up edits and improvements through SSE.

Generated content uses Markdown as the intermediate format because it is easy for both humans and LLMs to read and edit. When the user adopts the generated content, the backend converts Markdown into XMind-compatible JSON and packages it for download or storage.

## Roadmap

- Improve operation log management.
- Add richer test case priority and type handling.
- Expand retrieval-augmented generation support.
- Refine XMind parsing and editing workflows.

## Repository

Recommended GitHub repository name:

```text
alsys-ai-testcase-platform
```
