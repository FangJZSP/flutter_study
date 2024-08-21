import 'dart:io';

void main() async {
  stdout.write("--- 删除未使用图片 脚本 启动---\n");

  /// 项目目录
  var projectAbsRootPath = Directory.current.path;

  /// 图片所在的资源目录路径
  /// 需要自己手动更改为项目的图片资源路径
  var assetPath = "/lib/resources/images";

  /// 代码所在路径
  var libPath = "/lib";

  /// dart代码所在目录
  var libAbsPath = "$projectAbsRootPath$libPath";

  /// 图片所在资源目录绝对路径
  var assetAbsPath = "$projectAbsRootPath$assetPath";

  /// 集成项目 images 变量名的文件
  var imageNameFilePath = '$projectAbsRootPath/lib/common/images.dart';

  stdout.write(
      "projectRootPath:$projectAbsRootPath\nassets:$assetAbsPath\nlib:$libAbsPath\n");

  stdout.write("--- 开始整理 images.dart 文件中的变量名 ---\n");

  var imageNameFile = File(imageNameFilePath);

  var content = await imageNameFile.readAsString();

  var matches = RegExp("static const String (.*?) =").allMatches(content);

  /// images.dart 文件中所有变量名
  var imageNamesList = matches.map((m) => m.group(1)).toList();

  stdout.write("--- images.dart文件中的所有变量名列表以及长度 ---\n");
  stdout.write(imageNamesList);
  stdout.write(imageNamesList.length);

  stdout.write(
      "\n--- 开始查找项目中含有ImageNames.xxx的代码，如果xxx在imageNames列表中有,则从imageNames列表中删除 ---\n");

  stdout.write("--- 扫描lib目录下dart代码中含有的使用变量名---\n");

  final dartFiles = Directory(libAbsPath)
      .listSync(recursive: true)
      .where((entity) => entity is File && entity.path.endsWith('.dart'))
      .cast<File>();

  stdout.write("--- 移除 imageNamesList 列表中用过的变量名 ---\n");

  /// 适配该名字的使用方法
  var pattern = RegExp(r'ImageNames\.(\w+)');

  for (var dartFile in dartFiles) {
    var content = await dartFile.readAsString();
    var matches = pattern.allMatches(content);

    for (var match in matches) {
      var usedImageName = match.group(1);
      imageNamesList.remove(usedImageName);
    }
  }

  /// 现在imageNamesList只含有未使用的变量名
  stdout.write('--- 未使用的变量名 ---\n');
  stdout.write(imageNamesList);

  List notExistsImgNamesList = [];

  /// 执行删除 图片 方法
  Future<void> deleteUnusedImage(
      List<String?> imageNames, String subdirectory) async {
    stdout.write("--- 开始删除 $assetAbsPath/$subdirectory 路径下的图片 ---\n");
    for (var imageName in imageNames) {
      // 构建图片的完整路径
      var imagePath = '$assetAbsPath/$subdirectory/$imageName.png';

      // 如果subdirectory为空，则移除路径中的多余斜杠
      imagePath = imagePath.replaceAll('//', '/');
      var imageFile = File(imagePath);

      // 检查文件是否存在
      if (await imageFile.exists()) {
        // 删除文件
        //await imageFile.delete();
        stdout.write('已删除: $imageName\n');
      } else {
        stdout.write('文件不存在: $imageName\n');

        if (!notExistsImgNamesList.contains(imageName)) {
          notExistsImgNamesList.add(imageName);
        }
      }
    }
  }

  stdout.write("\n--- 根据变量名 删除未使用的图片 ---\n");
  await deleteUnusedImage(imageNamesList, '');
  await deleteUnusedImage(imageNamesList, '2.0x');
  await deleteUnusedImage(imageNamesList, '3.0x');

  stdout.write("\n--- 开始删除 根据变量名 但是文件名和变量名不符合的图像文件 ---\n");
  stdout.write(notExistsImgNamesList);
  stdout.write(notExistsImgNamesList.length);

  for (var unusedImageName in notExistsImgNamesList) {
    // 分别构建将要删除的字符串模式
    var realImageNamePattern =
        RegExp("static const String $unusedImageName = (.*?);");

    // 提取出图片的真实名称
    var realImageNameMatch = realImageNamePattern.firstMatch(content);
    if (realImageNameMatch != null) {
      var realImageName = realImageNameMatch.group(1);
      // 提取出来的是不包含“.png”的文件名，需要自行添加
      var realImageNameWithFormat = realImageName!;
      // 物理删除与变量名对应的图片
      // await deleteUnusedImage([realImageNameWithFormat], '');
      // await deleteUnusedImage([realImageNameWithFormat], '2.0x');
      // await deleteUnusedImage([realImageNameWithFormat], '3.0x');
    }
  }

  /// 启动删除文件中的字符串
  Future<void> deleteImgFileVar() async {
    stdout.write("\n--- 开始删除 images.dart 文件中未使用的图片变量 ---\n");

    // 读取 images.dart 文件内容
    var imagesContent = await imageNameFile.readAsString();

    for (var unusedImageName in imageNamesList) {
      // 构建将要删除的字符串模式
      var deletePattern =
          RegExp("static const String $unusedImageName = .*?;\n");
      // 通过将找到的模式替换为空，来删除代码
      imagesContent = imagesContent.replaceAll(deletePattern, '');
    }

    // 写回已更改的内容
    imageNameFile.writeAsString(imagesContent);

    stdout.write("--- 删除 images.dart 文件中未使用的图片变量 结束 ---\n\n");
  }

  //deleteImgFileVar();

  stdout.write("--- 删除未使用的图片 脚本 执行结束 ---");
}
