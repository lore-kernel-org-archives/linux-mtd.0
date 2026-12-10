Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5980F606A327
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOWmRKmj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBRbMDUy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qdpfnad78R1A22VEXWFxvdMu3nRGHuWWbKYGnAVvCqo=; b=hOWmRKmjkrITTfaU5FSYOPejvE
	zSkgkSY3yRw2dgoimkQz4OlC6DZFL0cTJL2O7ji/rvmXgv9nNP8bRUY4Y4563AsBUF3Cu/3MtS0T1
	O3Ogjiagp/13xsTHMd9hH62zaeM5IHd21qaNHVTgWYHJ2kkRS4Ov9kNyS2rOZWQPQwdiw0o49Mk7V
	dpTLIkqOy6LyopQ8fldRR2YKqm5FzaHHuVURNbAepKRBmW62MZyLhe/9PI5S07DkMuSJWz2sKiflR
	ELt18CKUj8/ecuMtZ7Y6KQMtgz0fjwK0m/gR9Z25pkud37MuWOpnuDvSQfVhzilP7X6HwgdQEerh/
	aahafzxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX4-0000000Eaa0-02Sz;
	Thu, 10 Dec 2026 10:37:50 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX0-0000000EaXM-30QX
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:48 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-86103aaac12so497129a34.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899066; x=1797503866; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJKDpTxZlw+ONRPGH+K3vy99wuYQdZ5E+yWzE9Jj2OM=;
        b=iBRbMDUyFea7n0COgArvmDXQAnTfH70dmBjS1MCdFb2x0Zfhy9cw5zwHMcD9itgZhI
         SBy9uOmpLZKcZMIZjk+ya4RMKOSUdHuBPif0s12jbe1x6mEVbURWbRXyLOM/AXRJVS3d
         05GHCDMU/ETVRdvIO7lWsrL4+p0iOblE0YxKJqzVBsyEal4FQ3Z34AE1NCmq28u2YrHh
         N+4wsO/rgn448NFmZcUTj2olpK44pREDFT9gDoqwzmXOlfei54+xLa74fW2vp1SbcCu7
         tfWSb9VlqijzsiCqKD1xlFafHgUmHWxYBPmdCYEa04Y7MV1SBb/ts5hES407LJsCM64i
         9sOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899066; x=1797503866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJKDpTxZlw+ONRPGH+K3vy99wuYQdZ5E+yWzE9Jj2OM=;
        b=FP4QNf9BbxZR7tuK4WeisIBAjMlTEAHcX9higcXcQX8Rbc2htgktFkgn+3hp+ysUzJ
         qOv7syOyP/Cfo0sKqFqNKyRw44GEfm9aSlAauF8R2Vkf8eNw0rrNEG8mBJrtzNZ4IW20
         IKJQI44TWETMMg2E343iTTVi34mkzfWIMq+gO5WJOhhFCE26AiU7nns/D7hDzl/1dkhO
         86YVxKIDO2IiZOSkiCel+xT4+oY1IZblzDJsbvMDyqVkciyCf8sdXm3cXPYk7VWess2V
         4wcPbsbqMozxxdCHL6p7iwilm0KZ6jPkKuqw3U1icfQd+66zhjl/PZ5bhYKUP0jHTa8m
         PBBg==
X-Forwarded-Encrypted: i=1; AL+hErEeMCuVmQQzzzSgXFoZpXuwRrssc7Fv5ohFUG+awcOaEiiIIoedHXpHhgJqvDKF4zkIuRXMgvGhp4w=@lists.infradead.org
X-Gm-Message-State: APuU4Z+28WlkZBxlBUkgmtjyLsakYwXwCa4h0lC8Dr241hdmdaQtnc3t
	Mj+ETWvqZQhG0QwGbS8Y+sxAxknkDzQzWchmCUD43jB7yaC/Sg3sYxeb
X-Gm-Gg: AZFdTZdeYRs9khkmcPuhGJcX6xgVdVAWHyqXP1sZyinOyZIQQBaSBzLKrPD3qCAk2XV
	BlJDa/OtyV3HIl2DETSClIKrubmwaR9+cyXPcn+ceVdxMNN1HwViJwga3xIpP3G35LNYjvbdG84
	sawxLsh1/z3jRlPFDP9tFlaSvXoIloSGl3kEMxBe8E2xZ5U2TqAtKi4MGNIGUBykKMkcp2whrLB
	PTaDsqPkhKRXNU8k2ocQq86v4gNFWjc+UzT3laNpuoUofGU4IF4oH1HDWvXS7a1fxftnpVE8G2d
	zvEj8tcfijf8BzlPGQ0BFF2jfT7rHxu2gemjTSiY4jg9lX7k6aMTRBYhDWGb1dF+aoov37i9UrT
	/Cbl2fmusGtCjk73VwUg13SQqqeoydYOYrO0pFTMqIVtmOnWrhfoTKn7TVyETapLGDGgufAKgof
	3CVeRsp5/i4QhRVu7rWbO0LfwvFCfCHotD77DUIqdgbeHrqfST5/qw4ROG68QHm7TyRtmaB5D1B
	r/HkdRApM7aXCpi42J3cQD+POacR1me24Tr2q0fAW/uctHUvTnF8F5Hb70FpsUWLeZNNWXWKOli
	FJjo0486ZGfumXBaBHOPrKbGVa6aotB1OUauXAae2FthqQ7n5etrkVgwdhsyPq7MSFi3TjT80Tv
	ZqKNhNhPABXzwSje3o7HwNrYS2Xp5BbQoneiRGc8Wtom+0VqeI17N0Kr0gGxWLvfaSc47M0zfga
	sD6W+xYBqHm1XlH3D1jaTQlPgFAuiW8ADzqNG0dZtMryJfAmfLSWgBhLaZMn+P38Frc+FcjrYs7
	O2yh15MKMhF+EOj+z4eqEeg
