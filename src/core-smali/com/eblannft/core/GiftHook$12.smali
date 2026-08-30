.class Lcom/eblannft/core/GiftHook$12;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->tabCallback()Ljava/lang/Object;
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

    .line 761
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$12;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    const-string p1, "mode -> "

    .line 764
    :try_start_2
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "run"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5f

    if-eqz p3, :cond_5f

    array-length p2, p3

    const/4 v0, 0x1

    if-ne p2, v0, :cond_5f

    const/4 p2, 0x0

    aget-object p3, p3, p2

    instance-of v1, p3, Ljava/lang/Number;

    if-eqz v1, :cond_5f

    .line 765
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$12;->this$0:Lcom/eblannft/core/GiftHook;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    if-nez p3, :cond_26

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    invoke-static {v1, v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fputpickerVisualMode(Lcom/eblannft/core/GiftHook;Z)V

    .line 766
    iget-object p2, p0, Lcom/eblannft/core/GiftHook$12;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p2}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetpickerVisualMode(Lcom/eblannft/core/GiftHook;)Z

    move-result p3

    if-eqz p3, :cond_35

    const-string p3, "eblanNFT"

    goto :goto_37

    :cond_35
    const-string p3, "orig"

    :goto_37
    invoke-virtual {p1, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    .line 767
    iget-object p1, p0, Lcom/eblannft/core/GiftHook$12;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fget_pickerAdapter(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/eblannft/core/GiftHook;->-$$Nest$mrebuildPicker(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)V
    :try_end_46
    .catchall {:try_start_2 .. :try_end_46} :catchall_47

    goto :goto_5f

    :catchall_47
    move-exception p1

    .line 769
    iget-object p2, p0, Lcom/eblannft/core/GiftHook$12;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "tabcb: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_5f
    :goto_5f
    const/4 p1, 0x0

    return-object p1
.end method
