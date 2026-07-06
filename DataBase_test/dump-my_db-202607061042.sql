--
-- PostgreSQL database dump
--

\restrict 1IuG78iuzKjcpS4MrJveoyJJ9MWVOebUhEzI1jmb29dnLpF165FNAgKHPtrnY3b

-- Dumped from database version 16.14 (Debian 16.14-1.pgdg13+1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-1.pgdg24.04+1)

-- Started on 2026-07-06 10:42:28 -05

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE my_db;
--
-- TOC entry 3475 (class 1262 OID 16384)
-- Name: my_db; Type: DATABASE; Schema: -; Owner: admin
--

CREATE DATABASE my_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE my_db OWNER TO admin;

\unrestrict 1IuG78iuzKjcpS4MrJveoyJJ9MWVOebUhEzI1jmb29dnLpF165FNAgKHPtrnY3b
\connect my_db
\restrict 1IuG78iuzKjcpS4MrJveoyJJ9MWVOebUhEzI1jmb29dnLpF165FNAgKHPtrnY3b

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 16389)
-- Name: dataset_riwisupply; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.dataset_riwisupply (
    "MovementDate" character varying(50),
    "SupplierName" character varying(50),
    "SupplierCity" character varying(50),
    "Warehouse" character varying(50),
    "WarehouseCity" character varying(50),
    "ProductName" character varying(50),
    "Category" character varying(50),
    "Quantity" integer,
    "UnitPrice" integer,
    "MovementType" character varying(50),
    "PurchaseOrder" character varying(50)
);


ALTER TABLE public.dataset_riwisupply OWNER TO admin;

--
-- TOC entry 223 (class 1259 OID 16417)
-- Name: riwi_category; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.riwi_category (
    id_category integer NOT NULL,
    category_name character varying(75) NOT NULL
);


ALTER TABLE public.riwi_category OWNER TO admin;

--
-- TOC entry 222 (class 1259 OID 16416)
-- Name: riwi_category_id_category_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.riwi_category_id_category_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwi_category_id_category_seq OWNER TO admin;

--
-- TOC entry 3476 (class 0 OID 0)
-- Dependencies: 222
-- Name: riwi_category_id_category_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.riwi_category_id_category_seq OWNED BY public.riwi_category.id_category;


--
-- TOC entry 217 (class 1259 OID 16396)
-- Name: riwi_city; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.riwi_city (
    id_city integer NOT NULL,
    cityname character varying(50) NOT NULL
);


ALTER TABLE public.riwi_city OWNER TO admin;

--
-- TOC entry 216 (class 1259 OID 16395)
-- Name: riwi_city_id_city_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.riwi_city_id_city_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwi_city_id_city_seq OWNER TO admin;

--
-- TOC entry 3477 (class 0 OID 0)
-- Dependencies: 216
-- Name: riwi_city_id_city_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.riwi_city_id_city_seq OWNED BY public.riwi_city.id_city;


--
-- TOC entry 227 (class 1259 OID 16438)
-- Name: riwi_movement; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.riwi_movement (
    id_movement integer NOT NULL,
    movement_date date,
    id_supplier integer NOT NULL,
    id_warehouse integer NOT NULL,
    id_product integer NOT NULL,
    unit_price integer,
    quantity integer,
    movement_type character varying(10),
    purchase_order character varying(50)
);


ALTER TABLE public.riwi_movement OWNER TO admin;

--
-- TOC entry 226 (class 1259 OID 16437)
-- Name: riwi_movement_id_movement_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.riwi_movement_id_movement_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwi_movement_id_movement_seq OWNER TO admin;

--
-- TOC entry 3478 (class 0 OID 0)
-- Dependencies: 226
-- Name: riwi_movement_id_movement_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.riwi_movement_id_movement_seq OWNED BY public.riwi_movement.id_movement;


--
-- TOC entry 225 (class 1259 OID 16431)
-- Name: riwi_product; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.riwi_product (
    id_product integer NOT NULL,
    product_name character varying(100) NOT NULL,
    id_category integer NOT NULL
);


