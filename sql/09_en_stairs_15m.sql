-- Engineering stairs count 15 m per floor (D30), like the Tan Yan Kee and Lucio Tan stairs (D20): one floor of
-- stairs is about 15 m of walking in time. They counted 9 m, so a route to EN 3F/4F from the Samson Road Gate
-- climbed all of EN's stairs instead of taking the TYK elevator to 4F and the bridge to EN 3F (owner, 2026-11-24).
-- Only stair flights between two Engineering floors that still have the old 9 m change. Safe to run again.

USE uenav;

UPDATE edge e
JOIN node a ON a.node_id = e.from_node_id
JOIN node b ON b.node_id = e.to_node_id
SET e.distance_m = 15
WHERE e.edge_type = 'STAIRS' AND a.building_id = 1 AND b.building_id = 1 AND a.floor_id <> b.floor_id
  AND e.distance_m = 9;
