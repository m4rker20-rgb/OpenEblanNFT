.class Lcom/eblannft/core/GiftHook$11;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->showPickerWarning()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;)V
    .registers 2

    .line 701
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$11;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    const/4 v0, 0x0

    .line 706
    :try_start_1
    const-string v1, "org.telegram.ui.LaunchActivity"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 707
    const-string v2, "instance"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    goto :goto_16

    :catchall_14
    nop

    :cond_15
    move-object v1, v0

    :goto_16
    if-nez v1, :cond_1a

    goto/16 :goto_da

    .line 710
    :cond_1a
    :try_start_1a
    const-string v2, "org.telegram.ui.ActionBar.AlertDialog$Builder"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-nez v2, :cond_24

    goto/16 :goto_da

    .line 714
    :cond_24
    invoke-virtual {v2}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2b
    const/4 v7, 0x1

    if-ge v6, v4, :cond_4f

    aget-object v8, v3, v6

    .line 715
    invoke-virtual {v8}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 716
    array-length v10, v9

    if-lt v10, v7, :cond_4c

    aget-object v10, v9, v5

    invoke-virtual {v10, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4c

    .line 717
    array-length v9, v9

    new-array v9, v9, [Ljava/lang/Object;

    .line 718
    aput-object v1, v9, v5
    :try_end_44
    .catchall {:try_start_1a .. :try_end_44} :catchall_c2

    .line 719
    :try_start_44
    invoke-virtual {v8, v7}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    invoke-virtual {v8, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4b
    .catchall {:try_start_44 .. :try_end_4b} :catchall_4c

    goto :goto_50

    :catchall_4c
    :cond_4c
    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    :cond_4f
    move-object v1, v0

    :goto_50
    if-nez v1, :cond_54

    goto/16 :goto_da

    .line 723
    :cond_54
    :try_start_54
    const-string v3, "setTitle"

    new-array v4, v7, [Ljava/lang/Class;

    const-class v6, Ljava/lang/CharSequence;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    const-string v6, "\u041a\u0430\u043a \u0441\u043f\u0438\u0441\u044b\u0432\u0430\u044e\u0442\u0441\u044f \u0437\u0432\u0451\u0437\u0434\u044b \u2b50"

    aput-object v6, v4, v5

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_69
    .catchall {:try_start_54 .. :try_end_69} :catchall_69

    .line 729
    :catchall_69
    :try_start_69
    const-string v3, "setMessage"

    new-array v4, v7, [Ljava/lang/Class;

    const-class v6, Ljava/lang/CharSequence;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    const-string v6, "\u0417\u0432\u0451\u0437\u0434\u044b \u0441\u043f\u0438\u0448\u0443\u0442\u0441\u044f \u0422\u041e\u041b\u042c\u041a\u041e \u0435\u0441\u043b\u0438:\n\n\u2022 \u043f\u043e\u043a\u0443\u043f\u0430\u0435\u0448\u044c \u043e\u0431\u044b\u0447\u043d\u044b\u0439 \u043f\u043e\u0434\u0430\u0440\u043e\u043a \u0441\u0430\u043c\u043e\u043c\u0443 \u0441\u0435\u0431\u0435 \u0437\u0430 \u0437\u0432\u0451\u0437\u0434\u044b, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0443 \u0442\u0435\u0431\u044f \u0435\u0441\u0442\u044c;\n\u2022 \u043f\u043e\u043a\u0443\u043f\u0430\u0435\u0448\u044c \u0447\u0435\u0440\u0435\u0437 \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u00bb.\n\n\u0410 \u0435\u0441\u043b\u0438 \u043f\u043e\u043a\u0443\u043f\u0430\u0435\u0448\u044c \u0438\u043b\u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0448\u044c \u0447\u0435\u0440\u0435\u0437 \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00abeblanNFT\u00bb \u0434\u0440\u0443\u0433\u0438\u043c \u043b\u044e\u0434\u044f\u043c \u0438\u043b\u0438 \u043a\u0430\u043d\u0430\u043b\u0430\u043c \u2014 \u041d\u0418\u0427\u0415\u0413\u041e \u043d\u0435 \u0441\u043f\u0438\u0448\u0435\u0442\u0441\u044f. \u0412\u0441\u0451 \u0432\u0438\u0437\u0443\u0430\u043b\u044c\u043d\u043e \u0438 \u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u043e."

    aput-object v6, v4, v5

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7e
    .catchall {:try_start_69 .. :try_end_7e} :catchall_7e

    .line 731
    :catchall_7e
    :try_start_7e
    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    const/4 v6, 0x0

    :goto_84
    if-ge v6, v4, :cond_b4

    aget-object v8, v3, v6

    .line 732
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "setPositiveButton"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b1

    invoke-static {v8}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v9

    const/4 v10, 0x2

    if-ne v9, v10, :cond_b1

    .line 733
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    aget-object v9, v9, v5

    const-class v11, Ljava/lang/CharSequence;
    :try_end_a3
    .catchall {:try_start_7e .. :try_end_a3} :catchall_c2

    if-ne v9, v11, :cond_b1

    .line 734
    :try_start_a5
    new-array v3, v10, [Ljava/lang/Object;

    const-string v4, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    aput-object v4, v3, v5

    aput-object v0, v3, v7

    invoke-virtual {v8, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b0
    .catchall {:try_start_a5 .. :try_end_b0} :catchall_b4

    goto :goto_b4

    :cond_b1
    add-int/lit8 v6, v6, 0x1

    goto :goto_84

    .line 738
    :catchall_b4
    :cond_b4
    :goto_b4
    :try_start_b4
    const-string v0, "show"

    new-array v3, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c1
    .catchall {:try_start_b4 .. :try_end_c1} :catchall_c2

    goto :goto_da

    :catchall_c2
    move-exception v0

    .line 739
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$11;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "pickerWarn: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :goto_da
    return-void
.end method
