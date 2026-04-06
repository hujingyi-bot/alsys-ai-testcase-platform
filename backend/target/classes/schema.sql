CREATE TABLE IF NOT EXISTS sys_user (
  user_id BIGINT NOT NULL PRIMARY KEY,
  username VARCHAR(64) NOT NULL UNIQUE,
  password VARCHAR(128) NOT NULL,
  real_name VARCHAR(32),
  status TINYINT NOT NULL DEFAULT 1,
  del_flag TINYINT NOT NULL DEFAULT 0,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS test_project (
  project_id BIGINT NOT NULL PRIMARY KEY,
  project_name VARCHAR(64) NOT NULL,
  project_code VARCHAR(64) NOT NULL,
  project_desc VARCHAR(512),
  start_date DATE,
  end_date DATE,
  status TINYINT NOT NULL DEFAULT 1,
  del_flag TINYINT NOT NULL DEFAULT 0,
  create_by BIGINT NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_by BIGINT,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_project_name (project_name),
  UNIQUE KEY uk_project_code (project_code)
);

CREATE TABLE IF NOT EXISTS test_project_user (
  id BIGINT NOT NULL PRIMARY KEY,
  project_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  project_role TINYINT NOT NULL DEFAULT 2,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_project_user (project_id, user_id),
  KEY idx_project_id (project_id),
  KEY idx_user_id (user_id)
);

CREATE TABLE IF NOT EXISTS test_folder (
  folder_id BIGINT NOT NULL PRIMARY KEY,
  project_id BIGINT NOT NULL,
  parent_id BIGINT,
  folder_name VARCHAR(255) NOT NULL,
  del_flag TINYINT NOT NULL DEFAULT 0,
  create_by BIGINT NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_project_parent (project_id, parent_id)
);

CREATE TABLE IF NOT EXISTS test_case (
  case_id BIGINT NOT NULL PRIMARY KEY,
  project_id BIGINT NOT NULL,
  case_code VARCHAR(64) NOT NULL,
  case_name VARCHAR(255) NOT NULL,
  case_type TINYINT NOT NULL DEFAULT 1,
  case_level TINYINT NOT NULL DEFAULT 3,
  priority TINYINT NOT NULL DEFAULT 3,
  precondition TEXT,
  operation_steps TEXT,
  expected_result TEXT,
  case_status TINYINT NOT NULL DEFAULT 1,
  version VARCHAR(16) NOT NULL DEFAULT 'V1.0',
  folder_path VARCHAR(512) NOT NULL DEFAULT '/',
  folder_id BIGINT,
  mind_map_json LONGTEXT,
  del_flag TINYINT NOT NULL DEFAULT 0,
  create_by BIGINT NOT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  update_by BIGINT,
  update_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_project_case_code (project_id, case_code),
  KEY idx_project_id (project_id)
);

CREATE TABLE IF NOT EXISTS sys_operation_log (
  id BIGINT NOT NULL PRIMARY KEY,
  operator_id BIGINT DEFAULT NULL,
  operator_name VARCHAR(64) DEFAULT NULL,
  operation_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  operation_type VARCHAR(32) NOT NULL,
  api_path VARCHAR(255) NOT NULL,
  http_method VARCHAR(16) NOT NULL,
  api_purpose VARCHAR(255) NOT NULL,
  project_id BIGINT DEFAULT NULL,
  file_name VARCHAR(255) DEFAULT NULL,
  case_name VARCHAR(255) DEFAULT NULL,
  upload_path VARCHAR(500) DEFAULT NULL,
  status VARCHAR(16) NOT NULL,
  error_message VARCHAR(500) DEFAULT NULL,
  create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_operator_time (operator_id, operation_time),
  KEY idx_project_time (project_id, operation_time),
  KEY idx_api_path_time (api_path, operation_time)
);
