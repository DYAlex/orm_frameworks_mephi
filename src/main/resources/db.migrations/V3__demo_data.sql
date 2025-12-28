INSERT INTO users (name, email, role)
VALUES ('Иван Админов', 'admin@lms.ru', 'ADMIN'),
       ('Петр Преподавателев', 'teacher@lms.ru', 'TEACHER'),
       ('Мария Студентова', 'student1@lms.ru', 'STUDENT'),
       ('Алексей Учеников', 'student2@lms.ru', 'STUDENT'),
       ('Анна Курсова', 'student3@lms.ru', 'STUDENT'),
       ('Сергей Лекторов', 'teacher2@lms.ru', 'TEACHER') ON CONFLICT (email) DO NOTHING;

-- Создаём профили для существующих пользователей
INSERT INTO profiles (bio, avatar_url, contact_info, user_id)
VALUES ('Системный администратор платформы', 'https://example.com/avatars/admin.jpg', 'admin@lms.ru',
        (SELECT id FROM users WHERE email = 'admin@lms.ru')),
       ('Преподаватель Java и Spring с 10-летним опытом', 'https://example.com/avatars/teacher1.jpg', 'teacher@lms.ru',
        (SELECT id FROM users WHERE email = 'teacher@lms.ru')),
       ('Студент 3 курса, изучаю backend-разработку', 'https://example.com/avatars/student1.jpg', '+7-900-123-45-67',
        (SELECT id FROM users WHERE email = 'student1@lms.ru')),
       ('Начинающий фронтенд-разработчик', 'https://example.com/avatars/student2.jpg', 'alexey@mail.ru',
        (SELECT id FROM users WHERE email = 'student2@lms.ru')),
       ('Дизайнер, изучаю программирование', 'https://example.com/avatars/student3.jpg', NULL,
        (SELECT id FROM users WHERE email = 'student3@lms.ru')),
       ('Преподаватель UI/UX дизайна', 'https://example.com/avatars/teacher2.jpg', 'sergey@figma.com',
        (SELECT id FROM users WHERE email = 'teacher2@lms.ru')) ON CONFLICT (user_id) DO NOTHING;

-- Категории
INSERT INTO categories (name)
VALUES ('Программирование'),
       ('Веб-разработка'),
       ('Мобильная разработка'),
       ('Дизайн и UX/UI'),
       ('Базы данных'),
       ('DevOps и инфраструктура'),
       ('Алгоритмы и структуры данных'),
       ('Искусственный интеллект'),
       ('Кибербезопасность'),
       ('Тестирование ПО') ON CONFLICT (name) DO NOTHING;

-- Вставка тестовых курсов
INSERT INTO courses (title, description, teacher_id, category_id, start_date, duration)
VALUES ('Java для начинающих', 'Основы Java, ООП, коллекции, многопоточность. Курс для новичков.',
    (SELECT id FROM users WHERE email = 'teacher@lms.ru'),
    (SELECT id FROM categories WHERE name = 'Программирование'),
    CURRENT_DATE + INTERVAL '7 days', 60),

    ('Spring Boot практика', 'Создание REST API, работа с БД, безопасность, тестирование на Spring Boot.',
    (SELECT id FROM users WHERE email = 'teacher@lms.ru'),
    (SELECT id FROM categories WHERE name = 'Веб-разработка'),
    CURRENT_DATE + INTERVAL '14 days', 90),

    ('Веб-дизайн с нуля', 'Figma, UI/UX принципы, адаптивный дизайн, прототипирование.',
    (SELECT id FROM users WHERE email = 'teacher2@lms.ru'),
    (SELECT id FROM categories WHERE name = 'Дизайн и UX/UI'),
    CURRENT_DATE + INTERVAL '5 days', 45),

    ('PostgreSQL для разработчиков', 'SQL запросы, индексы, транзакции, оптимизация производительности.',
    (SELECT id FROM users WHERE email = 'teacher@lms.ru'),
    (SELECT id FROM categories WHERE name = 'Базы данных'),
    CURRENT_DATE - INTERVAL '30 days', 30),

    ('DevOps основы', 'Docker, CI/CD, мониторинг, облачные сервисы.',
    (SELECT id FROM users WHERE email = 'admin@lms.ru'),
    (SELECT id FROM categories WHERE name = 'DevOps и инфраструктура'),
    CURRENT_DATE + INTERVAL '21 days', 120),

    ('Алгоритмы на Python', 'Структуры данных, сложность алгоритмов, решение задач.',
    (SELECT id FROM users WHERE email = 'teacher@lms.ru'),
    (SELECT id FROM categories WHERE name = 'Алгоритмы и структуры данных'),                                                   CURRENT_DATE, 75)
    ON CONFLICT DO NOTHING;

