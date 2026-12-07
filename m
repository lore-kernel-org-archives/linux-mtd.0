Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B870606A693
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p9a5ZHUv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=po283o6D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7o29SuCpdQWH2lVI34uOQVilI7NOXpKo3pkvjOysQvg=; b=p9a5ZHUvNglpcHbyp8T6dXzoPO
	aefEi5rgJPtd7VZYN2pAfGOhtUpSaMQpdTy1RLGPimBV8FY5wdKuH/GNPTHhEptZWCNLjUz9TYELT
	St63/RVdYTZQpR7S17qDr5BXl0RKxIfaVIkrulGb21Itf83WdohNa01H2j+0yVIMJv0XhxtLgJfYg
	4GehEtCXguH3vWouZPMlbKPp9nL6E04aG4r1Eq+Xqo9CagcuklP2Cc9ubstvy7UqgjE78zpouQWZw
	Xmvw8s+wt08v12PDZj7UCSzTeEP4Xxj1DfQtS9GsRt2bNIdxUmdy9jBfVdGFU4iwf86DYRvbWw+Cd
	xeIRIL8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagva-00000007bU6-2tQo;
	Mon, 07 Dec 2026 22:11:22 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvY-00000007bQu-18OB
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:21 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-84a248254f4so2277686a34.0
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681479; x=1797286279; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzWY3k1LRRhzhhOqX+rwlzwsc5np3vdbxN9aNloo6p0=;
        b=po283o6Dn7IzbbzOolqQt6cyBaR11A7hJoAdttZIgOpP7GuwvB/Y+CLmCg902s/lXR
         MOAprns2CrQ0GSTkJNNtpRp1f7dyba1YgUiU8WU6IMKtHMLgt5zvxK1Da9Dz/WZmJtyK
         UOVpz46FMegGL63WiTA/EQuyUB2H4S5C5FUTecyBtkdu0wsOkucIDG2KXZEavlC2p84R
         gGpk9Enk4815uKaCs6jvprIqTsWtY3IV8Rb6kQLiDUk/zM8T1/HuW3/Jny3ZxccNmC/O
         RNV2IKytCuJq1IuUMqiFfQ/l0ZKyvYVNJXp8SK4TSF+Bf0lBl/iA0y9qtfJQyKNmbtK9
         /BeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681479; x=1797286279;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XzWY3k1LRRhzhhOqX+rwlzwsc5np3vdbxN9aNloo6p0=;
        b=Mko8Str6nXkflZ/rwH9x8iR73A3i+T4ZwVKwv3iseFsm38hmqa5dv5HSklIjsaMX12
         5K6fKNai1AU+D8RNQeztgsN067tgdPXT4AKaxZIhLH2a6Q3+lcWksBsKumrD5kp+k2Mv
         Rdu0iKdMo6N8XmGMLCbR+ASWfcPC2DyIXDVe6NWDlqxUTfzhClwtevgpy5K0j5ozJFo9
         FClsX1m6P/O+lvGpVVnPJLxdcDK6RbaFELNBiHr8k4haFD6H+rpzNLNwvMxsbphy5PxU
         +VSsMszQLbyQ0Le3C6Tw99Fwce8HbwO3x92eDfcL00q+ROfjtcAxJPZJQ4TD8Bp1dtOV
         9xUg==
X-Forwarded-Encrypted: i=1; AL+hErHV5b3IKOZaOvD08yBPlFMr8jtDbFwKyf1WbrPdBu9LVpdivNghyXjbc3cCa+mGnlFDh0lpeXCqJvg=@lists.infradead.org
X-Gm-Message-State: APuU4Z+1/A2MRa/CGErcIFwyvibuFz0Z+pYPtGAPZPgUxheLtEPsHkJv
	bTyjl3flBhzdSyZy426bXdyFSgHX2r9c9Xiwd+MJ8WwA9cHtc+pvOZvR
