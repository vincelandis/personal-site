WITH new_wish AS (
  SELECT
    400 AS priority,
    1 AS total_wanted,
    --
    'bluetooth air tracker tags'::text AS name,
    --
    'https://www.amazon.com/Bluetooth-Pack%EF%BC%8CCompatible-Replaceable-Waterproof-Backpacks/dp/B0H9PTP5MF/ref=sr_1_12?crid=275LGZH368OGT&dib=eyJ2IjoiMSJ9.9VFwKjX-7u4CwXT6KX4dolih0dPVdP4iv2FS0LJb2cs03TkHNiJUturPRyxiTqsPp5KPmmZchuqyBeOCT4bOmkwBEm1Jh6GE9mtH1AALTKkfyMfz0t_myfbGYpX3VF2ucfKBeNeFEFjFNwT1nzFPUKeZMf_hAZcnOhyOw8v03ZELMKjQQNxt6Ig2AzqJv_wFtva7JlAcUkeI_RI3H1Q6XMzkwtFNe31DeyFVWr2w7DA.7e_V7dXB34la6-xQnLJ-7JiPuUnARsgwbjBEOn-B1OA&dib_tag=se&keywords=air%2Btag&qid=1796587785&sprefix=air%2Bta%2Caps%2C181&sr=8-12&th=1'::text AS link,
    --
    'https://m.media-amazon.com/images/W/BW_MEDIAX_AVIF_MEASUREMENT_1306696-T4/images/I/71XQ3hl6VmL._AC_SL1500_.jpg'::text AS image_address,
    --
    false AS hidden
),
existing AS (
  SELECT w.id, w.name
  FROM wish AS w
  CROSS JOIN new_wish AS n
  WHERE lower(w.name) = lower(n.name)
),
inserted AS (
  INSERT INTO wish (id, priority, total_wanted, name, link, image_address, hidden)
  SELECT
    (SELECT COALESCE(MAX(id), 0) + 1 FROM wish WHERE id < 5000),
    n.priority,
    n.total_wanted,
    lower(n.name),
    n.link,
    n.image_address,
    n.hidden
  FROM new_wish AS n
  WHERE NOT EXISTS (SELECT 1 FROM existing)
  RETURNING id, name
)
SELECT 'inserted' AS result, id, name
FROM inserted

UNION ALL

SELECT 'already exists' AS result, id, name
FROM existing
ORDER BY id;
