-- 角色表
CREATE TABLE IF NOT EXISTS sys_role (
    role_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '角色ID（1=学生，2=教师，3=管理员）',
    role_name VARCHAR(20) NOT NULL UNIQUE COMMENT '角色名称',
    role_desc VARCHAR(100) DEFAULT NULL COMMENT '角色描述'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 用户表（学生/教师/管理员）
CREATE TABLE IF NOT EXISTS sys_user (
    user_id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(30) NOT NULL UNIQUE COMMENT '登录账号（学号/工号）',
    password VARCHAR(100) NOT NULL COMMENT '加密密码',
    real_name VARCHAR(20) NOT NULL COMMENT '真实姓名',
    gender CHAR(1) DEFAULT '未知' COMMENT '性别',
    college VARCHAR(50) DEFAULT '创业学院' COMMENT '学院',
    phone VARCHAR(11) DEFAULT NULL COMMENT '电话',
    email VARCHAR(50) DEFAULT NULL COMMENT '邮箱',
    status TINYINT NOT NULL DEFAULT 1 COMMENT '账号状态 1=正常 0=禁用',
    is_deleted TINYINT NOT NULL DEFAULT 0 COMMENT '软删除 0=未删除 1=已删除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 用户-角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    ur_id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '关联ID',
    user_id BIGINT NOT NULL COMMENT '用户ID（逻辑关联sys_user）',
    role_id INT NOT NULL COMMENT '角色ID（逻辑关联sys_role）',
    UNIQUE KEY uk_user_id (user_id) COMMENT '一个用户仅一个角色'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户-角色关联表';

-- 课程表
CREATE TABLE IF NOT EXISTS course (
    course_id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '课程ID',
    course_code VARCHAR(20) NOT NULL UNIQUE COMMENT '课程编号',
    course_name VARCHAR(50) NOT NULL COMMENT '课程名称',
    teacher_id BIGINT NOT NULL COMMENT '任课教师ID（逻辑关联sys_user）',
    credit DECIMAL(3,1) DEFAULT 0.0 COMMENT '学分',
    semester VARCHAR(20) NOT NULL COMMENT '开课学期',
    is_deleted TINYINT NOT NULL DEFAULT 0 COMMENT '软删除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    UNIQUE KEY uk_course_semester (course_name, semester) COMMENT '同一学期课程名唯一'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 成绩/选课表
CREATE TABLE IF NOT EXISTS score (
    score_id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '成绩ID',
    student_id BIGINT NOT NULL COMMENT '学生ID（逻辑关联sys_user）',
    course_id BIGINT NOT NULL COMMENT '课程ID（逻辑关联course）',
    semester VARCHAR(20) NOT NULL COMMENT '学期',
    daily_score DECIMAL(5,2) DEFAULT NULL CHECK (daily_score BETWEEN 0 AND 100) COMMENT '平时分',
    exam_score DECIMAL(5,2) DEFAULT NULL CHECK (exam_score BETWEEN 0 AND 100) COMMENT '期末分',
    score_total DECIMAL(5,2) DEFAULT NULL COMMENT '总分',
    score_status TINYINT NOT NULL DEFAULT 0 COMMENT '0=未录入 1=已录入 2=部分录入',
    teacher_id BIGINT DEFAULT NULL COMMENT '最后修改教师ID',
    remark VARCHAR(200) DEFAULT NULL COMMENT '备注',
    is_deleted TINYINT NOT NULL DEFAULT 0 COMMENT '软删除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
    UNIQUE KEY uk_student_course_semester (student_id, course_id, semester) COMMENT '唯一选课记录'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='成绩/选课表';

-- 插入基础角色数据
INSERT INTO sys_role (role_name, role_desc) VALUES
('学生', '仅可查询个人成绩'),
('教师', '可录入/修改所授课程成绩'),
('管理员', '可管理用户、课程、权限');

-- 插入测试管理员（账号admin，密码123456，已BCrypt加密）
INSERT INTO sys_user (username, password, real_name, gender, college) VALUES
('admin', '$2a$10$3zrR6xG7w0V7Q8yU9iO0p.Oq0aS9d7F6g5H4h3J2k1L0mN9b8v7c6', '系统管理员', '男', '创业学院');

-- 绑定管理员角色
INSERT INTO sys_user_role (user_id, role_id) VALUES (1, 3);