X-Gm-Gg: AZFdTZflfxOgXy65NZDybWtokwbe8jb6kAaiUm2WxmheRQ9ZNZsm1WYpVuQEaTtbgLz
	bPdZ7noW1q0NeqMgxZXS63NoI6l3PrbZIy1Y3bFW90PZuTSfO8TdjfuTEdW7maxBOdmtKFd01m8
	nt7c4mId7n4Dz4OVmRd+65wbqWq30JXde75EJUYDr1aqXQbTC7EOh5RHicmq8w4eEe5tkc6k+SG
	tEWCEqoGJqUw2qSrWpdkoj1dqY28OXecgINK+O/UUREasLRRXuBrWCaw4BgOuY6SE5pJqX09WjQ
	LNa49upls3s5P7Pbc54dXcard/xj/PcQ7yaDCfizrjbOAuEqXsLJLi87ShfKYHPQC0I33o5AdqO
	iIh+dIBJERexsVzQmYiX0C07wpHgsQdpgfajQc2HuqVWgH2GgNKBp3V849uaRcCFYfAaZXduAWd
	+iPhZhl2+rtf27j5Rz2BcIzRa9vJWMPOVNHsb7FIeP2g0e/4pO0IQIEiyXhSKYnwTKMfmTXfNJD
	obfUcRMvrJxwGSe9MJ1kuo6WKRwRLAPkvMT4VUbQA+nvsPsAHs+u8zl+zbw+eEjKfxolze/TV1o
	Bwnh+TnkB4t4+Xn6hDPTTZmLj9x6Jmi9CRwRF+kxPesK6A8FM0sUybKVlkHkWuBRGFmCH9BMj9N
	Kq34XUVofrohzouq7YFqQOedaEXLZu8m6YBzH7R1kBC0h9OAb8HG/kl8tceCK5ehrfUyzd2HAT9
	iMAiQpjXLLrGpYy4/994Ln82QZRnTWEAKIedVedszq8F1Afpk/NDXGUHE=
X-Received: by 2002:a05:6830:348a:b0:862:c685:84bf with SMTP id 46e09a7af769-863f892762amr9855449a34.4.1796681479063;
        Mon, 07 Dec 2026 14:11:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:06 -0700
Subject: [PATCH v4 6/7] nvmem: disconnect cells before removing their
 layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-6-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_141120_360769_591F48D3 
X-CRM114-Status: GOOD (  21.80  )
X-Spam-Score: -1.9 (-)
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

A layout can be unbound while consumers retain its cells. Keeping its
module loaded does not retain the binding or its private data. A probe
that fails after registering its first cells also leaves those cells
behind, while a sysfs failure can remove the provider's own cells.

Remove the layout's cells from lookup, mark them disconnected, and drain
their callbacks and sysfs reads before releasing them. Use the same
cleanup on probe failure. Existing handles then return -ENODEV and a
later probe can register fresh cells. There is no longer a need to look
up the layout module again when releasing a cell.

Publish the provider's files before binding the layout and publish any
later provider cells when they are added. Removing a layout file leaves
the provider's files and their open handles in place, without allocating
anything on the unbind path.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: <stable+noautosel@kernel.org> # needs preceding cell-lifetime and sysfs patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c      | 140 +++++++++++++++++++++++++---------------------
 drivers/nvmem/internals.h |   2 +-
 drivers/nvmem/layouts.c   |   5 +-
 3 files changed, 79 insertions(+), 68 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 6fc1c7fd3394..949fe0eb026e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -30,6 +30,7 @@
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	struct kref		refcnt;
+	bool			disconnected;
 	struct nvmem_layout	*layout;
 	const char		*name;
 	int			offset;
@@ -498,6 +499,12 @@ static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
 	if (attr->attr.name)
 		return 0;
 
+	if (!nvmem->cells_dir) {
+		nvmem->cells_dir = kobject_create_and_add("cells", &nvmem->dev.kobj);
+		if (!nvmem->cells_dir)
+			return -ENOMEM;
+	}
+
 	sysfs_bin_attr_init(attr);
 	attr->attr.name = kasprintf(GFP_KERNEL, "%s@%x,%x", cell->name,
 				    cell->offset, cell->bit_offset);
@@ -518,7 +525,16 @@ static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
 	return ret;
 }
 
-static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
+static int nvmem_sysfs_add_provider_cell(struct nvmem_cell_entry *cell)
+{
+	if (cell->layout || !cell->nvmem->cell_sysfs_ready)
+		return 0;
+
+	return nvmem_sysfs_add_cell(cell);
+}
+
+static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem,
+				      struct nvmem_layout *layout)
 {
 	struct nvmem_cell_entry *cell;
 	int ret;
@@ -526,22 +542,19 @@ static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
 	guard(mutex)(&nvmem_mutex);
 	if (!rcu_access_pointer(nvmem->ops))
 		return -ENODEV;
-	if (nvmem->sysfs_cells_populated || list_empty(&nvmem->cells))
-		return 0;
-
-	if (!nvmem->cells_dir) {
-		nvmem->cells_dir = kobject_create_and_add("cells", &nvmem->dev.kobj);
-		if (!nvmem->cells_dir)
-			return -ENOMEM;
-	}
 
 	list_for_each_entry(cell, &nvmem->cells, node) {
+		if (cell->layout != layout)
+			continue;
+
 		ret = nvmem_sysfs_add_cell(cell);
 		if (ret)
 			return ret;
 	}
 
-	nvmem->sysfs_cells_populated = true;
+	if (!layout)
+		nvmem->cell_sysfs_ready = true;
+
 	return 0;
 }
 
