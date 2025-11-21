INSERT INTO users(username, password)
SELECT 'admin', 'password'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'admin');

-- Levels
INSERT INTO level (name)
SELECT 'L1'
WHERE NOT EXISTS (SELECT 1 FROM level WHERE name = 'L1');

INSERT INTO level (name)
SELECT 'L2'
WHERE NOT EXISTS (SELECT 1 FROM level WHERE name = 'L2');

INSERT INTO level (name)
SELECT 'L3'
WHERE NOT EXISTS (SELECT 1 FROM level WHERE name = 'L3');

-- Semesters (S1,S2 -> L1; S3,S4 -> L2)
INSERT INTO semester (name, level_id)
SELECT 'S1', (SELECT id FROM level WHERE name = 'L1')
WHERE NOT EXISTS (SELECT 1 FROM semester WHERE name = 'S1');

INSERT INTO semester (name, level_id)
SELECT 'S2', (SELECT id FROM level WHERE name = 'L1')
WHERE NOT EXISTS (SELECT 1 FROM semester WHERE name = 'S2');

INSERT INTO semester (name, level_id)
SELECT 'S3', (SELECT id FROM level WHERE name = 'L2')
WHERE NOT EXISTS (SELECT 1 FROM semester WHERE name = 'S3');

INSERT INTO semester (name, level_id)
SELECT 'S4', (SELECT id FROM level WHERE name = 'L2')
WHERE NOT EXISTS (SELECT 1 FROM semester WHERE name = 'S4');

-- Helper to resolve semester id by name
-- Not a DB object, just using subqueries in each insert

-- Subjects - Semester 1 (S1)
INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF101', 'Programmation procédurale', 7, (SELECT id FROM semester WHERE name = 'S1')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF101' AND semester_id = (SELECT id FROM semester WHERE name = 'S1'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF104', 'HTML et Introduction au Web', 5, (SELECT id FROM semester WHERE name = 'S1')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF104' AND semester_id = (SELECT id FROM semester WHERE name = 'S1'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF107', 'Informatique de Base', 4, (SELECT id FROM semester WHERE name = 'S1')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF107' AND semester_id = (SELECT id FROM semester WHERE name = 'S1'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH101', 'Arithmétique et nombres', 4, (SELECT id FROM semester WHERE name = 'S1')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH101' AND semester_id = (SELECT id FROM semester WHERE name = 'S1'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH102', 'Analyse mathématique', 6, (SELECT id FROM semester WHERE name = 'S1')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH102' AND semester_id = (SELECT id FROM semester WHERE name = 'S1'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'ORG101', 'Techniques de communication', 4, (SELECT id FROM semester WHERE name = 'S1')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'ORG101' AND semester_id = (SELECT id FROM semester WHERE name = 'S1'));

-- Subjects - Semester 2 (S2)
INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF102', 'Bases de données relationnelles', 5, (SELECT id FROM semester WHERE name = 'S2')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF102' AND semester_id = (SELECT id FROM semester WHERE name = 'S2'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF103', 'Bases de l’administration système', 5, (SELECT id FROM semester WHERE name = 'S2')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF103' AND semester_id = (SELECT id FROM semester WHERE name = 'S2'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF105', 'Maintenance matériel et logiciel', 4, (SELECT id FROM semester WHERE name = 'S2')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF105' AND semester_id = (SELECT id FROM semester WHERE name = 'S2'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF106', 'Compléments de programmation', 6, (SELECT id FROM semester WHERE name = 'S2')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF106' AND semester_id = (SELECT id FROM semester WHERE name = 'S2'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH103', 'Calcul Vectoriel et Matriciel', 6, (SELECT id FROM semester WHERE name = 'S2')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH103' AND semester_id = (SELECT id FROM semester WHERE name = 'S2'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH105', 'Probabilité et Statistique', 4, (SELECT id FROM semester WHERE name = 'S2')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH105' AND semester_id = (SELECT id FROM semester WHERE name = 'S2'));

-- Subjects - Semester 3 (S3)
INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF201', 'Programmation orientée objet', 6, (SELECT id FROM semester WHERE name = 'S3')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF201' AND semester_id = (SELECT id FROM semester WHERE name = 'S3'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF202', 'Bases de données objets', 6, (SELECT id FROM semester WHERE name = 'S3')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF202' AND semester_id = (SELECT id FROM semester WHERE name = 'S3'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF203', 'Programmation système', 4, (SELECT id FROM semester WHERE name = 'S3')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF203' AND semester_id = (SELECT id FROM semester WHERE name = 'S3'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF208', 'Réseaux informatiques', 6, (SELECT id FROM semester WHERE name = 'S3')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF208' AND semester_id = (SELECT id FROM semester WHERE name = 'S3'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH201', 'Méthodes numériques', 4, (SELECT id FROM semester WHERE name = 'S3')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH201' AND semester_id = (SELECT id FROM semester WHERE name = 'S3'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'ORG201', 'Bases de gestion', 4, (SELECT id FROM semester WHERE name = 'S3')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'ORG201' AND semester_id = (SELECT id FROM semester WHERE name = 'S3'));

-- Subjects - Semester 4 (S4) - includes choices across tracks
INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF204', 'Système d’information géographique', 6, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF204' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF205', 'Système d’information', 6, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF205' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF206', 'Interface Homme/Machine', 6, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF206' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF207', 'Eléments d’algorithmique', 6, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF207' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF210', 'Mini-projet de développement', 10, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF210' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH204', 'Géométrie', 4, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH204' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH205', 'Equations différentielles', 4, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH205' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH206', 'Optimisation', 4, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH206' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH203', 'MAO', 4, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH203' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF209', 'Web dynamique', 6, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF209' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF212', 'Mini-projet de Web et design', 10, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF212' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'INF211', 'Mini-projet de bases de données et/ou de réseaux', 10, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'INF211' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

INSERT INTO subject (ue, name, credit, semester_id)
SELECT 'MTH202', 'Analyse des données', 4, (SELECT id FROM semester WHERE name = 'S4')
WHERE NOT EXISTS (SELECT 1 FROM subject WHERE ue = 'MTH202' AND semester_id = (SELECT id FROM semester WHERE name = 'S4'));

-- Students
INSERT INTO student (etu, lastname, firstname, birthday)
SELECT 'ETU001', 'DOE', 'John', '2000-01-15'
WHERE NOT EXISTS (SELECT 1 FROM student WHERE etu = 'ETU001');

INSERT INTO student (etu, lastname, firstname, birthday)
SELECT 'ETU002', 'SMITH', 'Jane', '2000-05-22'
WHERE NOT EXISTS (SELECT 1 FROM student WHERE etu = 'ETU002');

-- Subscriptions (ETU001 -> S1, S2; ETU002 -> S3, S4)
INSERT INTO subscription (semester_id, student_id)
SELECT (SELECT id FROM semester WHERE name = 'S1'), (SELECT id FROM student WHERE etu = 'ETU001')
WHERE NOT EXISTS (
    SELECT 1 FROM subscription
    WHERE semester_id = (SELECT id FROM semester WHERE name = 'S1')
      AND student_id  = (SELECT id FROM student WHERE etu = 'ETU001')
);

INSERT INTO subscription (semester_id, student_id)
SELECT (SELECT id FROM semester WHERE name = 'S2'), (SELECT id FROM student WHERE etu = 'ETU001')
WHERE NOT EXISTS (
    SELECT 1 FROM subscription
    WHERE semester_id = (SELECT id FROM semester WHERE name = 'S2')
      AND student_id  = (SELECT id FROM student WHERE etu = 'ETU001')
);

INSERT INTO subscription (semester_id, student_id)
SELECT (SELECT id FROM semester WHERE name = 'S3'), (SELECT id FROM student WHERE etu = 'ETU002')
WHERE NOT EXISTS (
    SELECT 1 FROM subscription
    WHERE semester_id = (SELECT id FROM semester WHERE name = 'S3')
      AND student_id  = (SELECT id FROM student WHERE etu = 'ETU002')
);

INSERT INTO subscription (semester_id, student_id)
SELECT (SELECT id FROM semester WHERE name = 'S4'), (SELECT id FROM student WHERE etu = 'ETU002')
WHERE NOT EXISTS (
    SELECT 1 FROM subscription
    WHERE semester_id = (SELECT id FROM semester WHERE name = 'S4')
      AND student_id  = (SELECT id FROM student WHERE etu = 'ETU002')
);

-- Grades for ETU001 in S1
INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S1')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001')),
       12.5,
       NULL
FROM subject s
WHERE s.ue = 'INF101' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S1')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S1')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001'))
  );

INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S1')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001')),
       15.0,
       NULL
FROM subject s
WHERE s.ue = 'INF104' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S1')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S1')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001'))
  );

INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S1')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001')),
       11.0,
       NULL
FROM subject s
WHERE s.ue = 'MTH101' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S1')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S1')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001'))
  );

