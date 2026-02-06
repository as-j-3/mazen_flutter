import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sqlflit_task/sqldb.dart';

class BigCart extends StatefulWidget {
  SqlDatabas sqlDatabas;
  VoidCallback onRefresh;
   BigCart({super.key,required this.sqlDatabas,required this.onRefresh});

  @override
  State<BigCart> createState() => _BigCartState();
}

class _BigCartState extends State<BigCart> {
  final TextEditingController _noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Container(
        width: double.infinity,
        height: 150,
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
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'اضافة ملاحظة جديدة ',
                style: TextStyle(
                  color: Colors.grey[900],
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _noteController,
                      decoration: InputDecoration(
                        hintText: 'اكتب ملاحظتك هنا... ',
                        hintStyle: TextStyle(fontSize: 15),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff00BFA6)),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff00BFA6),
                    ),

                    onPressed: () {
                      widget.sqlDatabas.insertData(_noteController.text);
                      setState(() {
                        widget.onRefresh();
                      });

                    },
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),

    );
  }
}
