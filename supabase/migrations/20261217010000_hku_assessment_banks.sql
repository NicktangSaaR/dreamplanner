-- HKU Online Academic and Language Assessment practice (format from HKU's invitation email), in three levels:
-- basic (similar to Multi-faceted Excellence Scheme mock papers), standard (A-level / IB) and advanced (AP).
-- 293 questions; reference answers are kept in the question description and shown on the review page.
-- Practice questions, not real past questions.

insert into public.mock_interview_questions (id, kind, title, description, is_active, is_system, preparation_time, response_time)
values
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'pool', '港大入学评估 · 数学（基础）', '40 题选择与填空，难度参考坊间「多元卓越计划」模拟卷：方程、数列、指数对数、概率统计、几何、函数基础。每题 2.5 分钟。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 150),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'pool', '港大入学评估 · 数学（标准）', '40 题选择与简答，A-level / IB 难度：代数、函数、数列、二项式、微积分入门、三角、向量、圆、概率、复数。每题 4.5 分钟。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 270),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'pool', '港大入学评估 · 数学（冲高 · AP 难度）', '40 题，AP Calculus BC 难度：极限、求导与隐函数、相关变化率、最值、积分技巧、旋转体体积、微分方程、级数、参数方程、归纳法、矩阵、复数根、概率分布。每题 4.5 分钟。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 270),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'pool', '港大入学评估 · 物理（基础）', '30 题选择与填空，初中到高一难度：运动、力、能量、波、光、电路、热、原子。每题 2.5 分钟。STEM 类专业申请者需完成物理部分。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 150),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'pool', '港大入学评估 · 物理（标准）', '40 题选择与简答，A-level 难度：力学、动量与能量、圆周运动、电路、电磁、波与光、热学、近代物理。每题 4.5 分钟。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 270),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'pool', '港大入学评估 · 物理（冲高 · AP 难度）', '40 题，AP Physics C 难度，以力学为主：抛体、斜面与摩擦、滑轮、圆周运动、功能关系、动量与碰撞、刚体转动与滚动、简谐运动、万有引力，以及电场、电容、磁场、电磁感应。每题 4.5 分钟。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 270),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'pool', '港大入学评估 · 英语能力（选择题）', '30 道选择题（语法、词汇、连接词、标点、短篇阅读），写出选项字母即可。每题 48 秒。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 48),
  ('e5c6d7f8-0018-4a9b-8c0d-4e5f6a7b8c18', 'pool', '港大入学评估 · 英语完形填空', '3 篇完形填空，每篇 12 空，题型参考「多元卓越计划」模拟卷的完形部分。先读 1 分钟文章，再用 8 分钟作答，写出「空号-选项」，如 1-A。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 0, 480),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'pool', '港大入学评估 · 英语口语', '30 题，每题 1 分钟准备、2 分钟回答，话题涵盖个人经历、教育、科技与社会。练习题，非真题。按港大发给申请者的 Online Academic and Language Assessment 邀请邮件格式（数学 45 分钟 10 题、物理 45 分钟 10 题、英语能力 20 分钟选择题、英语口语 1 分钟准备 + 2 分钟回答）设计，作答后在结果页可看参考答案与解析。', true, true, 60, 120)
on conflict (id) do nothing;

insert into public.mock_interview_bank_questions (bank_id, title, description, question_type, follow_ups, sort_order, material, reading_time)
select v.bank_id::uuid, v.title, v.description, v.question_type, v.follow_ups, v.sort_order, v.material, v.reading_time from (values
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. If 3(x − 2) = 2x + 5, then x = ?
A. 7
B. 9
C. 11
D. 13', 'C. 3x − 6 = 2x + 5.', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. The 12th term of the arithmetic sequence 7, 11, 15, … is:
A. 47
B. 51
C. 55
D. 59', 'B. 7 + 11 × 4 = 51.', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. Solve 2^(x+2) = 32.
A. 2
B. 3
C. 4
D. 5', 'B. 2^(x+2) = 2⁵.', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. A bag has 4 red, 5 green and 3 yellow balls. The probability of not drawing green is:
A. 5/12
B. 7/12
C. 1/3
D. 1/4', 'B. 7 of the 12 balls are not green.', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. In a right triangle the legs are 6 and 8. The hypotenuse is:
A. 9
B. 10
C. 12
D. 14', 'B. √(36 + 64).', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. Which line is perpendicular to y = 2x + 1?
A. y = 2x − 3
B. y = −2x + 1
C. y = −½x + 4
D. y = ½x', 'C. Perpendicular gradients multiply to −1.', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. If log₃ x = 4, then x = ?
A. 12
B. 64
C. 81
D. 7', 'C. 3⁴ = 81.', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. The value of i⁶ is:
A. 1
B. −1
C. i
D. −i', 'B. i⁶ = i⁴·i² = −1.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. Expand (2x − 3)(x + 5).
A. 2x² + 7x − 15
B. 2x² + 13x − 15
C. 2x² − 7x − 15
D. 2x² + 7x + 15', 'A. 2x² + 10x − 3x − 15.', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. Solve |3x − 6| = 9.
A. x = 5 only
B. x = 5 or x = −1
C. x = −1 only
D. x = 3 or x = −3', 'B. 3x − 6 = ±9.', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. The mean of 4, 7, 9, 12 and x is 9. Then x = ?
A. 11
B. 12
C. 13
D. 14', 'C. Total 45; 45 − 32 = 13.', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. Which number is prime?
A. 51
B. 57
C. 59
D. 91', 'C. 51 = 3×17, 57 = 3×19, 91 = 7×13.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. The area of a circle of diameter 10 is:
A. 10π
B. 20π
C. 25π
D. 100π', 'C. r = 5.', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. sin 30° + cos 60° = ?
A. 0
B. 1/2
C. 1
D. √3', 'C. ½ + ½.', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Multiple choice. A shirt costs $80 after a 20% discount. Its original price was:
A. $96
B. $100
C. $64
D. $120', 'B. 0.8p = 80.', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. Solve 5x + 7 = 3x − 9: x = ____', '−8.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. In a geometric sequence, a₁ = 2 and r = 3. The 5th term is ____', '162. 2 × 3⁴.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. If tan θ = 1 and θ is acute, θ = ____°', '45.', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The vertex of y = x² − 6x + 5 is at (____, ____)', '(3, −4).', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. Factorise x² − 7x + 12 = ____', '(x − 3)(x − 4).', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The roots of 2x² − 8 = 0 are x = ____', '±2.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The median of 3, 9, 4, 12, 7, 10 is ____', '8. Ordered: 3, 4, 7, 9, 10, 12; median (7 + 9)/2.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. Simplify (3a²b)³ = ____', '27a⁶b³.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. Next term: 2, 6, 12, 20, 30, ____', '42. Differences increase by 2 (n(n + 1)).', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. 5² − 2⁴ = ____', '9.', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The slope of the line through (2, 3) and (6, 11) is ____', '2.', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The number of diagonals of a hexagon is ____', '9. n(n − 3)/2 = 6 × 3 / 2.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The sum of the interior angles of a pentagon is ____°', '540.', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. √50 simplified = ____', '5√2.', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. If f(x) = x² − 1, then f(f(2)) = ____', '8. f(2) = 3, f(3) = 8.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The range of y = x² + 2 is y ≥ ____', '2.', 'written', '[]'::jsonb, 31, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. 0.000045 in scientific notation = ____', '4.5 × 10⁻⁵.', 'written', '[]'::jsonb, 32, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The volume of a cylinder with radius 3 and height 5 is ____ (in terms of π)', '45π.', 'written', '[]'::jsonb, 33, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. Two dice are rolled. The probability that both show 6 is ____', '1/36.', 'written', '[]'::jsonb, 34, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. Solve x² = 5x: x = ____', '0 or 5.', 'written', '[]'::jsonb, 35, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The distance between (1, 2) and (4, 6) is ____', '5.', 'written', '[]'::jsonb, 36, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. log₁₀ 1000 = ____', '3.', 'written', '[]'::jsonb, 37, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. If 2x + 3y = 13 and x − y = −1, then x = ____ and y = ____', 'x = 2, y = 3.', 'written', '[]'::jsonb, 38, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. 3/4 of 60% of 200 = ____', '90.', 'written', '[]'::jsonb, 39, null, null),
  ('e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16', 'Fill in the blank. The number of ways to choose 2 students from 5 is ____', '10. C(5, 2).', 'written', '[]'::jsonb, 40, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. If f(x) = 2x² − 3x + 1, what is f(−2)?
A. 3
B. 7
C. 15
D. −1', 'C. f(−2) = 2(4) − 3(−2) + 1 = 8 + 6 + 1 = 15.', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Solve 3x − 7 = 2(x + 4).', 'x = 15. Expand: 3x − 7 = 2x + 8, so x = 15.', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The roots of x² − 5x + 6 = 0 are:
A. 1 and 6
B. 2 and 3
C. −2 and −3
D. −1 and 6', 'B. x² − 5x + 6 = (x − 2)(x − 3).', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Find the range of values of k for which x² + kx + 9 = 0 has two distinct real roots.', 'k < −6 or k > 6. Discriminant k² − 36 > 0.', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. Simplify (x³y²)² ÷ (x²y).
A. x⁴y³
B. x⁴y
C. x⁸y³
D. x³y³', 'A. (x³y²)² = x⁶y⁴; divided by x²y gives x⁴y³.', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Solve the simultaneous equations x + 2y = 7 and 3x − y = 7.', 'x = 3, y = 2. From the second, y = 3x − 7; substitute: x + 6x − 14 = 7, so x = 3.', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. log₂ 32 − log₂ 4 = ?
A. 3
B. 8
C. 28
D. 5', 'A. log₂(32/4) = log₂ 8 = 3.', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Solve 2^(x+1) = 48. Give your answer to 3 significant figures.', 'x ≈ 4.58. 2^x = 24, so x = ln 24 / ln 2 ≈ 4.585.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. Which is the inverse function of f(x) = (2x + 3)/5?
A. (5x − 3)/2
B. (5x + 3)/2
C. 5/(2x + 3)
D. (2x − 3)/5', 'A. Set y = (2x + 3)/5, so 5y = 2x + 3 and x = (5y − 3)/2.', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. f(x) = x² + 1 and g(x) = 3x − 2. Find f(g(1)) and g(f(1)).', 'f(g(1)) = f(1) = 2; g(f(1)) = g(2) = 4.', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The 10th term of the arithmetic sequence 4, 7, 10, … is:
A. 31
B. 34
C. 37
D. 30', 'A. a + 9d = 4 + 27 = 31.', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Find the sum to infinity of the geometric series 12 + 6 + 3 + …', '24. a = 12, r = 1/2, sum = 12 / (1 − 1/2) = 24.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The sum of the first 20 positive integers is:
A. 200
B. 210
C. 190
D. 420', 'B. n(n + 1)/2 = 20 × 21 / 2 = 210.', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Expand (1 + 2x)⁴ fully.', '1 + 8x + 24x² + 32x³ + 16x⁴.', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The coefficient of x³ in (2 + x)⁵ is:
A. 10
B. 20
C. 40
D. 80', 'C. C(5,3) × 2² = 10 × 4 = 40.', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Differentiate y = 3x⁴ − 2x² + 5x − 7.', 'dy/dx = 12x³ − 4x + 5.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The gradient of y = x³ − 3x at x = 2 is:
A. 9
B. 6
C. 12
D. 2', 'A. dy/dx = 3x² − 3 = 12 − 3 = 9.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Find the coordinates of the stationary points of y = x³ − 3x² and state whether each is a maximum or minimum.', '(0, 0) is a maximum and (2, −4) is a minimum. dy/dx = 3x² − 6x = 0 gives x = 0 or 2; d²y/dx² = 6x − 6 is −6 at x = 0 and 6 at x = 2.', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. ∫ (6x² + 4x) dx = ?
A. 12x + 4 + C
B. 2x³ + 2x² + C
C. 3x³ + 2x² + C
D. 2x³ + 4x² + C', 'B. 6x³/3 + 4x²/2 = 2x³ + 2x².', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Evaluate ∫₀² (3x² + 1) dx.', '10. [x³ + x] from 0 to 2 = 8 + 2 = 10.', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Find the area enclosed between y = x² and y = 4.', '32/3. The curves meet at x = ±2; area = ∫₋₂² (4 − x²) dx = 16 − 16/3 = 32/3.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The derivative of sin(2x) is:
A. cos(2x)
B. 2cos(2x)
C. −2cos(2x)
D. ½cos(2x)', 'B. Chain rule.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Differentiate y = x²eˣ.', 'dy/dx = 2xeˣ + x²eˣ = xeˣ(x + 2), by the product rule.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. If sin θ = 3/5 and θ is acute, then cos θ = ?
A. 4/5
B. 3/4
C. 5/4
D. 2/5', 'A. cos θ = √(1 − 9/25) = 4/5.', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Solve 2 sin x = 1 for 0° ≤ x ≤ 360°.', 'x = 30° or 150°.', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The period of y = sin(3x) in radians is:
A. 3π
B. 2π/3
C. π/3
D. 6π', 'B. Period = 2π / 3.', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. In triangle ABC, a = 7, b = 5 and angle C = 60°. Find c.', 'c = √39 ≈ 6.24. c² = 49 + 25 − 2(7)(5)(½) = 39.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. Convert 135° to radians.
A. 3π/4
B. 2π/3
C. 5π/6
D. 3π/2', 'A. 135 × π/180 = 3π/4.', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Vectors a = (3, 4) and b = (1, −2). Find |a| and the dot product a·b.', '|a| = 5; a·b = 3 − 8 = −5.', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. The line through (1, 2) and (3, 8) has gradient:
A. 2
B. 3
C. 6
D. 1/3', 'B. (8 − 2) / (3 − 1) = 3.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Find the centre and radius of the circle x² + y² − 6x + 4y − 3 = 0.', 'Centre (3, −2), radius 4. (x − 3)² + (y + 2)² = 3 + 9 + 4 = 16.', 'written', '[]'::jsonb, 31, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. A fair die is rolled twice. The probability that the total is 7 is:
A. 1/12
B. 1/6
C. 7/36
D. 1/3', 'B. 6 favourable outcomes out of 36.', 'written', '[]'::jsonb, 32, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. A bag has 4 red and 6 blue balls. Two are drawn without replacement. Find the probability that both are red.', '2/15. (4/10) × (3/9) = 12/90.', 'written', '[]'::jsonb, 33, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. How many ways can 5 different books be arranged on a shelf?
A. 25
B. 60
C. 120
D. 3125', 'C. 5! = 120.', 'written', '[]'::jsonb, 34, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. The mean of five numbers is 8. Four of them are 5, 7, 9 and 10. Find the fifth number.', '9. Total = 40; 40 − 31 = 9.', 'written', '[]'::jsonb, 35, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. If z = 3 + 4i, then |z| = ?
A. 5
B. 7
C. 25
D. 1', 'A. √(9 + 16) = 5.', 'written', '[]'::jsonb, 36, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Write (2 + i)(3 − 2i) in the form a + bi.', '8 − i. 6 − 4i + 3i − 2i² = 6 − i + 2 = 8 − i.', 'written', '[]'::jsonb, 37, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. Solve |2x − 3| < 5.', '−1 < x < 4.', 'written', '[]'::jsonb, 38, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Multiple choice. Which function is increasing for all real x?
A. y = x²
B. y = e^(−x)
C. y = x³ + x
D. y = sin x', 'C. Its derivative 3x² + 1 is always positive.', 'written', '[]'::jsonb, 39, null, null),
  ('e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11', 'Short answer. A population grows by 5% each year. Starting at 2,000, how many years until it first exceeds 3,000?', '9 years. 2000 × 1.05ⁿ > 3000 gives n > ln 1.5 / ln 1.05 ≈ 8.3.', 'written', '[]'::jsonb, 40, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. lim (x→0) sin(3x)/x = ?
A. 0
B. 1
C. 3
D. 1/3', 'C. sin(3x)/x = 3·sin(3x)/(3x) → 3.', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate lim (x→2) (x² − 4)/(x − 2).', '4. (x − 2)(x + 2)/(x − 2) = x + 2 → 4.', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate lim (x→∞) (3x² − x)/(5x² + 2).', '3/5. Divide top and bottom by x².', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Differentiate y = ln(x² + 1).', 'dy/dx = 2x / (x² + 1).', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Differentiate y = (3x − 1)⁵.', 'dy/dx = 15(3x − 1)⁴.', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Differentiate y = sin x / x.', 'dy/dx = (x cos x − sin x) / x².', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. If y = e^(x²), then dy/dx = ?
A. e^(x²)
B. 2x·e^(x²)
C. x²·e^(x² − 1)
D. 2e^(x)', 'B. Chain rule.', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Find dy/dx for the curve x² + y² = 25, and the gradient at (3, 4).', 'dy/dx = −x/y; at (3, 4) the gradient is −3/4. Implicit differentiation: 2x + 2y·dy/dx = 0.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Find the equation of the tangent to y = x³ − 2x at x = 1.', 'y = x − 2. dy/dx = 3x² − 2 = 1 at x = 1; the point is (1, −1).', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A spherical balloon''s radius increases at 2 cm/s. How fast is its volume increasing when r = 5 cm?', '200π ≈ 628 cm³/s. dV/dt = 4πr²·dr/dt = 4π(25)(2).', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A ladder 5 m long slides down a wall. The foot moves away at 0.5 m/s. How fast is the top sliding down when the foot is 3 m from the wall?', '0.375 m/s. x² + y² = 25; at x = 3, y = 4; 2x·dx/dt + 2y·dy/dt = 0 gives dy/dt = −(3 × 0.5)/4.', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A rectangle has perimeter 40 cm. Find the dimensions that give the largest area, and that area.', '10 cm × 10 cm, area 100 cm². A = x(20 − x), dA/dx = 20 − 2x = 0.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. An open box is made from a 12 cm × 12 cm square sheet by cutting squares of side x from each corner. Find x for maximum volume.', 'x = 2 cm (V = 128 cm³). V = x(12 − 2x)²; dV/dx = (12 − 2x)(12 − 6x) = 0 gives x = 2 (x = 6 gives zero volume).', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. For f(x) = x⁴ − 4x³, the point of inflection with x > 0 is at x = ?
A. 1
B. 2
C. 3
D. 4', 'B. f''''(x) = 12x² − 24x = 12x(x − 2); it changes sign at x = 2.', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate ∫ x·eˣ dx.', 'xeˣ − eˣ + C, by integration by parts.', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate ∫ 2x / (x² + 1) dx.', 'ln(x² + 1) + C. Substitution u = x² + 1.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate ∫₀^π sin x dx.', '2. [−cos x] from 0 to π = 1 + 1.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate ∫ 1/(x(x + 1)) dx.', 'ln|x| − ln|x + 1| + C. Partial fractions: 1/x − 1/(x + 1).', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Evaluate ∫₁^e ln x dx.', '1. ∫ ln x dx = x ln x − x; [x ln x − x] from 1 to e = 0 − (−1).', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. ∫₁^∞ 1/x² dx = ?
A. 0
B. 1
C. 2
D. It diverges', 'B. [−1/x] from 1 to ∞ = 0 + 1.', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Find the area between y = x and y = x² for 0 ≤ x ≤ 1.', '1/6. ∫₀¹ (x − x²) dx = 1/2 − 1/3.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. The region under y = √x from x = 0 to 4 is rotated about the x-axis. Find the volume.', '8π. V = π∫₀⁴ x dx = π·16/2.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Solve the differential equation dy/dx = 2y with y(0) = 3.', 'y = 3e^(2x). Separating variables gives ln y = 2x + C.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Solve dy/dx = x/y with y(0) = 2.', 'y² = x² + 4, so y = √(x² + 4) (taking the positive root since y(0) = 2).', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A substance decays according to dN/dt = −kN. Its half-life is 5 years. Find k.', 'k = ln 2 / 5 ≈ 0.139 per year.', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. The Maclaurin series of eˣ begins:
A. 1 + x + x² + x³ + …
B. 1 + x + x²/2 + x³/6 + …
C. x − x³/6 + …
D. 1 − x²/2 + …', 'B.', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Write the first three non-zero terms of the Maclaurin series for sin x, and use them to estimate sin(0.1).', 'x − x³/6 + x⁵/120; sin(0.1) ≈ 0.1 − 0.000167 = 0.099833.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. Which series converges?
A. Σ 1/n
B. Σ 1/n²
C. Σ n/(n + 1)
D. Σ 2ⁿ', 'B. A p-series with p = 2 > 1.', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Find the sum of the geometric series Σ (n = 0 to ∞) (2/3)ⁿ.', '3. a = 1, r = 2/3: 1 / (1 − 2/3).', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A particle moves with velocity v(t) = 3t² − 12 m/s. Find when it is at rest and the total distance travelled from t = 0 to t = 3.', 'At rest at t = 2 s. Distance = |∫₀² v dt| + ∫₂³ v dt = |8 − 24| + (27 − 36 − 8 + 24) = 16 + 7 = 23 m.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Using the trapezium rule with 2 strips, estimate ∫₀² x² dx and compare with the exact value.', 'Estimate 3; exact 8/3. Strips of width 1: (1/2)[0 + 2(1) + 4] = 3. It overestimates because y = x² is concave up.', 'written', '[]'::jsonb, 31, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. Using L''Hôpital''s rule, lim (x→0) (eˣ − 1 − x)/x² = ?
A. 0
B. 1/2
C. 1
D. ∞', 'B. Apply twice: eˣ/2 → 1/2.', 'written', '[]'::jsonb, 32, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A curve is defined by x = t², y = t³. Find dy/dx in terms of t, and at t = 2.', 'dy/dx = 3t²/(2t) = 3t/2; at t = 2 it is 3.', 'written', '[]'::jsonb, 33, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Convert the point with polar coordinates (r, θ) = (4, π/3) to Cartesian coordinates.', '(2, 2√3). x = 4cos(π/3), y = 4sin(π/3).', 'written', '[]'::jsonb, 34, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Prove by induction that 1 + 3 + 5 + … + (2n − 1) = n².', 'Base case n = 1: 1 = 1². If true for n = k, then adding 2k + 1 gives k² + 2k + 1 = (k + 1)², so it holds for k + 1. By induction it holds for all n ≥ 1.', 'written', '[]'::jsonb, 35, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Multiple choice. The matrix [[2, 1], [4, 3]] has determinant:
A. 2
B. 10
C. −2
D. 6', 'A. 2×3 − 1×4 = 2.', 'written', '[]'::jsonb, 36, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Find the angle between the vectors (1, 2, 2) and (2, −1, 2).', 'About 63.6°. Dot product = 2 − 2 + 4 = 4; |a| = |b| = 3; cos θ = 4/9.', 'written', '[]'::jsonb, 37, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. Find all solutions of z³ = 1 in the complex numbers.', '1, −1/2 + (√3/2)i, −1/2 − (√3/2)i. The cube roots of unity, e^(2πik/3).', 'written', '[]'::jsonb, 38, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. X is normally distributed with mean 100 and standard deviation 15. Approximately what percentage of values lie between 85 and 115?', 'About 68%, within one standard deviation of the mean.', 'written', '[]'::jsonb, 39, null, null),
  ('e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19', 'Short answer. A fair coin is tossed 10 times. Find the probability of exactly 3 heads.', '120/1024 ≈ 0.117. C(10,3)(1/2)¹⁰.', 'written', '[]'::jsonb, 40, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. A car travels 150 km in 2.5 hours. Its average speed is:
A. 50 km/h
B. 60 km/h
C. 75 km/h
D. 375 km/h', 'B.', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. The SI unit of force is the:
A. joule
B. watt
C. newton
D. pascal', 'C.', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. An object of mass 5 kg on Earth (g = 10 N/kg) has a weight of:
A. 0.5 N
B. 5 N
C. 50 N
D. 500 N', 'C.', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. Which is a scalar quantity?
A. Velocity
B. Displacement
C. Force
D. Speed', 'D.', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. A force of 20 N moves an object 3 m in the direction of the force. The work done is:
A. 6.7 J
B. 23 J
C. 60 J
D. 17 J', 'C. W = Fd.', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. Sound cannot travel through:
A. water
B. steel
C. air
D. a vacuum', 'D.', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. A 2 Ω and a 4 Ω resistor in series have a total resistance of:
A. 1.33 Ω
B. 2 Ω
C. 6 Ω
D. 8 Ω', 'C.', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. The current through a 10 Ω resistor with 5 V across it is:
A. 0.5 A
B. 2 A
C. 15 A
D. 50 A', 'A. I = V/R.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. When light passes from air into glass, it:
A. speeds up and bends away from the normal
B. slows down and bends towards the normal
C. does not change speed
D. always reflects', 'B.', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. Which colour of visible light has the longest wavelength?
A. Violet
B. Blue
C. Green
D. Red', 'D.', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. The energy stored in a raised object is called:
A. kinetic energy
B. gravitational potential energy
C. thermal energy
D. chemical energy', 'B.', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. A wave has a frequency of 10 Hz. Its period is:
A. 10 s
B. 1 s
C. 0.1 s
D. 0.01 s', 'C. T = 1/f.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. Which particle has a negative charge?
A. Proton
B. Neutron
C. Electron
D. Alpha particle', 'C.', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. Heat transfer through a vacuum happens by:
A. conduction
B. convection
C. radiation
D. evaporation', 'C.', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Multiple choice. Pressure is defined as:
A. force × area
B. force ÷ area
C. mass ÷ volume
D. energy ÷ time', 'B.', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A ball is dropped from rest. After 2 s its speed is ____ m/s (g = 10 m/s²)', '20.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A 3 kg mass accelerates at 4 m/s². The net force is ____ N', '12.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A 2 kg ball moving at 5 m/s has kinetic energy ____ J', '25.', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A 1 kg book lifted 2 m gains ____ J of potential energy (g = 10 N/kg)', '20.', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A 100 W lamp used for 10 s uses ____ J of energy', '1000.', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A wave with speed 340 m/s and frequency 170 Hz has wavelength ____ m', '2.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. The density of a 200 g object with volume 50 cm³ is ____ g/cm³', '4.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A 6 V battery drives 2 A through a lamp. The lamp''s power is ____ W', '12.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. Two 8 Ω resistors in parallel have a combined resistance of ____ Ω', '4.', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A force of 50 N acts on an area of 0.25 m². The pressure is ____ Pa', '200.', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A car''s speed changes from 10 m/s to 30 m/s in 4 s. Its acceleration is ____ m/s²', '5.', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. The momentum of a 1,000 kg car moving at 20 m/s is ____ kg m/s', '20,000.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. A sample''s half-life is 2 hours. After 6 hours, ____ of it remains (as a fraction)', '1/8.', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. Water boils at ____ °C at normal atmospheric pressure, which is ____ K', '100 °C; 373 K.', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17', 'Fill in the blank. Light travels at about ____ m/s in a vacuum', '3 × 10⁸.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A car accelerates uniformly from rest to 20 m/s in 5 s. Its acceleration is:
A. 2 m/s²
B. 4 m/s²
C. 5 m/s²
D. 100 m/s²', 'B. a = 20 / 5 = 4 m/s².', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Using the car above, how far does it travel in those 5 s?', '50 m. s = ½at² = ½ × 4 × 25, or average speed 10 m/s × 5 s.', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A ball is dropped from rest. Ignoring air resistance (g = 10 m/s²), its speed after 3 s is:
A. 10 m/s
B. 15 m/s
C. 30 m/s
D. 45 m/s', 'C. v = gt = 30 m/s.', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A stone is thrown horizontally at 15 m/s from a 20 m high cliff. How long does it take to land, and how far from the base of the cliff? (g = 10 m/s²)', '2 s and 30 m. 20 = ½ × 10 × t² gives t = 2 s; horizontal distance = 15 × 2.', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A net force of 12 N acts on a 3 kg mass. Its acceleration is:
A. 36 m/s²
B. 4 m/s²
C. 0.25 m/s²
D. 9 m/s²', 'B. a = F/m = 4 m/s².', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A 2 kg box is pulled across a floor by a 10 N horizontal force. Friction is 4 N. Find the acceleration.', '3 m/s². Net force 6 N; a = 6 / 2.', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. Which quantity is a vector?
A. Speed
B. Mass
C. Momentum
D. Energy', 'C.', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A 1,000 kg car moving at 10 m/s collides with and sticks to a stationary 1,500 kg car. Find their common velocity.', '4 m/s. Momentum: 10,000 = 2,500v.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. The kinetic energy of a 2 kg object moving at 3 m/s is:
A. 3 J
B. 6 J
C. 9 J
D. 18 J', 'C. ½ × 2 × 9 = 9 J.', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A 50 kg student climbs 4 m of stairs in 5 s. Find the gain in potential energy and her average power. (g = 10 m/s²)', '2,000 J and 400 W. mgh = 50 × 10 × 4; P = 2000 / 5.', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. An object moves in a circle at constant speed. Which statement is true?
A. Its velocity is constant
B. Its acceleration is zero
C. Its acceleration points towards the centre
D. No net force acts on it', 'C. Centripetal acceleration v²/r points to the centre.', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A 0.5 kg ball on a string moves in a horizontal circle of radius 2 m at 4 m/s. Find the tension (ignore gravity).', '4 N. F = mv²/r = 0.5 × 16 / 2.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A uniform 4 m plank is supported at its centre. A 30 N weight sits 1 m from the centre. To balance it, a 20 N weight must be placed on the other side at a distance of:
A. 0.67 m
B. 1.5 m
C. 2 m
D. 1 m', 'B. 30 × 1 = 20 × d, so d = 1.5 m.', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A spring stretches 0.05 m under a 2 N load. Find its spring constant and the energy stored.', 'k = 40 N/m; energy = ½kx² = ½ × 40 × 0.0025 = 0.05 J.', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. Two 6 Ω resistors in parallel have a combined resistance of:
A. 12 Ω
B. 6 Ω
C. 3 Ω
D. 1.5 Ω', 'C.', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A 12 V battery is connected to a 4 Ω resistor in series with a 2 Ω resistor. Find the current and the voltage across the 4 Ω resistor.', '2 A and 8 V. I = 12 / 6; V = 2 × 4.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A 60 W lamp runs for 2 hours. The energy used is:
A. 120 J
B. 432,000 J
C. 7,200 J
D. 30 J', 'B. 60 × 7,200 s = 432,000 J.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A wire has resistance 8 Ω. What is the resistance of a wire of the same material that is twice as long and has twice the cross-sectional area?', '8 Ω. R ∝ L/A, and both double.', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. The charge passing a point when a 3 A current flows for 1 minute is:
A. 3 C
B. 20 C
C. 180 C
D. 0.05 C', 'C. Q = It = 3 × 60.', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A battery of EMF 9 V and internal resistance 1 Ω is connected to a 2 Ω resistor. Find the current and the terminal voltage.', '3 A and 6 V. I = 9 / 3; terminal voltage = 3 × 2.', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A wire carrying a current lies in a magnetic field. The force on it is greatest when the wire is:
A. parallel to the field
B. perpendicular to the field
C. at 45° to the field
D. The force is the same at any angle', 'B. F = BIL sin θ.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A 0.2 m wire carrying 5 A lies perpendicular to a 0.3 T magnetic field. Find the force on it.', '0.3 N. F = BIL = 0.3 × 5 × 0.2.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A transformer has 100 turns on the primary and 500 on the secondary. With 230 V input, the output voltage is:
A. 46 V
B. 230 V
C. 1,150 V
D. 500 V', 'C. 230 × 5.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Why does a transformer not work with a steady direct current?', 'A transformer needs a changing magnetic flux to induce an EMF in the secondary coil (Faraday''s law). Steady DC produces a constant flux, so no EMF is induced.', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A wave has frequency 50 Hz and wavelength 4 m. Its speed is:
A. 12.5 m/s
B. 54 m/s
C. 200 m/s
D. 0.08 m/s', 'C. v = fλ.', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Light travels from air into glass (refractive index 1.5) at an angle of incidence of 30°. Find the angle of refraction.', 'About 19.5°. sin r = sin 30° / 1.5 = 1/3.', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. Total internal reflection can occur when light travels:
A. from air into water
B. from glass into air
C. from air into glass
D. through a vacuum', 'B. It needs light going into a less dense medium beyond the critical angle.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Explain why two loudspeakers playing the same note can produce quiet spots in a room.', 'Interference: where the path difference is an odd number of half-wavelengths, the waves arrive in antiphase and cancel (destructive interference).', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. Which of these is a longitudinal wave?
A. Light
B. Sound in air
C. A wave on a guitar string
D. Radio waves', 'B.', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. An object is placed 30 cm from a converging lens of focal length 10 cm. Find the image distance and magnification.', '15 cm, magnification 0.5 (real, inverted). 1/v = 1/10 − 1/30 = 1/15.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. 2 kg of water (specific heat capacity 4,200 J/kg°C) is heated from 20°C to 70°C. The energy needed is:
A. 84,000 J
B. 420,000 J
C. 168,000 J
D. 588,000 J', 'B. 2 × 4,200 × 50.', 'written', '[]'::jsonb, 31, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Why does sweating cool the body?', 'Evaporation needs latent heat. The fastest-moving water molecules escape, taking energy from the skin, which lowers its temperature.', 'written', '[]'::jsonb, 32, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A gas at constant temperature has its volume halved. Its pressure:
A. halves
B. stays the same
C. doubles
D. quadruples', 'C. Boyle''s law, pV = constant.', 'written', '[]'::jsonb, 33, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Convert 27°C to kelvin, and explain what absolute zero means.', '300 K. Absolute zero (0 K, −273°C) is the lowest possible temperature, at which particles have the minimum possible energy.', 'written', '[]'::jsonb, 34, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. A radioactive sample has a half-life of 3 days. After 9 days, the fraction remaining is:
A. 1/3
B. 1/6
C. 1/8
D. 1/9', 'C. Three half-lives: (1/2)³.', 'written', '[]'::jsonb, 35, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. In alpha decay, what happens to the mass number and atomic number of the nucleus?', 'The mass number falls by 4 and the atomic number by 2 (a helium-4 nucleus is emitted).', 'written', '[]'::jsonb, 36, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. In the photoelectric effect, increasing the intensity of the light (above the threshold frequency) increases:
A. the maximum kinetic energy of the electrons
B. the number of electrons emitted per second
C. the threshold frequency
D. the work function', 'B.', 'written', '[]'::jsonb, 37, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. Find the energy of a photon of wavelength 500 nm. (h = 6.6 × 10⁻³⁴ J s, c = 3.0 × 10⁸ m/s)', 'About 4.0 × 10⁻¹⁹ J. E = hc/λ = (6.6 × 10⁻³⁴ × 3 × 10⁸) / (5 × 10⁻⁷).', 'written', '[]'::jsonb, 38, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Multiple choice. The SI unit of electric field strength is:
A. N/C
B. C/N
C. J/C
D. V·m', 'A. (V/m is equivalent.)', 'written', '[]'::jsonb, 39, null, null),
  ('e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12', 'Short answer. A satellite orbits closer to the Earth. Explain whether its orbital speed is greater or smaller than a satellite further out.', 'Greater. Gravity provides the centripetal force: GMm/r² = mv²/r, so v = √(GM/r), which increases as r decreases.', 'written', '[]'::jsonb, 40, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A projectile is launched at 20 m/s at 30° above the horizontal from level ground. Find its time of flight, maximum height and range. (g = 10 m/s²)', 'Time 2 s, max height 5 m, range ≈ 34.6 m. vᵧ = 10 m/s, vₓ = 10√3 m/s; t = 2vᵧ/g; h = vᵧ²/(2g); R = vₓ·t = 20√3.', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. A ball is thrown horizontally from a cliff. Ignoring air resistance, which quantity stays constant during the flight?
A. Its speed
B. Its vertical velocity
C. Its horizontal velocity
D. Its kinetic energy', 'C.', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 5 kg block rests on a 30° frictionless slope. Find its acceleration down the slope and the normal force. (g = 10 m/s²)', 'a = g sin 30° = 5 m/s²; N = mg cos 30° ≈ 43.3 N.', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. The same 5 kg block sits on a 30° slope with coefficient of kinetic friction 0.2 and slides down. Find its acceleration. (g = 10 m/s²)', '≈ 3.27 m/s². a = g(sin 30° − 0.2 cos 30°) = 10(0.5 − 0.173).', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. Two masses, 3 kg and 2 kg, hang over a frictionless pulley (Atwood machine). Find the acceleration and the tension. (g = 10 m/s²)', 'a = 2 m/s²; T = 24 N. a = (3 − 2)g/5; T = 2(10 + 2).', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 4 kg block on a frictionless table is connected by a string over a pulley to a hanging 1 kg mass. Find the acceleration. (g = 10 m/s²)', '2 m/s². a = (1 × 10)/(4 + 1).', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 60 kg person stands on scales in a lift accelerating upwards at 2 m/s². What do the scales read? (g = 10 m/s²)', '720 N (about 72 kg). N = m(g + a).', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. A car rounds a flat bend of radius 50 m. The coefficient of static friction is 0.5. Its maximum speed without skidding is about: (g = 10 m/s²)
A. 5 m/s
B. 15.8 m/s
C. 25 m/s
D. 50 m/s', 'B. v = √(μgr) = √250.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A ball on a 1 m string is swung in a vertical circle. What is the minimum speed at the top for the string to stay taut? (g = 10 m/s²)', '√10 ≈ 3.16 m/s. At the top, mg = mv²/r when tension is zero.', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 2 kg block slides from rest down a frictionless curved ramp from a height of 5 m. Find its speed at the bottom, then how far it slides on a rough floor with μ = 0.25. (g = 10 m/s²)', '10 m/s; 20 m. ½v² = gh; then μmg·d = ½mv², so d = h/μ.', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A spring (k = 200 N/m) is compressed 0.1 m and launches a 0.5 kg block on a frictionless surface. Find the block''s speed.', '2 m/s. ½kx² = ½mv²: 200 × 0.01 = 0.5v².', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. The work done by a variable force F(x) = 3x² N from x = 0 to x = 2 m is:
A. 6 J
B. 8 J
C. 12 J
D. 24 J', 'B. ∫₀² 3x² dx = 8 J.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 0.2 kg ball hits a wall at 10 m/s and rebounds at 8 m/s. Contact lasts 0.05 s. Find the impulse and the average force.', 'Impulse 3.6 N s; average force 72 N. Δp = 0.2(8 − (−10)).', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 2 kg ball moving at 3 m/s collides elastically head-on with a stationary 1 kg ball. Find both velocities after the collision.', '2 kg ball: 1 m/s; 1 kg ball: 4 m/s (same direction). v₁ = (m₁ − m₂)u/(m₁ + m₂), v₂ = 2m₁u/(m₁ + m₂).', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 10 g bullet at 400 m/s embeds in a 2 kg block hanging on a string (ballistic pendulum). How high does the block rise? (g = 10 m/s²)', '≈ 0.198 m. Momentum: v = 4/2.01 ≈ 1.99 m/s; h = v²/(2g).', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. In an inelastic collision, which is conserved (with no external forces)?
A. Kinetic energy only
B. Momentum only
C. Both
D. Neither', 'B.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. Find the centre of mass of a 2 kg mass at x = 0 and a 6 kg mass at x = 4 m.', 'x = 3 m. (0 + 24)/8.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A uniform 4 m beam of weight 200 N is supported at its ends. A 400 N load sits 1 m from the left end. Find the force at each support.', 'Left 400 N, right 200 N. Moments about the left: R(4) = 200(2) + 400(1), so R = 200 N; total 600 N.', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A uniform solid disc (mass 2 kg, radius 0.5 m) has a constant torque of 1 N m applied. Find its angular acceleration. (I = ½MR²)', '4 rad/s². I = 0.25 kg m²; α = τ/I.', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A solid sphere rolls without slipping down a 2 m high ramp from rest. Find its speed at the bottom. (I = (2/5)MR², g = 10 m/s²)', '≈ 5.35 m/s. mgh = ½mv²(1 + 2/5), so v = √(10gh/7) = √(200/7).', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. A skater spinning at 2 rev/s pulls in her arms, reducing her moment of inertia to half. Her new rate of spin is:
A. 1 rev/s
B. 2 rev/s
C. 4 rev/s
D. 8 rev/s', 'C. Angular momentum Iω is conserved.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A mass on a spring oscillates with period 0.5 s. What is the period if the mass is quadrupled?', '1 s. T = 2π√(m/k), so T ∝ √m.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A simple pendulum has length 2.5 m. Find its period. (g = 10 m/s²)', '≈ 3.14 s (π s). T = 2π√(L/g) = 2π√0.25.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A mass on a spring moves in SHM with amplitude 0.1 m and angular frequency 5 rad/s. Find its maximum speed and maximum acceleration.', '0.5 m/s and 2.5 m/s². vₘₐₓ = Aω; aₘₐₓ = Aω².', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. Find the escape speed from the surface of a planet of mass 6 × 10²⁴ kg and radius 6.4 × 10⁶ m. (G = 6.67 × 10⁻¹¹)', '≈ 1.1 × 10⁴ m/s. v = √(2GM/R).', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A geostationary satellite has a period of 24 h. Using Kepler''s third law, explain why all geostationary satellites have the same orbital radius.', 'T² = 4π²r³/(GM): for a fixed period around the same planet, r is fixed (about 4.2 × 10⁷ m from Earth''s centre).', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. A planet has twice Earth''s mass and twice Earth''s radius. Gravity at its surface compared with Earth''s is:
A. 4 times
B. 2 times
C. the same
D. half', 'D. g = GM/R²: 2/4 = 1/2.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A car''s velocity is v(t) = 2t + 3 m/s. Find its displacement between t = 1 s and t = 4 s, and its acceleration.', '24 m; 2 m/s². ∫₁⁴ (2t + 3) dt = [t² + 3t] = 28 − 4.', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. An object falls with air resistance proportional to its speed: m dv/dt = mg − bv. Find its terminal speed and describe v(t).', 'Terminal speed mg/b. v(t) = (mg/b)(1 − e^(−bt/m)), rising quickly at first and approaching the terminal speed.', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A boat crosses a 100 m wide river at 4 m/s relative to the water, heading straight across. The current is 3 m/s. How long does it take and how far downstream does it land?', '25 s and 75 m. Time = 100/4; drift = 3 × 25.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. Two point charges, +2 μC and −3 μC, are 0.3 m apart. Find the force between them. (k = 9 × 10⁹ N m²/C²)', '0.6 N, attractive. F = kq₁q₂/r² = 9×10⁹ × 6×10⁻¹² / 0.09.', 'written', '[]'::jsonb, 31, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. Find the electric field halfway between charges of +4 μC and +4 μC that are 0.2 m apart.', 'Zero. The two fields are equal and opposite at the midpoint.', 'written', '[]'::jsonb, 32, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. An electron is accelerated from rest through 100 V. Find its kinetic energy in joules and its speed. (e = 1.6 × 10⁻¹⁹ C, mₑ = 9.1 × 10⁻³¹ kg)', '1.6 × 10⁻¹⁷ J; ≈ 5.9 × 10⁶ m/s. KE = eV; v = √(2KE/m).', 'written', '[]'::jsonb, 33, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 10 μF capacitor is charged to 12 V. Find the charge stored and the energy stored.', '120 μC and 7.2 × 10⁻⁴ J. Q = CV; E = ½CV².', 'written', '[]'::jsonb, 34, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 100 μF capacitor discharges through a 10 kΩ resistor. Find the time constant and the fraction of charge remaining after 2 s.', 'τ = 1 s; e⁻² ≈ 0.135 remains.', 'written', '[]'::jsonb, 35, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Multiple choice. A charged particle moves perpendicular to a uniform magnetic field. Its path is:
A. a straight line
B. a parabola
C. a circle
D. a helix', 'C. The magnetic force is always perpendicular to the velocity.', 'written', '[]'::jsonb, 36, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A proton (m = 1.67 × 10⁻²⁷ kg, q = 1.6 × 10⁻¹⁹ C) moves at 2 × 10⁶ m/s perpendicular to a 0.5 T field. Find the radius of its path.', '≈ 0.042 m. r = mv/(qB).', 'written', '[]'::jsonb, 37, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A 0.5 m rod moves at 4 m/s perpendicular to a 0.2 T magnetic field. Find the induced EMF.', '0.4 V. EMF = BLv.', 'written', '[]'::jsonb, 38, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. Find the magnetic field 0.02 m from a long straight wire carrying 10 A. (μ₀ = 4π × 10⁻⁷ T m/A)', '1 × 10⁻⁴ T. B = μ₀I/(2πr).', 'written', '[]'::jsonb, 39, null, null),
  ('e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20', 'Short answer. A coil of 200 turns and area 0.01 m² is in a field that falls uniformly from 0.5 T to 0 in 0.1 s. Find the average induced EMF.', '10 V. EMF = NΔΦ/Δt = 200 × 0.005 / 0.1.', 'written', '[]'::jsonb, 40, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: The results of the experiment ___ surprising.
A. was
B. were
C. is
D. has been', 'B. The subject is plural (results).', 'written', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: Neither the teacher nor the students ___ aware of the change.
A. was
B. were
C. is
D. has', 'B. With ''neither … nor'', the verb agrees with the nearer subject (students).', 'written', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the best word: The new policy had a significant ___ on student behaviour.
A. affect
B. effect
C. effort
D. affection', 'B. ''Effect'' is the noun.', 'written', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct form: If I ___ more time, I would have finished the essay.
A. have
B. had
C. had had
D. would have', 'C. Third conditional.', 'written', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the word closest in meaning to ''meticulous''.
A. careless
B. very careful
C. quick
D. generous', 'B.', 'written', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the word closest in meaning to ''ambiguous''.
A. clear
B. ambitious
C. open to more than one meaning
D. hostile', 'C.', 'written', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: She has lived in Hong Kong ___ 2019.
A. for
B. since
C. from
D. during', 'B.', 'written', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct sentence.
A. Each of the students have a laptop.
B. Each of the students has a laptop.
C. Each of the student has a laptop.
D. Each students has a laptop.', 'B.', 'written', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the best linking word: The experiment was carefully designed; ___, the results were inconclusive.
A. therefore
B. moreover
C. nevertheless
D. similarly', 'C. It introduces a contrast.', 'written', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: The professor asked us to ___ our findings in a short report.
A. summary
B. summarise
C. summarily
D. summation', 'B. A verb is needed.', 'written', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the word that is the opposite of ''scarce''.
A. rare
B. plentiful
C. expensive
D. small', 'B.', 'written', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct form: By the time we arrived, the lecture ___.
A. already started
B. has already started
C. had already started
D. is already starting', 'C. Past perfect for the earlier past action.', 'written', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: There are ___ students in the lab than last year.
A. less
B. fewer
C. little
D. least', 'B. ''Fewer'' with countable nouns.', 'written', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct preposition: The theory is based ___ several assumptions.
A. in
B. at
C. on
D. with', 'C.', 'written', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the best word: The data ___ that temperatures have risen steadily.
A. suggest
B. suggestion
C. suggestive
D. suggesting', 'A. A verb is needed (''data suggest'' or ''data suggests'' are both used; only A is a verb form here).', 'written', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correctly punctuated sentence.
A. Its a difficult problem, but it''s solvable.
B. It''s a difficult problem, but its solvable.
C. It''s a difficult problem, but it''s solvable.
D. Its a difficult problem but its solvable.', 'C. ''It''s'' = ''it is''.', 'written', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the word closest in meaning to ''mitigate''.
A. make worse
B. make less severe
C. measure
D. avoid completely', 'B.', 'written', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct form: The bridge ___ in 1998.
A. built
B. was built
C. has built
D. was building', 'B. Passive voice.', 'written', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: I''m not used to ___ up so early.
A. get
B. getting
C. got
D. be getting', 'B. ''Be used to'' + -ing.', 'written', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the best word: Her argument was ___; nobody could find a flaw in it.
A. compelling
B. compelled
C. compulsory
D. complementary', 'A.', 'written', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Reading. ''Although renewable energy now supplies a growing share of electricity, most of the world''s total energy still comes from fossil fuels, because transport, heating and industry are harder to electrify.'' Which statement is supported?
A. Renewables supply most of the world''s energy.
B. Electricity is the only form of energy used.
C. Some sectors are harder to switch away from fossil fuels.
D. Fossil fuels are no longer used for electricity.', 'C.', 'written', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Reading. ''The researchers caution that their sample was small and drawn from a single city, so the findings may not apply more widely.'' The researchers are:
A. confident their results apply everywhere
B. admitting a limitation of their study
C. criticising other researchers
D. rejecting their own results', 'B.', 'written', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Reading. ''Far from being a waste of time, boredom may encourage creativity, giving the mind space to wander and make new connections.'' The writer''s view of boredom is that it:
A. is always harmful
B. can have benefits
C. should be avoided
D. causes stress', 'B.', 'written', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: The committee could not reach a decision, ___ the meeting was postponed.
A. so
B. but
C. although
D. unless', 'A.', 'written', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct form: She suggested that he ___ a doctor.
A. sees
B. see
C. to see
D. seeing', 'B. Subjunctive after ''suggest that'' (formal); ''should see'' is also correct.', 'written', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the word closest in meaning to ''inevitable''.
A. unlikely
B. certain to happen
C. invisible
D. avoidable', 'B.', 'written', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct word: This is the student ___ project won the prize.
A. who
B. whom
C. whose
D. which', 'C.', 'written', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the sentence with correct word order.
A. Rarely I have seen such a result.
B. Rarely have I seen such a result.
C. Rarely I seen have such a result.
D. I rarely have seen such result.', 'B. Inversion after a negative adverb.', 'written', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the best word: The scientist''s claims were ___ by later experiments, which showed the opposite.
A. confirmed
B. refuted
C. repeated
D. inspired', 'B.', 'written', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13', 'Choose the correct form: Not only ___ the exam, but she also got the highest score.
A. she passed
B. did she pass
C. she did pass
D. passed she', 'B.', 'written', '[]'::jsonb, 30, null, null),
  ('e5c6d7f8-0018-4a9b-8c0d-4e5f6a7b8c18', 'Cloze passage 1: Science and curiosity. Choose the best answer for each blank (write the blank number and letter, e.g. 1-A).
1. A. studied B. study C. studying D. studies
2. A. answer B. ask C. avoid D. forget
3. A. without B. through C. against D. despite
4. A. because B. although C. so that D. unless
5. A. surprising B. surprised C. surprise D. surprisingly
6. A. if B. unless C. before D. until
7. A. accident B. plan C. purpose D. design
8. A. needed B. enough C. important D. useful
9. A. what B. which C. why D. who
10. A. fear B. learn from C. hide D. ignore
11. A. explore B. explored C. exploring D. to explore
12. A. way B. road C. method D. place', '1-A, 2-B, 3-B, 4-C, 5-A, 6-A, 7-A, 8-B, 9-C, 10-B, 11-C, 12-A.', 'written', '[]'::jsonb, 1, 'Science begins with curiosity. Long before modern laboratories existed, people (1)___ the stars, watched animals and asked why things happened. Today, scientists still (2)___ questions, but they test their ideas carefully (3)___ experiments.
A good experiment changes only one thing at a time, (4)___ the scientist can see what causes a result. If the result is (5)___, the experiment is repeated many times. Even then, scientists must be ready to change their minds (6)___ new evidence appears.
Many great discoveries happened by (7)___. Penicillin, for example, was found when a scientist noticed mould killing bacteria in a dish he had forgotten to clean. But luck alone is not (8)___. The scientist had to notice the result and understand (9)___ it mattered.
For students, the lesson is simple: ask questions, (10)___ mistakes, and keep (11)___. Science is not only a subject at school; it is a (12)___ of thinking.', 60),
  ('e5c6d7f8-0018-4a9b-8c0d-4e5f6a7b8c18', 'Cloze passage 2: Living in a digital world. Choose the best answer for each blank (write the blank number and letter, e.g. 1-A).
1. A. read B. reading C. reads D. to reading
2. A. imagine B. remember C. explain D. describe
3. A. price B. cost C. value D. fee
4. A. improve B. affect C. effect D. protect
5. A. even if B. because C. so D. unless
6. A. accept B. reject C. receive D. respect
7. A. wise B. wisdom C. wisely D. wiser
8. A. in B. out C. inside D. off
9. A. tool B. toy C. habit D. danger
10. A. back B. round C. over D. through
11. A. with B. by C. without D. for
12. A. attention B. attend C. attentive D. attentively', '1-A, 2-A, 3-B, 4-B, 5-A, 6-B, 7-C, 8-B, 9-A, 10-B, 11-C, 12-A.', 'written', '[]'::jsonb, 2, 'Smartphones have changed the way we live. With one small device, we can talk to friends, (1)___ the news and pay for shopping. For many young people, it is hard to (2)___ a day without one.
However, this convenience comes at a (3)___. Studies suggest that spending too much time on screens can (4)___ our sleep and make it harder to concentrate. Some people feel anxious when they cannot check their messages, (5)___ they have nothing important to do.
This does not mean we should (6)___ technology completely. Instead, we need to use it (7)___. Turning off notifications during study time, keeping phones (8)___ of the bedroom at night and spending time outdoors can all help.
Technology is a powerful (9)___, but it should work for us, not the other way (10)___. The challenge for our generation is to enjoy its benefits (11)___ losing control of our own time and (12)___.', 60),
  ('e5c6d7f8-0018-4a9b-8c0d-4e5f6a7b8c18', 'Cloze passage 3: Learning to fail. Choose the best answer for each blank (write the blank number and letter, e.g. 1-A).
1. A. as B. than C. then D. that
2. A. right B. wrong C. away D. well
3. A. said B. told C. spoken D. talked
4. A. Because B. Since C. Even if D. So
5. A. repeat B. repeated C. repeating D. repetition
6. A. afraid B. fear C. frightening D. scary
7. A. helps B. stops C. allows D. encourages
8. A. praise B. praising C. praised D. to praise
9. A. easy B. easily C. ease D. easier
10. A. again B. once C. ever D. yet
11. A. unlikely B. more likely C. less able D. hardly
12. A. like B. that C. as D. compared with', '1-B, 2-B, 3-A, 4-C, 5-B, 6-A, 7-B, 8-B, 9-A, 10-A, 11-B, 12-D.', 'written', '[]'::jsonb, 3, 'Nobody enjoys failing. Yet many successful people say that their failures taught them more (1)___ their successes. When we fail, we are forced to stop, think about what went (2)___ and try a different approach.
Thomas Edison is often (3)___ to have said that he did not fail thousands of times; he simply found thousands of ways that did not work. (4)___ the story is exaggerated, the idea behind it is important: progress often comes from (5)___ attempts.
In school, students are sometimes so (6)___ of making mistakes that they avoid difficult questions altogether. This may protect their marks in the short term, but it (7)___ them from learning. Teachers can help by (8)___ effort and treating mistakes as a normal part of learning.
Of course, learning from failure is not (9)___. It takes honesty to admit what went wrong and courage to try (10)___. But those who can do this are (11)___ to grow, both as students and as people, (12)___ those who never take risks.', 60),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Describe a scientific discovery or invention that you think has changed the world the most. Explain why.', null, 'video', '[]'::jsonb, 1, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Some people believe that students should specialise early, while others think a broad education is better. What is your view?', null, 'video', '[]'::jsonb, 2, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Talk about a teacher who has influenced you. What did they do, and how did it affect you?', null, 'video', '[]'::jsonb, 3, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Should universities make all courses available free online? Give reasons for your answer.', null, 'video', '[]'::jsonb, 4, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Describe a problem in your community and suggest how science or technology could help solve it.', null, 'video', '[]'::jsonb, 5, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Is it more important to be good at teamwork or to be able to work independently? Explain with examples.', null, 'video', '[]'::jsonb, 6, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Talk about a book, film or documentary that made you think differently about something.', null, 'video', '[]'::jsonb, 7, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Do you think artificial intelligence will make people more or less creative? Explain.', null, 'video', '[]'::jsonb, 8, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Describe a time you had to learn something difficult. How did you manage it?', null, 'video', '[]'::jsonb, 9, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Some say space exploration is a waste of money. Do you agree or disagree? Why?', null, 'video', '[]'::jsonb, 10, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Why do you want to study at the University of Hong Kong, and what do you hope to contribute?', null, 'video', '[]'::jsonb, 11, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Should mobile phones be banned in schools? Give your opinion and reasons.', null, 'video', '[]'::jsonb, 12, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Talk about an experiment or project you are proud of. What did you learn from it?', null, 'video', '[]'::jsonb, 13, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'What is the biggest challenge facing young people today, and how could it be addressed?', null, 'video', '[]'::jsonb, 14, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Describe a place you would like to visit and explain why.', null, 'video', '[]'::jsonb, 15, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Should governments prioritise economic growth or environmental protection? Explain your view.', null, 'video', '[]'::jsonb, 16, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'How has the internet changed the way students learn? Are the changes mostly positive?', null, 'video', '[]'::jsonb, 17, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Talk about a famous scientist you admire and explain what we can learn from them.', null, 'video', '[]'::jsonb, 18, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Is it better to live in a big city or a small town? Give reasons.', null, 'video', '[]'::jsonb, 19, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Describe a skill you would like to learn and explain how it would help you.', null, 'video', '[]'::jsonb, 20, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Do you think exams are a fair way to measure students'' ability? Explain.', null, 'video', '[]'::jsonb, 21, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Should people be allowed to use AI tools to write university assignments? Why or why not?', null, 'video', '[]'::jsonb, 22, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Talk about a time you worked with others to solve a problem.', null, 'video', '[]'::jsonb, 23, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'What qualities make a good scientist? Explain using examples.', null, 'video', '[]'::jsonb, 24, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Some people think that physics is only useful for scientists. Do you agree?', null, 'video', '[]'::jsonb, 25, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Describe an everyday object and explain the science behind how it works.', null, 'video', '[]'::jsonb, 26, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Should public transport be free? Give your reasons.', null, 'video', '[]'::jsonb, 27, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'How would you explain the importance of your favourite subject to someone who dislikes it?', null, 'video', '[]'::jsonb, 28, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Talk about a goal you have for the next five years and how you plan to achieve it.', null, 'video', '[]'::jsonb, 29, null, null),
  ('e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14', 'Do you think people today are too dependent on technology? Explain your view.', null, 'video', '[]'::jsonb, 30, null, null)
) as v(bank_id, title, description, question_type, follow_ups, sort_order, material, reading_time)
where not exists (select 1 from public.mock_interview_bank_questions b where b.bank_id = v.bank_id::uuid and b.title = v.title);

insert into public.mock_interview_questions (id, kind, title, school, program, description, is_active, is_system, preparation_time, response_time, blueprint, sim_shuffle, sim_retakes)
values
  ('e5c6d7f8-0021-4a9b-8c0d-4e5f6a7b8c21', 'school', 'HKU · Online Assessment Practice — Basic', 'The University of Hong Kong', 'Online Academic and Language Assessment', 'Basic level (similar to mock papers for the Multi-faceted Excellence Scheme): maths and physics questions take 2.5 minutes each, plus one cloze passage. HKU Online Academic and Language Assessment practice, in the format of HKU''s invitation email: Mathematics (10 questions, 45 minutes), Physics (10 questions, 45 minutes), English Language Proficiency (multiple choice, 20 minutes) and English Speaking (1 minute to prepare, 2 minutes to speak). Type your answers; reference answers appear on the review page. Practice questions, not real past questions.', true, true, 0, 270, '[{"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0016-4a9b-8c0d-4e5f6a7b8c16", "combined": false, "response": 150, "question_type": "written"}, {"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0017-4a9b-8c0d-4e5f6a7b8c17", "combined": false, "response": 150, "question_type": "written"}, {"prep": 0, "count": 1, "pool_id": "e5c6d7f8-0018-4a9b-8c0d-4e5f6a7b8c18", "combined": false, "response": 480, "question_type": "written"}, {"prep": 60, "count": 1, "pool_id": "e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14", "combined": false, "response": 120, "question_type": "video"}]'::jsonb, false, 0),
  ('e5c6d7f8-0015-4a9b-8c0d-4e5f6a7b8c15', 'school', 'HKU · Online Academic and Language Assessment (STEM)', 'The University of Hong Kong', 'Online Academic and Language Assessment', 'Standard level (A-level / IB): maths and physics questions take 4.5 minutes each. HKU Online Academic and Language Assessment practice, in the format of HKU''s invitation email: Mathematics (10 questions, 45 minutes), Physics (10 questions, 45 minutes), English Language Proficiency (multiple choice, 20 minutes) and English Speaking (1 minute to prepare, 2 minutes to speak). Type your answers; reference answers appear on the review page. Practice questions, not real past questions.', true, true, 0, 270, '[{"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0011-4a9b-8c0d-4e5f6a7b8c11", "combined": false, "response": 270, "question_type": "written"}, {"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0012-4a9b-8c0d-4e5f6a7b8c12", "combined": false, "response": 270, "question_type": "written"}, {"prep": 0, "count": 25, "pool_id": "e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13", "combined": false, "response": 48, "question_type": "written"}, {"prep": 60, "count": 1, "pool_id": "e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14", "combined": false, "response": 120, "question_type": "video"}]'::jsonb, false, 0),
  ('e5c6d7f8-0022-4a9b-8c0d-4e5f6a7b8c22', 'school', 'HKU · Online Assessment Practice — Advanced (AP level)', 'The University of Hong Kong', 'Online Academic and Language Assessment', 'Advanced level (AP Calculus BC / AP Physics C): maths and physics questions take 4.5 minutes each. HKU Online Academic and Language Assessment practice, in the format of HKU''s invitation email: Mathematics (10 questions, 45 minutes), Physics (10 questions, 45 minutes), English Language Proficiency (multiple choice, 20 minutes) and English Speaking (1 minute to prepare, 2 minutes to speak). Type your answers; reference answers appear on the review page. Practice questions, not real past questions.', true, true, 0, 270, '[{"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0019-4a9b-8c0d-4e5f6a7b8c19", "combined": false, "response": 270, "question_type": "written"}, {"prep": 0, "count": 10, "pool_id": "e5c6d7f8-0020-4a9b-8c0d-4e5f6a7b8c20", "combined": false, "response": 270, "question_type": "written"}, {"prep": 0, "count": 25, "pool_id": "e5c6d7f8-0013-4a9b-8c0d-4e5f6a7b8c13", "combined": false, "response": 48, "question_type": "written"}, {"prep": 60, "count": 1, "pool_id": "e5c6d7f8-0014-4a9b-8c0d-4e5f6a7b8c14", "combined": false, "response": 120, "question_type": "video"}]'::jsonb, false, 0)
on conflict (id) do nothing;
