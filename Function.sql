CREATE OR REPLACE FUNCTION calculate_penalty(reader_id int)
RETURNS numeric
LANGUAGE sql
STABLE
AS $$
    SELECT COALESCE(SUM(GREATEST(0, CURRENT_DATE - Issue_Date - 15)), 0) * 10
    FROM Distribution
    WHERE LibraryCard_ID = reader_id AND Return_Date IS NULL;
$$;
