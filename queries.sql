SELECT
  p.id AS professor_id,
  p.name AS professor,
  ROUND(SUM(TIMESTAMPDIFF(MINUTE, cs.start_time, cs.end_time))/60, 2) AS horas_comprometidas
FROM professor p
JOIN subject s ON s.taught_by = p.id
JOIN class c ON c.subject_id = s.id
JOIN class_schedule cs ON cs.class_id = c.id
GROUP BY p.id, p.name
ORDER BY p.name;
