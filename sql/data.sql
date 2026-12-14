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
