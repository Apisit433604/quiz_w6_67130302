// เปลี่ยนเป็นรหัสนักศึกษาของตนเอง
const String studentId = '67130302';

// ใช้สูตรคำนวณเดิมที่มีอยู่ใน starter (ตัวอย่างนี้คืนค่า minTitle: 3–5, maxPages: 300–700)
int get minTitle =>
    3 + (int.parse(studentId.substring(studentId.length - 1)) % 3);

int get maxPages =>
    300 + (int.parse(studentId.substring(studentId.length - 2)) % 5) * 100;
