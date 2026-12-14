-- Nümunə məlumatlar

-- Əvvəl istinad olunan cədvəllərə məlumat əlavə edirik.

-- Fakültələr
INSERT INTO departments (dept_name, building) VALUES
    ('Kompüter elmləri', 'A korpusu'),
    ('Riyaziyyat', 'C korpusu'),
    ('İqtisadiyyat', 'B korpusu'),
    ('Fizika', 'D korpusu'),
    ('Mühəndislik', 'E korpusu');

-- Müəllimlər
INSERT INTO instructors (full_name, email, dept_id) VALUES
    ('R. Həsənov', 'r.hasanov@uni.edu', 1),
    ('L. Əliyeva', 'l.aliyeva@uni.edu', 2),
    ('N. İsmayılov', 'n.ismayilov@uni.edu', 1),
    ('F. Quliyev', 'f.quliyev@uni.edu', 3),
    ('E. Məmmədov', 'e.mammadov@uni.edu', 2),
    ('S. Rəhimova', 's.rahimova@uni.edu', 4),
    ('T. Nəsirov', 't.nasirov@uni.edu', 5),
    ('G. Bağırova', 'g.bagirova@uni.edu', 3);

-- Tələbələr. S116 heç bir kursa yazılmayıb.
INSERT INTO students (student_id, full_name, email, enrollment_date) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel@uni.edu', '2024-09-15'),
    ('S102', 'Tural Kərimov', 'tural@uni.edu', '2024-09-15'),
    ('S103', 'Leyla Hüseynova', 'leyla@uni.edu', '2024-09-15'),
    ('S104', 'Anar Qasımov', 'anar@uni.edu', '2024-09-15'),
    ('S105', 'Nigar Əlizadə', 'nigar@uni.edu', '2024-09-16'),
    ('S106', 'Elvin Rzayev', 'elvin@uni.edu', '2024-09-16'),
    ('S107', 'Aydan Səfərova', 'aydan@uni.edu', '2025-09-15'),
    ('S108', 'Kamran Babayev', 'kamran@uni.edu', '2025-09-15'),
    ('S109', 'Günel Cəfərova', 'gunel@uni.edu', '2025-09-15'),
    ('S110', 'Rəşad Mustafayev', 'rashad@uni.edu', '2025-09-15'),
    ('S111', 'Səbinə Orucova', 'sabina@uni.edu', '2025-09-16'),
    ('S112', 'Fərid Əhmədov', 'farid@uni.edu', '2025-09-16'),
    ('S113', 'Arzu Nəbiyeva', 'arzu@uni.edu', '2026-09-15'),
    ('S114', 'Orxan Şükürov', 'orxan@uni.edu', '2026-09-15'),
    ('S115', 'Zəhra Məlikova', 'zahra@uni.edu', '2026-09-15'),
    ('S116', 'Murad Ələkbərov', 'murad@uni.edu', '2026-09-15');

-- Telefon nömrələri
INSERT INTO student_phones (student_id, phone_number) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-234-5678'),
    ('S104', '055-234-5678'),
    ('S105', '051-345-6789'),
    ('S106', '070-456-7890'),
    ('S107', '077-567-8901'),
    ('S108', '050-678-9012'),
    ('S109', '055-789-0123'),
    ('S109', '070-789-0123'),
    ('S110', '051-890-1234'),
    ('S111', '077-901-2345'),
    ('S112', '050-321-6547'),
    ('S113', '055-432-7658'),
    ('S114', '070-543-8769'),
    ('S115', '051-654-9870'),
    ('S116', '077-765-0981');

-- Kurslar. PHYS305 üçün qeydiyyat yoxdur.
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205', 'Verilənlər bazası', 3, 1, 3),
    ('CS301', 'Alqoritmlər və məlumat strukturları', 5, 1, 1),
    ('CS310', 'Əməliyyat sistemləri', 4, 1, 3),
    ('MATH201', 'Xətti cəbr', 3, 2, 2),
    ('MATH204', 'Ehtimal nəzəriyyəsi', 4, 2, 5),
    ('MATH102', 'Riyazi analiz', 5, 2, 2),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
    ('ECON210', 'Makroiqtisadiyyat', 3, 3, 8),
    ('PHYS101', 'Ümumi fizika', 4, 4, 6),
    ('PHYS305', 'Kvant mexanikası', 4, 4, 6),
    ('ENG201', 'Mühəndislik mexanikası', 3, 5, 7);

-- Yaz və Payız 2026 qeydiyyatları
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
    -- S101 (Payız 2026-da 4 kurs)
    ('S101', 'CS101', 'Payız 2026', 91),
    ('S101', 'MATH201', 'Payız 2026', 78),
    ('S101', 'CS205', 'Payız 2026', 86),
    ('S101', 'MATH204', 'Payız 2026', 84),
    ('S101', 'ECON110', 'Yaz 2026', 89),

    -- S102
    ('S102', 'CS101', 'Payız 2026', 65),
    ('S102', 'CS205', 'Payız 2026', 88),
    ('S102', 'CS301', 'Yaz 2026', 74),

    -- S103
    ('S103', 'MATH201', 'Payız 2026', 95),
    ('S103', 'ECON110', 'Yaz 2026', 82),
    ('S103', 'ECON210', 'Payız 2026', 90),

    -- S104 (Payız 2026-da 4 kurs)
    ('S104', 'CS101', 'Payız 2026', 83),
    ('S104', 'CS205', 'Payız 2026', 79),
    ('S104', 'CS301', 'Payız 2026', 88),
    ('S104', 'MATH102', 'Payız 2026', 76),

    -- S105 (Payız 2026-da 4 kurs)
    ('S105', 'CS205', 'Payız 2026', 94),
    ('S105', 'CS310', 'Payız 2026', 91),
    ('S105', 'MATH201', 'Payız 2026', 87),
    ('S105', 'PHYS101', 'Payız 2026', 85),
    ('S105', 'CS101', 'Yaz 2026', 92),

    -- S106
    ('S106', 'CS101', 'Payız 2026', 71),
    ('S106', 'PHYS101', 'Payız 2026', 68),
    ('S106', 'ENG201', 'Yaz 2026', 75),

    -- S107
    ('S107', 'MATH201', 'Payız 2026', 88),
    ('S107', 'MATH204', 'Payız 2026', 92),
    ('S107', 'ECON110', 'Yaz 2026', 85),

    -- S108
    ('S108', 'CS301', 'Payız 2026', 62),
    ('S108', 'CS310', 'Payız 2026', 69),
    ('S108', 'MATH102', 'Yaz 2026', 64),

    -- S109
    ('S109', 'ECON110', 'Payız 2026', 93),
    ('S109', 'ECON210', 'Payız 2026', 89),
    ('S109', 'MATH204', 'Yaz 2026', 81),

    -- S110
    ('S110', 'CS101', 'Payız 2026', 77),
    ('S110', 'CS310', 'Yaz 2026', 73),
    ('S110', 'ENG201', 'Payız 2026', 80),

    -- S111
    ('S111', 'MATH102', 'Payız 2026', 84),
    ('S111', 'PHYS101', 'Payız 2026', 79),

    -- S112
    ('S112', 'CS205', 'Payız 2026', 67),
    ('S112', 'ENG201', 'Payız 2026', 72),

    -- S113
    ('S113', 'ECON110', 'Payız 2026', 90),
    ('S113', 'ECON210', 'Yaz 2026', 86),

    -- S114
    ('S114', 'CS301', 'Payız 2026', 75),
    ('S114', 'MATH201', 'Yaz 2026', 70),

    -- S115
    ('S115', 'CS101', 'Payız 2026', 96);
