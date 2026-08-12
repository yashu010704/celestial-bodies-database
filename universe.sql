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
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    diameter_in_light_years numeric,
    has_supermassive_black_hole boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_cluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_cluster (
    galaxy_cluster_id integer NOT NULL,
    name character varying(100) NOT NULL,
    num_galaxies integer NOT NULL,
    description text,
    is_expanding boolean
);


ALTER TABLE public.galaxy_cluster OWNER TO freecodecamp;

--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_cluster_galaxy_cluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_cluster_galaxy_cluster_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_cluster_galaxy_cluster_id_seq OWNED BY public.galaxy_cluster.galaxy_cluster_id;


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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km numeric,
    orbital_period_days integer,
    discovered_year integer,
    is_tidally_locked boolean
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    distance_from_star_au numeric,
    has_life boolean,
    is_spherical boolean,
    description text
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50) NOT NULL,
    mass_in_solar_masses numeric,
    temperature_kelvin integer,
    is_variable boolean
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
-- Name: galaxy_cluster galaxy_cluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster ALTER COLUMN galaxy_cluster_id SET DEFAULT nextval('public.galaxy_cluster_galaxy_cluster_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 13600, 105700, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 220000, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 10000, 60000, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 'Spiral', 400, 60000, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Spiral', 13000, 50000, true);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel Galaxy', 'Lenticular', 200, 150000, true);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'Irregular', 13000, 14000, false);


--
-- Data for Name: galaxy_cluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_cluster VALUES (1, 'Local Group', 80, 'A cluster of galaxies containing the Milky Way and Andromeda.', true);
INSERT INTO public.galaxy_cluster VALUES (2, 'Virgo Cluster', 1300, 'A large cluster of galaxies in the constellation Virgo.', true);
INSERT INTO public.galaxy_cluster VALUES (3, 'Coma Cluster', 1000, 'A dense cluster of galaxies in the constellation Coma Berenices.', true);
INSERT INTO public.galaxy_cluster VALUES (4, 'Fornax Cluster', 58, 'The second richest galaxy cluster within 100 million light years.', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474.8, 27, NULL, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22.2, 0, 1877, true);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12.4, 1, 1877, true);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643.2, 2, 1610, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3121.6, 4, 1610, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268.2, 7, 1610, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4820.6, 17, 1610, true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 167.0, 1, 1892, true);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 5149.5, 16, 1655, true);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 504.2, 1, 1789, true);
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 396.4, 1, 1789, true);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 1527.0, 5, 1672, true);
INSERT INTO public.moon VALUES (13, 'Iapetus', 6, 1469.0, 79, 1671, true);
INSERT INTO public.moon VALUES (14, 'Titania', 7, 1578.0, 9, 1787, true);
INSERT INTO public.moon VALUES (15, 'Oberon', 7, 1523.0, 13, 1787, true);
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 471.6, 1, 1948, true);
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 1157.8, 3, 1851, true);
INSERT INTO public.moon VALUES (18, 'Umbriel', 7, 1169.4, 4, 1851, true);
INSERT INTO public.moon VALUES (19, 'Triton', 8, 2706.8, 6, 1846, true);
INSERT INTO public.moon VALUES (20, 'Nereid', 8, 340.0, 360, 1949, false);
INSERT INTO public.moon VALUES (21, 'Proteus', 8, 420.0, 1, 1989, true);
INSERT INTO public.moon VALUES (22, 'Charon', 9, 1212.0, 6, 1978, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 0.39, false, true, 'Smallest planet in the solar system, closest to the Sun.');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 0.72, false, true, 'The hottest planet due to a runaway greenhouse effect.');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 1.00, true, true, 'The only known planet to harbor life.');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 1.52, false, true, 'Known as the Red Planet because of iron oxide on its surface.');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 5.20, false, true, 'The largest planet in the solar system.');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 9.58, false, true, 'Famous for its prominent ring system.');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 19.22, false, true, 'Rotates on its side relative to its orbit.');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 30.05, false, true, 'The windiest planet in the solar system.');
INSERT INTO public.planet VALUES (9, 'Sirius Ab', 2, 'Gas Giant', 3.10, false, true, 'A hypothetical gas giant orbiting Sirius A.');
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 4, 'Terrestrial', 0.049, false, true, 'An exoplanet in the habitable zone of Proxima Centauri.');
INSERT INTO public.planet VALUES (11, 'Proxima Centauri c', 4, 'Super-Earth', 1.5, false, true, 'A candidate super-Earth orbiting Proxima Centauri.');
INSERT INTO public.planet VALUES (12, 'Rigel b', 5, 'Gas Giant', 6.0, false, true, 'A theorized gas giant orbiting Rigel.');
INSERT INTO public.planet VALUES (13, 'Vega b', 6, 'Gas Giant', 4.4, false, true, 'A candidate planet orbiting the star Vega.');
INSERT INTO public.planet VALUES (14, 'Polaris b', 7, 'Ice Giant', 8.2, false, true, 'A theorized ice giant orbiting Polaris.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type Main Sequence', 1.0, 5778, false);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'A-type Main Sequence', 2.06, 9940, false);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red Supergiant', 16.5, 3600, true);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 1, 'Red Dwarf', 0.12, 3042, true);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'Blue Supergiant', 21.0, 12100, false);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'A-type Main Sequence', 2.14, 9602, false);
INSERT INTO public.star VALUES (7, 'Polaris', 1, 'Yellow Supergiant', 5.4, 6015, true);


--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_cluster_galaxy_cluster_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: galaxy_cluster galaxy_cluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster
    ADD CONSTRAINT galaxy_cluster_name_key UNIQUE (name);


--
-- Name: galaxy_cluster galaxy_cluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster
    ADD CONSTRAINT galaxy_cluster_pkey PRIMARY KEY (galaxy_cluster_id);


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

