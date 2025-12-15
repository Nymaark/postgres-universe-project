--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_big boolean,
    description text,
    size numeric(4,1)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_big boolean,
    description text,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: olivia; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.olivia (
    olivia_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_big boolean,
    description text,
    alder integer,
    "hår" integer
);


ALTER TABLE public.olivia OWNER TO freecodecamp;

--
-- Name: olivia_olivia_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.olivia_olivia_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.olivia_olivia_id_seq OWNER TO freecodecamp;

--
-- Name: olivia_olivia_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.olivia_olivia_id_seq OWNED BY public.olivia.olivia_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_big boolean,
    description text,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_big boolean,
    description text,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: olivia olivia_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.olivia ALTER COLUMN olivia_id SET DEFAULT nextval('public.olivia_olivia_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Mælkevejen', true, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', true, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Flere seje navne', true, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Din mor', true, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Alpha', true, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Delta', true, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'månen', NULL, NULL, 1);
INSERT INTO public.moon VALUES (22, 'sldkdf', NULL, NULL, 2);
INSERT INTO public.moon VALUES (23, 'zeus', NULL, NULL, 3);
INSERT INTO public.moon VALUES (24, 'og kartofler', NULL, NULL, 1);
INSERT INTO public.moon VALUES (25, '1månen', NULL, NULL, 1);
INSERT INTO public.moon VALUES (26, 'sldkdf3', NULL, NULL, 2);
INSERT INTO public.moon VALUES (27, 'zeus2', NULL, NULL, 3);
INSERT INTO public.moon VALUES (28, 'og1 kartofler', NULL, NULL, 1);
INSERT INTO public.moon VALUES (29, 'gmånen', NULL, NULL, 1);
INSERT INTO public.moon VALUES (30, 'sldkdfhgh', NULL, NULL, 2);
INSERT INTO public.moon VALUES (31, 'zeussfdf', NULL, NULL, 3);
INSERT INTO public.moon VALUES (32, 'ogdfdf kartofler', NULL, NULL, 2);
INSERT INTO public.moon VALUES (33, 'månendfgdfg', NULL, NULL, 1);
INSERT INTO public.moon VALUES (34, 'sldkdfdfgdfgdfgd', NULL, NULL, 2);
INSERT INTO public.moon VALUES (35, 'zeusdfassdfghd', NULL, NULL, 3);
INSERT INTO public.moon VALUES (36, 'ogfsgdfgvbc kartofler', NULL, NULL, 2);
INSERT INTO public.moon VALUES (37, 'månendfgsdfg', NULL, NULL, 1);
INSERT INTO public.moon VALUES (38, 'sldkdfsdfnbn', NULL, NULL, 2);
INSERT INTO public.moon VALUES (39, 'zeussagerter', NULL, NULL, 3);
INSERT INTO public.moon VALUES (40, 'oggdhtgjuju kartofler', NULL, NULL, 3);


--
-- Data for Name: olivia; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.olivia VALUES (1, 'sdfsdfs', NULL, NULL, NULL, NULL);
INSERT INTO public.olivia VALUES (2, 'sdfsdfgdfgdfs', NULL, NULL, NULL, NULL);
INSERT INTO public.olivia VALUES (3, 'sdfsdffgdfs', NULL, NULL, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'jorden', NULL, NULL, 7);
INSERT INTO public.planet VALUES (2, 'mars', NULL, NULL, 9);
INSERT INTO public.planet VALUES (3, 'merkur', NULL, NULL, 10);
INSERT INTO public.planet VALUES (13, 'dvenus', NULL, NULL, 11);
INSERT INTO public.planet VALUES (14, 'jupiterd', NULL, NULL, 12);
INSERT INTO public.planet VALUES (15, 'saturnd', NULL, NULL, 13);
INSERT INTO public.planet VALUES (16, 'venusd', NULL, NULL, 11);
INSERT INTO public.planet VALUES (17, 'djupiter', NULL, NULL, 12);
INSERT INTO public.planet VALUES (18, 'saturnf', NULL, NULL, 13);
INSERT INTO public.planet VALUES (19, 'venusg', NULL, NULL, 11);
INSERT INTO public.planet VALUES (20, 'jupiterh', NULL, NULL, 12);
INSERT INTO public.planet VALUES (21, 'saturnb', NULL, NULL, 13);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'Jeg er sej', true, NULL, 1);
INSERT INTO public.star VALUES (9, 'Sol', true, NULL, 2);
INSERT INTO public.star VALUES (10, 'Soleima', true, NULL, 3);
INSERT INTO public.star VALUES (11, 'Dette', true, NULL, 4);
INSERT INTO public.star VALUES (12, 'Dette bette', true, NULL, 5);
INSERT INTO public.star VALUES (13, 'Fette', true, NULL, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: olivia_olivia_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.olivia_olivia_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 21, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 13, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: olivia olivia_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.olivia
    ADD CONSTRAINT olivia_name_key UNIQUE (name);


--
-- Name: olivia olivia_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.olivia
    ADD CONSTRAINT olivia_pkey PRIMARY KEY (olivia_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

