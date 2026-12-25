// Run once from the project folder: dart run tool/setup_android.dart
import 'dart:io';

void main() {
  final gradle = File('android/app/build.gradle.kts');
  final manifest = File('android/app/src/main/AndroidManifest.xml');
  if (!gradle.existsSync() || !manifest.existsSync()) {
    stderr.writeln('Could not find build.gradle.kts or AndroidManifest.xml.');
    exit(1);
  }

  var g = gradle.readAsStringSync();
  if (!g.contains('coreLibraryDesugaring')) {
    if (!g.contains('compileOptions {')) {
      stderr.writeln('No compileOptions block found. Nothing was changed.');
      exit(1);
    }
    g = g
        .replaceAll('JavaVersion.VERSION_11', 'JavaVersion.VERSION_17')
        .replaceFirst('compileOptions {',
            'compileOptions {\n        isCoreLibraryDesugaringEnabled = true');
    g += '\ndependencies {\n'
        '    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")\n}\n';
    gradle.writeAsStringSync(g);
  }

  var m = manifest.readAsStringSync();
  if (!m.contains('ScheduledNotificationReceiver')) {
    const plugin = 'com.dexterous.flutterlocalnotifications';
    m = m.replaceFirst('<application',
        '<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>\n    <application');
    m = m.replaceFirst('</application>', '''
    <receiver android:exported="false" android:name="$plugin.ScheduledNotificationReceiver" />
        <receiver android:exported="false" android:name="$plugin.ScheduledNotificationBootReceiver">
            <intent-filter>
                <action android:name="android.intent.action.BOOT_COMPLETED"/>
                <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
            </intent-filter>
        </receiver>
    </application>''');
    manifest.writeAsStringSync(m);
  }
  stdout.writeln('Android setup done.');
}
