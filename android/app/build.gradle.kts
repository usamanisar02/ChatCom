android {
    namespace "com.example.gifty_com"
    compileSdk 36

    defaultConfig {
        applicationId "com.example.gifty_com"
        minSdk 21
        targetSdk 36
        versionCode 1
        versionName "1.0"
    }

    buildTypes {
        release {
            minifyEnabled false
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
