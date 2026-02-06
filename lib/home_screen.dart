import 'package:flutter/material.dart';
import 'package:sqlflit_task/big_cart.dart';
import 'package:sqlflit_task/edite_node.dart';
import 'package:sqlflit_task/smile_card.dart';
import 'package:sqlflit_task/sqldb.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SqlDatabas sqlDatabas = SqlDatabas();
  late List<Map> item = [];

  itemdatabase() async {
    final data = await sqlDatabas.readData();
    setState(() {
      item = data;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    itemdatabase();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            ' ملاحظاتي ',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xff00BFA6),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BigCart(sqlDatabas: sqlDatabas, onRefresh: itemdatabase),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  'كل الملاحظات',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
              SizedBox(height: 15),
              Expanded(
                child: ListView.builder(
                  itemCount: item.length,
                  itemBuilder: (context, index) {
                    return SmileCard(
                      text: item[index]['note'].toString(),
                      onEdit: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder:
                                (context) => EditeNode(
                                  textNote: item[index]['note'].toString(),
                                  id: item[index]['id'],
                                  sqlDatabas: sqlDatabas,
                                  onRefresh: itemdatabase,
                                ),
                          ),

                        );
                        setState(() {
                          itemdatabase();
                        });
                      },
                      onDelete: () {
                        sqlDatabas.deleateData(item[index]['id']);
                        setState(() {
                          itemdatabase();
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
