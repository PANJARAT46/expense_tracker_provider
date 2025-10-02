final TextEditingController _titleController = TextEditingController();
final TextEditingController _contentController = TextEditingController();
void _insert() async {
  // สร้าง Map ของข้อมูลที่จะเพิ่ม
  Map<String, dynamic> row = {
    'title': _titleController.text,
    'content': _contentController.text,
  };
  // เรียกใช้เมธอด insert และรับ id ที่ถูกสร้างขึ้นกลับมา
  final id = await dbHelper.insert(row);
  print('Inserted row id: $id');
  // เคลียร์ TextField หลังจากเพิ่มข้อมูล
  _titleController.clear();
  _contentController.clear();
}
 