CREATE TABLE IF NOT EXISTS sys_operation_log (
  id BIGINT NOT NULL PRIMARY KEY COMMENT '日志主键',
  operator_id BIGINT DEFAULT NULL COMMENT '操作人ID',
  operator_name VARCHAR(64) DEFAULT NULL COMMENT '操作人名称',
  operation_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  operation_type VARCHAR(32) NOT NULL COMMENT '操作类型',
  api_path VARCHAR(255) NOT NULL COMMENT '接口路径',
  http_method VARCHAR(16) NOT NULL COMMENT '请求方法',
  api_purpose VARCHAR(255) NOT NULL COMMENT '接口用途',
  project_id BIGINT DEFAULT NULL COMMENT '项目ID',
  file_name VARCHAR(255) DEFAULT NULL COMMENT '文件名',
  case_name VARCHAR(255) DEFAULT NULL COMMENT '用例名称/需求名称',
  upload_path VARCHAR(500) DEFAULT NULL COMMENT '上传路径(对象Key)',
  status VARCHAR(16) NOT NULL COMMENT '执行结果:SUCCESS/FAIL',
  error_message VARCHAR(500) DEFAULT NULL COMMENT '失败错误信息',
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  KEY idx_operator_time (operator_id, operation_time),
  KEY idx_project_time (project_id, operation_time),
  KEY idx_api_path_time (api_path, operation_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统操作日志表';

