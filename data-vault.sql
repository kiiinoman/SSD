create schema if not exists postgresql.dds;
create schema if not exists postgresql.stg;

create table if not exists postgresql.dds.hub_region (
    hk varchar(64),
    regionkey bigint,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.hub_nation (
    hk varchar(64),
    nationkey bigint,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.hub_customer (
    hk varchar(64),
    custkey bigint,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.hub_supplier (
    hk varchar(64),
    suppkey bigint,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.hub_part (
    hk varchar(64),
    partkey bigint,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.hub_order (
    hk varchar(64),
    orderkey bigint,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.link_nation_region (
    hk varchar(64),
    nation_hk varchar(64),
    region_hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.link_customer_nation (
    hk varchar(64),
    customer_hk varchar(64),
    nation_hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.link_supplier_nation (
    hk varchar(64),
    supplier_hk varchar(64),
    nation_hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.link_order_customer (
    hk varchar(64),
    order_hk varchar(64),
    customer_hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.link_part_supplier (
    hk varchar(64),
    part_hk varchar(64),
    supplier_hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.link_lineitem (
    hk varchar(64),
    order_hk varchar(64),
    part_hk varchar(64),
    supplier_hk varchar(64),
    linenumber integer,
    load_dts timestamp(6),
    record_source varchar(40)
);

create table if not exists postgresql.dds.sat_region (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    name varchar(25),
    comment varchar(152)
);

create table if not exists postgresql.dds.sat_nation (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    name varchar(25),
    comment varchar(152)
);

create table if not exists postgresql.dds.sat_customer (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    name varchar(25),
    address varchar(40),
    phone varchar(15),
    acctbal decimal(12,2),
    mktsegment varchar(10),
    comment varchar(117)
);

create table if not exists postgresql.dds.sat_supplier (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    name varchar(25),
    address varchar(40),
    phone varchar(15),
    acctbal decimal(12,2),
    comment varchar(101)
);

create table if not exists postgresql.dds.sat_part (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    name varchar(55),
    mfgr varchar(25),
    brand varchar(10),
    type varchar(25),
    size integer,
    container varchar(10),
    retailprice decimal(12,2),
    comment varchar(23)
);

create table if not exists postgresql.dds.sat_order (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    orderstatus varchar(1),
    totalprice decimal(12,2),
    orderdate date,
    orderpriority varchar(15),
    clerk varchar(15),
    shippriority integer,
    comment varchar(79)
);

create table if not exists postgresql.dds.sat_part_supplier (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    availqty integer,
    supplycost decimal(12,2),
    comment varchar(199)
);

create table if not exists postgresql.dds.sat_lineitem (
    hk varchar(64),
    load_dts timestamp(6),
    record_source varchar(40),
    quantity decimal(12,2),
    extendedprice decimal(12,2),
    discount decimal(12,2),
    tax decimal(12,2),
    returnflag varchar(1),
    linestatus varchar(1),
    shipdate date,
    commitdate date,
    receiptdate date,
    shipinstruct varchar(25),
    shipmode varchar(10),
    comment varchar(44)
);

create table if not exists postgresql.stg.region (
    regionkey bigint,
    name varchar(25),
    comment varchar(152)
);

delete from postgresql.stg.region;

insert into postgresql.stg.region (regionkey, name, comment)
select cast(regionkey as bigint),
       cast(name as varchar(25)),
       cast(comment as varchar(152))
from tpch.tiny.region;

create table if not exists postgresql.stg.nation (
    nationkey bigint,
    name varchar(25),
    regionkey bigint,
    comment varchar(152)
);

delete from postgresql.stg.nation;

insert into postgresql.stg.nation (nationkey, name, regionkey, comment)
select cast(nationkey as bigint),
       cast(name as varchar(25)),
       cast(regionkey as bigint),
       cast(comment as varchar(152))
from tpch.tiny.nation;

create table if not exists postgresql.stg.customer (
    custkey bigint,
    name varchar(25),
    address varchar(40),
    nationkey bigint,
    phone varchar(15),
    acctbal decimal(12,2),
    mktsegment varchar(10),
    comment varchar(117)
);

delete from postgresql.stg.customer;

insert into postgresql.stg.customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)
select cast(custkey as bigint),
       cast(name as varchar(25)),
       cast(address as varchar(40)),
       cast(nationkey as bigint),
       cast(phone as varchar(15)),
       cast(acctbal as decimal(12,2)),
       cast(mktsegment as varchar(10)),
       cast(comment as varchar(117))
from tpch.tiny.customer;

create table if not exists postgresql.stg.supplier (
    suppkey bigint,
    name varchar(25),
    address varchar(40),
    nationkey bigint,
    phone varchar(15),
    acctbal decimal(12,2),
    comment varchar(101)
);

delete from postgresql.stg.supplier;

insert into postgresql.stg.supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
select cast(suppkey as bigint),
       cast(name as varchar(25)),
       cast(address as varchar(40)),
       cast(nationkey as bigint),
       cast(phone as varchar(15)),
       cast(acctbal as decimal(12,2)),
       cast(comment as varchar(101))
from tpch.tiny.supplier;

create table if not exists postgresql.stg.part (
    partkey bigint,
    name varchar(55),
    mfgr varchar(25),
    brand varchar(10),
    type varchar(25),
    size integer,
    container varchar(10),
    retailprice decimal(12,2),
    comment varchar(23)
);

delete from postgresql.stg.part;

insert into postgresql.stg.part (partkey, name, mfgr, brand, type, size, container, retailprice, comment)
select cast(partkey as bigint),
       cast(name as varchar(55)),
       cast(mfgr as varchar(25)),
       cast(brand as varchar(10)),
       cast(type as varchar(25)),
       cast(size as integer),
       cast(container as varchar(10)),
       cast(retailprice as decimal(12,2)),
       cast(comment as varchar(23))
from tpch.tiny.part;

create table if not exists postgresql.stg.orders (
    orderkey bigint,
    custkey bigint,
    orderstatus varchar(1),
    totalprice decimal(12,2),
    orderdate date,
    orderpriority varchar(15),
    clerk varchar(15),
    shippriority integer,
    comment varchar(79)
);

delete from postgresql.stg.orders;

insert into postgresql.stg.orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)
select cast(orderkey as bigint),
       cast(custkey as bigint),
       cast(orderstatus as varchar(1)),
       cast(totalprice as decimal(12,2)),
       cast(orderdate as date),
       cast(orderpriority as varchar(15)),
       cast(clerk as varchar(15)),
       cast(shippriority as integer),
       cast(comment as varchar(79))
from tpch.tiny.orders;

create table if not exists postgresql.stg.partsupp (
    partkey bigint,
    suppkey bigint,
    availqty integer,
    supplycost decimal(12,2),
    comment varchar(199)
);

delete from postgresql.stg.partsupp;

insert into postgresql.stg.partsupp (partkey, suppkey, availqty, supplycost, comment)
select cast(partkey as bigint),
       cast(suppkey as bigint),
       cast(availqty as integer),
       cast(supplycost as decimal(12,2)),
       cast(comment as varchar(199))
from tpch.tiny.partsupp;

create table if not exists postgresql.stg.lineitem (
    orderkey bigint,
    partkey bigint,
    suppkey bigint,
    linenumber integer,
    quantity decimal(12,2),
    extendedprice decimal(12,2),
    discount decimal(12,2),
    tax decimal(12,2),
    returnflag varchar(1),
    linestatus varchar(1),
    shipdate date,
    commitdate date,
    receiptdate date,
    shipinstruct varchar(25),
    shipmode varchar(10),
    comment varchar(44)
);

delete from postgresql.stg.lineitem;

insert into postgresql.stg.lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment)
select cast(orderkey as bigint),
       cast(partkey as bigint),
       cast(suppkey as bigint),
       cast(linenumber as integer),
       cast(quantity as decimal(12,2)),
       cast(extendedprice as decimal(12,2)),
       cast(discount as decimal(12,2)),
       cast(tax as decimal(12,2)),
       cast(returnflag as varchar(1)),
       cast(linestatus as varchar(1)),
       cast(shipdate as date),
       cast(commitdate as date),
       cast(receiptdate as date),
       cast(shipinstruct as varchar(25)),
       cast(shipmode as varchar(10)),
       cast(comment as varchar(44))
from tpch.tiny.lineitem;

create table if not exists postgresql.stg.load_context (
    load_date date,
    load_dts timestamp(6)
);

prepare set_load_date from
insert into postgresql.stg.load_context (load_date, load_dts)
select cast(? as date), cast(current_timestamp at time zone 'UTC' as timestamp(6));

delete from postgresql.stg.load_context;
execute set_load_date using cast(null as date);
deallocate prepare set_load_date;

insert into postgresql.dds.hub_region (hk, regionkey, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('region', '|', cast(s.regionkey as varchar))))) as hk,
        s.regionkey,
        p.load_dts,
        cast('tpch.tiny.region' as varchar(40)) as record_source
    from postgresql.stg.region s cross join postgresql.stg.load_context p

)
select s.hk, s.regionkey, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.hub_region d where d.hk = s.hk);

insert into postgresql.dds.hub_nation (hk, nationkey, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('nation', '|', cast(s.nationkey as varchar))))) as hk,
        s.nationkey,
        p.load_dts,
        cast('tpch.tiny.nation' as varchar(40)) as record_source
    from postgresql.stg.nation s cross join postgresql.stg.load_context p

)
select s.hk, s.nationkey, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.hub_nation d where d.hk = s.hk);

