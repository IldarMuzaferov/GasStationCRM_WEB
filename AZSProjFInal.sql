--
-- PostgreSQL database dump
--

\restrict kWmoek0VMhUWeOfzmeRKAKefrL0qYaweVvcbj2juikYD3cvKVJ268aFcuKCq1I6

-- Dumped from database version 17.8
-- Dumped by pg_dump version 17.8

-- Started on 2026-04-23 22:53:04

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 883 (class 1247 OID 16605)
-- Name: employee_role_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.employee_role_enum AS ENUM (
    'хозяин АЗС',
    'менеджер',
    'сотрудник_азс',
    'мастер_шиномонтажа',
    'оператор_автомойки',
    'кладовщик'
);


--
-- TOC entry 907 (class 1247 OID 16690)
-- Name: equipment_status_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.equipment_status_enum AS ENUM (
    'исправно',
    'требует_обслуживания',
    'в_ремонте',
    'списано'
);


--
-- TOC entry 904 (class 1247 OID 16676)
-- Name: equipment_type_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.equipment_type_enum AS ENUM (
    'станок',
    'балансировочный_стенд',
    'домкрат',
    'компрессор',
    'инструмент',
    'прочее'
);


--
-- TOC entry 910 (class 1247 OID 16700)
-- Name: order_status_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.order_status_enum AS ENUM (
    'новый',
    'в_работе',
    'выполнен',
    'отменен'
);


--
-- TOC entry 913 (class 1247 OID 16710)
-- Name: payment_type_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.payment_type_enum AS ENUM (
    'наличные',
    'карта',
    'онлайн'
);


--
-- TOC entry 889 (class 1247 OID 16624)
-- Name: priority_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.priority_enum AS ENUM (
    'низкий',
    'средний',
    'высокий',
    'критический'
);


--
-- TOC entry 892 (class 1247 OID 16634)
-- Name: request_status_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.request_status_enum AS ENUM (
    'новая',
    'в_работе',
    'выполнена',
    'отклонена',
    'отменена'
);


--
-- TOC entry 886 (class 1247 OID 16618)
-- Name: request_type_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.request_type_enum AS ENUM (
    'плановая',
    'внеплановая'
);


--
-- TOC entry 898 (class 1247 OID 16658)
-- Name: supply_status_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.supply_status_enum AS ENUM (
    'создана',
    'в_пути',
    'получена',
    'отменена'
);


--
-- TOC entry 901 (class 1247 OID 16668)
-- Name: tire_service_status_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tire_service_status_enum AS ENUM (
    'работает',
    'не_работает',
    'на_паузе'
);


--
-- TOC entry 895 (class 1247 OID 16646)
-- Name: unit_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.unit_enum AS ENUM (
    'шт',
    'л',
    'кг',
    'м',
    'комплект'
);


--
-- TOC entry 919 (class 1247 OID 16724)
-- Name: wash_program_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.wash_program_enum AS ENUM (
    'вода',
    'пена',
    'цветная пена',
    'воск',
    'пылесос',
    'осмос'
);


--
-- TOC entry 916 (class 1247 OID 16718)
-- Name: wash_shift_status_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.wash_shift_status_enum AS ENUM (
    'открыта',
    'закрыта'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 218 (class 1259 OID 16738)
-- Name: АЗС; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."АЗС" (
    "ид_азс" integer NOT NULL,
    "название" character varying(150) NOT NULL,
    "город" character varying(100) NOT NULL,
    "адрес" character varying(255) NOT NULL
);


--
-- TOC entry 217 (class 1259 OID 16737)
-- Name: АЗС_ид_азс_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."АЗС" ALTER COLUMN "ид_азс" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."АЗС_ид_азс_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 240 (class 1259 OID 16907)
-- Name: ВИДЫ_РАБОТ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ВИДЫ_РАБОТ" (
    "ид" integer NOT NULL,
    "название" character varying(150) NOT NULL,
    "описание" text,
    "базовая_цена" numeric(12,2) NOT NULL,
    CONSTRAINT "ВИДЫ_РАБОТ_базовая_цена_check" CHECK (("базовая_цена" >= (0)::numeric))
);


--
-- TOC entry 239 (class 1259 OID 16906)
-- Name: ВИДЫ_РАБОТ_ид_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ВИДЫ_РАБОТ" ALTER COLUMN "ид" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ВИДЫ_РАБОТ_ид_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 226 (class 1259 OID 16799)
-- Name: ВЛОЖЕНИЯ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ВЛОЖЕНИЯ" (
    "ид_вложения" integer NOT NULL,
    "ид_заявки" integer NOT NULL,
    "путь_к_файлу" text NOT NULL,
    "дата_загрузки" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 16798)
-- Name: ВЛОЖЕНИЯ_ид_вложения_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ВЛОЖЕНИЯ" ALTER COLUMN "ид_вложения" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ВЛОЖЕНИЯ_ид_вложения_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 244 (class 1259 OID 16925)
-- Name: ЗАКАЗЫ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ЗАКАЗЫ" (
    "ид_заказа" integer NOT NULL,
    "ид_шиномонтажа" integer NOT NULL,
    "ид_исполнителя" integer,
    "ид_клиента" integer NOT NULL,
    "статус" public.order_status_enum DEFAULT 'новый'::public.order_status_enum NOT NULL,
    "итоговая_сумма" numeric(12,2) DEFAULT 0 NOT NULL,
    "тип_оплаты" public.payment_type_enum,
    "комментарий" text,
    "дата_создания" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "дата_завершения" timestamp without time zone,
    CONSTRAINT "chk_заказы_даты" CHECK ((("дата_завершения" IS NULL) OR ("дата_завершения" >= "дата_создания"))),
    CONSTRAINT "ЗАКАЗЫ_итоговая_сумма_check" CHECK (("итоговая_сумма" >= (0)::numeric))
);


--
-- TOC entry 243 (class 1259 OID 16924)
-- Name: ЗАКАЗЫ_ид_заказа_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ЗАКАЗЫ" ALTER COLUMN "ид_заказа" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ЗАКАЗЫ_ид_заказа_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 16764)
-- Name: ЗАЯВКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ЗАЯВКИ" (
    "ид_заявки" integer NOT NULL,
    "ид_заявителя" integer NOT NULL,
    "ид_исполнителя" integer,
    "тип" public.request_type_enum NOT NULL,
    "описание" text NOT NULL,
    "приоритет" public.priority_enum DEFAULT 'средний'::public.priority_enum NOT NULL,
    "статус" public.request_status_enum DEFAULT 'новая'::public.request_status_enum NOT NULL,
    "дата_создания" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "срок_выполнения" timestamp without time zone,
    "дата_начала" timestamp without time zone,
    "дата_завершения" timestamp without time zone,
    "комментарий_исполнителя" text,
    CONSTRAINT "chk_заявки_даты" CHECK ((("дата_начала" IS NULL) OR ("дата_начала" >= "дата_создания"))),
    CONSTRAINT "chk_заявки_даты_2" CHECK ((("дата_завершения" IS NULL) OR ("дата_начала" IS NULL) OR ("дата_завершения" >= "дата_начала")))
);


--
-- TOC entry 221 (class 1259 OID 16763)
-- Name: ЗАЯВКИ_ид_заявки_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ЗАЯВКИ" ALTER COLUMN "ид_заявки" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ЗАЯВКИ_ид_заявки_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 16787)
-- Name: ИСТОРИЯ_СТАТУСОВ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ИСТОРИЯ_СТАТУСОВ" (
    "ид_записи" integer NOT NULL,
    "ид_заявки" integer NOT NULL,
    "статус_до" public.request_status_enum,
    "статус_после" public.request_status_enum NOT NULL,
    "дата_изменения" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 223 (class 1259 OID 16786)
-- Name: ИСТОРИЯ_СТАТУСОВ_ид_записи_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ИСТОРИЯ_СТАТУСОВ" ALTER COLUMN "ид_записи" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ИСТОРИЯ_СТАТУСОВ_ид_записи_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 242 (class 1259 OID 16918)
-- Name: КЛИЕНТЫ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."КЛИЕНТЫ" (
    "ид_клиента" integer NOT NULL,
    "имя" character varying(150) NOT NULL,
    "телефон" character varying(20) NOT NULL,
    "номер_авто" character varying(20) NOT NULL,
    "модель_авто" character varying(100) NOT NULL,
    "дата_регистрации" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 241 (class 1259 OID 16917)
-- Name: КЛИЕНТЫ_ид_клиента_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."КЛИЕНТЫ" ALTER COLUMN "ид_клиента" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."КЛИЕНТЫ_ид_клиента_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 238 (class 1259 OID 16893)
-- Name: ОБОРУДОВАНИЕ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ОБОРУДОВАНИЕ" (
    "ид_оборудования" integer NOT NULL,
    "ид_шиномонтажа" integer NOT NULL,
    "название" character varying(150) NOT NULL,
    "тип" public.equipment_type_enum NOT NULL,
    "статус" public.equipment_status_enum NOT NULL,
    "серийный_номер" character varying(100) NOT NULL,
    "дата_покупки" date,
    "дата_следующего_обслуживания" date,
    CONSTRAINT "chk_оборудование_даты" CHECK ((("дата_следующего_обслуживания" IS NULL) OR ("дата_покупки" IS NULL) OR ("дата_следующего_обслуживания" >= "дата_покупки")))
);


--
-- TOC entry 237 (class 1259 OID 16892)
-- Name: ОБОРУДОВАНИЕ_ид_оборудования_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ОБОРУДОВАНИЕ" ALTER COLUMN "ид_оборудования" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ОБОРУДОВАНИЕ_ид_оборудования_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 252 (class 1259 OID 17007)
-- Name: ПЛАТЕЖИ_СМЕНЫ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ПЛАТЕЖИ_СМЕНЫ" (
    "ид_платежа" integer NOT NULL,
    "ид_смены" integer NOT NULL,
    "способ_оплаты" public.payment_type_enum NOT NULL,
    "сумма" numeric(12,2) NOT NULL,
    "дата_и_время" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT "ПЛАТЕЖИ_СМЕНЫ_сумма_check" CHECK (("сумма" > (0)::numeric))
);


--
-- TOC entry 251 (class 1259 OID 17006)
-- Name: ПЛАТЕЖИ_СМЕНЫ_ид_платежа_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ПЛАТЕЖИ_СМЕНЫ" ALTER COLUMN "ид_платежа" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ПЛАТЕЖИ_СМЕНЫ_ид_платежа_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 246 (class 1259 OID 16953)
-- Name: ПОЗИЦИИ_ЗАКАЗА; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ПОЗИЦИИ_ЗАКАЗА" (
    "ид_позиции" integer NOT NULL,
    "ид_заказа" integer NOT NULL,
    "ид_вида_работы" integer NOT NULL,
    "количество" integer NOT NULL,
    "цена_за_единицу" numeric(12,2) NOT NULL,
    "сумма_позиции" numeric(12,2) NOT NULL,
    CONSTRAINT "chk_позиции_заказа_сумма" CHECK (("сумма_позиции" = round((("количество")::numeric * "цена_за_единицу"), 2))),
    CONSTRAINT "ПОЗИЦИИ_ЗАКАЗА_количество_check" CHECK (("количество" > 0)),
    CONSTRAINT "ПОЗИЦИИ_ЗАКАЗА_сумма_позиции_check" CHECK (("сумма_позиции" >= (0)::numeric)),
    CONSTRAINT "ПОЗИЦИИ_ЗАКАЗА_цена_за_единицу_check" CHECK (("цена_за_единицу" >= (0)::numeric))
);


--
-- TOC entry 245 (class 1259 OID 16952)
-- Name: ПОЗИЦИИ_ЗАКАЗА_ид_позиции_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ПОЗИЦИИ_ЗАКАЗА" ALTER COLUMN "ид_позиции" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ПОЗИЦИИ_ЗАКАЗА_ид_позиции_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 232 (class 1259 OID 16844)
-- Name: ПОЗИЦИИ_ПОСТАВКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ПОЗИЦИИ_ПОСТАВКИ" (
    "ид_позиции" integer NOT NULL,
    "ид_поставки" integer NOT NULL,
    "ид_расходника" integer NOT NULL,
    "количество" integer NOT NULL,
    "цена_за_единицу" numeric(12,2) NOT NULL,
    CONSTRAINT "ПОЗИЦИИ_ПОСТАВ_цена_за_единицу_check" CHECK (("цена_за_единицу" >= (0)::numeric)),
    CONSTRAINT "ПОЗИЦИИ_ПОСТАВКИ_количество_check" CHECK (("количество" > 0))
);


--
-- TOC entry 231 (class 1259 OID 16843)
-- Name: ПОЗИЦИИ_ПОСТАВКИ_ид_позиции_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ПОЗИЦИИ_ПОСТАВКИ" ALTER COLUMN "ид_позиции" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ПОЗИЦИИ_ПОСТАВКИ_ид_позиции_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 230 (class 1259 OID 16828)
-- Name: ПОСТАВКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ПОСТАВКИ" (
    "ид_поставки" integer NOT NULL,
    "ид_сотрудника" integer NOT NULL,
    "номер_накладной" character varying(50) NOT NULL,
    "поставщик" character varying(150) NOT NULL,
    "дата_создания" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "дата_поступления" timestamp without time zone,
    "статус" public.supply_status_enum DEFAULT 'создана'::public.supply_status_enum NOT NULL,
    "комментарий" text,
    CONSTRAINT "chk_поставки_даты" CHECK ((("дата_поступления" IS NULL) OR ("дата_поступления" >= "дата_создания")))
);


--
-- TOC entry 229 (class 1259 OID 16827)
-- Name: ПОСТАВКИ_ид_поставки_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ПОСТАВКИ" ALTER COLUMN "ид_поставки" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ПОСТАВКИ_ид_поставки_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 254 (class 1259 OID 17020)
-- Name: ПРОГРАММЫ_МОЙКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ПРОГРАММЫ_МОЙКИ" (
    "ид_операции" integer NOT NULL,
    "ид_смены" integer NOT NULL,
    "название_программы" public.wash_program_enum NOT NULL,
    "время_начала" timestamp without time zone NOT NULL,
    "время_завершения" timestamp without time zone,
    "сумма" numeric(12,2) NOT NULL,
    CONSTRAINT "chk_программы_мойки_даты" CHECK ((("время_завершения" IS NULL) OR ("время_завершения" >= "время_начала"))),
    CONSTRAINT "ПРОГРАММЫ_МОЙКИ_сумма_check" CHECK (("сумма" >= (0)::numeric))
);


--
-- TOC entry 253 (class 1259 OID 17019)
-- Name: ПРОГРАММЫ_МОЙКИ_ид_операции_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ПРОГРАММЫ_МОЙКИ" ALTER COLUMN "ид_операции" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ПРОГРАММЫ_МОЙКИ_ид_операции_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 16813)
-- Name: РАСХОДНИКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."РАСХОДНИКИ" (
    "ид_расходника" integer NOT NULL,
    "наименование" character varying(150) NOT NULL,
    "единица_измерения" public.unit_enum NOT NULL,
    "кол_текущее" integer DEFAULT 0 NOT NULL,
    "кол_минимальный" integer DEFAULT 0 NOT NULL,
    "кол_максимальный" integer DEFAULT 0 NOT NULL,
    CONSTRAINT "chk_расходники_лимиты" CHECK (("кол_максимальный" >= "кол_минимальный")),
    CONSTRAINT "РАСХОДНИКИ_кол_максимальный_check" CHECK (("кол_максимальный" >= 0)),
    CONSTRAINT "РАСХОДНИКИ_кол_минимальный_check" CHECK (("кол_минимальный" >= 0)),
    CONSTRAINT "РАСХОДНИКИ_кол_текущее_check" CHECK (("кол_текущее" >= 0))
);


--
-- TOC entry 227 (class 1259 OID 16812)
-- Name: РАСХОДНИКИ_ид_расходника_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."РАСХОДНИКИ" ALTER COLUMN "ид_расходника" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."РАСХОДНИКИ_ид_расходника_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 250 (class 1259 OID 16989)
-- Name: СМЕНА_АВТОМОЙКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."СМЕНА_АВТОМОЙКИ" (
    "ид_смены" integer NOT NULL,
    "ид_азс" integer NOT NULL,
    "ид_сотрудника" integer NOT NULL,
    "время_открытия" timestamp without time zone NOT NULL,
    "время_закрытия" timestamp without time zone,
    "статус" public.wash_shift_status_enum DEFAULT 'открыта'::public.wash_shift_status_enum NOT NULL,
    CONSTRAINT "chk_смена_автомойки_даты" CHECK ((("время_закрытия" IS NULL) OR ("время_закрытия" >= "время_открытия")))
);


--
-- TOC entry 249 (class 1259 OID 16988)
-- Name: СМЕНА_АВТОМОЙКИ_ид_смены_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."СМЕНА_АВТОМОЙКИ" ALTER COLUMN "ид_смены" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."СМЕНА_АВТОМОЙКИ_ид_смены_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 16746)
-- Name: СОТРУДНИКИ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."СОТРУДНИКИ" (
    "ид_сотрудника" integer NOT NULL,
    "ид_телеграм" bigint,
    "имя" character varying(150) NOT NULL,
    "роль" public.employee_role_enum NOT NULL,
    "телефон" character varying(20),
    "зарплата" numeric(12,2) DEFAULT 0 NOT NULL,
    "ид_азс" integer NOT NULL,
    "дата_регистрации" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT "СОТРУДНИКИ_зарплата_check" CHECK (("зарплата" >= (0)::numeric))
);


--
-- TOC entry 219 (class 1259 OID 16745)
-- Name: СОТРУДНИКИ_ид_сотрудника_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."СОТРУДНИКИ" ALTER COLUMN "ид_сотрудника" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."СОТРУДНИКИ_ид_сотрудника_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 234 (class 1259 OID 16864)
-- Name: СПИСАНИЯ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."СПИСАНИЯ" (
    "ид_списания" integer NOT NULL,
    "ид_расходника" integer NOT NULL,
    "ид_заявки" integer NOT NULL,
    "количество" integer NOT NULL,
    "дата_и_время" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT "СПИСАНИЯ_количество_check" CHECK (("количество" > 0))
);


--
-- TOC entry 233 (class 1259 OID 16863)
-- Name: СПИСАНИЯ_ид_списания_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."СПИСАНИЯ" ALTER COLUMN "ид_списания" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."СПИСАНИЯ_ид_списания_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 248 (class 1259 OID 16975)
-- Name: ХРАНЕНИЕ_ШИН; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ХРАНЕНИЕ_ШИН" (
    "ид_записи" integer NOT NULL,
    "ид_заказа" integer NOT NULL,
    "количество_шин" integer NOT NULL,
    "место_хранения" character varying(100) NOT NULL,
    CONSTRAINT "ХРАНЕНИЕ_ШИН_количество_шин_check" CHECK (("количество_шин" > 0))
);


--
-- TOC entry 247 (class 1259 OID 16974)
-- Name: ХРАНЕНИЕ_ШИН_ид_записи_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ХРАНЕНИЕ_ШИН" ALTER COLUMN "ид_записи" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ХРАНЕНИЕ_ШИН_ид_записи_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 236 (class 1259 OID 16882)
-- Name: ШИНОМОНТАЖ; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."ШИНОМОНТАЖ" (
    "ид_шиномонтажа" integer NOT NULL,
    "ид_азс" integer NOT NULL,
    "название" character varying(150) NOT NULL,
    "статус" public.tire_service_status_enum NOT NULL,
    "телефон" character varying(20)
);


--
-- TOC entry 235 (class 1259 OID 16881)
-- Name: ШИНОМОНТАЖ_ид_шиномонтажа_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public."ШИНОМОНТАЖ" ALTER COLUMN "ид_шиномонтажа" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."ШИНОМОНТАЖ_ид_шиномонтажа_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5056 (class 0 OID 16738)
-- Dependencies: 218
-- Data for Name: АЗС; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."АЗС" ("ид_азс", "название", "город", "адрес") FROM stdin;
1	АЗС Север 01	Москва	Ленинградский проспект, 37
2	АЗС Север 02	Санкт-Петербург	Московский проспект, 120
3	АЗС Север 03	Казань	Проспект Победы, 91
4	АЗС Север 04	Екатеринбург	улица Малышева, 15
5	АЗС Север 05	Нижний Новгород	улица Родионова, 187
6	АЗС Север 06	Самара	Московское шоссе, 45
7	АЗС Север 07	Уфа	проспект Октября, 84
8	АЗС Север 08	Челябинск	улица Братьев Кашириных, 112
9	АЗС Север 09	Краснодар	улица Северная, 310
10	АЗС Север 10	Ростов-на-Дону	проспект Стачки, 78
11	АЗС Север 11	Новосибирск	Красный проспект, 65
12	АЗС Север 12	Воронеж	Московский проспект, 129
\.


--
-- TOC entry 5078 (class 0 OID 16907)
-- Dependencies: 240
-- Data for Name: ВИДЫ_РАБОТ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ВИДЫ_РАБОТ" ("ид", "название", "описание", "базовая_цена") FROM stdin;
1	Снятие и установка 4 колес	Базовая операция сезонной замены комплекта колес.	2200.00
2	Балансировка 4 колес	Балансировка комплекта из четырех колес.	1800.00
3	Ремонт прокола	Ремонт прокола шины жгутом или грибком.	900.00
4	Ремонт бокового пореза	Сложный ремонт бокового пореза шины.	2500.00
5	Подкачка колес	Проверка давления и подкачка до нормы.	300.00
6	Хранение шин на сезон	Прием комплекта шин на сезонное хранение.	4500.00
7	Комплекс сезонный премиум	Замена, балансировка, мойка колес, пакетирование.	5200.00
8	Проверка состояния шин	Диагностика износа, давления и состояния дисков.	700.00
\.