X-Received: by 2002:a05:6830:6768:b0:861:5b28:236 with SMTP id 46e09a7af769-8644c0e75bemr1462484a34.21.1796899065716;
        Thu, 10 Dec 2026 02:37:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:37 -0700
Subject: [PATCH v5 3/7] nvmem: reference cell entries independently of
 their provider list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-3-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023747_048359_D58F3AF1 
X-CRM114-Status: GOOD (  13.72  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cell handles currently borrow entries from the provider list. Give each
list entry a reference and acquire another during lookup, before releasing
nvmem_mutex. Return that reference when the consumer releases its handle
or handle allocation fails.

This separates cell metadata lifetime from list membership, so a cell can
be unpublished while existing consumers retain its description.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/nvmem/core.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index df1dbfc6d08c..a6fcb83cb7a8 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -29,6 +29,7 @@
 #define FLAG_COMPAT		BIT(0)
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
+	struct kref		refcnt;
 	const char		*name;
 	int			offset;
 	size_t			raw_len;
@@ -577,22 +578,30 @@ static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
 
 #endif /* CONFIG_NVMEM_SYSFS */
 
-static void nvmem_cell_entry_drop(struct nvmem_cell_entry *cell)
+static void nvmem_cell_entry_release(struct kref *ref)
 {
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
-	scoped_guard(mutex, &nvmem_mutex)
-		list_del(&cell->node);
+	struct nvmem_cell_entry *cell = container_of(ref, struct nvmem_cell_entry, refcnt);
+
 	of_node_put(cell->np);
 	kfree_const(cell->name);
 	kfree(cell);
 }
 
+static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
+{
+	kref_put(&cell->refcnt, nvmem_cell_entry_release);
+}
+
 static void nvmem_device_remove_all_cells(const struct nvmem_device *nvmem)
 {
 	struct nvmem_cell_entry *cell, *p;
 
-	list_for_each_entry_safe(cell, p, &nvmem->cells, node)
-		nvmem_cell_entry_drop(cell);
+	list_for_each_entry_safe(cell, p, &nvmem->cells, node) {
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
+		scoped_guard(mutex, &nvmem_mutex)
+			list_del(&cell->node);
+		nvmem_cell_entry_put(cell);
+	}
 }
 
 static void nvmem_release(struct device *dev)
@@ -619,6 +628,7 @@ static int nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 	scoped_guard(mutex, &nvmem_mutex) {
 		if (!rcu_access_pointer(cell->nvmem->ops))
 			return -ENODEV;
+		kref_init(&cell->refcnt);
 		list_add_tail(&cell->node, &cell->nvmem->cells);
 	}
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
@@ -786,6 +796,7 @@ nvmem_find_cell_entry_by_name(struct nvmem_device *nvmem, const char *cell_id)
 	list_for_each_entry(iter, &nvmem->cells, node) {
 		if (strcmp(cell_id, iter->name) == 0) {
 			cell = iter;
+			kref_get(&cell->refcnt);
 			break;
 		}
 	}
@@ -1437,8 +1448,10 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
 				cell = ERR_PTR(-ENOENT);
 			} else {
 				cell = nvmem_create_cell(cell_entry, con_id, 0);
-				if (IS_ERR(cell))
+				if (IS_ERR(cell)) {
+					nvmem_cell_entry_put(cell_entry);
 					nvmem_device_put(nvmem);
+				}
 			}
 			break;
 		}
@@ -1462,8 +1475,10 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 	guard(mutex)(&nvmem_mutex);
 
 	list_for_each_entry(cell, &nvmem->cells, node) {
-		if (np == cell->np)
+		if (np == cell->np) {
+			kref_get(&cell->refcnt);
 			return cell;
+		}
 	}
 
 	return NULL;
@@ -1562,6 +1577,7 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
 		nvmem_layout_module_put(nvmem);
+		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
 
@@ -1675,6 +1691,7 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 	if (cell->id)
 		kfree_const(cell->id);
 
+	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
 	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
