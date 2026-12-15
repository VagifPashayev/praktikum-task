# Tələbələrin kurslara qeydiyyatı

Vaqif Paşayev · Fərdi SQL layihəsi · PostgreSQL 16

Bu layihədə kurs qeydiyyatı üçün verilənlər bazası qurdum. Tələbələr, kurslar və müəllimlər ayrı cədvəllərdədir. Hansı tələbənin hansı kursa yazıldığını, semestri və qiyməti `enrollments` cədvəlində saxladım.

- [Normallaşdırma hesabatı](docs/normalization.pdf) — tək cədvəldən 3NF sxeminə necə keçdim.
- [ER diaqramı](docs/er_diagram.png) — altı cədvəl və aralarındakı əlaqələr.

## Necə işə salmaq olar?

Əmrləri layihənin əsas qovluğunda işlədin. SQL faylları bu sıra ilə gedir:

1. [schema.sql](sql/schema.sql) cədvəlləri yaradır. Eyni adlı cədvəllər varsa, onları silib yenidən yaradır. Buna görə boş sınaq bazası istifadə edin.
2. [data.sql](sql/data.sql) nümunə məlumatları əlavə edir.
3. [queries.sql](sql/queries.sql) Q1–Q12 sorğularını işlədir. Q1–Q10 nəticələri göstərir, Q11 bir qiyməti dəyişir, Q12 isə bir qeydiyyatı silir.

### Docker ilə

```sh
docker run --name praktikum-db -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=uni_db -d postgres:16
docker exec praktikum-db pg_isready -h 127.0.0.1 -U postgres -d uni_db
```

`pg_isready` «accepting connections» yazandan sonra:

```sh
docker cp sql praktikum-db:/tmp/sql
docker exec praktikum-db psql -U postgres -d uni_db -v ON_ERROR_STOP=1 -f /tmp/sql/schema.sql -f /tmp/sql/data.sql -f /tmp/sql/queries.sql
```

### Lokal PostgreSQL ilə

```sh
createdb -U postgres uni_db
psql -U postgres -d uni_db -v ON_ERROR_STOP=1 -f sql/schema.sql -f sql/data.sql -f sql/queries.sql
```
