--
-- PostgreSQL database dump
--

\restrict WWiXJXbNtwi0c3Xgg1zWhb79hbqjcZGNs5XcHlRAQyvf5v28x1X2lCMzOnl6s2s

-- Dumped from database version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)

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
-- Name: agenda_cronograma; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agenda_cronograma (
    id integer NOT NULL,
    fecha date DEFAULT CURRENT_DATE,
    hora_inicio time without time zone NOT NULL,
    hora_fin time without time zone NOT NULL,
    actividad character varying(255) NOT NULL,
    tipo character varying(50) DEFAULT 'Personal'::character varying,
    completado boolean DEFAULT false,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: agenda_cronograma_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.agenda_cronograma_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agenda_cronograma_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.agenda_cronograma_id_seq OWNED BY public.agenda_cronograma.id;


--
-- Name: agenda_tarea_avances; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agenda_tarea_avances (
    id integer NOT NULL,
    tarea_id integer,
    nota text NOT NULL,
    fecha date DEFAULT CURRENT_DATE,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    hora_inicio time without time zone DEFAULT '08:00:00'::time without time zone,
    hora_fin time without time zone DEFAULT '09:00:00'::time without time zone,
    minutos_invertidos integer DEFAULT 60
);


--
-- Name: agenda_tarea_avances_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.agenda_tarea_avances_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agenda_tarea_avances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.agenda_tarea_avances_id_seq OWNED BY public.agenda_tarea_avances.id;


--
-- Name: agenda_tareas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agenda_tareas (
    id integer NOT NULL,
    titulo character varying(255) NOT NULL,
    descripcion text,
    modulo character varying(100) DEFAULT 'General'::character varying,
    tecnologia character varying(50) DEFAULT 'General'::character varying,
    estado character varying(30) DEFAULT 'pendiente'::character varying,
    prioridad character varying(20) DEFAULT 'media'::character varying,
    fecha_programada timestamp without time zone DEFAULT CURRENT_DATE,
    origen character varying(20) DEFAULT 'web'::character varying,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    fecha_limite timestamp without time zone
);


--
-- Name: agenda_tareas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.agenda_tareas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agenda_tareas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.agenda_tareas_id_seq OWNED BY public.agenda_tareas.id;


--
-- Name: agenda_usuarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agenda_usuarios (
    id integer NOT NULL,
    usuario character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    nombre character varying(100) NOT NULL,
    estado smallint DEFAULT 1,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: agenda_usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.agenda_usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: agenda_usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.agenda_usuarios_id_seq OWNED BY public.agenda_usuarios.id;


--
-- Name: agenda_cronograma id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_cronograma ALTER COLUMN id SET DEFAULT nextval('public.agenda_cronograma_id_seq'::regclass);


--
-- Name: agenda_tarea_avances id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_tarea_avances ALTER COLUMN id SET DEFAULT nextval('public.agenda_tarea_avances_id_seq'::regclass);


--
-- Name: agenda_tareas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_tareas ALTER COLUMN id SET DEFAULT nextval('public.agenda_tareas_id_seq'::regclass);


--
-- Name: agenda_usuarios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_usuarios ALTER COLUMN id SET DEFAULT nextval('public.agenda_usuarios_id_seq'::regclass);


--
-- Name: agenda_cronograma agenda_cronograma_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_cronograma
    ADD CONSTRAINT agenda_cronograma_pkey PRIMARY KEY (id);


--
-- Name: agenda_tarea_avances agenda_tarea_avances_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_tarea_avances
    ADD CONSTRAINT agenda_tarea_avances_pkey PRIMARY KEY (id);


--
-- Name: agenda_tareas agenda_tareas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_tareas
    ADD CONSTRAINT agenda_tareas_pkey PRIMARY KEY (id);


--
-- Name: agenda_usuarios agenda_usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_usuarios
    ADD CONSTRAINT agenda_usuarios_pkey PRIMARY KEY (id);


--
-- Name: agenda_usuarios agenda_usuarios_usuario_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_usuarios
    ADD CONSTRAINT agenda_usuarios_usuario_key UNIQUE (usuario);


--
-- Name: agenda_tarea_avances agenda_tarea_avances_tarea_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agenda_tarea_avances
    ADD CONSTRAINT agenda_tarea_avances_tarea_id_fkey FOREIGN KEY (tarea_id) REFERENCES public.agenda_tareas(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict WWiXJXbNtwi0c3Xgg1zWhb79hbqjcZGNs5XcHlRAQyvf5v28x1X2lCMzOnl6s2s

