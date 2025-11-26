--SELECT *
--FROM PortfolioProject..CovidDeaths
--WHERE continent IS NOT NULL
--ORDER BY 3,4 

--SELECT *
--FROM PortfolioProject..CovidVaccinations
--ORDER BY 3,4

---- Select data we are going to be using
--SELECT location, date, total_cases, new_cases, total_deaths, population 
--FROM PortfolioProject..CovidDeaths
--ORDER BY 1,2

-- Looking at the Total Cases vs Total Deaths
--SELECT location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 AS DeathPercentage
--FROM PortfolioProject..CovidDeaths
--WHERE location like 'Nigeria'
--ORDER BY 1,2

-- Looking at the Total Cases vs Population
-- shows what percentage of the population got covid
--SELECT location, date, population, total_cases, (total_cases/population)*100 AS CasesPercentage
--FROM PortfolioProject..CovidDeaths
--WHERE location like 'Nigeria'
--ORDER BY 1,2

-- Looking at Countries with highest infection rate compared to population
--SELECT location, population, MAX(total_cases) AS HighestInfectionCount, MAX((total_cases/population))*100 AS PercentagePopulationInfected
--FROM PortfolioProject..CovidDeaths
--GROUP BY location, population
--ORDER BY 4 desc

-- Showing the countries with the highest death counts per population.
--SELECT location, population, MAX(total_deaths) AS TotalDeathCount, MAX((total_deaths/population))*100 AS PercentagePopulationDead
--FROM PortfolioProject..CovidDeaths
--GROUP BY location, population
--ORDER BY 4 desc

--SELECT location, MAX(cast(total_deaths AS BIGINT)) AS TotalDeathCount
--FROM PortfolioProject..CovidDeaths
----WHERE total_deaths IS NOT NULL
--where continent IS NULL
--GROUP BY location
--ORDER BY TotalDeathCount desc

--SELECT TOP 10 location, total_deaths
--FROM PortfolioProject..CovidDeaths
--WHERE ISNUMERIC(total_deaths) = 0;

-- LET'S BREAK IT DOWN BY CONTINENT
--Showing the Continents with the highest death count

--SELECT continent, MAX(cast(total_deaths AS BIGINT)) AS TotalDeathCount
--FROM PortfolioProject..CovidDeaths
---- WHERE total_deaths IS NOT NULL
--WHERE continent IS NOT NULL
--GROUP BY continent
--ORDER BY TotalDeathCount desc

--GLOBAL NUMBERS
--SELECT date, SUM(new_cases) AS Total_Cases, SUM(CAST(new_deaths AS BIGINT)) AS Total_Deaths, SUM(CAST(new_deaths AS BIGINT))/SUM(new_cases)*100 AS DeathPercentage
--FROM PortfolioProject..CovidDeaths
---- WHERE location like 'Nigeria'
--WHERE continent IS NOT NULL
--GROUP BY date
--ORDER BY 1,2

--SELECT SUM(new_cases) AS Total_Cases, SUM(CAST(new_deaths AS BIGINT)) AS Total_Deaths, SUM(CAST(new_deaths AS BIGINT))/SUM(new_cases)*100 AS DeathPercentage
--FROM PortfolioProject..CovidDeaths
---- WHERE location like 'Nigeria'
--WHERE continent IS NOT NULL
--ORDER BY 1,2


-- Looking at Total Population vs Vaccinations.
--SELECT *
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--	ON CD.location = CV.location
--	AND CD.date = CV.date

--SELECT CD.continent, CD.location, CD.date, cd.population, CV.new_vaccinations 
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--	ON CD.location = CV.location
--	AND CD.date = CV.date
--WHERE CD.continent IS NOT NULL
--ORDER BY 2, 3

--SELECT CD.continent, CD.location, CD.date, cd.population, CV.new_vaccinations,
--SUM(CONVERT(int, CV.new_vaccinations)) OVER (Partition By CD.location ORDER BY CD.location,
--CD.date) AS RollingPeopleVaccinated
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--	ON CD.location = CV.location
--	AND CD.date = CV.date
--WHERE CD.continent IS NOT NULL
--ORDER BY 2, 3

 -- USE CTE
-- WITH PopvsVac (Continent, location, date, population, new_vaccinations, RollingPeopleVaccinated)
-- AS
-- (
-- SELECT CD.continent, CD.location, CD.date, cd.population, CV.new_vaccinations,
--SUM(CONVERT(int, CV.new_vaccinations)) OVER (Partition By CD.location ORDER BY CD.location,
--CD.date) AS RollingPeopleVaccinated
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--	ON CD.location = CV.location
--	AND CD.date = CV.date
--WHERE CD.continent IS NOT NULL
--)
--SELECT *, (RollingPeopleVaccinated/population)*100 AS PercentageVaccinated
--FROM PopvsVac
--ORDER BY 2,3

-- TEMP TABLE
--DROP TABLE IF EXISTS #PercentPopulationVaccinated
--CREATE TABLE #PercentPopulationVaccinated
--(
--Continent NVARCHAR(255),
--Location NVARCHAR(255),
--Date datetime,
--Population NUMERIC,
--New_vaccinations NUMERIC,
--RollingPeopleVaccinated NUMERIC
--)
--INSERT INTO #PercentPopulationVaccinated
--SELECT CD.continent, CD.location, CD.date, cd.population, CV.new_vaccinations,
--SUM(CONVERT(int, CV.new_vaccinations)) OVER (Partition By CD.location ORDER BY CD.location,
--CD.date) AS RollingPeopleVaccinated
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--	ON CD.location = CV.location
--	AND CD.date = CV.date
--WHERE CD.continent IS NOT NULL
--SELECT *, (RollingPeopleVaccinated/population)*100 AS PercentageVaccinated
--FROM #PercentPopulationVaccinated
--ORDER BY 2,3

-- CREATING VIEW TO STORE DTA FOR VISUALIZATION 
 
-- CREATE VIEW PercentPopulationVaccinated AS
--SELECT CD.continent, CD.location, CD.date, cd.population, CV.new_vaccinations,
--SUM(CONVERT(int, CV.new_vaccinations)) OVER (Partition By CD.location ORDER BY CD.location,
--CD.date) AS RollingPeopleVaccinated
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--	ON CD.location = CV.location
--	AND CD.date = CV.date
--WHERE CD.continent IS NOT NULL
----ORDER BY 2,3

--SELECT *
--FROM master.sys.views
--WHERE name = 'PercentPopulationVaccinated';

--SELECT TOP 10 *
--FROM master.dbo.PercentPopulationVaccinated;

--USE master;
--GO

--DROP VIEW dbo.PercentPopulationVaccinated;
--GO

--USE PortfolioProject;
--GO

--CREATE VIEW dbo.PercentPopulationVaccinated AS
--SELECT 
--    CD.continent, 
--    CD.location, 
--    CD.date, 
--    CD.population, 
--    CV.new_vaccinations,
--    SUM(CONVERT(int, CV.new_vaccinations)) 
--        OVER (PARTITION BY CD.location ORDER BY CD.date) AS RollingPeopleVaccinated
--FROM PortfolioProject..CovidDeaths CD
--JOIN PortfolioProject..CovidVaccinations CV
--    ON CD.location = CV.location
--    AND CD.date = CV.date
--WHERE CD.continent IS NOT NULL;
--GO

--SELECT *
--FROM PercentPopulationVaccinated