--
-- TOC entry 5064 (class 0 OID 16799)
-- Dependencies: 226
-- Data for Name: ВЛОЖЕНИЯ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ВЛОЖЕНИЯ" ("ид_вложения", "ид_заявки", "путь_к_файлу", "дата_загрузки") FROM stdin;
1	1	/files/requests/1/plan_checklist.pdf	2025-01-01 01:00:00
2	1	/files/requests/1/work_report.jpg	2025-01-02 04:00:00
3	2	/files/requests/2/plan_checklist.pdf	2025-03-02 01:00:00
4	2	/files/requests/2/work_report.jpg	2025-03-06 04:00:00
5	3	/files/requests/3/plan_checklist.pdf	2025-05-01 01:00:00
6	3	/files/requests/3/work_report.jpg	2025-05-02 04:00:00
7	4	/files/requests/4/photo_before_4.jpg	2025-06-01 09:20:00
8	4	/files/requests/4/diagnostic_note_4.pdf	2025-06-01 15:00:00
9	4	/files/requests/4/photo_after_4.jpg	2025-06-01 21:00:00
10	5	/files/requests/5/photo_before_5.jpg	2025-07-08 16:20:00
11	5	/files/requests/5/diagnostic_note_5.pdf	2025-07-08 20:00:00
12	5	/files/requests/5/photo_after_5.jpg	2025-07-09 00:00:00
13	6	/files/requests/6/photo_before_6.jpg	2025-08-14 12:20:00
14	7	/files/requests/7/photo_before_7.jpg	2025-09-20 16:20:00
15	7	/files/requests/7/diagnostic_note_7.pdf	2025-09-21 01:00:00
16	7	/files/requests/7/photo_after_7.jpg	2025-09-21 06:00:00
17	8	/files/requests/8/plan_checklist.pdf	2025-01-08 01:00:00
18	8	/files/requests/8/work_report.jpg	2025-01-12 04:00:00
19	9	/files/requests/9/plan_checklist.pdf	2025-03-09 01:00:00
20	9	/files/requests/9/work_report.jpg	2025-03-10 04:00:00
21	10	/files/requests/10/plan_checklist.pdf	2025-05-08 01:00:00
22	10	/files/requests/10/work_report.jpg	2025-05-12 04:00:00
23	11	/files/requests/11/photo_before_11.jpg	2025-06-10 17:20:00
24	11	/files/requests/11/diagnostic_note_11.pdf	2025-06-10 23:00:00
25	11	/files/requests/11/photo_after_11.jpg	2025-06-11 08:00:00
26	12	/files/requests/12/photo_before_12.jpg	2025-07-17 12:20:00
27	12	/files/requests/12/diagnostic_note_12.pdf	2025-07-17 15:00:00
28	12	/files/requests/12/photo_after_12.jpg	2025-07-19 01:00:00
29	13	/files/requests/13/photo_before_13.jpg	2025-08-23 15:20:00
30	13	/files/requests/13/diagnostic_note_13.pdf	2025-08-23 22:00:00
31	13	/files/requests/13/photo_after_13.jpg	2025-08-24 12:00:00
32	14	/files/requests/14/photo_before_14.jpg	2025-09-29 16:20:00
33	14	/files/requests/14/diagnostic_note_14.pdf	2025-09-30 01:00:00
34	14	/files/requests/14/photo_after_14.jpg	2025-09-30 15:00:00
35	15	/files/requests/15/plan_checklist.pdf	2025-01-15 01:00:00
36	15	/files/requests/15/work_report.jpg	2025-01-16 04:00:00
37	16	/files/requests/16/plan_checklist.pdf	2025-03-16 01:00:00
38	17	/files/requests/17/plan_checklist.pdf	2025-05-15 01:00:00
39	17	/files/requests/17/work_report.jpg	2025-05-16 04:00:00
40	18	/files/requests/18/photo_before_18.jpg	2025-06-19 14:20:00
41	18	/files/requests/18/diagnostic_note_18.pdf	2025-06-19 20:00:00
42	18	/files/requests/18/photo_after_18.jpg	2025-06-20 10:00:00
43	19	/files/requests/19/photo_before_19.jpg	2025-07-26 14:20:00
44	19	/files/requests/19/diagnostic_note_19.pdf	2025-07-26 16:00:00
45	19	/files/requests/19/photo_after_19.jpg	2025-07-27 08:00:00
46	20	/files/requests/20/photo_before_20.jpg	2025-09-01 13:20:00
47	20	/files/requests/20/diagnostic_note_20.pdf	2025-09-01 16:00:00
48	20	/files/requests/20/photo_after_20.jpg	2025-09-03 02:00:00
49	21	/files/requests/21/photo_before_21.jpg	2025-10-08 20:20:00
50	21	/files/requests/21/diagnostic_note_21.pdf	2025-10-09 00:00:00
51	22	/files/requests/22/plan_checklist.pdf	2025-01-22 01:00:00
52	22	/files/requests/22/work_report.jpg	2025-01-27 04:00:00
53	23	/files/requests/23/plan_checklist.pdf	2025-03-23 01:00:00
54	24	/files/requests/24/plan_checklist.pdf	2025-05-22 01:00:00
55	24	/files/requests/24/work_report.jpg	2025-05-23 04:00:00
56	25	/files/requests/25/photo_before_25.jpg	2025-06-28 09:20:00
57	25	/files/requests/25/diagnostic_note_25.pdf	2025-06-28 17:00:00
58	26	/files/requests/26/photo_before_26.jpg	2025-08-04 14:20:00
59	26	/files/requests/26/diagnostic_note_26.pdf	2025-08-04 22:00:00
60	26	/files/requests/26/photo_after_26.jpg	2025-08-06 02:00:00
61	27	/files/requests/27/photo_before_27.jpg	2025-09-10 17:20:00
62	27	/files/requests/27/diagnostic_note_27.pdf	2025-09-10 21:00:00
63	27	/files/requests/27/photo_after_27.jpg	2025-09-11 15:00:00
64	28	/files/requests/28/photo_before_28.jpg	2025-10-17 07:20:00
65	28	/files/requests/28/diagnostic_note_28.pdf	2025-10-17 11:00:00
66	29	/files/requests/29/plan_checklist.pdf	2025-01-29 01:00:00
67	29	/files/requests/29/work_report.jpg	2025-01-30 04:00:00
68	30	/files/requests/30/plan_checklist.pdf	2025-03-30 01:00:00
69	31	/files/requests/31/plan_checklist.pdf	2025-05-29 01:00:00
70	31	/files/requests/31/work_report.jpg	2025-06-02 04:00:00
71	32	/files/requests/32/photo_before_32.jpg	2025-07-07 13:20:00
72	33	/files/requests/33/photo_before_33.jpg	2025-08-13 08:20:00
73	33	/files/requests/33/diagnostic_note_33.pdf	2025-08-13 10:00:00
74	33	/files/requests/33/photo_after_33.jpg	2025-08-13 21:00:00
75	34	/files/requests/34/photo_before_34.jpg	2025-09-19 13:20:00
76	35	/files/requests/35/photo_before_35.jpg	2025-10-26 10:20:00
77	36	/files/requests/36/plan_checklist.pdf	2025-02-05 01:00:00
78	36	/files/requests/36/work_report.jpg	2025-02-09 04:00:00
79	37	/files/requests/37/plan_checklist.pdf	2025-04-06 01:00:00
80	37	/files/requests/37/work_report.jpg	2025-04-11 04:00:00
81	38	/files/requests/38/plan_checklist.pdf	2025-06-05 01:00:00
82	38	/files/requests/38/work_report.jpg	2025-06-08 04:00:00
83	39	/files/requests/39/photo_before_39.jpg	2025-07-16 13:20:00
84	39	/files/requests/39/diagnostic_note_39.pdf	2025-07-16 16:00:00
85	39	/files/requests/39/photo_after_39.jpg	2025-07-17 00:00:00
86	40	/files/requests/40/photo_before_40.jpg	2025-08-22 09:20:00
87	40	/files/requests/40/diagnostic_note_40.pdf	2025-08-22 14:00:00
88	41	/files/requests/41/photo_before_41.jpg	2025-09-28 06:20:00
89	41	/files/requests/41/diagnostic_note_41.pdf	2025-09-28 10:00:00
90	42	/files/requests/42/photo_before_42.jpg	2025-11-04 20:20:00
91	42	/files/requests/42/diagnostic_note_42.pdf	2025-11-05 04:00:00
92	43	/files/requests/43/plan_checklist.pdf	2025-02-12 01:00:00
93	43	/files/requests/43/work_report.jpg	2025-02-15 04:00:00
94	44	/files/requests/44/plan_checklist.pdf	2025-04-13 01:00:00
95	44	/files/requests/44/work_report.jpg	2025-04-18 04:00:00
96	45	/files/requests/45/plan_checklist.pdf	2025-06-12 01:00:00
97	45	/files/requests/45/work_report.jpg	2025-06-17 04:00:00
98	46	/files/requests/46/photo_before_46.jpg	2025-07-25 12:20:00
99	46	/files/requests/46/diagnostic_note_46.pdf	2025-07-25 18:00:00
100	47	/files/requests/47/photo_before_47.jpg	2025-08-31 11:20:00
101	47	/files/requests/47/diagnostic_note_47.pdf	2025-08-31 16:00:00
102	47	/files/requests/47/photo_after_47.jpg	2025-09-01 11:00:00
103	48	/files/requests/48/photo_before_48.jpg	2025-10-07 15:20:00
104	48	/files/requests/48/diagnostic_note_48.pdf	2025-10-07 22:00:00
105	48	/files/requests/48/photo_after_48.jpg	2025-10-09 06:00:00
106	49	/files/requests/49/photo_before_49.jpg	2025-11-13 18:20:00
107	49	/files/requests/49/diagnostic_note_49.pdf	2025-11-13 23:00:00
108	49	/files/requests/49/photo_after_49.jpg	2025-11-14 09:00:00
109	50	/files/requests/50/plan_checklist.pdf	2025-02-19 01:00:00
110	50	/files/requests/50/work_report.jpg	2025-02-24 04:00:00
111	51	/files/requests/51/plan_checklist.pdf	2025-04-20 01:00:00
112	51	/files/requests/51/work_report.jpg	2025-04-24 04:00:00
113	52	/files/requests/52/plan_checklist.pdf	2025-06-19 01:00:00
114	52	/files/requests/52/work_report.jpg	2025-06-21 04:00:00
115	53	/files/requests/53/photo_before_53.jpg	2025-08-03 13:20:00
116	53	/files/requests/53/diagnostic_note_53.pdf	2025-08-03 19:00:00
117	53	/files/requests/53/photo_after_53.jpg	2025-08-04 01:00:00
118	54	/files/requests/54/photo_before_54.jpg	2025-09-09 06:20:00
119	54	/files/requests/54/diagnostic_note_54.pdf	2025-09-09 13:00:00
120	54	/files/requests/54/photo_after_54.jpg	2025-09-10 19:00:00
121	55	/files/requests/55/photo_before_55.jpg	2025-10-16 17:20:00
122	55	/files/requests/55/diagnostic_note_55.pdf	2025-10-17 01:00:00
123	55	/files/requests/55/photo_after_55.jpg	2025-10-17 06:00:00
124	56	/files/requests/56/photo_before_56.jpg	2025-11-22 15:20:00
125	56	/files/requests/56/diagnostic_note_56.pdf	2025-11-22 20:00:00
126	57	/files/requests/57/plan_checklist.pdf	2025-02-26 01:00:00
127	57	/files/requests/57/work_report.jpg	2025-03-02 04:00:00
128	58	/files/requests/58/plan_checklist.pdf	2025-04-27 01:00:00
129	58	/files/requests/58/work_report.jpg	2025-04-29 04:00:00
130	59	/files/requests/59/plan_checklist.pdf	2025-06-26 01:00:00
131	59	/files/requests/59/work_report.jpg	2025-07-01 04:00:00
132	60	/files/requests/60/photo_before_60.jpg	2025-08-12 08:20:00
133	60	/files/requests/60/diagnostic_note_60.pdf	2025-08-12 16:00:00
134	60	/files/requests/60/photo_after_60.jpg	2025-08-13 00:00:00
135	61	/files/requests/61/photo_before_61.jpg	2025-09-18 14:20:00
136	61	/files/requests/61/diagnostic_note_61.pdf	2025-09-18 20:00:00
137	61	/files/requests/61/photo_after_61.jpg	2025-09-20 02:00:00
138	62	/files/requests/62/photo_before_62.jpg	2025-10-25 10:20:00
139	63	/files/requests/63/photo_before_63.jpg	2025-12-01 17:20:00
140	64	/files/requests/64/plan_checklist.pdf	2025-03-05 01:00:00
141	64	/files/requests/64/work_report.jpg	2025-03-06 04:00:00
142	65	/files/requests/65/plan_checklist.pdf	2025-05-04 01:00:00
143	65	/files/requests/65/work_report.jpg	2025-05-06 04:00:00
144	66	/files/requests/66/plan_checklist.pdf	2025-07-03 01:00:00
145	66	/files/requests/66/work_report.jpg	2025-07-08 04:00:00
146	67	/files/requests/67/photo_before_67.jpg	2025-08-21 07:20:00
147	68	/files/requests/68/photo_before_68.jpg	2025-09-27 06:20:00
148	69	/files/requests/69/photo_before_69.jpg	2025-11-03 16:20:00
149	69	/files/requests/69/diagnostic_note_69.pdf	2025-11-03 19:00:00
150	69	/files/requests/69/photo_after_69.jpg	2025-11-03 21:00:00
151	70	/files/requests/70/photo_before_70.jpg	2025-12-10 07:20:00
152	70	/files/requests/70/diagnostic_note_70.pdf	2025-12-10 11:00:00
153	70	/files/requests/70/photo_after_70.jpg	2025-12-10 17:00:00
154	71	/files/requests/71/plan_checklist.pdf	2025-03-12 01:00:00
155	71	/files/requests/71/work_report.jpg	2025-03-16 04:00:00
156	72	/files/requests/72/plan_checklist.pdf	2025-05-11 01:00:00
157	72	/files/requests/72/work_report.jpg	2025-05-15 04:00:00
158	73	/files/requests/73/plan_checklist.pdf	2025-07-10 01:00:00
159	73	/files/requests/73/work_report.jpg	2025-07-12 04:00:00
160	74	/files/requests/74/photo_before_74.jpg	2025-08-30 09:20:00
161	74	/files/requests/74/diagnostic_note_74.pdf	2025-08-30 13:00:00
162	74	/files/requests/74/photo_after_74.jpg	2025-08-30 16:00:00
163	75	/files/requests/75/photo_before_75.jpg	2025-10-06 15:20:00
164	75	/files/requests/75/diagnostic_note_75.pdf	2025-10-07 00:00:00
165	75	/files/requests/75/photo_after_75.jpg	2025-10-07 04:00:00
166	76	/files/requests/76/photo_before_76.jpg	2025-11-12 07:20:00
167	76	/files/requests/76/diagnostic_note_76.pdf	2025-11-12 12:00:00
168	76	/files/requests/76/photo_after_76.jpg	2025-11-13 23:00:00
169	77	/files/requests/77/photo_before_77.jpg	2025-12-19 18:20:00
170	77	/files/requests/77/diagnostic_note_77.pdf	2025-12-20 01:00:00
171	77	/files/requests/77/photo_after_77.jpg	2025-12-21 08:00:00
172	78	/files/requests/78/plan_checklist.pdf	2025-03-19 01:00:00
173	79	/files/requests/79/plan_checklist.pdf	2025-05-18 01:00:00
174	79	/files/requests/79/work_report.jpg	2025-05-19 04:00:00
175	80	/files/requests/80/plan_checklist.pdf	2025-07-17 01:00:00
176	80	/files/requests/80/work_report.jpg	2025-07-20 04:00:00
177	81	/files/requests/81/photo_before_81.jpg	2025-09-08 18:20:00
178	82	/files/requests/82/photo_before_82.jpg	2025-10-15 08:20:00
179	82	/files/requests/82/diagnostic_note_82.pdf	2025-10-15 10:00:00
180	82	/files/requests/82/photo_after_82.jpg	2025-10-16 01:00:00
181	83	/files/requests/83/photo_before_83.jpg	2025-11-21 15:20:00
182	84	/files/requests/84/photo_before_84.jpg	2025-12-28 09:20:00
183	84	/files/requests/84/diagnostic_note_84.pdf	2025-12-28 11:00:00
184	84	/files/requests/84/photo_after_84.jpg	2025-12-29 10:00:00
\.


--
-- TOC entry 5082 (class 0 OID 16925)
-- Dependencies: 244
-- Data for Name: ЗАКАЗЫ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ЗАКАЗЫ" ("ид_заказа", "ид_шиномонтажа", "ид_исполнителя", "ид_клиента", "статус", "итоговая_сумма", "тип_оплаты", "комментарий", "дата_создания", "дата_завершения") FROM stdin;
1	1	5	8	выполнен	9700.00	онлайн	Сезонная замена с хранением.	2026-02-18 16:49:00	2026-02-18 18:19:00
2	1	5	15	выполнен	8300.00	карта	Проверить давление после балансировки.	2026-03-02 09:17:00	2026-03-02 10:23:00
3	1	5	22	выполнен	1300.00	карта	Клиент ожидал на месте.	2026-03-12 13:11:00	2026-03-12 14:31:00
4	1	5	29	в_работе	700.00	онлайн	Проверить давление после балансировки.	2025-01-06 16:12:00	\N
5	1	5	36	выполнен	7000.00	наличные	Клиент ожидал на месте.	2025-08-18 08:05:00	2025-08-18 09:31:00
6	1	5	43	отменен	0.00	карта	Без дополнительных замечаний.	2025-09-29 13:27:00	2025-09-29 13:42:00
7	1	5	50	в_работе	7900.00	онлайн	Проверить давление после балансировки.	2025-04-29 09:46:00	\N
8	2	12	57	выполнен	3400.00	наличные	Сезонная замена с хранением.	2025-05-22 17:48:00	2025-05-22 18:59:00
9	2	12	4	выполнен	6900.00	наличные	Клиент попросил проверить износ передних шин.	2025-06-04 08:45:00	2025-06-04 09:55:00
10	2	12	11	выполнен	2200.00	карта	Без дополнительных замечаний.	2026-03-23 08:36:00	2026-03-23 10:12:00
11	2	12	18	выполнен	9200.00	наличные	Клиент ожидал на месте.	2026-03-18 15:07:00	2026-03-18 16:33:00
12	2	12	25	в_работе	8300.00	онлайн	Проверить давление после балансировки.	2025-06-05 09:15:00	\N
13	2	12	32	выполнен	7000.00	онлайн	Сезонная замена с хранением.	2025-08-15 12:55:00	2025-08-15 14:24:00
14	2	12	39	выполнен	4700.00	наличные	Проверить давление после балансировки.	2025-11-17 11:16:00	2025-11-17 12:11:00
15	3	19	46	выполнен	2900.00	онлайн	Сезонная замена с хранением.	2025-08-19 17:30:00	2025-08-19 18:34:00
16	3	19	53	выполнен	8800.00	наличные	Без дополнительных замечаний.	2025-05-16 18:37:00	2025-05-16 19:37:00
17	3	19	60	выполнен	5300.00	онлайн	Без дополнительных замечаний.	2026-02-28 10:04:00	2026-02-28 11:18:00
18	3	19	7	выполнен	9200.00	наличные	Без дополнительных замечаний.	2025-12-25 14:17:00	2025-12-25 15:55:00
19	3	19	14	в_работе	3200.00	наличные	Проверить давление после балансировки.	2025-11-06 12:01:00	\N
20	3	19	21	выполнен	5400.00	карта	Без дополнительных замечаний.	2025-09-23 18:28:00	2025-09-23 19:26:00
21	3	19	28	выполнен	6100.00	карта	Проверить давление после балансировки.	2025-07-29 13:20:00	2025-07-29 14:15:00
22	4	26	35	выполнен	5200.00	карта	Клиент ожидал на месте.	2026-02-21 16:02:00	2026-02-21 17:17:00
23	4	26	42	выполнен	4500.00	наличные	Клиент ожидал на месте.	2026-02-27 08:42:00	2026-02-27 10:16:00
24	4	26	49	выполнен	4100.00	карта	Проверить давление после балансировки.	2026-01-23 15:40:00	2026-01-23 16:21:00
25	4	26	56	выполнен	2800.00	наличные	Клиент попросил проверить износ передних шин.	2025-03-04 08:40:00	2025-03-04 09:45:00
26	4	26	3	отменен	0.00	карта	Проверить давление после балансировки.	2025-04-26 09:29:00	2025-04-26 09:38:00
27	4	26	10	выполнен	900.00	карта	Клиент попросил проверить износ передних шин.	2026-03-04 15:30:00	2026-03-04 17:15:00
28	4	26	17	отменен	0.00	наличные	Сезонная замена с хранением.	2025-05-22 14:21:00	2025-05-22 14:34:00
29	5	33	24	выполнен	1600.00	онлайн	Сезонная замена с хранением.	2025-08-17 16:30:00	2025-08-17 18:15:00
30	5	33	31	выполнен	7700.00	карта	Проверить давление после балансировки.	2025-12-24 11:36:00	2025-12-24 13:03:00
31	5	33	38	выполнен	11900.00	онлайн	Проверить давление после балансировки.	2025-12-06 18:09:00	2025-12-06 18:48:00
32	5	33	45	выполнен	1800.00	онлайн	Проверить давление после балансировки.	2025-02-21 16:58:00	2025-02-21 17:51:00
33	5	33	52	выполнен	6100.00	наличные	Проверить давление после балансировки.	2026-02-05 12:21:00	2026-02-05 13:46:00
34	5	33	59	выполнен	7000.00	онлайн	Клиент попросил проверить износ передних шин.	2026-03-23 16:02:00	2026-03-23 17:07:00
35	5	33	6	выполнен	8000.00	наличные	Клиент попросил проверить износ передних шин.	2025-08-11 09:48:00	2025-08-11 10:35:00
36	6	40	13	выполнен	7900.00	карта	Клиент попросил проверить износ передних шин.	2025-05-31 13:23:00	2025-05-31 14:29:00
37	6	40	20	выполнен	700.00	наличные	Без дополнительных замечаний.	2025-11-09 14:39:00	2025-11-09 16:17:00
38	6	40	27	выполнен	5600.00	онлайн	Без дополнительных замечаний.	2025-08-24 12:42:00	2025-08-24 14:16:00
39	6	40	34	отменен	0.00	карта	Проверить давление после балансировки.	2025-10-28 12:40:00	2025-10-28 12:59:00
40	6	40	41	выполнен	7400.00	онлайн	Проверить давление после балансировки.	2025-02-24 11:24:00	2025-02-24 13:12:00
41	6	40	48	выполнен	5500.00	онлайн	Клиент ожидал на месте.	2025-05-21 08:36:00	2025-05-21 09:17:00
42	6	40	55	выполнен	7600.00	онлайн	Клиент попросил проверить износ передних шин.	2026-02-15 13:14:00	2026-02-15 15:08:00
43	7	47	2	выполнен	7000.00	карта	Сезонная замена с хранением.	2025-06-08 15:02:00	2025-06-08 15:53:00
44	7	47	9	отменен	0.00	карта	Без дополнительных замечаний.	2025-03-09 16:56:00	2025-03-09 17:17:00
45	7	47	16	в_работе	6500.00	наличные	Клиент попросил проверить износ передних шин.	2026-01-18 13:51:00	\N
46	7	47	23	выполнен	3800.00	карта	Клиент попросил проверить износ передних шин.	2026-02-09 14:00:00	2026-02-09 14:50:00
47	7	47	30	выполнен	1800.00	онлайн	Проверить давление после балансировки.	2025-12-12 11:30:00	2025-12-12 13:16:00
48	7	47	37	выполнен	2900.00	наличные	Клиент попросил проверить износ передних шин.	2025-12-25 12:41:00	2025-12-25 13:33:00
49	7	47	44	выполнен	10000.00	онлайн	Проверить давление после балансировки.	2025-05-01 16:08:00	2025-05-01 17:30:00
50	8	54	51	выполнен	8800.00	наличные	Проверить давление после балансировки.	2025-12-02 09:53:00	2025-12-02 11:20:00
51	8	54	58	отменен	0.00	онлайн	Без дополнительных замечаний.	2025-05-01 13:06:00	2025-05-01 13:28:00
52	8	54	5	выполнен	3800.00	наличные	Сезонная замена с хранением.	2025-04-08 09:54:00	2025-04-08 10:40:00
53	8	54	12	выполнен	2500.00	онлайн	Без дополнительных замечаний.	2025-03-06 17:13:00	2025-03-06 18:58:00
54	8	54	19	выполнен	300.00	наличные	Клиент попросил проверить износ передних шин.	2026-02-01 10:50:00	2026-02-01 11:25:00
55	8	54	26	выполнен	900.00	карта	Без дополнительных замечаний.	2025-12-05 08:08:00	2025-12-05 09:13:00
56	8	54	33	выполнен	5900.00	наличные	Без дополнительных замечаний.	2025-01-27 10:47:00	2025-01-27 11:36:00
57	9	61	40	выполнен	7300.00	наличные	Клиент попросил проверить износ передних шин.	2025-09-20 17:06:00	2025-09-20 18:09:00
58	9	61	47	выполнен	1800.00	карта	Без дополнительных замечаний.	2025-09-03 14:27:00	2025-09-03 16:04:00
59	9	61	54	в_работе	7600.00	онлайн	Проверить давление после балансировки.	2025-11-08 10:04:00	\N
60	10	68	1	в_работе	8400.00	онлайн	Сезонная замена с хранением.	2025-09-16 17:27:00	\N
61	10	68	8	выполнен	6100.00	наличные	Без дополнительных замечаний.	2025-07-31 13:52:00	2025-07-31 15:20:00
62	10	68	15	выполнен	5200.00	наличные	Клиент попросил проверить износ передних шин.	2025-07-11 10:43:00	2025-07-11 11:26:00
63	10	68	22	в_работе	7400.00	онлайн	Проверить давление после балансировки.	2026-01-17 13:51:00	\N
64	10	68	29	выполнен	6700.00	онлайн	Клиент ожидал на месте.	2025-07-01 18:48:00	2025-07-01 19:29:00
65	10	68	36	выполнен	7600.00	карта	Клиент ожидал на месте.	2025-09-17 11:09:00	2025-09-17 12:12:00
66	10	68	43	выполнен	7300.00	онлайн	Клиент попросил проверить износ передних шин.	2025-04-26 14:54:00	2025-04-26 16:48:00
67	11	75	50	выполнен	900.00	наличные	Клиент ожидал на месте.	2025-04-03 12:44:00	2025-04-03 14:02:00
68	11	75	57	в_работе	8400.00	наличные	Проверить давление после балансировки.	2025-12-03 14:04:00	\N
69	11	75	4	выполнен	4700.00	онлайн	Сезонная замена с хранением.	2025-06-24 10:23:00	2025-06-24 11:39:00
70	11	75	11	выполнен	1300.00	онлайн	Проверить давление после балансировки.	2026-01-22 17:03:00	2026-01-22 18:12:00
71	11	75	18	выполнен	1300.00	наличные	Клиент попросил проверить износ передних шин.	2025-05-20 11:48:00	2025-05-20 13:07:00
72	11	75	25	выполнен	600.00	наличные	Без дополнительных замечаний.	2025-04-23 14:38:00	2025-04-23 15:39:00
73	11	75	32	выполнен	8300.00	карта	Клиент попросил проверить износ передних шин.	2025-03-03 08:31:00	2025-03-03 09:28:00
74	12	82	39	выполнен	9700.00	онлайн	Проверить давление после балансировки.	2025-07-23 08:27:00	2025-07-23 09:11:00
75	12	82	46	выполнен	6700.00	онлайн	Проверить давление после балансировки.	2025-05-29 09:25:00	2025-05-29 10:41:00
76	12	82	53	выполнен	5100.00	наличные	Сезонная замена с хранением.	2026-03-09 09:15:00	2026-03-09 10:41:00
77	12	82	60	выполнен	4500.00	онлайн	Без дополнительных замечаний.	2025-06-20 10:04:00	2025-06-20 10:53:00
78	12	82	7	в_работе	900.00	карта	Клиент ожидал на месте.	2026-01-08 18:52:00	\N
79	12	82	14	в_работе	5800.00	карта	Без дополнительных замечаний.	2025-03-20 18:04:00	\N
80	12	82	21	выполнен	3400.00	карта	Без дополнительных замечаний.	2025-03-19 15:04:00	2025-03-19 16:59:00
\.


