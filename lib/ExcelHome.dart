import 'package:flutter/material.dart';

import 'Exalefile.dart';
// قم بعمل import لكلاس الإكسل هنا

class ExcelHome extends StatefulWidget {
  @override
  _ExcelHomeState createState() => _ExcelHomeState();
}

class _ExcelHomeState extends State<ExcelHome> {
  final TextEditingController colController = TextEditingController();
  final TextEditingController rowController = TextEditingController();
  final TextEditingController valController = TextEditingController();

  final Exalefile excelService = Exalefile();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("واجب الدكتور مازن - إكسل"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "إدخال البيانات بإحداثيات محددة",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),

              buildInputField("رقم العمود (يبدأ من 0)", Icons.view_column, colController, TextInputType.number),
              SizedBox(height: 15),

              buildInputField("رقم الصف (يبدأ من 0)", Icons.table_rows, rowController, TextInputType.number),
              SizedBox(height: 15),

              buildInputField("القيمة المراد إدخالها", Icons.edit, valController, TextInputType.text),
              SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: () async {
                  // تحويل النصوص إلى أرقام والتحقق من صحتها
                  int? col = int.tryParse(colController.text);
                  int? row = int.tryParse(rowController.text);
                  String val = valController.text;

                  if (col != null && row != null && val.isNotEmpty) {
                   await excelService.createxcelfile(col, row, valController.text);
                   ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("تمت العملية بنجاح في العمود $col والصف $row")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("يرجى إدخال بيانات صحيحة")),
                    );
                  }
                },
                icon: Icon(Icons.save),
                label: Text("إرسال البيانات لملف الإكسل"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.teal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة مساعدة لبناء الحقول بشكل منسق
  Widget buildInputField(String label, IconData icon, TextEditingController controller, TextInputType type) {
    return TextField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.teal),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.teal, width: 2),
        ),
      ),
    );
  }
}