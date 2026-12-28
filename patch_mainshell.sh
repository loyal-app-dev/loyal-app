sed -i 's/bool isBusinessMode = false;/late bool isBusinessMode;/' lib/main.dart
sed -i '/late bool isBusinessMode;/a \
  @override\n  void initState() {\n    super.initState();\n    isBusinessMode = widget.forcedRole == '"'"'BUSINESS'"'"';\n  }' lib/main.dart
