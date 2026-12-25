# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: อภิสิทธิ์ สุขเสนา
รหัสนักศึกษา: 67130302
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 · maxPages = 500

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)

- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด):
  `lib/screens/add_screen.dart:26-32`
  ```dart
  String? validateTitle(String? value) {
    final text = (value ?? '').trim();
    if (text.length < minTitle) {
      return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
    }
    return null;
  }
  ```

input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ "abcd" ข้อความ error ที่ขึ้น: ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร → screenshots/s2_error.png

input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ " abcde "

ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะใน validateTitle เรียก .trim() เพื่อตัดช่องว่างด้านหน้าและด้านหลังออกก่อนนำไปเช็ก .length ทำให้ระบบนับเฉพาะความยาวของตัวอักษรจริงเท่านั้น

## A2 · setState (Q1)

บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): lib/screens/home_screen.dart:41-43

ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: หน้าจอไม่เปลี่ยนแปลง (ชื่อหนังสือไม่ขีดฆ่า ไอคอนไม่เปลี่ยน และตัวนับด้านบนไม่เพิ่ม) เพราะแม้ค่าในตัวแปร book.finished จะเปลี่ยนเป็น true ในหน่วยความจำแล้ว แต่ Flutter ไม่ทราบว่าข้อมูลมีการเปลี่ยนแปลงจึงไม่สั่งเรียก build() เพื่อวาดหน้าจอใหม่

(ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)

วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด): lib/screens/home*screen.dart:21-31
final Book? newBook = await Navigator.push<Book>(
context,
MaterialPageRoute(builder: (*) => const AddScreen()),
);
if (!mounted) return;
if (newBook != null) {
setState(() {
\_books.add(newBook);
});
}
ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ค่าเป็น null และจัดการที่บรรทัด if (newBook != null) (lib/screens/home_screen.dart:26) ทำให้ไม่เข้าบล็อก setState และไม่มีการเพิ่มหนังสือลงในรายการ

ทำไมต้องตรวจ mounted หลัง await: เพราะระหว่างที่รอผลลัพธ์จาก Navigator.push ด้วย await หากหน้า HomeScreen ถูกปิดหรือถอดออกจาก Widget Tree ไปก่อนที่จะได้รับค่ากลับ การเรียกใช้ setState หรือ context ต่อจากนั้นจะทำให้เกิด runtime error ได้ การตรวจ if (!mounted) return; จึงช่วยป้องกันไม่ให้โค้ดทำงานต่อเมื่อ Widget ไม่อยู่บนหน้าจอแล้ว

## A4 · ข้อมูลระหว่างหน้า (Q2)

Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่งออบเจกต์ Book ที่ผู้ใช้แตะเลือก ไปทางพารามิเตอร์ book ใน constructor ของ DetailScreen (lib/screens/home_screen.dart:37)

DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่งค่า bool คือ true กลับไปทาง Navigator.pop(context, true) เมื่อผู้ใช้กดปุ่ม "อ่านจบแล้ว" (lib/screens/detail_screen.dart:27)

list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: list ของหนังสือ (\_books) อยู่ที่ HomeScreen (lib/screens/home_screen.dart:16) เพราะ HomeScreen เป็นหน้าหลักที่ต้องใช้แสดงรายการและอัปเดตตัวนับตลอดอายุการใช้งานของแอป ถ้าไปเก็บไว้ใน AddScreen เมื่อปิดหน้าเพิ่มหนังสือ (pop) ข้อมูลก็จะถูกทำลายทิ้งไปพร้อมกับหน้าจอนั้น

controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): ในเมธอด dispose() ของ \_AddScreenState (lib/screens/add_screen.dart:18-23)

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)

ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Gemini ช่วยวางโครงสร้างโค้ดหน้าจอ HomeScreen, AddScreen, DetailScreen, ช่วยตรวจสอบ error การ import ไฟล์ข้ามโฟลเดอร์ และช่วยร่างคำอธิบายใน ANSWERS.md

ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ตรวจสอบและแก้รหัสนักศึกษาใน lib/config.dart, แก้ path ของ import ให้ตรงกับโครงสร้างโฟลเดอร์จริง (lib/models/ และ lib/screens/), รันทดสอบแอปบน Chrome เพื่อตรวจการ validate และจับภาพหน้าจอทั้ง 4 ภาพด้วยตัวเอง
