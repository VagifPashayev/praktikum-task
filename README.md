# Tələbələrin kurslara qeydiyyatı

Vaqif Paşayev · Fərdi SQL layihəsi · PostgreSQL 16

Bu layihədə kurs qeydiyyatı üçün verilənlər bazası qurdum. Tələbələr, kurslar və müəllimlər ayrı cədvəllərdədir. Hansı tələbənin hansı kursa yazıldığını, semestri və qiyməti `enrollments` cədvəlində saxladım.

- [Normallaşdırma hesabatı](docs/normalization.pdf) — tək cədvəldən 3NF sxeminə necə keçdim.
- [ER diaqramı](docs/er_diagram.png) — altı cədvəl və aralarındakı əlaqələr.

SQL faylları: [schema.sql](sql/schema.sql), [data.sql](sql/data.sql) və [queries.sql](sql/queries.sql).
