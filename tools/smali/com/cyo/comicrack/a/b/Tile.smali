.class final Lcom/cyo/comicrack/a/b/Tile;
.super Ljava/lang/Object;


# direct methods
.method public static create(Landroid/graphics/Bitmap;IIII)Lcom/cyo/comicrack/a/b/u;
    .locals 10

    if-lez p1, :x_at_edge
    add-int/lit8 v0, p1, -0x1
    goto :x_start_ready

    :x_at_edge
    move v0, p1

    :x_start_ready
    if-lez p2, :y_at_edge
    add-int/lit8 v1, p2, -0x1
    goto :y_start_ready

    :y_at_edge
    move v1, p2

    :y_start_ready
    add-int v2, p1, p3
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    if-lt v2, v3, :x_end_ready
    goto :x_end_done

    :x_end_ready
    add-int/lit8 v2, v2, 0x1

    :x_end_done
    add-int v3, p2, p4
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    if-lt v3, v4, :y_end_ready
    goto :y_end_done

    :y_end_ready
    add-int/lit8 v3, v3, 0x1

    :y_end_done
    sub-int v4, v2, v0
    sub-int v5, v3, v1
    invoke-static {p0, v0, v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object v6

    sub-int v7, p1, v0
    sub-int v8, p2, v1
    add-int v9, v7, p3
    add-int v4, v8, p4
    new-instance v5, Landroid/graphics/Rect;
    invoke-direct {v5, v7, v8, v9, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    add-int v7, p1, p3
    add-int v8, p2, p4
    new-instance v9, Landroid/graphics/Rect;
    invoke-direct {v9, p1, p2, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Lcom/cyo/comicrack/a/b/u;
    invoke-direct {v7, v6, v9}, Lcom/cyo/comicrack/a/b/u;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V
    iput-object v5, v7, Lcom/cyo/comicrack/a/b/u;->b:Landroid/graphics/Rect;
    return-object v7
.end method
