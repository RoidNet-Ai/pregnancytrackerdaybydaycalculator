import io

p = 'lib/data/app_spec.dart'
s = io.open(p, encoding='utf-8').read()

# 1. week 30's cards are attached, and the import goes with the others
old = "import 'week_cards_29.dart';"
assert s.count(old) == 1
s = s.replace(old, old + "\nimport 'week_cards_30.dart';")
i = s.find("weekNumber: 30,")
j = s.find("    Week(", i)
seg = s[i:j]
assert 'cards:' not in seg
k = seg.rfind("    ),")
seg = seg[:k] + "      cards: week30Cards,\n" + seg[k:]
s = s[:i] + seg + s[j:]

# 2. the placeholder headline was a vaccine, which the guard bans for weeks
#    that have cards. It only survived because the guard skips empty weeks.
old = """      titleEn: 'Week 30: the vaccines and the breathlessness',
      titleAr: 'الأسبوع الثلاثون: التطعيمات وضيق النفس',"""
new = """      titleEn: 'Week 30: the eyes can focus now',
      titleAr: 'الأسبوع الثلاثون: العينان تستطيعان التركيز الآن',"""
assert s.count(old) == 1
s = s.replace(old, new)

# 3. the relaxin mechanism, which no page gives
old = """      bodyEn: 'The hormone relaxin loosens every joint in the body, not only the pelvis, which is why knees and hips feel less stable and the lower back aches by the evening.',
      bodyAr: 'هرمون الريلاكسين يرخي كل مفاصل الجسم لا الحوض وحده، ولهذا تشعرين بعدم ثبات في الركبتين والوركين وألم في أسفل الظهر مساءً.',"""
new = """      bodyEn: 'Your sense of balance can be all over the place now as your centre of gravity changes, and that is why you may feel awkward and uncoordinated rather than because you have become clumsy.',
      bodyAr: 'قد يضطرب توازنك الآن مع تغيّر مركز ثقل جسمك، ولهذا قد تشعرين بالثقل وعدم التناسق، لا لأنك صرت كثيرة التعثر.',"""
assert s.count(old) == 1
s = s.replace(old, new)

io.open(p, 'w', encoding='utf-8').write(s)
print('ok')