insert into postgresql.dds.hub_customer (hk, custkey, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('customer', '|', cast(s.custkey as varchar))))) as hk,
        s.custkey,
        p.load_dts,
        cast('tpch.tiny.customer' as varchar(40)) as record_source
    from postgresql.stg.customer s cross join postgresql.stg.load_context p

)
select s.hk, s.custkey, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.hub_customer d where d.hk = s.hk);

insert into postgresql.dds.hub_supplier (hk, suppkey, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('supplier', '|', cast(s.suppkey as varchar))))) as hk,
        s.suppkey,
        p.load_dts,
        cast('tpch.tiny.supplier' as varchar(40)) as record_source
    from postgresql.stg.supplier s cross join postgresql.stg.load_context p

)
select s.hk, s.suppkey, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.hub_supplier d where d.hk = s.hk);

insert into postgresql.dds.hub_part (hk, partkey, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('part', '|', cast(s.partkey as varchar))))) as hk,
        s.partkey,
        p.load_dts,
        cast('tpch.tiny.part' as varchar(40)) as record_source
    from postgresql.stg.part s cross join postgresql.stg.load_context p

)
select s.hk, s.partkey, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.hub_part d where d.hk = s.hk);

insert into postgresql.dds.hub_order (hk, orderkey, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('order', '|', cast(s.orderkey as varchar))))) as hk,
        s.orderkey,
        p.load_dts,
        cast('tpch.tiny.orders' as varchar(40)) as record_source
    from postgresql.stg.orders s cross join postgresql.stg.load_context p
    where p.load_date is null or s.orderdate = p.load_date
)
select s.hk, s.orderkey, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.hub_order d where d.hk = s.hk);

