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

  // 创建一个空列表来存储.png文件的文件名
  List<String> pngFileNames = [];

  // 创建一个Directory对象，并用它来代表你的images目录
  final dir = Directory(assetAbsPath);

  // 获取这个目录下所有的文件和子目录
  var list = dir.listSync();

  // 遍历list中的每一个文件/子目录
  for (FileSystemEntity entity in list) {
    // 如果这个FileSystemEntity是一个文件，并且它的路径以.png结束
    if (entity is File && entity.path.endsWith('.png')) {
      // 获取文件名，并添加到pngFileNames列表中
      pngFileNames.add(entity.uri.pathSegments.last);
    }
  }

  // 输出我们找到的.png文件的文件名
  stdout.write("--- 存在的.png文件名称如下 ---\n");
  for (String fileName in pngFileNames) {
    stdout.write('$fileName\n');
  }
  stdout.write(pngFileNames.length);

  stdout.write('\n========\n');
  // 从文件中载入文本
  String imageDotDart = await File(imageNameFilePath).readAsString();

  List<String> noPngFileNames = [];
// 遍历所有的.png文件的文件名
  for (String fileName in pngFileNames) {
    // 检查文本中是否包含此文件名
    if (!imageDotDart.contains(fileName)) {
      // 如果文本不包含此文件名，从列表中删除它
      noPngFileNames.add(fileName);
    }
  }

  for (String fileName in noPngFileNames) {
    stdout.write('$fileName\n');
  }
  stdout.write(noPngFileNames.length);

  /// 直接读 直接衫
  Future<void> deleteUnusedImageWithPng(
      List<String?> imageNames, String subdirectory) async {
    for (var imageName in imageNames) {
      // 构建图片的完整路径
      var imagePath = '$assetAbsPath/$subdirectory/$imageName';

      // 如果subdirectory为空，则移除路径中的多余斜杠
      imagePath = imagePath.replaceAll('//', '/');
      var imageFile = File(imagePath);

      // 检查文件是否存在
      if (await imageFile.exists()) {
        // 删除文件
        await imageFile.delete();
        stdout.write('已删除: $imageName\n');
      } else {
        stdout.write('文件不存在: $imageName\n');
      }
    }
  }

  stdout.write("\n--- 删除根据变量名 未使用的图片文件 ---\n");
  await deleteUnusedImageWithPng(noPngFileNames, '');
  await deleteUnusedImageWithPng(noPngFileNames, '2.0x');
  await deleteUnusedImageWithPng(noPngFileNames, '3.0x');
}
