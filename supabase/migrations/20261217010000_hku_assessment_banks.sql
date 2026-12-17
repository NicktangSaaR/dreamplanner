-- HKU Online Academic and Language Assessment practice (format from HKU's invitation email):
-- Mathematics (40), Physics (40), English Language Proficiency (30),
-- English Speaking (30), plus a full simulation. Reference answers are kept in the question
-- description and shown on the review page. Practice questions, not real past questions.

insert into public.mock_interview_questions (id, kind, title, description, is_active, is_system, preparation_time, response_time)
values ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'pool', '港大入学评估 · 数学（选择与简答）', '港大入学评估 · 数学：40 题选择题和简答题（代数、函数、数列、二项式、微积分、三角、向量、坐标几何、概率、复数），每题 4.5 分钟，作答后在结果页可看参考答案与解析。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式设计（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）。练习题，非真题。', true, true, 0, 270),
       ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'pool', '港大入学评估 · 物理（选择与简答）', '港大入学评估 · 物理：40 题选择题和简答题（力学、动量与能量、圆周运动、电路、电磁、波与光、热学、近代物理），每题 4.5 分钟，结果页有参考答案与解析。STEM 类专业申请者需完成。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式设计（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）。练习题，非真题。', true, true, 0, 270),
       ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'pool', '港大入学评估 · 英语能力（选择题）', '港大入学评估 · 英语能力：30 道选择题（语法、词汇、连接词、标点、短篇阅读），作答时写出选项字母即可，结果页有答案与解析。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式设计（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）。练习题，非真题。', true, true, 0, 48),
       ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'pool', '港大入学评估 · 英语口语', '港大入学评估 · 英语口语：30 题，每题 1 分钟准备、2 分钟回答，话题涵盖个人经历、教育、科技与社会。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式设计（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）。练习题，非真题。', true, true, 60, 120)
on conflict (id) do nothing;

