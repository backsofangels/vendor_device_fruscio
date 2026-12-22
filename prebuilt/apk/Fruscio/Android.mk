LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := Fruscio
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := Fruscio.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := $(COMMON_ANDROID_PACKAGE_SUFFIX)
LOCAL_CERTIFICATE := PRESIGNED
# Dexpreopt would strip classes.dex and break the APK signature, blocking later updates.
LOCAL_DEX_PREOPT := false
# Strips unused AOSP apps. Launcher2 stays as HOME: move this list to the new launcher.
LOCAL_OVERRIDES_PACKAGES := \
    Email \
    Exchange2 \
    UnifiedEmail \
    TelephonyProvider \
    CalendarProvider \
    mms-common \
    MmsService \
    messaging \
    TeleService \
    Telecom \
    Dialer \
    CallLogBackup \
    CellBroadcastReceiver \
    PicoTts \
    OpenWnn \
    PrintSpooler \
    PrintRecommendationService \
    BookmarkProvider \
    Browser2 \
    Calendar \
    Calculator \
    ExactCalculator \
    DeskClock \
    Gallery2 \
    Camera2 \
    Music \
    MusicFX \
    QuickSearchBox \
    EasterEgg \
    BasicDreams \
    PhotoTable \
    WallpaperCropper \
    LiveWallpapersPicker \
    WallpaperBackup \
    EmergencyInfo \
    Stk \
    CarrierConfig \
    ManagedProvisioning \
    Protips \
    RetailDemo \
    SafetyRegulatorInfo \
    TV \
    TvSettings \
    Test \
    Contacts \
    ContactsProvider \
    BlockedNumberProvider \
    WAPPushManager \
    CaptivePortalLogin \
    PacProcessor \
    ProxyHandler \
    OneTimeInitializer \
    SharedStorageBackup \
    BackupRestoreConfirmation

include $(BUILD_PREBUILT)
