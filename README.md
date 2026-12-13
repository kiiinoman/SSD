## 1. Модель

- 6 хабов: `region`, `nation`, `customer`, `supplier`, `part`, `order`.
- 6 линков: `nation_region`, `customer_nation`, `supplier_nation`, `order_customer`, `part_supplier`, `lineitem`.
- 8 сателлитов: по одному для каждого хаба, ещё два для `part_supplier` и `lineitem`.

Бизнес-ключи взяты из TPC-H.

## 2. Схемы и таблицы

В `data_vault.sql` создаются схемы `stg` и `dds` со всеми таблицами. Каталог `postgresql` подключён к базе `tpch` по конфигурации из архива.

Ключи и связи заданы логически, без физических ограничений `primary key` и `foreign key`.

## 3. Перенос данных

Все 8 таблиц из `tpch.tiny` копируются в `postgresql.stg`. При повторном запуске `stg` обновляется, данные DDS сохраняются.

## 4. Загрузка DDS

Порядок загрузки: хабы → линки → сателлиты

## 5. Загрузка за день

По умолчанию все данные:

```sql
execute set_load_date using cast(null as date);
```

Для загрузки за день:

```sql
execute set_load_date using date '1995-03-15';
```

Отбор идёт по `orders.orderdate`: загружаются заказы за день и их строки. Остальные таблицы загружаются полностью, т.к даты изменения в них нет.

## 6. Запуск и проверк

```sh
docker compose up -d
```
