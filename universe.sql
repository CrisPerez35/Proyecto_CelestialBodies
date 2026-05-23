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
-- Name: cristian_value; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.cristian_value (
    cristian_value_id integer NOT NULL,
    name character varying NOT NULL,
    final boolean
);


ALTER TABLE public.cristian_value OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    description integer,
    existencia boolean,
    final integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    distance_from_earth numeric,
    planet_id integer,
    final integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    planet_types integer,
    extraterrestre boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying,
    username text NOT NULL,
    galaxy_id integer,
    final integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: cristian_value; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.cristian_value VALUES (1, '77', true);
INSERT INTO public.cristian_value VALUES (2, '88', true);
INSERT INTO public.cristian_value VALUES (3, '99', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'andromeda', 69, true, NULL);
INSERT INTO public.galaxy VALUES (2, 'tauro', 77, false, NULL);
INSERT INTO public.galaxy VALUES (3, 'cancer', 79, true, NULL);
INSERT INTO public.galaxy VALUES (4, 'libra', 99, false, NULL);
INSERT INTO public.galaxy VALUES (5, 'geminis', 107, false, NULL);
INSERT INTO public.galaxy VALUES (6, 'hermosa', 99, true, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 384400, 3, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 9376, 4, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 23460, 4, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 421700, 5, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 671100, 5, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 1070400, 5, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', 1882700, 5, NULL);
INSERT INTO public.moon VALUES (8, 'Titan', 1221900, 6, NULL);
INSERT INTO public.moon VALUES (9, 'Enceladus', 238000, 6, NULL);
INSERT INTO public.moon VALUES (10, 'Mimas', 185500, 6, NULL);
INSERT INTO public.moon VALUES (11, 'Dione', 377400, 6, NULL);
INSERT INTO public.moon VALUES (12, 'Rhea', 527100, 6, NULL);
INSERT INTO public.moon VALUES (13, 'Titania', 435900, 7, NULL);
INSERT INTO public.moon VALUES (14, 'Oberon', 583500, 7, NULL);
INSERT INTO public.moon VALUES (15, 'Umbriel', 266000, 7, NULL);
INSERT INTO public.moon VALUES (16, 'Ariel', 191000, 7, NULL);
INSERT INTO public.moon VALUES (17, 'Triton', 354800, 8, NULL);
INSERT INTO public.moon VALUES (18, 'Nereid', 5513400, 8, NULL);
INSERT INTO public.moon VALUES (19, 'Charon', 19570, 9, NULL);
INSERT INTO public.moon VALUES (20, 'Nix', 48694, 9, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 1, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 2, false, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', 2, false, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 2, false, 3);
INSERT INTO public.planet VALUES (8, 'Neptune', 2, false, 3);
INSERT INTO public.planet VALUES (9, 'Kepler', 1, true, 4);
INSERT INTO public.planet VALUES (10, 'Proxima b', 1, true, 4);
INSERT INTO public.planet VALUES (11, 'TRAPPIST', 1, true, 5);
INSERT INTO public.planet VALUES (12, 'HD 209458', 3, false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'estrella de tauro', '77', 1, NULL);
INSERT INTO public.star VALUES (2, 'estrella de cancer', '79', 2, NULL);
INSERT INTO public.star VALUES (3, 'estrella de libra', '99', 3, NULL);
INSERT INTO public.star VALUES (4, 'estrella de geminis', '107', 4, NULL);
INSERT INTO public.star VALUES (5, 'estrella de geminis', '107', 5, NULL);
INSERT INTO public.star VALUES (6, 'estrella de hermosa', '99', 6, NULL);


--
-- Name: cristian_value cristian_value_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cristian_value
    ADD CONSTRAINT cristian_value_name_key UNIQUE (name);


--
-- Name: cristian_value cristian_value_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cristian_value
    ADD CONSTRAINT cristian_value_name_key1 UNIQUE (name);


--
-- Name: cristian_value cristian_value_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cristian_value
    ADD CONSTRAINT cristian_value_pkey PRIMARY KEY (cristian_value_id);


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
-- Name: moon moon_distance_from_earth_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_distance_from_earth_key UNIQUE (distance_from_earth);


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
-- Name: star star_final_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_final_key UNIQUE (final);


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

