import 'dart:io';
import 'package:path/path.dart' as path;

void main() {
  print("---Analyze unused Assets----");
  // 项目目录
  var projectAbsRootPath = Directory.current.path;
  // 图片所在的资源目录路径
  var assetPath = "/images";
  // 项目中dart代码所在目录
  var libPath = "$projectAbsRootPath/lib";
  var assetAbPath = "$projectAbsRootPath$assetPath";

  print(
      "projectRootPath:$projectAbsRootPath   assets:$assetAbPath     lib:$libPath");
  print("----------开始查找图片--------------");

  // 遍历目录，将图片存储到list中的方法
  List<String> searchImage(String filePath) {
    var list = <String>[];
    var isDir = Directory(filePath).existsSync();
    if (isDir) {
      Directory(filePath).listSync().forEach((f) {
        if (path.basename(f.path).startsWith(".")) {
          print("${f.path}");
        } else {
          var tList = searchImage(f.path);
          list.addAll(tList);
        }
      });
    } else if (['.jpg', '.bmp', '.jpeg', '.rgb', '.tif', '.png']
        .contains(path.extension(filePath).toLowerCase())) {
      list.add(filePath);
    }
    return list;
  }

  // 项目中使用的图片资源路径集合
  var imageList = searchImage(assetAbPath);

  print("-------------遍历dart文件，分析未使用的图片---------");

  void matchAndDelImage(String contentStr, List<String> list) {
    // 遍历拷贝的list,操作原始的list，list.toList()是对原始的一个拷贝
    for (var imgPath in list.toList()) {
      // 以文件名匹配图片的使用
      var index = imgPath.indexOf(assetPath);
      var imgName = imgPath.substring(index + 1);
      var imgNameShix = path.basename(imgName);
      var match = RegExp(imgNameShix).hasMatch(contentStr);
      if (match) {
        list.remove(imgPath);
      }
    }
  }

  void searchImageInDart(String filePath, List<String> list) {
    if (filePath.contains(".DS_Store") ||
        filePath.contains(".png") ||
        filePath.contains(".ttf") ||
        Directory(filePath).existsSync()) {
      return;
    }

    var file = File(filePath);
    if (file.existsSync()) {
      var contentStr = file.readAsStringSync();
      if (contentStr.isNotEmpty) {
        matchAndDelImage(contentStr, list);
      }
    }
  }

  // 开始分析
  searchImageInDart(libPath, imageList);

  print("------在dart文件中未找到被使用的图片如下-----size:${imageList.length}");
  for (var img in imageList) {
    print("may be unused-->$img");
    // File(img).deleteSync(); // Uncomment to delete the file
  }
  print("-------------------分析完成-------------------------------");
}