insert into postgresql.dds.link_nation_region (hk, nation_hk, region_hk, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('nation_region', '|', cast(s.nationkey as varchar), '|', cast(s.regionkey as varchar))))) as hk,
        to_hex(sha256(to_utf8(concat('nation', '|', cast(s.nationkey as varchar))))) as nation_hk,
        to_hex(sha256(to_utf8(concat('region', '|', cast(s.regionkey as varchar))))) as region_hk,
        p.load_dts,
        cast('tpch.tiny.nation' as varchar(40)) as record_source
    from postgresql.stg.nation s cross join postgresql.stg.load_context p

)
select s.hk, s.nation_hk, s.region_hk, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.link_nation_region d where d.hk = s.hk);

insert into postgresql.dds.link_customer_nation (hk, customer_hk, nation_hk, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('customer_nation', '|', cast(s.custkey as varchar), '|', cast(s.nationkey as varchar))))) as hk,
        to_hex(sha256(to_utf8(concat('customer', '|', cast(s.custkey as varchar))))) as customer_hk,
        to_hex(sha256(to_utf8(concat('nation', '|', cast(s.nationkey as varchar))))) as nation_hk,
        p.load_dts,
        cast('tpch.tiny.customer' as varchar(40)) as record_source
    from postgresql.stg.customer s cross join postgresql.stg.load_context p

)
select s.hk, s.customer_hk, s.nation_hk, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.link_customer_nation d where d.hk = s.hk);

insert into postgresql.dds.link_supplier_nation (hk, supplier_hk, nation_hk, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('supplier_nation', '|', cast(s.suppkey as varchar), '|', cast(s.nationkey as varchar))))) as hk,
        to_hex(sha256(to_utf8(concat('supplier', '|', cast(s.suppkey as varchar))))) as supplier_hk,
        to_hex(sha256(to_utf8(concat('nation', '|', cast(s.nationkey as varchar))))) as nation_hk,
        p.load_dts,
        cast('tpch.tiny.supplier' as varchar(40)) as record_source
    from postgresql.stg.supplier s cross join postgresql.stg.load_context p

)
select s.hk, s.supplier_hk, s.nation_hk, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.link_supplier_nation d where d.hk = s.hk);