ALTER TABLE public.riwi_product OWNER TO admin;

--
-- TOC entry 224 (class 1259 OID 16430)
-- Name: riwi_product_id_product_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.riwi_product_id_product_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwi_product_id_product_seq OWNER TO admin;

--
-- TOC entry 3479 (class 0 OID 0)
-- Dependencies: 224
-- Name: riwi_product_id_product_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.riwi_product_id_product_seq OWNED BY public.riwi_product.id_product;


--
-- TOC entry 219 (class 1259 OID 16403)
-- Name: riwi_supplier; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.riwi_supplier (
    id_supplier integer NOT NULL,
    supplier_name character varying(100) NOT NULL,
    supplier_city character varying(55) NOT NULL
);


ALTER TABLE public.riwi_supplier OWNER TO admin;

--
-- TOC entry 218 (class 1259 OID 16402)
-- Name: riwi_supplier_id_supplier_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.riwi_supplier_id_supplier_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwi_supplier_id_supplier_seq OWNER TO admin;

--
-- TOC entry 3480 (class 0 OID 0)
-- Dependencies: 218
-- Name: riwi_supplier_id_supplier_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.riwi_supplier_id_supplier_seq OWNED BY public.riwi_supplier.id_supplier;


--
-- TOC entry 221 (class 1259 OID 16410)
-- Name: riwi_warehouse; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.riwi_warehouse (
    id_warehouse integer NOT NULL,
    warehouse_name character varying(100) NOT NULL,
    warehouse_city character varying(100) NOT NULL
);


ALTER TABLE public.riwi_warehouse OWNER TO admin;

--
-- TOC entry 220 (class 1259 OID 16409)
-- Name: riwi_warehouse_id_warehouse_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.riwi_warehouse_id_warehouse_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwi_warehouse_id_warehouse_seq OWNER TO admin;

--
-- TOC entry 3481 (class 0 OID 0)
-- Dependencies: 220
-- Name: riwi_warehouse_id_warehouse_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.riwi_warehouse_id_warehouse_seq OWNED BY public.riwi_warehouse.id_warehouse;


--
-- TOC entry 3299 (class 2604 OID 16420)
-- Name: riwi_category id_category; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_category ALTER COLUMN id_category SET DEFAULT nextval('public.riwi_category_id_category_seq'::regclass);


--
-- TOC entry 3296 (class 2604 OID 16399)
-- Name: riwi_city id_city; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_city ALTER COLUMN id_city SET DEFAULT nextval('public.riwi_city_id_city_seq'::regclass);


--
-- TOC entry 3301 (class 2604 OID 16441)
-- Name: riwi_movement id_movement; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_movement ALTER COLUMN id_movement SET DEFAULT nextval('public.riwi_movement_id_movement_seq'::regclass);


--
-- TOC entry 3300 (class 2604 OID 16434)
-- Name: riwi_product id_product; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_product ALTER COLUMN id_product SET DEFAULT nextval('public.riwi_product_id_product_seq'::regclass);


--
-- TOC entry 3297 (class 2604 OID 16406)
-- Name: riwi_supplier id_supplier; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_supplier ALTER COLUMN id_supplier SET DEFAULT nextval('public.riwi_supplier_id_supplier_seq'::regclass);


--
-- TOC entry 3298 (class 2604 OID 16413)
-- Name: riwi_warehouse id_warehouse; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_warehouse ALTER COLUMN id_warehouse SET DEFAULT nextval('public.riwi_warehouse_id_warehouse_seq'::regclass);


