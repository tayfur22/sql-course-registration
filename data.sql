-- fakulteler
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'D korpusu'),
(5, 'Biologiya',        'E korpusu');

-- muellimler
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov',   1),
(2, 'N. İsmayılov', 1),
(3, 'L. Əliyeva',   2),
(4, 'F. Quliyev',   3),
(5, 'S. Rzayeva',   3),
(6, 'E. Babayev',   4),
(7, 'G. Nəsirova',  5);

-- telebeler 
INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova',     'aysel@uni.edu'),
('S102', 'Tural Kərimov',       'tural@uni.edu'),
('S103', 'Leyla Hüseynova',     'leyla@uni.edu'),
('S104', 'Nərmin Hacıyeva',     'nermin@uni.edu'),
('S105', 'Samir Qurbanov',      'samir@uni.edu'),
('S106', 'Ülviyyə Əhmədova',    'ulviyye@uni.edu'),
('S107', 'Rauf Mirzəyev',       'rauf@uni.edu'),
('S108', 'Gülnar İsgəndərova',  'gulnar@uni.edu'),
('S109', 'Vüqar Sultanov',      'vuqar@uni.edu'),
('S110', 'Aytən Babayeva',      'ayten@uni.edu'),
('S111', 'Emin Rəhimov',        'emin@uni.edu'),
('S112', 'Lalə Cabbarova',      'lale@uni.edu'),
('S113', 'Nurlan Hacıyev',      'nurlan@uni.edu'),
('S114', 'Mehriban Qədirova',   'mehriban@uni.edu'),
('S115', 'Anar Əsgərov',        'anar@uni.edu'),
('S116', 'Sevinc Mustafayeva',  'sevinc@uni.edu'),
('S117', 'Tofiq Allahverdiyev', 'tofiq@uni.edu'),
('S118', 'Xədicə Rzayeva',      'xedice@uni.edu'),
('S119', 'Cavid Heydərov',      'cavid@uni.edu'),
('S120', 'Dilarə Əliyeva',      'dilare@uni.edu');

-- telefonlar
INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '050-555-1020'),
('S105', '055-210-3040'),
('S105', '070-210-3041'),
('S106', '051-777-8090'),
('S107', '077-123-4567'),
('S108', '050-908-7766'),
('S109', '055-321-6549'),
('S109', '070-321-6550'),
('S110', '070-654-3210'),
('S111', '051-111-9988'),
('S112', '077-445-6677'),
('S113', '050-889-9001'),
('S114', '055-778-8990'),
('S115', '070-100-2003'),
('S116', '051-200-3004'),
('S117', '077-300-4005'),
('S118', '050-400-5006'),
('S119', '055-500-6007'),
('S120', '070-600-7008');

-- kurslar 
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS205',   'Verilənlər bazası',       3, 1, 2),
('CS310',   'Alqoritmlər',             4, 1, 2),
('MATH101', 'Riyazi analiz',           5, 2, 3),
('MATH201', 'Xətti cəbr',              3, 2, 3),
('ECON110', 'Mikroiqtisadiyyat',       3, 3, 4),
('ECON220', 'Makroiqtisadiyyat',       3, 3, 5),
('PHYS101', 'Ümumi fizika',            4, 4, 6),
('PHYS250', 'Kvant mexanikası',        3, 4, 6),
('BIO101',  'Ümumi biologiya',         4, 5, 7),
('BIO300',  'Genetika',                3, 5, 7);

-- qeydiyyatlar 
-- Payız 2026 
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 85),
('S101', 'ECON220', 'Payız 2026', 74),
('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S102', 'CS310',   'Payız 2026', 72),
('S102', 'MATH101', 'Payız 2026', 70),
('S102', 'ECON110', 'Payız 2026', 60),
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'ECON220', 'Payız 2026', 90),
('S103', 'BIO101',  'Payız 2026', 83),
('S104', 'CS101',   'Payız 2026', 78),
('S104', 'MATH101', 'Payız 2026', 81),
('S104', 'ECON220', 'Payız 2026', 69),
('S104', 'BIO101',  'Payız 2026', 75),
('S105', 'CS205',   'Payız 2026', 93),
('S105', 'CS310',   'Payız 2026', 89),
('S105', 'MATH201', 'Payız 2026', 91),
('S106', 'CS101',   'Payız 2026', 55),
('S106', 'MATH101', 'Payız 2026', 62),
('S107', 'ECON110', 'Payız 2026', 77),
('S107', 'ECON220', 'Payız 2026', 84),
('S107', 'MATH201', 'Payız 2026', 80),
('S108', 'PHYS101', 'Payız 2026', 71),
('S108', 'MATH101', 'Payız 2026', 68),
('S109', 'PHYS101', 'Payız 2026', 86),
('S109', 'MATH201', 'Payız 2026', 79),
('S109', 'CS101',   'Payız 2026', 90),
('S109', 'BIO101',  'Payız 2026', 93),
('S109', 'CS205',   'Payız 2026', 81),
('S110', 'CS310',   'Payız 2026', 58),
('S110', 'CS205',   'Payız 2026', 64),
('S111', 'ECON110', 'Payız 2026', 92),
('S111', 'ECON220', 'Payız 2026', 87),
('S112', 'BIO101',  'Payız 2026', 84),
('S112', 'PHYS101', 'Payız 2026', 77),
('S112', 'MATH201', 'Payız 2026', 69),
('S113', 'CS101',   'Payız 2026', 73),
('S113', 'CS205',   'Payız 2026', 70),
('S114', 'ECON110', 'Payız 2026', 66),
('S114', 'BIO101',  'Payız 2026', 90);

-- Yaz 2026 
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
('S103', 'ECON110', 'Yaz 2026', 82),
('S106', 'CS101',   'Yaz 2026', 48),
('S115', 'PHYS101', 'Yaz 2026', 66),
('S115', 'MATH101', 'Yaz 2026', 73),
('S116', 'CS101',   'Yaz 2026', 82),
('S116', 'ECON110', 'Yaz 2026', 90),
('S117', 'BIO101',  'Yaz 2026', 79),
('S117', 'MATH201', 'Yaz 2026', 85);