--
-- TOC entry 5060 (class 0 OID 16764)
-- Dependencies: 222
-- Data for Name: ЗАЯВКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ЗАЯВКИ" ("ид_заявки", "ид_заявителя", "ид_исполнителя", "тип", "описание", "приоритет", "статус", "дата_создания", "срок_выполнения", "дата_начала", "дата_завершения", "комментарий_исполнителя") FROM stdin;
1	4	7	плановая	Плановая проверка и калибровка балансировочного стенда.	средний	выполнена	2025-01-01 00:00:00	2025-01-08 00:00:00	2025-01-01 04:00:00	2025-01-02 04:00:00	Работы выполнены по чек-листу.
2	3	5	плановая	Плановая замена компрессорного масла и осмотр компрессора.	средний	выполнена	2025-03-02 00:00:00	2025-03-09 00:00:00	2025-03-02 04:00:00	2025-03-06 04:00:00	Работы выполнены по чек-листу.
3	3	2	плановая	Плановая ревизия пневмоинструмента и расходных материалов.	средний	выполнена	2025-05-01 00:00:00	2025-05-08 00:00:00	2025-05-01 04:00:00	2025-05-02 04:00:00	Плановая задача закрыта без замечаний.
4	3	2	внеплановая	На мойке перестал работать режим подачи воска.	критический	выполнена	2025-06-01 09:00:00	2025-06-04 09:00:00	2025-06-01 14:00:00	2025-06-01 21:00:00	Неисправность устранена, работоспособность восстановлена.
5	4	5	внеплановая	Шиномонтажный станок шумит при зажиме диска.	средний	выполнена	2025-07-08 16:00:00	2025-07-15 16:00:00	2025-07-08 19:00:00	2025-07-09 00:00:00	Неисправность устранена, работоспособность восстановлена.
6	4	7	внеплановая	Не хватает вентилей и грузиков 10 г на текущие заявки.	высокий	отклонена	2025-08-14 12:00:00	2025-08-17 12:00:00	\N	\N	Заявка отклонена после проверки: проблема не подтвердилась.
7	3	5	внеплановая	Оператор заметил запах гари у компрессора в боксе.	высокий	выполнена	2025-09-20 16:00:00	2025-09-23 16:00:00	2025-09-21 00:00:00	2025-09-21 06:00:00	Неисправность устранена, работоспособность восстановлена.
8	10	12	плановая	Плановая замена компрессорного масла и осмотр компрессора.	средний	выполнена	2025-01-08 00:00:00	2025-01-15 00:00:00	2025-01-08 04:00:00	2025-01-12 04:00:00	Работы выполнены по чек-листу.
9	10	12	плановая	Плановая ревизия пневмоинструмента и расходных материалов.	средний	выполнена	2025-03-09 00:00:00	2025-03-16 00:00:00	2025-03-09 04:00:00	2025-03-10 04:00:00	Плановая задача закрыта без замечаний.
10	10	14	плановая	Плановая проверка автомойки: фильтры, дозаторы, осмос.	средний	выполнена	2025-05-08 00:00:00	2025-05-15 00:00:00	2025-05-08 04:00:00	2025-05-12 04:00:00	Работы выполнены по чек-листу.
11	10	12	внеплановая	Оператор заметил запах гари у компрессора в боксе.	средний	выполнена	2025-06-10 17:00:00	2025-06-17 17:00:00	2025-06-10 22:00:00	2025-06-11 08:00:00	Неисправность устранена, работоспособность восстановлена.
12	10	14	внеплановая	На складе обнаружен пересорт по латкам и жгутам.	высокий	выполнена	2025-07-17 12:00:00	2025-07-20 12:00:00	2025-07-17 14:00:00	2025-07-19 01:00:00	Неисправность устранена, работоспособность восстановлена.
13	10	9	внеплановая	Пенный реагент на мойке расходуется быстрее обычного, нужна проверка.	высокий	выполнена	2025-08-23 15:00:00	2025-08-26 15:00:00	2025-08-23 21:00:00	2025-08-24 12:00:00	Неисправность устранена, работоспособность восстановлена.
14	10	12	внеплановая	Домкрат уводит в сторону под нагрузкой.	критический	выполнена	2025-09-29 16:00:00	2025-10-02 16:00:00	2025-09-30 00:00:00	2025-09-30 15:00:00	Неисправность устранена, работоспособность восстановлена.
15	17	16	плановая	Плановая ревизия пневмоинструмента и расходных материалов.	средний	выполнена	2025-01-15 00:00:00	2025-01-22 00:00:00	2025-01-15 04:00:00	2025-01-16 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
16	18	21	плановая	Плановая проверка автомойки: фильтры, дозаторы, осмос.	средний	в_работе	2025-03-16 00:00:00	2025-03-23 00:00:00	2025-03-16 04:00:00	\N	Работы начаты, оборудование выведено в сервисное окно.
17	18	16	плановая	Ежемесячная проверка складских остатков расходников.	средний	выполнена	2025-05-15 00:00:00	2025-05-22 00:00:00	2025-05-15 04:00:00	2025-05-16 04:00:00	Работы выполнены по чек-листу.
18	18	19	внеплановая	Домкрат уводит в сторону под нагрузкой.	высокий	выполнена	2025-06-19 14:00:00	2025-06-22 14:00:00	2025-06-19 19:00:00	2025-06-20 10:00:00	Неисправность устранена, работоспособность восстановлена.
19	17	19	внеплановая	После дождя протечка в зоне шиномонтажа у ворот.	высокий	выполнена	2025-07-26 14:00:00	2025-07-29 14:00:00	2025-07-26 15:00:00	2025-07-27 08:00:00	Неисправность устранена, работоспособность восстановлена.
20	18	16	внеплановая	Клиенты жалуются на слабый напор осмоса на мойке.	средний	выполнена	2025-09-01 13:00:00	2025-09-08 13:00:00	2025-09-01 15:00:00	2025-09-03 02:00:00	Неисправность устранена, работоспособность восстановлена.
21	17	19	внеплановая	Компрессор держит давление нестабильно, слышна утечка воздуха.	критический	в_работе	2025-10-08 20:00:00	2025-10-11 20:00:00	2025-10-08 23:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
22	25	26	плановая	Плановая проверка автомойки: фильтры, дозаторы, осмос.	средний	выполнена	2025-01-22 00:00:00	2025-01-29 00:00:00	2025-01-22 04:00:00	2025-01-27 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
23	24	28	плановая	Ежемесячная проверка складских остатков расходников.	средний	в_работе	2025-03-23 00:00:00	2025-03-30 00:00:00	2025-03-23 04:00:00	\N	Работы начаты, оборудование выведено в сервисное окно.
24	24	23	плановая	Плановое ТО шиномонтажного станка по регламенту.	средний	выполнена	2025-05-22 00:00:00	2025-05-29 00:00:00	2025-05-22 04:00:00	2025-05-23 04:00:00	Плановая задача закрыта без замечаний.
25	24	26	внеплановая	Компрессор держит давление нестабильно, слышна утечка воздуха.	критический	в_работе	2025-06-28 09:00:00	2025-07-01 09:00:00	2025-06-28 16:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
26	25	26	внеплановая	Балансировочный стенд показывает ошибку калибровки после запуска.	высокий	выполнена	2025-08-04 14:00:00	2025-08-07 14:00:00	2025-08-04 21:00:00	2025-08-06 02:00:00	Неисправность устранена, работоспособность восстановлена.
27	25	28	внеплановая	Закончились пакеты для шин перед вечерней сменой.	средний	выполнена	2025-09-10 17:00:00	2025-09-17 17:00:00	2025-09-10 20:00:00	2025-09-11 15:00:00	Неисправность устранена, работоспособность восстановлена.
28	25	23	внеплановая	На мойке перестал работать режим подачи воска.	средний	в_работе	2025-10-17 07:00:00	2025-10-24 07:00:00	2025-10-17 10:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
29	32	35	плановая	Ежемесячная проверка складских остатков расходников.	средний	выполнена	2025-01-29 00:00:00	2025-02-05 00:00:00	2025-01-29 04:00:00	2025-01-30 04:00:00	Плановая задача закрыта без замечаний.
30	32	33	плановая	Плановое ТО шиномонтажного станка по регламенту.	средний	в_работе	2025-03-30 00:00:00	2025-04-06 00:00:00	2025-03-30 04:00:00	\N	Работы начаты, оборудование выведено в сервисное окно.
31	31	30	плановая	Плановая проверка и калибровка балансировочного стенда.	средний	выполнена	2025-05-29 00:00:00	2025-06-05 00:00:00	2025-05-29 04:00:00	2025-06-02 04:00:00	Работы выполнены по чек-листу.
32	31	30	внеплановая	На мойке перестал работать режим подачи воска.	высокий	отклонена	2025-07-07 13:00:00	2025-07-10 13:00:00	\N	\N	Заявка отклонена после проверки: проблема не подтвердилась.
33	31	33	внеплановая	Шиномонтажный станок шумит при зажиме диска.	средний	выполнена	2025-08-13 08:00:00	2025-08-20 08:00:00	2025-08-13 09:00:00	2025-08-13 21:00:00	Неисправность устранена, работоспособность восстановлена.
34	32	35	внеплановая	Не хватает вентилей и грузиков 10 г на текущие заявки.	высокий	отклонена	2025-09-19 13:00:00	2025-09-22 13:00:00	\N	\N	Заявка отклонена после проверки: проблема не подтвердилась.
35	31	33	внеплановая	Оператор заметил запах гари у компрессора в боксе.	высокий	отклонена	2025-10-26 10:00:00	2025-10-29 10:00:00	\N	\N	Заявка отклонена после проверки: проблема не подтвердилась.
36	38	37	плановая	Плановое ТО шиномонтажного станка по регламенту.	средний	выполнена	2025-02-05 00:00:00	2025-02-12 00:00:00	2025-02-05 04:00:00	2025-02-09 04:00:00	Плановая задача закрыта без замечаний.
37	38	42	плановая	Плановая проверка и калибровка балансировочного стенда.	средний	выполнена	2025-04-06 00:00:00	2025-04-13 00:00:00	2025-04-06 04:00:00	2025-04-11 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
38	38	42	плановая	Плановая замена компрессорного масла и осмотр компрессора.	средний	выполнена	2025-06-05 00:00:00	2025-06-12 00:00:00	2025-06-05 04:00:00	2025-06-08 04:00:00	Работы выполнены по чек-листу.
39	38	40	внеплановая	Оператор заметил запах гари у компрессора в боксе.	высокий	выполнена	2025-07-16 13:00:00	2025-07-19 13:00:00	2025-07-16 15:00:00	2025-07-17 00:00:00	Неисправность устранена, работоспособность восстановлена.
40	38	42	внеплановая	На складе обнаружен пересорт по латкам и жгутам.	средний	в_работе	2025-08-22 09:00:00	2025-08-29 09:00:00	2025-08-22 13:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
41	39	37	внеплановая	Пенный реагент на мойке расходуется быстрее обычного, нужна проверка.	высокий	в_работе	2025-09-28 06:00:00	2025-10-01 06:00:00	2025-09-28 09:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
42	38	40	внеплановая	Домкрат уводит в сторону под нагрузкой.	высокий	в_работе	2025-11-04 20:00:00	2025-11-07 20:00:00	2025-11-05 03:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
43	45	49	плановая	Плановая проверка и калибровка балансировочного стенда.	средний	выполнена	2025-02-12 00:00:00	2025-02-19 00:00:00	2025-02-12 04:00:00	2025-02-15 04:00:00	Плановая задача закрыта без замечаний.
44	45	47	плановая	Плановая замена компрессорного масла и осмотр компрессора.	средний	выполнена	2025-04-13 00:00:00	2025-04-20 00:00:00	2025-04-13 04:00:00	2025-04-18 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
45	45	44	плановая	Плановая ревизия пневмоинструмента и расходных материалов.	средний	выполнена	2025-06-12 00:00:00	2025-06-19 00:00:00	2025-06-12 04:00:00	2025-06-17 04:00:00	Работы выполнены по чек-листу.
46	45	47	внеплановая	Домкрат уводит в сторону под нагрузкой.	критический	в_работе	2025-07-25 12:00:00	2025-07-28 12:00:00	2025-07-25 17:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
47	45	47	внеплановая	После дождя протечка в зоне шиномонтажа у ворот.	высокий	выполнена	2025-08-31 11:00:00	2025-09-03 11:00:00	2025-08-31 15:00:00	2025-09-01 11:00:00	Неисправность устранена, работоспособность восстановлена.
48	46	44	внеплановая	Клиенты жалуются на слабый напор осмоса на мойке.	высокий	выполнена	2025-10-07 15:00:00	2025-10-10 15:00:00	2025-10-07 21:00:00	2025-10-09 06:00:00	Неисправность устранена, работоспособность восстановлена.
49	45	47	внеплановая	Компрессор держит давление нестабильно, слышна утечка воздуха.	высокий	выполнена	2025-11-13 18:00:00	2025-11-16 18:00:00	2025-11-13 22:00:00	2025-11-14 09:00:00	Неисправность устранена, работоспособность восстановлена.
50	52	56	плановая	Плановая замена компрессорного масла и осмотр компрессора.	средний	выполнена	2025-02-19 00:00:00	2025-02-26 00:00:00	2025-02-19 04:00:00	2025-02-24 04:00:00	Плановая задача закрыта без замечаний.
51	52	56	плановая	Плановая ревизия пневмоинструмента и расходных материалов.	средний	выполнена	2025-04-20 00:00:00	2025-04-27 00:00:00	2025-04-20 04:00:00	2025-04-24 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
52	53	51	плановая	Плановая проверка автомойки: фильтры, дозаторы, осмос.	средний	выполнена	2025-06-19 00:00:00	2025-06-26 00:00:00	2025-06-19 04:00:00	2025-06-21 04:00:00	Плановая задача закрыта без замечаний.
53	52	54	внеплановая	Компрессор держит давление нестабильно, слышна утечка воздуха.	критический	выполнена	2025-08-03 13:00:00	2025-08-06 13:00:00	2025-08-03 18:00:00	2025-08-04 01:00:00	Неисправность устранена, работоспособность восстановлена.
54	52	54	внеплановая	Балансировочный стенд показывает ошибку калибровки после запуска.	критический	выполнена	2025-09-09 06:00:00	2025-09-12 06:00:00	2025-09-09 12:00:00	2025-09-10 19:00:00	Неисправность устранена, работоспособность восстановлена.
55	52	56	внеплановая	Закончились пакеты для шин перед вечерней сменой.	высокий	выполнена	2025-10-16 17:00:00	2025-10-19 17:00:00	2025-10-17 00:00:00	2025-10-17 06:00:00	Неисправность устранена, работоспособность восстановлена.
56	52	51	внеплановая	На мойке перестал работать режим подачи воска.	высокий	в_работе	2025-11-22 15:00:00	2025-11-25 15:00:00	2025-11-22 19:00:00	\N	Требуется дополнительная диагностика и поставка материалов.
57	60	63	плановая	Плановая ревизия пневмоинструмента и расходных материалов.	средний	выполнена	2025-02-26 00:00:00	2025-03-05 00:00:00	2025-02-26 04:00:00	2025-03-02 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
58	60	63	плановая	Плановая проверка автомойки: фильтры, дозаторы, осмос.	средний	выполнена	2025-04-27 00:00:00	2025-05-04 00:00:00	2025-04-27 04:00:00	2025-04-29 04:00:00	Работы выполнены по чек-листу.
59	59	58	плановая	Ежемесячная проверка складских остатков расходников.	средний	выполнена	2025-06-26 00:00:00	2025-07-03 00:00:00	2025-06-26 04:00:00	2025-07-01 04:00:00	Работы выполнены по чек-листу.
60	59	58	внеплановая	На мойке перестал работать режим подачи воска.	средний	выполнена	2025-08-12 08:00:00	2025-08-19 08:00:00	2025-08-12 15:00:00	2025-08-13 00:00:00	Неисправность устранена, работоспособность восстановлена.
61	60	61	внеплановая	Шиномонтажный станок шумит при зажиме диска.	критический	выполнена	2025-09-18 14:00:00	2025-09-21 14:00:00	2025-09-18 19:00:00	2025-09-20 02:00:00	Неисправность устранена, работоспособность восстановлена.
62	59	63	внеплановая	Не хватает вентилей и грузиков 10 г на текущие заявки.	средний	отменена	2025-10-25 10:00:00	2025-11-01 10:00:00	2025-10-25 15:00:00	\N	Заявка отменена заявителем после самостоятельного решения вопроса.
63	59	61	внеплановая	Оператор заметил запах гари у компрессора в боксе.	средний	отменена	2025-12-01 17:00:00	2025-12-08 17:00:00	2025-12-01 20:00:00	\N	Заявка отменена заявителем после самостоятельного решения вопроса.
64	66	70	плановая	Плановая проверка автомойки: фильтры, дозаторы, осмос.	средний	выполнена	2025-03-05 00:00:00	2025-03-12 00:00:00	2025-03-05 04:00:00	2025-03-06 04:00:00	Ожидается подтверждение закрытия со стороны менеджера.
65	67	70	плановая	Ежемесячная проверка складских остатков расходников.	средний	выполнена	2025-05-04 00:00:00	2025-05-11 00:00:00	2025-05-04 04:00:00	2025-05-06 04:00:00	Работы выполнены по чек-листу.
66	67	70	плановая	Плановое ТО шиномонтажного станка по регламенту.	средний	выполнена	2025-07-03 00:00:00	2025-07-10 00:00:00	2025-07-03 04:00:00	2025-07-08 04:00:00	Работы выполнены по чек-листу.
67	67	68	внеплановая	Оператор заметил запах гари у компрессора в боксе.	средний	отменена	2025-08-21 07:00:00	2025-08-28 07:00:00	2025-08-21 09:00:00	\N	Заявка отменена заявителем после самостоятельного решения вопроса.
68	66	70	внеплановая	На складе обнаружен пересорт по латкам и жгутам.	средний	отменена	2025-09-27 06:00:00	2025-10-04 06:00:00	2025-09-27 12:00:00	\N	Заявка отменена заявителем после самостоятельного решения вопроса.
69	66	65	внеплановая	Пенный реагент на мойке расходуется быстрее обычного, нужна проверка.	высокий	выполнена	2025-11-03 16:00:00	2025-11-06 16:00:00	2025-11-03 18:00:00	2025-11-03 21:00:00	Неисправность устранена, работоспособность восстановлена.
70	66	68	внеплановая	Домкрат уводит в сторону под нагрузкой.	критический	выполнена	2025-12-10 07:00:00	2025-12-13 07:00:00	2025-12-10 10:00:00	2025-12-10 17:00:00	Неисправность устранена, работоспособность восстановлена.
71	74	72	плановая	Ежемесячная проверка складских остатков расходников.	средний	выполнена	2025-03-12 00:00:00	2025-03-19 00:00:00	2025-03-12 04:00:00	2025-03-16 04:00:00	Работы выполнены по чек-листу.
72	73	75	плановая	Плановое ТО шиномонтажного станка по регламенту.	средний	выполнена	2025-05-11 00:00:00	2025-05-18 00:00:00	2025-05-11 04:00:00	2025-05-15 04:00:00	Плановая задача закрыта без замечаний.
73	73	77	плановая	Плановая проверка и калибровка балансировочного стенда.	средний	выполнена	2025-07-10 00:00:00	2025-07-17 00:00:00	2025-07-10 04:00:00	2025-07-12 04:00:00	Плановая задача закрыта без замечаний.
74	73	75	внеплановая	Домкрат уводит в сторону под нагрузкой.	средний	выполнена	2025-08-30 09:00:00	2025-09-06 09:00:00	2025-08-30 12:00:00	2025-08-30 16:00:00	Неисправность устранена, работоспособность восстановлена.
75	73	75	внеплановая	После дождя протечка в зоне шиномонтажа у ворот.	высокий	выполнена	2025-10-06 15:00:00	2025-10-09 15:00:00	2025-10-06 23:00:00	2025-10-07 04:00:00	Неисправность устранена, работоспособность восстановлена.
76	74	72	внеплановая	Клиенты жалуются на слабый напор осмоса на мойке.	высокий	выполнена	2025-11-12 07:00:00	2025-11-15 07:00:00	2025-11-12 11:00:00	2025-11-13 23:00:00	Неисправность устранена, работоспособность восстановлена.
77	73	75	внеплановая	Компрессор держит давление нестабильно, слышна утечка воздуха.	критический	выполнена	2025-12-19 18:00:00	2025-12-22 18:00:00	2025-12-20 00:00:00	2025-12-21 08:00:00	Неисправность устранена, работоспособность восстановлена.
78	81	84	плановая	Плановое ТО шиномонтажного станка по регламенту.	средний	в_работе	2025-03-19 00:00:00	2025-03-26 00:00:00	2025-03-19 04:00:00	\N	Работы начаты, оборудование выведено в сервисное окно.
79	81	84	плановая	Плановая проверка и калибровка балансировочного стенда.	средний	выполнена	2025-05-18 00:00:00	2025-05-25 00:00:00	2025-05-18 04:00:00	2025-05-19 04:00:00	Плановая задача закрыта без замечаний.
80	80	79	плановая	Плановая замена компрессорного масла и осмотр компрессора.	средний	выполнена	2025-07-17 00:00:00	2025-07-24 00:00:00	2025-07-17 04:00:00	2025-07-20 04:00:00	Работы выполнены по чек-листу.
81	81	82	внеплановая	Компрессор держит давление нестабильно, слышна утечка воздуха.	высокий	отклонена	2025-09-08 18:00:00	2025-09-11 18:00:00	\N	\N	Заявка отклонена после проверки: проблема не подтвердилась.
82	80	82	внеплановая	Балансировочный стенд показывает ошибку калибровки после запуска.	средний	выполнена	2025-10-15 08:00:00	2025-10-22 08:00:00	2025-10-15 09:00:00	2025-10-16 01:00:00	Неисправность устранена, работоспособность восстановлена.
83	81	84	внеплановая	Закончились пакеты для шин перед вечерней сменой.	высокий	отменена	2025-11-21 15:00:00	2025-11-24 15:00:00	2025-11-21 18:00:00	\N	Заявка отменена заявителем после самостоятельного решения вопроса.
84	81	79	внеплановая	На мойке перестал работать режим подачи воска.	критический	выполнена	2025-12-28 09:00:00	2025-12-31 09:00:00	2025-12-28 10:00:00	2025-12-29 10:00:00	Неисправность устранена, работоспособность восстановлена.
\.


