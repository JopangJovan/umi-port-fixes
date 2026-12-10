.class public Lcom/android/server/bluetooth/BluetoothManagerService;
.super Ljava/lang/Object;
.source "BluetoothManagerService.java"


# static fields
.field private static final ADDR_PATTERN:Ljava/util/regex/Pattern;

.field private static final ADD_PROXY_DELAY:Ljava/time/Duration;

.field static final BLUETOOTH_OFF:I = 0x0

.field static final BLUETOOTH_ON_BLUETOOTH:I = 0x1

.field private static final DBG:Z

.field private static final DEGRADED_PERFORMANCE:Z

.field private static final HW_MULTIPLIER:I

.field static final MESSAGE_BLUETOOTH_SERVICE_CONNECTED:I = 0x28

.field static final MESSAGE_BLUETOOTH_SERVICE_DISCONNECTED:I = 0x29

.field static final MESSAGE_BLUETOOTH_STATE_CHANGE:I = 0x3c

.field static final MESSAGE_RESTART_BLUETOOTH_SERVICE:I = 0x2a

.field static final MESSAGE_RESTORE_USER_SETTING_OFF:I = 0x1f5

.field static final MESSAGE_TIMEOUT_BIND:I = 0x64

.field private static final ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

.field private static final ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

.field private static final ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

.field static final SERVICE_RESTART_DELAY:Ljava/time/Duration;

.field private static final STATE_TIMEOUT:Ljava/time/Duration;

.field private static final TAG:Ljava/lang/String; = "BluetoothManagerService"

.field static final TIMEOUT_BIND:Ljava/time/Duration;

.field private static mPolicy:I

.field private static mainBuffer:Ljava/lang/String;

.field private static subBuffer:Ljava/lang/StringBuilder;


# instance fields
.field logDir:Ljava/io/File;

.field logDirp:Ljava/lang/String;

.field private mAIDL_enable:Z

.field private final mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

.field private mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

.field private mAddress:Ljava/lang/String;

.field private mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

.field mAllowBleOnMode:Ljava/util/Set;

.field private final mAllowBleOnModeLock:Ljava/lang/Object;

.field private mAutoOn:Lcom/android/server/bluetooth/AutoOn;

.field private final mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

.field private final mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

.field private final mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

.field private final mCallbacks:Landroid/os/RemoteCallbackList;

.field private mChinaThirdPartyAppName:Ljava/lang/String;

.field private final mConfigAllowAutoOn:Z

.field private final mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private final mCrashTimestamps:Ljava/util/List;

.field private mCrashes:I

.field mDisallowedBleOnModeList:Ljava/util/Set;

.field private final mDutApps:Ljava/util/HashSet;

.field private mDutMode:Z

.field private mEnable:Z

.field private mEnableExternal:Z

.field private mHIDL_enable:Z

.field final mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

.field private final mHciInstanceName:Ljava/lang/String;

.field private mIsBootCompleted:Z

.field private mLastBindingTime:Ljava/time/Instant;

.field private final mLooper:Landroid/os/Looper;

.field private mName:Ljava/lang/String;

.field private mPendingUser:Landroid/os/UserHandle;

.field private mQuietEnable:Z

.field private mQuietEnableExternal:Z

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private mRetryCounter:I

.field private mSehBluetoothAidl:Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

.field private mSehBluetoothHidl:Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

.field private mSharingRestriction:Lcom/android/server/bluetooth/SharingRestriction;

.field private mShutdown:Z

.field private mShutdownInProgress:Z

.field private final mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

.field private mTelephonyCountryCode:Ljava/lang/String;

.field private mTelephonyHandler:Landroid/os/Handler;

.field private final mTimeProvider:Lcom/android/bluetooth/util/TimeProvider;

.field private mUser:Landroid/os/UserHandle;

.field private mUserContext:Landroid/content/Context;

.field private mWifiCountryCode:Ljava/lang/String;

.field private mWifiHandler:Landroid/os/Handler;

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field mainBfp:Ljava/lang/String;

.field mainF:Ljava/io/File;

.field subBfp:Ljava/lang/String;

