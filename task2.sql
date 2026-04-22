CREATE TABLE countries(
    id INT PRIMARY KEY AUTO_INCREMENT,
    code VARCHAR(8) UNIQUE,
    country VARCHAR(32) NOT NULL UNIQUE
);

INSERT INTO countries (code, country)
	SELECT distinct code, entity FROM infectious_cases 
    WHERE code is not null and code <> '' and entity is not null;

CREATE TABLE `infectious_cases_normalized` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `country_id` INT NOT NULL,
    `Year` year DEFAULT NULL,
    `Number_yaws` varchar(24) DEFAULT NULL,
    `polio_cases` varchar(24) DEFAULT NULL,
    `cases_guinea_worm` varchar(24) DEFAULT NULL,
    `Number_rabies` varchar(24) DEFAULT NULL,
    `Number_malaria` varchar(24) DEFAULT NULL,
    `Number_hiv` varchar(24) DEFAULT NULL,
    `Number_tuberculosis` varchar(24) DEFAULT NULL,
    `Number_smallpox` varchar(24) DEFAULT NULL,
    `Number_cholera_cases` varchar(24) DEFAULT NULL,
    `infectious_casescol` varchar(45) DEFAULT NULL
)

ALTER TABLE  `infectious_cases_normalized`
	ADD CONSTRAINT fk_country_id FOREIGN KEY (country_id) REFERENCES countries(id);

INSERT INTO `infectious_cases_normalized` (
    country_id,
	Year,
    Number_yaws,
    polio_cases,
    cases_guinea_worm,
    Number_rabies,
    Number_malaria,
    Number_hiv,
    Number_tuberculosis,
    Number_smallpox,
    Number_cholera_cases,
    infectious_casescol
)   SELECT countries.id as country_id,
	infectious_cases.Year as Year,
    infectious_cases.Number_yaws as Number_yaws,
    infectious_cases.polio_cases as polio_cases,
    infectious_cases.cases_guinea_worm as cases_guinea_worm,
    infectious_cases.Number_rabies as Number_rabies,
    infectious_cases.Number_malaria as Number_malaria,
    infectious_cases.Number_hiv as Number_hiv,
    infectious_cases.Number_tuberculosis as Number_tuberculosis,
    infectious_cases.Number_smallpox as Number_smallpox,
    infectious_cases.Number_cholera_cases as Number_cholera_cases,
    infectious_cases.infectious_casescol as infectious_casescol
from infectious_cases 
inner join countries ON countries.code = infectious_cases.code

