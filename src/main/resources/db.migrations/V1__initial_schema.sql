-- Пользователи и роли
CREATE TABLE IF NOT EXISTS users
(
    id         BIGSERIAL PRIMARY KEY,
    name       VARCHAR(255) NOT NULL,
    email      VARCHAR(255) NOT NULL UNIQUE,
    role       VARCHAR(50)  NOT NULL CHECK (role IN ('STUDENT', 'TEACHER', 'ADMIN')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS profiles
(
    id           BIGSERIAL PRIMARY KEY,
    bio          TEXT,
    avatar_url   VARCHAR(500),
    contact_info VARCHAR(255),
    user_id      BIGINT NOT NULL UNIQUE,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_profile_user
        FOREIGN KEY (user_id)
            REFERENCES users (id)
            ON DELETE CASCADE
);

-- Категории и курсы
CREATE TABLE IF NOT EXISTS categories (
        id BIGSERIAL PRIMARY KEY,
        name VARCHAR(100) NOT NULL UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS courses (
        id BIGSERIAL PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        description TEXT NOT NULL,
        teacher_id BIGINT NOT NULL,
        category_id BIGINT,
        start_date DATE,
        duration INTEGER,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

        CONSTRAINT fk_course_teacher
         FOREIGN KEY (teacher_id)
             REFERENCES users(id)
             ON DELETE CASCADE,

        CONSTRAINT fk_course_category
         FOREIGN KEY (category_id)
             REFERENCES categories(id)
             ON DELETE SET NULL,

        CONSTRAINT chk_duration_positive
         CHECK (duration IS NULL OR duration > 0)
);

-- Модули и уроки
CREATE TABLE IF NOT EXISTS modules (
        id BIGSERIAL PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        order_index INTEGER,
        course_id BIGINT NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

        CONSTRAINT fk_module_course
         FOREIGN KEY (course_id)
             REFERENCES courses(id)
             ON DELETE CASCADE,

        CONSTRAINT uq_module_course_order
         UNIQUE (course_id, order_index)
);

CREATE TABLE IF NOT EXISTS lessons (
        id BIGSERIAL PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        content TEXT,
        module_id BIGINT NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

        CONSTRAINT fk_lesson_module
        FOREIGN KEY (module_id)
        REFERENCES modules(id) ON DELETE CASCADE
);

-- Задания и решения
CREATE TABLE IF NOT EXISTS assignments (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    max_score INTEGER NOT NULL DEFAULT 100,
    lesson_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_assignment_lesson
     FOREIGN KEY (lesson_id)
         REFERENCES lessons(id)
         ON DELETE CASCADE,

    CONSTRAINT chk_max_score_positive
     CHECK (max_score > 0)
);


CREATE TABLE IF NOT EXISTS submissions (
    id BIGSERIAL PRIMARY KEY,
    content TEXT NOT NULL,
    submitted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    score INTEGER,
    feedback TEXT,
    assignment_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_submission_assignment
    FOREIGN KEY (assignment_id)
    REFERENCES assignments(id)
    ON DELETE CASCADE,

    CONSTRAINT fk_submission_student
    FOREIGN KEY (student_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    CONSTRAINT chk_score_range
    CHECK (score IS NULL OR (score >= 0 AND score <= 1000)),

    CONSTRAINT uq_student_assignment
    UNIQUE (student_id, assignment_id)
    );

-- Основная таблица тегов
CREATE TABLE IF NOT EXISTS tags (
                      id BIGSERIAL PRIMARY KEY,
                      name VARCHAR(50) NOT NULL UNIQUE,
                      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица связи M2M между курсами и тегами (course_tag)
CREATE TABLE IF NOT EXISTS course_tag (
                            course_id BIGINT NOT NULL,
                            tag_id BIGINT NOT NULL,
                            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                            CONSTRAINT pk_course_tag
                                PRIMARY KEY (course_id, tag_id),

                            CONSTRAINT fk_course_tag_course
                                FOREIGN KEY (course_id)
                                    REFERENCES courses(id)
                                    ON DELETE CASCADE,

                            CONSTRAINT fk_course_tag_tag
                                FOREIGN KEY (tag_id)
                                    REFERENCES tags(id)
                                    ON DELETE CASCADE
);

-- Записи на курсы (M-M связь)
CREATE TABLE IF NOT EXISTS enrollments (
                             id BIGSERIAL PRIMARY KEY,
                             user_id BIGINT NOT NULL,
                             course_id BIGINT NOT NULL,
                             enroll_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

                             CONSTRAINT fk_enrollment_user
                                 FOREIGN KEY (user_id)
                                     REFERENCES users(id)
                                     ON DELETE CASCADE,

                             CONSTRAINT fk_enrollment_course
                                 FOREIGN KEY (course_id)
                                     REFERENCES courses(id)
                                     ON DELETE CASCADE,

                             CONSTRAINT chk_enrollment_status
                                 CHECK (status IN ('ACTIVE', 'COMPLETED', 'DROPPED')),

                             CONSTRAINT uq_user_course
                                 UNIQUE (user_id, course_id)
);

-- Отзывы о курсах
CREATE TABLE IF NOT EXISTS course_reviews (
                                id BIGSERIAL PRIMARY KEY,
                                rating INTEGER NOT NULL,
                                comment TEXT,
                                created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                course_id BIGINT NOT NULL,
                                student_id BIGINT NOT NULL,

                                CONSTRAINT fk_review_course
                                    FOREIGN KEY (course_id)
                                        REFERENCES courses(id)
                                        ON DELETE CASCADE,

                                CONSTRAINT fk_review_student
                                    FOREIGN KEY (student_id)
                                        REFERENCES users(id)
                                        ON DELETE CASCADE,

                                CONSTRAINT chk_rating_range
                                    CHECK (rating >= 1 AND rating <= 5),

                                CONSTRAINT uq_student_course_review
                                    UNIQUE (student_id, course_id)
);



-- Тесты и вопросы
CREATE TABLE IF NOT EXISTS quizzes (
                         id BIGSERIAL PRIMARY KEY,
                         title VARCHAR(255) NOT NULL,
                         time_limit INTEGER, -- время в минутах
                         module_id BIGINT,
                         created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                         CONSTRAINT fk_quiz_module
                             FOREIGN KEY (module_id)
                                 REFERENCES modules(id)
                                 ON DELETE SET NULL,

                         CONSTRAINT chk_time_limit_positive
                             CHECK (time_limit IS NULL OR time_limit > 0)
);

CREATE TABLE IF NOT EXISTS questions (
                           id BIGSERIAL PRIMARY KEY,
                           text TEXT NOT NULL,
                           type VARCHAR(20) NOT NULL,
                           quiz_id BIGINT NOT NULL,
                           created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                           CONSTRAINT fk_question_quiz
                               FOREIGN KEY (quiz_id)
                                   REFERENCES quizzes(id)
                                   ON DELETE CASCADE,

                           CONSTRAINT chk_question_type
                               CHECK (type IN ('SINGLE_CHOICE', 'MULTIPLE_CHOICE'))
);


CREATE TABLE IF NOT EXISTS answer_options (
                                id BIGSERIAL PRIMARY KEY,
                                text TEXT NOT NULL,
                                is_correct BOOLEAN NOT NULL DEFAULT FALSE,
                                question_id BIGINT NOT NULL,
                                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                                CONSTRAINT fk_answer_option_question
                                    FOREIGN KEY (question_id)
                                        REFERENCES questions(id)
                                        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS quiz_submissions (
                                  id BIGSERIAL PRIMARY KEY,
                                  score INTEGER NOT NULL,
                                  taken_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                  quiz_id BIGINT NOT NULL,
                                  student_id BIGINT NOT NULL,

                                  CONSTRAINT fk_quiz_submission_quiz
                                      FOREIGN KEY (quiz_id)
                                          REFERENCES quizzes(id)
                                          ON DELETE CASCADE,

                                  CONSTRAINT fk_quiz_submission_student
                                      FOREIGN KEY (student_id)
                                          REFERENCES users(id)
                                          ON DELETE CASCADE,

                                  CONSTRAINT chk_score_non_negative
                                      CHECK (score >= 0),

                                  CONSTRAINT uq_student_quiz
                                      UNIQUE (student_id, quiz_id)
);
