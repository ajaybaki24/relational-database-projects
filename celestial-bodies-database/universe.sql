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
    description text,
    age_in_millions_of_years integer,
    galaxy_types character varying(40),
    diameter_kly numeric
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
    planet_id integer,
    description text,
    orbital_period_days numeric,
    has_life boolean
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
    star_id integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    distance_from_earth numeric,
    orbital_period_days numeric,
    planet_type character varying(40)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_moons; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_moons (
    planet_id integer NOT NULL,
    moon_id integer NOT NULL,
    capture_start date NOT NULL,
    capture_end date,
    description text,
    planet_moons_id integer NOT NULL,
    name character varying(60)
);


ALTER TABLE public.planet_moons OWNER TO freecodecamp;

--
-- Name: planet_moons_planet_moons_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_moons_planet_moons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_moons_planet_moons_id_seq OWNER TO freecodecamp;

--
-- Name: planet_moons_planet_moons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_moons_planet_moons_id_seq OWNED BY public.planet_moons.planet_moons_id;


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
    galaxy_id integer,
    description text,
    age_in_millions_of_years integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_planets; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_planets (
    star_id integer NOT NULL,
    planet_id integer NOT NULL,
    orbit_type character varying(40),
    relationship text,
    star_planets_id integer NOT NULL,
    name character varying(60)
);


ALTER TABLE public.star_planets OWNER TO freecodecamp;

--
-- Name: star_planets_star_planets_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_planets_star_planets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_planets_star_planets_id_seq OWNER TO freecodecamp;

--
-- Name: star_planets_star_planets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_planets_star_planets_id_seq OWNED BY public.star_planets.star_planets_id;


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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_moons planet_moons_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moons ALTER COLUMN planet_moons_id SET DEFAULT nextval('public.planet_moons_planet_moons_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star_planets star_planets_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planets ALTER COLUMN star_planets_id SET DEFAULT nextval('public.star_planets_star_planets_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy containing the Solar System.', 13610, 'Barred Sprial', 105.7);
INSERT INTO public.galaxy VALUES (2, 'Andromeda(M31)', 'Closest major sprial galaxy to the milky way.', 10010, 'Barred Sprial', 152.0);
INSERT INTO public.galaxy VALUES (3, 'Triangulum(M33)', 'Third-largest member of Local Group.', 13000, 'Sprial', 61.1);
INSERT INTO public.galaxy VALUES (4, 'Messier 87(M87)', 'Massive elliptical galaxy with a supermassive black hole', 13240, 'Supergiant Elliptical', 132.0);
INSERT INTO public.galaxy VALUES (5, 'Sombrero(M104)', 'Famous for its bright nucleus and large central bulge.', 13250, 'Lenticular', 49.0);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool(M51)', 'Interacting spiral galaxy with prominent arms.', 400, 'Grand-Design Sprial', 76.9);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'Satellite dwarf galaxy orbiting the Milky Way.', 1101, 'Irregular', 14.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon (Luna)', 1, 'Earth''s sole natural satellite.', 27.32, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 'Larger and innermost irregular moon of Mars.', 0.32, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 'Smaller, outer irregular moon of Mars.', 1.26, false);
INSERT INTO public.moon VALUES (4, 'Ganymede', 3, 'Largest moon in the Solar System, bigger than Mercury.', 7.15, false);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 'Icy Galilean moon with a subsurface saltwater ocean.', 3.55, false);
INSERT INTO public.moon VALUES (6, 'Titan', 4, 'Saturn''s largest moon with a dense nitrogen atmosphere.', 15.95, false);
INSERT INTO public.moon VALUES (7, 'Triton', 5, 'Neptune''s largest moon, orbiting in a retrograde direction.', 5.88, false);
INSERT INTO public.moon VALUES (8, 'Io', 3, 'Innermost Galilean moon and the most volcanically active body in the Solar System.', 1.77, false);
INSERT INTO public.moon VALUES (9, 'Callisto', 3, 'Outermost Galilean moon with an ancient, heavily cratered surface.', 16.69, false);
INSERT INTO public.moon VALUES (10, 'Amalthea', 3, 'Irregular reddish inner moon of Jupiter.', 0.50, false);
INSERT INTO public.moon VALUES (11, 'Enceladus', 4, 'Icy moon of Saturn with active water-vapor geysers.', 1.37, false);
INSERT INTO public.moon VALUES (12, 'Rhea', 4, 'Second-largest moon of Saturn composed mostly of water ice.', 4.52, false);
INSERT INTO public.moon VALUES (13, 'Iapetus', 4, 'Saturnian moon famous for its dramatic two-tone coloration.', 79.32, false);
INSERT INTO public.moon VALUES (14, 'Dione', 4, 'Dense icy moon of Saturn with bright ice cliffs.', 2.74, false);
INSERT INTO public.moon VALUES (15, 'Tethys', 4, 'Mid-sized icy moon of Saturn featuring the huge Odysseus crater.', 1.89, false);
INSERT INTO public.moon VALUES (16, 'Mimas', 4, 'Inner moon of Saturn known for the giant Herschel crater.', 0.94, false);
INSERT INTO public.moon VALUES (17, 'Titania', 10, 'Largest moon of Uranus with huge fault canyons.', 8.71, false);
INSERT INTO public.moon VALUES (18, 'Oberon', 10, 'Outermost major moon of Uranus.', 13.46, false);
INSERT INTO public.moon VALUES (19, 'Miranda', 10, 'Smallest and innermost of Uranus''s five major round moons.', 1.41, false);
INSERT INTO public.moon VALUES (20, 'Proteus', 5, 'Largest irregular inner moon of Neptune.', 1.12, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Our home planet and the only world known to harbor life', true, true, 0.00, 365.25, 'Terrestrial');
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Cold desert world with iron oxide dust on its surface', false, true, 225.00, 687.00, 'Terrestrial');
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 'Largest planet in the Solar Syatem with a Great Red Spot.', false, true, 778.00, 4332.59, 'Gas Giant');
INSERT INTO public.planet VALUES (4, 'Saturn', 1, 'Gas giantfamous for its extensive icy ring system.', false, true, 1427.00, 10759.22, 'Gas Giant');
INSERT INTO public.planet VALUES (5, 'Neptune', 1, 'Farthest major planet from the Sun with supersonic winds.', false, true, 4498.00, 60195.00, 'Ice Giant');
INSERT INTO public.planet VALUES (6, 'Proxima Centauri b', 2, 'Earth-sized exoplanet in the habitable zone of Proxima Centauri.', false, true, 4013000.00, 11.19, 'Terrestrial');
INSERT INTO public.planet VALUES (7, 'Kepler-16b', 4, 'Circumbinary planet orbiting two suns like Tatooine.', false, true, 2320000000.00, 228.78, 'Gas Giant');
INSERT INTO public.planet VALUES (8, 'Mercury', 1, 'Smallest and innermost planet in the Solar System.', false, true, 91.70, 87.97, 'Terrestrial');
INSERT INTO public.planet VALUES (9, 'Venus', 1, 'Hottest planet in the Solar System with thick toxic atmosphere.', false, true, 41.40, 224.70, 'Terrestrial');
INSERT INTO public.planet VALUES (10, 'Uranus', 1, 'Ice giant that rotates on its side with faint ring system.', false, true, 2723.00, 30688.50, 'Ice Giant');
INSERT INTO public.planet VALUES (11, 'Proxima Centauri d', 2, 'Sub-Earth exoplanet orbiting very close to Proxima Centauri.', false, true, 40113000.00, 5.12, 'Terrestrial');
INSERT INTO public.planet VALUES (12, 'Sirius b Planet (Alpha CMa Ab)', 6, 'Hypothetical gas giant companion modeled around Sirius A.', false, true, 81360000.00, 1825.00, 'Gas Giant');