--
-- TOC entry 3457 (class 0 OID 16389)
-- Dependencies: 215
-- Data for Name: dataset_riwisupply; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.dataset_riwisupply ("MovementDate", "SupplierName", "SupplierCity", "Warehouse", "WarehouseCity", "ProductName", "Category", "Quantity", "UnitPrice", "MovementType", "PurchaseOrder") FROM stdin;
2026-04-01	Aceros del Norte S.A.S	Cartagena	Bodega Costa	Santa Marta	Disco de Corte 4.5	Herramienta	148	115388	OUT	PO-1049
2026-02-14	Aceros del Norte S.A.S	Cartagena	Bodega Costa	Santa Marta	Electrodo E6013	Consumible	27	35506	IN	PO-1041
2026-02-16	Aceros del Norte S.A.S	Cartagena	Centro Logistico Norte	Cartagena	Guantes de Nitrilo	Elementos Protección	160	117524	IN	PO-1075
2026-02-28	Industriales S.A.S	Barranquila	Bodega Central	Barranquilla	Electrodo E6013	Consumible	40	139836	OUT	PO-1091
2026-05-23	Aceros del Norte S.A.S	Cartagena	Bodega Costa	Santa Marta	Guantes de Nitrilo	Elementos Protección	175	39944	IN	PO-1040
2026-03-15	Aceros del Norte S.A.S	Cartagena	Bodega Costa	Santa Marta	Disco de Corte 4.5	Herramienta	134	89964	OUT	PO-1035
2026-04-13	Industriales S.A.S	Barranquilla	Bodega Costa	Santa Marta	Guante Nitrilo	EPP	119	23022	OUT	PO-1035
2026-01-25	Industriales S.A.S	Barranquilla	Centro Logistico Norte	Cartagena	Guante Nitrilo	EPP	131	71980	OUT	PO-1029
2026-03-03	Industriales S.A.S	Barranquilla	Centro Logistico Norte	Cartagena	Disco de Corte 4.5	Herramienta	169	18022	OUT	PO-1043
2026-01-01	Industriales S.A.S	Barranquilla	Bodega Costa	Santa Marta	Guante Nitrilo	EPP	70	14290	IN	PO-1022
2026-03-06	Aceros del Norte S.A.S	Cartagena	Bodega Central	Barranquila	Disco de Corte 4.5	Herramienta	130	88512	OUT	PO-1041
2026-04-17	Suministros Global SAS	Santa Marta	Bodega Central	Barranquila	Guantes de Nitrilo	Elementos Protección	185	123653	IN	PO-1032
2026-02-02	Suministros Global SAS	Santa Marta	Bodega Central	Barranquila	Electrodo E6013	Consumible	87	123108	OUT	PO-1009
2026-04-26	Industriales S.A.S	Barranquilla	Bodega Central	Barranquilla	Disco Corte 4.5	Herramienta	61	136736	IN	PO-1034
2026-03-12	Industriales S.A.S	Barranquilla	Bodega Central	Barranquilla	Disco Corte 4.5	Herramienta	124	52910	IN	PO-1094
2026-03-19	Aceros del Norte S.A.S	Cartagena	Bodega Central	Barranquila	Disco Corte 4.5	Herramienta	199	118291	OUT	PO-1023
2026-03-21	Aceros del Norte S.A.S	Cartagena	Bodega Costa	Santa Marta	Casco Industrial	EPP	192	108802	OUT	PO-1083
2026-03-11	Aceros del Norte S.A.S	Cartagena	Centro Logistico Norte	Cartagena	Electrodo E6013	Consumible	78	37943	OUT	PO-1036
2026-01-20	Aceros del Norte S.A.S	Cartagena	Bodega Central	Barranquilla	Soldadura E6013	Consumible	33	43746	OUT	PO-1059
\.


--
-- TOC entry 3465 (class 0 OID 16417)
-- Dependencies: 223
-- Data for Name: riwi_category; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.riwi_category (id_category, category_name) FROM stdin;
2	Consumible
3	EPP
4	Herramienta
1	Elementos Proteccion
\.


--
-- TOC entry 3459 (class 0 OID 16396)
-- Dependencies: 217
-- Data for Name: riwi_city; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.riwi_city (id_city, cityname) FROM stdin;
1	Cartagena
2	Santa Marta
3	Barranquilla
\.