--
-- TOC entry 5062 (class 0 OID 16787)
-- Dependencies: 224
-- Data for Name: ИСТОРИЯ_СТАТУСОВ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ИСТОРИЯ_СТАТУСОВ" ("ид_записи", "ид_заявки", "статус_до", "статус_после", "дата_изменения") FROM stdin;
1	1	\N	новая	2025-01-01 00:00:00
2	1	новая	в_работе	2025-01-01 04:00:00
3	1	в_работе	выполнена	2025-01-02 04:00:00
4	2	\N	новая	2025-03-02 00:00:00
5	2	новая	в_работе	2025-03-02 04:00:00
6	2	в_работе	выполнена	2025-03-06 04:00:00
7	3	\N	новая	2025-05-01 00:00:00
8	3	новая	в_работе	2025-05-01 04:00:00
9	3	в_работе	выполнена	2025-05-02 04:00:00
10	4	\N	новая	2025-06-01 09:00:00
11	4	новая	в_работе	2025-06-01 14:00:00
12	4	в_работе	выполнена	2025-06-01 21:00:00
13	5	\N	новая	2025-07-08 16:00:00
14	5	новая	в_работе	2025-07-08 19:00:00
15	5	в_работе	выполнена	2025-07-09 00:00:00
16	6	\N	новая	2025-08-14 12:00:00
17	6	новая	отклонена	2025-08-14 16:00:00
18	7	\N	новая	2025-09-20 16:00:00
19	7	новая	в_работе	2025-09-21 00:00:00
20	7	в_работе	выполнена	2025-09-21 06:00:00
21	8	\N	новая	2025-01-08 00:00:00
22	8	новая	в_работе	2025-01-08 04:00:00
23	8	в_работе	выполнена	2025-01-12 04:00:00
24	9	\N	новая	2025-03-09 00:00:00
25	9	новая	в_работе	2025-03-09 04:00:00
26	9	в_работе	выполнена	2025-03-10 04:00:00
27	10	\N	новая	2025-05-08 00:00:00
28	10	новая	в_работе	2025-05-08 04:00:00
29	10	в_работе	выполнена	2025-05-12 04:00:00
30	11	\N	новая	2025-06-10 17:00:00
31	11	новая	в_работе	2025-06-10 22:00:00
32	11	в_работе	выполнена	2025-06-11 08:00:00
33	12	\N	новая	2025-07-17 12:00:00
34	12	новая	в_работе	2025-07-17 14:00:00
35	12	в_работе	выполнена	2025-07-19 01:00:00
36	13	\N	новая	2025-08-23 15:00:00
37	13	новая	в_работе	2025-08-23 21:00:00
38	13	в_работе	выполнена	2025-08-24 12:00:00
39	14	\N	новая	2025-09-29 16:00:00
40	14	новая	в_работе	2025-09-30 00:00:00
41	14	в_работе	выполнена	2025-09-30 15:00:00
42	15	\N	новая	2025-01-15 00:00:00
43	15	новая	в_работе	2025-01-15 04:00:00
44	15	в_работе	выполнена	2025-01-16 04:00:00
45	16	\N	новая	2025-03-16 00:00:00
46	16	новая	в_работе	2025-03-16 04:00:00
47	17	\N	новая	2025-05-15 00:00:00
48	17	новая	в_работе	2025-05-15 04:00:00
49	17	в_работе	выполнена	2025-05-16 04:00:00
50	18	\N	новая	2025-06-19 14:00:00
51	18	новая	в_работе	2025-06-19 19:00:00
52	18	в_работе	выполнена	2025-06-20 10:00:00
53	19	\N	новая	2025-07-26 14:00:00
54	19	новая	в_работе	2025-07-26 15:00:00
55	19	в_работе	выполнена	2025-07-27 08:00:00
56	20	\N	новая	2025-09-01 13:00:00
57	20	новая	в_работе	2025-09-01 15:00:00
58	20	в_работе	выполнена	2025-09-03 02:00:00
59	21	\N	новая	2025-10-08 20:00:00
60	21	новая	в_работе	2025-10-08 23:00:00
61	22	\N	новая	2025-01-22 00:00:00
62	22	новая	в_работе	2025-01-22 04:00:00
63	22	в_работе	выполнена	2025-01-27 04:00:00
64	23	\N	новая	2025-03-23 00:00:00
65	23	новая	в_работе	2025-03-23 04:00:00
66	24	\N	новая	2025-05-22 00:00:00
67	24	новая	в_работе	2025-05-22 04:00:00
68	24	в_работе	выполнена	2025-05-23 04:00:00
69	25	\N	новая	2025-06-28 09:00:00
70	25	новая	в_работе	2025-06-28 16:00:00
71	26	\N	новая	2025-08-04 14:00:00
72	26	новая	в_работе	2025-08-04 21:00:00
73	26	в_работе	выполнена	2025-08-06 02:00:00
74	27	\N	новая	2025-09-10 17:00:00
75	27	новая	в_работе	2025-09-10 20:00:00
76	27	в_работе	выполнена	2025-09-11 15:00:00
77	28	\N	новая	2025-10-17 07:00:00
78	28	новая	в_работе	2025-10-17 10:00:00
79	29	\N	новая	2025-01-29 00:00:00
80	29	новая	в_работе	2025-01-29 04:00:00
81	29	в_работе	выполнена	2025-01-30 04:00:00
82	30	\N	новая	2025-03-30 00:00:00
83	30	новая	в_работе	2025-03-30 04:00:00
84	31	\N	новая	2025-05-29 00:00:00
85	31	новая	в_работе	2025-05-29 04:00:00
86	31	в_работе	выполнена	2025-06-02 04:00:00
87	32	\N	новая	2025-07-07 13:00:00
88	32	новая	отклонена	2025-07-07 19:00:00
89	33	\N	новая	2025-08-13 08:00:00
90	33	новая	в_работе	2025-08-13 09:00:00
91	33	в_работе	выполнена	2025-08-13 21:00:00
92	34	\N	новая	2025-09-19 13:00:00
93	34	новая	отклонена	2025-09-19 19:00:00
94	35	\N	новая	2025-10-26 10:00:00
95	35	новая	отклонена	2025-10-26 13:00:00
96	36	\N	новая	2025-02-05 00:00:00
97	36	новая	в_работе	2025-02-05 04:00:00
98	36	в_работе	выполнена	2025-02-09 04:00:00
99	37	\N	новая	2025-04-06 00:00:00
100	37	новая	в_работе	2025-04-06 04:00:00
101	37	в_работе	выполнена	2025-04-11 04:00:00
102	38	\N	новая	2025-06-05 00:00:00
103	38	новая	в_работе	2025-06-05 04:00:00
104	38	в_работе	выполнена	2025-06-08 04:00:00
105	39	\N	новая	2025-07-16 13:00:00
106	39	новая	в_работе	2025-07-16 15:00:00
107	39	в_работе	выполнена	2025-07-17 00:00:00
108	40	\N	новая	2025-08-22 09:00:00
109	40	новая	в_работе	2025-08-22 13:00:00
110	41	\N	новая	2025-09-28 06:00:00
111	41	новая	в_работе	2025-09-28 09:00:00
112	42	\N	новая	2025-11-04 20:00:00
113	42	новая	в_работе	2025-11-05 03:00:00
114	43	\N	новая	2025-02-12 00:00:00
115	43	новая	в_работе	2025-02-12 04:00:00
116	43	в_работе	выполнена	2025-02-15 04:00:00
117	44	\N	новая	2025-04-13 00:00:00
118	44	новая	в_работе	2025-04-13 04:00:00
119	44	в_работе	выполнена	2025-04-18 04:00:00
120	45	\N	новая	2025-06-12 00:00:00
121	45	новая	в_работе	2025-06-12 04:00:00
122	45	в_работе	выполнена	2025-06-17 04:00:00
123	46	\N	новая	2025-07-25 12:00:00
124	46	новая	в_работе	2025-07-25 17:00:00
125	47	\N	новая	2025-08-31 11:00:00
126	47	новая	в_работе	2025-08-31 15:00:00
127	47	в_работе	выполнена	2025-09-01 11:00:00
128	48	\N	новая	2025-10-07 15:00:00
129	48	новая	в_работе	2025-10-07 21:00:00
130	48	в_работе	выполнена	2025-10-09 06:00:00
131	49	\N	новая	2025-11-13 18:00:00
132	49	новая	в_работе	2025-11-13 22:00:00
133	49	в_работе	выполнена	2025-11-14 09:00:00
134	50	\N	новая	2025-02-19 00:00:00
135	50	новая	в_работе	2025-02-19 04:00:00
136	50	в_работе	выполнена	2025-02-24 04:00:00
137	51	\N	новая	2025-04-20 00:00:00
138	51	новая	в_работе	2025-04-20 04:00:00
139	51	в_работе	выполнена	2025-04-24 04:00:00
140	52	\N	новая	2025-06-19 00:00:00
141	52	новая	в_работе	2025-06-19 04:00:00
142	52	в_работе	выполнена	2025-06-21 04:00:00
143	53	\N	новая	2025-08-03 13:00:00
144	53	новая	в_работе	2025-08-03 18:00:00
145	53	в_работе	выполнена	2025-08-04 01:00:00
146	54	\N	новая	2025-09-09 06:00:00
147	54	новая	в_работе	2025-09-09 12:00:00
148	54	в_работе	выполнена	2025-09-10 19:00:00
149	55	\N	новая	2025-10-16 17:00:00
150	55	новая	в_работе	2025-10-17 00:00:00
151	55	в_работе	выполнена	2025-10-17 06:00:00
152	56	\N	новая	2025-11-22 15:00:00
153	56	новая	в_работе	2025-11-22 19:00:00
154	57	\N	новая	2025-02-26 00:00:00
155	57	новая	в_работе	2025-02-26 04:00:00
156	57	в_работе	выполнена	2025-03-02 04:00:00
157	58	\N	новая	2025-04-27 00:00:00
158	58	новая	в_работе	2025-04-27 04:00:00
159	58	в_работе	выполнена	2025-04-29 04:00:00
160	59	\N	новая	2025-06-26 00:00:00
161	59	новая	в_работе	2025-06-26 04:00:00
162	59	в_работе	выполнена	2025-07-01 04:00:00
163	60	\N	новая	2025-08-12 08:00:00
164	60	новая	в_работе	2025-08-12 15:00:00
165	60	в_работе	выполнена	2025-08-13 00:00:00
166	61	\N	новая	2025-09-18 14:00:00
167	61	новая	в_работе	2025-09-18 19:00:00
168	61	в_работе	выполнена	2025-09-20 02:00:00
169	62	\N	новая	2025-10-25 10:00:00
170	62	новая	в_работе	2025-10-25 15:00:00
171	62	в_работе	отменена	2025-10-26 03:00:00
172	63	\N	новая	2025-12-01 17:00:00
173	63	новая	в_работе	2025-12-01 20:00:00
174	63	в_работе	отменена	2025-12-01 22:00:00
175	64	\N	новая	2025-03-05 00:00:00
176	64	новая	в_работе	2025-03-05 04:00:00
177	64	в_работе	выполнена	2025-03-06 04:00:00
178	65	\N	новая	2025-05-04 00:00:00
179	65	новая	в_работе	2025-05-04 04:00:00
180	65	в_работе	выполнена	2025-05-06 04:00:00
181	66	\N	новая	2025-07-03 00:00:00
182	66	новая	в_работе	2025-07-03 04:00:00
183	66	в_работе	выполнена	2025-07-08 04:00:00
184	67	\N	новая	2025-08-21 07:00:00
185	67	новая	в_работе	2025-08-21 09:00:00
186	67	в_работе	отменена	2025-08-21 10:00:00
187	68	\N	новая	2025-09-27 06:00:00
188	68	новая	в_работе	2025-09-27 12:00:00
189	68	в_работе	отменена	2025-09-27 23:00:00
190	69	\N	новая	2025-11-03 16:00:00
191	69	новая	в_работе	2025-11-03 18:00:00
192	69	в_работе	выполнена	2025-11-03 21:00:00
193	70	\N	новая	2025-12-10 07:00:00
194	70	новая	в_работе	2025-12-10 10:00:00
195	70	в_работе	выполнена	2025-12-10 17:00:00
196	71	\N	новая	2025-03-12 00:00:00
197	71	новая	в_работе	2025-03-12 04:00:00
198	71	в_работе	выполнена	2025-03-16 04:00:00
199	72	\N	новая	2025-05-11 00:00:00
200	72	новая	в_работе	2025-05-11 04:00:00
201	72	в_работе	выполнена	2025-05-15 04:00:00
202	73	\N	новая	2025-07-10 00:00:00
203	73	новая	в_работе	2025-07-10 04:00:00
204	73	в_работе	выполнена	2025-07-12 04:00:00
205	74	\N	новая	2025-08-30 09:00:00
206	74	новая	в_работе	2025-08-30 12:00:00
207	74	в_работе	выполнена	2025-08-30 16:00:00
208	75	\N	новая	2025-10-06 15:00:00
209	75	новая	в_работе	2025-10-06 23:00:00
210	75	в_работе	выполнена	2025-10-07 04:00:00
211	76	\N	новая	2025-11-12 07:00:00
212	76	новая	в_работе	2025-11-12 11:00:00
213	76	в_работе	выполнена	2025-11-13 23:00:00
214	77	\N	новая	2025-12-19 18:00:00
215	77	новая	в_работе	2025-12-20 00:00:00
216	77	в_работе	выполнена	2025-12-21 08:00:00
217	78	\N	новая	2025-03-19 00:00:00
218	78	новая	в_работе	2025-03-19 04:00:00
219	79	\N	новая	2025-05-18 00:00:00
220	79	новая	в_работе	2025-05-18 04:00:00
221	79	в_работе	выполнена	2025-05-19 04:00:00
222	80	\N	новая	2025-07-17 00:00:00
223	80	новая	в_работе	2025-07-17 04:00:00
224	80	в_работе	выполнена	2025-07-20 04:00:00
225	81	\N	новая	2025-09-08 18:00:00
226	81	новая	отклонена	2025-09-08 20:00:00
227	82	\N	новая	2025-10-15 08:00:00
228	82	новая	в_работе	2025-10-15 09:00:00
229	82	в_работе	выполнена	2025-10-16 01:00:00
230	83	\N	новая	2025-11-21 15:00:00
231	83	новая	в_работе	2025-11-21 18:00:00
232	83	в_работе	отменена	2025-11-21 21:00:00
233	84	\N	новая	2025-12-28 09:00:00
234	84	новая	в_работе	2025-12-28 10:00:00
235	84	в_работе	выполнена	2025-12-29 10:00:00
\.


--
-- TOC entry 5080 (class 0 OID 16918)
-- Dependencies: 242
-- Data for Name: КЛИЕНТЫ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."КЛИЕНТЫ" ("ид_клиента", "имя", "телефон", "номер_авто", "модель_авто", "дата_регистрации") FROM stdin;
1	Иванов Артём Сергеевич	+79300000001	К834НК185	Skoda Octavia	2024-07-30 00:00:00
2	Петров Максим Андреевич	+79300000002	Р357АВ172	Renault Duster	2023-12-09 00:00:00
3	Смирнов Илья Олегович	+79300000003	А103НЕ173	Skoda Octavia	2023-08-13 00:00:00
4	Кузнецова Анна Викторовна	+79300000004	Х552СХ119	Mazda CX-5	2023-03-10 00:00:00
5	Попов Дмитрий Алексеевич	+79300000005	В177ХЕ149	Kia Rio	2024-03-13 00:00:00
6	Васильева Марина Игоревна	+79300000006	Т665ЕО42	Kia Rio	2024-01-10 00:00:00
7	Соколов Егор Денисович	+79300000007	Н915АН63	Toyota Camry	2025-01-11 00:00:00
8	Михайлова Ольга Сергеевна	+79300000008	В462СО168	LADA Vesta	2023-10-29 00:00:00
9	Новиков Кирилл Романович	+79300000009	Е919ЕО16	LADA Vesta	2024-02-04 00:00:00
10	Фёдорова Екатерина Павловна	+79300000010	О921УХ73	Skoda Octavia	2023-08-11 00:00:00
11	Морозов Никита Валерьевич	+79300000011	Х210ОА130	Toyota Camry	2023-09-21 00:00:00
12	Волкова Татьяна Андреевна	+79300000012	Р458МК67	Kia Rio	2025-01-04 00:00:00
13	Алексеев Роман Ильич	+79300000013	К508НМ27	Skoda Octavia	2024-02-23 00:00:00
14	Лебедева Юлия Максимовна	+79300000014	У621ОУ147	Volkswagen Polo	2023-03-29 00:00:00
15	Семёнов Павел Аркадьевич	+79300000015	В998МЕ158	Skoda Octavia	2023-04-09 00:00:00
16	Егорова Ксения Олеговна	+79300000016	В710ОН196	Volkswagen Polo	2024-05-20 00:00:00
17	Павлов Глеб Сергеевич	+79300000017	Т623ВО157	Toyota Camry	2023-11-16 00:00:00
18	Козлова Дарья Игоревна	+79300000018	А825ОА143	Mazda CX-5	2025-01-15 00:00:00
19	Степанов Андрей Михайлович	+79300000019	К472ОВ180	Volkswagen Polo	2024-11-28 00:00:00
20	Николаева Светлана Викторовна	+79300000020	Н779ВХ86	Mazda CX-5	2024-01-11 00:00:00
21	Орлов Тимофей Алексеевич	+79300000021	У518НО188	Skoda Octavia	2024-09-18 00:00:00
22	Андреева Вероника Романовна	+79300000022	Е296ОУ107	LADA Vesta	2024-11-20 00:00:00
23	Макаров Денис Юрьевич	+79300000023	Т408ОС10	Skoda Octavia	2023-12-19 00:00:00
24	Захарова Алина Сергеевна	+79300000024	К540ТТ177	Volkswagen Polo	2024-06-19 00:00:00
25	Беляев Константин Олегович	+79300000025	Р552УК140	Nissan Qashqai	2023-08-21 00:00:00
26	Тарасова Елена Игоревна	+79300000026	У186МС179	Haval Jolion	2024-02-07 00:00:00
27	Борисов Владислав Андреевич	+79300000027	В938КУ89	Toyota Camry	2023-09-20 00:00:00
28	Комарова Софья Павловна	+79300000028	Е125АК131	Haval Jolion	2023-05-14 00:00:00
29	Громов Арсений Николаевич	+79300000029	Р524УТ59	Renault Duster	2024-07-19 00:00:00
30	Данилова Полина Викторовна	+79300000030	О349ЕУ186	Kia Rio	2023-06-18 00:00:00
31	Жуков Матвей Сергеевич	+79300000031	О324ЕХ142	Nissan Qashqai	2023-04-21 00:00:00
32	Крылова Ульяна Игоревна	+79300000032	С355ВР44	Nissan Qashqai	2025-01-12 00:00:00
33	Фролов Георгий Алексеевич	+79300000033	С672ТН123	Haval Jolion	2024-07-29 00:00:00
34	Медведева Виктория Олеговна	+79300000034	О950СР50	Nissan Qashqai	2024-06-03 00:00:00
35	Ершов Антон Романович	+79300000035	М869КУ80	Mazda CX-5	2024-07-09 00:00:00
36	Соболева Надежда Андреевна	+79300000036	У344МР29	Skoda Octavia	2023-10-27 00:00:00
37	Виноградов Руслан Павлович	+79300000037	М443НС30	LADA Vesta	2023-08-02 00:00:00
38	Романова Елизавета Игоревна	+79300000038	К492ХЕ190	Toyota Camry	2023-05-05 00:00:00
39	Герасимов Артём Валерьевич	+79300000039	О517НС129	Renault Duster	2023-05-03 00:00:00
40	Киселёва Ирина Михайловна	+79300000040	К952ОО159	Kia Rio	2024-10-10 00:00:00
41	Титов Сергей Олегович	+79300000041	О588АН86	Renault Duster	2024-05-03 00:00:00
42	Шарова Наталья Андреевна	+79300000042	С865ХС164	Toyota Camry	2024-07-12 00:00:00
43	Колесников Ярослав Ильич	+79300000043	К379ОР17	Renault Duster	2024-02-08 00:00:00
44	Богданова Анастасия Сергеевна	+79300000044	У795ОХ52	Nissan Qashqai	2023-07-09 00:00:00
45	Субботин Михаил Викторович	+79300000045	Т646АО161	Haval Jolion	2025-01-07 00:00:00
46	Прохорова Дарья Алексеевна	+79300000046	А185УО44	Nissan Qashqai	2023-09-03 00:00:00
47	Поляков Евгений Романович	+79300000047	А366ОН64	Nissan Qashqai	2024-01-29 00:00:00
48	Авдеева Кристина Игоревна	+79300000048	Н879ОМ117	Skoda Octavia	2023-05-23 00:00:00
49	Голубев Степан Денисович	+79300000049	Р119ХС23	Volkswagen Polo	2023-10-16 00:00:00
50	Жданова Мария Павловна	+79300000050	У170УА17	Toyota Camry	2023-09-21 00:00:00
51	Королёв Александр Сергеевич	+79300000051	А736ЕК42	Nissan Qashqai	2025-01-14 00:00:00
52	Тихонова Валерия Олеговна	+79300000052	В677КР189	Skoda Octavia	2024-03-12 00:00:00
53	Лазарев Тимур Андреевич	+79300000053	Е720ТХ193	Hyundai Solaris	2023-08-15 00:00:00
54	Калинина Диана Игоревна	+79300000054	М210ТА89	Haval Jolion	2025-01-22 00:00:00
55	Чернов Игорь Михайлович	+79300000055	О506ХК29	Haval Jolion	2024-12-02 00:00:00
56	Баранова Юлия Сергеевна	+79300000056	К204ХМ185	Haval Jolion	2023-07-02 00:00:00
57	Гусев Данил Алексеевич	+79300000057	Т901АН146	Renault Duster	2025-01-06 00:00:00
58	Дорофеева Алина Олеговна	+79300000058	Н170СУ97	Kia Rio	2024-05-04 00:00:00
59	Шестаков Пётр Романович	+79300000059	Р208ОН172	Nissan Qashqai	2023-08-04 00:00:00
60	Назарова Виктория Андреевна	+79300000060	О280ХС176	Skoda Octavia	2024-11-20 00:00:00
\.


--
-- TOC entry 5076 (class 0 OID 16893)
-- Dependencies: 238
-- Data for Name: ОБОРУДОВАНИЕ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ОБОРУДОВАНИЕ" ("ид_оборудования", "ид_шиномонтажа", "название", "тип", "статус", "серийный_номер", "дата_покупки", "дата_следующего_обслуживания") FROM stdin;
1	1	Шиномонтажный станок	станок	исправно	EQ-01-01-0001	2022-10-26	2026-04-08
2	1	Балансировочный стенд	балансировочный_стенд	исправно	EQ-01-02-0002	2023-01-14	2025-12-29
3	1	Подкатной домкрат	домкрат	исправно	EQ-01-03-0003	2022-05-09	2026-04-18
4	1	Воздушный компрессор	компрессор	в_ремонте	EQ-01-04-0004	2021-06-25	2024-12-06
5	1	Набор пневмоинструмента	инструмент	требует_обслуживания	EQ-01-05-0005	2023-12-27	2026-06-14
6	2	Шиномонтажный станок	станок	исправно	EQ-02-01-0006	2023-09-01	2027-08-11
7	2	Балансировочный стенд	балансировочный_стенд	исправно	EQ-02-02-0007	2023-12-17	2027-11-26
8	2	Подкатной домкрат	домкрат	исправно	EQ-02-03-0008	2022-03-10	2026-02-17
9	2	Воздушный компрессор	компрессор	требует_обслуживания	EQ-02-04-0009	2022-02-16	2025-01-31
10	2	Набор пневмоинструмента	инструмент	исправно	EQ-02-05-0010	2024-10-07	2027-09-22
11	3	Шиномонтажный станок	станок	исправно	EQ-03-01-0011	2023-11-26	2027-05-09
12	3	Балансировочный стенд	балансировочный_стенд	исправно	EQ-03-02-0012	2022-04-06	2024-03-26
13	3	Подкатной домкрат	домкрат	исправно	EQ-03-03-0013	2024-04-19	2028-03-29
14	3	Воздушный компрессор	компрессор	исправно	EQ-03-04-0014	2022-03-28	2024-03-17
15	3	Набор пневмоинструмента	инструмент	исправно	EQ-03-05-0015	2024-07-16	2026-07-06
16	4	Шиномонтажный станок	станок	исправно	EQ-04-01-0016	2021-03-06	2024-02-19
17	4	Балансировочный стенд	балансировочный_стенд	исправно	EQ-04-02-0017	2022-05-03	2025-04-17
18	4	Подкатной домкрат	домкрат	требует_обслуживания	EQ-04-03-0018	2022-03-15	2026-02-22
19	4	Воздушный компрессор	компрессор	исправно	EQ-04-04-0019	2024-03-15	2028-02-23
20	4	Набор пневмоинструмента	инструмент	исправно	EQ-04-05-0020	2023-08-27	2027-02-07
21	5	Шиномонтажный станок	станок	исправно	EQ-05-01-0021	2021-07-18	2024-12-29
22	5	Балансировочный стенд	балансировочный_стенд	исправно	EQ-05-02-0022	2023-04-22	2026-10-03
23	5	Подкатной домкрат	домкрат	в_ремонте	EQ-05-03-0023	2021-04-21	2023-04-11
24	5	Воздушный компрессор	компрессор	исправно	EQ-05-04-0024	2022-11-26	2024-11-15
25	5	Набор пневмоинструмента	инструмент	исправно	EQ-05-05-0025	2022-01-25	2026-01-04
26	6	Шиномонтажный станок	станок	исправно	EQ-06-01-0026	2023-05-15	2025-10-31
27	6	Балансировочный стенд	балансировочный_стенд	исправно	EQ-06-02-0027	2022-05-27	2024-05-16
28	6	Подкатной домкрат	домкрат	исправно	EQ-06-03-0028	2024-02-02	2026-01-22
29	6	Воздушный компрессор	компрессор	исправно	EQ-06-04-0029	2024-01-13	2026-01-02
30	6	Набор пневмоинструмента	инструмент	списано	EQ-06-05-0030	2022-04-30	2024-10-16
31	7	Шиномонтажный станок	станок	исправно	EQ-07-01-0031	2023-09-13	2026-03-01
32	7	Балансировочный стенд	балансировочный_стенд	в_ремонте	EQ-07-02-0032	2021-05-01	2023-10-18
33	7	Подкатной домкрат	домкрат	исправно	EQ-07-03-0033	2023-03-11	2026-02-23
34	7	Воздушный компрессор	компрессор	в_ремонте	EQ-07-04-0034	2023-07-21	2026-07-05
35	7	Набор пневмоинструмента	инструмент	исправно	EQ-07-05-0035	2024-02-13	2027-07-27
36	8	Шиномонтажный станок	станок	исправно	EQ-08-01-0036	2022-08-31	2025-02-16
37	8	Балансировочный стенд	балансировочный_стенд	списано	EQ-08-02-0037	2024-04-01	2028-03-11
38	8	Подкатной домкрат	домкрат	исправно	EQ-08-03-0038	2022-10-05	2024-09-24
39	8	Воздушный компрессор	компрессор	исправно	EQ-08-04-0039	2023-09-04	2027-08-14
40	8	Набор пневмоинструмента	инструмент	в_ремонте	EQ-08-05-0040	2023-12-24	2026-06-11
41	9	Шиномонтажный станок	станок	в_ремонте	EQ-09-01-0041	2023-11-07	2025-10-27
42	9	Балансировочный стенд	балансировочный_стенд	в_ремонте	EQ-09-02-0042	2021-05-21	2025-04-30
43	9	Подкатной домкрат	домкрат	исправно	EQ-09-03-0043	2022-04-27	2025-10-08
44	9	Воздушный компрессор	компрессор	исправно	EQ-09-04-0044	2024-03-12	2026-08-29
45	9	Набор пневмоинструмента	инструмент	исправно	EQ-09-05-0045	2021-03-23	2025-03-02
46	10	Шиномонтажный станок	станок	исправно	EQ-10-01-0046	2024-09-08	2028-08-18
47	10	Балансировочный стенд	балансировочный_стенд	исправно	EQ-10-02-0047	2022-10-10	2025-09-24
48	10	Подкатной домкрат	домкрат	исправно	EQ-10-03-0048	2022-10-06	2025-03-24
49	10	Воздушный компрессор	компрессор	исправно	EQ-10-04-0049	2021-09-26	2024-09-10
50	10	Набор пневмоинструмента	инструмент	исправно	EQ-10-05-0050	2021-05-29	2023-05-19
51	11	Шиномонтажный станок	станок	исправно	EQ-11-01-0051	2024-02-28	2026-02-17
52	11	Балансировочный стенд	балансировочный_стенд	исправно	EQ-11-02-0052	2022-03-13	2026-02-20
53	11	Подкатной домкрат	домкрат	исправно	EQ-11-03-0053	2022-12-16	2024-12-05
54	11	Воздушный компрессор	компрессор	в_ремонте	EQ-11-04-0054	2023-01-27	2026-01-11
55	11	Набор пневмоинструмента	инструмент	исправно	EQ-11-05-0055	2024-01-18	2027-01-02
56	12	Шиномонтажный станок	станок	исправно	EQ-12-01-0056	2024-09-01	2028-08-11
57	12	Балансировочный стенд	балансировочный_стенд	исправно	EQ-12-02-0057	2024-02-10	2027-01-25
58	12	Подкатной домкрат	домкрат	в_ремонте	EQ-12-03-0058	2021-08-01	2024-01-18
59	12	Воздушный компрессор	компрессор	исправно	EQ-12-04-0059	2021-08-08	2025-07-18
60	12	Набор пневмоинструмента	инструмент	исправно	EQ-12-05-0060	2022-08-01	2026-07-11
\.


