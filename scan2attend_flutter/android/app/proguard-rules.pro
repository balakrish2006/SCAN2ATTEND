# ML Kit and Firebase Component Discovery
# Preserves the ComponentRegistrar interface and the ML Kit registrars loaded reflectively by MlKitComponentDiscoveryService
-keep class * implements com.google.firebase.components.ComponentRegistrar {
    <init>();
    public <methods>;
}

-keep class com.google.mlkit.common.internal.CommonComponentRegistrar {
    <init>();
    public <methods>;
}

-keep class com.google.mlkit.vision.common.internal.VisionCommonRegistrar {
    <init>();
    public <methods>;
}

-keep class com.google.mlkit.vision.barcode.internal.BarcodeRegistrar {
    <init>();
    public <methods>;
}