-- Модули
-- Модули для курса "Java для начинающих" (id=1)
INSERT INTO modules (title, order_index, course_id) VALUES
    ('Введение в Java', 1, 1),
    ('Основы синтаксиса', 2, 1),
    ('Объектно-ориентированное программирование', 3, 1),
    ('Коллекции и Generics', 4, 1),
    ('Исключения и отладка', 5, 1);

-- Модули для курса "Spring Boot практика" (id=2)
INSERT INTO modules (title, order_index, course_id) VALUES
    ('Введение в Spring Framework', 1, 2),
    ('Spring Boot настройка', 2, 2),
    ('Spring Data JPA и БД', 3, 2),
    ('REST API разработка', 4, 2),
    ('Безопасность (Spring Security)', 5, 2),
    ('Тестирование и деплой', 6, 2);

-- Модули для курса "Веб-дизайн с нуля" (id=3)
INSERT INTO modules (title, order_index, course_id) VALUES
    ('Основы дизайна', 1, 3),
    ('Работа в Figma', 2, 3),
    ('UI/UX принципы', 3, 3),
    ('Адаптивный дизайн', 4, 3),
    ('Прототипирование', 5, 3);

-- Модули для других курсов (по 2-3 модуля на курс для разнообразия)
INSERT INTO modules (title, order_index, course_id) VALUES
    ('Введение в PostgreSQL', 1, 4),
    ('SQL запросы', 2, 4),
    ('Транзакции и оптимизация', 3, 4),
    ('Основы DevOps', 1, 5),
    ('Контейнеризация с Docker', 2, 5),
    ('Введение в алгоритмы', 1, 6),
    ('Структуры данных', 2, 6);

-- Уроки для модуля "Введение в Java" (id=1)
INSERT INTO lessons (title, content, module_id) VALUES
    ('Что такое Java?', 'История Java, JVM, JDK, JRE.', 1),
    ('Установка JDK и настройка среды', 'Как установить Java, переменные окружения.', 1),
    ('Первая программа: Hello World', 'Создание, компиляция и запуск программы.', 1);

-- Уроки для модуля "Основы синтаксиса" (id=2)
INSERT INTO lessons (title, content, module_id) VALUES
    ('Типы данных и переменные', 'Примитивные и ссылочные типы.', 2),
    ('Операторы и выражения', 'Арифметические, логические операторы.', 2),
    ('Условные конструкции', 'if-else, switch-case.', 2),
    ('Циклы', 'for, while, do-while.', 2);

-- Уроки для модуля "ООП" (id=3)
INSERT INTO lessons (title, content, module_id) VALUES
    ('Классы и объекты', 'Создание классов, конструкторы.', 3),
    ('Наследование и полиморфизм', 'extends, super, переопределение методов.', 3),
    ('Интерфейсы и абстрактные классы', 'Различия и применение.', 3),
    ('Инкапсуляция и модификаторы доступа', 'private, protected, public.', 3);

-- Уроки для модуля "Коллекции и Generics" (id=4)
INSERT INTO lessons (title, content, module_id) VALUES
    ('ArrayList и LinkedList', 'Списки в Java, различия.', 4),
    ('HashMap и HashSet', 'Хэш-таблицы и множества.', 4),
    ('Generics основы', 'Типизированные классы и методы.', 4);

-- Уроки для курса Spring Boot (первые 3 модуля)
INSERT INTO lessons (title, content, module_id) VALUES
    ('Архитектура Spring', 'IoC, DI, Spring контекст.', 6),
    ('Создание Spring Boot проекта', 'Spring Initializr, структура.', 6),
    ('Конфигурация приложения', 'application.properties, yaml.', 7),
    ('Работа с базой данных', 'DataSource, JPA настройка.', 8),
    ('Сущности и репозитории', '@Entity, JPA репозитории.', 8),
    ('REST контроллеры', '@RestController, @RequestMapping.', 9);