--
-- TOC entry 5090 (class 0 OID 17007)
-- Dependencies: 252
-- Data for Name: ПЛАТЕЖИ_СМЕНЫ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ПЛАТЕЖИ_СМЕНЫ" ("ид_платежа", "ид_смены", "способ_оплаты", "сумма", "дата_и_время") FROM stdin;
1	1	карта	372.67	2026-03-05 11:00:00
2	1	онлайн	248.67	2026-03-05 14:00:00
3	1	онлайн	268.66	2026-03-05 17:00:00
4	2	наличные	372.67	2026-03-12 11:00:00
5	2	наличные	339.67	2026-03-12 14:00:00
6	2	карта	237.66	2026-03-12 17:00:00
7	3	карта	367.00	2026-03-19 11:00:00
8	3	наличные	207.00	2026-03-19 14:00:00
9	3	карта	236.00	2026-03-19 17:00:00
10	4	онлайн	212.00	2026-03-26 11:00:00
11	4	онлайн	358.00	2026-03-26 14:00:00
12	5	наличные	320.00	2026-03-05 11:00:00
13	5	карта	240.00	2026-03-05 14:00:00
14	6	карта	233.67	2026-03-12 11:00:00
15	6	наличные	377.67	2026-03-12 14:00:00
16	6	наличные	248.66	2026-03-12 17:00:00
17	7	карта	191.00	2026-03-19 11:00:00
18	7	онлайн	337.00	2026-03-19 14:00:00
19	7	карта	222.00	2026-03-19 17:00:00
20	8	карта	225.00	2026-03-26 11:00:00
21	8	карта	355.00	2026-03-26 14:00:00
22	9	карта	344.00	2026-03-05 11:00:00
23	9	наличные	306.00	2026-03-05 14:00:00
24	10	наличные	565.00	2026-03-12 11:00:00
25	10	онлайн	375.00	2026-03-12 14:00:00
26	11	онлайн	261.00	2026-03-19 11:00:00
27	11	наличные	169.00	2026-03-19 14:00:00
28	12	карта	149.67	2026-03-26 11:00:00
29	12	карта	247.67	2026-03-26 14:00:00
30	12	онлайн	252.66	2026-03-26 17:00:00
31	13	карта	268.00	2026-03-05 11:00:00
32	13	онлайн	252.00	2026-03-05 14:00:00
33	14	карта	167.00	2026-03-12 11:00:00
34	14	карта	184.00	2026-03-12 14:00:00
35	14	наличные	159.00	2026-03-12 17:00:00
36	15	наличные	222.67	2026-03-19 11:00:00
37	15	наличные	183.67	2026-03-19 14:00:00
38	15	карта	153.66	2026-03-19 17:00:00
39	16	онлайн	263.00	2026-03-26 11:00:00
40	16	наличные	282.00	2026-03-26 14:00:00
41	16	наличные	85.00	2026-03-26 17:00:00
42	17	наличные	120.00	2026-03-05 11:00:00
43	17	онлайн	137.00	2026-03-05 14:00:00
44	17	онлайн	223.00	2026-03-05 17:00:00
45	18	карта	281.33	2026-03-12 11:00:00
46	18	наличные	209.33	2026-03-12 14:00:00
47	18	карта	119.34	2026-03-12 17:00:00
48	19	онлайн	434.00	2026-03-19 11:00:00
49	19	наличные	466.00	2026-03-19 14:00:00
50	20	онлайн	388.00	2026-03-26 11:00:00
51	20	наличные	492.00	2026-03-26 14:00:00
52	21	наличные	404.00	2026-03-05 11:00:00
53	21	карта	291.00	2026-03-05 14:00:00
54	21	карта	235.00	2026-03-05 17:00:00
55	22	онлайн	405.00	2026-03-12 11:00:00
56	22	онлайн	335.00	2026-03-12 14:00:00
57	22	онлайн	190.00	2026-03-12 17:00:00
58	23	наличные	521.00	2026-03-19 11:00:00
59	23	наличные	359.00	2026-03-19 14:00:00
60	24	наличные	213.67	2026-03-26 11:00:00
61	24	онлайн	149.67	2026-03-26 14:00:00
62	24	онлайн	166.66	2026-03-26 17:00:00
63	25	онлайн	416.00	2026-03-05 11:00:00
64	25	наличные	464.00	2026-03-05 14:00:00
65	26	карта	154.33	2026-03-12 11:00:00
66	26	онлайн	208.33	2026-03-12 14:00:00
67	26	наличные	67.34	2026-03-12 17:00:00
68	27	наличные	235.00	2026-03-19 11:00:00
69	27	наличные	275.00	2026-03-19 14:00:00
70	28	онлайн	328.00	2026-03-26 11:00:00
71	28	карта	272.00	2026-03-26 14:00:00
72	29	карта	194.33	2026-03-05 11:00:00
73	29	наличные	149.33	2026-03-05 14:00:00
74	29	онлайн	116.34	2026-03-05 17:00:00
75	30	наличные	357.33	2026-03-12 11:00:00
76	30	наличные	232.33	2026-03-12 14:00:00
77	30	наличные	200.34	2026-03-12 17:00:00
78	31	наличные	192.33	2026-03-19 11:00:00
79	31	онлайн	292.33	2026-03-19 14:00:00
80	31	онлайн	95.34	2026-03-19 17:00:00
81	32	карта	203.67	2026-03-26 11:00:00
82	32	наличные	172.67	2026-03-26 14:00:00
83	32	карта	213.66	2026-03-26 17:00:00
84	33	наличные	346.00	2026-03-05 11:00:00
85	33	карта	332.00	2026-03-05 14:00:00
86	33	карта	162.00	2026-03-05 17:00:00
87	34	онлайн	216.33	2026-03-12 11:00:00
88	34	наличные	152.33	2026-03-12 14:00:00
89	34	онлайн	301.34	2026-03-12 17:00:00
90	35	карта	382.00	2026-03-19 11:00:00
91	35	наличные	258.00	2026-03-19 14:00:00
92	36	наличные	277.00	2026-03-26 11:00:00
93	36	онлайн	423.00	2026-03-26 14:00:00
94	37	карта	245.00	2026-03-05 11:00:00
95	37	онлайн	250.00	2026-03-05 14:00:00
96	37	онлайн	255.00	2026-03-05 17:00:00
97	38	наличные	195.67	2026-03-12 11:00:00
98	38	карта	227.67	2026-03-12 14:00:00
99	38	онлайн	196.66	2026-03-12 17:00:00
100	39	онлайн	245.67	2026-03-19 11:00:00
101	39	наличные	289.67	2026-03-19 14:00:00
102	39	наличные	324.66	2026-03-19 17:00:00
103	40	онлайн	364.33	2026-03-26 11:00:00
104	40	онлайн	318.33	2026-03-26 14:00:00
105	40	карта	197.34	2026-03-26 17:00:00
106	41	карта	405.00	2026-03-05 11:00:00
107	41	карта	345.00	2026-03-05 14:00:00
108	42	наличные	218.33	2026-03-12 11:00:00
109	42	карта	261.33	2026-03-12 14:00:00
110	42	наличные	130.34	2026-03-12 17:00:00
111	43	карта	487.00	2026-03-19 11:00:00
112	43	наличные	413.00	2026-03-19 14:00:00
113	44	наличные	351.00	2026-03-26 11:00:00
114	44	карта	399.00	2026-03-26 14:00:00
115	45	карта	440.00	2026-03-05 11:00:00
116	45	онлайн	350.00	2026-03-05 14:00:00
117	46	наличные	323.00	2026-03-12 11:00:00
118	46	онлайн	397.00	2026-03-12 14:00:00
119	47	онлайн	290.67	2026-03-19 11:00:00
120	47	наличные	249.67	2026-03-19 14:00:00
121	47	онлайн	259.66	2026-03-19 17:00:00
122	48	онлайн	128.67	2026-03-26 11:00:00
123	48	онлайн	142.67	2026-03-26 14:00:00
124	48	наличные	198.66	2026-03-26 17:00:00
\.


--
-- TOC entry 5084 (class 0 OID 16953)
-- Dependencies: 246
-- Data for Name: ПОЗИЦИИ_ЗАКАЗА; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ПОЗИЦИИ_ЗАКАЗА" ("ид_позиции", "ид_заказа", "ид_вида_работы", "количество", "цена_за_единицу", "сумма_позиции") FROM stdin;
1	1	6	1	4500.00	4500.00
2	1	7	1	5200.00	5200.00
3	2	7	1	5200.00	5200.00
4	2	3	1	900.00	900.00
5	2	1	1	2200.00	2200.00
6	3	5	2	300.00	600.00
7	3	8	1	700.00	700.00
8	4	8	1	700.00	700.00
9	5	6	1	4500.00	4500.00
10	5	4	1	2500.00	2500.00
11	6	8	1	700.00	700.00
12	6	3	1	900.00	900.00
13	6	7	1	5200.00	5200.00
14	7	3	1	900.00	900.00
15	7	2	1	1800.00	1800.00
16	7	7	1	5200.00	5200.00
17	8	4	1	2500.00	2500.00
18	8	3	1	900.00	900.00
19	9	5	2	300.00	600.00
20	9	6	1	4500.00	4500.00
21	9	2	1	1800.00	1800.00
22	10	1	1	2200.00	2200.00
23	11	1	1	2200.00	2200.00
24	11	2	1	1800.00	1800.00
25	11	7	1	5200.00	5200.00
26	12	4	1	2500.00	2500.00
27	12	7	1	5200.00	5200.00
28	12	5	2	300.00	600.00
29	13	1	1	2200.00	2200.00
30	13	5	1	300.00	300.00
31	13	6	1	4500.00	4500.00
32	14	2	1	1800.00	1800.00
33	14	8	1	700.00	700.00
34	14	1	1	2200.00	2200.00
35	15	8	1	700.00	700.00
36	15	1	1	2200.00	2200.00
37	16	4	1	2500.00	2500.00
38	16	6	1	4500.00	4500.00
39	16	2	1	1800.00	1800.00
40	17	5	2	300.00	600.00
41	17	4	1	2500.00	2500.00
42	17	1	1	2200.00	2200.00
43	18	1	1	2200.00	2200.00
44	18	4	1	2500.00	2500.00
45	18	6	1	4500.00	4500.00
46	19	5	1	300.00	300.00
47	19	8	1	700.00	700.00
48	19	1	1	2200.00	2200.00
49	20	8	1	700.00	700.00
50	20	1	1	2200.00	2200.00
51	20	4	1	2500.00	2500.00
52	21	8	1	700.00	700.00
53	21	3	1	900.00	900.00
54	21	6	1	4500.00	4500.00
55	22	7	1	5200.00	5200.00
56	23	6	1	4500.00	4500.00
57	24	3	1	900.00	900.00
58	24	8	1	700.00	700.00
59	24	4	1	2500.00	2500.00
60	25	1	1	2200.00	2200.00
61	25	5	2	300.00	600.00
62	26	5	2	300.00	600.00
63	26	8	1	700.00	700.00
64	26	6	1	4500.00	4500.00
65	27	3	1	900.00	900.00
66	28	5	2	300.00	600.00
67	28	7	1	5200.00	5200.00
68	29	8	1	700.00	700.00
69	29	3	1	900.00	900.00
70	30	8	1	700.00	700.00
71	30	6	1	4500.00	4500.00
72	30	4	1	2500.00	2500.00
73	31	6	1	4500.00	4500.00
74	31	7	1	5200.00	5200.00
75	31	1	1	2200.00	2200.00
76	32	2	1	1800.00	1800.00
77	33	7	1	5200.00	5200.00
78	33	3	1	900.00	900.00
79	34	4	1	2500.00	2500.00
80	34	6	1	4500.00	4500.00
81	35	5	2	300.00	600.00
82	35	1	1	2200.00	2200.00
83	35	7	1	5200.00	5200.00
84	36	3	1	900.00	900.00
85	36	2	1	1800.00	1800.00
86	36	7	1	5200.00	5200.00
87	37	8	1	700.00	700.00
88	38	3	1	900.00	900.00
89	38	1	1	2200.00	2200.00
90	38	4	1	2500.00	2500.00
91	39	7	1	5200.00	5200.00
92	40	1	1	2200.00	2200.00
93	40	7	1	5200.00	5200.00
94	41	5	1	300.00	300.00
95	41	7	1	5200.00	5200.00
96	42	3	1	900.00	900.00
97	42	6	1	4500.00	4500.00
98	42	1	1	2200.00	2200.00
99	43	7	1	5200.00	5200.00
100	43	2	1	1800.00	1800.00
101	44	5	2	300.00	600.00
102	45	7	1	5200.00	5200.00
103	45	8	1	700.00	700.00
104	45	5	2	300.00	600.00
105	46	5	2	300.00	600.00
106	46	8	1	700.00	700.00
107	46	4	1	2500.00	2500.00
108	47	2	1	1800.00	1800.00
109	48	8	1	700.00	700.00
110	48	1	1	2200.00	2200.00
111	49	7	1	5200.00	5200.00
112	49	5	1	300.00	300.00
113	49	6	1	4500.00	4500.00
114	50	6	1	4500.00	4500.00
115	50	2	1	1800.00	1800.00
116	50	4	1	2500.00	2500.00
117	51	1	1	2200.00	2200.00
118	51	4	1	2500.00	2500.00
119	52	1	1	2200.00	2200.00
120	52	8	1	700.00	700.00
121	52	3	1	900.00	900.00
122	53	4	1	2500.00	2500.00
123	54	5	1	300.00	300.00
124	55	3	1	900.00	900.00
125	56	8	1	700.00	700.00
126	56	7	1	5200.00	5200.00
127	57	5	1	300.00	300.00
128	57	4	1	2500.00	2500.00
129	57	6	1	4500.00	4500.00
130	58	2	1	1800.00	1800.00
131	59	6	1	4500.00	4500.00
132	59	4	1	2500.00	2500.00
133	59	5	2	300.00	600.00
134	60	4	1	2500.00	2500.00
135	60	8	1	700.00	700.00
136	60	7	1	5200.00	5200.00
137	61	7	1	5200.00	5200.00
138	61	3	1	900.00	900.00
139	62	7	1	5200.00	5200.00
140	63	6	1	4500.00	4500.00
141	63	8	1	700.00	700.00
142	63	1	1	2200.00	2200.00
143	64	6	1	4500.00	4500.00
144	64	1	1	2200.00	2200.00
145	65	6	1	4500.00	4500.00
146	65	1	1	2200.00	2200.00
147	65	3	1	900.00	900.00
148	66	1	1	2200.00	2200.00
149	66	5	2	300.00	600.00
150	66	6	1	4500.00	4500.00
151	67	3	1	900.00	900.00
152	68	4	1	2500.00	2500.00
153	68	8	1	700.00	700.00
154	68	7	1	5200.00	5200.00
155	69	2	1	1800.00	1800.00
156	69	1	1	2200.00	2200.00
157	69	8	1	700.00	700.00
158	70	8	1	700.00	700.00
159	70	5	2	300.00	600.00
160	71	8	1	700.00	700.00
161	71	5	2	300.00	600.00
162	72	5	2	300.00	600.00
163	73	4	1	2500.00	2500.00
164	73	5	2	300.00	600.00
165	73	7	1	5200.00	5200.00
166	74	7	1	5200.00	5200.00
167	74	6	1	4500.00	4500.00
168	75	6	1	4500.00	4500.00
169	75	1	1	2200.00	2200.00
170	76	5	2	300.00	600.00
171	76	6	1	4500.00	4500.00
172	77	6	1	4500.00	4500.00
173	78	3	1	900.00	900.00
174	79	8	1	700.00	700.00
175	79	6	1	4500.00	4500.00
176	79	5	2	300.00	600.00
177	80	1	1	2200.00	2200.00
178	80	3	1	900.00	900.00
179	80	5	1	300.00	300.00
\.


--
-- TOC entry 5070 (class 0 OID 16844)
-- Dependencies: 232
-- Data for Name: ПОЗИЦИИ_ПОСТАВКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ПОЗИЦИИ_ПОСТАВКИ" ("ид_позиции", "ид_поставки", "ид_расходника", "количество", "цена_за_единицу") FROM stdin;
1	1	10	37	90.00
2	1	3	34	12.00
3	1	21	67	320.00
4	1	20	25	150.00
5	2	11	92	250.00
6	2	23	15	320.00
7	2	3	33	150.00
8	2	17	77	250.00
9	3	11	111	600.00
10	3	22	18	600.00
11	3	20	11	90.00
12	3	2	46	450.00
13	4	19	24	90.00
14	4	22	26	180.00
15	4	5	49	900.00
16	4	12	92	600.00
17	5	22	12	600.00
18	5	14	24	25.00
19	5	17	37	600.00
20	5	12	108	1500.00
21	6	10	38	12.00
22	6	4	94	600.00
23	6	17	108	250.00
24	6	18	29	25.00
25	7	15	96	320.00
26	7	2	66	450.00
27	7	14	33	32.00
28	7	12	78	320.00
29	8	22	109	900.00
30	8	19	37	90.00
31	8	15	30	320.00
32	8	10	13	45.00
33	9	4	20	250.00
34	9	23	44	1500.00
35	9	17	75	250.00
36	9	10	32	18.00
37	10	14	28	32.00
38	10	2	59	180.00
39	10	13	57	320.00
40	10	17	13	600.00
41	11	5	99	250.00
42	11	2	107	1500.00
43	11	10	33	12.00
44	11	16	20	120.00
45	12	10	20	90.00
46	12	8	91	1500.00
47	12	4	18	180.00
48	12	2	117	1500.00
49	13	5	88	600.00
50	13	10	20	90.00
51	13	14	16	18.00
52	13	1	77	600.00
53	14	16	57	450.00
54	14	2	105	120.00
55	14	21	55	180.00
56	14	13	54	320.00
57	15	2	114	250.00
58	15	12	116	1500.00
59	15	18	35	25.00
60	15	11	113	250.00
61	16	7	75	900.00
62	16	2	114	1500.00
63	16	11	42	120.00
64	16	10	17	45.00
65	17	4	105	1500.00
66	17	12	59	600.00
67	17	14	16	150.00
68	17	13	98	1500.00
69	18	24	16	45.00
70	18	14	25	18.00
71	18	3	10	60.00
72	18	20	23	45.00
73	19	23	103	600.00
74	19	15	88	900.00
75	19	12	45	120.00
76	19	2	19	900.00
77	20	5	14	250.00
78	20	20	9	32.00
79	20	22	109	600.00
80	20	15	56	900.00
81	21	15	27	600.00
82	21	12	60	600.00
83	21	3	22	32.00
84	21	19	12	12.00
85	22	4	37	450.00
86	22	9	36	32.00
87	22	23	25	250.00
88	22	15	119	180.00
89	23	22	18	450.00
90	23	11	48	250.00
91	23	12	101	250.00
92	23	23	111	600.00
93	24	8	80	600.00
94	24	16	69	250.00
95	24	1	88	180.00
96	24	12	18	450.00
97	25	14	25	18.00
98	25	19	33	150.00
99	25	3	38	60.00
100	25	5	26	250.00
101	26	17	30	600.00
102	26	5	100	320.00
103	26	10	27	45.00
104	26	6	118	180.00
105	27	21	21	250.00
106	27	10	14	25.00
107	27	20	26	12.00
108	27	18	6	18.00
109	28	7	91	120.00
110	28	19	36	45.00
111	28	14	24	150.00
112	28	20	20	90.00
113	29	15	53	250.00
114	29	14	25	60.00
115	29	16	103	600.00
116	29	7	61	250.00
117	30	8	67	320.00
118	30	15	28	180.00
119	30	4	16	450.00
120	30	9	29	90.00
121	31	24	36	150.00
122	31	11	73	450.00
123	31	7	73	120.00
124	31	6	21	900.00
125	32	12	86	1500.00
126	32	2	46	120.00
127	32	10	11	90.00
128	32	16	27	450.00
129	33	13	34	600.00
130	33	2	80	450.00
131	33	19	9	90.00
132	33	18	37	150.00
133	34	4	81	600.00
134	34	13	106	250.00
135	34	12	35	900.00
136	34	11	74	120.00
137	35	17	75	250.00
138	35	15	51	600.00
139	35	5	30	900.00
140	35	20	24	60.00
141	36	19	28	60.00
142	36	10	12	90.00
143	36	16	84	450.00
144	36	1	111	120.00
145	37	25	120	15.00
146	37	29	800	2.20
147	37	30	60	95.00
148	37	56	24	410.00
149	37	57	20	520.00
150	38	26	100	16.00
151	38	27	80	19.00
152	38	31	25	540.00
153	38	32	180	78.00
154	38	33	160	42.00
155	38	36	18	490.00
156	38	37	14	610.00
157	39	40	12	2400.00
158	39	41	10	2650.00
159	39	42	8	3100.00
160	39	46	14	1850.00
161	39	47	20	980.00
162	39	48	24	720.00
163	40	34	120	35.00
164	40	35	40	190.00
165	40	38	12	850.00
166	40	39	8	1900.00
167	40	43	40	260.00
168	40	44	36	280.00
169	41	45	16	1450.00
170	41	49	24	680.00
171	41	50	90	310.00
172	41	51	40	210.00
173	41	52	60	130.00
174	42	53	30	260.00
175	42	54	36	290.00
176	42	55	14	980.00
177	42	58	10	3400.00
178	42	59	8	4200.00
179	43	48	18	720.00
180	43	49	18	680.00
181	43	46	10	1850.00
182	43	47	16	980.00
183	44	57	18	520.00
184	44	60	12	2900.00
\.


--
-- TOC entry 5068 (class 0 OID 16828)
-- Dependencies: 230
-- Data for Name: ПОСТАВКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ПОСТАВКИ" ("ид_поставки", "ид_сотрудника", "номер_накладной", "поставщик", "дата_создания", "дата_поступления", "статус", "комментарий") FROM stdin;
1	7	INV-01-02-0001	ООО ТехРесурс	2025-02-04 10:00:00	2025-02-09 10:00:00	получена	Пополнение склада перед сезоном.
2	7	INV-01-05-0002	ООО Чистый Бокс	2025-05-05 10:00:00	2025-05-08 10:00:00	получена	Плановая поставка расходников.
3	7	INV-01-08-0003	ООО Чистый Бокс	2025-08-03 10:00:00	2025-08-07 10:00:00	получена	Пополнение склада перед сезоном.
4	14	INV-02-02-0004	ООО АвтоИнструмент	2025-02-05 10:00:00	2025-02-13 10:00:00	получена	Плановая поставка расходников.
5	14	INV-02-05-0005	ООО ТехРесурс	2025-05-02 10:00:00	2025-05-09 10:00:00	получена	Поставка для шиномонтажа и автомойки.
6	14	INV-02-08-0006	ООО ШинаСнаб	2025-08-02 10:00:00	2025-08-05 10:00:00	получена	Плановая поставка расходников.
7	21	INV-03-02-0007	ООО ШинаСнаб	2025-02-02 10:00:00	2025-02-05 10:00:00	получена	Поставка для шиномонтажа и автомойки.
8	21	INV-03-05-0008	ООО ШинаСнаб	2025-05-03 10:00:00	2025-05-11 10:00:00	получена	Пополнение склада перед сезоном.
9	21	INV-03-08-0009	ООО АвтоИнструмент	2025-08-01 10:00:00	2025-08-08 10:00:00	получена	Поставка для шиномонтажа и автомойки.
10	28	INV-04-02-0010	ООО АвтоИнструмент	2025-02-02 10:00:00	2025-02-10 10:00:00	получена	Плановая поставка расходников.
11	28	INV-04-05-0011	ООО АвтоИнструмент	2025-05-01 10:00:00	2025-05-09 10:00:00	получена	Плановая поставка расходников.
12	28	INV-04-08-0012	ООО Чистый Бокс	2025-08-03 10:00:00	2025-08-06 10:00:00	получена	Плановая поставка расходников.
13	35	INV-05-02-0013	ООО ШинаСнаб	2025-02-05 10:00:00	2025-02-11 10:00:00	получена	Поставка для шиномонтажа и автомойки.
14	35	INV-05-05-0014	ООО ТехРесурс	2025-05-01 10:00:00	2025-05-07 10:00:00	получена	Пополнение склада перед сезоном.
15	35	INV-05-08-0015	ООО АвтоИнструмент	2025-08-01 10:00:00	2025-08-09 10:00:00	в_пути	Плановая поставка расходников.
16	42	INV-06-02-0016	ООО ТехРесурс	2025-02-01 10:00:00	2025-02-08 10:00:00	получена	Пополнение склада перед сезоном.
17	42	INV-06-05-0017	ООО АвтоИнструмент	2025-05-03 10:00:00	2025-05-11 10:00:00	получена	Пополнение склада перед сезоном.
18	42	INV-06-08-0018	ООО АвтоИнструмент	2025-08-03 10:00:00	2025-08-11 10:00:00	в_пути	Плановая поставка расходников.
19	49	INV-07-02-0019	ООО Чистый Бокс	2025-02-04 10:00:00	2025-02-10 10:00:00	получена	Плановая поставка расходников.
20	49	INV-07-05-0020	ООО ШинаСнаб	2025-05-03 10:00:00	2025-05-09 10:00:00	получена	Плановая поставка расходников.
21	49	INV-07-08-0021	ООО ШинаСнаб	2025-08-05 10:00:00	2025-08-07 10:00:00	в_пути	Поставка для шиномонтажа и автомойки.
22	56	INV-08-02-0022	ООО Чистый Бокс	2025-02-02 10:00:00	2025-02-07 10:00:00	получена	Поставка для шиномонтажа и автомойки.
23	56	INV-08-05-0023	ООО Чистый Бокс	2025-05-04 10:00:00	2025-05-07 10:00:00	получена	Плановая поставка расходников.
24	56	INV-08-08-0024	ООО ШинаСнаб	2025-08-05 10:00:00	2025-08-08 10:00:00	получена	Плановая поставка расходников.
25	63	INV-09-02-0025	ООО Чистый Бокс	2025-02-04 10:00:00	2025-02-11 10:00:00	получена	Поставка для шиномонтажа и автомойки.
26	63	INV-09-05-0026	ООО ТехРесурс	2025-05-02 10:00:00	2025-05-07 10:00:00	получена	Плановая поставка расходников.
27	63	INV-09-08-0027	ООО АвтоИнструмент	2025-08-03 10:00:00	2025-08-06 10:00:00	в_пути	Плановая поставка расходников.
28	70	INV-10-02-0028	ООО АвтоИнструмент	2025-02-01 10:00:00	2025-02-08 10:00:00	получена	Поставка для шиномонтажа и автомойки.
29	70	INV-10-05-0029	ООО ТехРесурс	2025-05-03 10:00:00	2025-05-08 10:00:00	получена	Плановая поставка расходников.
30	70	INV-10-08-0030	ООО ТехРесурс	2025-08-03 10:00:00	2025-08-09 10:00:00	в_пути	Пополнение склада перед сезоном.
31	77	INV-11-02-0031	ООО АвтоИнструмент	2025-02-02 10:00:00	2025-02-10 10:00:00	получена	Поставка для шиномонтажа и автомойки.
32	77	INV-11-05-0032	ООО ШинаСнаб	2025-05-05 10:00:00	2025-05-10 10:00:00	получена	Поставка для шиномонтажа и автомойки.
33	77	INV-11-08-0033	ООО АвтоИнструмент	2025-08-03 10:00:00	2025-08-11 10:00:00	получена	Плановая поставка расходников.
34	84	INV-12-02-0034	ООО ТехРесурс	2025-02-05 10:00:00	2025-02-09 10:00:00	получена	Плановая поставка расходников.
35	84	INV-12-05-0035	ООО АвтоИнструмент	2025-05-01 10:00:00	2025-05-03 10:00:00	получена	Пополнение склада перед сезоном.
36	84	INV-12-08-0036	ООО Чистый Бокс	2025-08-05 10:00:00	2025-08-13 10:00:00	в_пути	Поставка для шиномонтажа и автомойки.
37	7	INV-01-11-0037	ООО ИнжСервис	2025-11-02 10:00:00	2025-11-06 12:00:00	получена	Расширение номенклатуры инженерных расходников.
38	14	INV-02-11-0038	ООО ЭлектроКомплект	2025-11-04 09:30:00	2025-11-09 11:20:00	получена	Электрика и автоматика для сервисных заявок.
39	21	INV-03-11-0039	ООО АкваТех	2025-11-06 08:40:00	2025-11-12 15:00:00	получена	Запчасти для мойки и насосного оборудования.
40	28	INV-04-11-0040	ООО ТехРесурс	2025-11-08 10:10:00	2025-11-14 16:10:00	получена	Складское пополнение по инженерному набору.
41	35	INV-05-11-0041	ООО ИнжСервис	2025-11-10 11:00:00	2025-11-15 13:45:00	получена	Комплектующие для аварийных выездов.
42	42	INV-06-11-0042	ООО ЭлектроКомплект	2025-11-12 12:00:00	2025-11-17 14:30:00	получена	Кабельная и электротехническая группа.
43	49	INV-07-11-0043	ООО АкваТех	2025-11-14 09:00:00	2025-11-20 10:40:00	получена	Расходники для моечного оборудования.
44	56	INV-08-11-0044	ООО ТехРесурс	2025-11-16 10:25:00	2025-11-21 11:50:00	получена	Инструмент и запасные части инженеров.
\.