insert into public.mock_interview_bank_questions (bank_id, title, description, question_type, follow_ups, sort_order)
select v.bank_id::uuid, v.title, v.description, v.question_type, v.follow_ups, v.sort_order from (values
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. If f(x) = 2x² − 3x + 1, what is f(−2)?
A. 3
B. 7
C. 15
D. −1', 'C. f(−2) = 2(4) − 3(−2) + 1 = 8 + 6 + 1 = 15.', 'written', '[]'::jsonb, 1),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Solve 3x − 7 = 2(x + 4).', 'x = 15. Expand: 3x − 7 = 2x + 8, so x = 15.', 'written', '[]'::jsonb, 2),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The roots of x² − 5x + 6 = 0 are:
A. 1 and 6
B. 2 and 3
C. −2 and −3
D. −1 and 6', 'B. x² − 5x + 6 = (x − 2)(x − 3).', 'written', '[]'::jsonb, 3),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Find the range of values of k for which x² + kx + 9 = 0 has two distinct real roots.', 'k < −6 or k > 6. Discriminant k² − 36 > 0.', 'written', '[]'::jsonb, 4),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. Simplify (x³y²)² ÷ (x²y).
A. x⁴y³
B. x⁴y
C. x⁸y³
D. x³y³', 'A. (x³y²)² = x⁶y⁴; divided by x²y gives x⁴y³.', 'written', '[]'::jsonb, 5),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Solve the simultaneous equations x + 2y = 7 and 3x − y = 7.', 'x = 3, y = 2. From the second, y = 3x − 7; substitute: x + 6x − 14 = 7, so x = 3.', 'written', '[]'::jsonb, 6),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. log₂ 32 − log₂ 4 = ?
A. 3
B. 8
C. 28
D. 5', 'A. log₂(32/4) = log₂ 8 = 3.', 'written', '[]'::jsonb, 7),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Solve 2^(x+1) = 48. Give your answer to 3 significant figures.', 'x ≈ 4.58. 2^x = 24, so x = ln 24 / ln 2 ≈ 4.585.', 'written', '[]'::jsonb, 8),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. Which is the inverse function of f(x) = (2x + 3)/5?
A. (5x − 3)/2
B. (5x + 3)/2
C. 5/(2x + 3)
D. (2x − 3)/5', 'A. Set y = (2x + 3)/5, so 5y = 2x + 3 and x = (5y − 3)/2.', 'written', '[]'::jsonb, 9),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. f(x) = x² + 1 and g(x) = 3x − 2. Find f(g(1)) and g(f(1)).', 'f(g(1)) = f(1) = 2; g(f(1)) = g(2) = 4.', 'written', '[]'::jsonb, 10),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The 10th term of the arithmetic sequence 4, 7, 10, … is:
A. 31
B. 34
C. 37
D. 30', 'A. a + 9d = 4 + 27 = 31.', 'written', '[]'::jsonb, 11),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Find the sum to infinity of the geometric series 12 + 6 + 3 + …', '24. a = 12, r = 1/2, sum = 12 / (1 − 1/2) = 24.', 'written', '[]'::jsonb, 12),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The sum of the first 20 positive integers is:
A. 200
B. 210
C. 190
D. 420', 'B. n(n + 1)/2 = 20 × 21 / 2 = 210.', 'written', '[]'::jsonb, 13),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Expand (1 + 2x)⁴ fully.', '1 + 8x + 24x² + 32x³ + 16x⁴.', 'written', '[]'::jsonb, 14),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The coefficient of x³ in (2 + x)⁵ is:
A. 10
B. 20
C. 40
D. 80', 'C. C(5,3) × 2² = 10 × 4 = 40.', 'written', '[]'::jsonb, 15),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Differentiate y = 3x⁴ − 2x² + 5x − 7.', 'dy/dx = 12x³ − 4x + 5.', 'written', '[]'::jsonb, 16),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The gradient of y = x³ − 3x at x = 2 is:
A. 9
B. 6
C. 12
D. 2', 'A. dy/dx = 3x² − 3 = 12 − 3 = 9.', 'written', '[]'::jsonb, 17),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Find the coordinates of the stationary points of y = x³ − 3x² and state whether each is a maximum or minimum.', '(0, 0) is a maximum and (2, −4) is a minimum. dy/dx = 3x² − 6x = 0 gives x = 0 or 2; d²y/dx² = 6x − 6 is −6 at x = 0 and 6 at x = 2.', 'written', '[]'::jsonb, 18),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. ∫ (6x² + 4x) dx = ?
A. 12x + 4 + C
B. 2x³ + 2x² + C
C. 3x³ + 2x² + C
D. 2x³ + 4x² + C', 'B. 6x³/3 + 4x²/2 = 2x³ + 2x².', 'written', '[]'::jsonb, 19),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Evaluate ∫₀² (3x² + 1) dx.', '10. [x³ + x] from 0 to 2 = 8 + 2 = 10.', 'written', '[]'::jsonb, 20),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Find the area enclosed between y = x² and y = 4.', '32/3. The curves meet at x = ±2; area = ∫₋₂² (4 − x²) dx = 16 − 16/3 = 32/3.', 'written', '[]'::jsonb, 21),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The derivative of sin(2x) is:
A. cos(2x)
B. 2cos(2x)
C. −2cos(2x)
D. ½cos(2x)', 'B. Chain rule.', 'written', '[]'::jsonb, 22),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Differentiate y = x²eˣ.', 'dy/dx = 2xeˣ + x²eˣ = xeˣ(x + 2), by the product rule.', 'written', '[]'::jsonb, 23),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. If sin θ = 3/5 and θ is acute, then cos θ = ?
A. 4/5
B. 3/4
C. 5/4
D. 2/5', 'A. cos θ = √(1 − 9/25) = 4/5.', 'written', '[]'::jsonb, 24),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Solve 2 sin x = 1 for 0° ≤ x ≤ 360°.', 'x = 30° or 150°.', 'written', '[]'::jsonb, 25),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The period of y = sin(3x) in radians is:
A. 3π
B. 2π/3
C. π/3
D. 6π', 'B. Period = 2π / 3.', 'written', '[]'::jsonb, 26),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. In triangle ABC, a = 7, b = 5 and angle C = 60°. Find c.', 'c = √39 ≈ 6.24. c² = 49 + 25 − 2(7)(5)(½) = 39.', 'written', '[]'::jsonb, 27),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. Convert 135° to radians.
A. 3π/4
B. 2π/3
C. 5π/6
D. 3π/2', 'A. 135 × π/180 = 3π/4.', 'written', '[]'::jsonb, 28),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Vectors a = (3, 4) and b = (1, −2). Find |a| and the dot product a·b.', '|a| = 5; a·b = 3 − 8 = −5.', 'written', '[]'::jsonb, 29),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. The line through (1, 2) and (3, 8) has gradient:
A. 2
B. 3
C. 6
D. 1/3', 'B. (8 − 2) / (3 − 1) = 3.', 'written', '[]'::jsonb, 30),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Find the centre and radius of the circle x² + y² − 6x + 4y − 3 = 0.', 'Centre (3, −2), radius 4. (x − 3)² + (y + 2)² = 3 + 9 + 4 = 16.', 'written', '[]'::jsonb, 31),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. A fair die is rolled twice. The probability that the total is 7 is:
A. 1/12
B. 1/6
C. 7/36
D. 1/3', 'B. 6 favourable outcomes out of 36.', 'written', '[]'::jsonb, 32),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. A bag has 4 red and 6 blue balls. Two are drawn without replacement. Find the probability that both are red.', '2/15. (4/10) × (3/9) = 12/90.', 'written', '[]'::jsonb, 33),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. How many ways can 5 different books be arranged on a shelf?
A. 25
B. 60
C. 120
D. 3125', 'C. 5! = 120.', 'written', '[]'::jsonb, 34),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. The mean of five numbers is 8. Four of them are 5, 7, 9 and 10. Find the fifth number.', '9. Total = 40; 40 − 31 = 9.', 'written', '[]'::jsonb, 35),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. If z = 3 + 4i, then |z| = ?
A. 5
B. 7
C. 25
D. 1', 'A. √(9 + 16) = 5.', 'written', '[]'::jsonb, 36),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Write (2 + i)(3 − 2i) in the form a + bi.', '8 − i. 6 − 4i + 3i − 2i² = 6 − i + 2 = 8 − i.', 'written', '[]'::jsonb, 37),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. Solve |2x − 3| < 5.', '−1 < x < 4.', 'written', '[]'::jsonb, 38),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Multiple choice. Which function is increasing for all real x?
A. y = x²
B. y = e^(−x)
C. y = x³ + x
D. y = sin x', 'C. Its derivative 3x² + 1 is always positive.', 'written', '[]'::jsonb, 39),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91', 'Short answer. A population grows by 5% each year. Starting at 2,000, how many years until it first exceeds 3,000?', '9 years. 2000 × 1.05ⁿ > 3000 gives n > ln 1.5 / ln 1.05 ≈ 8.3.', 'written', '[]'::jsonb, 40),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A car accelerates uniformly from rest to 20 m/s in 5 s. Its acceleration is:
A. 2 m/s²
B. 4 m/s²
C. 5 m/s²
D. 100 m/s²', 'B. a = 20 / 5 = 4 m/s².', 'written', '[]'::jsonb, 1),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Using the car above, how far does it travel in those 5 s?', '50 m. s = ½at² = ½ × 4 × 25, or average speed 10 m/s × 5 s.', 'written', '[]'::jsonb, 2),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A ball is dropped from rest. Ignoring air resistance (g = 10 m/s²), its speed after 3 s is:
A. 10 m/s
B. 15 m/s
C. 30 m/s
D. 45 m/s', 'C. v = gt = 30 m/s.', 'written', '[]'::jsonb, 3),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A stone is thrown horizontally at 15 m/s from a 20 m high cliff. How long does it take to land, and how far from the base of the cliff? (g = 10 m/s²)', '2 s and 30 m. 20 = ½ × 10 × t² gives t = 2 s; horizontal distance = 15 × 2.', 'written', '[]'::jsonb, 4),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A net force of 12 N acts on a 3 kg mass. Its acceleration is:
A. 36 m/s²
B. 4 m/s²
C. 0.25 m/s²
D. 9 m/s²', 'B. a = F/m = 4 m/s².', 'written', '[]'::jsonb, 5),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A 2 kg box is pulled across a floor by a 10 N horizontal force. Friction is 4 N. Find the acceleration.', '3 m/s². Net force 6 N; a = 6 / 2.', 'written', '[]'::jsonb, 6),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. Which quantity is a vector?
A. Speed
B. Mass
C. Momentum
D. Energy', 'C.', 'written', '[]'::jsonb, 7),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A 1,000 kg car moving at 10 m/s collides with and sticks to a stationary 1,500 kg car. Find their common velocity.', '4 m/s. Momentum: 10,000 = 2,500v.', 'written', '[]'::jsonb, 8),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. The kinetic energy of a 2 kg object moving at 3 m/s is:
A. 3 J
B. 6 J
C. 9 J
D. 18 J', 'C. ½ × 2 × 9 = 9 J.', 'written', '[]'::jsonb, 9),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A 50 kg student climbs 4 m of stairs in 5 s. Find the gain in potential energy and her average power. (g = 10 m/s²)', '2,000 J and 400 W. mgh = 50 × 10 × 4; P = 2000 / 5.', 'written', '[]'::jsonb, 10),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. An object moves in a circle at constant speed. Which statement is true?
A. Its velocity is constant
B. Its acceleration is zero
C. Its acceleration points towards the centre
D. No net force acts on it', 'C. Centripetal acceleration v²/r points to the centre.', 'written', '[]'::jsonb, 11),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A 0.5 kg ball on a string moves in a horizontal circle of radius 2 m at 4 m/s. Find the tension (ignore gravity).', '4 N. F = mv²/r = 0.5 × 16 / 2.', 'written', '[]'::jsonb, 12),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A uniform 4 m plank is supported at its centre. A 30 N weight sits 1 m from the centre. To balance it, a 20 N weight must be placed on the other side at a distance of:
A. 0.67 m
B. 1.5 m
C. 2 m
D. 1 m', 'B. 30 × 1 = 20 × d, so d = 1.5 m.', 'written', '[]'::jsonb, 13),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A spring stretches 0.05 m under a 2 N load. Find its spring constant and the energy stored.', 'k = 40 N/m; energy = ½kx² = ½ × 40 × 0.0025 = 0.05 J.', 'written', '[]'::jsonb, 14),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. Two 6 Ω resistors in parallel have a combined resistance of:
A. 12 Ω
B. 6 Ω
C. 3 Ω
D. 1.5 Ω', 'C.', 'written', '[]'::jsonb, 15),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A 12 V battery is connected to a 4 Ω resistor in series with a 2 Ω resistor. Find the current and the voltage across the 4 Ω resistor.', '2 A and 8 V. I = 12 / 6; V = 2 × 4.', 'written', '[]'::jsonb, 16),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A 60 W lamp runs for 2 hours. The energy used is:
A. 120 J
B. 432,000 J
C. 7,200 J
D. 30 J', 'B. 60 × 7,200 s = 432,000 J.', 'written', '[]'::jsonb, 17),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A wire has resistance 8 Ω. What is the resistance of a wire of the same material that is twice as long and has twice the cross-sectional area?', '8 Ω. R ∝ L/A, and both double.', 'written', '[]'::jsonb, 18),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. The charge passing a point when a 3 A current flows for 1 minute is:
A. 3 C
B. 20 C
C. 180 C
D. 0.05 C', 'C. Q = It = 3 × 60.', 'written', '[]'::jsonb, 19),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A battery of EMF 9 V and internal resistance 1 Ω is connected to a 2 Ω resistor. Find the current and the terminal voltage.', '3 A and 6 V. I = 9 / 3; terminal voltage = 3 × 2.', 'written', '[]'::jsonb, 20),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A wire carrying a current lies in a magnetic field. The force on it is greatest when the wire is:
A. parallel to the field
B. perpendicular to the field
C. at 45° to the field
D. The force is the same at any angle', 'B. F = BIL sin θ.', 'written', '[]'::jsonb, 21),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A 0.2 m wire carrying 5 A lies perpendicular to a 0.3 T magnetic field. Find the force on it.', '0.3 N. F = BIL = 0.3 × 5 × 0.2.', 'written', '[]'::jsonb, 22),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A transformer has 100 turns on the primary and 500 on the secondary. With 230 V input, the output voltage is:
A. 46 V
B. 230 V
C. 1,150 V
D. 500 V', 'C. 230 × 5.', 'written', '[]'::jsonb, 23),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Why does a transformer not work with a steady direct current?', 'A transformer needs a changing magnetic flux to induce an EMF in the secondary coil (Faraday''s law). Steady DC produces a constant flux, so no EMF is induced.', 'written', '[]'::jsonb, 24),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A wave has frequency 50 Hz and wavelength 4 m. Its speed is:
A. 12.5 m/s
B. 54 m/s
C. 200 m/s
D. 0.08 m/s', 'C. v = fλ.', 'written', '[]'::jsonb, 25),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Light travels from air into glass (refractive index 1.5) at an angle of incidence of 30°. Find the angle of refraction.', 'About 19.5°. sin r = sin 30° / 1.5 = 1/3.', 'written', '[]'::jsonb, 26),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. Total internal reflection can occur when light travels:
A. from air into water
B. from glass into air
C. from air into glass
D. through a vacuum', 'B. It needs light going into a less dense medium beyond the critical angle.', 'written', '[]'::jsonb, 27),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Explain why two loudspeakers playing the same note can produce quiet spots in a room.', 'Interference: where the path difference is an odd number of half-wavelengths, the waves arrive in antiphase and cancel (destructive interference).', 'written', '[]'::jsonb, 28),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. Which of these is a longitudinal wave?
A. Light
B. Sound in air
C. A wave on a guitar string
D. Radio waves', 'B.', 'written', '[]'::jsonb, 29),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. An object is placed 30 cm from a converging lens of focal length 10 cm. Find the image distance and magnification.', '15 cm, magnification 0.5 (real, inverted). 1/v = 1/10 − 1/30 = 1/15.', 'written', '[]'::jsonb, 30),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. 2 kg of water (specific heat capacity 4,200 J/kg°C) is heated from 20°C to 70°C. The energy needed is:
A. 84,000 J
B. 420,000 J
C. 168,000 J
D. 588,000 J', 'B. 2 × 4,200 × 50.', 'written', '[]'::jsonb, 31),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Why does sweating cool the body?', 'Evaporation needs latent heat. The fastest-moving water molecules escape, taking energy from the skin, which lowers its temperature.', 'written', '[]'::jsonb, 32),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A gas at constant temperature has its volume halved. Its pressure:
A. halves
B. stays the same
C. doubles
D. quadruples', 'C. Boyle''s law, pV = constant.', 'written', '[]'::jsonb, 33),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Convert 27°C to kelvin, and explain what absolute zero means.', '300 K. Absolute zero (0 K, −273°C) is the lowest possible temperature, at which particles have the minimum possible energy.', 'written', '[]'::jsonb, 34),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. A radioactive sample has a half-life of 3 days. After 9 days, the fraction remaining is:
A. 1/3
B. 1/6
C. 1/8
D. 1/9', 'C. Three half-lives: (1/2)³.', 'written', '[]'::jsonb, 35),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. In alpha decay, what happens to the mass number and atomic number of the nucleus?', 'The mass number falls by 4 and the atomic number by 2 (a helium-4 nucleus is emitted).', 'written', '[]'::jsonb, 36),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. In the photoelectric effect, increasing the intensity of the light (above the threshold frequency) increases:
A. the maximum kinetic energy of the electrons
B. the number of electrons emitted per second
C. the threshold frequency
D. the work function', 'B.', 'written', '[]'::jsonb, 37),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. Find the energy of a photon of wavelength 500 nm. (h = 6.6 × 10⁻³⁴ J s, c = 3.0 × 10⁸ m/s)', 'About 4.0 × 10⁻¹⁹ J. E = hc/λ = (6.6 × 10⁻³⁴ × 3 × 10⁸) / (5 × 10⁻⁷).', 'written', '[]'::jsonb, 38),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Multiple choice. The SI unit of electric field strength is:
A. N/C
B. C/N
C. J/C
D. V·m', 'A. (V/m is equivalent.)', 'written', '[]'::jsonb, 39),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92', 'Short answer. A satellite orbits closer to the Earth. Explain whether its orbital speed is greater or smaller than a satellite further out.', 'Greater. Gravity provides the centripetal force: GMm/r² = mv²/r, so v = √(GM/r), which increases as r decreases.', 'written', '[]'::jsonb, 40),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: The results of the experiment ___ surprising.
A. was
B. were
C. is
D. has been', 'B. The subject is plural (results).', 'written', '[]'::jsonb, 1),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: Neither the teacher nor the students ___ aware of the change.
A. was
B. were
C. is
D. has', 'B. With ''neither … nor'', the verb agrees with the nearer subject (students).', 'written', '[]'::jsonb, 2),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the best word: The new policy had a significant ___ on student behaviour.
A. affect
B. effect
C. effort
D. affection', 'B. ''Effect'' is the noun.', 'written', '[]'::jsonb, 3),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct form: If I ___ more time, I would have finished the essay.
A. have
B. had
C. had had
D. would have', 'C. Third conditional.', 'written', '[]'::jsonb, 4),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the word closest in meaning to ''meticulous''.
A. careless
B. very careful
C. quick
D. generous', 'B.', 'written', '[]'::jsonb, 5),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the word closest in meaning to ''ambiguous''.
A. clear
B. ambitious
C. open to more than one meaning
D. hostile', 'C.', 'written', '[]'::jsonb, 6),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: She has lived in Hong Kong ___ 2019.
A. for
B. since
C. from
D. during', 'B.', 'written', '[]'::jsonb, 7),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct sentence.
A. Each of the students have a laptop.
B. Each of the students has a laptop.
C. Each of the student has a laptop.
D. Each students has a laptop.', 'B.', 'written', '[]'::jsonb, 8),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the best linking word: The experiment was carefully designed; ___, the results were inconclusive.
A. therefore
B. moreover
C. nevertheless
D. similarly', 'C. It introduces a contrast.', 'written', '[]'::jsonb, 9),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: The professor asked us to ___ our findings in a short report.
A. summary
B. summarise
C. summarily
D. summation', 'B. A verb is needed.', 'written', '[]'::jsonb, 10),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the word that is the opposite of ''scarce''.
A. rare
B. plentiful
C. expensive
D. small', 'B.', 'written', '[]'::jsonb, 11),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct form: By the time we arrived, the lecture ___.
A. already started
B. has already started
C. had already started
D. is already starting', 'C. Past perfect for the earlier past action.', 'written', '[]'::jsonb, 12),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: There are ___ students in the lab than last year.
A. less
B. fewer
C. little
D. least', 'B. ''Fewer'' with countable nouns.', 'written', '[]'::jsonb, 13),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct preposition: The theory is based ___ several assumptions.
A. in
B. at
C. on
D. with', 'C.', 'written', '[]'::jsonb, 14),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the best word: The data ___ that temperatures have risen steadily.
A. suggest
B. suggestion
C. suggestive
D. suggesting', 'A. A verb is needed (''data suggest'' or ''data suggests'' are both used; only A is a verb form here).', 'written', '[]'::jsonb, 15),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correctly punctuated sentence.
A. Its a difficult problem, but it''s solvable.
B. It''s a difficult problem, but its solvable.
C. It''s a difficult problem, but it''s solvable.
D. Its a difficult problem but its solvable.', 'C. ''It''s'' = ''it is''.', 'written', '[]'::jsonb, 16),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the word closest in meaning to ''mitigate''.
A. make worse
B. make less severe
C. measure
D. avoid completely', 'B.', 'written', '[]'::jsonb, 17),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct form: The bridge ___ in 1998.
A. built
B. was built
C. has built
D. was building', 'B. Passive voice.', 'written', '[]'::jsonb, 18),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: I''m not used to ___ up so early.
A. get
B. getting
C. got
D. be getting', 'B. ''Be used to'' + -ing.', 'written', '[]'::jsonb, 19),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the best word: Her argument was ___; nobody could find a flaw in it.
A. compelling
B. compelled
C. compulsory
D. complementary', 'A.', 'written', '[]'::jsonb, 20),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Reading. ''Although renewable energy now supplies a growing share of electricity, most of the world''s total energy still comes from fossil fuels, because transport, heating and industry are harder to electrify.'' Which statement is supported?
A. Renewables supply most of the world''s energy.
B. Electricity is the only form of energy used.
C. Some sectors are harder to switch away from fossil fuels.
D. Fossil fuels are no longer used for electricity.', 'C.', 'written', '[]'::jsonb, 21),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Reading. ''The researchers caution that their sample was small and drawn from a single city, so the findings may not apply more widely.'' The researchers are:
A. confident their results apply everywhere
B. admitting a limitation of their study
C. criticising other researchers
D. rejecting their own results', 'B.', 'written', '[]'::jsonb, 22),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Reading. ''Far from being a waste of time, boredom may encourage creativity, giving the mind space to wander and make new connections.'' The writer''s view of boredom is that it:
A. is always harmful
B. can have benefits
C. should be avoided
D. causes stress', 'B.', 'written', '[]'::jsonb, 23),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: The committee could not reach a decision, ___ the meeting was postponed.
A. so
B. but
C. although
D. unless', 'A.', 'written', '[]'::jsonb, 24),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct form: She suggested that he ___ a doctor.
A. sees
B. see
C. to see
D. seeing', 'B. Subjunctive after ''suggest that'' (formal); ''should see'' is also correct.', 'written', '[]'::jsonb, 25),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the word closest in meaning to ''inevitable''.
A. unlikely
B. certain to happen
C. invisible
D. avoidable', 'B.', 'written', '[]'::jsonb, 26),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct word: This is the student ___ project won the prize.
A. who
B. whom
C. whose
D. which', 'C.', 'written', '[]'::jsonb, 27),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the sentence with correct word order.
A. Rarely I have seen such a result.
B. Rarely have I seen such a result.
C. Rarely I seen have such a result.
D. I rarely have seen such result.', 'B. Inversion after a negative adverb.', 'written', '[]'::jsonb, 28),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the best word: The scientist''s claims were ___ by later experiments, which showed the opposite.
A. confirmed
B. refuted
C. repeated
D. inspired', 'B.', 'written', '[]'::jsonb, 29),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93', 'Choose the correct form: Not only ___ the exam, but she also got the highest score.
A. she passed
B. did she pass
C. she did pass
D. passed she', 'B.', 'written', '[]'::jsonb, 30),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Describe a scientific discovery or invention that you think has changed the world the most. Explain why.', null, 'video', '[]'::jsonb, 1),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Some people believe that students should specialise early, while others think a broad education is better. What is your view?', null, 'video', '[]'::jsonb, 2),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Talk about a teacher who has influenced you. What did they do, and how did it affect you?', null, 'video', '[]'::jsonb, 3),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Should universities make all courses available free online? Give reasons for your answer.', null, 'video', '[]'::jsonb, 4),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Describe a problem in your community and suggest how science or technology could help solve it.', null, 'video', '[]'::jsonb, 5),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Is it more important to be good at teamwork or to be able to work independently? Explain with examples.', null, 'video', '[]'::jsonb, 6),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Talk about a book, film or documentary that made you think differently about something.', null, 'video', '[]'::jsonb, 7),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Do you think artificial intelligence will make people more or less creative? Explain.', null, 'video', '[]'::jsonb, 8),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Describe a time you had to learn something difficult. How did you manage it?', null, 'video', '[]'::jsonb, 9),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Some say space exploration is a waste of money. Do you agree or disagree? Why?', null, 'video', '[]'::jsonb, 10),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Why do you want to study at the University of Hong Kong, and what do you hope to contribute?', null, 'video', '[]'::jsonb, 11),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Should mobile phones be banned in schools? Give your opinion and reasons.', null, 'video', '[]'::jsonb, 12),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Talk about an experiment or project you are proud of. What did you learn from it?', null, 'video', '[]'::jsonb, 13),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'What is the biggest challenge facing young people today, and how could it be addressed?', null, 'video', '[]'::jsonb, 14),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Describe a place you would like to visit and explain why.', null, 'video', '[]'::jsonb, 15),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Should governments prioritise economic growth or environmental protection? Explain your view.', null, 'video', '[]'::jsonb, 16),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'How has the internet changed the way students learn? Are the changes mostly positive?', null, 'video', '[]'::jsonb, 17),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Talk about a famous scientist you admire and explain what we can learn from them.', null, 'video', '[]'::jsonb, 18),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Is it better to live in a big city or a small town? Give reasons.', null, 'video', '[]'::jsonb, 19),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Describe a skill you would like to learn and explain how it would help you.', null, 'video', '[]'::jsonb, 20),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Do you think exams are a fair way to measure students'' ability? Explain.', null, 'video', '[]'::jsonb, 21),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Should people be allowed to use AI tools to write university assignments? Why or why not?', null, 'video', '[]'::jsonb, 22),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Talk about a time you worked with others to solve a problem.', null, 'video', '[]'::jsonb, 23),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'What qualities make a good scientist? Explain using examples.', null, 'video', '[]'::jsonb, 24),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Some people think that physics is only useful for scientists. Do you agree?', null, 'video', '[]'::jsonb, 25),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Describe an everyday object and explain the science behind how it works.', null, 'video', '[]'::jsonb, 26),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Should public transport be free? Give your reasons.', null, 'video', '[]'::jsonb, 27),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'How would you explain the importance of your favourite subject to someone who dislikes it?', null, 'video', '[]'::jsonb, 28),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Talk about a goal you have for the next five years and how you plan to achieve it.', null, 'video', '[]'::jsonb, 29),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94', 'Do you think people today are too dependent on technology? Explain your view.', null, 'video', '[]'::jsonb, 30)
) as v(bank_id, title, description, question_type, follow_ups, sort_order)
where not exists (select 1 from public.mock_interview_bank_questions b where b.bank_id = v.bank_id::uuid and b.title = v.title);