-- Уроки для курса Веб-дизайн
INSERT INTO lessons (title, content, module_id) VALUES
    ('Принципы хорошего дизайна', 'Контраст, выравнивание, повторение.', 11),
    ('Интерфейс Figma', 'Панели, инструменты, плагины.', 12),
    ('Цветовые палитры', 'Теория цвета, гармоничные сочетания.', 13),
    ('Типографика', 'Шрифты, кернинг, интерлиньяж.', 13),
    ('Адаптивная верстка', 'Медиа-запросы, mobile-first.', 14),
    ('Создание кликабельного прототипа', 'Компоненты, авто-лайаут.', 15);

-- Задания
-- Задания для уроков курса Java (первые 5 уроков)
INSERT INTO assignments (title, description, due_date, max_score, lesson_id) VALUES
                                                                                 ('Практика: Hello World',
                                                                                  'Создайте программу, которая выводит ваше имя и текущую дату. Добавьте комментарии к коду.',
                                                                                  CURRENT_DATE + INTERVAL '7 days', 10, 3),

                                                                                 ('Калькулятор на Java',
                                                                                  'Создайте простой калькулятор с операциями +, -, *, /. Используйте Scanner для ввода.',
                                                                                  CURRENT_DATE + INTERVAL '10 days', 15, 4),

                                                                                 ('Управление потоком выполнения',
                                                                                  'Напишите программу, которая определяет, является ли число простым. Используйте циклы и условия.',
                                                                                  CURRENT_DATE + INTERVAL '14 days', 20, 5),

                                                                                 ('Класс "Студент"',
                                                                                  'Создайте класс Student с полями name, age, grade. Добавьте методы для изменения оценок.',
                                                                                  CURRENT_DATE + INTERVAL '21 days', 25, 8),

                                                                                 ('Наследование: Фигуры',
                                                                                  'Создайте иерархию классов Shape -> Circle, Rectangle. Реализуйте расчет площади.',
                                                                                  CURRENT_DATE + INTERVAL '28 days', 30, 9);

-- Задания для Spring Boot курса
INSERT INTO assignments (title, description, due_date, max_score, lesson_id) VALUES
                                                                                 ('Настройка Spring Boot проекта',
                                                                                  'Создайте проект через Spring Initializr с зависимостями: Web, Data JPA, PostgreSQL.',
                                                                                  CURRENT_DATE + INTERVAL '5 days', 15, 17),

                                                                                 ('REST API для заметок',
                                                                                  'Создайте CRUD API для сущности Note. Используйте @RestController, ResponseEntity.',
                                                                                  CURRENT_DATE + INTERVAL '12 days', 25, 21);

-- Задания для курса Веб-дизайн
INSERT INTO assignments (title, description, due_date, max_score, lesson_id) VALUES
                                                                                 ('Дизайн лендинга',
                                                                                  'Создайте в Figma дизайн лендинга для IT-курсов. Используйте сетку, компоненты.',
                                                                                  CURRENT_DATE + INTERVAL '8 days', 20, 18),

                                                                                 ('Адаптивный макет',
                                                                                  'Спроектируйте адаптивную страницу для мобильных и десктопных устройств.',
                                                                                  CURRENT_DATE + INTERVAL '15 days', 25, 20);

-- Студент 1 сдал задание 1 (Hello World)
INSERT INTO submissions (content, score, feedback, assignment_id, student_id, submitted_at) VALUES
    ('public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Мое имя: Мария");
        System.out.println("Текущая дата: " + java.time.LocalDate.now());
    }
}', 9, 'Хорошо, но можно было добавить больше комментариев.', 1,
     (SELECT id FROM users WHERE email = 'student1@lms.ru'),
     CURRENT_TIMESTAMP - INTERVAL '2 days')
    ON CONFLICT (student_id, assignment_id) DO NOTHING;

-- Студент 2 сдал задание 1
INSERT INTO submissions (content, score, feedback, assignment_id, student_id, submitted_at) VALUES
    ('// Программа вывода имени и даты
import java.time.LocalDate;

public class Task1 {
    public static void main(String[] args) {
        String name = "Алексей";
        LocalDate today = LocalDate.now();
        System.out.println("Имя: " + name);
        System.out.println("Дата: " + today);
    }
}', 10, 'Отлично! Чистый код, хорошие комментарии.', 1,
     (SELECT id FROM users WHERE email = 'student2@lms.ru'),
     CURRENT_TIMESTAMP - INTERVAL '1 day')
    ON CONFLICT (student_id, assignment_id) DO NOTHING;

