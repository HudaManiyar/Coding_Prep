-- Problem:    1661. Average Time of Process per Machine
-- Link:       https://leetcode.com/problems/average-time-of-process-per-machine/
-- Difficulty: Easy
-- Pattern:    Self join to pair start/end rows + average per group
-- Notes:      - Learnt to self join the Activity table to pair each process's start and
--               end records.
--             - Learnt that machine_id and process_id together form a composite primary key
--               that uniquely identifies a process. With a composite key, you often need
--               every key column to match the right row.
--             - Matched both machine_id and process_id in the JOIN to pair the correct
--               process, and used activity_type to tell start and end records apart.
--             - Processing time = end timestamp − start timestamp.
--             - Calculated the average processing time per machine with SUM() / COUNT()
--               and GROUP BY machine_id.
--             - Used ROUND() to round the average processing time to 3 decimal places.
--             - Alternative: AVG() can average the processing times directly instead of
--               calculating SUM() / COUNT() by hand.

SELECT a1.machine_id, ROUND(SUM(a2.timestamp - a1.timestamp)/COUNT(a1.machine_id), 3) AS processing_time FROM Activity a1
JOIN Activity a2
ON (a1.machine_id = a2.machine_id AND a1.process_id = a2.process_id)
AND a1.activity_type = 'start'
AND a2.activity_type = 'end'
GROUP BY a1.machine_id