insert into postgresql.dds.link_order_customer (hk, order_hk, customer_hk, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('order_customer', '|', cast(s.orderkey as varchar), '|', cast(s.custkey as varchar))))) as hk,
        to_hex(sha256(to_utf8(concat('order', '|', cast(s.orderkey as varchar))))) as order_hk,
        to_hex(sha256(to_utf8(concat('customer', '|', cast(s.custkey as varchar))))) as customer_hk,
        p.load_dts,
        cast('tpch.tiny.orders' as varchar(40)) as record_source
    from postgresql.stg.orders s cross join postgresql.stg.load_context p
    where p.load_date is null or s.orderdate = p.load_date
)
select s.hk, s.order_hk, s.customer_hk, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.link_order_customer d where d.hk = s.hk);

insert into postgresql.dds.link_part_supplier (hk, part_hk, supplier_hk, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('part_supplier', '|', cast(s.partkey as varchar), '|', cast(s.suppkey as varchar))))) as hk,
        to_hex(sha256(to_utf8(concat('part', '|', cast(s.partkey as varchar))))) as part_hk,
        to_hex(sha256(to_utf8(concat('supplier', '|', cast(s.suppkey as varchar))))) as supplier_hk,
        p.load_dts,
        cast('tpch.tiny.partsupp' as varchar(40)) as record_source
    from postgresql.stg.partsupp s cross join postgresql.stg.load_context p

)
select s.hk, s.part_hk, s.supplier_hk, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.link_part_supplier d where d.hk = s.hk);

insert into postgresql.dds.link_lineitem (hk, order_hk, part_hk, supplier_hk, linenumber, load_dts, record_source)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('lineitem', '|', cast(s.orderkey as varchar), '|', cast(s.partkey as varchar), '|', cast(s.suppkey as varchar), '|', cast(s.linenumber as varchar))))) as hk,
        to_hex(sha256(to_utf8(concat('order', '|', cast(s.orderkey as varchar))))) as order_hk,
        to_hex(sha256(to_utf8(concat('part', '|', cast(s.partkey as varchar))))) as part_hk,
        to_hex(sha256(to_utf8(concat('supplier', '|', cast(s.suppkey as varchar))))) as supplier_hk,
        s.linenumber,
        p.load_dts,
        cast('tpch.tiny.lineitem' as varchar(40)) as record_source
    from postgresql.stg.lineitem s cross join postgresql.stg.load_context p
    join postgresql.stg.orders o on o.orderkey = s.orderkey
    where p.load_date is null or o.orderdate = p.load_date
)
select s.hk, s.order_hk, s.part_hk, s.supplier_hk, s.linenumber, s.load_dts, s.record_source
from src s
where not exists (select 1 from postgresql.dds.link_lineitem d where d.hk = s.hk);