@@ -576,6 +589,11 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
 {
 }
 
+static int nvmem_sysfs_add_provider_cell(struct nvmem_cell_entry *cell)
+{
+	return 0;
+}
+
 static void nvmem_sysfs_remove_cell(struct nvmem_cell_entry *cell)
 {
 }
@@ -600,15 +618,11 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
 	kref_put(&cell->refcnt, nvmem_cell_entry_release);
 }
 
-static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
+static void nvmem_remove_cell_list(struct list_head *cells)
 {
 	struct nvmem_cell_entry *cell, *p;
-	LIST_HEAD(cells);
 
-	scoped_guard(mutex, &nvmem_mutex)
-		list_splice_init(&nvmem->cells, &cells);
-
-	list_for_each_entry_safe(cell, p, &cells, node) {
+	list_for_each_entry_safe(cell, p, cells, node) {
 		nvmem_sysfs_remove_cell(cell);
 		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
 		list_del(&cell->node);
@@ -619,8 +633,11 @@ static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
 static void nvmem_release(struct device *dev)
 {
 	struct nvmem_device *nvmem = to_nvmem_device(dev);
+	LIST_HEAD(cells);
 
-	nvmem_device_remove_all_cells(nvmem);
+	scoped_guard(mutex, &nvmem_mutex)
+		list_splice_init(&nvmem->cells, &cells);
+	nvmem_remove_cell_list(&cells);
 	ida_free(&nvmem_ida, nvmem->id);
 	of_node_put(nvmem->dev.of_node);
 	cleanup_srcu_struct(&nvmem->srcu);
@@ -637,10 +654,17 @@ static const struct bus_type nvmem_bus_type = {
 
 static int nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 {
+	int ret;
+
 	scoped_guard(mutex, &nvmem_mutex) {
 		if (!rcu_access_pointer(cell->nvmem->ops))
 			return -ENODEV;
+
 		kref_init(&cell->refcnt);
+		ret = nvmem_sysfs_add_provider_cell(cell);
+		if (ret)
+			return ret;
+
 		list_add_tail(&cell->node, &cell->nvmem->cells);
 	}
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
@@ -652,6 +676,7 @@ static int nvmem_cell_info_to_nvmem_cell_entry_nodup(struct nvmem_device *nvmem,
 						     struct nvmem_cell_entry *cell)
 {
 	cell->nvmem = nvmem;
+	cell->disconnected = false;
 	cell->offset = info->offset;
 	cell->raw_len = info->raw_len ?: info->bytes;
 	cell->bytes = info->bytes;
@@ -978,24 +1003,37 @@ int nvmem_layout_register(struct nvmem_layout *layout)
 			return -ENODEV;
 		ret = layout->add_cells(layout);
 	}
-	if (ret)
-		return ret;
-
 #ifdef CONFIG_NVMEM_SYSFS
-	ret = nvmem_populate_sysfs_cells(layout->nvmem);
-	if (ret) {
-		nvmem_device_remove_all_cells(layout->nvmem);
-		return ret;
-	}
+	if (!ret)
+		ret = nvmem_populate_sysfs_cells(layout->nvmem, layout);
 #endif
-
-	return 0;
+	if (ret)
+		nvmem_layout_unregister(layout);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(nvmem_layout_register);
 
 void nvmem_layout_unregister(struct nvmem_layout *layout)
 {
-	/* Keep the API even with an empty stub in case we need it later */
+	struct nvmem_device *nvmem = layout->nvmem;
+	struct nvmem_cell_entry *cell, *next;
+	LIST_HEAD(cells);
+
+	scoped_guard(mutex, &nvmem_mutex) {
+		list_for_each_entry_safe(cell, next, &nvmem->cells, node) {
+			if (cell->layout != layout)
+				continue;
+			WRITE_ONCE(cell->disconnected, true);
+			list_move_tail(&cell->node, &cells);
+		}
+	}
+
+	if (list_empty(&cells))
+		return;
+
+	/* Old cell handles retain data, never a departing layout's callbacks. */
+	synchronize_srcu(&nvmem->srcu);
+	nvmem_remove_cell_list(&cells);
 }
 EXPORT_SYMBOL_GPL(nvmem_layout_unregister);
 
@@ -1158,6 +1196,12 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	if (rval)
 		goto err_remove_compat;
 
+#ifdef CONFIG_NVMEM_SYSFS
+	rval = nvmem_populate_sysfs_cells(nvmem, NULL);
+	if (rval)
+		goto err_unregister;
+#endif
+
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
 		goto err_unregister;
@@ -1166,12 +1210,6 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	if (nvmem->wp_gpio)
 		nvmem->read_only = true;
 
-#ifdef CONFIG_NVMEM_SYSFS
-	rval = nvmem_populate_sysfs_cells(nvmem);
-	if (rval)
-		goto err_unregister;
-#endif
-
 	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
@@ -1508,12 +1546,6 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
 	return cell;
 }
 
-static void nvmem_layout_module_put(struct nvmem_device *nvmem)
-{
-	if (nvmem->layout && nvmem->layout->dev.driver)
-		module_put(nvmem->layout->dev.driver->owner);
-}
-
 #if IS_ENABLED(CONFIG_OF)
 static struct nvmem_cell_entry *
 nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np)
@@ -1532,18 +1564,6 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 	return NULL;
 }
 
-static int nvmem_layout_module_get_optional(struct nvmem_device *nvmem)
-{
-	if (!nvmem->layout)
-		return 0;
-
-	if (!nvmem->layout->dev.driver ||
-	    !try_module_get(nvmem->layout->dev.driver->owner))
-		return -EPROBE_DEFER;
-
-	return 0;
-}
-
 /**
  * of_nvmem_cell_get() - Get a nvmem cell from given device node and cell id
  *
@@ -1606,25 +1626,16 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
 		return ERR_CAST(nvmem);
 	}
 
-	ret = nvmem_layout_module_get_optional(nvmem);
-	if (ret) {
-		of_node_put(cell_np);
-		nvmem_device_put(nvmem);
-		return ERR_PTR(ret);
-	}
-
 	cell_entry = nvmem_find_cell_entry_by_node(nvmem, cell_np);
 	of_node_put(cell_np);
 	if (!cell_entry) {
-		nvmem_layout_module_put(nvmem);
-		ret = nvmem->layout ? -EPROBE_DEFER : -ENOENT;
+		ret = READ_ONCE(nvmem->layout) ? -EPROBE_DEFER : -ENOENT;
 		nvmem_device_put(nvmem);
 		return ERR_PTR(ret);
 	}
 
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
-		nvmem_layout_module_put(nvmem);
 		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
@@ -1741,7 +1752,6 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 
 	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
-	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);
 }
 EXPORT_SYMBOL_GPL(nvmem_cell_put);
@@ -1798,7 +1808,7 @@ static int __nvmem_cell_read(struct nvmem_device *nvmem,
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	rc = nvmem_access_locked(nvmem, ops, cell->offset, buf, cell->raw_len, false);
@@ -1921,7 +1931,7 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	if (nvmem->read_only || (cell->bit_offset == 0 && len != cell->bytes))
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 33159945f233..b85480544899 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -40,7 +40,7 @@ struct nvmem_device {
 	void *priv;
 #ifdef CONFIG_NVMEM_SYSFS
 	struct kobject		*cells_dir;
-	bool			sysfs_cells_populated;
+	bool			cell_sysfs_ready;
 #endif
 };
 
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 74cb4e59760d..e79191a0e801 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -102,7 +102,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	/* Create a bidirectional link */
 	layout->nvmem = nvmem;
-	nvmem->layout = layout;
+	WRITE_ONCE(nvmem->layout, layout);
 
 	/* Device model registration */
 	dev = &layout->dev;
@@ -118,7 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
-		nvmem->layout = NULL;
+		WRITE_ONCE(nvmem->layout, NULL);
 		put_device(dev);
 		return ret;
 	}
@@ -204,6 +204,7 @@ void nvmem_destroy_layout(struct nvmem_device *nvmem)
 	dev = &nvmem->layout->dev;
 	of_node_clear_flag(dev->of_node, OF_POPULATED_BUS);
 	device_unregister(dev);
+	WRITE_ONCE(nvmem->layout, NULL);
 }
 
 int nvmem_layout_bus_register(void)

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