--
-- TOC entry 5092 (class 0 OID 17020)
-- Dependencies: 254
-- Data for Name: ПРОГРАММЫ_МОЙКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ПРОГРАММЫ_МОЙКИ" ("ид_операции", "ид_смены", "название_программы", "время_начала", "время_завершения", "сумма") FROM stdin;
1	1	цветная пена	2026-03-05 08:20:00	2026-03-05 08:36:00	160.00
2	1	осмос	2026-03-05 09:09:00	2026-03-05 09:15:00	130.00
3	1	пена	2026-03-05 10:30:00	2026-03-05 10:44:00	120.00
4	1	пена	2026-03-05 11:38:00	2026-03-05 11:57:00	120.00
5	1	вода	2026-03-05 12:29:00	2026-03-05 12:44:00	80.00
6	1	пена	2026-03-05 13:03:00	2026-03-05 13:09:00	120.00
7	1	цветная пена	2026-03-05 14:19:00	2026-03-05 14:31:00	160.00
8	2	осмос	2026-03-12 08:20:00	2026-03-12 08:37:00	130.00
9	2	осмос	2026-03-12 08:47:00	2026-03-12 08:55:00	130.00
10	2	пена	2026-03-12 10:13:00	2026-03-12 10:27:00	120.00
11	2	осмос	2026-03-12 11:14:00	2026-03-12 11:27:00	130.00
12	2	воск	2026-03-12 12:41:00	2026-03-12 12:52:00	140.00
13	2	воск	2026-03-12 13:23:00	2026-03-12 13:43:00	140.00
14	2	цветная пена	2026-03-12 14:51:00	2026-03-12 15:05:00	160.00
15	3	пена	2026-03-19 08:20:00	2026-03-19 08:30:00	120.00
16	3	осмос	2026-03-19 09:16:00	2026-03-19 09:25:00	130.00
17	3	цветная пена	2026-03-19 10:38:00	2026-03-19 10:51:00	160.00
18	3	пылесос	2026-03-19 11:42:00	2026-03-19 12:02:00	100.00
19	3	цветная пена	2026-03-19 12:37:00	2026-03-19 12:44:00	160.00
20	3	воск	2026-03-19 14:06:00	2026-03-19 14:26:00	140.00
21	4	цветная пена	2026-03-26 08:20:00	2026-03-26 08:40:00	160.00
22	4	осмос	2026-03-26 09:36:00	2026-03-26 09:46:00	130.00
23	4	пена	2026-03-26 10:57:00	2026-03-26 11:06:00	120.00
24	4	цветная пена	2026-03-26 12:25:00	2026-03-26 12:45:00	160.00
25	5	пена	2026-03-05 08:20:00	2026-03-05 08:26:00	120.00
26	5	пена	2026-03-05 09:47:00	2026-03-05 10:03:00	120.00
27	5	вода	2026-03-05 10:36:00	2026-03-05 10:43:00	80.00
28	5	цветная пена	2026-03-05 11:48:00	2026-03-05 12:05:00	160.00
29	5	вода	2026-03-05 13:08:00	2026-03-05 13:24:00	80.00
30	6	воск	2026-03-12 08:20:00	2026-03-12 08:36:00	140.00
31	6	цветная пена	2026-03-12 09:05:00	2026-03-12 09:16:00	160.00
32	6	осмос	2026-03-12 10:01:00	2026-03-12 10:07:00	130.00
33	6	осмос	2026-03-12 10:32:00	2026-03-12 10:47:00	130.00
34	6	пылесос	2026-03-12 11:21:00	2026-03-12 11:38:00	100.00
35	6	пена	2026-03-12 11:45:00	2026-03-12 11:57:00	120.00
36	6	вода	2026-03-12 12:27:00	2026-03-12 12:46:00	80.00
37	7	пылесос	2026-03-19 08:20:00	2026-03-19 08:35:00	100.00
38	7	цветная пена	2026-03-19 08:53:00	2026-03-19 09:03:00	160.00
39	7	осмос	2026-03-19 10:11:00	2026-03-19 10:25:00	130.00
40	7	воск	2026-03-19 11:38:00	2026-03-19 11:58:00	140.00
41	7	пылесос	2026-03-19 12:15:00	2026-03-19 12:28:00	100.00
42	7	пена	2026-03-19 13:09:00	2026-03-19 13:27:00	120.00
43	8	вода	2026-03-26 08:20:00	2026-03-26 08:37:00	80.00
44	8	цветная пена	2026-03-26 09:23:00	2026-03-26 09:38:00	160.00
45	8	пена	2026-03-26 10:07:00	2026-03-26 10:22:00	120.00
46	8	воск	2026-03-26 11:18:00	2026-03-26 11:32:00	140.00
47	8	вода	2026-03-26 12:19:00	2026-03-26 12:31:00	80.00
48	9	вода	2026-03-05 08:20:00	2026-03-05 08:30:00	80.00
49	9	пена	2026-03-05 09:29:00	2026-03-05 09:42:00	120.00
50	9	цветная пена	2026-03-05 10:23:00	2026-03-05 10:33:00	160.00
51	9	цветная пена	2026-03-05 10:44:00	2026-03-05 11:00:00	160.00
52	9	осмос	2026-03-05 11:50:00	2026-03-05 11:59:00	130.00
53	10	осмос	2026-03-12 08:20:00	2026-03-12 08:34:00	130.00
54	10	осмос	2026-03-12 09:19:00	2026-03-12 09:26:00	130.00
55	10	цветная пена	2026-03-12 10:16:00	2026-03-12 10:31:00	160.00
56	10	пена	2026-03-12 11:04:00	2026-03-12 11:12:00	120.00
57	10	пена	2026-03-12 12:25:00	2026-03-12 12:38:00	120.00
58	10	воск	2026-03-12 13:32:00	2026-03-12 13:49:00	140.00
59	10	воск	2026-03-12 15:02:00	2026-03-12 15:20:00	140.00
60	11	пылесос	2026-03-19 08:20:00	2026-03-19 08:33:00	100.00
61	11	осмос	2026-03-19 09:47:00	2026-03-19 09:58:00	130.00
62	11	пылесос	2026-03-19 10:16:00	2026-03-19 10:23:00	100.00
63	11	пылесос	2026-03-19 10:43:00	2026-03-19 11:03:00	100.00
64	12	цветная пена	2026-03-26 08:20:00	2026-03-26 08:39:00	160.00
65	12	воск	2026-03-26 09:46:00	2026-03-26 09:53:00	140.00
66	12	осмос	2026-03-26 10:32:00	2026-03-26 10:47:00	130.00
67	12	вода	2026-03-26 11:54:00	2026-03-26 12:14:00	80.00
68	12	воск	2026-03-26 13:19:00	2026-03-26 13:37:00	140.00
69	13	пылесос	2026-03-05 08:20:00	2026-03-05 08:33:00	100.00
70	13	осмос	2026-03-05 09:19:00	2026-03-05 09:25:00	130.00
71	13	цветная пена	2026-03-05 10:29:00	2026-03-05 10:48:00	160.00
72	13	осмос	2026-03-05 10:49:00	2026-03-05 10:58:00	130.00
73	14	пылесос	2026-03-12 08:20:00	2026-03-12 08:26:00	100.00
74	14	воск	2026-03-12 08:48:00	2026-03-12 08:54:00	140.00
75	14	воск	2026-03-12 09:44:00	2026-03-12 09:52:00	140.00
76	14	осмос	2026-03-12 10:21:00	2026-03-12 10:38:00	130.00
77	15	осмос	2026-03-19 08:20:00	2026-03-19 08:39:00	130.00
78	15	вода	2026-03-19 09:24:00	2026-03-19 09:32:00	80.00
79	15	воск	2026-03-19 10:52:00	2026-03-19 11:06:00	140.00
80	15	осмос	2026-03-19 11:28:00	2026-03-19 11:37:00	130.00
81	15	вода	2026-03-19 11:48:00	2026-03-19 11:58:00	80.00
82	16	пена	2026-03-26 08:20:00	2026-03-26 08:30:00	120.00
83	16	осмос	2026-03-26 09:04:00	2026-03-26 09:22:00	130.00
84	16	вода	2026-03-26 09:38:00	2026-03-26 09:56:00	80.00
85	16	пылесос	2026-03-26 10:51:00	2026-03-26 11:09:00	100.00
86	16	пена	2026-03-26 11:13:00	2026-03-26 11:22:00	120.00
87	16	вода	2026-03-26 11:41:00	2026-03-26 11:56:00	80.00
88	17	воск	2026-03-05 08:20:00	2026-03-05 08:33:00	140.00
89	17	пылесос	2026-03-05 09:09:00	2026-03-05 09:18:00	100.00
90	17	пена	2026-03-05 09:36:00	2026-03-05 09:50:00	120.00
91	17	пена	2026-03-05 10:33:00	2026-03-05 10:52:00	120.00
92	18	воск	2026-03-12 08:20:00	2026-03-12 08:30:00	140.00
93	18	вода	2026-03-12 09:15:00	2026-03-12 09:29:00	80.00
94	18	осмос	2026-03-12 09:57:00	2026-03-12 10:13:00	130.00
95	18	пылесос	2026-03-12 11:11:00	2026-03-12 11:24:00	100.00
96	18	цветная пена	2026-03-12 11:37:00	2026-03-12 11:53:00	160.00
97	19	пена	2026-03-19 08:20:00	2026-03-19 08:38:00	120.00
98	19	воск	2026-03-19 09:48:00	2026-03-19 09:57:00	140.00
99	19	цветная пена	2026-03-19 10:36:00	2026-03-19 10:55:00	160.00
100	19	воск	2026-03-19 11:14:00	2026-03-19 11:34:00	140.00
101	19	пылесос	2026-03-19 11:41:00	2026-03-19 11:53:00	100.00
102	19	пылесос	2026-03-19 12:54:00	2026-03-19 13:08:00	100.00
103	19	воск	2026-03-19 13:31:00	2026-03-19 13:40:00	140.00
104	20	цветная пена	2026-03-26 08:20:00	2026-03-26 08:27:00	160.00
105	20	осмос	2026-03-26 09:48:00	2026-03-26 10:07:00	130.00
106	20	вода	2026-03-26 10:32:00	2026-03-26 10:42:00	80.00
107	20	осмос	2026-03-26 11:40:00	2026-03-26 11:55:00	130.00
108	20	вода	2026-03-26 12:05:00	2026-03-26 12:14:00	80.00
109	20	воск	2026-03-26 12:52:00	2026-03-26 13:01:00	140.00
110	20	цветная пена	2026-03-26 13:54:00	2026-03-26 14:14:00	160.00
111	21	пена	2026-03-05 08:20:00	2026-03-05 08:37:00	120.00
112	21	воск	2026-03-05 09:06:00	2026-03-05 09:26:00	140.00
113	21	пылесос	2026-03-05 09:56:00	2026-03-05 10:07:00	100.00
114	21	воск	2026-03-05 10:52:00	2026-03-05 11:05:00	140.00
115	21	осмос	2026-03-05 12:20:00	2026-03-05 12:31:00	130.00
116	21	цветная пена	2026-03-05 13:19:00	2026-03-05 13:30:00	160.00
117	21	воск	2026-03-05 14:44:00	2026-03-05 14:57:00	140.00
118	22	вода	2026-03-12 08:20:00	2026-03-12 08:35:00	80.00
119	22	осмос	2026-03-12 09:08:00	2026-03-12 09:16:00	130.00
120	22	цветная пена	2026-03-12 09:30:00	2026-03-12 09:44:00	160.00
121	22	цветная пена	2026-03-12 10:43:00	2026-03-12 10:51:00	160.00
122	22	цветная пена	2026-03-12 11:28:00	2026-03-12 11:37:00	160.00
123	22	пылесос	2026-03-12 12:36:00	2026-03-12 12:55:00	100.00
124	22	воск	2026-03-12 13:27:00	2026-03-12 13:41:00	140.00
125	23	воск	2026-03-19 08:20:00	2026-03-19 08:28:00	140.00
126	23	пена	2026-03-19 09:25:00	2026-03-19 09:33:00	120.00
127	23	воск	2026-03-19 10:54:00	2026-03-19 11:02:00	140.00
128	23	осмос	2026-03-19 12:23:00	2026-03-19 12:29:00	130.00
129	23	вода	2026-03-19 13:50:00	2026-03-19 14:09:00	80.00
130	23	осмос	2026-03-19 14:19:00	2026-03-19 14:25:00	130.00
131	23	воск	2026-03-19 14:39:00	2026-03-19 14:47:00	140.00
132	24	пылесос	2026-03-26 08:20:00	2026-03-26 08:33:00	100.00
133	24	вода	2026-03-26 09:27:00	2026-03-26 09:42:00	80.00
134	24	осмос	2026-03-26 10:48:00	2026-03-26 11:01:00	130.00
135	24	вода	2026-03-26 11:10:00	2026-03-26 11:24:00	80.00
136	24	воск	2026-03-26 12:40:00	2026-03-26 12:46:00	140.00
137	25	пена	2026-03-05 08:20:00	2026-03-05 08:27:00	120.00
138	25	пылесос	2026-03-05 08:52:00	2026-03-05 09:00:00	100.00
139	25	пена	2026-03-05 09:42:00	2026-03-05 09:57:00	120.00
140	25	цветная пена	2026-03-05 11:09:00	2026-03-05 11:28:00	160.00
141	25	цветная пена	2026-03-05 12:14:00	2026-03-05 12:32:00	160.00
142	25	вода	2026-03-05 13:24:00	2026-03-05 13:35:00	80.00
143	25	воск	2026-03-05 14:35:00	2026-03-05 14:50:00	140.00
144	26	вода	2026-03-12 08:20:00	2026-03-12 08:32:00	80.00
145	26	воск	2026-03-12 09:28:00	2026-03-12 09:42:00	140.00
146	26	вода	2026-03-12 10:48:00	2026-03-12 11:04:00	80.00
147	26	осмос	2026-03-12 11:09:00	2026-03-12 11:17:00	130.00
148	27	пена	2026-03-19 08:20:00	2026-03-19 08:29:00	120.00
149	27	цветная пена	2026-03-19 09:40:00	2026-03-19 09:46:00	160.00
150	27	осмос	2026-03-19 10:09:00	2026-03-19 10:29:00	130.00
151	27	пылесос	2026-03-19 11:04:00	2026-03-19 11:19:00	100.00
152	28	осмос	2026-03-26 08:20:00	2026-03-26 08:39:00	130.00
153	28	вода	2026-03-26 09:30:00	2026-03-26 09:40:00	80.00
154	28	пылесос	2026-03-26 10:10:00	2026-03-26 10:19:00	100.00
155	28	осмос	2026-03-26 11:19:00	2026-03-26 11:39:00	130.00
156	28	цветная пена	2026-03-26 12:48:00	2026-03-26 13:00:00	160.00
157	29	вода	2026-03-05 08:20:00	2026-03-05 08:32:00	80.00
158	29	вода	2026-03-05 09:09:00	2026-03-05 09:20:00	80.00
159	29	цветная пена	2026-03-05 10:19:00	2026-03-05 10:25:00	160.00
160	29	воск	2026-03-05 11:13:00	2026-03-05 11:26:00	140.00
161	30	вода	2026-03-12 08:20:00	2026-03-12 08:38:00	80.00
162	30	пена	2026-03-12 09:17:00	2026-03-12 09:34:00	120.00
163	30	вода	2026-03-12 09:46:00	2026-03-12 09:56:00	80.00
164	30	воск	2026-03-12 10:25:00	2026-03-12 10:42:00	140.00
165	30	осмос	2026-03-12 11:04:00	2026-03-12 11:16:00	130.00
166	30	цветная пена	2026-03-12 12:04:00	2026-03-12 12:11:00	160.00
167	30	вода	2026-03-12 12:35:00	2026-03-12 12:45:00	80.00
168	31	воск	2026-03-19 08:20:00	2026-03-19 08:33:00	140.00
169	31	воск	2026-03-19 09:45:00	2026-03-19 09:52:00	140.00
170	31	вода	2026-03-19 10:08:00	2026-03-19 10:19:00	80.00
171	31	вода	2026-03-19 11:38:00	2026-03-19 11:53:00	80.00
172	31	воск	2026-03-19 12:39:00	2026-03-19 12:45:00	140.00
173	32	пылесос	2026-03-26 08:20:00	2026-03-26 08:34:00	100.00
174	32	осмос	2026-03-26 09:01:00	2026-03-26 09:13:00	130.00
175	32	пена	2026-03-26 09:42:00	2026-03-26 09:52:00	120.00
176	32	цветная пена	2026-03-26 10:40:00	2026-03-26 10:53:00	160.00
177	32	вода	2026-03-26 11:18:00	2026-03-26 11:26:00	80.00
178	33	пена	2026-03-05 08:20:00	2026-03-05 08:37:00	120.00
179	33	пылесос	2026-03-05 09:43:00	2026-03-05 09:58:00	100.00
180	33	воск	2026-03-05 10:28:00	2026-03-05 10:35:00	140.00
181	33	цветная пена	2026-03-05 11:05:00	2026-03-05 11:11:00	160.00
182	33	цветная пена	2026-03-05 12:15:00	2026-03-05 12:34:00	160.00
183	33	цветная пена	2026-03-05 13:23:00	2026-03-05 13:36:00	160.00
184	34	воск	2026-03-12 08:20:00	2026-03-12 08:31:00	140.00
185	34	воск	2026-03-12 09:02:00	2026-03-12 09:13:00	140.00
186	34	осмос	2026-03-12 09:59:00	2026-03-12 10:16:00	130.00
187	34	пылесос	2026-03-12 11:21:00	2026-03-12 11:39:00	100.00
188	34	цветная пена	2026-03-12 12:12:00	2026-03-12 12:24:00	160.00
189	35	осмос	2026-03-19 08:20:00	2026-03-19 08:38:00	130.00
190	35	вода	2026-03-19 09:50:00	2026-03-19 10:07:00	80.00
191	35	осмос	2026-03-19 11:09:00	2026-03-19 11:18:00	130.00
192	35	цветная пена	2026-03-19 12:25:00	2026-03-19 12:44:00	160.00
193	35	воск	2026-03-19 12:53:00	2026-03-19 13:09:00	140.00
194	36	осмос	2026-03-26 08:20:00	2026-03-26 08:28:00	130.00
195	36	воск	2026-03-26 09:34:00	2026-03-26 09:41:00	140.00
196	36	пылесос	2026-03-26 10:51:00	2026-03-26 11:04:00	100.00
197	36	пылесос	2026-03-26 12:02:00	2026-03-26 12:16:00	100.00
198	36	пылесос	2026-03-26 13:15:00	2026-03-26 13:21:00	100.00
199	36	осмос	2026-03-26 14:21:00	2026-03-26 14:41:00	130.00
200	37	пена	2026-03-05 08:20:00	2026-03-05 08:36:00	120.00
201	37	пылесос	2026-03-05 08:45:00	2026-03-05 09:01:00	100.00
202	37	цветная пена	2026-03-05 09:56:00	2026-03-05 10:14:00	160.00
203	37	вода	2026-03-05 11:11:00	2026-03-05 11:17:00	80.00
204	37	цветная пена	2026-03-05 11:43:00	2026-03-05 11:52:00	160.00
205	37	осмос	2026-03-05 13:08:00	2026-03-05 13:22:00	130.00
206	38	цветная пена	2026-03-12 08:20:00	2026-03-12 08:26:00	160.00
207	38	вода	2026-03-12 09:41:00	2026-03-12 09:51:00	80.00
208	38	вода	2026-03-12 10:54:00	2026-03-12 11:01:00	80.00
209	38	цветная пена	2026-03-12 11:32:00	2026-03-12 11:42:00	160.00
210	38	воск	2026-03-12 12:35:00	2026-03-12 12:53:00	140.00
211	39	цветная пена	2026-03-19 08:20:00	2026-03-19 08:27:00	160.00
212	39	вода	2026-03-19 09:18:00	2026-03-19 09:36:00	80.00
213	39	вода	2026-03-19 09:52:00	2026-03-19 10:11:00	80.00
214	39	осмос	2026-03-19 10:55:00	2026-03-19 11:02:00	130.00
215	39	осмос	2026-03-19 11:36:00	2026-03-19 11:45:00	130.00
216	39	пена	2026-03-19 13:02:00	2026-03-19 13:16:00	120.00
217	39	цветная пена	2026-03-19 13:42:00	2026-03-19 13:56:00	160.00
218	40	воск	2026-03-26 08:20:00	2026-03-26 08:26:00	140.00
219	40	воск	2026-03-26 09:05:00	2026-03-26 09:20:00	140.00
220	40	воск	2026-03-26 10:19:00	2026-03-26 10:25:00	140.00
221	40	пена	2026-03-26 11:06:00	2026-03-26 11:16:00	120.00
222	40	пылесос	2026-03-26 11:34:00	2026-03-26 11:41:00	100.00
223	40	пена	2026-03-26 13:02:00	2026-03-26 13:13:00	120.00
224	40	пена	2026-03-26 14:03:00	2026-03-26 14:16:00	120.00
225	41	пылесос	2026-03-05 08:20:00	2026-03-05 08:32:00	100.00
226	41	цветная пена	2026-03-05 08:54:00	2026-03-05 09:05:00	160.00
227	41	пылесос	2026-03-05 10:12:00	2026-03-05 10:20:00	100.00
228	41	пылесос	2026-03-05 11:10:00	2026-03-05 11:25:00	100.00
229	41	осмос	2026-03-05 11:40:00	2026-03-05 11:48:00	130.00
230	41	вода	2026-03-05 12:40:00	2026-03-05 12:49:00	80.00
231	41	вода	2026-03-05 13:39:00	2026-03-05 13:47:00	80.00
232	42	пылесос	2026-03-12 08:20:00	2026-03-12 08:32:00	100.00
233	42	пена	2026-03-12 09:34:00	2026-03-12 09:47:00	120.00
234	42	осмос	2026-03-12 11:02:00	2026-03-12 11:22:00	130.00
235	42	пылесос	2026-03-12 11:44:00	2026-03-12 11:52:00	100.00
236	42	цветная пена	2026-03-12 13:06:00	2026-03-12 13:14:00	160.00
237	43	пена	2026-03-19 08:20:00	2026-03-19 08:29:00	120.00
238	43	пылесос	2026-03-19 09:29:00	2026-03-19 09:43:00	100.00
239	43	воск	2026-03-19 10:52:00	2026-03-19 11:08:00	140.00
240	43	воск	2026-03-19 12:14:00	2026-03-19 12:31:00	140.00
241	43	воск	2026-03-19 13:30:00	2026-03-19 13:38:00	140.00
242	43	пылесос	2026-03-19 14:00:00	2026-03-19 14:06:00	100.00
243	43	цветная пена	2026-03-19 14:48:00	2026-03-19 14:54:00	160.00
244	44	пылесос	2026-03-26 08:20:00	2026-03-26 08:37:00	100.00
245	44	пылесос	2026-03-26 09:43:00	2026-03-26 09:57:00	100.00
246	44	пылесос	2026-03-26 10:17:00	2026-03-26 10:24:00	100.00
247	44	пылесос	2026-03-26 11:11:00	2026-03-26 11:30:00	100.00
248	44	пылесос	2026-03-26 12:17:00	2026-03-26 12:36:00	100.00
249	44	осмос	2026-03-26 12:42:00	2026-03-26 12:55:00	130.00
250	44	пена	2026-03-26 14:11:00	2026-03-26 14:23:00	120.00
251	45	цветная пена	2026-03-05 08:20:00	2026-03-05 08:39:00	160.00
252	45	воск	2026-03-05 08:51:00	2026-03-05 09:10:00	140.00
253	45	пена	2026-03-05 09:26:00	2026-03-05 09:35:00	120.00
254	45	осмос	2026-03-05 10:30:00	2026-03-05 10:45:00	130.00
255	45	пена	2026-03-05 11:44:00	2026-03-05 11:59:00	120.00
256	45	пена	2026-03-05 12:21:00	2026-03-05 12:40:00	120.00
257	46	пылесос	2026-03-12 08:20:00	2026-03-12 08:34:00	100.00
258	46	цветная пена	2026-03-12 09:01:00	2026-03-12 09:18:00	160.00
259	46	цветная пена	2026-03-12 09:58:00	2026-03-12 10:13:00	160.00
260	46	пылесос	2026-03-12 10:52:00	2026-03-12 11:12:00	100.00
261	46	пена	2026-03-12 11:24:00	2026-03-12 11:42:00	120.00
262	46	вода	2026-03-12 12:36:00	2026-03-12 12:46:00	80.00
263	47	пена	2026-03-19 08:20:00	2026-03-19 08:38:00	120.00
264	47	воск	2026-03-19 09:30:00	2026-03-19 09:38:00	140.00
265	47	осмос	2026-03-19 10:24:00	2026-03-19 10:36:00	130.00
266	47	воск	2026-03-19 11:32:00	2026-03-19 11:39:00	140.00
267	47	воск	2026-03-19 12:03:00	2026-03-19 12:17:00	140.00
268	47	осмос	2026-03-19 12:58:00	2026-03-19 13:18:00	130.00
269	48	осмос	2026-03-26 08:20:00	2026-03-26 08:33:00	130.00
270	48	вода	2026-03-26 09:25:00	2026-03-26 09:43:00	80.00
271	48	воск	2026-03-26 10:53:00	2026-03-26 11:02:00	140.00
272	48	пена	2026-03-26 12:07:00	2026-03-26 12:20:00	120.00
\.


