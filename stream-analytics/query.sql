
WITH AggregatedData AS
(
    SELECT
        location,
        System.Timestamp() AS windowEnd,
        AVG(iceThicknessCm) AS avgIceThickness,
        MIN(iceThicknessCm) AS minIceThickness,
        MAX(iceThicknessCm) AS maxIceThickness,
        AVG(surfaceTemperatureC) AS avgSurfaceTemperature,
        MIN(surfaceTemperatureC) AS minSurfaceTemperature,
        MAX(surfaceTemperatureC) AS maxSurfaceTemperature,
        MAX(snowAccumulationCm) AS maxSnowAccumulation,
        AVG(externalTemperatureC) AS avgExternalTemperature,
        COUNT(*) AS readingCount
    FROM sensorinput
    GROUP BY
        location,
        TumblingWindow(minute, 5)
)

SELECT
    CONCAT(location, '-', CAST(DATEDIFF(second, '1970-01-01', windowEnd) AS nvarchar(max))) AS id,
    location,
    windowEnd AS timestamp,
    avgIceThickness,
    minIceThickness,
    maxIceThickness,
    avgSurfaceTemperature,
    minSurfaceTemperature,
    maxSurfaceTemperature,
    maxSnowAccumulation,
    avgExternalTemperature,
    readingCount,
    CASE
        WHEN avgIceThickness >= 30 AND avgSurfaceTemperature <= -2
            THEN 'Safe'
        WHEN avgIceThickness >= 25 AND avgSurfaceTemperature <= 0
            THEN 'Caution'
        ELSE 'Unsafe'
    END AS safetyStatus
INTO cosmosoutput
FROM AggregatedData;

SELECT *
INTO bloboutput
FROM cosmosoutput;
