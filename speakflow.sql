--
-- PostgreSQL database dump
--

\restrict ZKwyExf7nSvtB2TC8LCezOVdTbBnal8ld2aaVdTht2VzqcLs9g1QQig7XTGrbXq

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-02-09 14:03:46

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 24658)
-- Name: game_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.game_sessions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    game_type character varying NOT NULL,
    category character varying NOT NULL,
    current_part integer,
    current_index integer,
    score integer NOT NULL,
    total_questions integer NOT NULL,
    questions json NOT NULL,
    answers json,
    status character varying,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.game_sessions OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24657)
-- Name: game_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.game_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.game_sessions_id_seq OWNER TO postgres;

--
-- TOC entry 5066 (class 0 OID 0)
-- Dependencies: 221
-- Name: game_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.game_sessions_id_seq OWNED BY public.game_sessions.id;


--
-- TOC entry 226 (class 1259 OID 24697)
-- Name: speaking_dialogue_progress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.speaking_dialogue_progress (
    id integer NOT NULL,
    user_id integer NOT NULL,
    lesson_id integer NOT NULL,
    dialogue_id integer NOT NULL,
    score integer,
    audio_url character varying
);


ALTER TABLE public.speaking_dialogue_progress OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24696)
-- Name: speaking_dialogue_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.speaking_dialogue_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.speaking_dialogue_progress_id_seq OWNER TO postgres;

--
-- TOC entry 5067 (class 0 OID 0)
-- Dependencies: 225
-- Name: speaking_dialogue_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.speaking_dialogue_progress_id_seq OWNED BY public.speaking_dialogue_progress.id;


--
-- TOC entry 224 (class 1259 OID 24678)
-- Name: speaking_lesson_progress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.speaking_lesson_progress (
    id integer NOT NULL,
    user_id integer NOT NULL,
    lesson_id integer NOT NULL,
    is_completed boolean NOT NULL,
    is_locked boolean NOT NULL,
    progress_percent double precision NOT NULL
);


ALTER TABLE public.speaking_lesson_progress OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 24677)
-- Name: speaking_lesson_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.speaking_lesson_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.speaking_lesson_progress_id_seq OWNER TO postgres;

--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 223
-- Name: speaking_lesson_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.speaking_lesson_progress_id_seq OWNED BY public.speaking_lesson_progress.id;


--
-- TOC entry 228 (class 1259 OID 24716)
-- Name: user_activities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_activities (
    id integer NOT NULL,
    user_id integer NOT NULL,
    activity_date date NOT NULL,
    xp_earned integer NOT NULL
);


ALTER TABLE public.user_activities OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24715)
-- Name: user_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_activities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_activities_id_seq OWNER TO postgres;

--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 227
-- Name: user_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_activities_id_seq OWNED BY public.user_activities.id;


--
-- TOC entry 220 (class 1259 OID 24638)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying NOT NULL,
    email character varying NOT NULL,
    hashed_password character varying NOT NULL,
    full_name character varying,
    phone_number character varying,
    total_xp integer NOT NULL,
    current_streak integer NOT NULL,
    last_active_date date,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_login timestamp with time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24637)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5070 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4878 (class 2604 OID 24661)