insert into public.mock_interview_questions (id, kind, title, school, program, description, is_active, is_system, preparation_time, response_time, blueprint, sim_shuffle, sim_retakes)
values ('e5c6d7f8-0015-4a9b-8c0d-4e5f6a7b8c95', 'school', 'HKU · Online Academic and Language Assessment (STEM)', 'The University of Hong Kong', 'Online Academic and Language Assessment', 'HKU Online Academic and Language Assessment practice, in the format of HKU''s invitation email: Mathematics (10 multiple-choice and short-answer questions, 45 minutes), Physics (10 questions, 45 minutes), English Language Proficiency (multiple choice, 20 minutes) and English Speaking (1 minute to prepare, 2 minutes to speak). Here each maths and physics question has 4.5 minutes. Type your answers; reference answers appear on the review page. Practice questions, not real past questions.', true, true, 0, 270, '[{"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c91", "combined": false, "response": 270, "question_type": "written"}, {"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c92", "combined": false, "response": 270, "question_type": "written"}, {"prep": 0, "count": 25, "pool_id": "e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c93", "combined": false, "response": 48, "question_type": "written"}, {"prep": 60, "count": 1, "pool_id": "e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c94", "combined": false, "response": 120, "question_type": "video"}]'::jsonb, false, 0)
on conflict (id) do nothing;