insert into postgresql.dds.sat_region (hk, load_dts, record_source, name, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('region', '|', cast(s.regionkey as varchar))))) as hk,
        s.name,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.region' as varchar(40)) as record_source
    from postgresql.stg.region s cross join postgresql.stg.load_context p

), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_region d
)
select s.hk, s.load_dts, s.record_source, s.name, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.name is distinct from d.name
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_nation (hk, load_dts, record_source, name, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('nation', '|', cast(s.nationkey as varchar))))) as hk,
        s.name,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.nation' as varchar(40)) as record_source
    from postgresql.stg.nation s cross join postgresql.stg.load_context p

), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_nation d
)
select s.hk, s.load_dts, s.record_source, s.name, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.name is distinct from d.name
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_customer (hk, load_dts, record_source, name, address, phone, acctbal, mktsegment, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('customer', '|', cast(s.custkey as varchar))))) as hk,
        s.name,
        s.address,
        s.phone,
        s.acctbal,
        s.mktsegment,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.customer' as varchar(40)) as record_source
    from postgresql.stg.customer s cross join postgresql.stg.load_context p

), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_customer d
)
select s.hk, s.load_dts, s.record_source, s.name, s.address, s.phone, s.acctbal, s.mktsegment, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.name is distinct from d.name
    or s.address is distinct from d.address
    or s.phone is distinct from d.phone
    or s.acctbal is distinct from d.acctbal
    or s.mktsegment is distinct from d.mktsegment
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_supplier (hk, load_dts, record_source, name, address, phone, acctbal, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('supplier', '|', cast(s.suppkey as varchar))))) as hk,
        s.name,
        s.address,
        s.phone,
        s.acctbal,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.supplier' as varchar(40)) as record_source
    from postgresql.stg.supplier s cross join postgresql.stg.load_context p

), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_supplier d
)
select s.hk, s.load_dts, s.record_source, s.name, s.address, s.phone, s.acctbal, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.name is distinct from d.name
    or s.address is distinct from d.address
    or s.phone is distinct from d.phone
    or s.acctbal is distinct from d.acctbal
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_part (hk, load_dts, record_source, name, mfgr, brand, type, size, container, retailprice, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('part', '|', cast(s.partkey as varchar))))) as hk,
        s.name,
        s.mfgr,
        s.brand,
        s.type,
        s.size,
        s.container,
        s.retailprice,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.part' as varchar(40)) as record_source
    from postgresql.stg.part s cross join postgresql.stg.load_context p

), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_part d
)
select s.hk, s.load_dts, s.record_source, s.name, s.mfgr, s.brand, s.type, s.size, s.container, s.retailprice, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.name is distinct from d.name
    or s.mfgr is distinct from d.mfgr
    or s.brand is distinct from d.brand
    or s.type is distinct from d.type
    or s.size is distinct from d.size
    or s.container is distinct from d.container
    or s.retailprice is distinct from d.retailprice
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_order (hk, load_dts, record_source, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('order', '|', cast(s.orderkey as varchar))))) as hk,
        s.orderstatus,
        s.totalprice,
        s.orderdate,
        s.orderpriority,
        s.clerk,
        s.shippriority,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.orders' as varchar(40)) as record_source
    from postgresql.stg.orders s cross join postgresql.stg.load_context p
    where p.load_date is null or s.orderdate = p.load_date
), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_order d
)
select s.hk, s.load_dts, s.record_source, s.orderstatus, s.totalprice, s.orderdate, s.orderpriority, s.clerk, s.shippriority, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.orderstatus is distinct from d.orderstatus
    or s.totalprice is distinct from d.totalprice
    or s.orderdate is distinct from d.orderdate
    or s.orderpriority is distinct from d.orderpriority
    or s.clerk is distinct from d.clerk
    or s.shippriority is distinct from d.shippriority
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_part_supplier (hk, load_dts, record_source, availqty, supplycost, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('part_supplier', '|', cast(s.partkey as varchar), '|', cast(s.suppkey as varchar))))) as hk,
        s.availqty,
        s.supplycost,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.partsupp' as varchar(40)) as record_source
    from postgresql.stg.partsupp s cross join postgresql.stg.load_context p

), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_part_supplier d
)
select s.hk, s.load_dts, s.record_source, s.availqty, s.supplycost, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.availqty is distinct from d.availqty
    or s.supplycost is distinct from d.supplycost
    or s.comment is distinct from d.comment;

insert into postgresql.dds.sat_lineitem (hk, load_dts, record_source, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment)
with src as (
    select distinct
        to_hex(sha256(to_utf8(concat('lineitem', '|', cast(s.orderkey as varchar), '|', cast(s.partkey as varchar), '|', cast(s.suppkey as varchar), '|', cast(s.linenumber as varchar))))) as hk,
        s.quantity,
        s.extendedprice,
        s.discount,
        s.tax,
        s.returnflag,
        s.linestatus,
        s.shipdate,
        s.commitdate,
        s.receiptdate,
        s.shipinstruct,
        s.shipmode,
        s.comment,
        p.load_dts,
        cast('tpch.tiny.lineitem' as varchar(40)) as record_source
    from postgresql.stg.lineitem s cross join postgresql.stg.load_context p
    join postgresql.stg.orders o on o.orderkey = s.orderkey
    where p.load_date is null or o.orderdate = p.load_date
), ranked as (
    select d.*, row_number() over (partition by hk order by load_dts desc) as rn
    from postgresql.dds.sat_lineitem d
)
select s.hk, s.load_dts, s.record_source, s.quantity, s.extendedprice, s.discount, s.tax, s.returnflag, s.linestatus, s.shipdate, s.commitdate, s.receiptdate, s.shipinstruct, s.shipmode, s.comment
from src s
left join ranked d on d.hk = s.hk and d.rn = 1
where d.hk is null
    or s.quantity is distinct from d.quantity
    or s.extendedprice is distinct from d.extendedprice
    or s.discount is distinct from d.discount
    or s.tax is distinct from d.tax
    or s.returnflag is distinct from d.returnflag
    or s.linestatus is distinct from d.linestatus
    or s.shipdate is distinct from d.shipdate
    or s.commitdate is distinct from d.commitdate
    or s.receiptdate is distinct from d.receiptdate
    or s.shipinstruct is distinct from d.shipinstruct
    or s.shipmode is distinct from d.shipmode
    or s.comment is distinct from d.comment;