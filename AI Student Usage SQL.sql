
-- 1. Select all data from the table
SELECT * 
FROM [AI Assistace for Students]

-- 2. Get sessions for a particular student level (e.g. Undergraduate)
SELECT *
FROM [AI Assistace for Students]
WHERE StudentLevel = 'Undergraduate';

-- 3. Count how many sessions per discipline
SELECT Discipline, COUNT(*) AS SessionCount
FROM [AI Assistace for Students]
GROUP BY Discipline;

-- 4. Average session length and average satisfaction rating per discipline
SELECT 
  Discipline,
  AVG(SessionLengthMin) AS AvgSessionLength,
  AVG(SatisfactionRating) AS AvgSatisfaction
FROM [AI Assistace for Students]
GROUP BY Discipline;

-- 5. Find sessions where AI assistance level was high and final outcome was “Success”
SELECT *
FROM [AI Assistace for Students]
WHERE AI_AssistanceLevel >3
  AND FinalOutcome = 'Assignment Completed';

-- 6. Count how many sessions resulted in reuse (UsedAgain = true) by student level
SELECT 
  StudentLevel,
  COUNT(*) AS ReusedSessions
FROM [AI Assistace for Students]
WHERE UsedAgain = 1
GROUP BY StudentLevel;

-- 7. Get sessions in a given date range (e.g. last month)
SELECT *
FROM [AI Assistace for Students]
WHERE SessionDate BETWEEN '2024-10-01' AND '2024-10-31';

-- 8. For each student level + discipline combination — compute average total prompts and average satisfaction
SELECT 
  StudentLevel,
  Discipline,
  AVG(TotalPrompts) AS AvgPromptCount,
  AVG(SatisfactionRating) AS AvgSatisfaction
FROM [AI Assistace for Students]
GROUP BY StudentLevel, Discipline;

-- 9. List top 10 longest sessions (by SessionLength)
SELECT TOP 10 *
FROM [AI Assistace for Students]
ORDER BY SessionLengthMin DESC
   -- or TOP 10, depending on SQL dialect

-- 10. Distribution of final outcomes (Success vs Failure vs Other) per task type
SELECT 
  TaskType,
  FinalOutcome,
  COUNT(*) AS OutcomeCount
FROM [AI Assistace for Students]
GROUP BY TaskType, FinalOutcome;