-- Студент 1 сдал задание 2 (Калькулятор)
INSERT INTO submissions (content, score, assignment_id, student_id, submitted_at) VALUES
    ('import java.util.Scanner;

public class Calculator {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("Введите первое число: ");
        double a = scanner.nextDouble();
        // ... остальной код калькулятора
    }
}', NULL, 2,
     (SELECT id FROM users WHERE email = 'student1@lms.ru'),
     CURRENT_TIMESTAMP - INTERVAL '5 hours')
    ON CONFLICT (student_id, assignment_id) DO NOTHING;

-- Студент 3 сдал задание по дизайну
INSERT INTO submissions (content, score, feedback, assignment_id, student_id, submitted_at) VALUES
    ('Ссылка на Figma проект: https://figma.com/file/abc123
В проекте реализован лендинг для IT-курсов с:
1. Адаптивной сеткой
2. Темной и светлой темами
3. Интерактивными элементами', 18, 'Интересный подход с темами, но можно улучшить типографику.', 9,
     (SELECT id FROM users WHERE email = 'student3@lms.ru'),
     CURRENT_TIMESTAMP - INTERVAL '3 days')
    ON CONFLICT (student_id, assignment_id) DO NOTHING;

-- Студент 2 сдал Spring Boot задание (еще не оценено)
INSERT INTO submissions (content, assignment_id, student_id, submitted_at) VALUES
    ('GitHub репозиторий: https://github.com/student2/spring-notes-api
Проект включает:
- CRUD операции для Note
- Валидацию входных данных
- Глобальную обработку ошибок
- Тесты для контроллеров', 6,
     (SELECT id FROM users WHERE email = 'student2@lms.ru'),
     CURRENT_TIMESTAMP - INTERVAL '1 hour')
    ON CONFLICT (student_id, assignment_id) DO NOTHING;



-- Теги
-- Создание тегов
INSERT INTO tags (name) VALUES
                            ('java'),
                            ('spring'),
                            ('spring-boot'),
                            ('backend'),
                            ('web-development'),
                            ('database'),
                            ('postgresql'),
                            ('design'),
                            ('ui-ux'),
                            ('figma'),
                            ('devops'),
                            ('docker'),
                            ('algorithms'),
                            ('python'),
                            ('programming'),
                            ('beginner'),
                            ('advanced'),
                            ('practice'),
                            ('theory'),
                            ('online-course')
    ON CONFLICT (name) DO NOTHING;

-- Привязка тегов к курсам
-- Курс 1: Java для начинающих
INSERT INTO course_tag (course_id, tag_id) VALUES
                                               (1, (SELECT id FROM tags WHERE name = 'java')),
                                               (1, (SELECT id FROM tags WHERE name = 'programming')),
                                               (1, (SELECT id FROM tags WHERE name = 'beginner')),
                                               (1, (SELECT id FROM tags WHERE name = 'practice'));

-- Курс 2: Spring Boot практика
INSERT INTO course_tag (course_id, tag_id) VALUES
                                               (2, (SELECT id FROM tags WHERE name = 'java')),
                                               (2, (SELECT id FROM tags WHERE name = 'spring')),
                                               (2, (SELECT id FROM tags WHERE name = 'spring-boot')),
                                               (2, (SELECT id FROM tags WHERE name = 'backend')),
                                               (2, (SELECT id FROM tags WHERE name = 'web-development'));

-- Курс 3: Веб-дизайн с нуля
INSERT INTO course_tag (course_id, tag_id) VALUES
                                               (3, (SELECT id FROM tags WHERE name = 'design')),
                                               (3, (SELECT id FROM tags WHERE name = 'ui-ux')),
                                               (3, (SELECT id FROM tags WHERE name = 'figma')),
                                               (3, (SELECT id FROM tags WHERE name = 'beginner'));

-- Курс 4: PostgreSQL для разработчиков
INSERT INTO course_tag (course_id, tag_id) VALUES
                                               (4, (SELECT id FROM tags WHERE name = 'database')),
                                               (4, (SELECT id FROM tags WHERE name = 'postgresql')),
                                               (4, (SELECT id FROM tags WHERE name = 'backend'));

