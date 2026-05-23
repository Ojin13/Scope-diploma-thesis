import 'package:injectable/injectable.dart';

export 'injectable.module.dart';

// Lets the main app pick up injectables declared in this package.
@InjectableInit.microPackage()
void initMicroPackage() {}
