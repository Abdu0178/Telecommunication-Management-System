# Telecommunication Management System | CASE 15

Учебная PostgreSQL-база оператора связи.

## Запуск
Создайте пустую БД `telecom_service` в pgAdmin. Через Query Tool выполните по очереди `sql/10_network_schema.sql`, `20_demo_population.sql`, `30_network_indexes.sql`, `40_service_logic.sql` (все в sql/). Затем выполняйте файлы analytics/; transaction_demo.sql откатывает демонстрационные изменения. Повторный запуск установки требует новой пустой БД.

## Структура
- sql/ — таблицы, данные, индексы, функции
- analytics/ — выборки, фильтрация, агрегаты, JOIN, KPI, транзакции
- design/ — описание, словарь и ERD, DBML для dbdiagram.io
- exports/ — CSV и аналитическое резюме
- presentation/ — место для презентации

## ERD
![Network ERD](design/erd.png)

## Проверка
15 таблиц, 12 абонентов. DDL, данные и аналитические SELECT проверены в SQLite с FK; PostgreSQL-функции и транзакционный сценарий не запускались на сервере PostgreSQL. Учебная модель одного месяца, суммы в тенге, объем в МБ. PDF отчет и презентация не включены.


## ERD — Структура базы данных

ERD-диаграмма включает 15 таблиц и 17 связей между ними.

![Telecommunication ERD](design/erd.png)

