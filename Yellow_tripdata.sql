SELECT * 
FROM datetime_data

SELECT * 
FROM distance_data

SELECT * 
FROM yellow_trip_data

DELETE FROM datetime_data


-- Delete duplicate rows using self-join
DELETE FROM yellow_trip_data yt
JOIN yellow_trip_data yt2
ON yt.PULocationID = yt2.PULocationID
AND yt.ctid > yt2.ctid;

-- Removing Duplicated data
DELETE FROM "yellow_trip_data" yt
USING "yellow_trip_data" yt2
WHERE yt."PULocationID" = yt2."PULocationID"
  AND yt.ctid > yt2.ctid;