--
-- TOC entry 5066 (class 0 OID 16813)
-- Dependencies: 228
-- Data for Name: РАСХОДНИКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."РАСХОДНИКИ" ("ид_расходника", "наименование", "единица_измерения", "кол_текущее", "кол_минимальный", "кол_максимальный") FROM stdin;
1	Жгут для ремонта шин	шт	240	50	500
2	Грибок ремонтный	шт	180	40	400
3	Клей монтажный	л	35	10	80
4	Грузики балансировочные 5 г	шт	3200	800	6000
5	Грузики балансировочные 10 г	шт	2800	700	5000
6	Вентиль бескамерный	шт	500	120	1000
7	Пакет для шин	шт	900	200	1500
8	Перчатки нитриловые	шт	1500	300	3000
9	Смазка медная	кг	18	5	40
10	Очиститель дисков	л	90	20	200
11	Ключ баллонный	шт	28	5	60
12	Головка ударная 17 мм	шт	16	4	40
13	Головка ударная 19 мм	шт	18	4	40
14	Шланг воздушный	м	140	30	300
15	Манометр	шт	14	3	30
16	Домкратная опора	шт	22	5	50
17	Щетка техническая	шт	65	15	120
18	Салфетки технические	кг	45	10	120
19	Пенный реагент	л	500	120	900
20	Воск для мойки	л	300	80	700
21	Осмос-фильтр	шт	20	5	45
22	Мешок для мусора	шт	800	150	1500
23	Набор латок	комплект	90	20	180
24	Компрессорное масло	л	40	10	100
25	Предохранитель 10А	шт	260	60	600
26	Предохранитель 16А	шт	220	50	500
27	Предохранитель 25А	шт	180	40	400
28	Клемма электрическая быстросъемная	шт	340	80	700
29	Стяжка кабельная 200 мм	шт	1800	300	4000
30	Изолента ПВХ	шт	210	40	500
31	Термоусадочная трубка набор	комплект	75	15	180
32	Кабель силовой 3x2.5	м	420	80	900
33	Кабель сигнальный 2x0.75	м	360	70	800
34	Коннектор RJ45	шт	250	50	600
35	Сетевой патч-корд 2 м	шт	90	20	220
36	Автоматический выключатель 16А	шт	65	15	150
37	Автоматический выключатель 25А	шт	55	12	140
38	Реле промежуточное 24В	шт	48	10	120
39	Контактор модульный	шт	32	8	90
40	Датчик давления	шт	26	6	70
41	Датчик уровня жидкости	шт	24	5	60
42	Электромагнитный клапан	шт	18	4	50
43	Подшипник 6204	шт	120	25	260
44	Подшипник 6205	шт	110	20	240
45	Ремень приводной А-1250	шт	36	8	90
46	Ремкомплект пистолета мойки	комплект	28	6	70
47	Форсунка пеногенератора	шт	40	10	100
48	Фильтр тонкой очистки воды	шт	62	15	160
49	Фильтр грубой очистки воды	шт	58	12	150
50	Шланг высокого давления	м	180	40	400
51	Быстросъемное соединение 1/4	шт	95	20	220
52	Переходник латунный	шт	130	30	300
53	Герметик резьбовой	шт	85	18	200
54	Герметик силиконовый	шт	92	20	220
55	Смазка литиевая	кг	34	8	80
56	Очиститель контактов	л	44	10	120
57	WD-40	л	52	12	130
58	Мультиметр цифровой	шт	22	5	60
59	Набор бит и насадок	комплект	18	4	50
60	Фонарь налобный аккумуляторный	шт	27	6	70
\.


--
-- TOC entry 5088 (class 0 OID 16989)
-- Dependencies: 250
-- Data for Name: СМЕНА_АВТОМОЙКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."СМЕНА_АВТОМОЙКИ" ("ид_смены", "ид_азс", "ид_сотрудника", "время_открытия", "время_закрытия", "статус") FROM stdin;
1	1	6	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
2	1	6	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
3	1	6	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
4	1	6	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
5	2	13	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
6	2	13	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
7	2	13	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
8	2	13	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
9	3	20	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
10	3	20	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
11	3	20	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
12	3	20	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
13	4	27	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
14	4	27	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
15	4	27	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
16	4	27	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
17	5	34	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
18	5	34	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
19	5	34	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
20	5	34	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
21	6	41	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
22	6	41	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
23	6	41	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
24	6	41	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
25	7	48	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
26	7	48	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
27	7	48	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
28	7	48	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
29	8	55	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
30	8	55	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
31	8	55	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
32	8	55	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
33	9	62	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
34	9	62	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
35	9	62	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
36	9	62	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
37	10	69	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
38	10	69	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
39	10	69	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
40	10	69	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
41	11	76	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
42	11	76	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
43	11	76	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
44	11	76	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
45	12	83	2026-03-05 08:00:00	2026-03-05 20:00:00	закрыта
46	12	83	2026-03-12 08:00:00	2026-03-12 20:00:00	закрыта
47	12	83	2026-03-19 08:00:00	2026-03-19 20:00:00	закрыта
48	12	83	2026-03-26 08:00:00	2026-03-26 20:00:00	закрыта
\.


--
-- TOC entry 5058 (class 0 OID 16746)
-- Dependencies: 220
-- Data for Name: СОТРУДНИКИ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."СОТРУДНИКИ" ("ид_сотрудника", "ид_телеграм", "имя", "роль", "телефон", "зарплата", "ид_азс", "дата_регистрации") FROM stdin;
1	1001	Савельев Константин Викторович	хозяин АЗС	+79100000001	116824.00	1	2023-01-22 00:00:00
2	1002	Орлов Максим Сергеевич	менеджер	+79100000002	84506.00	1	2023-05-15 00:00:00
3	1003	Крылов Илья Андреевич	сотрудник_азс	+79100000003	53657.00	1	2023-03-22 00:00:00
4	1004	Смирнов Денис Олегович	сотрудник_азс	+79100000004	52679.00	1	2023-12-22 00:00:00
5	1005	Громов Артём Павлович	мастер_шиномонтажа	+79100000005	73935.00	1	2023-02-23 00:00:00
6	1006	Жукова Алина Игоревна	оператор_автомойки	+79100000006	56674.00	1	2023-08-14 00:00:00
7	1007	Егоров Сергей Михайлович	кладовщик	+79100000007	55520.00	1	2023-01-25 00:00:00
8	2001	Воронцов Андрей Валерьевич	хозяин АЗС	+79100000008	116535.00	2	2023-05-01 00:00:00
9	2002	Лапин Роман Евгеньевич	менеджер	+79100000009	83811.00	2	2023-09-25 00:00:00
10	2003	Фомин Кирилл Олегович	сотрудник_азс	+79100000010	59863.00	2	2023-01-23 00:00:00
11	2004	Титов Никита Андреевич	сотрудник_азс	+79100000011	60195.00	2	2023-04-21 00:00:00
12	2005	Беляев Павел Сергеевич	мастер_шиномонтажа	+79100000012	73928.00	2	2023-08-12 00:00:00
13	2006	Кузьмина Ольга Викторовна	оператор_автомойки	+79100000013	50611.00	2	2023-08-27 00:00:00
14	2007	Сафронов Игорь Алексеевич	кладовщик	+79100000014	64654.00	2	2023-06-01 00:00:00
15	3001	Нестеров Виктор Андреевич	хозяин АЗС	+79100000015	115106.00	3	2024-02-02 00:00:00
16	3002	Соколов Дмитрий Ильич	менеджер	+79100000016	82615.00	3	2024-01-02 00:00:00
17	3003	Макаров Егор Олегович	сотрудник_азс	+79100000017	56924.00	3	2023-07-03 00:00:00
18	3004	Федосеев Арсений Павлович	сотрудник_азс	+79100000018	55552.00	3	2023-03-30 00:00:00
19	3005	Панфилов Роман Сергеевич	мастер_шиномонтажа	+79100000019	68527.00	3	2024-05-14 00:00:00
20	3006	Данилова Марина Игоревна	оператор_автомойки	+79100000020	52514.00	3	2023-03-03 00:00:00
21	3007	Гаврилов Алексей Викторович	кладовщик	+79100000021	56519.00	3	2023-07-23 00:00:00
22	4001	Тарасов Михаил Олегович	хозяин АЗС	+79100000022	116584.00	4	2023-07-12 00:00:00
23	4002	Зуев Артём Сергеевич	менеджер	+79100000023	85635.00	4	2023-11-15 00:00:00
24	4003	Пронин Денис Андреевич	сотрудник_азс	+79100000024	54333.00	4	2024-02-27 00:00:00
25	4004	Королёв Иван Олегович	сотрудник_азс	+79100000025	51711.00	4	2024-01-18 00:00:00
26	4005	Леонтьев Павел Игоревич	мастер_шиномонтажа	+79100000026	72527.00	4	2023-10-11 00:00:00
27	4006	Богданова Елена Викторовна	оператор_автомойки	+79100000027	49045.00	4	2024-05-22 00:00:00
28	4007	Шилов Николай Алексеевич	кладовщик	+79100000028	61201.00	4	2023-02-19 00:00:00
29	5001	Васильев Сергей Павлович	хозяин АЗС	+79100000029	124044.00	5	2023-06-09 00:00:00
30	5002	Калинин Антон Олегович	менеджер	+79100000030	85925.00	5	2023-11-01 00:00:00
31	5003	Морозов Илья Сергеевич	сотрудник_азс	+79100000031	53150.00	5	2024-01-05 00:00:00
32	5004	Гусев Дмитрий Андреевич	сотрудник_азс	+79100000032	52139.00	5	2023-02-02 00:00:00
33	5005	Селезнёв Виктор Олегович	мастер_шиномонтажа	+79100000033	68733.00	5	2024-02-09 00:00:00
34	5006	Романова Юлия Игоревна	оператор_автомойки	+79100000034	51741.00	5	2023-02-19 00:00:00
35	5007	Бобров Алексей Павлович	кладовщик	+79100000035	58814.00	5	2024-03-28 00:00:00
36	6001	Никитин Олег Викторович	хозяин АЗС	+79100000036	116654.00	6	2023-07-23 00:00:00
37	6002	Абрамов Максим Игоревич	менеджер	+79100000037	84554.00	6	2023-08-30 00:00:00
38	6003	Ермаков Кирилл Сергеевич	сотрудник_азс	+79100000038	55977.00	6	2023-04-03 00:00:00
39	6004	Фролов Артём Олегович	сотрудник_азс	+79100000039	57065.00	6	2023-07-10 00:00:00
40	6005	Карпов Денис Андреевич	мастер_шиномонтажа	+79100000040	68432.00	6	2023-12-19 00:00:00
41	6006	Мельникова Татьяна Викторовна	оператор_автомойки	+79100000041	51374.00	6	2024-01-04 00:00:00
42	6007	Кондратьев Игорь Павлович	кладовщик	+79100000042	56169.00	6	2023-11-17 00:00:00
43	7001	Поляков Владимир Сергеевич	хозяин АЗС	+79100000043	117803.00	7	2023-10-10 00:00:00
44	7002	Черкасов Андрей Олегович	менеджер	+79100000044	84010.00	7	2023-04-03 00:00:00
45	7003	Субботин Егор Ильич	сотрудник_азс	+79100000045	57573.00	7	2023-07-23 00:00:00
46	7004	Логинов Никита Павлович	сотрудник_азс	+79100000046	55422.00	7	2024-04-27 00:00:00
47	7005	Анисимов Роман Андреевич	мастер_шиномонтажа	+79100000047	74125.00	7	2023-05-02 00:00:00
48	7006	Власова Светлана Игоревна	оператор_автомойки	+79100000048	52313.00	7	2024-03-16 00:00:00
49	7007	Киселёв Алексей Олегович	кладовщик	+79100000049	55916.00	7	2023-05-07 00:00:00
50	8001	Матвеев Константин Сергеевич	хозяин АЗС	+79100000050	115525.00	8	2024-02-26 00:00:00
51	8002	Сорокин Дмитрий Олегович	менеджер	+79100000051	85168.00	8	2023-08-03 00:00:00
52	8003	Осипов Илья Андреевич	сотрудник_азс	+79100000052	54386.00	8	2023-02-12 00:00:00
53	8004	Терентьев Владислав Павлович	сотрудник_азс	+79100000053	54456.00	8	2024-04-21 00:00:00
54	8005	Демидов Роман Игоревич	мастер_шиномонтажа	+79100000054	74292.00	8	2024-04-02 00:00:00
55	8006	Николаева Мария Викторовна	оператор_автомойки	+79100000055	52155.00	8	2023-04-28 00:00:00
56	8007	Горбунов Сергей Алексеевич	кладовщик	+79100000056	63179.00	8	2023-07-31 00:00:00
57	9001	Филатов Евгений Олегович	хозяин АЗС	+79100000057	122517.00	9	2023-03-24 00:00:00
58	9002	Ушаков Максим Андреевич	менеджер	+79100000058	84339.00	9	2023-03-22 00:00:00
59	9003	Котов Артём Сергеевич	сотрудник_азс	+79100000059	54040.00	9	2024-01-26 00:00:00
60	9004	Рябов Денис Ильич	сотрудник_азс	+79100000060	60197.00	9	2023-10-12 00:00:00
61	9005	Ларин Павел Олегович	мастер_шиномонтажа	+79100000061	69304.00	9	2024-01-27 00:00:00
62	9006	Медведева Ирина Викторовна	оператор_автомойки	+79100000062	56577.00	9	2023-08-17 00:00:00
63	9007	Старостин Алексей Павлович	кладовщик	+79100000063	64560.00	9	2023-08-02 00:00:00
64	10001	Чистяков Сергей Андреевич	хозяин АЗС	+79100000064	120930.00	10	2023-05-02 00:00:00
65	10002	Сазонов Роман Олегович	менеджер	+79100000065	82266.00	10	2023-09-27 00:00:00
66	10003	Доронин Кирилл Сергеевич	сотрудник_азс	+79100000066	58085.00	10	2023-02-25 00:00:00
67	10004	Зотов Илья Павлович	сотрудник_азс	+79100000067	51771.00	10	2024-03-25 00:00:00
68	10005	Пахомов Виктор Андреевич	мастер_шиномонтажа	+79100000068	66796.00	10	2023-03-29 00:00:00
69	10006	Комарова Наталья Игоревна	оператор_автомойки	+79100000069	49621.00	10	2024-02-19 00:00:00
70	10007	Щербаков Олег Алексеевич	кладовщик	+79100000070	61916.00	10	2023-11-11 00:00:00
71	11001	Буров Константин Павлович	хозяин АЗС	+79100000071	116040.00	11	2023-07-26 00:00:00
72	11002	Яковлев Дмитрий Сергеевич	менеджер	+79100000072	86252.00	11	2023-11-11 00:00:00
73	11003	Галкин Артём Олегович	сотрудник_азс	+79100000073	57668.00	11	2023-10-07 00:00:00
74	11004	Кулагин Никита Андреевич	сотрудник_азс	+79100000074	55119.00	11	2024-05-21 00:00:00
75	11005	Елисеев Павел Игоревич	мастер_шиномонтажа	+79100000075	74064.00	11	2024-03-25 00:00:00
76	11006	Виноградова Анна Викторовна	оператор_автомойки	+79100000076	47188.00	11	2023-12-24 00:00:00
77	11007	Тихонов Сергей Алексеевич	кладовщик	+79100000077	56876.00	11	2023-12-25 00:00:00
78	12001	Мартынов Виктор Сергеевич	хозяин АЗС	+79100000078	123797.00	12	2024-01-29 00:00:00
79	12002	Самойлов Андрей Олегович	менеджер	+79100000079	84371.00	12	2024-02-07 00:00:00
80	12003	Блохин Илья Павлович	сотрудник_азс	+79100000080	55573.00	12	2023-03-08 00:00:00
81	12004	Потапов Денис Сергеевич	сотрудник_азс	+79100000081	55808.00	12	2023-08-20 00:00:00
82	12005	Киреев Роман Андреевич	мастер_шиномонтажа	+79100000082	67591.00	12	2023-08-30 00:00:00
83	12006	Шарова Оксана Игоревна	оператор_автомойки	+79100000083	47053.00	12	2024-05-12 00:00:00
84	12007	Троицкий Алексей Викторович	кладовщик	+79100000084	59315.00	12	2024-05-21 00:00:00
\.


--
-- TOC entry 5072 (class 0 OID 16864)
-- Dependencies: 234
-- Data for Name: СПИСАНИЯ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."СПИСАНИЯ" ("ид_списания", "ид_расходника", "ид_заявки", "количество", "дата_и_время") FROM stdin;
1	15	1	1	2025-01-01 07:00:00
2	8	1	10	2025-01-01 07:00:00
3	24	2	2	2025-03-02 06:00:00
4	8	2	20	2025-03-02 06:00:00
5	20	4	12	2025-06-01 16:00:00
6	23	5	1	2025-07-08 21:00:00
7	8	5	6	2025-07-08 21:00:00
8	24	7	1	2025-09-21 02:00:00
9	14	7	4	2025-09-21 02:00:00
10	8	7	8	2025-09-21 02:00:00
11	24	8	2	2025-01-08 06:00:00
12	8	8	20	2025-01-08 06:00:00
13	19	10	15	2025-05-08 08:00:00
14	20	10	10	2025-05-08 08:00:00
15	21	10	1	2025-05-08 08:00:00
16	24	11	1	2025-06-11 00:00:00
17	14	11	4	2025-06-11 00:00:00
18	8	11	8	2025-06-11 00:00:00
19	1	12	20	2025-07-17 16:00:00
20	23	12	2	2025-07-17 16:00:00
21	19	13	20	2025-08-23 23:00:00
22	16	14	2	2025-09-30 02:00:00
23	8	14	4	2025-09-30 02:00:00
24	19	16	15	2025-03-16 08:00:00
25	20	16	10	2025-03-16 08:00:00
26	21	16	1	2025-03-16 08:00:00
27	16	18	2	2025-06-19 21:00:00
28	8	18	4	2025-06-19 21:00:00
29	8	19	5	2025-07-26 17:00:00
30	17	19	2	2025-07-26 17:00:00
31	21	20	1	2025-09-01 17:00:00
32	19	20	10	2025-09-01 17:00:00
33	24	21	1	2025-10-09 01:00:00
34	14	21	4	2025-10-09 01:00:00
35	8	21	8	2025-10-09 01:00:00
36	19	22	15	2025-01-22 08:00:00
37	20	22	10	2025-01-22 08:00:00
38	21	22	1	2025-01-22 08:00:00
39	24	25	1	2025-06-28 18:00:00
40	14	25	4	2025-06-28 18:00:00
41	8	25	8	2025-06-28 18:00:00
42	15	26	1	2025-08-04 23:00:00
43	8	26	5	2025-08-04 23:00:00
44	7	27	50	2025-09-10 22:00:00
45	20	28	12	2025-10-17 12:00:00
46	15	31	1	2025-05-29 07:00:00
47	8	31	10	2025-05-29 07:00:00
48	23	33	1	2025-08-13 11:00:00
49	8	33	6	2025-08-13 11:00:00
50	15	37	1	2025-04-06 07:00:00
51	8	37	10	2025-04-06 07:00:00
52	24	38	2	2025-06-05 06:00:00
53	8	38	20	2025-06-05 06:00:00
54	24	39	1	2025-07-16 17:00:00
55	14	39	4	2025-07-16 17:00:00
56	8	39	8	2025-07-16 17:00:00
57	1	40	20	2025-08-22 15:00:00
58	23	40	2	2025-08-22 15:00:00
59	19	41	20	2025-09-28 11:00:00
60	16	42	2	2025-11-05 05:00:00
61	8	42	4	2025-11-05 05:00:00
62	15	43	1	2025-02-12 07:00:00
63	8	43	10	2025-02-12 07:00:00
64	24	44	2	2025-04-13 06:00:00
65	8	44	20	2025-04-13 06:00:00
66	16	46	2	2025-07-25 19:00:00
67	8	46	4	2025-07-25 19:00:00
68	8	47	5	2025-08-31 17:00:00
69	17	47	2	2025-08-31 17:00:00
70	21	48	1	2025-10-07 23:00:00
71	19	48	10	2025-10-07 23:00:00
72	24	49	1	2025-11-14 00:00:00
73	14	49	4	2025-11-14 00:00:00
74	8	49	8	2025-11-14 00:00:00
75	24	50	2	2025-02-19 06:00:00
76	8	50	20	2025-02-19 06:00:00
77	19	52	15	2025-06-19 08:00:00
78	20	52	10	2025-06-19 08:00:00
79	21	52	1	2025-06-19 08:00:00
80	24	53	1	2025-08-03 20:00:00
81	14	53	4	2025-08-03 20:00:00
82	8	53	8	2025-08-03 20:00:00
83	15	54	1	2025-09-09 14:00:00
84	8	54	5	2025-09-09 14:00:00
85	7	55	50	2025-10-17 02:00:00
86	20	56	12	2025-11-22 21:00:00
87	19	58	15	2025-04-27 08:00:00
88	20	58	10	2025-04-27 08:00:00
89	21	58	1	2025-04-27 08:00:00
90	20	60	12	2025-08-12 17:00:00
91	23	61	1	2025-09-18 21:00:00
92	8	61	6	2025-09-18 21:00:00
93	19	64	15	2025-03-05 08:00:00
94	20	64	10	2025-03-05 08:00:00
95	21	64	1	2025-03-05 08:00:00
96	19	69	20	2025-11-03 20:00:00
97	16	70	2	2025-12-10 12:00:00
98	8	70	4	2025-12-10 12:00:00
99	15	73	1	2025-07-10 07:00:00
100	8	73	10	2025-07-10 07:00:00
101	16	74	2	2025-08-30 14:00:00
102	8	74	4	2025-08-30 14:00:00
103	8	75	5	2025-10-07 01:00:00
104	17	75	2	2025-10-07 01:00:00
105	21	76	1	2025-11-12 13:00:00
106	19	76	10	2025-11-12 13:00:00
107	24	77	1	2025-12-20 02:00:00
108	14	77	4	2025-12-20 02:00:00
109	8	77	8	2025-12-20 02:00:00
110	15	79	1	2025-05-18 07:00:00
111	8	79	10	2025-05-18 07:00:00
112	24	80	2	2025-07-17 06:00:00
113	8	80	20	2025-07-17 06:00:00
114	15	82	1	2025-10-15 11:00:00
115	8	82	5	2025-10-15 11:00:00
116	20	84	12	2025-12-28 12:00:00
117	57	3	1	2025-01-22 11:10:00
118	29	3	12	2025-01-22 11:15:00
119	48	6	1	2025-02-18 14:40:00
120	50	6	3	2025-02-18 14:45:00
121	40	9	1	2025-03-27 10:05:00
122	53	9	1	2025-03-27 10:20:00
123	30	12	2	2025-04-30 09:30:00
124	56	12	1	2025-04-30 09:35:00
125	41	15	1	2025-06-01 15:00:00
126	52	15	2	2025-06-01 15:15:00
127	45	18	1	2025-07-08 13:10:00
128	55	18	1	2025-07-08 13:20:00
129	34	21	4	2025-08-10 16:05:00
130	35	21	1	2025-08-10 16:10:00
131	38	24	1	2025-09-13 12:00:00
132	36	24	1	2025-09-13 12:12:00
133	47	27	2	2025-10-14 08:40:00
134	46	27	1	2025-10-14 08:55:00
135	42	30	1	2025-11-09 17:10:00
136	54	30	1	2025-11-09 17:18:00
137	43	33	2	2025-11-28 10:50:00
138	57	33	1	2025-11-28 11:00:00
139	58	36	1	2025-12-12 09:20:00
140	60	36	1	2025-12-12 09:25:00
\.