--
-- Data for Name: planet_moons; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_moons VALUES (1, 1, '0001-01-01', NULL, 'Permanent satellite formed early in Earth"s history.', 1, 'Earth-Luna Satellite');
INSERT INTO public.planet_moons VALUES (3, 4, '0025-01-01', NULL, 'Permanent Galilean moon orbiting Jupiter.', 2, 'Jupiter-Ganymede Satellite');
INSERT INTO public.planet_moons VALUES (4, 6, '0001-01-01', NULL, 'Permanent major satelliteorbiting Saturn.', 3, 'Saturn-Titan Satellite');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Yellow dwarf star at the center of our Solar System', 4603);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Red dwarf and the closest known star to the Sun', 4853);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 'Primary solar-type in the Alpha Centauri system', 5300);
INSERT INTO public.star VALUES (4, 'Kepler-16A', 1, 'Orange dwarf primary star in a cricumbinary system.', 2000);
INSERT INTO public.star VALUES (5, 'Kepler-16B', 1, 'Smaller red dwarf companion orbiting Kepler-16A.', 2000);
INSERT INTO public.star VALUES (6, 'Sirius A', 1, 'Brightest star in Earth"s night sky.', 242);
INSERT INTO public.star VALUES (7, 'R136a1', 7, 'One of the most massive and luminous known stars in the Large Magellanic Cloud.', 1);


--
-- Data for Name: star_planets; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_planets VALUES (1, 1, 'Cricumstellar', 'Earth orbits the Sun in the habitable zone.', 1, 'Sun-Earth Orbit');
INSERT INTO public.star_planets VALUES (4, 7, 'Circumbinary', 'Primary star in the binary pair orbited by Kepler-16b.', 2, 'Kepler-16A-16b Primary Orbit');
INSERT INTO public.star_planets VALUES (5, 7, 'Circumbinary', 'Secondary companion star sharing Kepler-16b"s circumbinary orbit.', 3, 'Kepler-16B-16b Companion Orbit');
INSERT INTO public.star_planets VALUES (1, 3, 'Circumstellar', 'Jupiter i the largest gas giant orbiting the Sun.', 4, 'Sun-Jupiter Orbit');
INSERT INTO public.star_planets VALUES (2, 6, 'Circumstellar', 'Proxima Centauri b orbits the habitable zone od Proxima Centauri.', 5, 'Proxima-b Orbit');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_moons_planet_moons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_moons_planet_moons_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_planets_star_planets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_planets_star_planets_id_seq', 5, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: planet_moons planet_moons_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moons
    ADD CONSTRAINT planet_moons_pkey PRIMARY KEY (planet_moons_id);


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
-- Name: star_planets star_planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planets
    ADD CONSTRAINT star_planets_pkey PRIMARY KEY (star_planets_id);


--
-- Name: planet_moons unique_planet_moon_capture; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moons
    ADD CONSTRAINT unique_planet_moon_capture UNIQUE (planet_id, moon_id, capture_start);


--
-- Name: star_planets unique_star_planet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planets
    ADD CONSTRAINT unique_star_planet UNIQUE (star_id, planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet_moons planet_moons_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moons
    ADD CONSTRAINT planet_moons_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: planet_moons planet_moons_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moons
    ADD CONSTRAINT planet_moons_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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
-- Name: star_planets star_planets_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planets
    ADD CONSTRAINT star_planets_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star_planets star_planets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planets
    ADD CONSTRAINT star_planets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

