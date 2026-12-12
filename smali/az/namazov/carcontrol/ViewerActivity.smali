.class public Laz/namazov/carcontrol/ViewerActivity;
.super Landroid/app/Activity;
.source "ViewerActivity.java"


# static fields
.field private static final AUTOFIT:I = 0x5

.field private static final BTN:I = -0xe3d7cd

.field private static final BTN_ACCENT:I = -0xd17901

.field private static final LONG_PRESS_MS:J = 0x258L

.field private static final MAGIC_VIDEO:I = 0x43435632

.field private static final MAX_ZOOM:F = 6.0f

.field private static final PANEL:I = -0xfeae4df

.field private static final PREFS:Ljava/lang/String; = "viewer"

.field private static final ROT_NAMES:[Ljava/lang/String;

.field private static final ROT_ORIENT:[I

.field private static final TAP_SLOP_DP:F = 10.0f

.field private static final TEXT:I = -0xd0906

.field private static volatile videoFailed:Z


# instance fields
.field private bottomPanel:Landroid/widget/LinearLayout;

.field private chips:Landroid/widget/LinearLayout;

.field private final cmdQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile current:Ljava/net/Socket;

.field private downT:J

.field private downX:F

.field private downY:F

.field private fill:Z

.field private frame:Landroid/widget/FrameLayout;

.field private handle:Landroid/widget/TextView;

.field private imageView:Landroid/widget/ImageView;

.field private input:Landroid/widget/EditText;

.field private ip:Ljava/lang/String;

.field private keyboardRow:Landroid/widget/LinearLayout;

.field private lastCmdMs:J

.field private volatile lastFrame:[B

.field private volatile lastH:I

.field private lastTapUpT:J

.field private lastTapX:F

.field private lastTapY:F

.field private volatile lastW:I

.field private lastX:F

.field private lastY:F

.field private longPressFeedback:Ljava/lang/Runnable;

.field private macroChips:Landroid/widget/LinearLayout;

.field private moved:Z

.field private multi:Z

.field private panChip:Landroid/widget/TextView;

.field private panView:Z

.field private panelsShown:Z

.field private panning:Z

.field private volatile paused:Z

.field private pendingTap:Ljava/lang/Runnable;

.field private recBtn:Landroid/widget/TextView;

.field private recVideoBtn:Landroid/widget/TextView;

.field private final recordBuf:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laz/namazov/carcontrol/MacroStore$Step;",
            ">;"
        }
    .end annotation
.end field

.field private volatile recording:Z

.field private root:Landroid/widget/FrameLayout;

.field private rotBtn:Landroid/widget/TextView;

.field private rotChip:Landroid/widget/TextView;

.field private rotMode:I

.field private volatile running:Z

.field private scale:F

.field private startFx:F

.field private startFy:F

.field private startScale:F

.field private startSpan:F

.field private startTx:F

.field private startTy:F

.field private status:Landroid/widget/TextView;

.field private textureView:Landroid/view/TextureView;

.field private topPanel:Landroid/widget/LinearLayout;

.field private tx:F

.field private ty:F

.field private final ui:Landroid/os/Handler;

.field private vFile:Ljava/io/File;

.field private vStartUs:J

.field private vStarted:Z

.field private volatile videoMode:Z

.field private volatile videoRec:Z

.field private volatile videoSurface:Landroid/view/Surface;

.field private vmuxer:Landroid/media/MediaMuxer;

.field private vtrack:I

.field private zoomBox:Landroid/widget/LinearLayout;

.field private zoomChip:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-EhCJYTzoPa3E-znF5gEBr4VKmc(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->toggleKeyboard()V

    return-void
.end method

.method public static synthetic $r8$lambda$-v4LZxOvX9RnqPHnHKSl9R6a0a8(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->connectLoop()V

    return-void
.end method

.method public static synthetic $r8$lambda$2z6Aecp3MTkeuPIFNLjkRC_JGEU(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->sendTyped()V

    return-void
.end method

.method public static synthetic $r8$lambda$JB_7pnJeCVyi_XkYjZFhfFZpzZ4(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyAutoFit()V

    return-void
.end method

.method public static synthetic $r8$lambda$KeGXKh5HPtby9YxQ8jY_p3UTWtU(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyZoom()V

    return-void
.end method

.method public static synthetic $r8$lambda$NDOkm934BUDySwJ7QaGQN43vLjU(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->saveImage()V

    return-void
.end method

.method public static synthetic $r8$lambda$WS0tE_fHKjJLO9D9IdOFZ-XsF34(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->toggleVideoRec()V

    return-void
.end method

.method public static synthetic $r8$lambda$WcTqykbNC7mKSoPtXAJAUVmkLB0(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateRecLabel()V

    return-void
.end method

.method public static synthetic $r8$lambda$_vlmcjQMCwpzBgSJs_Mh4kDY94Y(Laz/namazov/carcontrol/ViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateRecVideoLabel()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 122
    const-string v4, "Avto"

    const-string v5, "Avto-s\u0131\u011f\u0131\u015f"

    const-string v0, "\u00dcf\u00fcqi"

    const-string v1, "\u015eaquli"

    const-string v2, "\u00dcf\u00fcqi (t\u0259rs)"

    const-string v3, "\u015eaquli (t\u0259rs)"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Laz/namazov/carcontrol/ViewerActivity;->ROT_NAMES:[Ljava/lang/String;

    const/4 v0, 0x6

    .line 123
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Laz/namazov/carcontrol/ViewerActivity;->ROT_ORIENT:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x8
        0x9
        0xd
        -0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 4

    .line 72
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 85
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    .line 86
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->cmdQueue:Ljava/util/concurrent/BlockingQueue;

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    const/4 v1, 0x0

    .line 90
    iput-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    const/4 v2, -0x1

    .line 100
    iput v2, p0, Laz/namazov/carcontrol/ViewerActivity;->vtrack:I

    const-wide/16 v2, -0x1

    .line 102
    iput-wide v2, p0, Laz/namazov/carcontrol/ViewerActivity;->vStartUs:J

    .line 117
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    .line 118
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    .line 119
    iput-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->panelsShown:Z

    .line 120
    iput v1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 133
    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const/4 v0, 0x0

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    return-void
.end method

.method static synthetic access$000(Laz/namazov/carcontrol/ViewerActivity;)Landroid/view/Surface;
    .locals 0

    .line 72
    iget-object p0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static synthetic access$002(Laz/namazov/carcontrol/ViewerActivity;Landroid/view/Surface;)Landroid/view/Surface;
    .locals 0

    .line 72
    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->videoSurface:Landroid/view/Surface;

    return-object p1
.end method

.method private applyAutoFit()V
    .locals 2

    .line 408
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    if-eqz v0, :cond_1

    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-eqz v0, :cond_1

    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x7

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x6

    .line 409
    :goto_1
    invoke-virtual {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method private applyZoom()V
    .locals 7

    .line 1039
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 1040
    :cond_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1041
    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const v3, 0x3f8020c5    # 1.001f

    cmpg-float v2, v2, v3

    const/4 v3, 0x0

    if-gtz v2, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    iput v3, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    iput v3, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    .line 1043
    :cond_1
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->contentW()F

    move-result v2

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->contentH()F

    move-result v4

    .line 1044
    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    mul-float/2addr v2, v5

    sub-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1045
    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    mul-float/2addr v4, v5

    sub-float/2addr v4, v1

    div-float/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    neg-float v3, v2

    .line 1046
    iget v4, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    neg-float v2, v1

    .line 1047
    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    const/4 v1, 0x2

    .line 1048
    new-array v2, v1, [Landroid/view/View;

    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->imageView:Landroid/widget/ImageView;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    move v3, v4

    :goto_0
    if-ge v3, v1, :cond_2

    .line 1049
    aget-object v5, v2, v3

    .line 1050
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v0

    invoke-virtual {v5, v6}, Landroid/view/View;->setPivotX(F)V

    .line 1051
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v0

    invoke-virtual {v5, v6}, Landroid/view/View;->setPivotY(F)V

    .line 1052
    iget v6, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setScaleX(F)V

    .line 1053
    iget v6, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setScaleY(F)V

    .line 1054
    iget v6, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationX(F)V

    .line 1055
    iget v6, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationY(F)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1057
    :cond_2
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const v1, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 1058
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomChip:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1fx  \u2715"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1059
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 1061
    :cond_3
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private beginPinch(Landroid/view/MotionEvent;I)V
    .locals 2

    .line 994
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->startScale:F

    .line 995
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->startTx:F

    .line 996
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->startTy:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 997
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->span(Landroid/view/MotionEvent;I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->startSpan:F

    .line 998
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->focusX(Landroid/view/MotionEvent;I)F

    move-result v0

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->startFx:F

    .line 999
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->focusY(Landroid/view/MotionEvent;I)F

    move-result p1

    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->startFy:F

    return-void
.end method

.method private buildButtons()Landroid/widget/LinearLayout;
    .locals 6

    .line 490
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 491
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v1, 0x6

    .line 492
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    .line 493
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 494
    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda21;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "GER\u0130"

    const v3, -0xe3d7cd

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v3, v4, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 495
    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda22;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "HOME"

    invoke-direct {p0, v2, v3, v4, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 496
    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda23;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "SON T\u018fTB\u0130Q"

    const v5, 0x3f99999a    # 1.2f

    invoke-direct {p0, v2, v3, v5, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 497
    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda24;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "KLAV\u0130ATURA"

    const v5, 0x3fa66666    # 1.3f

    invoke-direct {p0, v2, v3, v5, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 498
    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda25;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "PNG"

    const v3, -0xd17901

    const v5, 0x3f4ccccd    # 0.8f

    invoke-direct {p0, v2, v3, v5, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 499
    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda26;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "\u25cf V\u0130DEO"

    invoke-direct {p0, v2, v3, v4, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->recVideoBtn:Landroid/widget/TextView;

    .line 500
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildKeyboardRow()Landroid/widget/LinearLayout;
    .locals 7

    .line 672
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 673
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 674
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 675
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 676
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 677
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    .line 678
    const-string v3, "Ma\u015f\u0131na yaz\u0131n\u2026"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 679
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const v3, -0x70655a

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 680
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const v3, -0xd0906

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 681
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 682
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 683
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const v3, 0x80001

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 684
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const v3, 0x2000004

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 685
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const v3, -0xe3d7cd

    invoke-direct {p0, v3, v2}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 686
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v5, v6, v4, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 687
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda42;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 688
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda43;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "YAZ"

    const v4, -0xd17901

    const v5, 0x3f666666    # 0.9f

    invoke-direct {p0, v2, v4, v5, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 690
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda44;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "\u232b"

    const v4, 0x3f19999a    # 0.6f

    invoke-direct {p0, v2, v3, v4, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 691
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda45;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "\u21b5"

    invoke-direct {p0, v2, v3, v4, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 692
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda46;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-string v2, "\u2715"

    invoke-direct {p0, v2, v3, v4, v1}, Laz/namazov/carcontrol/ViewerActivity;->button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 693
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private buildMacroRow()Landroid/view/View;
    .locals 7

    .line 721
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 722
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 723
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x6

    .line 724
    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x5

    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0xe3d7cd

    const/4 v4, 0x1

    .line 725
    const-string v5, "\u25cf YAZ"

    invoke-direct {p0, v5, v3, v4}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    .line 726
    new-instance v4, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda4;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 727
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 728
    new-instance v3, Landroid/widget/HorizontalScrollView;

    invoke-direct {v3, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 729
    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 730
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->macroChips:Landroid/widget/LinearLayout;

    .line 731
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 732
    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->macroChips:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 733
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 734
    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 735
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildTopBar()Landroid/widget/LinearLayout;
    .locals 8

    .line 420
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 421
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 422
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0xfeae4df

    .line 423
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v2, 0x40

    .line 424
    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 426
    const-string v2, "\u2630 Cihazlar"

    const v3, -0xe3d7cd

    invoke-direct {p0, v2, v3, v1}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 427
    new-instance v4, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda13;

    invoke-direct {v4, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda13;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 431
    invoke-virtual {v2, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 432
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->chips:Landroid/widget/LinearLayout;

    .line 433
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 434
    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 435
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v5, 0x6

    .line 436
    invoke-direct {p0, v5}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 437
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 439
    iget-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-eqz v2, :cond_0

    const-string v2, "\u26f6 Doldur"

    goto :goto_0

    :cond_0
    const-string v2, "\u25ad S\u0131\u011fd\u0131r"

    :goto_0
    invoke-direct {p0, v2, v3, v1}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 440
    new-instance v4, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, v2}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda14;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 449
    invoke-direct {p0, v5}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 450
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u27f3 "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Laz/namazov/carcontrol/ViewerActivity;->ROT_NAMES:[Ljava/lang/String;

    iget v7, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    aget-object v4, v4, v7

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v3, v1}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotChip:Landroid/widget/TextView;

    .line 453
    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda15;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 455
    invoke-direct {p0, v5}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 456
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->rotChip:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private button(Ljava/lang/String;IFLjava/lang/Runnable;)Landroid/widget/Button;
    .locals 6

    .line 642
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 643
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xd0906

    .line 644
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 645
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, 0x0

    .line 646
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 647
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumHeight(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumWidth(I)V

    const/4 v1, 0x1

    .line 648
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    const/4 v1, 0x2

    .line 649
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/Button;->setPadding(IIII)V

    const/16 v2, 0x8

    .line 650
    invoke-direct {p0, p2, v2}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 651
    new-instance p2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda8;

    invoke-direct {p2, p4}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 652
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x2

    invoke-direct {p2, p1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 653
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result p4

    invoke-virtual {p2, p3, p1, p4, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 654
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private cancelPendingTap()V
    .locals 2

    .line 968
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->pendingTap:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->pendingTap:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private chip(Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 3

    .line 478
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 479
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xd0906

    .line 480
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 481
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x1

    .line 482
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    if-eqz p3, :cond_0

    .line 483
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    const/16 p1, 0xa

    .line 484
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result p3

    const/4 v1, 0x7

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, p3, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 p1, 0xe

    .line 485
    invoke-direct {p0, p2, p1}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private clampRatio(FFII)[F
    .locals 1

    .line 1100
    invoke-direct {p0, p1, p2, p3, p4}, Laz/namazov/carcontrol/ViewerActivity;->rawRatio(FFII)[F

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 p2, 0x0

    .line 1102
    aget p3, p1, p2

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    aput p3, p1, p2

    const/4 p2, 0x1

    .line 1103
    aget p3, p1, p2

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    aput p3, p1, p2

    return-object p1
.end method

.method private declared-synchronized closeMuxer()V
    .locals 2

    monitor-enter p0

    .line 549
    :try_start_0
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 550
    :try_start_1
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->vStarted:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 551
    :catch_0
    :cond_0
    :try_start_2
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_1
    :cond_1
    const/4 v0, 0x0

    .line 553
    :try_start_3
    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;

    const/4 v0, -0x1

    .line 554
    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vtrack:I

    const/4 v0, 0x0

    .line 555
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vStarted:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 556
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method private closeSocket()V
    .locals 2

    .line 1189
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    const/4 v1, 0x0

    .line 1190
    iput-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    if-eqz v0, :cond_0

    .line 1191
    :try_start_0
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private connectLoop()V
    .locals 7

    .line 1195
    :cond_0
    :goto_0
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v0, :cond_7

    .line 1196
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    if-eqz v0, :cond_1

    const-wide/16 v0, 0xfa

    invoke-direct {p0, v0, v1}, Laz/namazov/carcontrol/ViewerActivity;->sleep(J)V

    goto :goto_0

    .line 1197
    :cond_1
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 1198
    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1200
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Qo\u015fulur\u2026 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-static {p0, v4}, Laz/namazov/carcontrol/DeviceStore;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Laz/namazov/carcontrol/ViewerActivity;->setStatus(Ljava/lang/String;Z)V

    .line 1201
    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    const/16 v5, 0x1b58

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0xbb8

    invoke-virtual {v0, v3, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    const/16 v3, 0x1f40

    .line 1202
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1203
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    const/high16 v3, 0x100000

    .line 1204
    :try_start_2
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setReceiveBufferSize(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1205
    :catch_1
    :try_start_3
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->cmdQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v3}, Ljava/util/concurrent/BlockingQueue;->clear()V

    .line 1206
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 1207
    sget-boolean v4, Laz/namazov/carcontrol/ViewerActivity;->videoFailed:Z

    if-eqz v4, :cond_2

    const-string v4, "jpeg"

    goto :goto_1

    :cond_2
    const-string v4, "h264"

    :goto_1
    invoke-static {p0, v4}, Laz/namazov/carcontrol/Hello;->line(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    .line 1208
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 1209
    const-string v4, "Qo\u015fuldu"

    invoke-direct {p0, v4, v2}, Laz/namazov/carcontrol/ViewerActivity;->setStatus(Ljava/lang/String;Z)V

    .line 1210
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda40;

    invoke-direct {v5, p0, v0, v3}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda40;-><init>(Laz/namazov/carcontrol/ViewerActivity;Ljava/net/Socket;Ljava/io/OutputStream;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cc-send-"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 1211
    new-instance v3, Ljava/io/DataInputStream;

    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    const/high16 v6, 0x10000

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v3, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1212
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    const v5, 0x43435632

    if-ne v4, v5, :cond_3

    .line 1213
    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->runVideo(Ljava/io/DataInputStream;)V

    goto :goto_2

    .line 1214
    :cond_3
    invoke-direct {p0, v3, v4}, Laz/namazov/carcontrol/ViewerActivity;->runJpeg(Ljava/io/DataInputStream;I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1222
    :goto_2
    :try_start_4
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 1223
    :catch_2
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    if-ne v2, v0, :cond_0

    goto :goto_3

    :catchall_0
    move-exception v2

    goto :goto_4

    :catch_3
    move-exception v3

    .line 1216
    :try_start_5
    iget-boolean v4, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v4, :cond_5

    iget-boolean v4, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    if-nez v4, :cond_5

    .line 1217
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 1218
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "K\u0259sildi, yenid\u0259n qo\u015fulur\u2026\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v3, :cond_4

    const-string v3, ""

    :cond_4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Laz/namazov/carcontrol/ViewerActivity;->setStatus(Ljava/lang/String;Z)V

    const-wide/16 v2, 0x3e8

    .line 1219
    invoke-direct {p0, v2, v3}, Laz/namazov/carcontrol/ViewerActivity;->sleep(J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1222
    :cond_5
    :try_start_6
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 1223
    :catch_4
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    if-ne v2, v0, :cond_0

    :goto_3
    iput-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    goto/16 :goto_0

    .line 1222
    :goto_4
    :try_start_7
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 1223
    :catch_5
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    if-ne v3, v0, :cond_6

    iput-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->current:Ljava/net/Socket;

    .line 1224
    :cond_6
    throw v2

    :cond_7
    return-void
.end method

.method private contentH()F
    .locals 4

    .line 1073
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1074
    iget-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-nez v2, :cond_1

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    if-eqz v2, :cond_1

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-nez v2, :cond_0

    goto :goto_0

    .line 1075
    :cond_0
    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    int-to-float v2, v2

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v2, v0

    return v2

    :cond_1
    :goto_0
    return v1
.end method

.method private contentW()F
    .locals 4

    .line 1067
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1068
    iget-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-nez v2, :cond_1

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    if-eqz v2, :cond_1

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-nez v2, :cond_0

    goto :goto_0

    .line 1069
    :cond_0
    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    int-to-float v2, v2

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v2, v0

    return v2

    :cond_1
    :goto_0
    return v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 1352
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private fitVideo()V
    .locals 4

    .line 1117
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoMode:Z

    if-eqz v0, :cond_3

    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    if-eqz v0, :cond_3

    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-nez v0, :cond_0

    goto :goto_1

    .line 1118
    :cond_0
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-eqz v0, :cond_3

    if-nez v1, :cond_1

    goto :goto_1

    .line 1121
    :cond_1
    iget-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-eqz v2, :cond_2

    .line 1122
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    :cond_2
    int-to-float v0, v0

    .line 1124
    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    int-to-float v1, v1

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1125
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v1, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object v0, v1

    :goto_0
    const/16 v1, 0x11

    .line 1127
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1128
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    invoke-virtual {v1, v0}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1129
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda2;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->post(Ljava/lang/Runnable;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method private focusX(Landroid/view/MotionEvent;I)F
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    .line 1028
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-ge v1, v4, :cond_1

    if-eq v1, p2, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    add-float/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    int-to-float p1, v2

    div-float v0, v3, p1

    :goto_1
    return v0
.end method

.method private focusY(Landroid/view/MotionEvent;I)F
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v3, v0

    move v2, v1

    .line 1034
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-ge v1, v4, :cond_1

    if-eq v1, p2, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    add-float/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    int-to-float p1, v2

    div-float v0, v3, p1

    :goto_1
    return v0
.end method

.method private goImmersive()V
    .locals 3

    .line 295
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 296
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 297
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 298
    invoke-virtual {v0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 300
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 301
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x1706

    .line 304
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private handleRelease(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 11

    .line 942
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Laz/namazov/carcontrol/ViewerActivity;->downT:J

    sub-long v8, v0, v2

    .line 943
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->moved:Z

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->downX:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->downY:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    move v10, v0

    if-nez v10, :cond_5

    const-wide/16 v0, 0x258

    cmp-long v0, v8, v0

    if-ltz v0, :cond_2

    goto :goto_2

    .line 947
    :cond_2
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const v1, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    .line 948
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 949
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->pendingTap:Ljava/lang/Runnable;

    if-eqz v2, :cond_3

    iget-wide v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastTapUpT:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    .line 950
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastTapX:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->lastTapY:F

    sub-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    const/16 v4, 0x28

    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    int-to-double v4, v4

    cmpg-double v2, v2, v4

    if-gez v2, :cond_3

    .line 951
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->cancelPendingTap()V

    .line 952
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->resetZoom()V

    return-void

    .line 955
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    .line 956
    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->downX:F

    iget v4, p0, Laz/namazov/carcontrol/ViewerActivity;->downY:F

    .line 957
    iput-wide v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastTapUpT:J

    .line 958
    iput v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastTapX:F

    .line 959
    iput p2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastTapY:F

    .line 960
    new-instance p2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p1, v3, v4}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda3;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/view/View;FF)V

    iput-object p2, p0, Laz/namazov/carcontrol/ViewerActivity;->pendingTap:Ljava/lang/Runnable;

    .line 961
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    const-wide/16 v0, 0x118

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 964
    :cond_4
    iget p2, p0, Laz/namazov/carcontrol/ViewerActivity;->downX:F

    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->downY:F

    invoke-direct {p0, p1, p2, v0}, Laz/namazov/carcontrol/ViewerActivity;->sendTap(Landroid/view/View;FF)V

    return-void

    .line 944
    :cond_5
    :goto_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v10}, Laz/namazov/carcontrol/ViewerActivity;->sendGesture(Landroid/view/View;FFJZ)V

    return-void
.end method

.method private handleTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    const/16 v0, 0xa

    .line 873
    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    .line 874
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_f

    if-eq v1, v3, :cond_c

    const/4 p1, 0x2

    if-eq v1, p1, :cond_6

    const/4 v0, 0x3

    if-eq v1, v0, :cond_5

    const/4 v0, 0x5

    if-eq v1, v0, :cond_4

    const/4 v0, 0x6

    if-eq v1, v0, :cond_0

    return v3

    .line 916
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-le v0, p1, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result p1

    invoke-direct {p0, p2, p1}, Laz/namazov/carcontrol/ViewerActivity;->beginPinch(Landroid/view/MotionEvent;I)V

    goto :goto_0

    .line 917
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, p1, :cond_3

    .line 919
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result p1

    if-nez p1, :cond_2

    move v2, v3

    .line 920
    :cond_2
    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastX:F

    .line 921
    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastY:F

    :cond_3
    :goto_0
    return v3

    .line 887
    :cond_4
    iput-boolean v3, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    .line 888
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->longPressFeedback:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 889
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->cancelPendingTap()V

    const/4 p1, -0x1

    .line 890
    invoke-direct {p0, p2, p1}, Laz/namazov/carcontrol/ViewerActivity;->beginPinch(Landroid/view/MotionEvent;I)V

    return v3

    .line 932
    :cond_5
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Laz/namazov/carcontrol/ViewerActivity;->longPressFeedback:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 933
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    .line 934
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->panning:Z

    return v3

    .line 894
    :cond_6
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    if-eqz v1, :cond_8

    .line 895
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-lt v0, p1, :cond_7

    invoke-direct {p0, p2}, Laz/namazov/carcontrol/ViewerActivity;->pinch(Landroid/view/MotionEvent;)V

    :cond_7
    return v3

    .line 898
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    .line 899
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->moved:Z

    if-nez v1, :cond_a

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->downX:F

    sub-float v1, p1, v1

    float-to-double v4, v1

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->downY:F

    sub-float v1, p2, v1

    float-to-double v6, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    float-to-double v0, v0

    cmpl-double v0, v4, v0

    if-ltz v0, :cond_a

    .line 900
    iput-boolean v3, p0, Laz/namazov/carcontrol/ViewerActivity;->moved:Z

    .line 901
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->longPressFeedback:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 902
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->cancelPendingTap()V

    .line 904
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const v1, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_9

    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    if-eqz v0, :cond_9

    move v2, v3

    :cond_9
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->panning:Z

    .line 906
    :cond_a
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->panning:Z

    if-eqz v0, :cond_b

    .line 907
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastX:F

    sub-float v1, p1, v1

    add-float/2addr v0, v1

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    .line 908
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastY:F

    sub-float v1, p2, v1

    add-float/2addr v0, v1

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    .line 909
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyZoom()V

    .line 911
    :cond_b
    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastX:F

    .line 912
    iput p2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastY:F

    return v3

    .line 926
    :cond_c
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->longPressFeedback:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 927
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->panning:Z

    if-eqz v0, :cond_d

    goto :goto_1

    .line 928
    :cond_d
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->handleRelease(Landroid/view/View;Landroid/view/MotionEvent;)V

    return v3

    .line 927
    :cond_e
    :goto_1
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->panning:Z

    return v3

    .line 876
    :cond_f
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    .line 877
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->panning:Z

    .line 878
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->moved:Z

    .line 879
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastX:F

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->downX:F

    .line 880
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastY:F

    iput p2, p0, Laz/namazov/carcontrol/ViewerActivity;->downY:F

    .line 881
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Laz/namazov/carcontrol/ViewerActivity;->downT:J

    .line 882
    new-instance p2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0, p1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda11;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/view/View;)V

    iput-object p2, p0, Laz/namazov/carcontrol/ViewerActivity;->longPressFeedback:Ljava/lang/Runnable;

    .line 883
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    const-wide/16 v0, 0x258

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v3
.end method

.method static synthetic lambda$button$19(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    .line 651
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private macroMenu(Laz/namazov/carcontrol/MacroStore$Macro;)V
    .locals 4

    .line 827
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Laz/namazov/carcontrol/MacroStore$Macro;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Laz/namazov/carcontrol/MacroStore$Macro;->steps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " add\u0131m)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Ad\u0131n\u0131 d\u0259yi\u015f"

    const-string v2, "Sil"

    const-string v3, "Yerin\u0259 yetir"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda17;-><init>(Laz/namazov/carcontrol/ViewerActivity;Laz/namazov/carcontrol/MacroStore$Macro;)V

    .line 828
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 832
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private maybeAutoFit()V
    .locals 2

    .line 416
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda5;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private declared-synchronized muxFrame([BIZ)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v8, p2

    monitor-enter p0

    .line 560
    :try_start_0
    iget-boolean v2, v1, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v2, :cond_c

    iget-object v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v9, 0x0

    .line 562
    :try_start_1
    iget-boolean v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vStarted:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x1

    if-nez v2, :cond_a

    if-nez p3, :cond_1

    .line 563
    monitor-exit p0

    return-void

    :cond_1
    const/16 v2, 0x40

    .line 565
    :try_start_2
    new-array v6, v2, [I

    move v7, v9

    move v10, v7

    :goto_0
    add-int/lit8 v11, v7, 0x4

    if-ge v11, v8, :cond_3

    if-ge v10, v2, :cond_3

    .line 568
    aget-byte v11, v0, v7

    if-nez v11, :cond_2

    add-int/lit8 v11, v7, 0x1

    aget-byte v11, v0, v11

    if-nez v11, :cond_2

    add-int/lit8 v11, v7, 0x2

    aget-byte v11, v0, v11

    if-nez v11, :cond_2

    add-int/lit8 v11, v7, 0x3

    aget-byte v12, v0, v11

    if-ne v12, v5, :cond_2

    add-int/lit8 v12, v10, 0x1

    aput v7, v6, v10

    move v7, v11

    move v10, v12

    :cond_2
    add-int/2addr v7, v5

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    move-object v7, v2

    move v11, v9

    :cond_4
    :goto_1
    if-ge v11, v10, :cond_7

    .line 571
    aget v12, v6, v11

    add-int/lit8 v11, v11, 0x1

    if-ge v11, v10, :cond_5

    .line 572
    aget v13, v6, v11

    goto :goto_2

    :cond_5
    move v13, v8

    :goto_2
    add-int/lit8 v14, v12, 0x4

    .line 573
    aget-byte v14, v0, v14

    and-int/lit8 v14, v14, 0x1f

    const/4 v15, 0x7

    if-ne v14, v15, :cond_6

    .line 574
    invoke-static {v0, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    goto :goto_1

    :cond_6
    const/16 v15, 0x8

    if-ne v14, v15, :cond_4

    .line 575
    invoke-static {v0, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    goto :goto_1

    .line 577
    :cond_7
    const-string v6, "video/avc"

    iget v10, v1, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    iget v11, v1, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    invoke-static {v6, v10, v11}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v6

    if-eqz v2, :cond_8

    .line 578
    const-string v10, "csd-0"

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v6, v10, v2}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    :cond_8
    if-eqz v7, :cond_9

    .line 579
    const-string v2, "csd-1"

    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 580
    :cond_9
    iget-object v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2, v6}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v2

    iput v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vtrack:I

    .line 581
    iget-object v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2}, Landroid/media/MediaMuxer;->start()V

    .line 582
    iput-boolean v5, v1, Laz/namazov/carcontrol/ViewerActivity;->vStarted:Z

    .line 583
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    mul-long/2addr v5, v3

    iput-wide v5, v1, Laz/namazov/carcontrol/ViewerActivity;->vStartUs:J

    .line 585
    :cond_a
    new-instance v10, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v10}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 586
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    mul-long/2addr v5, v3

    iget-wide v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vStartUs:J

    sub-long/2addr v5, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v5, v2

    if-gez v4, :cond_b

    move-wide v5, v2

    :cond_b
    const/4 v3, 0x0

    move-object v2, v10

    move/from16 v4, p2

    move/from16 v7, p3

    .line 588
    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 589
    iget-object v2, v1, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;

    iget v3, v1, Laz/namazov/carcontrol/ViewerActivity;->vtrack:I

    invoke-static {v0, v9, v8}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v2, v3, v0, v10}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 591
    :try_start_3
    iput-boolean v9, v1, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    .line 592
    invoke-direct/range {p0 .. p0}, Laz/namazov/carcontrol/ViewerActivity;->closeMuxer()V

    .line 593
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 594
    iget-object v2, v1, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    new-instance v3, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda48;

    invoke-direct {v3, v1, v0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda48;-><init>(Laz/namazov/carcontrol/ViewerActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 596
    :goto_3
    monitor-exit p0

    return-void

    .line 560
    :cond_c
    :goto_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method private pinch(Landroid/view/MotionEvent;)V
    .locals 8

    .line 1003
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 1004
    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->startScale:F

    const/4 v3, -0x1

    invoke-direct {p0, p1, v3}, Laz/namazov/carcontrol/ViewerActivity;->span(Landroid/view/MotionEvent;I)F

    move-result v4

    mul-float/2addr v1, v4

    iget v4, p0, Laz/namazov/carcontrol/ViewerActivity;->startSpan:F

    div-float/2addr v1, v4

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1005
    invoke-direct {p0, p1, v3}, Laz/namazov/carcontrol/ViewerActivity;->focusX(Landroid/view/MotionEvent;I)F

    move-result v4

    invoke-direct {p0, p1, v3}, Laz/namazov/carcontrol/ViewerActivity;->focusY(Landroid/view/MotionEvent;I)F

    move-result p1

    .line 1007
    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->startFx:F

    sub-float/2addr v3, v0

    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->startTx:F

    sub-float/2addr v3, v5

    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->startScale:F

    div-float/2addr v3, v5

    .line 1008
    iget v6, p0, Laz/namazov/carcontrol/ViewerActivity;->startFy:F

    sub-float/2addr v6, v2

    iget v7, p0, Laz/namazov/carcontrol/ViewerActivity;->startTy:F

    sub-float/2addr v6, v7

    div-float/2addr v6, v5

    .line 1009
    iput v1, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    sub-float/2addr v4, v0

    mul-float/2addr v3, v1

    sub-float/2addr v4, v3

    .line 1010
    iput v4, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    sub-float/2addr p1, v2

    mul-float/2addr v6, v1

    sub-float/2addr p1, v6

    .line 1011
    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    .line 1012
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyZoom()V

    return-void
.end method

.method private playMacro(Laz/namazov/carcontrol/MacroStore$Macro;)V
    .locals 3

    .line 858
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u25b6 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Laz/namazov/carcontrol/MacroStore$Macro;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Laz/namazov/carcontrol/ViewerActivity;->setStatus(Ljava/lang/String;Z)V

    .line 859
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda28;-><init>(Laz/namazov/carcontrol/ViewerActivity;Laz/namazov/carcontrol/MacroStore$Macro;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "cc-macro-"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 867
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private publishVideo(Ljava/io/File;)V
    .locals 6

    const-string v0, "Saxlan\u0131ld\u0131: "

    .line 601
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 602
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_4

    .line 603
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 604
    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string v2, "mime_type"

    const-string v3, "video/mp4"

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    const-string v2, "relative_path"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/CarControl"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 608
    sget-object v3, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 610
    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 611
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v3, 0x10000

    .line 612
    :try_start_2
    new-array v3, v3, [B

    .line 614
    :goto_0
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 615
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 616
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 617
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Saxlan\u0131ld\u0131: Videolar/CarControl/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catchall_0
    move-exception p1

    .line 610
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_2

    :try_start_7
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1

    .line 609
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "MediaStore"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 619
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 622
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Video saxlan\u0131lmad\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 625
    :goto_3
    new-instance v0, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda9;-><init>(Laz/namazov/carcontrol/ViewerActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private rawRatio(FFII)[F
    .locals 7

    .line 1108
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    if-eqz p3, :cond_2

    if-nez p4, :cond_0

    goto :goto_0

    .line 1110
    :cond_0
    iget-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz v2, :cond_1

    int-to-float p3, p3

    div-float/2addr p1, p3

    int-to-float p3, p4

    div-float/2addr p2, p3

    new-array p3, v5, [F

    aput p1, p3, v4

    aput p2, p3, v3

    return-object p3

    :cond_1
    int-to-float p3, p3

    int-to-float v0, v0

    div-float v2, p3, v0

    int-to-float p4, p4

    int-to-float v1, v1

    div-float v6, p4, v1

    .line 1111
    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v0, v2

    mul-float/2addr v1, v2

    sub-float/2addr p3, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p3, v2

    sub-float/2addr p1, p3

    div-float/2addr p1, v0

    sub-float/2addr p4, v1

    div-float/2addr p4, v2

    sub-float/2addr p2, p4

    div-float/2addr p2, v1

    .line 1113
    new-array p3, v5, [F

    aput p1, p3, v4

    aput p2, p3, v3

    return-object p3

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private static readIp(Landroid/content/Intent;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 315
    :cond_0
    const-string v1, "ip"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 316
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    goto :goto_0

    .line 317
    :cond_2
    invoke-static {v1}, Laz/namazov/carcontrol/DeviceStore;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private refreshChips()V
    .locals 5

    .line 461
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->chips:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 462
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 463
    invoke-static {p0}, Laz/namazov/carcontrol/DeviceStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 465
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laz/namazov/carcontrol/DeviceStore$Device;

    .line 466
    iget-object v2, v1, Laz/namazov/carcontrol/DeviceStore$Device;->ip:Ljava/lang/String;

    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 467
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_1

    const-string v4, "\u25cf "

    goto :goto_1

    :cond_1
    const-string v4, ""

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Laz/namazov/carcontrol/DeviceStore$Device;->ip:Ljava/lang/String;

    invoke-static {p0, v4}, Laz/namazov/carcontrol/DeviceStore;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_2

    const v4, -0xd17901

    goto :goto_2

    :cond_2
    const v4, -0xe3d7cd

    :goto_2
    invoke-direct {p0, v3, v4, v2}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 468
    new-instance v3, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda7;-><init>(Laz/namazov/carcontrol/ViewerActivity;Laz/namazov/carcontrol/DeviceStore$Device;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 469
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x5

    .line 470
    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 471
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 474
    :cond_3
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateTaskLabel()V

    return-void
.end method

.method private refreshMacros()V
    .locals 6

    .line 740
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->macroChips:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 741
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 742
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-static {p0, v0}, Laz/namazov/carcontrol/MacroStore;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    .line 743
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 744
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    if-nez v1, :cond_2

    .line 745
    const-string v1, "D\u00fcym\u0259 yoxdur \u2014 \u00abYAZ\u00bb il\u0259 \u00f6yr\u0259t"

    const v3, -0xe3d7cd

    invoke-direct {p0, v1, v3, v2}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    const v3, 0x3f19999a    # 0.6f

    .line 746
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 747
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->macroChips:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 749
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laz/namazov/carcontrol/MacroStore$Macro;

    .line 750
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Laz/namazov/carcontrol/MacroStore$Macro;->emoji:Ljava/lang/String;

    if-eqz v4, :cond_3

    iget-object v4, v1, Laz/namazov/carcontrol/MacroStore$Macro;->emoji:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Laz/namazov/carcontrol/MacroStore$Macro;->emoji:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_3
    const-string v4, ""

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Laz/namazov/carcontrol/MacroStore$Macro;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v4, -0xd17901

    .line 751
    invoke-direct {p0, v3, v4, v2}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    .line 752
    new-instance v4, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda29;

    invoke-direct {v4, p0, v1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda29;-><init>(Laz/namazov/carcontrol/ViewerActivity;Laz/namazov/carcontrol/MacroStore$Macro;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 756
    new-instance v4, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda30;

    invoke-direct {v4, p0, v1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda30;-><init>(Laz/namazov/carcontrol/ViewerActivity;Laz/namazov/carcontrol/MacroStore$Macro;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 757
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x5

    .line 758
    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 759
    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->macroChips:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method private renameMacroDialog(Laz/namazov/carcontrol/MacroStore$Macro;)V
    .locals 6

    .line 836
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 837
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x16

    .line 838
    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 839
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 840
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 841
    iget-object v3, p1, Laz/namazov/carcontrol/MacroStore$Macro;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 842
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 843
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 844
    iget-object v1, p1, Laz/namazov/carcontrol/MacroStore$Macro;->emoji:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 845
    const-string v1, "\u0130\u015far\u0259"

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 846
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 847
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 848
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "Ad\u0131n\u0131 d\u0259yi\u015f"

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, v2, p1, v3}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda41;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/widget/EditText;Laz/namazov/carcontrol/MacroStore$Macro;Landroid/widget/EditText;)V

    .line 849
    const-string p1, "Saxla"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0130mtina"

    const/4 v1, 0x0

    .line 854
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private resetZoom()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1083
    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const/4 v0, 0x0

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    .line 1084
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyZoom()V

    return-void
.end method

.method private rotateMenu()V
    .locals 4

    .line 391
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Ekran\u0131n istiqam\u0259ti"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v1, Laz/namazov/carcontrol/ViewerActivity;->ROT_NAMES:[Ljava/lang/String;

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    new-instance v3, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda39;

    invoke-direct {v3, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda39;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    .line 392
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 393
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private rotateNext()V
    .locals 2

    .line 388
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    add-int/lit8 v0, v0, 0x1

    sget-object v1, Laz/namazov/carcontrol/ViewerActivity;->ROT_NAMES:[Ljava/lang/String;

    array-length v1, v1

    rem-int/2addr v0, v1

    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->setRotation(I)V

    return-void
.end method

.method private round(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1346
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1347
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1348
    invoke-direct {p0, p2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private runJpeg(Ljava/io/DataInputStream;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1240
    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->setVideoMode(Z)V

    const/4 v1, 0x1

    move v2, v1

    .line 1242
    :goto_0
    iget-boolean v3, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v3, :cond_4

    iget-boolean v3, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    if-nez v3, :cond_4

    if-lez p2, :cond_3

    const v3, 0x2faf080

    if-gt p2, v3, :cond_3

    .line 1244
    new-array v3, p2, [B

    .line 1245
    invoke-virtual {p1, v3}, Ljava/io/DataInputStream;->readFully([B)V

    .line 1246
    invoke-static {v3, v0, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 1248
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    if-ne v4, v5, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-eq v4, v5, :cond_0

    goto :goto_1

    :cond_0
    move v4, v0

    goto :goto_2

    :cond_1
    :goto_1
    move v4, v1

    .line 1249
    :goto_2
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iput v5, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    .line 1250
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    iput v5, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    .line 1251
    iput-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastFrame:[B

    if-eqz v4, :cond_2

    .line 1252
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    new-instance v4, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda2;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->maybeAutoFit()V

    .line 1255
    :cond_2
    new-instance v3, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, p2, v2}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda10;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1259
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result p2

    move v2, v0

    goto :goto_0

    .line 1243
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "pis kadr"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-void
.end method

.method private runVideo(Ljava/io/DataInputStream;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 1274
    const-string v0, "video/avc"

    invoke-virtual/range {p1 .. p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 1275
    iput v2, v1, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    .line 1276
    iput v3, v1, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    .line 1277
    invoke-direct/range {p0 .. p0}, Laz/namazov/carcontrol/ViewerActivity;->maybeAutoFit()V

    const/4 v4, 0x1

    .line 1278
    invoke-direct {v1, v4}, Laz/namazov/carcontrol/ViewerActivity;->setVideoMode(Z)V

    .line 1279
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x1388

    add-long/2addr v5, v7

    .line 1280
    :goto_0
    iget-object v7, v1, Laz/namazov/carcontrol/ViewerActivity;->videoSurface:Landroid/view/Surface;

    if-nez v7, :cond_0

    iget-boolean v7, v1, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v7, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    cmp-long v7, v7, v5

    if-gez v7, :cond_0

    const-wide/16 v7, 0x14

    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 1281
    :cond_0
    iget-object v5, v1, Laz/namazov/carcontrol/ViewerActivity;->videoSurface:Landroid/view/Surface;

    if-eqz v5, :cond_c

    .line 1286
    :try_start_0
    invoke-static {v0, v2, v3}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v2

    .line 1287
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1e

    if-lt v3, v6, :cond_1

    const-string v3, "low-latency"

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 1288
    :cond_1
    invoke-static {v0}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v3

    const/4 v0, 0x0

    const/4 v13, 0x0

    .line 1289
    invoke-virtual {v3, v2, v5, v0, v13}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 1290
    invoke-virtual {v3}, Landroid/media/MediaCodec;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    .line 1296
    new-array v2, v4, [Z

    aput-boolean v4, v2, v13

    .line 1297
    new-instance v5, Ljava/lang/Thread;

    new-instance v0, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, v1, v2, v3}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda20;-><init>(Laz/namazov/carcontrol/ViewerActivity;[ZLandroid/media/MediaCodec;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "cc-dec-"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v0, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1310
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    const/high16 v0, 0x40000

    .line 1312
    new-array v0, v0, [B

    :goto_1
    const-wide/16 v14, 0x1f4

    .line 1314
    :try_start_1
    iget-boolean v6, v1, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v6, :cond_9

    iget-boolean v6, v1, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    if-nez v6, :cond_9

    .line 1315
    invoke-virtual/range {p1 .. p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    .line 1316
    invoke-virtual/range {p1 .. p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    if-lez v9, :cond_8

    const v7, 0x1312d00

    if-gt v9, v7, :cond_8

    .line 1318
    array-length v7, v0

    if-ge v7, v9, :cond_2

    mul-int/lit8 v0, v9, 0x2

    new-array v0, v0, [B

    :cond_2
    move-object/from16 v12, p1

    .line 1319
    invoke-virtual {v12, v0, v13, v9}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 1320
    iget-boolean v7, v1, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v7, :cond_4

    if-ne v6, v4, :cond_3

    move v7, v4

    goto :goto_2

    :cond_3
    move v7, v13

    :goto_2
    invoke-direct {v1, v0, v9, v7}, Laz/namazov/carcontrol/ViewerActivity;->muxFrame([BIZ)V

    :cond_4
    const-wide/32 v7, 0x186a0

    .line 1323
    invoke-virtual {v3, v7, v8}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v7

    if-gez v7, :cond_5

    .line 1324
    iget-boolean v8, v1, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v8, :cond_5

    iget-boolean v8, v1, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    if-eqz v8, :cond_4

    :cond_5
    if-gez v7, :cond_6

    goto :goto_4

    .line 1326
    :cond_6
    invoke-virtual {v3, v7}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 1327
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v10

    check-cast v10, Ljava/nio/ByteBuffer;

    .line 1328
    invoke-virtual {v8, v0, v13, v9}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 1329
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    const-wide/16 v16, 0x3e8

    mul-long v10, v10, v16

    if-ne v6, v4, :cond_7

    const/4 v6, 0x2

    move/from16 v16, v6

    goto :goto_3

    :cond_7
    move/from16 v16, v13

    :goto_3
    const/4 v8, 0x0

    move-object v6, v3

    move/from16 v12, v16

    invoke-virtual/range {v6 .. v12}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_1

    .line 1317
    :cond_8
    new-instance v0, Ljava/lang/Exception;

    const-string v6, "pis paket"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1335
    :cond_9
    :goto_4
    iget-boolean v0, v1, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v0, :cond_a

    invoke-direct {v1, v4}, Laz/namazov/carcontrol/ViewerActivity;->stopVideoRec(Z)V

    .line 1336
    :cond_a
    aput-boolean v13, v2, v13

    .line 1337
    :try_start_2
    invoke-virtual {v5, v14, v15}, Ljava/lang/Thread;->join(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1338
    :catch_0
    :try_start_3
    invoke-virtual {v3}, Landroid/media/MediaCodec;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 1339
    :catch_1
    :try_start_4
    invoke-virtual {v3}, Landroid/media/MediaCodec;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    return-void

    :catchall_0
    move-exception v0

    goto :goto_5

    .line 1332
    :catch_3
    :try_start_5
    sput-boolean v4, Laz/namazov/carcontrol/ViewerActivity;->videoFailed:Z

    .line 1333
    new-instance v0, Ljava/lang/Exception;

    const-string v6, "video x\u0259tas\u0131, JPEG-\u0259 ke\u00e7ilir"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1335
    :goto_5
    iget-boolean v6, v1, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v6, :cond_b

    invoke-direct {v1, v4}, Laz/namazov/carcontrol/ViewerActivity;->stopVideoRec(Z)V

    .line 1336
    :cond_b
    aput-boolean v13, v2, v13

    .line 1337
    :try_start_6
    invoke-virtual {v5, v14, v15}, Ljava/lang/Thread;->join(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_4

    .line 1338
    :catch_4
    :try_start_7
    invoke-virtual {v3}, Landroid/media/MediaCodec;->stop()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 1339
    :catch_5
    :try_start_8
    invoke-virtual {v3}, Landroid/media/MediaCodec;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    .line 1340
    :catch_6
    throw v0

    .line 1292
    :catch_7
    sput-boolean v4, Laz/namazov/carcontrol/ViewerActivity;->videoFailed:Z

    .line 1293
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "video dekoder al\u0131nmad\u0131, JPEG-\u0259 ke\u00e7ilir"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1282
    :cond_c
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "video s\u0259thi haz\u0131r deyil"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private saveImage()V
    .locals 4

    .line 1136
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1137
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    if-lez v2, :cond_0

    iget v2, p0, Laz/namazov/carcontrol/ViewerActivity;->lastW:I

    goto :goto_0

    :cond_0
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getWidth()I

    move-result v2

    .line 1138
    :goto_0
    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    if-lez v3, :cond_1

    iget v3, p0, Laz/namazov/carcontrol/ViewerActivity;->lastH:I

    goto :goto_1

    :cond_1
    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getHeight()I

    move-result v3

    .line 1137
    :goto_1
    invoke-virtual {v0, v2, v3}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2

    .line 1140
    :cond_2
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastFrame:[B

    if-eqz v0, :cond_3

    .line 1141
    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    if-nez v0, :cond_4

    .line 1143
    const-string v0, "Ekran g\u00f6r\u00fcnt\u00fcs\u00fc h\u0259l\u0259 yoxdur"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1145
    :cond_4
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda47;

    invoke-direct {v2, p0, v0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda47;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/graphics/Bitmap;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1176
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private saveMacroDialog()V
    .locals 9

    .line 790
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 791
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 792
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x16

    .line 793
    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    const/4 v7, 0x0

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 794
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 795
    const-string v4, "\u0130\u015far\u0259 (ist\u0259y\u0259 ba\u011fl\u0131), m\u0259s. \ud83d\udd26 \ud83d\ude97 \ud83c\udd7f"

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 796
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 797
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 798
    const-string v6, "D\u00fcym\u0259nin ad\u0131, m\u0259s. Q\u0259za i\u015f\u0131qlar\u0131"

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 799
    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v2, 0x4001

    .line 800
    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 801
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 802
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 803
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 804
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " add\u0131m yaz\u0131ld\u0131."

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, -0x746555

    .line 805
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 806
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 807
    invoke-direct {p0, v5}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 808
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 809
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "D\u00fcym\u0259ni yadda saxla"

    invoke-virtual {v2, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v4, v3, v0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda0;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/util/ArrayList;)V

    .line 810
    const-string v0, "Saxla"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda1;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    .line 822
    const-string v2, "\u0130mtina"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 823
    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private send(Ljava/lang/String;)V
    .locals 9

    .line 661
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    if-eqz v0, :cond_1

    .line 662
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 663
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v5, p0, Laz/namazov/carcontrol/ViewerActivity;->lastCmdMs:J

    sub-long v5, v0, v5

    const-wide/16 v7, 0x1770

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 664
    :goto_0
    iput-wide v0, p0, Laz/namazov/carcontrol/ViewerActivity;->lastCmdMs:J

    .line 665
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    new-instance v1, Laz/namazov/carcontrol/MacroStore$Step;

    invoke-direct {v1, p1, v3, v4}, Laz/namazov/carcontrol/MacroStore$Step;-><init>(Ljava/lang/String;J)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 666
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda16;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 668
    :cond_1
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->cmdQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method private sendGesture(Landroid/view/View;FFJZ)V
    .locals 6

    .line 979
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->downX:F

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->downY:F

    invoke-direct {p0, v0, v1, p1}, Laz/namazov/carcontrol/ViewerActivity;->unzoom(FFLandroid/view/View;)[F

    move-result-object v0

    const/4 v1, 0x0

    .line 980
    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-direct {p0, v2, v0, v4, v5}, Laz/namazov/carcontrol/ViewerActivity;->toRatio(FFII)[F

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p6, :cond_2

    .line 983
    invoke-direct {p0, p2, p3, p1}, Laz/namazov/carcontrol/ViewerActivity;->unzoom(FFLandroid/view/View;)[F

    move-result-object p2

    .line 984
    aget p3, p2, v1

    aget p2, p2, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p6

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-direct {p0, p3, p2, p6, p1}, Laz/namazov/carcontrol/ViewerActivity;->clampRatio(FFII)[F

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 986
    :cond_1
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    aget p3, v0, v1

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    aget p6, v0, v3

    invoke-static {p6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p6

    aget v0, p1, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aget p1, p1, v3

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-wide/16 v1, 0xbb8

    .line 987
    invoke-static {p4, p5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p4

    const-wide/16 v1, 0x32

    invoke-static {v1, v2, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p4

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p3, p6, v0, p1, p4}, [Ljava/lang/Object;

    move-result-object p1

    .line 986
    const-string p3, "S %.4f %.4f %.4f %.4f %d\n"

    invoke-static {p2, p3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    goto :goto_0

    .line 989
    :cond_2
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    aget p2, v0, v1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    aget p3, v0, v3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    const-wide/16 p4, 0x320

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    filled-new-array {p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "L %.4f %.4f %d\n"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private sendKey(I)V
    .locals 2

    .line 658
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "K "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    return-void
.end method

.method private sendLoop(Ljava/net/Socket;Ljava/io/OutputStream;)V
    .locals 4

    .line 1231
    :cond_0
    :goto_0
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1233
    :try_start_0
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->cmdQueue:Ljava/util/concurrent/BlockingQueue;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1

    invoke-interface {v0, v2, v3, v1}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1234
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method

.method private sendTap(Landroid/view/View;FF)V
    .locals 3

    .line 972
    invoke-direct {p0, p2, p3, p1}, Laz/namazov/carcontrol/ViewerActivity;->unzoom(FFLandroid/view/View;)[F

    move-result-object p2

    const/4 p3, 0x0

    .line 973
    aget v0, p2, p3

    const/4 v1, 0x1

    aget p2, p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-direct {p0, v0, p2, v2, p1}, Laz/namazov/carcontrol/ViewerActivity;->toRatio(FFII)[F

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 975
    :cond_0
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    aget p3, p1, p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    aget p1, p1, v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "T %.4f %.4f\n"

    invoke-static {p2, p3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    return-void
.end method

.method private sendTyped()V
    .locals 3

    const-string v0, "X "

    .line 697
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 698
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 699
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "UTF-8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 700
    :catch_0
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setPanels(Z)V
    .locals 4

    .line 357
    iput-boolean p1, p0, Laz/namazov/carcontrol/ViewerActivity;->panelsShown:Z

    .line 358
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 359
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 360
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const-string v1, "\u2715"

    goto :goto_2

    :cond_2
    const-string v1, "\u2630"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p1, :cond_3

    .line 361
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->toggleKeyboard()V

    .line 363
    :cond_3
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p1, :cond_4

    .line 365
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, v0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda27;-><init>(Laz/namazov/carcontrol/ViewerActivity;Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    :cond_4
    const/16 p1, 0xa

    .line 376
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 377
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x3e

    .line 379
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 380
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 382
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 383
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    return-void
.end method

.method private setRotation(I)V
    .locals 4

    .line 397
    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    .line 398
    const-string v0, "viewer"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Laz/namazov/carcontrol/ViewerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "rotMode"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 399
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->rotChip:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u27f3 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Laz/namazov/carcontrol/ViewerActivity;->ROT_NAMES:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 400
    :cond_0
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->resetZoom()V

    const/4 v0, 0x5

    if-ne p1, v0, :cond_1

    .line 401
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyAutoFit()V

    goto :goto_0

    :cond_1
    sget-object v2, Laz/namazov/carcontrol/ViewerActivity;->ROT_ORIENT:[I

    aget v2, v2, p1

    invoke-virtual {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->setRequestedOrientation(I)V

    :goto_0
    if-ne p1, v0, :cond_2

    .line 402
    const-string p1, "Ekran: Avto-s\u0131\u011f\u0131\u015f \u2014 ma\u015f\u0131na uy\u011fun \u00f6z\u00fc d\u00f6n\u00fcr"

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ekran: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Laz/namazov/carcontrol/ViewerActivity;->ROT_NAMES:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "  (uzun bas \u2014 siyah\u0131)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 403
    :goto_1
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private setStatus(Ljava/lang/String;Z)V
    .locals 1

    .line 1182
    new-instance v0, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p2, p1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda12;-><init>(Laz/namazov/carcontrol/ViewerActivity;ZLjava/lang/String;)V

    invoke-virtual {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setVideoMode(Z)V
    .locals 1

    .line 1265
    iput-boolean p1, p0, Laz/namazov/carcontrol/ViewerActivity;->videoMode:Z

    .line 1266
    new-instance v0, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda6;-><init>(Laz/namazov/carcontrol/ViewerActivity;Z)V

    invoke-virtual {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showDeviceList()V
    .locals 2

    .line 344
    new-instance v0, Landroid/content/Intent;

    const-class v1, Laz/namazov/carcontrol/DevicesActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x34000000

    .line 345
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 346
    invoke-virtual {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private sleep(J)V
    .locals 0

    .line 1228
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private span(Landroid/view/MotionEvent;I)F
    .locals 9

    .line 1016
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->focusX(Landroid/view/MotionEvent;I)F

    move-result v0

    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->focusY(Landroid/view/MotionEvent;I)F

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    .line 1018
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ge v3, v5, :cond_1

    if-ne v3, p2, :cond_0

    goto :goto_1

    .line 1020
    :cond_0
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    sub-float/2addr v5, v0

    float-to-double v5, v5

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    sub-float/2addr v7, v1

    float-to-double v7, v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    add-float/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr v2, p1

    int-to-float p1, v4

    div-float p1, v2, p1

    :goto_2
    return p1
.end method

.method private stopVideoRec(Z)V
    .locals 5

    const/4 v0, 0x0

    .line 536
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    .line 537
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda49;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 538
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vFile:Ljava/io/File;

    .line 539
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->vStarted:Z

    .line 540
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->closeMuxer()V

    if-eqz p1, :cond_0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 541
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_0

    .line 542
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0, v0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda50;-><init>(Laz/namazov/carcontrol/ViewerActivity;Ljava/io/File;)V

    const-string v0, "cc-vsave"

    invoke-direct {p1, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 543
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 544
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1
    :goto_0
    return-void
.end method

.method private toRatio(FFII)[F
    .locals 1

    .line 1093
    invoke-direct {p0, p1, p2, p3, p4}, Laz/namazov/carcontrol/ViewerActivity;->rawRatio(FFII)[F

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    const/4 p3, 0x0

    .line 1095
    aget p3, p1, p3

    const/4 p4, 0x0

    cmpg-float v0, p3, p4

    if-ltz v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p3, p3, v0

    if-gtz p3, :cond_2

    const/4 p3, 0x1

    aget p3, p1, p3

    cmpg-float p4, p3, p4

    if-ltz p4, :cond_2

    cmpl-float p3, p3, v0

    if-lez p3, :cond_1

    goto :goto_0

    :cond_1
    return-object p1

    :cond_2
    :goto_0
    return-object p2
.end method

.method private toggleKeyboard()V
    .locals 4

    .line 704
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 705
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 706
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 707
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 708
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->goImmersive()V

    goto :goto_0

    .line 710
    :cond_0
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->panelsShown:Z

    const/4 v3, 0x1

    if-nez v1, :cond_1

    invoke-direct {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->setPanels(Z)V

    .line 711
    :cond_1
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 712
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 713
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 714
    const-string v0, "\u018fvv\u0259lc\u0259 ma\u015f\u0131n ekran\u0131nda yaz\u0131 sah\u0259sin\u0259 toxunun"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private toggleRecord()V
    .locals 2

    .line 775
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    if-nez v0, :cond_0

    .line 776
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 777
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    .line 778
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateRecLabel()V

    .line 779
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    .line 780
    const-string v1, "Yaz\u0131l\u0131r: ma\u015f\u0131n\u0131n ekran\u0131nda \u0259m\u0259liyyat\u0131 edin, sonra \u00abDAYANDIR\u00bb bas\u0131n"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 783
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    .line 784
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateRecLabel()V

    .line 785
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "He\u00e7 n\u0259 yaz\u0131lmad\u0131"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    goto :goto_0

    .line 786
    :cond_1
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->saveMacroDialog()V

    :goto_0
    return-void
.end method

.method private toggleVideoRec()V
    .locals 7

    .line 506
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->stopVideoRec(Z)V

    return-void

    .line 507
    :cond_0
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoMode:Z

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 508
    const-string v0, "Video yazma yaln\u0131z video rejimind\u0259 i\u015fl\u0259yir"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 512
    :cond_1
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "CarControl"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 513
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 514
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "\'car-\'yyyyMMdd-HHmmss\'.mp4\'"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->vFile:Ljava/io/File;

    .line 515
    new-instance v0, Landroid/media/MediaMuxer;

    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->vFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vmuxer:Landroid/media/MediaMuxer;

    const/4 v0, -0x1

    .line 516
    iput v0, p0, Laz/namazov/carcontrol/ViewerActivity;->vtrack:I

    .line 517
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->vStarted:Z

    const-wide/16 v3, -0x1

    .line 518
    iput-wide v3, p0, Laz/namazov/carcontrol/ViewerActivity;->vStartUs:J

    .line 519
    iput-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    .line 520
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateRecVideoLabel()V

    .line 521
    const-string v0, "Video yaz\u0131l\u0131r\u2026"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 523
    iput-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    .line 524
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->closeMuxer()V

    .line 525
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Video yaz\u0131la bilm\u0259di: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private unzoom(FFLandroid/view/View;)[F
    .locals 2

    .line 1088
    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, v1

    sub-float/2addr p1, v0

    .line 1089
    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->tx:F

    sub-float/2addr p1, v1

    iget v1, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    sub-float/2addr p2, p3

    iget p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ty:F

    sub-float/2addr p2, p1

    div-float/2addr p2, v1

    add-float/2addr p3, p2

    const/4 p1, 0x2

    new-array p1, p1, [F

    const/4 p2, 0x0

    aput v0, p1, p2

    const/4 p2, 0x1

    aput p3, p1, p2

    return-object p1
.end method

.method private updatePanChip()V
    .locals 2

    .line 1079
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->panChip:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    if-eqz v1, :cond_0

    const-string v1, "\u270b G\u00f6r\u00fcnt\u00fc"

    goto :goto_0

    :cond_0
    const-string v1, "\ud83d\udc46 Ma\u015f\u0131n"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private updateRecLabel()V
    .locals 4

    .line 764
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 765
    :cond_0
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    const/16 v1, 0xe

    if-eqz v0, :cond_1

    .line 766
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u25a0 DAYANDIR ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Laz/namazov/carcontrol/ViewerActivity;->recordBuf:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 767
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    const v2, -0x3fc5d5

    invoke-direct {p0, v2, v1}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 769
    :cond_1
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    const-string v2, "\u25cf YAZ"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 770
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recBtn:Landroid/widget/TextView;

    const v2, -0xe3d7cd

    invoke-direct {p0, v2, v1}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method

.method private updateRecVideoLabel()V
    .locals 3

    .line 530
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recVideoBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 531
    :cond_0
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v1, :cond_1

    const-string v1, "\u25a0 DAYAN"

    goto :goto_0

    :cond_1
    const-string v1, "\u25cf V\u0130DEO"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recVideoBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v1, :cond_2

    const v1, -0x3fc5d5

    goto :goto_1

    :cond_2
    const v1, -0xd17901

    :goto_1
    const/16 v2, 0x8

    invoke-direct {p0, v1, v2}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private updateTaskLabel()V
    .locals 3

    const-string v0, "CarControl \u00b7 "

    .line 350
    :try_start_0
    new-instance v1, Landroid/app/ActivityManager$TaskDescription;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-static {p0, v0}, Laz/namazov/carcontrol/DeviceStore;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/app/ActivityManager$TaskDescription;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->setTaskDescription(Landroid/app/ActivityManager$TaskDescription;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method synthetic lambda$buildButtons$13$az-namazov-carcontrol-ViewerActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x4

    .line 494
    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->sendKey(I)V

    return-void
.end method

.method synthetic lambda$buildButtons$14$az-namazov-carcontrol-ViewerActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x3

    .line 495
    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->sendKey(I)V

    return-void
.end method

.method synthetic lambda$buildButtons$15$az-namazov-carcontrol-ViewerActivity()V
    .locals 1

    .line 0
    const/16 v0, 0xbb

    .line 496
    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->sendKey(I)V

    return-void
.end method

.method synthetic lambda$buildKeyboardRow$20$az-namazov-carcontrol-ViewerActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 687
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->sendTyped()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildKeyboardRow$21$az-namazov-carcontrol-ViewerActivity()V
    .locals 1

    .line 690
    const-string v0, "B\n"

    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildKeyboardRow$22$az-namazov-carcontrol-ViewerActivity()V
    .locals 1

    .line 691
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->sendTyped()V

    const-string v0, "E\n"

    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildKeyboardRow$23$az-namazov-carcontrol-ViewerActivity()V
    .locals 1

    .line 692
    const-string v0, "C\n"

    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->send(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMacroRow$24$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 0

    .line 726
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->toggleRecord()V

    return-void
.end method

.method synthetic lambda$buildTopBar$10$az-namazov-carcontrol-ViewerActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 441
    iget-boolean p2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    .line 442
    const-string p2, "viewer"

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Laz/namazov/carcontrol/ViewerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "fill"

    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 443
    iget-boolean p2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-eqz p2, :cond_0

    const-string p2, "\u26f6 Doldur"

    goto :goto_0

    :cond_0
    const-string p2, "\u25ad S\u0131\u011fd\u0131r"

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->imageView:Landroid/widget/ImageView;

    iget-boolean p2, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-eqz p2, :cond_1

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    goto :goto_1

    :cond_1
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 445
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->fitVideo()V

    .line 446
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->resetZoom()V

    return-void
.end method

.method synthetic lambda$buildTopBar$11$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 0

    .line 453
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->rotateNext()V

    return-void
.end method

.method synthetic lambda$buildTopBar$9$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 0

    .line 427
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->showDeviceList()V

    return-void
.end method

.method synthetic lambda$connectLoop$38$az-namazov-carcontrol-ViewerActivity(Ljava/net/Socket;Ljava/io/OutputStream;)V
    .locals 0

    .line 1210
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->sendLoop(Ljava/net/Socket;Ljava/io/OutputStream;)V

    return-void
.end method

.method synthetic lambda$handleRelease$34$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;FF)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 960
    iput-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->pendingTap:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3}, Laz/namazov/carcontrol/ViewerActivity;->sendTap(Landroid/view/View;FF)V

    return-void
.end method

.method synthetic lambda$handleTouch$33$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 1

    .line 882
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->moved:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->multi:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$macroMenu$29$az-namazov-carcontrol-ViewerActivity(Laz/namazov/carcontrol/MacroStore$Macro;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    if-nez p3, :cond_0

    .line 829
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->playMacro(Laz/namazov/carcontrol/MacroStore$Macro;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    if-ne p3, p2, :cond_1

    .line 830
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->renameMacroDialog(Laz/namazov/carcontrol/MacroStore$Macro;)V

    goto :goto_0

    .line 831
    :cond_1
    iget-object p2, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    iget-object p1, p1, Laz/namazov/carcontrol/MacroStore$Macro;->id:Ljava/lang/String;

    invoke-static {p0, p2, p1}, Laz/namazov/carcontrol/MacroStore;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    :goto_0
    return-void
.end method

.method synthetic lambda$muxFrame$17$az-namazov-carcontrol-ViewerActivity(Ljava/lang/String;)V
    .locals 2

    .line 594
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateRecVideoLabel()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Video yazma dayand\u0131: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onCreate$0$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 0
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-ne p5, p9, :cond_0

    return-void

    .line 206
    :cond_0
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->fitVideo()V

    .line 207
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyZoom()V

    return-void
.end method

.method synthetic lambda$onCreate$1$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 209
    invoke-direct {p0, p1, p2}, Laz/namazov/carcontrol/ViewerActivity;->handleTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$onCreate$2$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 3

    .line 234
    iget-boolean p1, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    .line 235
    const-string p1, "viewer"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Laz/namazov/carcontrol/ViewerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "panView"

    iget-boolean v2, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 236
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updatePanChip()V

    .line 237
    iget-boolean p1, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    if-eqz p1, :cond_0

    const-string p1, "1 barmaq: g\u00f6r\u00fcnt\u00fcn\u00fc s\u00fcr\u00fc\u015fd\u00fcr\u00fcr"

    goto :goto_0

    :cond_0
    const-string p1, "1 barmaq: ma\u015f\u0131nda s\u00fcr\u00fc\u015fd\u00fcr\u00fcr"

    :goto_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onCreate$3$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 0

    .line 240
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->resetZoom()V

    return-void
.end method

.method synthetic lambda$onCreate$4$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 0

    .line 260
    iget-boolean p1, p0, Laz/namazov/carcontrol/ViewerActivity;->panelsShown:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->setPanels(Z)V

    return-void
.end method

.method synthetic lambda$onCreate$5$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)V
    .locals 0

    .line 274
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->rotateNext()V

    return-void
.end method

.method synthetic lambda$onCreate$6$az-namazov-carcontrol-ViewerActivity(Landroid/view/View;)Z
    .locals 0

    .line 275
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->rotateMenu()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$playMacro$31$az-namazov-carcontrol-ViewerActivity()V
    .locals 2

    .line 0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 866
    invoke-direct {p0, v0, v1}, Laz/namazov/carcontrol/ViewerActivity;->setStatus(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$playMacro$32$az-namazov-carcontrol-ViewerActivity(Laz/namazov/carcontrol/MacroStore$Macro;)V
    .locals 5

    .line 860
    iget-object p1, p1, Laz/namazov/carcontrol/MacroStore$Macro;->steps:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laz/namazov/carcontrol/MacroStore$Step;

    .line 861
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 862
    :cond_0
    iget-wide v1, v0, Laz/namazov/carcontrol/MacroStore$Step;->delay:J

    const-wide/16 v3, 0x1770

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    .line 863
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 864
    :catch_0
    :cond_1
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->cmdQueue:Ljava/util/concurrent/BlockingQueue;

    iget-object v0, v0, Laz/namazov/carcontrol/MacroStore$Step;->cmd:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 866
    :cond_2
    :goto_1
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ui:Landroid/os/Handler;

    new-instance v0, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda18;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    const-wide/16 v1, 0x190

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$publishVideo$18$az-namazov-carcontrol-ViewerActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 625
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$refreshChips$12$az-namazov-carcontrol-ViewerActivity(Laz/namazov/carcontrol/DeviceStore$Device;Landroid/view/View;)V
    .locals 1

    .line 468
    iget-object p2, p1, Laz/namazov/carcontrol/DeviceStore$Device;->ip:Ljava/lang/String;

    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p1, p1, Laz/namazov/carcontrol/DeviceStore$Device;->ip:Ljava/lang/String;

    invoke-static {p0, p1}, Laz/namazov/carcontrol/DevicesActivity;->openViewer(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->finish()V

    :cond_0
    return-void
.end method

.method synthetic lambda$refreshMacros$25$az-namazov-carcontrol-ViewerActivity(Laz/namazov/carcontrol/MacroStore$Macro;Landroid/view/View;)V
    .locals 1

    .line 753
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->recording:Z

    if-eqz v0, :cond_0

    const-string p1, "\u018fvv\u0259lc\u0259 yaz\u0131n\u0131 bitirin"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 754
    invoke-virtual {p2, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->playMacro(Laz/namazov/carcontrol/MacroStore$Macro;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$refreshMacros$26$az-namazov-carcontrol-ViewerActivity(Laz/namazov/carcontrol/MacroStore$Macro;Landroid/view/View;)Z
    .locals 0

    .line 756
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->macroMenu(Laz/namazov/carcontrol/MacroStore$Macro;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$renameMacroDialog$30$az-namazov-carcontrol-ViewerActivity(Landroid/widget/EditText;Laz/namazov/carcontrol/MacroStore$Macro;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 850
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 851
    iget-object p4, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    iget-object p5, p2, Laz/namazov/carcontrol/MacroStore$Macro;->id:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p2, Laz/namazov/carcontrol/MacroStore$Macro;->name:Ljava/lang/String;

    :cond_0
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p4, p5, p1, p2}, Laz/namazov/carcontrol/MacroStore;->rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 852
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    return-void
.end method

.method synthetic lambda$rotateMenu$8$az-namazov-carcontrol-ViewerActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 392
    invoke-direct {p0, p2}, Laz/namazov/carcontrol/ViewerActivity;->setRotation(I)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$runJpeg$39$az-namazov-carcontrol-ViewerActivity(Landroid/graphics/Bitmap;Z)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    .line 1256
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 1257
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method synthetic lambda$runVideo$41$az-namazov-carcontrol-ViewerActivity([ZLandroid/media/MediaCodec;)V
    .locals 5

    .line 1298
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 1300
    :cond_0
    :goto_0
    aget-boolean v3, p1, v1

    if-eqz v3, :cond_1

    const-wide/32 v3, 0xc350

    .line 1302
    :try_start_0
    invoke-virtual {p2, v0, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    if-ltz v3, :cond_0

    const/4 v4, 0x1

    .line 1304
    invoke-virtual {p2, v3, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    if-nez v2, :cond_0

    const/4 v2, 0x0

    .line 1305
    invoke-direct {p0, v2, v1}, Laz/namazov/carcontrol/ViewerActivity;->setStatus(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v4

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method

.method synthetic lambda$saveImage$35$az-namazov-carcontrol-ViewerActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 1175
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$saveImage$36$az-namazov-carcontrol-ViewerActivity(Landroid/graphics/Bitmap;)V
    .locals 7

    .line 0
    const-string v0, "Saxlan\u0131ld\u0131: \u015e\u0259kill\u0259r/CarControl/"

    const-string v1, "Saxlan\u0131ld\u0131: "

    .line 1148
    :try_start_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "\'car-screen-\'yyyyMMdd-HHmmss\'.png\'"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 1149
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    const/16 v5, 0x64

    if-lt v3, v4, :cond_3

    .line 1150
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 1151
    const-string v3, "_display_name"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1152
    const-string v3, "mime_type"

    const-string v4, "image/png"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1153
    const-string v3, "relative_path"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/CarControl"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1154
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 1155
    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1157
    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1158
    :try_start_1
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v3, v5, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    .line 1159
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 1160
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_1

    .line 1157
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0

    .line 1156
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "MediaStore"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1162
    :cond_3
    new-instance v0, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p0, v3}, Laz/namazov/carcontrol/ViewerActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "CarControl"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1163
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1164
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1165
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1166
    :try_start_5
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, v2, v5, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1167
    :try_start_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 1168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_2

    :catchall_2
    move-exception v1

    .line 1165
    :try_start_7
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception v0

    .line 1171
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saxlan\u0131lmad\u0131: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1173
    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1175
    new-instance p1, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0, v0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda19;-><init>(Laz/namazov/carcontrol/ViewerActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$saveMacroDialog$27$az-namazov-carcontrol-ViewerActivity(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 811
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 812
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    const-string p1, "D\u00fcym\u0259"

    .line 813
    :cond_0
    new-instance p4, Laz/namazov/carcontrol/MacroStore$Macro;

    invoke-direct {p4}, Laz/namazov/carcontrol/MacroStore$Macro;-><init>()V

    .line 814
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p5

    iput-object p5, p4, Laz/namazov/carcontrol/MacroStore$Macro;->id:Ljava/lang/String;

    .line 815
    iput-object p1, p4, Laz/namazov/carcontrol/MacroStore$Macro;->name:Ljava/lang/String;

    .line 816
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p4, Laz/namazov/carcontrol/MacroStore$Macro;->emoji:Ljava/lang/String;

    .line 817
    iput-object p3, p4, Laz/namazov/carcontrol/MacroStore$Macro;->steps:Ljava/util/List;

    .line 818
    iget-object p2, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-static {p0, p2, p4}, Laz/namazov/carcontrol/MacroStore;->add(Landroid/content/Context;Ljava/lang/String;Laz/namazov/carcontrol/MacroStore$Macro;)V

    .line 819
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    .line 820
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Yadda saxlan\u0131ld\u0131: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$saveMacroDialog$28$az-namazov-carcontrol-ViewerActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 822
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    return-void
.end method

.method synthetic lambda$setPanels$7$az-namazov-carcontrol-ViewerActivity(Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 3

    .line 366
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 367
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 369
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    const/16 v2, 0x3c

    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 370
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 372
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 373
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method synthetic lambda$setStatus$37$az-namazov-carcontrol-ViewerActivity(ZLjava/lang/String;)V
    .locals 1

    .line 1183
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_1

    .line 1184
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$setVideoMode$40$az-namazov-carcontrol-ViewerActivity(Z)V
    .locals 4

    .line 1267
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setVisibility(I)V

    .line 1268
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->imageView:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz p1, :cond_2

    .line 1269
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->fitVideo()V

    :cond_2
    return-void
.end method

.method synthetic lambda$stopVideoRec$16$az-namazov-carcontrol-ViewerActivity(Ljava/io/File;)V
    .locals 0

    .line 542
    invoke-direct {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->publishVideo(Ljava/io/File;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 334
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->keyboardRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->toggleKeyboard()V

    return-void

    .line 335
    :cond_0
    iget v0, p0, Laz/namazov/carcontrol/ViewerActivity;->scale:F

    const v1, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->resetZoom()V

    return-void

    .line 336
    :cond_1
    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->panelsShown:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->setPanels(Z)V

    return-void

    .line 337
    :cond_2
    iput-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    .line 338
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->closeSocket()V

    .line 339
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->showDeviceList()V

    .line 340
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->finishAndRemoveTask()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 148
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 149
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Laz/namazov/carcontrol/ViewerActivity;->readIp(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    .line 150
    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 151
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->finish()V

    return-void

    .line 152
    :cond_0
    invoke-static {p0, p1}, Laz/namazov/carcontrol/DeviceStore;->touch(Landroid/content/Context;Ljava/lang/String;)V

    .line 154
    const-string p1, "viewer"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Laz/namazov/carcontrol/ViewerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 155
    const-string v1, "fill"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    .line 156
    const-string v1, "panView"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->panView:Z

    .line 157
    const-string v1, "rotMode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v1, 0x5

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotMode:I

    if-ne p1, v1, :cond_1

    .line 158
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->applyAutoFit()V

    goto :goto_0

    :cond_1
    sget-object v1, Laz/namazov/carcontrol/ViewerActivity;->ROT_ORIENT:[I

    aget p1, v1, p1

    invoke-virtual {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->setRequestedOrientation(I)V

    .line 160
    :goto_0
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x80

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 161
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_3

    .line 162
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 163
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v1, v3, :cond_2

    const/4 v1, 0x3

    goto :goto_1

    :cond_2
    move v1, v2

    .line 165
    :goto_1
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 166
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 168
    :cond_3
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v1, -0x1000000

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 169
    invoke-virtual {p0}, Laz/namazov/carcontrol/ViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 171
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    .line 172
    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 175
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    .line 176
    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 177
    new-instance p1, Landroid/widget/ImageView;

    invoke-direct {p1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->imageView:Landroid/widget/ImageView;

    .line 178
    iget-boolean v1, p0, Laz/namazov/carcontrol/ViewerActivity;->fill:Z

    if-eqz v1, :cond_4

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    goto :goto_2

    :cond_4
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_2
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 179
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->imageView:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance p1, Landroid/view/TextureView;

    invoke-direct {p1, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    const/16 v1, 0x8

    .line 182
    invoke-virtual {p1, v1}, Landroid/view/TextureView;->setVisibility(I)V

    .line 183
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    new-instance v3, Laz/namazov/carcontrol/ViewerActivity$1;

    invoke-direct {v3, p0}, Laz/namazov/carcontrol/ViewerActivity$1;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v3}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 191
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    .line 192
    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 193
    iget-object v5, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    iget-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->textureView:Landroid/view/TextureView;

    invoke-virtual {v5, v6, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    .line 196
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 198
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 199
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    const-string v5, "Qo\u015fulur\u2026"

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {p1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 201
    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 202
    iget-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    iget-object v7, p0, Laz/namazov/carcontrol/ViewerActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v6, v7, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v6, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda31;

    invoke-direct {v6, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda31;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v6}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 209
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v6, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda32;

    invoke-direct {v6, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda32;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v6}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 210
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->frame:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->buildTopBar()Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    .line 214
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x30

    .line 215
    iput v6, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 216
    iget-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v7, p0, Laz/namazov/carcontrol/ViewerActivity;->topPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    .line 220
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 221
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    const v6, -0xfeae4df

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 222
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->buildMacroRow()Landroid/view/View;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->buildKeyboardRow()Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->buildButtons()Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x50

    .line 226
    iput v4, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 227
    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->bottomPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    .line 231
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 232
    const-string p1, ""

    const v4, -0x33e3d7cd    # -4.0935628E7f

    invoke-direct {p0, p1, v4, v0}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Laz/namazov/carcontrol/ViewerActivity;->panChip:Landroid/widget/TextView;

    .line 233
    new-instance v7, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda33;

    invoke-direct {v7, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda33;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    invoke-direct {p0, p1, v4, v2}, Laz/namazov/carcontrol/ViewerActivity;->chip(Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomChip:Landroid/widget/TextView;

    .line 240
    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda34;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x6

    .line 242
    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 243
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->panChip:Landroid/widget/TextView;

    invoke-virtual {v2, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomChip:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 246
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v1, 0x800035

    .line 247
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0xa

    .line 248
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 249
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 250
    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v4, p0, Laz/namazov/carcontrol/ViewerActivity;->zoomBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updatePanChip()V

    .line 254
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    .line 255
    const-string v2, "\u2630"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    const v2, -0xd0906

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 257
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 258
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 259
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    const v4, -0x66e3d7cd

    const/16 v5, 0x16

    invoke-direct {p0, v4, v5}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    new-instance v6, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda35;

    invoke-direct {v6, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda35;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x2c

    invoke-direct {p0, v6}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v8

    invoke-direct {p1, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v7, 0x800033

    .line 262
    iput v7, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 263
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v8

    iput v8, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 264
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v8

    iput v8, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 265
    iget-object v8, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v9, p0, Laz/namazov/carcontrol/ViewerActivity;->handle:Landroid/widget/TextView;

    invoke-virtual {v8, v9, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    .line 269
    const-string v8, "\u27f3"

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 271
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 272
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 273
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-direct {p0, v4, v5}, Laz/namazov/carcontrol/ViewerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 274
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda36;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    new-instance v2, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda37;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 276
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v6}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v6}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v3

    invoke-direct {p1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 277
    iput v7, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v2, 0x3e

    .line 278
    invoke-direct {p0, v2}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v2

    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 279
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 280
    iget-object v1, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->rotBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    iget-object p1, p0, Laz/namazov/carcontrol/ViewerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Laz/namazov/carcontrol/ViewerActivity;->setContentView(Landroid/view/View;)V

    .line 283
    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->setPanels(Z)V

    .line 284
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->updateTaskLabel()V

    .line 285
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Laz/namazov/carcontrol/ViewerActivity$$ExternalSyntheticLambda38;-><init>(Laz/namazov/carcontrol/ViewerActivity;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cc-net-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 330
    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->running:Z

    iget-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->videoRec:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Laz/namazov/carcontrol/ViewerActivity;->stopVideoRec(Z)V

    :cond_0
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->closeSocket()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x1

    const/16 v1, 0x18

    if-ne p1, v1, :cond_0

    .line 630
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->sendKey(I)V

    return v0

    :cond_0
    const/16 v1, 0x19

    if-ne p1, v1, :cond_1

    .line 631
    invoke-direct {p0, v1}, Laz/namazov/carcontrol/ViewerActivity;->sendKey(I)V

    return v0

    .line 632
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x18

    if-eq p1, v0, :cond_1

    const/16 v0, 0x19

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 638
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 322
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 323
    invoke-static {p1}, Laz/namazov/carcontrol/ViewerActivity;->readIp(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 324
    iget-object v0, p0, Laz/namazov/carcontrol/ViewerActivity;->ip:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 325
    :cond_0
    invoke-static {p0, p1}, Laz/namazov/carcontrol/DevicesActivity;->openViewer(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 328
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshChips()V

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->refreshMacros()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 329
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Laz/namazov/carcontrol/ViewerActivity;->paused:Z

    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->closeSocket()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 290
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 291
    invoke-direct {p0}, Laz/namazov/carcontrol/ViewerActivity;->goImmersive()V

    :cond_0
    return-void
.end method
