-- 1
select t.teacher_name,count(c.course_id) as so_luong_khoa_hoc
from teachers t
left join courses c on t.teacher_id = c.teacher_id
group by t.teacher_id, t.teacher_name;

-- 2
select c.course_name,sum(p.amount) as tong_doanh_thu
from courses c
left join payments p on c.course_id = p.course_id
group by c.course_id, c.course_name;

-- 3
select s.student_name,e.semester,count(e.course_id) as so_mon_hoc
from enrollments e
join students s on e.student_id = s.student_id
group by s.student_id, s.student_name, e.semester
having count(e.course_id) >= 3;

-- 4
select c.course_name,avg(g.score) as diem_trung_binh
from courses c
join grades g on c.course_id = g.course_id
group by c.course_id, c.course_name
having avg(g.score) < 5.0;
