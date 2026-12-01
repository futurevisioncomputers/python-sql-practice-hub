# Python & SQL Practice Hub (Free Browser Playground)

A curated collection of beginner-to-intermediate Python (`pandas`, `NumPy`, `matplotlib`) and SQL practice exercises with instant browser execution — **no installation or sign-up required**.

[![Run in NerdIT Playground](https://img.shields.io/badge/Run_in-NerdIT_Playground-0d9488?style=for-the-badge)](https://nerdit.in/playground)
[![Interactive Cheatsheet](https://img.shields.io/badge/Interactive-Python_%26_SQL_Cheatsheet-1e293b?style=for-the-badge)](https://nerdit.in/cheatsheet)

## Quick Links
- **Browser Playground (Python + SQLite):** https://nerdit.in/playground
- **Interactive Cheatsheet:** https://nerdit.in/cheatsheet
- **Free Courses with Optional Verified Certificates:** https://nerdit.in/courses

## SQL Practice Exercises (Pre-Seeded Tables)
Tables available in [NerdIT SQL Playground](https://nerdit.in/playground?lang=sql):
- `students(id, name, city)`
- `enrolments(student_id, course, score)`

1. **Average score per city:**
   ```sql
   SELECT s.city, COUNT(*) AS enrolments, ROUND(AVG(e.score), 1) AS avg_score
   FROM students s
   JOIN enrolments e ON e.student_id = s.id
   GROUP BY s.city
   ORDER BY avg_score DESC;
   ```
2. **Courses with 2+ learners:**
   ```sql
   SELECT course, COUNT(*) AS learners, AVG(score) AS avg_score
   FROM enrolments
   GROUP BY course
   HAVING COUNT(*) >= 2;
   ```

## Python & Pandas Practice
Run directly in [NerdIT Python Playground](https://nerdit.in/playground):
```python
import pandas as pd
df = pd.DataFrame({"city": ["Mumbai", "Pune", "Mumbai"], "sales": [120, 90, 150]})
print(df.groupby("city")["sales"].agg(["count", "sum", "mean"]))
```

## License
MIT — Maintained by [NerdIT (Future Vision Computers)](https://nerdit.in).
