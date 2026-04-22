ALTER TABLE infectious_cases_normalized
ADD orig_date DATE,
ADD curr_date DATE DEFAULT (CURRENT_DATE)

UPDATE infectious_cases_normalized
	SET orig_date = CONCAT(Year, '-01-01')
WHERE id > 0

ALTER TABLE infectious_cases_normalized
ADD date_diff int

UPDATE infectious_cases_normalized
	SET date_diff = TIMESTAMPDIFF(YEAR, orig_date, curr_date)
WHERE id > 0

SELECT Entity, Code, Year,
TIMESTAMPDIFF(YEAR, CONCAT(Year, '-01-01'), CURDATE()) AS difference_year
FROM infectious_cases;

SELECT id, orig_date, curr_date, date_diff from infectious_cases_normalized
order by date_diff DESC