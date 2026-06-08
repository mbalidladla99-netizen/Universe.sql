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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    discovery_year integer,
    mean_diameter_km numeric NOT NULL,
    is_pot_hazard_earth boolean DEFAULT false,
    composition character varying(30)
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth_ly numeric NOT NULL,
    diameter_ly integer,
    active_nucleus boolean DEFAULT false,
    visible_to_naked_eye boolean DEFAULT false,
    description text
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
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    surface_type character varying(30) NOT NULL,
    orbital_period_days numeric NOT NULL,
    mean_radius_km numeric,
    is_tidally_locked boolean DEFAULT true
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
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_type character varying(30) NOT NULL,
    orbital_period_days numeric NOT NULL,
    radius_earth_radii numeric,
    has_life boolean DEFAULT false,
    has_rings boolean DEFAULT false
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
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    spectral_type character varying(10) NOT NULL,
    mass_solar_masses numeric NOT NULL,
    temperature_kelvin integer,
    is_main_sequence boolean DEFAULT true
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 1, 'Ceres', 1801, 939.4, false, 'Carbonaceous');
INSERT INTO public.asteroid VALUES (2, 1, 'Vesta', 1807, 525.4, false, 'Stony (Silicate)');
INSERT INTO public.asteroid VALUES (3, 1, 'Pallas', 1802, 512.0, false, 'Silicate and Carbon');
INSERT INTO public.asteroid VALUES (4, 1, 'Eros', 1898, 16.8, false, 'Stony');
INSERT INTO public.asteroid VALUES (5, 1, 'Apophis', 2004, 0.37, true, 'Stony');
INSERT INTO public.asteroid VALUES (6, 1, 'Bennu', 1999, 0.49, true, 'Carbonaceous');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 0, 100000, false, true, 'The galaxy that contains our Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000, 220000, false, true, 'The nearest large galaxy to the Milky Way and on a collision with us.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2730000, 60000, false, true, 'The third-largest member of the Local Group, sometimes visible under dark skies.');
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Elliptical', 53490000, 120000, true, false, 'A massive galaxy containing one of the largest known supermassive black holes.');
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 'Magellanic Spiral', 163000, 14000, false, true, 'A satelite galaxy of the Milky Way visible from the Southern Hemisphere.');
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy', 'Unbarred Spiral', 2800000, 50000, true, false, 'Features a bright nucleus and a large central bulge with a prominent dark dust lane.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'The Moon', 'Rocky', 27.32, 1737.4, true);
INSERT INTO public.moon VALUES (2, 2, 'Phobos', 'Asteroidal', 0.32, 11.2, true);
INSERT INTO public.moon VALUES (3, 2, 'Deimos', 'Asteroidal', 1.26, 6.2, true);
INSERT INTO public.moon VALUES (4, 3, 'Io', 'Volcanic', 1.77, 1821.6, true);
INSERT INTO public.moon VALUES (5, 3, 'Europa', 'Icy Ocean', 3.55, 1560.8, true);
INSERT INTO public.moon VALUES (6, 3, 'Ganymede', 'Icy Silicate', 7.15, 2634.1, true);
INSERT INTO public.moon VALUES (7, 3, 'Callisto', 'Icy Cratered', 16.69, 2410.3, true);
INSERT INTO public.moon VALUES (8, 4, 'Titan', 'Cryovolcanic', 15.95, 2574.7, true);
INSERT INTO public.moon VALUES (9, 4, 'Rhea', 'Icy Cratered', 4.52, 763.8, true);
INSERT INTO public.moon VALUES (10, 4, 'Iapetus', 'Two-toned Icy', 79.33, 734.5, true);
INSERT INTO public.moon VALUES (11, 4, 'Dione', 'Icy Fractured', 2.74, 561.4, true);
INSERT INTO public.moon VALUES (12, 4, 'Tethys', 'Icy Chasmed', 1.89, 531.1, true);
INSERT INTO public.moon VALUES (13, 4, 'Enceladus', 'Cryovolcanic', 1.37, 252.1, true);
INSERT INTO public.moon VALUES (14, 4, 'Mimas', 'Icy Impacted', 0.94, 198.2, true);
INSERT INTO public.moon VALUES (15, 4, 'Hyperion', 'Sponge-like Icy', 21.28, 135.0, false);
INSERT INTO public.moon VALUES (16, 4, 'Phoebe', 'Dark Retrograde', 550.31, 106.5, false);
INSERT INTO public.moon VALUES (17, 4, 'Janus', 'Co-orbital', 0.70, 89.5, true);
INSERT INTO public.moon VALUES (18, 4, 'Epimetheus', 'Co-orbital', 0.69, 58.1, true);
INSERT INTO public.moon VALUES (19, 4, 'Prometheus', 'Ring Shepherd', 0.61, 43.1, false);
INSERT INTO public.moon VALUES (20, 4, 'Pandora', 'Ring Shepherd', 0.63, 40.7, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Earth', 'Terrestrial', 365.25, 1.0, true, false);
INSERT INTO public.planet VALUES (2, 1, 'Mars', 'Terrestrial', 687.0, 0.53, false, false);
INSERT INTO public.planet VALUES (3, 1, 'Jupiter', 'Gas Giant', 4333.0, 11.2, false, true);
INSERT INTO public.planet VALUES (4, 1, 'Saturn', 'Gas Giant', 10759.0, 9.45, false, true);
INSERT INTO public.planet VALUES (5, 6, 'Proxima Centauri b', 'Terrestrial', 11.18, 1.03, false, false);
INSERT INTO public.planet VALUES (6, 1, 'Venus', 'Terrestrial', 224.7, 0.95, false, false);
INSERT INTO public.planet VALUES (7, 1, 'Mercury', 'Terrestrial', 87.97, 0.38, false, false);
INSERT INTO public.planet VALUES (8, 1, 'Uranus', 'Ice Giant', 30687.0, 4.01, false, true);
INSERT INTO public.planet VALUES (9, 1, 'Neptune', 'Ice Giant', 60190.0, 3.88, false, true);
INSERT INTO public.planet VALUES (10, 6, 'Proxima Centauri c', 'Super-Earth', 1894.0, 7.0, false, false);
INSERT INTO public.planet VALUES (11, 6, 'Proxima Centauri d', 'Sub-Earth', 5.12, 0.26, false, false);
INSERT INTO public.planet VALUES (12, 1, 'Kepler-22b', 'Super-Earth', 289.8, 2.4, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'The Sun', 'G2V', 1.0, 5778, true);
INSERT INTO public.star VALUES (2, 1, 'Sirius A', 'A1V', 2.06, 9940, true);
INSERT INTO public.star VALUES (3, 1, 'Betelgeuse', 'M1-M2Ia-ab', 16.5, 3500, false);
INSERT INTO public.star VALUES (4, 2, 'Andromeda Red Giant 1', 'M3III', 1.2, 3600, false);
INSERT INTO public.star VALUES (5, 4, 'M87 Core Hypergiant', 'O5Ia', 60.0, 42000, true);
INSERT INTO public.star VALUES (6, 1, 'Proxima Centauri', 'M5.5Ve', 0.12, 3042, true);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 6, true);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

