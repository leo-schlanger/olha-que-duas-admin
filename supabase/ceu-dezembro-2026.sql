-- «Céu de cada mês» (rubrica mensal da Teresa; rádio: playlist «Céu de Cada Mês»).
-- Dezembro 2026: seg 14/12, qua 16/12 e sex 18/12 às 10:30 (Lisboa), ~3,5 min.
-- Tema: energias do final do mês e do ano (a Cruz e o Imperador; mensagem dos anjos).
--
-- Modelo: ceu-novembro-2026.sql. A grelha semanal (`schedule`) continua inativa;
-- as emissões vão para `schedule_dates`. Garante o evento ativo e as linhas
-- semanais desligadas (no-op se já estiverem). Idempotente.
BEGIN;

UPDATE events
SET is_active = true
WHERE id = '7e0a2799-f6f6-4d7f-8d59-6edbe2dd291b';

UPDATE schedule
SET is_active = false
WHERE event_id = '7e0a2799-f6f6-4d7f-8d59-6edbe2dd291b'
  AND is_active;

INSERT INTO schedule_dates (event_id, event_date, time, end_time, is_all_day, is_active)
SELECT '7e0a2799-f6f6-4d7f-8d59-6edbe2dd291b', d.dt, TIME '10:30', TIME '10:45', false, true
FROM (VALUES (DATE '2026-12-14'), (DATE '2026-12-16'), (DATE '2026-12-18')) AS d(dt)
ON CONFLICT (event_id, event_date, time) DO UPDATE
  SET end_time = EXCLUDED.end_time, is_active = true;

COMMIT;
