import 'dart:io';
import 'package:excel/excel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart';

class Exalefile {

  Future<void> createxcelfile(int colIndex, int rowIndex, String val) async {

    var excel = Excel.createExcel();
    Sheet sheetObject = excel['فاتورة 1'];

    var cell = sheetObject.cell(CellIndex.indexByColumnRow(
        columnIndex: colIndex,
        rowIndex: rowIndex
    ));

    cell.value = TextCellValue(val);

    await saveExcel(excel);
  }

  Future<void> saveExcel(Excel excel) async {
    var status = await Permission.storage.request();

    if (status.isGranted) {
      var fileBytes = excel.save();

      String path = "/storage/emulated/0/Pictures/test.xlsx";

      File file = File(path);
      await file.create(recursive: true);
      await file.writeAsBytes(fileBytes!);

      print("تم الحفظ بنجاح في: $path");
    } else {
      print("فشل الحفظ: لم يتم منح إذن الوصول للملفات");
    }
  }
}