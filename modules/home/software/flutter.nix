{
  lib,
  pkgs,
  ...
}:

with lib;
let
  androidSdk = androidComposition.androidsdk;
  buildToolsVersionForAapt2 = "36.0.0";
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    cmdLineToolsVersion = "13.0";
    # toolsVersion = "26.1.1";
    platformToolsVersion = "37.0.1";
    buildToolsVersions = [
      buildToolsVersionForAapt2
      "35.0.0"
    ];
    platformVersions = [
      "36"
    ];
    # tip: to run below includeEmulator in terminal because I know I'm gonna forget
    # avdmanager create avd -n pixel -k "system-images;android-36;google_apis;x86_64"
    # flutter emulators
    # flutter emulators --launch pixel
    includeEmulator = true;
    includeSystemImages = true;
    # emulatorVersion = "35.2.11";

    # includeCmdLineTools = true;
    systemImageTypes = [ "google_apis" ];
    abiVersions = [ "x86_64" ];
    includeSources = false;
    includeNDK = true;
    ndkVersions = [ "28.2.13676358" ]; # As mentioned in docs
    cmakeVersions = [ "3.22.1" ]; # Added from docs
    useGoogleAPIs = false;
    useGoogleTVAddOns = false;
    extraLicenses = [
      "android-googletv-license"
      "android-sdk-arm-dbt-license"
      "android-sdk-license"
      "android-sdk-preview-license"
      "google-gdk-license"
      "intel-android-extra-license"
      "intel-android-sysimage-license"
      "mips-android-sysimage-license"
      "android-googlexr-license"
    ];
  };
in
{

  nixpkgs.config = {
    android_sdk.accept_license = true;
  };

  home.packages = with pkgs; [
    jdk21
    # firebase-tools
    qemu_kvm
    androidSdk
    flutter
    # android-studio
  ];

  home.sessionVariables = {
    JAVA_HOME = pkgs.jdk21.home;
    ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
    ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";

    # Forces Flutter to use a writable cache instead of the Nix store
    PUB_CACHE = "$HOME/.pub-cache";
    GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/${buildToolsVersionForAapt2}/aapt2";
    ANDROID_USER_HOME = "$HOME/.android";
    ANDROID_AVD_HOME = "$HOME/.android/avd";
  };
}