.field subF:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$4KeXPoGP6MvFBtlNPl49_kp0WGw(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->enableFromAutoOn()Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JQ4hllseBDQG1c8Zb3_T5z4Lp80(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 3020
    invoke-virtual {p0, p1, v0, v1}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 3024
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Disabled component: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static synthetic $r8$lambda$JZpAwGp3CidBzvPX7KXTOp4H1uc(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$delayModeChangedIfNeeded$1(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SL5cF1fBUr77P4P5KvkliXL37iM(Ljava/util/concurrent/CompletableFuture;)V
    .locals 2

    .line 1493
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "--- Successfully received Bluetooth death ---"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1494
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$WAOiiDxP6RQ0rzxNZFGYwiXs35o(Landroid/os/HidlSupport$Mutable;ZLjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 3415
    iput-object p2, p0, Landroid/os/HidlSupport$Mutable;->value:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static synthetic $r8$lambda$bVgekjAnhVtmEHR0hedndm4aexo(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onUserSwitching$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$c-yVqZgynwFpbcZPuzBOMNN0IOI(Landroid/os/HidlSupport$Mutable;ZLjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 3334
    iput-object p2, p0, Landroid/os/HidlSupport$Mutable;->value:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static synthetic $r8$lambda$lbvLqiTBdMwk3JGz7Vku7_i5S6A(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onSatelliteModeChanged$3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$mEg2cXMVKTedhGh5rTzO8_lylpM(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onAirplaneModeChanged$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$rCeU_9dMOUXl1E4W1r_1uFfucXw(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/Runnable;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->post(Ljava/lang/Runnable;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rDPvOYftjIjKkdMEUdtvvVn-_FM(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$factoryReset$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$szN8o7u3gfj2AHNWYownAFUK-hg(Ljava/lang/String;Landroid/content/pm/ComponentInfo;)Landroid/content/ComponentName;
    .locals 1

    .line 3017
    new-instance v0, Landroid/content/ComponentName;

    iget-object p1, p1, Landroid/content/pm/ComponentInfo;->name:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic $r8$lambda$taX2ZWyB4L1mHeMdmY0AJgX44lc(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOffIfNeeded(ILjava/lang/String;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$w170-40dcCZ73OD0JGAgW6KGp3w(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onRoleGranted()Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xznbIEOAYscteQ0WWoVOXNMn4Ac(Landroid/content/pm/ComponentInfo;)Z
    .locals 0

    .line 3015
    iget-boolean p0, p0, Landroid/content/pm/ComponentInfo;->enabled:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$zbDx9ZT8etsUpcmukVRivfkwUMw(Ljava/util/Set;Landroid/content/pm/ComponentInfo;)Z
    .locals 0

    .line 3016
    iget-object p1, p1, Landroid/content/pm/ComponentInfo;->name:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveLogs(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/ActiveLogs;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAirplaneModeController(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/airplane/AirplaneModeController;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/bluetooth/IBluetoothCallback;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnection(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDutApps(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/HashSet;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutApps:Ljava/util/HashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDutMode(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .locals 0

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .locals 0

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHciInstanceName(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/lang/String;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHciInstanceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;)I
    .locals 0

    .line 0
    iget p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;Lcom/android/server/bluetooth/AdapterBinder;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmQuietEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .locals 0

    .line 0
    iput p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmShutdownInProgress(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdownInProgress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$maddCrashLog(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->addCrashLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddDutApp(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->addDutApp(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbroadcastToAdapters(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastToAdapters(Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckItPolicy(Lcom/android/server/bluetooth/BluetoothManagerService;Z)I
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->checkItPolicy(Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdisableBluetoothComponents(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableBluetoothComponents()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleAirplaneModeChanged(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleAirplaneModeChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRestartMessage(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleRestartMessage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpost(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/Runnable;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->post(Ljava/lang/Runnable;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mprepareRestartMessage(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->prepareRestartMessage(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpropagateOffToBleOn(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->propagateOffToBleOn(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecoverBluetoothServiceFromError(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->recoverBluetoothServiceFromError(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->resetAdapter()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendBluetoothServiceDownCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceDownCallback()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendDisableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendDisableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendEnableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;ZI)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessage(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessage(Lcom/android/server/bluetooth/BluetoothManagerService;III)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessage(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendSinkStateChangeCallback(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendSinkStateChangeCallback(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBluetoothPersistedState(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstoreAddress(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->storeAddress(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetADDR_PATTERN()Ljava/util/regex/Pattern;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ADDR_PATTERN:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDBG()Z
    .locals 1

    .line 0
    sget-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->DBG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetON_AIRPLANE_MODE_CHANGED_TOKEN()Ljava/lang/Object;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmPolicy()I
    .locals 1

    .line 0
    sget v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    return v0
.end method

.method static bridge synthetic -$$Nest$smcreateDeathNotifier(Landroid/os/IBinder;)Ljava/util/concurrent/CompletableFuture;
    .locals 0

    .line 0
    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->createDeathNotifier(Landroid/os/IBinder;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smgetCoverScreenBundle(Landroid/content/Context;)Landroid/os/Bundle;
    .locals 0

    .line 0
    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getCoverScreenBundle(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smisFlipModel()Z
    .locals 1

    .line 0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isFlipModel()Z

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smisFolded()Z
    .locals 1

    .line 0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isFolded()Z

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smkillBluetoothProcess(Lcom/android/server/bluetooth/AdapterBinder;Ljava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->killBluetoothProcess(Lcom/android/server/bluetooth/AdapterBinder;Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 196
    const-string v0, "ro.product_ship"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->DBG:Z

    .line 201
    const-string v0, "^([0-9A-F]{2}:){5}[0-9A-F]{2}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ADDR_PATTERN:Ljava/util/regex/Pattern;

    .line 204
    const-string v0, "ro.hw_timeout_multiplier"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/android/server/bluetooth/BluetoothManagerService;->HW_MULTIPLIER:I

    .line 205
    const-string v2, "bluetooth.hardware.degraded_performance_mode.enabled"

    const/4 v3, 0x0

    .line 206
    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/server/bluetooth/BluetoothManagerService;->DEGRADED_PERFORMANCE:Z

    const-wide/16 v3, 0x190

    .line 211
    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v3

    sput-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_DELAY:Ljava/time/Duration;

    const-wide/16 v3, 0x64

    .line 212
    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v3

    sput-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->ADD_PROXY_DELAY:Ljava/time/Duration;

    if-nez v2, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x4

    .line 219
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND:Ljava/time/Duration;

    .line 220
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->STATE_TIMEOUT:Ljava/time/Duration;

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v1, 0x8

    .line 216
    invoke-static {v1, v2}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v3

    int-to-long v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v3

    sput-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND:Ljava/time/Duration;

    .line 217
    invoke-static {v1, v2}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v1

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->STATE_TIMEOUT:Ljava/time/Duration;

    :goto_1
    const/4 v0, 0x2

    .line 283
    sput v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    .line 319
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    .line 522
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    .line 523
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    .line 524
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothComponent;Lcom/android/bluetooth/util/TimeProvider;)V
    .locals 8

    .line 759
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    .line 257
    new-instance v0, Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-direct {v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;-><init>()V

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/List;

    .line 259
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    const/4 v0, 0x0

    .line 268
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    .line 270
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    const/4 v1, 0x0

    .line 273
    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 274
    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mWifiHandler:Landroid/os/Handler;

    .line 275
    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mTelephonyHandler:Landroid/os/Handler;

    .line 276
    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mWifiCountryCode:Ljava/lang/String;

    .line 277
    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mTelephonyCountryCode:Ljava/lang/String;

    .line 300
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    .line 301
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 302
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdownInProgress:Z

    .line 304
    iput v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    .line 309
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    .line 310
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 312
    iput v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    .line 313
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsBootCompleted:Z

    .line 321
    const-string v1, "/data/misc/bluedroiddump"

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDirp:Ljava/lang/String;

    .line 322
    const-string v1, "/data/misc/bluedroiddump/mainBuffer.log"

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBfp:Ljava/lang/String;

    .line 323
    const-string v1, "/data/misc/bluedroiddump/subBuffer.log"

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBfp:Ljava/lang/String;

    .line 327
    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$1;

    invoke-direct {v1, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$1;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    .line 663
    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$2;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$2;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 886
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutMode:Z

    .line 928
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    .line 989
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDisallowedBleOnModeList:Ljava/util/Set;

    .line 992
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnMode:Ljava/util/Set;

    .line 993
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnModeLock:Ljava/lang/Object;

    .line 1827
    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-direct {v1, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    .line 760
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 761
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/content/ContentResolver;

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    .line 762
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, p2

    check-cast v2, Landroid/os/Looper;

    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    .line 763
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHciInstanceName:Ljava/lang/String;

    .line 764
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    .line 765
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p5, Lcom/android/bluetooth/util/TimeProvider;

    iput-object p5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mTimeProvider:Lcom/android/bluetooth/util/TimeProvider;

    .line 766
    new-instance p4, Lcom/android/server/bluetooth/ActiveLogs;

    invoke-direct {p4}, Lcom/android/server/bluetooth/ActiveLogs;-><init>()V

    iput-object p4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    .line 768
    new-instance v6, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-direct {v6, p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;)V

    iput-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 769
    new-instance p4, Lcom/android/server/bluetooth/BleAppManager;

    new-instance p5, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda11;

    invoke-direct {p5, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    new-instance v2, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-direct {p4, p5, v2}, Lcom/android/server/bluetooth/BleAppManager;-><init>(Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function1;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function2;)V

    iput-object p4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    .line 772
    new-instance p4, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda13;

    invoke-direct {p4, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-static {p2, v1, p4}, Lcom/android/server/bluetooth/BleScanSettingListener;->initialize(Landroid/os/Looper;Landroid/content/ContentResolver;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function0;)V

    .line 774
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 775
    const-string p2, "android.os.action.SETTING_RESTORED"

    invoke-virtual {v4, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 776
    const-string p2, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v4, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 778
    const-string p2, "android.app.action.DEVICE_POLICY_MANAGER_STATE_CHANGED"

    invoke-virtual {v4, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/16 p2, 0x3e8

    .line 780
    invoke-virtual {v4, p2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 781
    const-string p2, "com.samsung.bluetooth.adapter.action.ADD_DUT_APP"

    invoke-virtual {v4, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v7, 0x2

    move-object v2, p1

    .line 782
    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 788
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object p1

    const-string p2, "bluetooth_name"

    .line 789
    invoke-virtual {p1, v1, p2}, Lcom/android/server/bluetooth/BluetoothServerProxy;->settingsSecureGetString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 787
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->validateLocalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    .line 792
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object p1

    const-string p2, "bluetooth_address"

    .line 793
    invoke-virtual {p1, v1, p2}, Lcom/android/server/bluetooth/BluetoothServerProxy;->settingsSecureGetString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    .line 796
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBluetoothPersistedState()I

    move-result p1

    if-eqz p1, :cond_0

    .line 799
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isRestrictedBtPolicy()Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 802
    const-string p2, "bluetooth.server.automatic_turn_on"

    .line 803
    invoke-static {p2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConfigAllowAutoOn:Z

    .line 805
    sget-object p4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p5, Ljava/lang/StringBuilder;

    const-string v0, "BluetoothManagerService Start with: Name="

    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " Address="

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    .line 809
    invoke-static {v0}, Lcom/android/server/bluetooth/Log;->address(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " HciInstance="

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " BluetoothAllowed="

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 811
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result p3

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, " PersistentState="

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " EnableExternal="

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " AutoOnEnabled="

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 805
    invoke-static {p4, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutApps:Ljava/util/HashSet;

    .line 818
    const-string p2, "com.android.bluetooth"

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 820
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDisallowedBleOnModeList:Ljava/util/Set;

    const-string p1, "com.google.android.gms"

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private actionWhenBluetoothReachStateOff(I)V
    .locals 3

    .line 2501
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "actionWhenBluetoothReachStateOff(): prveState = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2510
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    if-eqz v1, :cond_0

    .line 2511
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "actionWhenBluetoothReachStateOff(): Resume user switch to "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2512
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 2514
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->executeUserSwitch(Landroid/os/UserHandle;)V

    return-void

    :cond_0
    const/16 v1, 0x10

    if-eq p1, v1, :cond_1

    .line 2519
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "actionWhenBluetoothReachStateOff(): Invalid previous state: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2522
    :cond_1
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x2a

    invoke-virtual {p1, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2523
    const-string p0, "actionWhenBluetoothReachStateOff(): Skipped since a restart is already scheduled"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2526
    :cond_2
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result p1

    if-nez p1, :cond_3

    .line 2527
    const-string p0, "actionWhenBluetoothReachStateOff(): There is no BLE app registered, staying OFF"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2530
    :cond_3
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2531
    const-string p1, "actionWhenBluetoothReachStateOff(): Airplane mode forces Bluetooth to stay OFF. Clearing BLE apps"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2532
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 2533
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    return-void

    .line 2542
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "actionWhenBluetoothReachStateOff(): staying OFF and clearing BLE apps (ble apps="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2547
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 2548
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    return-void
.end method

.method private actionWhenBluetoothReachStateOn()V
    .locals 3

    .line 2468
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz v0, :cond_0

    .line 2469
    invoke-virtual {v0}, Lcom/android/server/bluetooth/AutoOn;->notifyBluetoothOn()V

    .line 2472
    :cond_0
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-nez v0, :cond_1

    .line 2473
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "actionWhenBluetoothReachStateOn(): mEnable is false. Turning off"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2474
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    return-void

    .line 2478
    :cond_1
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    if-eqz v0, :cond_3

    .line 2480
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 2482
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 2483
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "actionWhenBluetoothReachStateOn(): Resume user switch to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2487
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->prepareUserSwitch(Landroid/os/UserHandle;)V

    return-void

    .line 2491
    :cond_2
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "actionWhenBluetoothReachStateOn(): Already on correct user. Discard user switch"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 2492
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    .line 2495
    :cond_3
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothOnCallback()V

    return-void
.end method

.method private addCrashLog()V
    .locals 4

    .line 2629
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/List;

    monitor-enter v0

    .line 2630
    :try_start_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x64

    if-ne v1, v2, :cond_0

    .line 2631
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 2633
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/List;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2634
    iget v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    .line 2635
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private addDutApp(Ljava/lang/String;)V
    .locals 3

    .line 890
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addDutApp() - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutApps:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 892
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez p0, :cond_0

    .line 893
    const-string p0, "addDutApp() :: mAdapter is null"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 897
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/AdapterBinder;->addDutApp(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 899
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "Fail to addDutApp"

    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private autoOnSetupTimer()V
    .locals 1

    .line 2952
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-nez p0, :cond_0

    .line 2953
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "AutoOn is not supported in current config. Nothing to do"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2956
    :cond_0
    invoke-virtual {p0}, Lcom/android/server/bluetooth/AutoOn;->resetAutoOnTimer()V

    return-void
.end method

.method private bindToAdapter()V
    .locals 6

    .line 2241
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    const-string v1, "There is no user to start for"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2243
    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroid/bluetooth/IAdapter;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2244
    const-string v1, "android.bluetooth.adapter.extra.LOCAL_NAME"

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2245
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    invoke-virtual {v1}, Lcom/android/server/bluetooth/BluetoothComponent;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2248
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutMode:Z

    if-eqz v1, :cond_0

    .line 2249
    const-string v2, "DutMode"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2253
    :cond_0
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Start binding to the Bluetooth service with intent="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2254
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLastBindingTime:Ljava/time/Instant;

    .line 2255
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    const/16 v5, 0x41

    invoke-virtual {v2, v0, v3, v5, v4}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2256
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fail to bind intent="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2257
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/16 v0, 0xe

    const/16 v1, 0xa

    .line 2258
    invoke-direct {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    .line 2259
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 2260
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    .line 2261
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    return-void

    .line 2266
    :cond_1
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsBootCompleted:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND:Ljava/time/Duration;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND:Ljava/time/Duration;

    const-wide/16 v1, 0x14

    invoke-virtual {v0, v1, v2}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v0

    :goto_0
    const/16 v1, 0x64

    .line 2267
    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(ILjava/time/Duration;)V

    return-void
.end method

.method private bleOnToOff()V
    .locals 4

    .line 2312
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2313
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bleOnToOff: Impossible transition from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2316
    :cond_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "bleOnToOff: Sending request"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2318
    :try_start_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/AdapterBinder;->bleOnToOff()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2320
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v3, "Unable to call bleOnToOff()"

    invoke-static {v2, v3, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/16 v0, 0x10

    .line 2322
    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void
.end method

.method private bleOnToOffIfNeeded(ILjava/lang/String;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 3

    .line 1300
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1301
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "bleOnToOffIfNeeded: nothing to do - current state is: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1302
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 1304
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 1305
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, p2, v2}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZLjava/lang/String;Z)V

    .line 1306
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    .line 1307
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method private bleOnToOn()V
    .locals 4

    .line 2298
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2299
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bleOnToOn: Impossible transition from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2302
    :cond_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "bleOnToOn: sending request"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2304
    :try_start_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/AdapterBinder;->bleOnToOn()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2306
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v3, "Unable to call bleOnToOn()"

    invoke-static {v2, v3, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/16 v0, 0xb

    .line 2308
    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void
.end method

.method private bleTurningOnToOff()V
    .locals 3

    .line 2326
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xe

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2329
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "bleTurningOnToOff: Sending request"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2330
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez v2, :cond_1

    .line 2331
    invoke-static {}, Lcom/android/server/bluetooth/RolePermissionListener;->unregister()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2332
    const-string v2, "bleTurningOnToOff: Unregistered from RolePermissionListener"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2335
    :cond_0
    const-string v2, "bleTurningOnToOff: Cancel binding"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2336
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 2338
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v2, 0x28

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2343
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v2, 0x3c

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    const/16 v0, 0xa

    .line 2345
    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void

    .line 2327
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bleTurningOnToOff: Impossible from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private bluetoothStateChangeHandler(II)V
    .locals 6

    .line 2384
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bluetoothStateChangeHandler("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2386
    invoke-static {p1}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2388
    invoke-static {p2}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2390
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    filled-new-array {p2}, [I

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2392
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Already in state "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0xa

    if-ne p2, v1, :cond_1

    .line 2398
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceDownCallback()V

    .line 2399
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->unbindAndFinish()V

    .line 2401
    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 2402
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v3, "After shutdown"

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2403
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    .line 2408
    :cond_1
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v2, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    .line 2410
    const-string v2, "android.bluetooth.adapter.action.BLE_STATE_CHANGED"

    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastIntentStateChange(Ljava/lang/String;II)V

    .line 2411
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendSamsungBleStateChanged(II)V

    .line 2413
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendStateChangedCallback(I)V

    .line 2416
    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleState(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    move v2, p1

    .line 2417
    :goto_0
    invoke-static {p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleState(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v1

    goto :goto_1

    :cond_3
    move v3, p2

    :goto_1
    const/16 v4, 0xd

    if-eq v2, v3, :cond_6

    .line 2420
    const-string v5, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p0, v5, v2, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastIntentStateChange(Ljava/lang/String;II)V

    if-ne v3, v1, :cond_4

    .line 2422
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothOffCallback()V

    .line 2426
    :cond_4
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v3, 0xb

    filled-new-array {v3, v4}, [I

    move-result-object v5

    .line 2427
    invoke-virtual {v2, v5}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v2

    if-eqz v2, :cond_6

    if-ne p2, v3, :cond_5

    const/16 v2, 0x4c

    goto :goto_2

    :cond_5
    const/16 v2, 0x4d

    .line 2430
    :goto_2
    new-array v3, v0, [Ljava/lang/Object;

    .line 2428
    invoke-static {v2, v3}, Landroid/sec/enterprise/auditlog/AuditLog;->logEvent(I[Ljava/lang/Object;)V

    :cond_6
    const/16 v2, 0xc

    if-ne p1, v2, :cond_7

    .line 2436
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    .line 2437
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {v3, v0}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->setIsMediaProfileConnected(Z)V

    .line 2438
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {v3, v0}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->setWatchConnectionState(Z)V

    :cond_7
    if-ne p2, v2, :cond_8

    .line 2442
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->actionWhenBluetoothReachStateOn()V

    return-void

    :cond_8
    const/16 v0, 0xf

    if-ne p2, v0, :cond_a

    if-ne p1, v4, :cond_a

    .line 2444
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2445
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Can\'t turn off due to "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> stayed in BLE_ON"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2446
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz p1, :cond_c

    .line 2448
    :try_start_0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnMode:Ljava/util/Set;

    .line 2449
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p2, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda10;

    invoke-direct {p2}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda10;-><init>()V

    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    .line 2448
    invoke-virtual {p1, p0}, Lcom/android/server/bluetooth/AdapterBinder;->unregAllGattClient([I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2451
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p2, "TURNING_OFF->BLE_ON: failed to call unregAllGattClient()"

    invoke-static {p1, p2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 2455
    :cond_9
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p2, "No BLE app registered -> turning off from BLE_ON"

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2456
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    return-void

    :cond_a
    if-ne p2, v0, :cond_b

    const/16 v0, 0xe

    if-ne p1, v0, :cond_b

    .line 2459
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " -- BLE_ON"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 2460
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->continueFromBleOnState()V

    return-void

    :cond_b
    if-ne p2, v1, :cond_c

    .line 2462
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->actionWhenBluetoothReachStateOff(I)V

    :cond_c
    return-void
.end method

.method private broadcastIntentStateChange(Ljava/lang/String;II)V
    .locals 3

    .line 2354
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "broadcastIntentStateChange: action="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x2e

    .line 2357
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " prevState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2358
    invoke-static {p2}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " newState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2359
    invoke-static {p3}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2354
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2361
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p1, "android.bluetooth.adapter.extra.PREVIOUS_STATE"

    .line 2363
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "android.bluetooth.adapter.extra.STATE"

    .line 2364
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x4000000

    .line 2365
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x10000000

    .line 2367
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2370
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object p2

    .line 2371
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/UserManager;

    invoke-virtual {p3}, Landroid/os/UserManager;->getUserProfiles()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    .line 2372
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private broadcastToAdapters(Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;)V
    .locals 6

    .line 1714
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1715
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Broadcasting "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "() to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " receivers"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 1723
    :goto_0
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_0

    .line 1718
    :try_start_0
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/IBluetoothManagerCallback;

    invoke-interface {p2, v2}, Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 1720
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "RemoteException while calling "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "()#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1723
    :cond_0
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private checkItPolicy(Z)I
    .locals 8

    .line 2656
    const-string v0, "Failed getting userId using ActivityManagerNative"

    const-string v1, "device_policy"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/app/admin/IDevicePolicyManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/admin/IDevicePolicyManager;

    move-result-object v1

    const/4 v2, 0x0

    .line 2659
    :try_start_0
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/app/IActivityManager;->getCurrentUser()Landroid/content/pm/UserInfo;

    move-result-object v3

    iget v0, v3, Landroid/content/pm/UserInfo;->id:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v3

    goto :goto_0

    :catch_1
    move-exception v3

    goto :goto_1

    .line 2663
    :goto_0
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-static {v4, v0, v3}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 2661
    :goto_1
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-static {v4, v0, v3}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    move v0, v2

    :goto_3
    if-eqz v1, :cond_3

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 2667
    :try_start_1
    invoke-interface {v1, v3, v0}, Landroid/app/admin/IDevicePolicyManager;->semGetAllowBluetoothMode(Landroid/content/ComponentName;I)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const-wide/16 v5, 0x64

    const/4 v1, 0x5

    .line 2668
    const-string v3, "service.bt.security.policy.mode"

    if-nez v0, :cond_1

    .line 2670
    :try_start_2
    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    .line 2671
    const-string v0, "0"

    invoke-static {v3, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 2672
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "BT IT Policy is changed to disable Bluetooth. Cannot enable"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2673
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -- BT IT Policy is changed to Disable mode"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 2675
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2676
    const-string v0, "android.bluetooth.adapter.extra.STATE"

    const/16 v2, 0xa

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 v0, 0x4000000

    .line 2677
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 2679
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2681
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const-string v3, "android.permission.BLUETOOTH_CONNECT"

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object v7

    invoke-virtual {v0, p1, v2, v3, v7}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2683
    :cond_0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v5, v6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_4

    :cond_1
    const/4 p1, 0x1

    if-ne v0, p1, :cond_2

    .line 2686
    sput p1, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    .line 2687
    const-string p1, "1"

    invoke-static {v3, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 2688
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "BT IT Policy is changed to support HF only. Can use HF only"

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2689
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -- BT IT Policy is changed to Hands Free mode"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 2690
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v5, v6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_4

    .line 2692
    :cond_2
    sput v4, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    .line 2693
    const-string p0, "2"

    invoke-static {v3, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    .line 2697
    :catch_2
    sput v4, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    .line 2699
    :cond_3
    :goto_4
    sget p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPolicy:I

    return p0
.end method

.method private clearAllowBleOnMode()V
    .locals 2

    .line 996
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 997
    :try_start_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnMode:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 998
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnMode:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 1000
    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private continueFromBleOnState()V
    .locals 3

    .line 1315
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1316
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "continueFromBleOnState: Impossible transition from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1319
    :cond_0
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1322
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "continueFromBleOnState: Disabled while enabling BLE, disable BLE now"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1323
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 1324
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    return-void

    .line 1327
    :cond_1
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 1336
    :cond_2
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "continueFromBleOnState: stay in BLE_ON"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1328
    :cond_3
    :goto_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "continueFromBleOnState: initiate transition to ON"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1330
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isRestrictedBtPolicy()Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    .line 1333
    :cond_4
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOn()V

    const/4 v0, 0x1

    .line 1334
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    return-void
.end method

.method private static createDeathNotifier(Landroid/os/IBinder;)Ljava/util/concurrent/CompletableFuture;
    .locals 3

    .line 1489
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 1491
    :try_start_0
    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda22;

    invoke-direct {v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda22;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 1498
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "createDeathNotifier: Failed to linkToDeath"

    invoke-static {v1, v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    .line 1499
    invoke-virtual {v0, p0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 4

    .line 489
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->estimateBusyTime(Ljava/lang/Object;)Ljava/time/Duration;

    move-result-object v0

    .line 490
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "delayModeChangedIfNeeded("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "): state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " Airplane.isOnForUser="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    .line 494
    invoke-virtual {v3}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->isOnForUser()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " Airplane.isOn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " isSatelliteModeOn()="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 496
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " delayed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 490
    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 501
    invoke-virtual {v0}, Ljava/time/Duration;->isPositive()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 502
    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;Ljava/time/Duration;)V

    return-void

    .line 504
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private disableBluetoothComponents()V
    .locals 4

    .line 2983
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothComponent;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 2984
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v1, 0xf

    .line 2989
    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3000
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    .line 3001
    invoke-static {}, Lcom/android/server/bluetooth/SharingRestriction;->getOppActivities()Ljava/util/Set;

    move-result-object v3

    .line 3000
    invoke-static {p0, v2, v0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableComponents(Landroid/content/pm/PackageManager;[Landroid/content/pm/ComponentInfo;Ljava/lang/String;Ljava/util/Set;)V

    .line 3002
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-static {p0, v2, v0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableComponents(Landroid/content/pm/PackageManager;[Landroid/content/pm/ComponentInfo;Ljava/lang/String;Ljava/util/Set;)V

    .line 3003
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->receivers:[Landroid/content/pm/ActivityInfo;

    invoke-static {p0, v2, v0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableComponents(Landroid/content/pm/PackageManager;[Landroid/content/pm/ComponentInfo;Ljava/lang/String;Ljava/util/Set;)V

    .line 3004
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    invoke-static {p0, v1, v0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableComponents(Landroid/content/pm/PackageManager;[Landroid/content/pm/ComponentInfo;Ljava/lang/String;Ljava/util/Set;)V

    return-void

    :catch_0
    move-exception p0

    .line 2996
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Package not found: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static disableComponents(Landroid/content/pm/PackageManager;[Landroid/content/pm/ComponentInfo;Ljava/lang/String;Ljava/util/Set;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 3013
    :cond_0
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda18;-><init>()V

    .line 3015
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v0, p3}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;-><init>(Ljava/util/Set;)V

    .line 3016
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda20;

    invoke-direct {p3, p2}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda20;-><init>(Ljava/lang/String;)V

    .line 3017
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda21;

    invoke-direct {p2, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda21;-><init>(Landroid/content/pm/PackageManager;)V

    .line 3018
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private enableFromAutoOn()Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 2

    .line 1341
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1342
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "enableFromAutoOn: not enabling - not allowed"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0

    .line 1345
    :cond_0
    const-string v0, "auto_on_bt_enabled_notification"

    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendToggleNotification(Ljava/lang/String;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    .line 1346
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->enable(ILjava/lang/String;)Z

    .line 1347
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method private estimateBusyTime(Ljava/lang/Object;)Ljava/time/Duration;
    .locals 5

    .line 469
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    const/16 v2, 0xe

    const/16 v3, 0xc

    const/16 v4, 0xa

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 471
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->ADD_PROXY_DELAY:Ljava/time/Duration;

    return-object p0

    .line 472
    :cond_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x2a

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 473
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    if-eqz p1, :cond_1

    goto :goto_0

    .line 485
    :cond_1
    sget-object p0, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    return-object p0

    .line 475
    :cond_2
    :goto_0
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Busy reason: RESTART_BLUETOOTH_SERVICE="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 479
    invoke-virtual {v2, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isBinding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mPendingUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 475
    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_DELAY:Ljava/time/Duration;

    return-object p0
.end method

.method private executeUserSwitch(Landroid/os/UserHandle;)V
    .locals 9

    .line 2158
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    const/4 v0, 0x0

    .line 2159
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    .line 2162
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    .line 2164
    new-instance v2, Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v5, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    new-instance v6, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    sget-object v7, Lcom/android/server/bluetooth/jarjar/kotlin/time/TimeSource$Monotonic;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/time/TimeSource$Monotonic;

    invoke-direct/range {v2 .. v7}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;-><init>(Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function1;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function1;Lcom/android/server/bluetooth/jarjar/kotlin/time/TimeSource;)V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    .line 2172
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConfigAllowAutoOn:Z

    if-eqz p1, :cond_0

    .line 2173
    new-instance v2, Lcom/android/server/bluetooth/AutoOn;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v7, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iget-object v8, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-direct/range {v2 .. v8}, Lcom/android/server/bluetooth/AutoOn;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/bluetooth/BluetoothAdapterState;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function0;Lcom/android/server/bluetooth/airplane/AirplaneModeController;)V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    .line 2183
    :cond_0
    new-instance p1, Lcom/android/server/bluetooth/SharingRestriction;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-direct {p1, v0, v2, v3, v4}, Lcom/android/server/bluetooth/SharingRestriction;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/bluetooth/BluetoothComponent;Landroid/os/UserHandle;)V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSharingRestriction:Lcom/android/server/bluetooth/SharingRestriction;

    .line 2186
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result p1

    if-nez p1, :cond_1

    .line 2187
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "executeUserSwitch: not enabling - not allowed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2190
    :cond_1
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->isSafeMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2191
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "executeUserSwitch: not enabling - SafeMode"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2194
    :cond_2
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result p1

    if-nez p1, :cond_3

    .line 2195
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "executeUserSwitch: not enabling - user persistent setting"

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2196
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    return-void

    .line 2199
    :cond_3
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "executeUserSwitch: enabling for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 2200
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    const/16 p1, 0x8

    .line 2201
    invoke-direct {p0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZI)V

    return-void
.end method

.method private forceToOffFromModeChange(II)V
    .locals 2

    .line 556
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 558
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    const/16 v0, 0xc

    if-eq p2, v0, :cond_0

    .line 560
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    .line 561
    invoke-virtual {v1}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->hasUserToggledApm()Z

    move-result v1

    if-nez v1, :cond_1

    .line 563
    :cond_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz v1, :cond_1

    .line 564
    invoke-virtual {v1}, Lcom/android/server/bluetooth/AutoOn;->pause()V

    :cond_1
    const/4 v1, 0x0

    if-eq p1, v0, :cond_5

    const/16 v0, 0xb

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v0, 0xf

    if-ne p1, v0, :cond_3

    .line 573
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 574
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 575
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, p2, v1}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 576
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    return-void

    :cond_3
    const/16 v0, 0xe

    if-ne p1, v0, :cond_4

    .line 578
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 579
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, p2, v1}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 580
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleTurningOnToOff()V

    :cond_4
    return-void

    .line 569
    :cond_5
    :goto_0
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 570
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, p2, v1}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 571
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    return-void
.end method

.method private getBluetoothPersistedState()I
    .locals 2

    .line 1101
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x1

    .line 1102
    invoke-virtual {v0, p0, v1}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getBluetoothPersistedState(Landroid/content/ContentResolver;I)I

    move-result p0

    return p0
.end method

.method private static getCoverScreenBundle(Landroid/content/Context;)Landroid/os/Bundle;
    .locals 1

    .line 2751
    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getDeviceSubDisplay(Landroid/content/Context;)Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2753
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 2754
    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 2755
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getDeviceSubDisplay(Landroid/content/Context;)Landroid/view/Display;
    .locals 2

    .line 2761
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    .line 2762
    const-string v0, "com.samsung.android.hardware.display.category.BUILTIN"

    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2763
    array-length v0, p0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 2764
    aget-object p0, p0, v1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static getTempAllowlistBroadcastOptions()Landroid/os/Bundle;
    .locals 6

    .line 2940
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v0

    const/16 v4, 0xcb

    .line 2941
    const-string v5, ""

    const-wide/16 v1, 0x2710

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 2946
    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method private handleAirplaneModeChanged(Z)V
    .locals 6

    .line 585
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v0

    .line 586
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " -- received ACTION_AIRPLANE_MODE_CHANGED, mode is "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 586
    invoke-static {v1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    const/4 v1, 0x2

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    .line 592
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    goto :goto_1

    .line 595
    :cond_0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    .line 596
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    goto :goto_0

    .line 598
    :cond_1
    iput-boolean v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 601
    :goto_0
    invoke-direct {p0, v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    .line 605
    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result v3

    .line 607
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "handleAirplaneModeChanged("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "): mEnableExternal="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " isPersistStateOn="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " currentState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    invoke-static {v3}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 607
    invoke-static {v2, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_3

    .line 615
    invoke-direct {p0, v3, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->forceToOffFromModeChange(II)V

    return-void

    .line 616
    :cond_3
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    const/16 v2, 0xc

    if-eqz p1, :cond_4

    if-eq v3, v2, :cond_4

    if-eqz v0, :cond_4

    .line 618
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    invoke-direct {p0, p1, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZI)V

    return-void

    :cond_4
    if-eq v3, v2, :cond_5

    .line 620
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    :cond_5
    return-void
.end method

.method private handleEnable()V
    .locals 4

    .line 2214
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_0

    .line 2215
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "handleEnable: Adapter already created"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2217
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2218
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "handleEnable: Binding in progress"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/16 v0, 0xa

    const/16 v1, 0xe

    .line 2222
    invoke-direct {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    .line 2223
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/bluetooth/RolePermissionListener;->registerForUser(Landroid/os/Looper;Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private handleRestartMessage()V
    .locals 3

    const/4 v0, 0x1

    .line 2111
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 2112
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/4 v2, 0x4

    invoke-virtual {v1, v2, v0}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 2113
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleEnable()V

    return-void
.end method

.method private handleSatelliteModeChanged(Z)V
    .locals 4

    .line 625
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result v0

    .line 627
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->shouldBluetoothBeOn(Z)Z

    move-result v1

    const/16 v2, 0xc

    if-eqz v1, :cond_0

    if-eq v0, v2, :cond_0

    .line 630
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    invoke-direct {p0, p1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZI)V

    return-void

    :cond_0
    if-nez v1, :cond_1

    const/16 v3, 0xa

    if-eq v0, v3, :cond_1

    .line 632
    invoke-direct {p0, v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->forceToOffFromModeChange(II)V

    return-void

    :cond_1
    if-nez p1, :cond_2

    if-nez v1, :cond_2

    if-eq v0, v2, :cond_2

    .line 634
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    :cond_2
    return-void
.end method

.method private initSecBluetoothService()Z
    .locals 2

    .line 3261
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getSecBTHIDLServiceMockable()Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothHidl:Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 3262
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    .line 3263
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "Start BT HIDL"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 3265
    :cond_0
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getSecBTAIDLServiceMockable()Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothAidl:Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    if-eqz v0, :cond_1

    .line 3266
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    .line 3267
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "Start BT AIDL"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 3270
    :cond_1
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "BT HIDL & AIDL init Failed"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return v1

    :catch_0
    move-exception p0

    .line 3273
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "ISehBluetooth.getService exception : "

    invoke-static {v0, v1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method private static isAllowList(Ljava/lang/String;)Z
    .locals 15

    .line 2821
    const-string v13, "com.samsung.android.easysetup"

    const-string v14, "com.samsung.android.oneconnect"

    const-string v0, "com.android.systemui"

    const-string v1, "com.android.settings"

    const-string v2, "com.sec.android.easysettings"

    const-string v3, "com.sec.android.emergencymode.service"

    const-string v4, "com.sec.android.app.bluetoothagent"

    const-string v5, "com.samsung.android.app.sreminder"

    const-string v6, "com.samsung.android.vdc"

    const-string v7, "com.samsung.cts.AndroidBluetooth"

    const-string v8, "com.samsung.android.app.routines"

    const-string v9, "com.samsung.android.mdx.quickboard"

    const-string v10, "com.sec.android.dexsystemui"

    const-string v11, "com.salab.act"

    const-string v12, "com.samsung.rms.retailagent.global"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v0

    .line 2837
    const-string v1, "com.sec.knox.kccagent"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isCustomizedByKccAgent()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    const-string v1, "android"

    .line 2838
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 2839
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private isBinding()Z
    .locals 1

    .line 2075
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method private static isBleState(I)Z
    .locals 0

    .line 0
    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private isBluetoothPersistedStateOn()Z
    .locals 3

    .line 1082
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBluetoothPersistedState()I

    move-result p0

    .line 1083
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isBluetoothPersistedStateOn: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isBluetoothPersistedStateOnAirplane()Z
    .locals 3

    .line 1088
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBluetoothPersistedState()I

    move-result p0

    .line 1089
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isBluetoothPersistedStateOnAirplane: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isBluetoothPersistedStateOnBluetooth()Z
    .locals 3

    .line 1095
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBluetoothPersistedState()I

    move-result p0

    .line 1096
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isBluetoothPersistedStateOnBluetooth: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isChinaModel()Z
    .locals 3

    .line 2846
    const-string v0, "ro.csc.countryiso_code"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2847
    const-string v1, "CN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2850
    :cond_0
    const-string v0, "ro.csc.country_code"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2851
    const-string v2, "china"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static isCustomizedByKccAgent()Z
    .locals 2

    .line 2780
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.sec.knox.kccagent/shared_prefs/customized.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2781
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static isFlipModel()Z
    .locals 2

    .line 2770
    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v0

    const-string v1, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FLIP"

    .line 2771
    invoke-virtual {v0, v1}, Lcom/samsung/android/feature/SemFloatingFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static isFolded()Z
    .locals 1

    .line 2775
    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/view/SemWindowManager;->isFolded()Z

    move-result v0

    return v0
.end method

.method private static isSatelliteModeOn()Z
    .locals 1

    .line 1077
    invoke-static {}, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn()Z

    move-result v0

    return v0
.end method

.method private isSpeg(Ljava/lang/String;)Z
    .locals 1

    .line 1008
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->isSpeg(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private isSpegInWorking(Ljava/lang/String;)Z
    .locals 1

    .line 1012
    sget-boolean v0, Lcom/samsung/android/rune/CoreRune;->SYSFW_APP_SPEG:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSpeg(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1013
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ignore "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SPEG"

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isUserAction(Ljava/lang/String;)Z
    .locals 7

    .line 2786
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 2787
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 2789
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 2790
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 2791
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 2792
    iget v4, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 2794
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 2795
    iget-object v0, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 2796
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "processName = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", info pid = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2797
    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAllowList(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/16 v0, 0x80

    .line 2802
    :try_start_0
    invoke-virtual {v3, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    .line 2804
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2805
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1

    .line 2808
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "appName = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 2810
    :goto_1
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    .line 2811
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_2
    return v1
.end method

.method private static killBluetoothProcess(Lcom/android/server/bluetooth/AdapterBinder;Ljava/util/concurrent/CompletableFuture;)V
    .locals 2

    .line 1511
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/bluetooth/AdapterBinder;->killBluetoothProcess()V

    .line 1513
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, v0, v1, p0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 1520
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "killBluetoothProcess: timeout - Bluetooth death not received"

    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1518
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "killBluetoothProcess: call failed"

    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 1516
    :catch_2
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "killBluetoothProcess():nothing to do -  already dead "

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private synthetic lambda$delayModeChangedIfNeeded$1(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 502
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$factoryReset$0(I)V
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 450
    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->factoryReset(I)Z

    return-void
.end method

.method private synthetic lambda$onAirplaneModeChanged$2(Z)V
    .locals 0

    .line 530
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleAirplaneModeChanged(Z)V

    return-void
.end method

.method private synthetic lambda$onSatelliteModeChanged$3(Z)V
    .locals 0

    .line 538
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleSatelliteModeChanged(Z)V

    return-void
.end method

.method private synthetic lambda$onUserSwitching$4()V
    .locals 1

    .line 552
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleSwitchUser(Landroid/os/UserHandle;)V

    return-void
.end method

.method private onRoleGranted()Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 3

    .line 2227
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2228
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRoleGranted: external="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " ble="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0xe

    const/16 v1, 0xa

    .line 2229
    invoke-direct {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    goto :goto_0

    .line 2230
    :cond_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_1

    .line 2231
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "onRoleGranted: Adapter already created"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2232
    :cond_1
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2233
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "onRoleGranted: Binding in progress"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2235
    :cond_2
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bindToAdapter()V

    .line 2237
    :goto_0
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method private onToBleOn()V
    .locals 4

    .line 2284
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xc

    filled-new-array {v1}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2285
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onToBleOn: Impossible transition from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2288
    :cond_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "onToBleOn: Sending request"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2290
    :try_start_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/AdapterBinder;->onToBleOn()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2292
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v3, "Unable to call onToBleOn()"

    invoke-static {v2, v3, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/16 v0, 0xd

    .line 2294
    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void
.end method

.method private post(Ljava/lang/Runnable;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 1

    .line 3029
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(Landroid/os/Message;)V

    .line 3030
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method private postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;Ljava/time/Duration;)V
    .locals 1

    .line 3038
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    .line 3039
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 3040
    invoke-direct {p0, p1, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(Landroid/os/Message;Ljava/time/Duration;)V

    return-void
.end method

.method private postDelayed(Ljava/lang/Runnable;Ljava/time/Duration;)V
    .locals 1

    .line 3034
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(Landroid/os/Message;Ljava/time/Duration;)V

    return-void
.end method

.method private prepareRestartMessage(Z)V
    .locals 5

    const/4 v0, 0x0

    .line 2079
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 2081
    iget v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_0

    .line 2083
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->resetAdapter()Z

    .line 2084
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "Reached maximum retry to restart Bluetooth!"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2088
    :cond_0
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_DELAY:Ljava/time/Duration;

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v0

    .line 2089
    iget v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    const/4 v2, 0x3

    const-wide/16 v3, 0xa

    if-le v1, v2, :cond_1

    .line 2091
    invoke-virtual {v0, v3, v4}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v0

    :cond_1
    if-eqz p1, :cond_2

    .line 2098
    invoke-virtual {v0, v3, v4}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v0

    .line 2102
    :cond_2
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2103
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Recovery #"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mRetryCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " scheduled in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/time/Duration;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x2a

    .line 2104
    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(ILjava/time/Duration;)V

    :cond_3
    return-void
.end method

.method private prepareUserSwitch(Landroid/os/UserHandle;)V
    .locals 3

    .line 2117
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "prepareUserSwitch("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): during state:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2119
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 2121
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    const/4 p1, 0x0

    .line 2123
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 2124
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 2126
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p1}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 2143
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p1

    const/16 v0, 0xc

    if-eq p1, v0, :cond_2

    const/16 v0, 0xe

    if-eq p1, v0, :cond_1

    const/16 v0, 0xf

    if-ne p1, v0, :cond_0

    .line 2145
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    return-void

    .line 2147
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "From impossible state:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2146
    :cond_1
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleTurningOnToOff()V

    return-void

    .line 2144
    :cond_2
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    return-void
.end method

.method private propagateOffToBleOn(Ljava/lang/String;)V
    .locals 3

    .line 2271
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xe

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2272
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "propagateOffToBleOn: Impossible transition from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2275
    :cond_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "propagateOffToBleOn: Sending request hciInstanceName "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2277
    :try_start_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    invoke-virtual {v0, p0, p1}, Lcom/android/server/bluetooth/AdapterBinder;->offToBleOn(ZLjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2279
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "Unable to call offToBleOn()"

    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private recoverBluetoothServiceFromError(Z)V
    .locals 5

    .line 2704
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "recoverBluetoothServiceFromError"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2708
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2709
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 2713
    :goto_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v1, :cond_1

    .line 2715
    :try_start_0
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    invoke-virtual {v1, v3}, Lcom/android/server/bluetooth/AdapterBinder;->unregisterCallback(Landroid/bluetooth/IBluetoothCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 2717
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v4, "Unable to unregister"

    invoke-static {v3, v4, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2721
    :cond_1
    :goto_1
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v3, "Force sleep 500 ms for recovering from error"

    invoke-static {v1, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v3, 0x1f4

    .line 2722
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 2725
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/4 v3, 0x5

    invoke-virtual {v1, v3, v2}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 2726
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    const/16 v1, 0xa

    .line 2728
    filled-new-array {v1}, [I

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->waitForState([I)Z

    .line 2730
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceDownCallback()V

    .line 2732
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->resetAdapter()Z

    .line 2734
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v4, 0x3c

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2735
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v3, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    if-eqz p1, :cond_2

    .line 2738
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 2739
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    .line 2742
    :cond_2
    invoke-direct {p0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->prepareRestartMessage(Z)V

    if-eqz v0, :cond_3

    .line 2745
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->isOnForUser()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->onAirplaneModeChanged(Z)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    :cond_3
    return-void
.end method

.method private resetAdapter()Z
    .locals 1

    .line 2205
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x0

    .line 2208
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 2209
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 p0, 0x1

    return p0
.end method

.method private restrictedByMdmPolicy(I)Z
    .locals 16

    move/from16 v1, p1

    .line 3446
    const-string v2, "SecurityException "

    const-string v3, "CursorWindowAllocationException"

    const-string v4, "CursorIndexOutOfBoundsException"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v1, :cond_0

    .line 3448
    const-string v0, "isBluetoothEnabled"

    :goto_0
    move-object v10, v0

    goto :goto_1

    :cond_0
    if-ne v1, v6, :cond_6

    .line 3450
    const-string v0, "isBLEAllowed"

    goto :goto_0

    .line 3456
    :goto_1
    const-string v0, "content://com.sec.knox.provider/BluetoothPolicy"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    .line 3460
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v13

    const/4 v15, 0x0

    move-object/from16 v0, p0

    .line 3462
    :try_start_0
    iget-object v7, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v15

    if-eqz v15, :cond_1

    .line 3463
    invoke-interface {v15}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-eqz v0, :cond_1

    .line 3464
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    .line 3466
    invoke-interface {v15, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v15, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v7, "true"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/database/CursorWindowAllocationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/CursorIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v0

    goto :goto_6

    :cond_1
    move v0, v6

    :goto_2
    if-eqz v15, :cond_2

    .line 3475
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    .line 3476
    :cond_2
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_8

    .line 3473
    :goto_3
    :try_start_1
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v15, :cond_3

    .line 3475
    :goto_4
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    .line 3476
    :cond_3
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_7

    .line 3471
    :goto_5
    :try_start_2
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v15, :cond_3

    goto :goto_4

    .line 3469
    :goto_6
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v15, :cond_3

    goto :goto_4

    :goto_7
    move v0, v6

    :goto_8
    if-nez v0, :cond_4

    .line 3480
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MDM: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is Disabled"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_4
    return v5

    :goto_9
    if-eqz v15, :cond_5

    .line 3475
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    .line 3476
    :cond_5
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3477
    throw v0

    .line 3452
    :cond_6
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Type error : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v5
.end method

.method private sendBluetoothOffCallback()V
    .locals 2

    .line 1731
    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "sendBluetoothOffCallback"

    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastToAdapters(Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;)V

    return-void
.end method

.method private sendBluetoothOnCallback()V
    .locals 2

    .line 1727
    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "sendBluetoothOnCallback"

    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastToAdapters(Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;)V

    return-void
.end method

.method private sendBluetoothServiceDownCallback()V
    .locals 2

    .line 1739
    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "sendBluetoothServiceDownCallback"

    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastToAdapters(Ljava/lang/String;Lcom/android/server/bluetooth/BluetoothManagerService$RemoteExceptionConsumer;)V

    return-void
.end method

.method private sendDisableMsg(I)V
    .locals 1

    .line 2559
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    return-void
.end method

.method private sendDisableMsg(ILjava/lang/String;)V
    .locals 2

    .line 2563
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2, v1}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZLjava/lang/String;Z)V

    .line 2564
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 p2, 0x2a

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2566
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 2568
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 p2, 0xc

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2569
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p2, "Disable - Initiate shutdown"

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2570
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    return-void

    .line 2571
    :cond_0
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result p1

    const/16 p2, 0xa

    const/16 v0, 0xe

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2572
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Disable - Cancel binding"

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2573
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {p1, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 2574
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x64

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2575
    invoke-direct {p0, v0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    .line 2576
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 p1, 0x28

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    return-void

    .line 2577
    :cond_1
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->isBleAppPresent()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    filled-new-array {v0}, [I

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2578
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Disable - Cancel BLE_TURNING_ON"

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2579
    invoke-direct {p0, v0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void

    .line 2581
    :cond_2
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Disable - Nothing to do. `mEnable` set to false. mState="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private sendEnableMsg(ZI)V
    .locals 1

    .line 2586
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    return-void
.end method

.method private sendEnableMsg(ZILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2590
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;Z)V

    return-void
.end method

.method private sendEnableMsg(ZILjava/lang/String;Z)V
    .locals 3

    .line 2594
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1, p3, p4}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZLjava/lang/String;Z)V

    .line 2595
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "sendEnableMsg("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, ", "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, "): "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2596
    iget-boolean p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdownInProgress:Z

    if-eqz p3, :cond_0

    .line 2597
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "Skip Bluetooth Enable in device shutdown process"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2601
    :cond_0
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x2a

    invoke-virtual {p3, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2602
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-nez p4, :cond_1

    .line 2605
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    .line 2608
    :cond_1
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v0, 0xb

    const/16 v1, 0xc

    const/16 v2, 0xe

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 2609
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "Already enabled. Current state="

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2613
    :cond_2
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v0, 0xf

    filled-new-array {v0}, [I

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p3

    if-eqz p3, :cond_3

    if-eqz p4, :cond_3

    .line 2614
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "Already in BLE_ON while being requested to go to BLE_ON"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2618
    :cond_3
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    filled-new-array {v0}, [I

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 2619
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p3, "Initiate transition from State.BLE_ON to State.ON"

    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2620
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOn()V

    return-void

    .line 2624
    :cond_4
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    .line 2625
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleEnable()V

    return-void
.end method

.method private sendMessage(I)V
    .locals 1

    .line 3044
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(III)V
    .locals 1

    .line 3052
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(ILjava/lang/Object;)V
    .locals 1

    .line 3048
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Landroid/os/Message;)V
    .locals 1

    .line 3060
    sget-object v0, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(Landroid/os/Message;Ljava/time/Duration;)V

    return-void
.end method

.method private sendMessageDelayed(ILjava/time/Duration;)V
    .locals 1

    .line 3056
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(Landroid/os/Message;Ljava/time/Duration;)V

    return-void
.end method

.method private sendMessageDelayed(Landroid/os/Message;Ljava/time/Duration;)V
    .locals 5

    .line 3064
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mTimeProvider:Lcom/android/bluetooth/util/TimeProvider;

    invoke-interface {p0}, Lcom/android/bluetooth/util/TimeProvider;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v3

    add-long/2addr v1, v3

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    return-void
.end method

.method private sendSamsungBleStateChanged(II)V
    .locals 3

    .line 905
    sget-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->DBG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Samsung BLE State Change Intent: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 906
    invoke-static {p2}, Landroid/bluetooth/State$$;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 905
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.bluetooth.adapter.action.BLE_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 909
    const-string v1, "android.bluetooth.adapter.extra.PREVIOUS_STATE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 910
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 p1, 0x5000000

    .line 911
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 912
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 p2, 0x0

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v0, p1, p2, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private sendSinkStateChangeCallback(Z)V
    .locals 6

    .line 1136
    const-string v0, "Broadcasting onSinkStateChange() to "

    :try_start_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1137
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " receivers."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 1146
    :goto_0
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v0, v1, :cond_0

    .line 1140
    :try_start_1
    invoke-virtual {v2, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/IBluetoothManagerCallback;

    invoke-interface {v2, p1}, Landroid/bluetooth/IBluetoothManagerCallback;->onSinkStateChange(Z)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception v2

    .line 1142
    :try_start_2
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to call onSinkStateChange() on callback #"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1146
    :cond_0
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void

    :goto_2
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1147
    throw p1
.end method

.method private sendStateChangedCallback(I)V
    .locals 7

    .line 1746
    const-string v0, "Broadcasting sendStateChangedCallback("

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v1

    .line 1748
    :try_start_0
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 1749
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") to "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " receivers."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 1758
    :goto_0
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v0, v2, :cond_0

    .line 1752
    :try_start_1
    invoke-virtual {v3, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/IBluetoothManagerCallback;

    invoke-interface {v3, p1}, Landroid/bluetooth/IBluetoothManagerCallback;->onStateChanged(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception v3

    .line 1754
    :try_start_2
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to call sendStateChangedCallback("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ") on callback #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1758
    :cond_0
    :try_start_3
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1760
    monitor-exit v1

    return-void

    :catchall_1
    move-exception p0

    goto :goto_3

    .line 1758
    :goto_2
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1759
    throw p1

    .line 1760
    :goto_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private setBluetoothPersistedState(I)V
    .locals 2

    .line 1106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -- Persisting Bluetooth Setting : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1107
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/bluetooth/BluetoothServerProxy;->setBluetoothPersistedState(Landroid/content/ContentResolver;I)V

    return-void
.end method

.method private shouldBluetoothBeOn(Z)Z
    .locals 2

    .line 639
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 640
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: False - not allowed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 644
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v0

    if-nez v0, :cond_1

    .line 645
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: False - user persistent setting"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_1
    if-eqz p1, :cond_2

    .line 650
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: False - satellite mode"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 654
    :cond_2
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->isOnForUser()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnAirplane()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 655
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: False - airplane mode"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 659
    :cond_3
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: True"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method private storeAddress(Ljava/lang/String;)V
    .locals 3

    .line 417
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "bluetooth_address"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "storeAddress("

    if-nez v0, :cond_0

    .line 419
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 422
    invoke-static {p1}, Lcom/android/server/bluetooth/Log;->address(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): Failed. Address is still "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    .line 424
    invoke-static {p0}, Lcom/android/server/bluetooth/Log;->address(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 419
    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 427
    :cond_0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    .line 428
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/server/bluetooth/Log;->address(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "): Success"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private storeName(Ljava/lang/String;)V
    .locals 3

    .line 402
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "bluetooth_name"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "storeName("

    if-nez v0, :cond_0

    .line 403
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): Failed. Name is still "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 406
    :cond_0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    .line 407
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): Success"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.LOCAL_NAME_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.extra.LOCAL_NAME"

    .line 410
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x4000000

    .line 411
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 412
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    .line 413
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object v2

    .line 412
    invoke-virtual {v0, p1, p0, v1, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private validateLocalName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 380
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 381
    :cond_0
    const-string p1, "bluetooth.device.default_name"

    invoke-static {p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    if-eqz p1, :cond_2

    .line 383
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 384
    :cond_2
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string p1, "device_name"

    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_3
    if-eqz p1, :cond_4

    .line 386
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 387
    :cond_4
    const-string p0, "ro.product.model"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_5
    if-eqz p1, :cond_6

    .line 389
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 390
    :cond_6
    const-string p1, "Android"

    .line 394
    :cond_7
    const-string p0, "(\n\r|\r\n|\r|\n)"

    const-string v0, "_"

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0xf8

    .line 398
    invoke-static {p0, p1}, Lcom/android/bluetooth/util/Text;->truncateUtf8String(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method disable(Ljava/lang/String;Z)Z
    .locals 3

    .line 1461
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "disable("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "): mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " mEnable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mBleAppManager="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1467
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1461
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1471
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSpegInWorking(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 1476
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -- disable() BT ManagerService disable called"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1478
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->notifyUserToggledBluetooth(Z)V

    if-eqz p2, :cond_1

    .line 1481
    invoke-direct {p0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    .line 1483
    :cond_1
    iput-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    const/4 p2, 0x1

    .line 1484
    invoke-direct {p0, p2, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    return p2
.end method

.method disableBle(ILjava/lang/String;Landroid/os/IBinder;)Z
    .locals 3

    .line 1266
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "disableBle("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "): mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1270
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " mShutdown="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1266
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1275
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutMode:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutApps:Ljava/util/HashSet;

    invoke-virtual {v1, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1276
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "disableBle() DutMode is on, "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not DutApp"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1282
    :cond_0
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSpegInWorking(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 1287
    :cond_1
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p3, p2}, Lcom/android/server/bluetooth/BleAppManager;->removeBleApp(ILandroid/os/IBinder;Ljava/lang/String;)V

    .line 1291
    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnModeLock:Ljava/lang/Object;

    monitor-enter p2

    .line 1292
    :try_start_0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnMode:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1293
    monitor-exit p2

    return v1

    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 7

    .line 2861
    const-string v0, "Bluetooth Status:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2862
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  State:         "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2863
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  Address:       "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/server/bluetooth/Log;->address(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2864
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  Name:          "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2865
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  Inner app:     "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    invoke-virtual {v1}, Lcom/android/server/bluetooth/BluetoothComponent;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2866
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xa

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2867
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  Uptime:        "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLastBindingTime:Ljava/time/Instant;

    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/bluetooth/util/Text;->elapsedString(Ljava/time/Instant;Ljava/time/Instant;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2870
    :cond_0
    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2871
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {v1, p2}, Lcom/android/server/bluetooth/ActiveLogs;->dump(Ljava/io/PrintWriter;)V

    .line 2873
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2875
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bluetooth crashed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " time"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    move-object v2, v0

    goto :goto_0

    :cond_1
    const-string v2, "s"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2876
    iget v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    const/16 v2, 0x64

    if-ne v1, v2, :cond_2

    .line 2877
    const-string v1, "(last 100)"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2879
    :cond_2
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 2880
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "  "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/android/server/bluetooth/Log;->timeToStringWithZone(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 2883
    :cond_3
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2884
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ble app registered: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2886
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2887
    const-string v1, "BluetoothManagerService:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2888
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  mEnable:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2889
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  mQuietEnable:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2890
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  mEnableExternal:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2891
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  mQuietEnableExternal:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2893
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2895
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    .line 2897
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez p0, :cond_6

    .line 2900
    const-string p0, "---------------------------------------"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2901
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_4

    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2902
    :cond_4
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_5

    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 2903
    :cond_5
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    goto :goto_2

    .line 2906
    :cond_6
    array-length v0, p3

    if-nez v0, :cond_7

    .line 2908
    new-array p3, v3, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 2909
    const-string v1, "--print"

    aput-object v1, p3, v0

    .line 2913
    :cond_7
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/bluetooth/AdapterBinder;->getAdapterBinder()Landroid/bluetooth/IAdapter;

    move-result-object p0

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-interface {p0, p1, p3}, Landroid/os/IBinder;->dumpAsync(Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    const/4 p0, 0x0

    goto :goto_3

    .line 2915
    :catch_0
    const-string p0, "RemoteException while dumping Bluetooth Service"

    :goto_3
    if-eqz p0, :cond_8

    .line 2919
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method public dumpInFile()V
    .locals 9

    .line 3151
    const-string v0, "IOException for subFoutS: "

    const-string v1, "IOException for mainFoutS: "

    const-string v2, "IOException for dumpInFile: "

    const-string v3, "StringIndexOutOfBoundsException for subFinS: "

    .line 3153
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v5, "dumpInFile start"

    invoke-static {v4, v5}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3155
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDirp:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDir:Ljava/io/File;

    .line 3156
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBfp:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    .line 3157
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBfp:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    .line 3159
    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    .line 3160
    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    :cond_0
    const/4 v5, 0x0

    .line 3164
    :try_start_0
    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 3165
    const-string v6, "dumpInFile delete main file"

    invoke-static {v4, v6}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3166
    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    goto :goto_0

    :catchall_0
    move-exception p0

    move-object v7, v5

    goto/16 :goto_e

    :catch_0
    move-exception p0

    move-object v7, v5

    goto/16 :goto_8

    :catch_1
    move-exception p0

    move-object v7, v5

    goto/16 :goto_b

    .line 3168
    :cond_1
    :goto_0
    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 3169
    const-string v6, "dumpInFile delete sub file"

    invoke-static {v4, v6}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3170
    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 3173
    :cond_2
    sget-object v6, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_3

    .line 3174
    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->createNewFile()Z

    .line 3175
    new-instance v6, Ljava/io/FileOutputStream;

    iget-object v7, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    invoke-direct {v6, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3176
    :try_start_1
    const-string v7, "dumpInFile write main file"

    invoke-static {v4, v7}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3177
    sget-object v7, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/FileOutputStream;->write([B)V

    goto :goto_4

    :catchall_1
    move-exception p0

    move-object v7, v5

    :goto_1
    move-object v5, v6

    goto/16 :goto_e

    :catch_2
    move-exception p0

    move-object v7, v5

    :goto_2
    move-object v5, v6

    goto/16 :goto_8

    :catch_3
    move-exception p0

    move-object v7, v5

    :goto_3
    move-object v5, v6

    goto/16 :goto_b

    :cond_3
    move-object v6, v5

    .line 3179
    :goto_4
    sget-object v7, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_4

    .line 3180
    iget-object v7, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->createNewFile()Z

    .line 3181
    new-instance v7, Ljava/io/FileOutputStream;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    invoke-direct {v7, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 3182
    :try_start_2
    const-string p0, "dumpInFile write sub file"

    invoke-static {v4, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3183
    new-instance p0, Ljava/lang/String;

    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/String;-><init>(Ljava/lang/StringBuilder;)V

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v5, v7

    goto :goto_5

    :catchall_2
    move-exception p0

    goto :goto_1

    :catch_4
    move-exception p0

    goto :goto_2

    :catch_5
    move-exception p0

    goto :goto_3

    :cond_4
    :goto_5
    if-eqz v6, :cond_5

    .line 3196
    :try_start_3
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_6

    goto :goto_6

    :catch_6
    move-exception p0

    .line 3198
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_6
    if-eqz v5, :cond_6

    .line 3203
    :try_start_4
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_7

    goto :goto_7

    :catch_7
    move-exception p0

    .line 3205
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3209
    :cond_6
    :goto_7
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "dumpInFile end"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3190
    :goto_8
    :try_start_5
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3191
    invoke-virtual {p0}, Ljava/lang/StringIndexOutOfBoundsException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v5, :cond_7

    .line 3196
    :try_start_6
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_8

    goto :goto_9

    :catch_8
    move-exception p0

    .line 3198
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_9
    if-eqz v7, :cond_9

    .line 3203
    :try_start_7
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_9

    goto :goto_d

    :catch_9
    move-exception p0

    .line 3205
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_a
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    :catchall_3
    move-exception p0

    goto :goto_e

    .line 3186
    :goto_b
    :try_start_8
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3187
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v5, :cond_8

    .line 3196
    :try_start_9
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_a

    goto :goto_c

    :catch_a
    move-exception p0

    .line 3198
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_c
    if-eqz v7, :cond_9

    .line 3203
    :try_start_a
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_b

    goto :goto_d

    :catch_b
    move-exception p0

    .line 3205
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_a

    :cond_9
    :goto_d
    return-void

    :goto_e
    if-eqz v5, :cond_a

    .line 3196
    :try_start_b
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_c

    goto :goto_f

    :catch_c
    move-exception v2

    .line 3198
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_f
    if-eqz v7, :cond_b

    .line 3203
    :try_start_c
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_d

    goto :goto_10

    :catch_d
    move-exception v1

    .line 3205
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3208
    :cond_b
    :goto_10
    throw p0
.end method

.method public dumpPerm(Landroid/os/ParcelFileDescriptor;)V
    .locals 3

    .line 2925
    new-instance p0, Ljava/io/PrintWriter;

    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p0, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 2926
    const-string v0, "---------------------------------------"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2927
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2928
    :cond_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 2929
    :cond_1
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    .line 2931
    :try_start_0
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 2933
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dumpPerm to fd, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method enable(ILjava/lang/String;)Z
    .locals 6

    .line 1399
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enable("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1403
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1399
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1405
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -- enable() BT ManagerService enable called"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1408
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isRestrictedBtPolicy()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1409
    const-string p0, "Enabling BT is restriced by policy"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1410
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -- Enabling BT is restriced by policy"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    return v2

    .line 1415
    :cond_0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1416
    const-string p0, "enable: not enabling - satellite mode"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1420
    :cond_1
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    if-nez v1, :cond_2

    .line 1421
    const-string p0, "enable: not enabling - no user"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1425
    :cond_2
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    if-eqz v1, :cond_3

    .line 1426
    const-string p0, "enable: not enabling - pending user switch"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1431
    :cond_3
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSpegInWorking(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v2

    .line 1437
    :cond_4
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isChinaModel()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    .line 1438
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v4, "bluetooth_security_on_check"

    invoke-static {v1, v4, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 1439
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "enable(): enable popup for Bluetooth isChecked : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v1, v3, :cond_6

    .line 1441
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->isUserAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1442
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x2bc

    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 1443
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mChinaThirdPartyAppName:Ljava/lang/String;

    :cond_5
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1444
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const-wide/16 v0, 0x32

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return v2

    .line 1454
    :cond_6
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 1455
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {v0, v3}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->notifyUserToggledBluetooth(Z)V

    .line 1456
    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    return v3
.end method

.method enableBle(ILjava/lang/String;Landroid/os/IBinder;)Z
    .locals 7

    .line 1176
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enableBle("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "): mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1180
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " mShutdown="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1176
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -- enableBle("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") BT ManagerService enableBle called "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1186
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutMode:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutApps:Ljava/util/HashSet;

    invoke-virtual {v1, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1187
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "enableBle() DutMode is on, "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not DutApp"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_0
    const/4 v1, 0x1

    .line 1193
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->restrictedByMdmPolicy(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1194
    const-string p0, "enableBle BLE is restriced by policy"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1199
    :cond_1
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDisallowedBleOnModeList:Ljava/util/Set;

    invoke-interface {v3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1200
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-nez v3, :cond_2

    .line 1201
    const-string p0, "enableBle: not enabling - airplane mode"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1205
    :cond_2
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1206
    const-string p0, "enableBle: not enabling - satellite mode"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1210
    :cond_3
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    if-nez v3, :cond_4

    .line 1211
    const-string p0, "enableBle: not enabling - no user"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1215
    :cond_4
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    if-eqz v3, :cond_5

    .line 1216
    const-string p0, "enableBle: not enabling - pending user switch"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1221
    :cond_5
    invoke-static {}, Lcom/android/server/bluetooth/BleScanSettingListener;->isScanAllowed()Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDisallowedBleOnModeList:Ljava/util/Set;

    invoke-interface {v3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1222
    const-string p0, "enableBle: not enabling - scan mode is not allowed"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1227
    :cond_6
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v4, 0x10

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1228
    const-string p0, "enableBle: not enabling - Bluetooth is turning off"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1234
    :cond_7
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSpegInWorking(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    return v2

    .line 1239
    :cond_8
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v3, p3, p2}, Lcom/android/server/bluetooth/BleAppManager;->addBleApp(Landroid/os/IBinder;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_9

    .line 1240
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "enableBle: not enabling - requesting app is already dead: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1246
    :cond_9
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnModeLock:Ljava/lang/Object;

    monitor-enter p3

    .line 1247
    :try_start_0
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAllowBleOnMode:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1248
    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1252
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 p3, 0xd

    const/16 v3, 0xe

    const/16 v4, 0xc

    const/16 v5, 0xf

    const/16 v6, 0xb

    filled-new-array {v4, v5, v6, p3, v3}, [I

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 1258
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "enableBle: nothing to do - already in state "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1261
    :cond_a
    invoke-direct {p0, v2, v1, p2, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;Z)V

    return v1

    :catchall_0
    move-exception p0

    .line 1248
    :try_start_1
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method enableNoAutoConnect(Ljava/lang/String;)Z
    .locals 3

    .line 1355
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enableNoAutoConnect("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1359
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1355
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1363
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isRestrictedBtPolicy()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1364
    const-string p0, "Enabling BT is restriced by policy"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1369
    :cond_0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1370
    const-string p0, "enableNoAutoConnect: not enabling - satellite mode"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1374
    :cond_1
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    if-nez v1, :cond_2

    .line 1375
    const-string p0, "enableNoAutoConnect: not enabling - no user"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1379
    :cond_2
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    if-eqz v1, :cond_3

    .line 1380
    const-string p0, "enableNoAutoConnect: not enabling - pending user switch"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1385
    :cond_3
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSpegInWorking(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v2

    :cond_4
    const/4 v0, 0x1

    .line 1393
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 1394
    invoke-direct {p0, v0, v0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    return v0
.end method

.method factoryReset(I)Z
    .locals 5

    .line 432
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz v0, :cond_0

    .line 433
    invoke-virtual {v0}, Lcom/android/server/bluetooth/AutoOn;->factoryReset()V

    .line 435
    :cond_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;->factoryReset()V

    const/4 v0, 0x0

    .line 437
    :try_start_0
    invoke-static {v0}, Lcom/android/server/bluetooth/jarjar/android/sysprop/BluetoothProperties;->snoop_log_mode(Lcom/android/server/bluetooth/jarjar/android/sysprop/BluetoothProperties$snoop_log_mode_values;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 439
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "factoryReset: Failed to reset snoop log mode"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    const/16 v1, 0xa

    if-eq p1, v1, :cond_4

    .line 442
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    filled-new-array {v1}, [I

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    .line 448
    :cond_1
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v3, 0xc

    const/16 v4, 0xf

    filled-new-array {v4, v3}, [I

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 450
    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    const-wide/16 v2, 0x1

    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->postDelayed(Ljava/lang/Runnable;Ljava/time/Duration;)V

    return v0

    .line 454
    :cond_2
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "factoryReset: Will perform service restart after setting reset property"

    invoke-static {p1, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lcom/android/server/bluetooth/jarjar/android/sysprop/BluetoothProperties;->factory_reset(Ljava/lang/Boolean;)V

    .line 457
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 458
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    .line 459
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, v1, v0}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 460
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    filled-new-array {v4}, [I

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 461
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    goto :goto_1

    .line 463
    :cond_3
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    :goto_1
    const/4 p0, 0x1

    return p0

    .line 443
    :cond_4
    :goto_2
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "factoryReset("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "): Set property to retry when Bluetooth start"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Lcom/android/server/bluetooth/jarjar/android/sysprop/BluetoothProperties;->factory_reset(Ljava/lang/Boolean;)V

    return v0
.end method

.method getAddress()Ljava/lang/String;
    .locals 0

    .line 1765
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    return-object p0
.end method

.method getAirplaneModeController()Lcom/android/server/bluetooth/airplane/AirplaneModeController;
    .locals 0

    .line 1351
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    return-object p0
.end method

.method getName()Ljava/lang/String;
    .locals 0

    .line 1784
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getProperty(I)Ljava/lang/String;
    .locals 6

    .line 3397
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_0

    .line 3398
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "getPropertyService(): No System UID or Phone UID"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 3402
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->initSecBluetoothService()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3403
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "getPropertyService(): Bluetooth Vendor HIDL service failed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 3407
    :cond_1
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "getPropertyService(): Bluetooth Vendor HIDL service starts"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3409
    const-string v1, ""

    .line 3410
    new-instance v3, Landroid/os/HidlSupport$Mutable;

    invoke-direct {v3}, Landroid/os/HidlSupport$Mutable;-><init>()V

    const/4 v4, 0x1

    .line 3413
    :try_start_0
    iget-boolean v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    if-ne v5, v4, :cond_2

    .line 3414
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothHidl:Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    new-instance v5, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v5, v3}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;-><init>(Landroid/os/HidlSupport$Mutable;)V

    invoke-interface {v0, p1, v5}, Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;->getProperty(ILvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth$getPropertyCallback;)V

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    .line 3418
    :cond_2
    iget-boolean v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    if-ne v5, v4, :cond_3

    .line 3419
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothAidl:Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    int-to-byte p1, p1

    invoke-interface {v0, p1}, Lvendor/samsung/hardware/bluetooth/ISehBluetooth;->getProperty(B)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 3421
    :cond_3
    const-string p1, "getPropertyService(): NOT start Bluetooth Vendor HIDL & AIDL service"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 3424
    :goto_0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v5, "getPropertyService() : exception = "

    invoke-static {v0, v5, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3427
    :goto_1
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    if-ne p1, v4, :cond_4

    .line 3428
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getPropertyService(): mgetpropinfo.value = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v3, Landroid/os/HidlSupport$Mutable;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3429
    iget-object p0, v3, Landroid/os/HidlSupport$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 3430
    :cond_4
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    if-ne p0, v4, :cond_5

    .line 3431
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getPropertyService(): getpropinfo = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 3434
    :cond_5
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "getPropertyService(): NOT start HIDL & AIDL service"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method protected getSecBTAIDLServiceMockable()Lvendor/samsung/hardware/bluetooth/ISehBluetooth;
    .locals 3

    .line 3238
    const-string p0, "getSecBTAIDLServiceMockable()"

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-static {v1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3240
    const-string v2, "vendor.samsung.hardware.bluetooth.ISehBluetooth/default"

    invoke-static {v2}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    if-nez v2, :cond_0

    .line 3243
    const-string p0, "vendor.samsung.hardware.bluetooth.ISehBluetooth/default getService failed"

    invoke-static {v1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catch_0
    move-exception p0

    goto :goto_0

    .line 3246
    :cond_0
    invoke-static {v1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3247
    invoke-static {v2}, Lvendor/samsung/hardware/bluetooth/ISehBluetooth$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 3250
    :goto_0
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Exception getting ISehBluetooth service: "

    invoke-static {v1, v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method protected getSecBTHIDLServiceMockable()Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;
    .locals 2

    .line 3222
    :try_start_0
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "getSecBTHIDLServiceMockable()"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3223
    invoke-static {}, Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;->getService()Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 3225
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Exception getting ISehBluetooth service: "

    invoke-static {v0, v1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSettingsName()Ljava/lang/String;
    .locals 3

    .line 918
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 919
    const-string v0, "device_name"

    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 921
    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 923
    :cond_0
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Settings Name is = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method getState()I
    .locals 0

    .line 1152
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p0

    return p0
.end method

.method handleOnBootPhase(Landroid/os/UserHandle;)V
    .locals 11

    .line 1576
    const-string v1, "HFBMS-IBR is not supported"

    const-string v2, "Exception on reading IBR file "

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    .line 1577
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v5

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    .line 1579
    new-instance v4, Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v7, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    new-instance v8, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    sget-object v9, Lcom/android/server/bluetooth/jarjar/kotlin/time/TimeSource$Monotonic;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/time/TimeSource$Monotonic;

    invoke-direct/range {v4 .. v9}, Lcom/android/server/bluetooth/airplane/AirplaneModeController;-><init>(Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function1;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function1;Lcom/android/server/bluetooth/jarjar/kotlin/time/TimeSource;)V

    iput-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    .line 1588
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->readFromFile()V

    .line 1591
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConfigAllowAutoOn:Z

    if-eqz p1, :cond_0

    .line 1592
    new-instance v4, Lcom/android/server/bluetooth/AutoOn;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    iget-object v8, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v9, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iget-object v10, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAirplaneModeController:Lcom/android/server/bluetooth/airplane/AirplaneModeController;

    invoke-direct/range {v4 .. v10}, Lcom/android/server/bluetooth/AutoOn;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/bluetooth/BluetoothAdapterState;Lcom/android/server/bluetooth/jarjar/kotlin/jvm/functions/Function0;Lcom/android/server/bluetooth/airplane/AirplaneModeController;)V

    iput-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    .line 1602
    :cond_0
    new-instance p1, Lcom/android/server/bluetooth/SharingRestriction;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-direct {p1, v0, v4, v5, v6}, Lcom/android/server/bluetooth/SharingRestriction;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/bluetooth/BluetoothComponent;Landroid/os/UserHandle;)V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSharingRestriction:Lcom/android/server/bluetooth/SharingRestriction;

    .line 1605
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1606
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "handleOnBootPhase: not enabling - not allowed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "internalHandleOnBootPhase: not enabling - not allowed"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    return-void

    .line 1612
    :cond_1
    const-string p1, "persist.bluetooth.enable_dual_mode_audio"

    invoke-static {p1, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1613
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v4, "dual mode audio false"

    invoke-static {v0, v4}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1614
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -- dual mode audio false"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1615
    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1620
    :cond_2
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1621
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "internalHandleOnBootPhase: SatelliteMode on"

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 1627
    :cond_3
    const-string p1, "ro.build.PDA"

    invoke-static {p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1628
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " -- ===== BOOT_COMPLETED ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") ===== "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1633
    const-string p1, "persist.bluetooth.enableinbandringing"

    invoke-static {p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1634
    const-string v3, "false"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "true"

    if-eqz v3, :cond_4

    .line 1635
    const-string v0, "HFBMS-IBR is supported, but disabled (Up)"

    invoke-static {v0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1636
    invoke-static {p1, v4}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1637
    const-string p1, "persist.bluetooth.disableinbandringing"

    invoke-static {p1, v4}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1638
    :cond_4
    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1641
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v3, "/proc/device-tree/sound/not-support-inband-ringtone"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1642
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_5

    .line 1649
    :goto_0
    invoke-static {v1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    goto :goto_2

    .line 1651
    :cond_5
    const-string v0, "HFBMS-IBR is supported"

    invoke-static {v0}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1652
    invoke-static {p1, v4}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 1644
    :try_start_1
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1645
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1646
    const-string p1, "HFBMS-IBR file reading exception"

    invoke-static {p1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1649
    :goto_1
    invoke-static {v1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1654
    throw p0

    .line 1658
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->isSafeMode()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1659
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "handleOnBootPhase: not enabling - SafeMode"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1662
    :cond_7
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-eqz p1, :cond_9

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_3

    .line 1667
    :cond_8
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleOnBootPhase: enabling for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1668
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    const/4 v0, 0x6

    invoke-direct {p0, p1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZI)V

    return-void

    .line 1663
    :cond_9
    :goto_3
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "handleOnBootPhase: not enabling - user persistent setting"

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1664
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    return-void
.end method

.method handleSwitchUser(Landroid/os/UserHandle;)V
    .locals 3

    .line 1674
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleSwitchUser("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1675
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -- Bluetooth user switched. NextUser : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothDump;->BtLog(Ljava/lang/String;)V

    .line 1685
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1686
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "handleSwitchUser: nothing to do - fast switch on "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1687
    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    return-void

    .line 1692
    :cond_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz v1, :cond_1

    .line 1693
    invoke-virtual {v1}, Lcom/android/server/bluetooth/AutoOn;->pause()V

    .line 1694
    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    .line 1695
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleSwitchUser: stopping AutoOn for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1698
    :cond_1
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSharingRestriction:Lcom/android/server/bluetooth/SharingRestriction;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/SharingRestriction;->stop()V

    .line 1700
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xa

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1701
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->executeUserSwitch(Landroid/os/UserHandle;)V

    return-void

    .line 1703
    :cond_2
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->prepareUserSwitch(Landroid/os/UserHandle;)V

    return-void
.end method

.method isAutoOnEnabled()Z
    .locals 0

    .line 2964
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz p0, :cond_0

    .line 2967
    invoke-virtual {p0}, Lcom/android/server/bluetooth/AutoOn;->isEnabled()Z

    move-result p0

    return p0

    .line 2965
    :cond_0
    const-string p0, "AutoOn is not supported in current config"

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothService$1$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method isAutoOnSupported()Z
    .locals 0

    .line 2960
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/server/bluetooth/AutoOn;->isSupported()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method isBleScanAvailable()Z
    .locals 2

    .line 1156
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1159
    :cond_0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 1162
    :cond_1
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-nez p0, :cond_2

    return v1

    .line 1165
    :cond_2
    invoke-static {}, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn()Z

    move-result p0

    if-eqz p0, :cond_3

    return v1

    .line 1168
    :cond_3
    invoke-static {}, Lcom/android/server/bluetooth/BleScanSettingListener;->isScanAllowed()Z

    move-result p0

    return p0
.end method

.method public isRestrictedBtPolicy()Z
    .locals 3

    const/4 v0, 0x1

    .line 2644
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->checkItPolicy(Z)I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 2646
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->restrictedByMdmPolicy(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2647
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->restrictedByMdmPolicy(I)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 2649
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    invoke-static {p0, v2}, Lcom/android/server/pm/PersonaServiceHelper;->shouldBlockBluetooth(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    :goto_0
    return v0
.end method

.method onAirplaneModeChanged(Z)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 2

    .line 528
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    const-string p1, "onAirplaneModeChanged"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 532
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method onBleScanDisabled()Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 3

    .line 1058
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xa

    const/16 v2, 0x10

    filled-new-array {v1, v2}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1059
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "onBleScanDisabled: Nothing to do, Bluetooth is already off"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1060
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0

    .line 1062
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 1063
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    .line 1065
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1066
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "onBleScanDisabled: Shutting down from BLE_ON"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1067
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 1068
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    goto :goto_0

    .line 1070
    :cond_1
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "onBleScanDisabled: Nothing to do, Bluetooth is not in BLE_ON"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    :goto_0
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method onBootCompleted()V
    .locals 2

    const/4 v0, 0x1

    .line 1562
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsBootCompleted:Z

    .line 1563
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1567
    :cond_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1568
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND:Ljava/time/Duration;

    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendMessageDelayed(ILjava/time/Duration;)V

    return-void
.end method

.method onRestrictionChange()Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 4

    .line 1021
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSharingRestriction:Lcom/android/server/bluetooth/SharingRestriction;

    if-eqz v0, :cond_0

    .line 1022
    invoke-virtual {v0}, Lcom/android/server/bluetooth/SharingRestriction;->updateRestriction()V

    .line 1024
    :cond_0
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothRestriction;->isBluetoothAllowed()Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_3

    .line 1025
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    .line 1026
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v2, 0xa

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1027
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0

    .line 1030
    :cond_1
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "onRestrictionChange: Turning Bluetooth off"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1032
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 1033
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    const/4 v0, 0x0

    .line 1035
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 1036
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 1037
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {v2, v1, v0}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 1039
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xf

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1040
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    goto :goto_0

    .line 1041
    :cond_2
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xc

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1042
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    goto :goto_0

    .line 1045
    :cond_3
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1046
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "onRestrictionChange: No need to start Bluetooth"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1047
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    goto :goto_0

    .line 1049
    :cond_4
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onRestrictionChange: Re-enabling Bluetooth for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    invoke-direct {p0, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZI)V

    .line 1053
    :cond_5
    :goto_0
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method onSatelliteModeChanged(Z)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 2

    .line 536
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    const-string p1, "onSatelliteModeChanged"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 540
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method onUserSwitching(Landroid/os/UserHandle;)V
    .locals 3

    .line 549
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onUserSwitching("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mPendingUser:Landroid/os/UserHandle;

    .line 551
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    const-string v1, "onUserSwitching"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method public putLogs(Ljava/lang/String;)V
    .locals 1

    .line 3071
    :try_start_0
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p0, v0

    const/high16 v0, 0x80000

    if-le p0, v0, :cond_0

    .line 3072
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "buffer limit reached"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3073
    new-instance p0, Ljava/lang/String;

    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>(Ljava/lang/StringBuilder;)V

    sput-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    .line 3074
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    .line 3076
    :cond_0
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 3078
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "btsvc manager.putLogs"

    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public readFile(I)Ljava/lang/String;
    .locals 5

    .line 3315
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3ea

    if-eq v0, v1, :cond_0

    .line 3316
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "getFileService(): No System UID"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 3320
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->initSecBluetoothService()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3321
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "getFileService(): Bluetooth Vendor HIDL service failed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 3327
    :cond_1
    new-instance v0, Landroid/os/HidlSupport$Mutable;

    invoke-direct {v0}, Landroid/os/HidlSupport$Mutable;-><init>()V

    .line 3330
    :try_start_0
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    .line 3331
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v4, "getFileService(): Bluetooth Vendor HIDL service"

    invoke-static {v1, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3332
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothHidl:Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    new-instance v4, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v4, v0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;-><init>(Landroid/os/HidlSupport$Mutable;)V

    invoke-interface {v1, p1, v4}, Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;->readFile(ILvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth$readFileCallback;)V

    goto :goto_0

    :catch_0
    move-exception p0

    goto/16 :goto_2

    .line 3337
    :cond_2
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    if-ne v1, v3, :cond_3

    .line 3338
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v4, "getFileService(): Bluetooth Vendor AIDL service"

    invoke-static {v1, v4}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3339
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothAidl:Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    int-to-byte p1, p1

    invoke-interface {v1, p1}, Lvendor/samsung/hardware/bluetooth/ISehBluetooth;->readFile(B)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 3341
    :cond_3
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "getFileService(): NOT start Bluetooth Vendor HIDL & AIDL service"

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3346
    :goto_0
    const-string p1, ""

    .line 3348
    :goto_1
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    if-ne v1, v3, :cond_5

    .line 3349
    sget-boolean p0, Lcom/android/server/bluetooth/BluetoothManagerService;->DBG:Z

    if-eqz p0, :cond_4

    .line 3350
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "getFileService(): mgetfileinfo.value = "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v0, Landroid/os/HidlSupport$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3351
    :cond_4
    iget-object p0, v0, Landroid/os/HidlSupport$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 3352
    :cond_5
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    if-ne p0, v3, :cond_7

    .line 3353
    sget-boolean p0, Lcom/android/server/bluetooth/BluetoothManagerService;->DBG:Z

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    .line 3354
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getFileService(): getfileinfo = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "..:..:..$"

    const-string v2, "**:**:**"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return-object p1

    .line 3357
    :cond_7
    sget-boolean p0, Lcom/android/server/bluetooth/BluetoothManagerService;->DBG:Z

    if-eqz p0, :cond_8

    .line 3358
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "getFileService(): NOT start HIDL & AIDL service"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    return-object v2

    .line 3344
    :goto_2
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "getFileService() : exception = "

    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2
.end method

.method public readFile(Ljava/io/FileInputStream;)Ljava/lang/String;
    .locals 3

    .line 3131
    new-instance p0, Ljava/io/InputStreamReader;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 3132
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 3134
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3137
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3138
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3139
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 3142
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IOException for readFile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3143
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 3146
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readFromFile()V
    .locals 8

    .line 3084
    const-string v0, "IOException for subFinS: "

    const-string v1, "IOException for mainFinS: "

    const-string v2, "readFromFile sub: "

    const-string v3, "readFromFile main: "

    .line 3087
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v5, "readFromFile start"

    invoke-static {v4, v5}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3089
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDirp:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDir:Ljava/io/File;

    .line 3090
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBfp:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    .line 3091
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subBfp:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    .line 3093
    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    .line 3094
    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->logDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    :cond_0
    const/4 v5, 0x0

    .line 3098
    :try_start_0
    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 3099
    new-instance v6, Ljava/io/FileInputStream;

    iget-object v7, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mainF:Ljava/io/File;

    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3100
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/FileInputStream;->available()I

    move-result v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3101
    new-instance v3, Ljava/lang/String;

    invoke-virtual {p0, v6}, Lcom/android/server/bluetooth/BluetoothManagerService;->readFile(Ljava/io/FileInputStream;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v7}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->mainBuffer:Ljava/lang/String;

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v3, v5

    :goto_0
    move-object v5, v6

    goto/16 :goto_9

    :catch_0
    move-exception p0

    move-object v3, v5

    :goto_1
    move-object v5, v6

    goto/16 :goto_6

    :catchall_1
    move-exception p0

    move-object v3, v5

    goto/16 :goto_9

    :catch_1
    move-exception p0

    move-object v3, v5

    goto :goto_6

    :cond_1
    move-object v6, v5

    .line 3103
    :goto_2
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 3104
    new-instance v3, Ljava/io/FileInputStream;

    iget-object v7, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->subF:Ljava/io/File;

    invoke-direct {v3, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3105
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/FileInputStream;->available()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3106
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->readFile(Ljava/io/FileInputStream;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sput-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->subBuffer:Ljava/lang/StringBuilder;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v5, v3

    goto :goto_3

    :catchall_2
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    goto :goto_1

    :cond_2
    :goto_3
    if-eqz v6, :cond_3

    .line 3114
    :try_start_3
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_3
    move-exception p0

    .line 3116
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_4
    if-eqz v5, :cond_5

    .line 3121
    :try_start_4
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_8

    :catch_4
    move-exception p0

    .line 3123
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_5
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 3109
    :goto_6
    :try_start_5
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v5, :cond_4

    .line 3114
    :try_start_6
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_7

    :catch_5
    move-exception p0

    .line 3116
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_7
    if-eqz v3, :cond_5

    .line 3121
    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_8

    :catch_6
    move-exception p0

    .line 3123
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :cond_5
    :goto_8
    return-void

    :catchall_3
    move-exception p0

    :goto_9
    if-eqz v5, :cond_6

    .line 3114
    :try_start_8
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_a

    :catch_7
    move-exception v2

    .line 3116
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_a
    if-eqz v3, :cond_7

    .line 3121
    :try_start_9
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    goto :goto_b

    :catch_8
    move-exception v1

    .line 3123
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3126
    :cond_7
    :goto_b
    throw p0
.end method

.method registerAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)Landroid/os/IBinder;
    .locals 1

    .line 1111
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 1112
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1115
    :cond_0
    invoke-virtual {p0}, Lcom/android/server/bluetooth/AdapterBinder;->getAdapterServiceBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public sendSinkServiceChangeCallback(Z)V
    .locals 2

    .line 1125
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3ea

    if-eq v0, v1, :cond_0

    .line 1126
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "sendSinkServiceChangeCallback(): No System UID or Bluetooth UID"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1129
    :cond_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x3fe

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1130
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1131
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method sendToggleNotification(Ljava/lang/String;)Lcom/android/server/bluetooth/jarjar/kotlin/Unit;
    .locals 4

    .line 510
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.notification.action.SEND_TOGGLE_NOTIFICATION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 512
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothComponent:Lcom/android/server/bluetooth/BluetoothComponent;

    .line 514
    invoke-virtual {v2}, Lcom/android/server/bluetooth/BluetoothComponent;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.android.bluetooth.notification.NotificationHelperService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 516
    const-string v1, "android.bluetooth.notification.extra.NOTIFICATION_REASON"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 518
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 519
    sget-object p0, Lcom/android/server/bluetooth/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/bluetooth/jarjar/kotlin/Unit;

    return-object p0
.end method

.method setAutoOnEnabled(Z)V
    .locals 0

    .line 2971
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAutoOn:Lcom/android/server/bluetooth/AutoOn;

    if-eqz p0, :cond_0

    .line 2974
    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/AutoOn;->setEnabled(Z)V

    return-void

    .line 2972
    :cond_0
    const-string p0, "AutoOn is not supported in current config"

    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothService$1$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method setName(Ljava/lang/String;)V
    .locals 3

    .line 1769
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->validateLocalName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1770
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1773
    :cond_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_1

    .line 1775
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/android/server/bluetooth/AdapterBinder;->setName(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1777
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to change the local name"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1780
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->storeName(Ljava/lang/String;)V

    return-void
.end method

.method public setProperty(ILjava/lang/String;)Z
    .locals 4

    .line 3365
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 3366
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "setPropertyService(): No System UID"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3370
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->initSecBluetoothService()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3371
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "setPropertyService(): Bluetooth Vendor HIDL service failed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3375
    :cond_1
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "setPropertyService(): Bluetooth Vendor HIDL service starts"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3380
    :try_start_0
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    .line 3381
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothHidl:Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    int-to-byte p1, p1

    invoke-interface {p0, p1, p2}, Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;->setProperty(ILjava/lang/String;)Z

    move-result v2

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    .line 3382
    :cond_2
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    if-ne v1, v3, :cond_3

    .line 3383
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothAidl:Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    int-to-byte p1, p1

    invoke-interface {p0, p1, p2}, Lvendor/samsung/hardware/bluetooth/ISehBluetooth;->setProperty(BLjava/lang/String;)Z

    move-result v2

    goto :goto_1

    .line 3385
    :cond_3
    const-string p0, "setPropertyService(): NOT start Bluetooth Vendor HIDL & AIDL service"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 3388
    :goto_0
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p2, "setPropertyService() : exception = "

    invoke-static {p1, p2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3390
    :goto_1
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "setPropertyService(): is_writevendor = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public shutdown(Z)Z
    .locals 5

    .line 931
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "shutdown(DutMode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutMode:Z

    if-nez p1, :cond_0

    .line 936
    const-string p1, "shutdown: clear DutApps"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDutApps:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 949
    :cond_0
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p1

    .line 950
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "shutdown: currentState = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    .line 952
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    .line 953
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearAllowBleOnMode()V

    .line 954
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleAppManager:Lcom/android/server/bluetooth/BleAppManager;

    invoke-virtual {v2}, Lcom/android/server/bluetooth/BleAppManager;->clearBleApps()V

    .line 955
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 956
    const-string p1, "shutdown() mAdapter is null"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdown:Z

    return v3

    :cond_1
    const/16 v2, 0xc

    const/16 v4, 0xa

    if-ne p1, v2, :cond_2

    .line 962
    const-string p1, "shutdown BT disable()"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 965
    invoke-direct {p0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBluetoothPersistedState(I)V

    .line 966
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 968
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, v4, v3}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 969
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onToBleOn()V

    goto :goto_0

    :cond_2
    const/16 v2, 0xf

    if-ne p1, v2, :cond_3

    .line 971
    const-string p1, "shutdown BLE disable()"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 972
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 973
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 974
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, v4, v3}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 975
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleOnToOff()V

    goto :goto_0

    :cond_3
    const/16 v2, 0xe

    if-ne p1, v2, :cond_4

    .line 977
    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 978
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Lcom/android/server/bluetooth/ActiveLogs;

    invoke-virtual {p1, v4, v3}, Lcom/android/server/bluetooth/ActiveLogs;->add(IZ)V

    .line 979
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->bleTurningOnToOff()V

    :goto_0
    return v1

    .line 981
    :cond_4
    const-string p0, "shutdown: else case"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method unbindAndFinish()V
    .locals 4

    .line 1525
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unbindAndFinish: mAdapter="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1527
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1528
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez v0, :cond_0

    return-void

    .line 1534
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->unregisterCallback(Landroid/bluetooth/IBluetoothCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1536
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "unbindAndFinish: fail to unregister callback"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1539
    :goto_0
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 1540
    invoke-virtual {v0}, Lcom/android/server/bluetooth/AdapterBinder;->getAdapterBinder()Landroid/bluetooth/IAdapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->createDeathNotifier(Landroid/os/IBinder;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 1545
    :try_start_1
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 1547
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v3, "unbindAndFinish(): Error unbindService"

    invoke-static {v2, v3, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1551
    :goto_1
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-static {v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->killBluetoothProcess(Lcom/android/server/bluetooth/AdapterBinder;Ljava/util/concurrent/CompletableFuture;)V

    .line 1554
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "unbindAndFinish: Force sleep 100 ms to wait for Bluetooth death propagation"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x64

    .line 1555
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    const/4 v0, 0x0

    .line 1557
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 1558
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method unregisterAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)V
    .locals 0

    .line 1119
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method varargs waitForState([I)Z
    .locals 4

    .line 2553
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Waiting "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->STATE_TIMEOUT:Ljava/time/Duration;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for state: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2555
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const-wide/16 v0, 0x5

    invoke-virtual {v2, v0, v1}, Ljava/time/Duration;->multipliedBy(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->waitForState(Ljava/time/Duration;[I)Z

    move-result p0

    return p0
.end method

.method public writeFile(ILjava/lang/String;)Z
    .locals 3

    .line 3282
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3ea

    if-eq v0, v1, :cond_0

    .line 3283
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "writeFileService(): No System UID"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3287
    :cond_0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->initSecBluetoothService()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3288
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "writeFileService(): Bluetooth Vendor HIDL service failed"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3295
    :cond_1
    :try_start_0
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHIDL_enable:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 3296
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "writeFileService(): Bluetooth Vendor HIDL service starts"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3297
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothHidl:Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;

    int-to-byte p1, p1

    invoke-interface {p0, p1, p2}, Lvendor/samsung/hardware/bluetooth/V2_0/ISehBluetooth;->writeFile(ILjava/lang/String;)Z

    move-result v2

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    .line 3298
    :cond_2
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAIDL_enable:Z

    if-ne v0, v1, :cond_3

    .line 3299
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "writeFileService(): Bluetooth Vendor AIDL service starts"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3300
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSehBluetoothAidl:Lvendor/samsung/hardware/bluetooth/ISehBluetooth;

    int-to-byte p1, p1

    invoke-interface {p0, p1, p2}, Lvendor/samsung/hardware/bluetooth/ISehBluetooth;->writeFile(BLjava/lang/String;)Z

    move-result v2

    goto :goto_1

    .line 3302
    :cond_3
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "writeFileService(): NOT start Bluetooth Vendor HIDL & AIDL service starts"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 3305
    :goto_0
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p2, "writeFileService() : exception = "

    invoke-static {p1, p2, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3307
    :goto_1
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "writeFileService(): is_writevendor = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method
