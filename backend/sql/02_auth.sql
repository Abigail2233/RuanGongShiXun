-- 实验四：账号、角色、权限表及初始角色权限（首次初始化时执行一次）
USE user_lab;
CREATE TABLE auth_user (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL,
  enabled BOOLEAN NOT NULL DEFAULT TRUE
);
CREATE TABLE role (id BIGINT PRIMARY KEY AUTO_INCREMENT, code VARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE permission (id BIGINT PRIMARY KEY AUTO_INCREMENT, code VARCHAR(80) NOT NULL UNIQUE);
CREATE TABLE auth_user_role (
  user_id BIGINT NOT NULL, role_id BIGINT NOT NULL,
  PRIMARY KEY(user_id, role_id),
  FOREIGN KEY(user_id) REFERENCES auth_user(id), FOREIGN KEY(role_id) REFERENCES role(id)
);
CREATE TABLE role_permission (
  role_id BIGINT NOT NULL, permission_id BIGINT NOT NULL,
  PRIMARY KEY(role_id, permission_id),
  FOREIGN KEY(role_id) REFERENCES role(id), FOREIGN KEY(permission_id) REFERENCES permission(id)
);
INSERT INTO role(code) VALUES ('ADMIN'), ('VIEWER');
INSERT INTO permission(code) VALUES ('user:read'), ('user:write'), ('ai:ask');
INSERT INTO role_permission(role_id, permission_id)
SELECT r.id,p.id FROM role r CROSS JOIN permission p
WHERE r.code='ADMIN' OR (r.code='VIEWER' AND p.code IN ('user:read','ai:ask'));