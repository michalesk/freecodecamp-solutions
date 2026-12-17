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
-- Name: continent; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.continent (
    continent_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    area_in_sq_km numeric NOT NULL
);


ALTER TABLE public.continent OWNER TO freecodecamp;

--
-- Name: continents_continent_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.continents_continent_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.continents_continent_id_seq OWNER TO freecodecamp;

--
-- Name: continents_continent_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.continents_continent_id_seq OWNED BY public.continent.continent_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    diameter integer NOT NULL,
    is_dwarf_galaxy boolean NOT NULL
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
    name character varying(60) NOT NULL,
    description text,
    planet_id integer NOT NULL,
    is_in_solar_system boolean NOT NULL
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
    name character varying(60) NOT NULL,
    description text,
    star_id integer NOT NULL,
    has_life boolean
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
    name character varying(60) NOT NULL,
    description text,
    galaxy_id integer NOT NULL,
    temperature_in_k integer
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
-- Name: continent continent_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.continent ALTER COLUMN continent_id SET DEFAULT nextval('public.continents_continent_id_seq'::regclass);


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
-- Data for Name: continent; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.continent VALUES (1, 'Asia', 'The largest continent on Earth.', 44579000);
INSERT INTO public.continent VALUES (2, 'Africa', 'The second largest continent on Earth.', 30221532);
INSERT INTO public.continent VALUES (3, 'North America', 'The third largest continent on Earth.', 24709000);
INSERT INTO public.continent VALUES (4, 'South America', 'The fourth largest continent on Earth.', 17840000);
INSERT INTO public.continent VALUES (5, 'Antarctica', 'The fifth largest continent on Earth.', 14000000);
INSERT INTO public.continent VALUES (6, 'Europe', 'The sixth largest continent on Earth.', 10180000);
INSERT INTO public.continent VALUES (7, 'Australia and Oceania', 'A large geographical region in the Pacific Ocean.', 8525989);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The galaxy that includes the Solar System.', 87400, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 'The nearest major galaxy to the Milky Way.', 152000, false);
INSERT INTO public.galaxy VALUES (3, 'Sagittarius Dwarf Spheroidal Galaxy', 'An elliptical loop-shaped satellite galaxy of the Milky Way.', 10000, true);
INSERT INTO public.galaxy VALUES (4, 'Backward Galaxy', 'A face-on unbarred spiral galaxy with a very prominent ring structure located in the constellation Centaurus.', 50000, false);
INSERT INTO public.galaxy VALUES (5, 'Helix Galaxy', 'A lenticular and polar ring Seyfert Type 2 galaxy in the constellation Ursa Major.', 61900, false);
INSERT INTO public.galaxy VALUES (6, 'Whale Galaxy', 'A  barred spiral galaxy in the constellation Canes Venatici about 30 million light years away from Earth.', 140000, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'The Moon is the only natural satellite of Earth.', 3, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger satelite of Mars.', 4, true);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller satelite of Mars.', 4, true);
INSERT INTO public.moon VALUES (4, 'Metis', 'The innermost known moon of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (5, 'Adrastea', 'The smallest of the four inner moons of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (6, 'Amalthea', 'A moon of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (7, 'Thebe', 'The fourth of Jupiter''s moons by distance from the planet.', 5, true);
INSERT INTO public.moon VALUES (8, 'Io', 'The innermost and second-smallest of the four Galilean moons of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (9, 'Europa', 'The smallest and least massive of Jupiter''s four Galilean moons.', 5, true);
INSERT INTO public.moon VALUES (10, 'Ganymede', 'A natural satellite of Jupiter and is the largest and most massive moon in the Solar System.', 5, true);
INSERT INTO public.moon VALUES (11, 'Callisto', 'The second-largest moon of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (12, 'Themisto', 'The innermost and one of the medium-sized irregular satellites of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (13, 'Leda', 'One of the innermost and larger of irregular satellite of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (14, 'Ersa', 'A small outer natural satellite of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (15, 'Himalia', 'The largest irregular satellite of Jupiter.', 5, true);
INSERT INTO public.moon VALUES (16, 'Pan', 'The innermost named moon of Saturn.', 6, true);
INSERT INTO public.moon VALUES (17, 'Daphnis', 'An inner satellite of Saturn.', 6, true);
INSERT INTO public.moon VALUES (18, 'Atlas', 'An inner satellite of Saturn.', 6, true);
INSERT INTO public.moon VALUES (19, 'Prometheus', 'An inner satellite of Saturn.', 6, true);
INSERT INTO public.moon VALUES (20, 'Pandora', 'An inner satellite of Saturn.', 6, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The first planet from the Sun and the smallest in the Solar System.', 1, false);
INSERT INTO public.planet VALUES (2, 'Venus', 'The second planet from the Sun.', 1, false);
INSERT INTO public.planet VALUES (3, 'Earth', 'The third planet from the Sun.', 1, true);
INSERT INTO public.planet VALUES (4, 'Mars', 'The fourth planet from the Sun.', 1, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The fifth planet from the Sun.', 1, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 'The sixth planet from the Sun.', 1, false);
INSERT INTO public.planet VALUES (7, 'Uranus', 'The seventh planet from the Sun.', 1, false);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The eighth and farthest known planet orbiting the Sun.', 1, false);
INSERT INTO public.planet VALUES (9, 'Kepler-11b', 'An exoplanet discovered around the star Kepler-11.', 3, false);
INSERT INTO public.planet VALUES (10, 'Janssen', 'A planet orbiting a Copernicus star.', 5, false);
INSERT INTO public.planet VALUES (11, 'Galileo', 'A planet orbiting a Copernicus star.', 5, false);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1b', 'A terrestrial, Earth-sized exoplanet orbiting around the ultra-cool dwarf star TRAPPIST-1.', 6, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The Sun is the star located at the centre of the Solar System.', 1, 5772);
INSERT INTO public.star VALUES (2, 'Mirach', 'A prominent star in the northern constellation of Andromeda.', 2, 3762);
INSERT INTO public.star VALUES (3, 'Kepler-11', 'A Sun-like star slightly larger than the Sun in the constellation Cygnus.', 1, 5836);
INSERT INTO public.star VALUES (4, 'Kepler-80', 'A red dwarf star of the spectral type M0V.', 1, 4540);
INSERT INTO public.star VALUES (5, 'Copernicus', 'A star located 41 light-years away from the Sun in the zodiac constellation of Cancer.', 1, 5172);
INSERT INTO public.star VALUES (6, 'TRAPPIST-1', 'A red dwarf star with seven known planets.', 1, 2566);


--
-- Name: continents_continent_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.continents_continent_id_seq', 7, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: continent continents_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.continent
    ADD CONSTRAINT continents_name_key UNIQUE (name);


--
-- Name: continent continents_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.continent
    ADD CONSTRAINT continents_pkey PRIMARY KEY (continent_id);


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
-- Name: planet planet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_galaxy_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