-- Grades for ETU001 in S2
INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S2')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001')),
       14.0,
       NULL
FROM subject s
WHERE s.ue = 'INF102' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S2')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S2')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001'))
  );

INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S2')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001')),
       13.0,
       NULL
FROM subject s
WHERE s.ue = 'MTH103' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S2')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S2')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU001'))
  );

-- Grades for ETU002 in S3
INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S3')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002')),
       16.0,
       NULL
FROM subject s
WHERE s.ue = 'INF201' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S3')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S3')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002'))
  );

INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S3')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002')),
       12.0,
       NULL
FROM subject s
WHERE s.ue = 'INF208' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S3')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S3')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002'))
  );

-- Grades for ETU002 in S4
INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S4')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002')),
       15.5,
       NULL
FROM subject s
WHERE s.ue = 'INF205' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S4')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S4')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002'))
  );

INSERT INTO grade (subject_id, subscription_id, grade, session)
SELECT s.id,
       (SELECT sub.id FROM subscription sub
        WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S4')
          AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002')),
       14.5,
       NULL
FROM subject s
WHERE s.ue = 'INF209' AND s.semester_id = (SELECT id FROM semester WHERE name = 'S4')
  AND NOT EXISTS (
      SELECT 1 FROM grade g
      WHERE g.subject_id = s.id
        AND g.subscription_id = (SELECT sub.id FROM subscription sub
                                  WHERE sub.semester_id = (SELECT id FROM semester WHERE name = 'S4')
                                    AND sub.student_id  = (SELECT id FROM student WHERE etu = 'ETU002'))
  );