-- Курс 5: DevOps основы
INSERT INTO course_tag (course_id, tag_id) VALUES
                                               (5, (SELECT id FROM tags WHERE name = 'devops')),
                                               (5, (SELECT id FROM tags WHERE name = 'docker')),
                                               (5, (SELECT id FROM tags WHERE name = 'advanced'));

-- Курс 6: Алгоритмы на Python
INSERT INTO course_tag (course_id, tag_id) VALUES
                                               (6, (SELECT id FROM tags WHERE name = 'python')),
                                               (6, (SELECT id FROM tags WHERE name = 'algorithms')),
                                               (6, (SELECT id FROM tags WHERE name = 'programming')),
                                               (6, (SELECT id FROM tags WHERE name = 'theory'));

-- Отзывы для курса "Java для начинающих" (id=1)
INSERT INTO course_reviews (rating, comment, course_id, student_id, created_at) VALUES
                                                                                    (5, 'Отличный курс для старта! Все объясняется понятно, много практических заданий.', 1,
                                                                                     (SELECT id FROM users WHERE email = 'student1@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '10 days'),

                                                                                    (4, 'Хороший курс, но хотелось бы больше примеров из реальных проектов.', 1,
                                                                                     (SELECT id FROM users WHERE email = 'student2@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '7 days'),

                                                                                    (5, 'Преподаватель отлично объясняет сложные темы. Рекомендую!', 1,
                                                                                     (SELECT id FROM users WHERE email = 'student3@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '5 days');

-- Отзывы для курса "Spring Boot практика" (id=2)
INSERT INTO course_reviews (rating, comment, course_id, student_id, created_at) VALUES
                                                                                    (5, 'Лучший курс по Spring Boot! После него смог устроиться на работу junior разработчиком.', 2,
                                                                                     (SELECT id FROM users WHERE email = 'student1@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '14 days'),

                                                                                    (3, 'Много теории, мало практики. Хотелось бы больше живых примеров.', 2,
                                                                                     (SELECT id FROM users WHERE email = 'student2@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '12 days');

-- Отзывы для курса "Веб-дизайн с нуля" (id=3)
INSERT INTO course_reviews (rating, comment, course_id, student_id, created_at) VALUES
                                                                                    (5, 'Курс изменил мое представление о дизайне. Figma - мощный инструмент!', 3,
                                                                                     (SELECT id FROM users WHERE email = 'student3@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '8 days'),

                                                                                    (4, 'Хорошо структурированный материал, но не хватает feedback по домашним заданиям.', 3,
                                                                                     (SELECT id FROM users WHERE email = 'student2@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '6 days');

-- Отзывы для курса "PostgreSQL для разработчиков" (id=4)
INSERT INTO course_reviews (rating, comment, course_id, student_id, created_at) VALUES
                                                                                    (5, 'После курса начал писать оптимизированные запросы. Вижу разницу в производительности!', 4,
                                                                                     (SELECT id FROM users WHERE email = 'student1@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '20 days'),

                                                                                    (2, 'Слишком сложно для новичков. Не хватает базовых объяснений.', 4,
                                                                                     (SELECT id FROM users WHERE email = 'student2@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '18 days'),

                                                                                    (4, 'Много полезной информации по индексам и транзакциям.', 4,
                                                                                     (SELECT id FROM users WHERE email = 'student3@lms.ru'),
                                                                                     CURRENT_TIMESTAMP - INTERVAL '15 days');

-- Отзывы для курса "Алгоритмы на Python" (id=6)
INSERT INTO course_reviews (rating, comment, course_id, student_id) VALUES
    (5, 'Помогло пройти собеседование в крупную IT компанию. Спасибо!', 6,
     (SELECT id FROM users WHERE email = 'student1@lms.ru'));


-- Записи студентов на курсы (критерий 4 - запись на курс)
-- Студент 1 записан на 3 курса
INSERT INTO enrollments (user_id, course_id, enroll_date, status) VALUES
                                                                      ((SELECT id FROM users WHERE email = 'student1@lms.ru'), 1,
                                                                       CURRENT_TIMESTAMP - INTERVAL '30 days', 'ACTIVE'),
                                                                      ((SELECT id FROM users WHERE email = 'student1@lms.ru'), 2,
                                                                       CURRENT_TIMESTAMP - INTERVAL '25 days', 'ACTIVE'),
                                                                      ((SELECT id FROM users WHERE email = 'student1@lms.ru'), 4,
                                                                       CURRENT_TIMESTAMP - INTERVAL '40 days', 'COMPLETED'),
                                                                      ((SELECT id FROM users WHERE email = 'student1@lms.ru'), 6,
                                                                       CURRENT_TIMESTAMP - INTERVAL '15 days', 'ACTIVE')
    ON CONFLICT (user_id, course_id) DO NOTHING;

-- Студент 2 записан на 4 курса
INSERT INTO enrollments (user_id, course_id, enroll_date, status) VALUES
                                                                      ((SELECT id FROM users WHERE email = 'student2@lms.ru'), 1,
                                                                       CURRENT_TIMESTAMP - INTERVAL '28 days', 'ACTIVE'),
                                                                      ((SELECT id FROM users WHERE email = 'student2@lms.ru'), 3,
                                                                       CURRENT_TIMESTAMP - INTERVAL '20 days', 'ACTIVE'),
                                                                      ((SELECT id FROM users WHERE email = 'student2@lms.ru'), 4,
                                                                       CURRENT_TIMESTAMP - INTERVAL '35 days', 'DROPPED'),
                                                                      ((SELECT id FROM users WHERE email = 'student2@lms.ru'), 6,
                                                                       CURRENT_TIMESTAMP - INTERVAL '10 days', 'ACTIVE')
    ON CONFLICT (user_id, course_id) DO NOTHING;

-- Студент 3 записан на 2 курса
INSERT INTO enrollments (user_id, course_id, enroll_date, status) VALUES
                                                                      ((SELECT id FROM users WHERE email = 'student3@lms.ru'), 1,
                                                                       CURRENT_TIMESTAMP - INTERVAL '22 days', 'ACTIVE'),
                                                                      ((SELECT id FROM users WHERE email = 'student3@lms.ru'), 3,
                                                                       CURRENT_TIMESTAMP - INTERVAL '18 days', 'ACTIVE')
    ON CONFLICT (user_id, course_id) DO NOTHING;

-- Преподаватели тоже могут быть записаны на курсы (как студенты)
INSERT INTO enrollments (user_id, course_id, enroll_date, status) VALUES
                                                                      ((SELECT id FROM users WHERE email = 'teacher@lms.ru'), 5,
                                                                       CURRENT_TIMESTAMP - INTERVAL '5 days', 'ACTIVE'),
                                                                      ((SELECT id FROM users WHERE email = 'teacher2@lms.ru'), 6,
                                                                       CURRENT_TIMESTAMP - INTERVAL '8 days', 'ACTIVE')
    ON CONFLICT (user_id, course_id) DO NOTHING;

-- Админ записан на курс DevOps
INSERT INTO enrollments (user_id, course_id, enroll_date, status) VALUES
    ((SELECT id FROM users WHERE email = 'admin@lms.ru'), 5,
     CURRENT_TIMESTAMP - INTERVAL '2 days', 'ACTIVE')
    ON CONFLICT (user_id, course_id) DO NOTHING;

-- Тесты для модулей курса Java
INSERT INTO quizzes (title, time_limit, module_id) VALUES
                                                       ('Тест по основам Java', 30, 1),
                                                       ('Тест по ООП в Java', 45, 3),
                                                       ('Итоговый тест по Java', 60, 5);

-- Тесты для модулей курса Spring Boot
INSERT INTO quizzes (title, time_limit, module_id) VALUES
                                                       ('Тест по Spring Framework', 30, 6),
                                                       ('Тест по Spring Data JPA', 40, 8),
                                                       ('Итоговый тест по Spring Boot', 90, 11);

-- Тесты для курса Веб-дизайн
INSERT INTO quizzes (title, time_limit, module_id) VALUES
                                                       ('Тест по основам дизайна', 25, 11),
                                                       ('Тест по Figma', 30, 12);

-- Самостоятельный тест (без модуля)
INSERT INTO quizzes (title, time_limit) VALUES
    ('Входной тест по программированию', 45);

-- Вопросы для теста "Тест по основам Java" (id=1)
INSERT INTO questions (text, type, quiz_id) VALUES
                                                ('Что такое JVM?', 'SINGLE_CHOICE', 1),
                                                ('Какие примитивные типы данных есть в Java?', 'MULTIPLE_CHOICE', 1),
                                                ('Что выведет код: System.out.println(5 + "5")?', 'SINGLE_CHOICE', 1),
                                                ('Какие ключевые слова используются для наследования в Java?', 'SINGLE_CHOICE', 1),
                                                ('Что такое сборщик мусора (Garbage Collector)?', 'SINGLE_CHOICE', 1);

-- Вопросы для теста "Тест по ООП в Java" (id=2)
INSERT INTO questions (text, type, quiz_id) VALUES
                                                ('Что такое инкапсуляция?', 'SINGLE_CHOICE', 2),
                                                ('Какие принципы ООП вы знаете?', 'MULTIPLE_CHOICE', 2),
                                                ('Чем отличается абстрактный класс от интерфейса?', 'SINGLE_CHOICE', 2),
                                                ('Что такое полиморфизм?', 'SINGLE_CHOICE', 2),
                                                ('Для чего используется ключевое слово "super"?', 'MULTIPLE_CHOICE', 2);

-- Вопросы для теста "Тест по Spring Framework" (id=4)
INSERT INTO questions (text, type, quiz_id) VALUES
                                                ('Что такое Dependency Injection?', 'SINGLE_CHOICE', 4),
                                                ('Какие Spring модули вы знаете?', 'MULTIPLE_CHOICE', 4),
                                                ('Что такое Spring Bean?', 'SINGLE_CHOICE', 4),
                                                ('Как работает Spring AOP?', 'SINGLE_CHOICE', 4),
                                                ('Какие scope бинов есть в Spring?', 'MULTIPLE_CHOICE', 4);

-- Вопросы для входного теста по программированию (id=9)
INSERT INTO questions (text, type, quiz_id) VALUES
                                                ('Что такое алгоритм?', 'SINGLE_CHOICE', 9),
                                                ('Какие структуры данных вы знаете?', 'MULTIPLE_CHOICE', 9),
                                                ('Что такое Big O notation?', 'SINGLE_CHOICE', 9),
                                                ('Для чего нужны рекурсивные функции?', 'SINGLE_CHOICE', 9);


-- Варианты ответов для вопроса "Что такое JVM?" (id=1, SINGLE_CHOICE)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('Виртуальная машина Java', true, 1),
                                                               ('Компилятор Java', false, 1),
                                                               ('Библиотека классов Java', false, 1),
                                                               ('Среда разработки для Java', false, 1);

-- Варианты для вопроса "Какие примитивные типы данных есть в Java?" (id=2, MULTIPLE_CHOICE)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('int', true, 2),
                                                               ('String', false, 2),  -- String НЕ примитивный!
                                                               ('boolean', true, 2),
                                                               ('float', true, 2),
                                                               ('ArrayList', false, 2),  -- ArrayList НЕ примитивный!
                                                               ('char', true, 2),
                                                               ('Object', false, 2);  -- Object НЕ примитивный!

-- Варианты для вопроса "Что выведет код: System.out.println(5 + "5")?" (id=3)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('55', true, 3),  -- конкатенация строк
                                                               ('10', false, 3),
                                                               ('Ошибку компиляции', false, 3),
                                                               ('5', false, 3);

-- Варианты для вопроса "Какие ключевые слова используются для наследования в Java?" (id=4)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('extends', true, 4),
                                                               ('inherits', false, 4),
                                                               ('implements', false, 4),  -- implements для интерфейсов
                                                               ('super', false, 4);  -- super для доступа к родительскому классу

-- Варианты для вопроса о сборщике мусора (id=5)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('Автоматическое управление памятью', true, 5),
                                                               ('Ручное управление памятью', false, 5),
                                                               ('Оптимизация кода', false, 5),
                                                               ('Компиляция байт-кода', false, 5);

-- Варианты для вопросов по Spring (id=6-10)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('Внедрение зависимостей', true, 6),
                                                               ('Создание объектов', false, 6),
                                                               ('Управление транзакциями', false, 6),
                                                               ('Кэширование данных', false, 6),
                                                               ('Spring Core', true, 7),
                                                               ('Spring MVC', true, 7),
                                                               ('Spring Data', true, 7),
                                                               ('Spring Boot', true, 7),
                                                               ('Java Bean в Spring контексте', true, 8),
                                                               ('Класс с аннотацией @Component', false, 8),
                                                               ('Объект, созданный через new', false, 8),
                                                               ('Синглтон', false, 8);

-- Варианты для входного теста (id=11-14)
INSERT INTO answer_options (text, is_correct, question_id) VALUES
                                                               ('Последовательность шагов для решения задачи', true, 11),
                                                               ('Язык программирования', false, 11),
                                                               ('Фреймворк', false, 11),
                                                               ('База данных', false, 11),
                                                               ('Массив', true, 12),
                                                               ('Список', true, 12),
                                                               ('Очередь', true, 12),
                                                               ('Класс', false, 12),  -- класс - это не структура данных
                                                               ('Мера сложности алгоритма', true, 13),
                                                               ('Тип данных', false, 13),
                                                               ('Синтаксис языка', false, 13),
                                                               ('Паттерн проектирования', false, 13),
                                                               ('Для решения задач, которые можно разбить на подзадачи', true, 14),
                                                               ('Для ускорения работы программы', false, 14),
                                                               ('Для экономии памяти', false, 14),
                                                               ('Для красоты кода', false, 14);

-- Результаты тестов для студента 1
INSERT INTO quiz_submissions (score, taken_at, quiz_id, student_id) VALUES
                                                                        (85, CURRENT_TIMESTAMP - INTERVAL '20 days', 1,
                                                                         (SELECT id FROM users WHERE email = 'student1@lms.ru')),
                                                                        (90, CURRENT_TIMESTAMP - INTERVAL '15 days', 2,
                                                                         (SELECT id FROM users WHERE email = 'student1@lms.ru')),
                                                                        (92, CURRENT_TIMESTAMP - INTERVAL '10 days', 3,
                                                                         (SELECT id FROM users WHERE email = 'student1@lms.ru')),
                                                                        (78, CURRENT_TIMESTAMP - INTERVAL '5 days', 4,
                                                                         (SELECT id FROM users WHERE email = 'student1@lms.ru')),
                                                                        (95, CURRENT_TIMESTAMP - INTERVAL '2 days', 9,
                                                                         (SELECT id FROM users WHERE email = 'student1@lms.ru'))
    ON CONFLICT (student_id, quiz_id) DO NOTHING;

-- Результаты тестов для студента 2
INSERT INTO quiz_submissions (score, taken_at, quiz_id, student_id) VALUES
                                                                        (70, CURRENT_TIMESTAMP - INTERVAL '18 days', 1,
                                                                         (SELECT id FROM users WHERE email = 'student2@lms.ru')),
                                                                        (65, CURRENT_TIMESTAMP - INTERVAL '12 days', 2,
                                                                         (SELECT id FROM users WHERE email = 'student2@lms.ru')),
                                                                        (88, CURRENT_TIMESTAMP - INTERVAL '8 days', 7,
                                                                         (SELECT id FROM users WHERE email = 'student2@lms.ru')),
                                                                        (92, CURRENT_TIMESTAMP - INTERVAL '3 days', 8,
                                                                         (SELECT id FROM users WHERE email = 'student2@lms.ru')),
                                                                        (60, CURRENT_TIMESTAMP - INTERVAL '1 day', 9,
                                                                         (SELECT id FROM users WHERE email = 'student2@lms.ru'))
    ON CONFLICT (student_id, quiz_id) DO NOTHING;

-- Результаты тестов для студента 3
INSERT INTO quiz_submissions (score, taken_at, quiz_id, student_id) VALUES
                                                                        (75, CURRENT_TIMESTAMP - INTERVAL '16 days', 1,
                                                                         (SELECT id FROM users WHERE email = 'student3@lms.ru')),
                                                                        (80, CURRENT_TIMESTAMP - INTERVAL '7 days', 7,
                                                                         (SELECT id FROM users WHERE email = 'student3@lms.ru')),
                                                                        (85, CURRENT_TIMESTAMP - INTERVAL '4 days', 8,
                                                                         (SELECT id FROM users WHERE email = 'student3@lms.ru'))
    ON CONFLICT (student_id, quiz_id) DO NOTHING;

-- Преподаватель тоже прошел тест
INSERT INTO quiz_submissions (score, taken_at, quiz_id, student_id) VALUES
    (100, CURRENT_TIMESTAMP - INTERVAL '1 day', 9,
     (SELECT id FROM users WHERE email = 'teacher@lms.ru'))
    ON CONFLICT (student_id, quiz_id) DO NOTHING;
