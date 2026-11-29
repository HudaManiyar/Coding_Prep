-- Problem:    1729. Find Followers Count
-- Link:       https://leetcode.com/problems/find-followers-count/
-- Difficulty: Easy
-- Pattern:    GROUP BY + COUNT
-- Notes:      NIL

SELECT user_id, COUNT(follower_id) AS followers_count FROM Followers
GROUP BY user_id
ORDER BY user_id
