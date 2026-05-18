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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(30) NOT NULL,
    num_stars integer
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constelaciones_constelaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constelaciones_constelaciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constelaciones_constelaciones_id_seq OWNER TO freecodecamp;

--
-- Name: constelaciones_constelaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constelaciones_constelaciones_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_morfologia character varying(30),
    description text,
    age_in_million_years integer,
    has_bar_structure boolean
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
    name character varying(30),
    planet_id integer,
    diameter_in_km integer NOT NULL,
    year_of_discover integer NOT NULL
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    num_moons integer,
    diameter_in_km numeric(7,1),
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
    is_binary boolean,
    galaxy_id integer,
    constellation_id integer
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constelaciones_constelaciones_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 8);
INSERT INTO public.constellation VALUES (2, 'Andromeda', 16);
INSERT INTO public.constellation VALUES (3, 'Virgo', 15);
INSERT INTO public.constellation VALUES (4, 'Canes Venatici', 2);
INSERT INTO public.constellation VALUES (5, 'Triangulum', 3);
INSERT INTO public.constellation VALUES (6, 'Dorado', 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 'Espiral barrida', 'Galaxia espiral barrada que contiene al Sistema Solar, miles de millones de estrellas y enormes nubes de gas y polvo', 13600, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Espiral', 'Galaxia espiral gigante ubicad a unos 2,5 millones de años luz, considerada la vecina mas importante de la via lactea.', 10000, true);
INSERT INTO public.galaxy VALUES (6, 'La gran nube de Magallanes', 'Irregular', 'Galaxia irregular y satelite de la Via Lactea, visible desde el hemisferio sur y famosa por sus intensas zonas de estrellas jovenes.', 13000, true);
INSERT INTO public.galaxy VALUES (3, 'La galaxia de sombrero', 'Espiral', 'Galaxia brillante con un enorme nucleo central y con una franja oscura de polvo que le da apariencia de sombrero.', 13000, true);
INSERT INTO public.galaxy VALUES (4, 'La galaxia del Remolino', 'Espiral de cara', 'Galaxia espiral muy conocida por sus brazos definidos y por interactuar gravitatoriamente con otra galaxuia cercana.', 400, true);
INSERT INTO public.galaxy VALUES (5, 'La galaxia del Triangulo', 'Espiral', 'Galaxia espiral del Grupo Local, mas pequela que Andromeda y la Via Lactea, rica en regiones de formacion estelar.', 12000, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 1, 1990);
INSERT INTO public.moon VALUES (2, 'Fobos', 4, 2, 1991);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 3, 1992);
INSERT INTO public.moon VALUES (4, 'Io', 5, 4, 1993);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 5, 1994);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 5, 6, 1995);
INSERT INTO public.moon VALUES (7, 'Calisto', 5, 7, 1996);
INSERT INTO public.moon VALUES (8, 'Amaltea', 5, 8, 1997);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 9, 1998);
INSERT INTO public.moon VALUES (10, 'Encelado', 6, 10, 1999);
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 11, 2000);
INSERT INTO public.moon VALUES (12, 'Rea', 6, 12, 2001);
INSERT INTO public.moon VALUES (13, 'Japeto', 6, 13, 2002);
INSERT INTO public.moon VALUES (14, 'Dione', 6, 14, 2003);
INSERT INTO public.moon VALUES (15, 'Tetis', 6, 15, 2004);
INSERT INTO public.moon VALUES (16, 'Titania', 7, 16, 2005);
INSERT INTO public.moon VALUES (17, 'Oberon', 7, 17, 2006);
INSERT INTO public.moon VALUES (18, 'Miranda', 7, 18, 2007);
INSERT INTO public.moon VALUES (19, 'Ariel', 7, 19, 2008);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 20, 2009);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 0, 4879.4, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0, 12104.0, 2);
INSERT INTO public.planet VALUES (3, 'Tierra', 1, 12742.0, 3);
INSERT INTO public.planet VALUES (4, 'Marte', 2, 6779.0, 4);
INSERT INTO public.planet VALUES (5, 'Jupiter', 95, 139820.0, 5);
INSERT INTO public.planet VALUES (6, 'Saturno', 146, 116460.0, 6);
INSERT INTO public.planet VALUES (7, 'Urano', 28, 50724.0, 7);
INSERT INTO public.planet VALUES (8, 'Neptuno', 16, 49244.0, 8);
INSERT INTO public.planet VALUES (9, 'Pluton', 0, 2376.6, 9);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', NULL, 30000.0, 10);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', NULL, 11800.0, 11);
INSERT INTO public.planet VALUES (12, '51 Pegasi b', NULL, 143000.0, 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Alpheratz', true, 1, 2);
INSERT INTO public.star VALUES (2, 'Mirach', true, 1, 2);
INSERT INTO public.star VALUES (3, 'Almach', true, 1, 2);
INSERT INTO public.star VALUES (4, 'Spica', true, 1, 3);
INSERT INTO public.star VALUES (5, 'Zavijara', true, 1, 3);
INSERT INTO public.star VALUES (6, 'Porrima', true, 1, 3);
INSERT INTO public.star VALUES (7, 'Auva', true, 1, 3);
INSERT INTO public.star VALUES (8, 'Cor Caroli', true, 1, 4);
INSERT INTO public.star VALUES (9, 'Chara', true, 1, 4);
INSERT INTO public.star VALUES (10, 'Monthallah', true, 1, 5);
INSERT INTO public.star VALUES (11, 'Beta Trianguli', true, 1, 5);
INSERT INTO public.star VALUES (12, 'Gamma Trianguli', true, 1, 5);
INSERT INTO public.star VALUES (14, 'Beta Doradus', true, 1, 6);
INSERT INTO public.star VALUES (13, 'Alpha Doradus', true, 1, 6);
INSERT INTO public.star VALUES (15, 'Gamma Doradus', true, 1, 6);


--
-- Name: constelaciones_constelaciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constelaciones_constelaciones_id_seq', 6, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 15, true);


--
-- Name: constellation constelaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constelaciones_pkey PRIMARY KEY (constellation_id);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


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
-- Name: moon moon_diameter_in_km_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_diameter_in_km_key UNIQUE (diameter_in_km);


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
-- Name: moon moon_year_of_discover_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_year_of_discover_key UNIQUE (year_of_discover);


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
-- Name: star star_constellation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_constellation_id_fkey FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