--
-- TOC entry 3469 (class 0 OID 16438)
-- Dependencies: 227
-- Data for Name: riwi_movement; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.riwi_movement (id_movement, movement_date, id_supplier, id_warehouse, id_product, unit_price, quantity, movement_type, purchase_order) FROM stdin;
\.


--
-- TOC entry 3467 (class 0 OID 16431)
-- Dependencies: 225
-- Data for Name: riwi_product; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.riwi_product (id_product, product_name, id_category) FROM stdin;
\.


--
-- TOC entry 3461 (class 0 OID 16403)
-- Dependencies: 219
-- Data for Name: riwi_supplier; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.riwi_supplier (id_supplier, supplier_name, supplier_city) FROM stdin;
1	Aceros del Norte S.A.S	Cartagena
2	Industriales S.A.S	Barranquilla
3	Suministros Global SAS	Santa Marta
\.


--
-- TOC entry 3463 (class 0 OID 16410)
-- Dependencies: 221
-- Data for Name: riwi_warehouse; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.riwi_warehouse (id_warehouse, warehouse_name, warehouse_city) FROM stdin;
\.


--
-- TOC entry 3482 (class 0 OID 0)
-- Dependencies: 222
-- Name: riwi_category_id_category_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.riwi_category_id_category_seq', 4, true);


--
-- TOC entry 3483 (class 0 OID 0)
-- Dependencies: 216
-- Name: riwi_city_id_city_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.riwi_city_id_city_seq', 3, true);


--
-- TOC entry 3484 (class 0 OID 0)
-- Dependencies: 226
-- Name: riwi_movement_id_movement_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.riwi_movement_id_movement_seq', 1, false);


--
-- TOC entry 3485 (class 0 OID 0)
-- Dependencies: 224
-- Name: riwi_product_id_product_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.riwi_product_id_product_seq', 3, true);


--
-- TOC entry 3486 (class 0 OID 0)
-- Dependencies: 218
-- Name: riwi_supplier_id_supplier_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.riwi_supplier_id_supplier_seq', 3, true);


--
-- TOC entry 3487 (class 0 OID 0)
-- Dependencies: 220
-- Name: riwi_warehouse_id_warehouse_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.riwi_warehouse_id_warehouse_seq', 1, false);


--
-- TOC entry 3309 (class 2606 OID 16422)
-- Name: riwi_category riwi_category_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_category
    ADD CONSTRAINT riwi_category_pkey PRIMARY KEY (id_category);


--
-- TOC entry 3303 (class 2606 OID 16401)
-- Name: riwi_city riwi_city_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_city
    ADD CONSTRAINT riwi_city_pkey PRIMARY KEY (id_city);


--
-- TOC entry 3313 (class 2606 OID 16443)
-- Name: riwi_movement riwi_movement_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_movement
    ADD CONSTRAINT riwi_movement_pkey PRIMARY KEY (id_movement);


--
-- TOC entry 3311 (class 2606 OID 16436)
-- Name: riwi_product riwi_product_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_product
    ADD CONSTRAINT riwi_product_pkey PRIMARY KEY (id_product);


--
-- TOC entry 3305 (class 2606 OID 16408)
-- Name: riwi_supplier riwi_supplier_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_supplier
    ADD CONSTRAINT riwi_supplier_pkey PRIMARY KEY (id_supplier);


--
-- TOC entry 3307 (class 2606 OID 16415)
-- Name: riwi_warehouse riwi_warehouse_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.riwi_warehouse
    ADD CONSTRAINT riwi_warehouse_pkey PRIMARY KEY (id_warehouse);


-- Completed on 2026-07-06 10:42:28 -05

--
-- PostgreSQL database dump complete
--

\unrestrict 1IuG78iuzKjcpS4MrJveoyJJ9MWVOebUhEzI1jmb29dnLpF165FNAgKHPtrnY3b

