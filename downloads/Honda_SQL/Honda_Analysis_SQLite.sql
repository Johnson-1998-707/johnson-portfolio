-- Honda listing and rating analysis, SQLite 3.25+.
-- Johnson Tseng. These files are a historical listing snapshot, not sales.
-- Tables listing and rating are supplied in Honda_Analysis.sqlite.
-- id preserves the original numeric key as a round-trip string. It is NOT a vehicle VIN.

-- Q1: Validate grain before joining. Each result should contain no duplicate key.
SELECT 'listing' AS source, COUNT(*) AS rows, COUNT(DISTINCT id) AS unique_keys FROM listing
UNION ALL
SELECT 'rating', COUNT(*), COUNT(DISTINCT id) FROM rating;

-- Q2: Join cardinality and unmatched records. Expected matched rows: 3792.
SELECT COUNT(*) AS joined_rows FROM listing l INNER JOIN rating r ON l.id = r.id;
SELECT COUNT(*) AS unmatched_listings FROM listing l LEFT JOIN rating r ON l.id=r.id WHERE r.id IS NULL;
SELECT COUNT(*) AS unmatched_ratings FROM rating r LEFT JOIN listing l ON l.id=r.id WHERE l.id IS NULL;

-- Q3: California NEW listing mix, including exact trim name.
-- listing_count measures rows in this snapshot, never units sold.
-- AVG ignores unpriced rows. priced_count makes the price denominator explicit.
SELECT model, COUNT(*) AS listing_count, COUNT(price) AS priced_count,
       ROUND(AVG(price), 2) AS avg_listed_price
FROM listing
WHERE state = 'CA' AND condition = 'New'
GROUP BY model
ORDER BY listing_count DESC, model
LIMIT 5;

-- Q4: AWD share with alias normalization and explicit full-snapshot denominator.
-- Four-wheel Drive is kept distinct from AWD. Unknown drivetrain remains in total.
WITH counts AS (
 SELECT COUNT(*) AS total_listings,
        SUM(CASE WHEN drivetrain IN ('All-wheel Drive', 'AWD') THEN 1 ELSE 0 END) AS awd_listings
 FROM listing
)
SELECT total_listings, awd_listings,
       ROUND(100.0 * awd_listings / NULLIF(total_listings, 0), 2) AS awd_percent
FROM counts;

-- Q5: Fuel composition. Transmission labels misplaced in Fuel_Type stay unknown.
-- Fuel_Type contains categories, not MPG; no fuel-efficiency claim can be made.
WITH cleaned AS (
 SELECT CASE WHEN fuel_type IN ('Gasoline', 'Hybrid', 'Compressed Natural Gas')
             THEN fuel_type ELSE 'Unknown / invalid label' END AS fuel_group
 FROM listing
)
SELECT fuel_group, COUNT(*) AS listing_count
FROM cleaned
GROUP BY fuel_group
ORDER BY listing_count DESC, fuel_group;

-- Q6: California rating summary from the correct table.
-- The threshold >=10 is an analyst-selected reporting rule, not statistical significance.
-- Each rating row is listing-linked. Scores are not deduplicated independent respondents.
WITH model_scores AS (
 SELECT l.model, COUNT(*) AS linked_rows, COUNT(r.consumer_rating) AS rated_rows,
        AVG(r.consumer_rating) AS avg_rating
 FROM listing l LEFT JOIN rating r ON l.id = r.id
 WHERE l.state='CA'
 GROUP BY l.model
 HAVING COUNT(r.consumer_rating) >= 10
)
SELECT model, linked_rows, rated_rows, ROUND(avg_rating, 3) AS avg_rating,
       DENSE_RANK() OVER (ORDER BY avg_rating DESC) AS rating_rank
FROM model_scores
ORDER BY avg_rating DESC, rated_rows DESC, model;

-- Q7: Overall record-weighted mean. Not a review-count-weighted consumer metric.
SELECT COUNT(*) AS linked_rows, COUNT(r.consumer_rating) AS rated_rows,
       ROUND(AVG(r.consumer_rating), 3) AS record_weighted_rating
FROM listing l INNER JOIN rating r ON l.id=r.id;

-- Q8: Data-quality disclosure. Missing values are not recoded as zero.
SELECT SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS unpriced_rows FROM listing;
SELECT SUM(CASE WHEN mileage IS NULL THEN 1 ELSE 0 END) AS missing_mileage_rows FROM rating;
SELECT SUM(CASE WHEN consumer_rating < 0 OR consumer_rating > 5 THEN 1 ELSE 0 END) AS out_of_range_rating_rows FROM rating;
