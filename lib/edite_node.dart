import 'package:flutter/material.dart';
import 'package:sqlflit_task/sqldb.dart';

class EditeNode extends StatefulWidget {
  String textNote;
  int id;
  SqlDatabas sqlDatabas;
  VoidCallback onRefresh;

  EditeNode({
    super.key,
    required this.textNote,
    required this.id,
    required this.sqlDatabas,
    required this.onRefresh,
  });

  @override
  State<EditeNode> createState() => _EditeNodeState();
}

class _EditeNodeState extends State<EditeNode> {
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _noteController.text = widget.textNote;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            ' تعديل الملاحظة ',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xff00BFA6),
        ),
        body: Padding(
          padding: EdgeInsets.all(8),
          child: Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              border: Border.all(color: Color(0xFFEEEEEE)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.02),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'تعديل النص الحالي: ',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: _noteController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(fontSize: 15),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff00BFA6)),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      widget.sqlDatabas.updateData(
                        widget.id,
                        _noteController.text,
                      );
                      setState(() {
                        widget.onRefresh();
                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff00BFA6),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.save, color: Colors.white),
                        Text(
                          ' حفظ التغيرات ',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