--
-- TOC entry 5086 (class 0 OID 16975)
-- Dependencies: 248
-- Data for Name: ХРАНЕНИЕ_ШИН; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ХРАНЕНИЕ_ШИН" ("ид_записи", "ид_заказа", "количество_шин", "место_хранения") FROM stdin;
1	1	4	Склад-01-001
2	5	4	Склад-01-002
3	9	4	Склад-02-003
4	13	4	Склад-02-004
5	16	4	Склад-03-005
6	18	4	Склад-03-006
7	21	4	Склад-03-007
8	23	4	Склад-04-008
9	30	4	Склад-05-009
10	31	4	Склад-05-010
11	34	4	Склад-05-011
12	42	4	Склад-06-012
13	49	4	Склад-07-013
14	50	4	Склад-08-014
15	57	4	Склад-09-015
16	59	4	Склад-09-016
17	63	4	Склад-10-017
18	64	4	Склад-10-018
19	65	4	Склад-10-019
20	66	4	Склад-10-020
21	74	4	Склад-12-021
22	75	4	Склад-12-022
23	76	4	Склад-12-023
24	77	4	Склад-12-024
25	79	4	Склад-12-025
\.


--
-- TOC entry 5074 (class 0 OID 16882)
-- Dependencies: 236
-- Data for Name: ШИНОМОНТАЖ; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."ШИНОМОНТАЖ" ("ид_шиномонтажа", "ид_азс", "название", "статус", "телефон") FROM stdin;
1	1	Шиномонтаж Север 01	работает	+78200000001
2	2	Шиномонтаж Север 02	работает	+78200000002
5	5	Шиномонтаж Север 05	работает	+78200000005
6	6	Шиномонтаж Север 06	работает	+78200000006
7	7	Шиномонтаж Север 07	работает	+78200000007
8	8	Шиномонтаж Север 08	работает	+78200000008
9	9	Шиномонтаж Север 09	не_работает	+78200000009
10	10	Шиномонтаж Север 10	работает	+78200000010
11	11	Шиномонтаж Север 11	работает	+78200000011
12	12	Шиномонтаж Север 12	работает	+78200000012
3	3	Шиномонтаж Север 03	не_работает	+78200000003
4	4	Шиномонтаж Север 04	не_работает	+78200000004
\.


--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 217
-- Name: АЗС_ид_азс_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."АЗС_ид_азс_seq"', 12, true);


--
-- TOC entry 5099 (class 0 OID 0)
-- Dependencies: 239
-- Name: ВИДЫ_РАБОТ_ид_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ВИДЫ_РАБОТ_ид_seq"', 8, true);


--
-- TOC entry 5100 (class 0 OID 0)
-- Dependencies: 225
-- Name: ВЛОЖЕНИЯ_ид_вложения_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ВЛОЖЕНИЯ_ид_вложения_seq"', 184, true);


--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 243
-- Name: ЗАКАЗЫ_ид_заказа_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ЗАКАЗЫ_ид_заказа_seq"', 80, true);


--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 221
-- Name: ЗАЯВКИ_ид_заявки_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ЗАЯВКИ_ид_заявки_seq"', 84, true);


--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 223
-- Name: ИСТОРИЯ_СТАТУСОВ_ид_записи_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ИСТОРИЯ_СТАТУСОВ_ид_записи_seq"', 235, true);


--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 241
-- Name: КЛИЕНТЫ_ид_клиента_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."КЛИЕНТЫ_ид_клиента_seq"', 60, true);


--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 237
-- Name: ОБОРУДОВАНИЕ_ид_оборудования_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ОБОРУДОВАНИЕ_ид_оборудования_seq"', 60, true);


--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 251
-- Name: ПЛАТЕЖИ_СМЕНЫ_ид_платежа_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ПЛАТЕЖИ_СМЕНЫ_ид_платежа_seq"', 124, true);


--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 245
-- Name: ПОЗИЦИИ_ЗАКАЗА_ид_позиции_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ПОЗИЦИИ_ЗАКАЗА_ид_позиции_seq"', 179, true);


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 231
-- Name: ПОЗИЦИИ_ПОСТАВКИ_ид_позиции_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ПОЗИЦИИ_ПОСТАВКИ_ид_позиции_seq"', 184, true);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 229
-- Name: ПОСТАВКИ_ид_поставки_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ПОСТАВКИ_ид_поставки_seq"', 44, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 253
-- Name: ПРОГРАММЫ_МОЙКИ_ид_операции_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ПРОГРАММЫ_МОЙКИ_ид_операции_seq"', 272, true);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 227
-- Name: РАСХОДНИКИ_ид_расходника_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."РАСХОДНИКИ_ид_расходника_seq"', 60, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 249
-- Name: СМЕНА_АВТОМОЙКИ_ид_смены_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."СМЕНА_АВТОМОЙКИ_ид_смены_seq"', 48, true);


--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 219
-- Name: СОТРУДНИКИ_ид_сотрудника_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."СОТРУДНИКИ_ид_сотрудника_seq"', 84, true);


--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 233
-- Name: СПИСАНИЯ_ид_списания_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."СПИСАНИЯ_ид_списания_seq"', 140, true);


--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 247
-- Name: ХРАНЕНИЕ_ШИН_ид_записи_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ХРАНЕНИЕ_ШИН_ид_записи_seq"', 25, true);


--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 235
-- Name: ШИНОМОНТАЖ_ид_шиномонтажа_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."ШИНОМОНТАЖ_ид_шиномонтажа_seq"', 12, true);


--
-- TOC entry 4871 (class 2606 OID 16963)
-- Name: ПОЗИЦИИ_ЗАКАЗА uq_позиции_заказа; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ЗАКАЗА"
    ADD CONSTRAINT "uq_позиции_заказа" UNIQUE ("ид_заказа", "ид_вида_работы");


--
-- TOC entry 4842 (class 2606 OID 16852)
-- Name: ПОЗИЦИИ_ПОСТАВКИ uq_позиции_поставки; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ПОСТАВКИ"
    ADD CONSTRAINT "uq_позиции_поставки" UNIQUE ("ид_поставки", "ид_расходника");


--
-- TOC entry 4814 (class 2606 OID 16744)
-- Name: АЗС АЗС_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."АЗС"
    ADD CONSTRAINT "АЗС_pkey" PRIMARY KEY ("ид_азс");


--
-- TOC entry 4858 (class 2606 OID 16914)
-- Name: ВИДЫ_РАБОТ ВИДЫ_РАБОТ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ВИДЫ_РАБОТ"
    ADD CONSTRAINT "ВИДЫ_РАБОТ_pkey" PRIMARY KEY ("ид");


--
-- TOC entry 4860 (class 2606 OID 16916)
-- Name: ВИДЫ_РАБОТ ВИДЫ_РАБОТ_название_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ВИДЫ_РАБОТ"
    ADD CONSTRAINT "ВИДЫ_РАБОТ_название_key" UNIQUE ("название");


--
-- TOC entry 4831 (class 2606 OID 16806)
-- Name: ВЛОЖЕНИЯ ВЛОЖЕНИЯ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ВЛОЖЕНИЯ"
    ADD CONSTRAINT "ВЛОЖЕНИЯ_pkey" PRIMARY KEY ("ид_вложения");


--
-- TOC entry 4867 (class 2606 OID 16936)
-- Name: ЗАКАЗЫ ЗАКАЗЫ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАКАЗЫ"
    ADD CONSTRAINT "ЗАКАЗЫ_pkey" PRIMARY KEY ("ид_заказа");


--
-- TOC entry 4825 (class 2606 OID 16775)
-- Name: ЗАЯВКИ ЗАЯВКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАЯВКИ"
    ADD CONSTRAINT "ЗАЯВКИ_pkey" PRIMARY KEY ("ид_заявки");


--
-- TOC entry 4828 (class 2606 OID 16792)
-- Name: ИСТОРИЯ_СТАТУСОВ ИСТОРИЯ_СТАТУСОВ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ИСТОРИЯ_СТАТУСОВ"
    ADD CONSTRAINT "ИСТОРИЯ_СТАТУСОВ_pkey" PRIMARY KEY ("ид_записи");


--
-- TOC entry 4862 (class 2606 OID 16923)
-- Name: КЛИЕНТЫ КЛИЕНТЫ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."КЛИЕНТЫ"
    ADD CONSTRAINT "КЛИЕНТЫ_pkey" PRIMARY KEY ("ид_клиента");


--
-- TOC entry 4854 (class 2606 OID 16898)
-- Name: ОБОРУДОВАНИЕ ОБОРУДОВАНИЕ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ОБОРУДОВАНИЕ"
    ADD CONSTRAINT "ОБОРУДОВАНИЕ_pkey" PRIMARY KEY ("ид_оборудования");


--
-- TOC entry 4856 (class 2606 OID 16900)
-- Name: ОБОРУДОВАНИЕ ОБОРУДОВАНИЕ_серийный_номер_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ОБОРУДОВАНИЕ"
    ADD CONSTRAINT "ОБОРУДОВАНИЕ_серийный_номер_key" UNIQUE ("серийный_номер");


--
-- TOC entry 4884 (class 2606 OID 17013)
-- Name: ПЛАТЕЖИ_СМЕНЫ ПЛАТЕЖИ_СМЕНЫ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПЛАТЕЖИ_СМЕНЫ"
    ADD CONSTRAINT "ПЛАТЕЖИ_СМЕНЫ_pkey" PRIMARY KEY ("ид_платежа");


--
-- TOC entry 4873 (class 2606 OID 16961)
-- Name: ПОЗИЦИИ_ЗАКАЗА ПОЗИЦИИ_ЗАКАЗА_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ЗАКАЗА"
    ADD CONSTRAINT "ПОЗИЦИИ_ЗАКАЗА_pkey" PRIMARY KEY ("ид_позиции");


--
-- TOC entry 4844 (class 2606 OID 16850)
-- Name: ПОЗИЦИИ_ПОСТАВКИ ПОЗИЦИИ_ПОСТАВКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ПОСТАВКИ"
    ADD CONSTRAINT "ПОЗИЦИИ_ПОСТАВКИ_pkey" PRIMARY KEY ("ид_позиции");


--
-- TOC entry 4838 (class 2606 OID 16837)
-- Name: ПОСТАВКИ ПОСТАВКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОСТАВКИ"
    ADD CONSTRAINT "ПОСТАВКИ_pkey" PRIMARY KEY ("ид_поставки");


--
-- TOC entry 4887 (class 2606 OID 17026)
-- Name: ПРОГРАММЫ_МОЙКИ ПРОГРАММЫ_МОЙКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПРОГРАММЫ_МОЙКИ"
    ADD CONSTRAINT "ПРОГРАММЫ_МОЙКИ_pkey" PRIMARY KEY ("ид_операции");


--
-- TOC entry 4833 (class 2606 OID 16824)
-- Name: РАСХОДНИКИ РАСХОДНИКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."РАСХОДНИКИ"
    ADD CONSTRAINT "РАСХОДНИКИ_pkey" PRIMARY KEY ("ид_расходника");


--
-- TOC entry 4835 (class 2606 OID 16826)
-- Name: РАСХОДНИКИ РАСХОДНИКИ_наименование_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."РАСХОДНИКИ"
    ADD CONSTRAINT "РАСХОДНИКИ_наименование_key" UNIQUE ("наименование");


--
-- TOC entry 4881 (class 2606 OID 16995)
-- Name: СМЕНА_АВТОМОЙКИ СМЕНА_АВТОМОЙКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СМЕНА_АВТОМОЙКИ"
    ADD CONSTRAINT "СМЕНА_АВТОМОЙКИ_pkey" PRIMARY KEY ("ид_смены");


--
-- TOC entry 4817 (class 2606 OID 16753)
-- Name: СОТРУДНИКИ СОТРУДНИКИ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СОТРУДНИКИ"
    ADD CONSTRAINT "СОТРУДНИКИ_pkey" PRIMARY KEY ("ид_сотрудника");


--
-- TOC entry 4819 (class 2606 OID 16755)
-- Name: СОТРУДНИКИ СОТРУДНИКИ_ид_телеграм_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СОТРУДНИКИ"
    ADD CONSTRAINT "СОТРУДНИКИ_ид_телеграм_key" UNIQUE ("ид_телеграм");


--
-- TOC entry 4821 (class 2606 OID 16757)
-- Name: СОТРУДНИКИ СОТРУДНИКИ_телефон_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СОТРУДНИКИ"
    ADD CONSTRAINT "СОТРУДНИКИ_телефон_key" UNIQUE ("телефон");


--
-- TOC entry 4848 (class 2606 OID 16870)
-- Name: СПИСАНИЯ СПИСАНИЯ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СПИСАНИЯ"
    ADD CONSTRAINT "СПИСАНИЯ_pkey" PRIMARY KEY ("ид_списания");


--
-- TOC entry 4875 (class 2606 OID 16980)
-- Name: ХРАНЕНИЕ_ШИН ХРАНЕНИЕ_ШИН_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ХРАНЕНИЕ_ШИН"
    ADD CONSTRAINT "ХРАНЕНИЕ_ШИН_pkey" PRIMARY KEY ("ид_записи");


--
-- TOC entry 4877 (class 2606 OID 16982)
-- Name: ХРАНЕНИЕ_ШИН ХРАНЕНИЕ_ШИН_ид_заказа_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ХРАНЕНИЕ_ШИН"
    ADD CONSTRAINT "ХРАНЕНИЕ_ШИН_ид_заказа_key" UNIQUE ("ид_заказа");


--
-- TOC entry 4851 (class 2606 OID 16886)
-- Name: ШИНОМОНТАЖ ШИНОМОНТАЖ_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ШИНОМОНТАЖ"
    ADD CONSTRAINT "ШИНОМОНТАЖ_pkey" PRIMARY KEY ("ид_шиномонтажа");


--
-- TOC entry 4829 (class 1259 OID 17036)
-- Name: idx_вложения_ид_заявки; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_вложения_ид_заявки" ON public."ВЛОЖЕНИЯ" USING btree ("ид_заявки");


--
-- TOC entry 4863 (class 1259 OID 17045)
-- Name: idx_заказы_ид_исполнителя; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_заказы_ид_исполнителя" ON public."ЗАКАЗЫ" USING btree ("ид_исполнителя");


--
-- TOC entry 4864 (class 1259 OID 17046)
-- Name: idx_заказы_ид_клиента; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_заказы_ид_клиента" ON public."ЗАКАЗЫ" USING btree ("ид_клиента");


--
-- TOC entry 4865 (class 1259 OID 17044)
-- Name: idx_заказы_ид_шиномонтажа; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_заказы_ид_шиномонтажа" ON public."ЗАКАЗЫ" USING btree ("ид_шиномонтажа");


--
-- TOC entry 4822 (class 1259 OID 17033)
-- Name: idx_заявки_ид_заявителя; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_заявки_ид_заявителя" ON public."ЗАЯВКИ" USING btree ("ид_заявителя");


--
-- TOC entry 4823 (class 1259 OID 17034)
-- Name: idx_заявки_ид_исполнителя; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_заявки_ид_исполнителя" ON public."ЗАЯВКИ" USING btree ("ид_исполнителя");


--
-- TOC entry 4826 (class 1259 OID 17035)
-- Name: idx_история_статусов_ид_заявки; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_история_статусов_ид_заявки" ON public."ИСТОРИЯ_СТАТУСОВ" USING btree ("ид_заявки");


--
-- TOC entry 4852 (class 1259 OID 17043)
-- Name: idx_оборудование_ид_шиномонтажа; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_оборудование_ид_шиномонтажа" ON public."ОБОРУДОВАНИЕ" USING btree ("ид_шиномонтажа");


--
-- TOC entry 4882 (class 1259 OID 17051)
-- Name: idx_платежи_смены_ид_смены; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_платежи_смены_ид_смены" ON public."ПЛАТЕЖИ_СМЕНЫ" USING btree ("ид_смены");


--
-- TOC entry 4868 (class 1259 OID 17048)
-- Name: idx_позиции_заказа_ид_вида_работы; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_позиции_заказа_ид_вида_работы" ON public."ПОЗИЦИИ_ЗАКАЗА" USING btree ("ид_вида_работы");


--
-- TOC entry 4869 (class 1259 OID 17047)
-- Name: idx_позиции_заказа_ид_заказа; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_позиции_заказа_ид_заказа" ON public."ПОЗИЦИИ_ЗАКАЗА" USING btree ("ид_заказа");


--
-- TOC entry 4839 (class 1259 OID 17038)
-- Name: idx_позиции_поставки_ид_поставки; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_позиции_поставки_ид_поставки" ON public."ПОЗИЦИИ_ПОСТАВКИ" USING btree ("ид_поставки");


--
-- TOC entry 4840 (class 1259 OID 17039)
-- Name: idx_позиции_поставки_ид_расходника; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_позиции_поставки_ид_расходника" ON public."ПОЗИЦИИ_ПОСТАВКИ" USING btree ("ид_расходника");


--
-- TOC entry 4836 (class 1259 OID 17037)
-- Name: idx_поставки_ид_сотрудника; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_поставки_ид_сотрудника" ON public."ПОСТАВКИ" USING btree ("ид_сотрудника");


--
-- TOC entry 4885 (class 1259 OID 17052)
-- Name: idx_программы_мойки_ид_смены; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_программы_мойки_ид_смены" ON public."ПРОГРАММЫ_МОЙКИ" USING btree ("ид_смены");


--
-- TOC entry 4878 (class 1259 OID 17049)
-- Name: idx_смена_автомойки_ид_азс; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_смена_автомойки_ид_азс" ON public."СМЕНА_АВТОМОЙКИ" USING btree ("ид_азс");


--
-- TOC entry 4879 (class 1259 OID 17050)
-- Name: idx_смена_автомойки_ид_сотрудника; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_смена_автомойки_ид_сотрудника" ON public."СМЕНА_АВТОМОЙКИ" USING btree ("ид_сотрудника");


--
-- TOC entry 4815 (class 1259 OID 17032)
-- Name: idx_сотрудники_ид_азс; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_сотрудники_ид_азс" ON public."СОТРУДНИКИ" USING btree ("ид_азс");


--
-- TOC entry 4845 (class 1259 OID 17041)
-- Name: idx_списания_ид_заявки; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_списания_ид_заявки" ON public."СПИСАНИЯ" USING btree ("ид_заявки");


--
-- TOC entry 4846 (class 1259 OID 17040)
-- Name: idx_списания_ид_расходника; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_списания_ид_расходника" ON public."СПИСАНИЯ" USING btree ("ид_расходника");


--
-- TOC entry 4849 (class 1259 OID 17042)
-- Name: idx_шиномонтаж_ид_азс; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "idx_шиномонтаж_ид_азс" ON public."ШИНОМОНТАЖ" USING btree ("ид_азс");


--
-- TOC entry 4892 (class 2606 OID 16807)
-- Name: ВЛОЖЕНИЯ fk_вложения_заявки; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ВЛОЖЕНИЯ"
    ADD CONSTRAINT "fk_вложения_заявки" FOREIGN KEY ("ид_заявки") REFERENCES public."ЗАЯВКИ"("ид_заявки") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4900 (class 2606 OID 16942)
-- Name: ЗАКАЗЫ fk_заказы_исполнитель; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАКАЗЫ"
    ADD CONSTRAINT "fk_заказы_исполнитель" FOREIGN KEY ("ид_исполнителя") REFERENCES public."СОТРУДНИКИ"("ид_сотрудника") ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 4901 (class 2606 OID 16947)
-- Name: ЗАКАЗЫ fk_заказы_клиенты; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАКАЗЫ"
    ADD CONSTRAINT "fk_заказы_клиенты" FOREIGN KEY ("ид_клиента") REFERENCES public."КЛИЕНТЫ"("ид_клиента") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4902 (class 2606 OID 16937)
-- Name: ЗАКАЗЫ fk_заказы_шиномонтаж; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАКАЗЫ"
    ADD CONSTRAINT "fk_заказы_шиномонтаж" FOREIGN KEY ("ид_шиномонтажа") REFERENCES public."ШИНОМОНТАЖ"("ид_шиномонтажа") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4889 (class 2606 OID 16776)
-- Name: ЗАЯВКИ fk_заявки_заявитель; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАЯВКИ"
    ADD CONSTRAINT "fk_заявки_заявитель" FOREIGN KEY ("ид_заявителя") REFERENCES public."СОТРУДНИКИ"("ид_сотрудника") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4890 (class 2606 OID 16781)
-- Name: ЗАЯВКИ fk_заявки_исполнитель; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ЗАЯВКИ"
    ADD CONSTRAINT "fk_заявки_исполнитель" FOREIGN KEY ("ид_исполнителя") REFERENCES public."СОТРУДНИКИ"("ид_сотрудника") ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 4891 (class 2606 OID 16793)
-- Name: ИСТОРИЯ_СТАТУСОВ fk_история_заявки; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ИСТОРИЯ_СТАТУСОВ"
    ADD CONSTRAINT "fk_история_заявки" FOREIGN KEY ("ид_заявки") REFERENCES public."ЗАЯВКИ"("ид_заявки") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4899 (class 2606 OID 16901)
-- Name: ОБОРУДОВАНИЕ fk_оборудование_шиномонтаж; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ОБОРУДОВАНИЕ"
    ADD CONSTRAINT "fk_оборудование_шиномонтаж" FOREIGN KEY ("ид_шиномонтажа") REFERENCES public."ШИНОМОНТАЖ"("ид_шиномонтажа") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4908 (class 2606 OID 17014)
-- Name: ПЛАТЕЖИ_СМЕНЫ fk_платежи_смены_смена; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПЛАТЕЖИ_СМЕНЫ"
    ADD CONSTRAINT "fk_платежи_смены_смена" FOREIGN KEY ("ид_смены") REFERENCES public."СМЕНА_АВТОМОЙКИ"("ид_смены") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4903 (class 2606 OID 16969)
-- Name: ПОЗИЦИИ_ЗАКАЗА fk_позиции_заказа_вид_работы; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ЗАКАЗА"
    ADD CONSTRAINT "fk_позиции_заказа_вид_работы" FOREIGN KEY ("ид_вида_работы") REFERENCES public."ВИДЫ_РАБОТ"("ид") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4904 (class 2606 OID 16964)
-- Name: ПОЗИЦИИ_ЗАКАЗА fk_позиции_заказа_заказ; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ЗАКАЗА"
    ADD CONSTRAINT "fk_позиции_заказа_заказ" FOREIGN KEY ("ид_заказа") REFERENCES public."ЗАКАЗЫ"("ид_заказа") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4894 (class 2606 OID 16853)
-- Name: ПОЗИЦИИ_ПОСТАВКИ fk_позиции_поставки_поставка; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ПОСТАВКИ"
    ADD CONSTRAINT "fk_позиции_поставки_поставка" FOREIGN KEY ("ид_поставки") REFERENCES public."ПОСТАВКИ"("ид_поставки") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4895 (class 2606 OID 16858)
-- Name: ПОЗИЦИИ_ПОСТАВКИ fk_позиции_поставки_расходник; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОЗИЦИИ_ПОСТАВКИ"
    ADD CONSTRAINT "fk_позиции_поставки_расходник" FOREIGN KEY ("ид_расходника") REFERENCES public."РАСХОДНИКИ"("ид_расходника") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4893 (class 2606 OID 16838)
-- Name: ПОСТАВКИ fk_поставки_сотрудники; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПОСТАВКИ"
    ADD CONSTRAINT "fk_поставки_сотрудники" FOREIGN KEY ("ид_сотрудника") REFERENCES public."СОТРУДНИКИ"("ид_сотрудника") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4909 (class 2606 OID 17027)
-- Name: ПРОГРАММЫ_МОЙКИ fk_программы_мойки_смена; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ПРОГРАММЫ_МОЙКИ"
    ADD CONSTRAINT "fk_программы_мойки_смена" FOREIGN KEY ("ид_смены") REFERENCES public."СМЕНА_АВТОМОЙКИ"("ид_смены") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4906 (class 2606 OID 16996)
-- Name: СМЕНА_АВТОМОЙКИ fk_смена_автомойки_азс; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СМЕНА_АВТОМОЙКИ"
    ADD CONSTRAINT "fk_смена_автомойки_азс" FOREIGN KEY ("ид_азс") REFERENCES public."АЗС"("ид_азс") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4907 (class 2606 OID 17001)
-- Name: СМЕНА_АВТОМОЙКИ fk_смена_автомойки_сотрудник; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СМЕНА_АВТОМОЙКИ"
    ADD CONSTRAINT "fk_смена_автомойки_сотрудник" FOREIGN KEY ("ид_сотрудника") REFERENCES public."СОТРУДНИКИ"("ид_сотрудника") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4888 (class 2606 OID 16758)
-- Name: СОТРУДНИКИ fk_сотрудники_азс; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СОТРУДНИКИ"
    ADD CONSTRAINT "fk_сотрудники_азс" FOREIGN KEY ("ид_азс") REFERENCES public."АЗС"("ид_азс") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4896 (class 2606 OID 16876)
-- Name: СПИСАНИЯ fk_списания_заявки; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СПИСАНИЯ"
    ADD CONSTRAINT "fk_списания_заявки" FOREIGN KEY ("ид_заявки") REFERENCES public."ЗАЯВКИ"("ид_заявки") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4897 (class 2606 OID 16871)
-- Name: СПИСАНИЯ fk_списания_расходники; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."СПИСАНИЯ"
    ADD CONSTRAINT "fk_списания_расходники" FOREIGN KEY ("ид_расходника") REFERENCES public."РАСХОДНИКИ"("ид_расходника") ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4905 (class 2606 OID 16983)
-- Name: ХРАНЕНИЕ_ШИН fk_хранение_шин_заказ; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ХРАНЕНИЕ_ШИН"
    ADD CONSTRAINT "fk_хранение_шин_заказ" FOREIGN KEY ("ид_заказа") REFERENCES public."ЗАКАЗЫ"("ид_заказа") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4898 (class 2606 OID 16887)
-- Name: ШИНОМОНТАЖ fk_шиномонтаж_азс; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."ШИНОМОНТАЖ"
    ADD CONSTRAINT "fk_шиномонтаж_азс" FOREIGN KEY ("ид_азс") REFERENCES public."АЗС"("ид_азс") ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2026-04-23 22:53:04

--
-- PostgreSQL database dump complete
--

\unrestrict kWmoek0VMhUWeOfzmeRKAKefrL0qYaweVvcbj2juikYD3cvKVJ268aFcuKCq1I6

