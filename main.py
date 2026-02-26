import sqlite3
from pathlib import Path

DB_NAME = "students.db"

def run_sql_file(cur, filename: str):
    sql = Path(filename).read_text(encoding="utf-8")
    cur.executescript(sql)

def main():
    conn = sqlite3.connect(DB_NAME)
    conn.execute("PRAGMA foreign_keys = ON;")
    cur = conn.cursor()

    # Create tables
    run_sql_file(cur, "schema.sql")

    # Clear old data (so re-running doesn't duplicate)
    cur.executescript("""
    DELETE FROM grades;
    DELETE FROM registered_courses;
    DELETE FROM student;
    """)

    # Insert seed data
    run_sql_file(cur, "seed.sql")
    conn.commit()

    print("✅ Database created and seeded:", DB_NAME)

    # 1) Max grade + corresponding course for each student
    print("\n--- MAX GRADE PER STUDENT (with course) ---")
    q1 = """
    SELECT g.student_id, g.course_id, g.grade
    FROM grades g
    JOIN (
      SELECT student_id, MAX(grade) AS max_grade
      FROM grades
      GROUP BY student_id
    ) m
    ON g.student_id = m.student_id AND g.grade = m.max_grade
    ORDER BY g.student_id;
    """
    for row in cur.execute(q1):
        print(row)

    # 2) Average grade for each student
    print("\n--- AVERAGE GRADE PER STUDENT ---")
    q2 = """
    SELECT student_id, ROUND(AVG(grade), 2) AS avg_grade
    FROM grades
    GROUP BY student_id
    ORDER BY student_id;
    """
    for row in cur.execute(q2):
        print(row)

    conn.close()

if __name__ == "__main__":
    main()