-- Name: game_sessions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.game_sessions ALTER COLUMN id SET DEFAULT nextval('public.game_sessions_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 24700)
-- Name: speaking_dialogue_progress id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.speaking_dialogue_progress ALTER COLUMN id SET DEFAULT nextval('public.speaking_dialogue_progress_id_seq'::regclass);


--
-- TOC entry 4880 (class 2604 OID 24681)
-- Name: speaking_lesson_progress id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.speaking_lesson_progress ALTER COLUMN id SET DEFAULT nextval('public.speaking_lesson_progress_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 24719)
-- Name: user_activities id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities ALTER COLUMN id SET DEFAULT nextval('public.user_activities_id_seq'::regclass);


--
-- TOC entry 4876 (class 2604 OID 24641)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5054 (class 0 OID 24658)
-- Dependencies: 222
-- Data for Name: game_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.game_sessions (id, user_id, game_type, category, current_part, current_index, score, total_questions, questions, answers, status, created_at) FROM stdin;
\.


--
-- TOC entry 5058 (class 0 OID 24697)
-- Dependencies: 226
-- Data for Name: speaking_dialogue_progress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.speaking_dialogue_progress (id, user_id, lesson_id, dialogue_id, score, audio_url) FROM stdin;
1	1	1	101	94	\N
2	1	1	102	96	\N
3	1	1	103	96	\N
\.


--
-- TOC entry 5056 (class 0 OID 24678)
-- Dependencies: 224
-- Data for Name: speaking_lesson_progress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.speaking_lesson_progress (id, user_id, lesson_id, is_completed, is_locked, progress_percent) FROM stdin;
1	1	1	t	f	100
2	1	2	f	f	0
\.


--
-- TOC entry 5060 (class 0 OID 24716)
-- Dependencies: 228
-- Data for Name: user_activities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_activities (id, user_id, activity_date, xp_earned) FROM stdin;
1	1	2025-12-30	20
2	2	2025-12-30	170
3	1	2026-01-03	122
4	1	2026-01-07	248
\.


--
-- TOC entry 5052 (class 0 OID 24638)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, hashed_password, full_name, phone_number, total_xp, current_streak, last_active_date, created_at, last_login) FROM stdin;
2	Eswar	saimaniesward@gmail.com	$argon2id$v=19$m=65536,t=3,p=4$6x1jDEFoLcW4t3audY7x/g$FkyKI7noQ0XHht4kmM+yxlauqxJ+J3Xm9/5gK+yN2+s	\N	\N	170	1	2025-12-30	2025-12-30 20:15:13.602452+05:30	\N
1	T. Rohith	thimmisettyrohith@gmail.com	$argon2id$v=19$m=65536,t=3,p=4$JqRUyrm3Vur9n7MWwngPAQ$ZsZnvnTBYKW4OXP6+3KGB9ze1Pbt4/J0GQc4RWh2YXI			390	1	2026-01-07	2025-12-30 19:52:52.165658+05:30	\N
\.


--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 221
-- Name: game_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.game_sessions_id_seq', 1, false);


--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 225
-- Name: speaking_dialogue_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.speaking_dialogue_progress_id_seq', 3, true);


--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 223
-- Name: speaking_lesson_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.speaking_lesson_progress_id_seq', 2, true);


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 227
-- Name: user_activities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_activities_id_seq', 4, true);


--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- TOC entry 4889 (class 2606 OID 24674)
-- Name: game_sessions game_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.game_sessions
    ADD CONSTRAINT game_sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4897 (class 2606 OID 24708)
-- Name: speaking_dialogue_progress speaking_dialogue_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.speaking_dialogue_progress
    ADD CONSTRAINT speaking_dialogue_progress_pkey PRIMARY KEY (id);


--
-- TOC entry 4894 (class 2606 OID 24689)
-- Name: speaking_lesson_progress speaking_lesson_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.speaking_lesson_progress
    ADD CONSTRAINT speaking_lesson_progress_pkey PRIMARY KEY (id);


--
-- TOC entry 4900 (class 2606 OID 24725)
-- Name: user_activities user_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_pkey PRIMARY KEY (id);


--
-- TOC entry 4887 (class 2606 OID 24653)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4890 (class 1259 OID 24676)
-- Name: ix_game_sessions_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_game_sessions_id ON public.game_sessions USING btree (id);


--
-- TOC entry 4891 (class 1259 OID 24675)
-- Name: ix_game_sessions_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_game_sessions_user_id ON public.game_sessions USING btree (user_id);


--
-- TOC entry 4895 (class 1259 OID 24714)
-- Name: ix_speaking_dialogue_progress_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_speaking_dialogue_progress_id ON public.speaking_dialogue_progress USING btree (id);


--
-- TOC entry 4892 (class 1259 OID 24695)
-- Name: ix_speaking_lesson_progress_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_speaking_lesson_progress_id ON public.speaking_lesson_progress USING btree (id);


--
-- TOC entry 4898 (class 1259 OID 24731)
-- Name: ix_user_activities_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_user_activities_id ON public.user_activities USING btree (id);


--
-- TOC entry 4883 (class 1259 OID 24654)
-- Name: ix_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_users_email ON public.users USING btree (email);


--
-- TOC entry 4884 (class 1259 OID 24655)
-- Name: ix_users_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_id ON public.users USING btree (id);


--
-- TOC entry 4885 (class 1259 OID 24656)
-- Name: ix_users_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_users_username ON public.users USING btree (username);


--
-- TOC entry 4902 (class 2606 OID 24709)
-- Name: speaking_dialogue_progress speaking_dialogue_progress_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.speaking_dialogue_progress
    ADD CONSTRAINT speaking_dialogue_progress_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4901 (class 2606 OID 24690)
-- Name: speaking_lesson_progress speaking_lesson_progress_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.speaking_lesson_progress
    ADD CONSTRAINT speaking_lesson_progress_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4903 (class 2606 OID 24726)
-- Name: user_activities user_activities_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


-- Completed on 2026-02-09 14:03:47

--
-- PostgreSQL database dump complete
--

\unrestrict ZKwyExf7nSvtB2TC8LCezOVdTbBnal8ld2aaVdTht2VzqcLs9g1QQig7XTGrbXq

