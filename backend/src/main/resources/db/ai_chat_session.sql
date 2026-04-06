-- AI 生成用例会话历史（执行一次即可）
CREATE TABLE IF NOT EXISTS ai_chat_session (
  id BIGINT NOT NULL COMMENT '主键',
  session_key VARCHAR(36) NOT NULL COMMENT '对外会话 ID（UUID）',
  user_id BIGINT NOT NULL COMMENT '用户',
  project_id BIGINT NOT NULL COMMENT '项目',
  title VARCHAR(512) DEFAULT '' COMMENT '标题（首条用户消息摘要）',
  messages_json LONGTEXT COMMENT '消息 JSON：[{role,content},...]',
  workflow_context_json MEDIUMTEXT COMMENT '工作流快照：workflowReply + cases',
  coze_conversation_id VARCHAR(128) DEFAULT NULL COMMENT '扣子多轮会话 ID',
  del_flag TINYINT NOT NULL DEFAULT 0,
  create_time DATETIME NOT NULL,
  update_time DATETIME NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_session_key (session_key),
  KEY idx_user_project (user_id, project_id),
  KEY idx_update_time (update_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI 聊天会话';
