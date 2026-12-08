-- Stage 4: Manual SQL exploration against tasks.db
-- Verified live alongside GET /tasks with no server restart.

-- 1. List every task
SELECT * FROM tasks;
-- Returned: [(1, 'Learn Python', 0), (2, 'Learn FastAPI', 0), (3, 'Build CRUD API', 1)]

-- 2. Show only completed tasks
SELECT * FROM tasks WHERE done = 1;
-- Returned: [(3, 'Build CRUD API', 1)]

-- 3. Count all tasks
SELECT COUNT(*) FROM tasks;
-- Returned: (3,)

-- 4. Mark every task as completed (reflected immediately in GET /tasks)
UPDATE tasks SET done = 1;
-- GET /tasks returned all 3 tasks with "done": true

-- 5. Delete all completed tasks (reflected immediately in GET /tasks)
DELETE FROM tasks WHERE done = 1;
-- SELECT COUNT(*) FROM tasks; returned (0,) and GET /tasks returned []
