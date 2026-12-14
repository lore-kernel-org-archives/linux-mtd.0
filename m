Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D79D60A2606
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=teF6J7OZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvWlYwjb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uroc833yC0VECPgV4Qt3KuPpIZU7tHeBXQMeBdJsEyQ=; b=teF6J7OZlPh+05Fwh9Et+GLHge
	Tq7sXax9X677IOzl1dl2jdB96rMBYdxybXIqjcuoyYNpsnNka8xuGlpj6HTBTu/wYyRjvqmIyYwHV
	O3gp6XeojejygGVejduzYhg3/9Du8J/UuWMWLGBsPFtKUMepyFUYz8LlqJWMPns7JQ10eRuSXUsvS
	ddf2o3PNvPbPiTA4EC8JJ2mkCMuf7Pl+NLitnm2Q7VumafwIKS3il89jw4ThuFzaS5V4H2MFeAzkI
	1QwC8yFk4KNKKOudsP4jjiY1hWXjejBkFymBzJT6yJBDVninbJCDY7XzPlwEzaU4/0Z0e1rqpcWur
	SSaQLz8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35I-000000074by-3iph;
	Mon, 14 Dec 2026 10:15:08 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35F-000000074XB-0buj
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:15:06 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-843cf077f10so4120832a34.1
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243303; x=1797848103; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gj80lpjHgpP7zLCBs0BoEju2lBxG8GTJAvPRsT2N5BA=;
        b=GvWlYwjbLj9rFlGAi4mqxEmJA+7wAfR2pKXHi2IbmufkvbixEOYfVP9+ITvjP+/uhT
         Ry6zqw8BmhvvrdE2/oc5v0HsQ5aUh89aboXVbsLtDpherpk8FO8knayoWEvBSA8Hlv+T
         EpmB9leOeYDdY5NR4kXRX5EURkC6sNU43xCVpqY+jyeiB3Xg9I7T6pDvl3A956nUjQY8
         914XRE+PSXmCbYO70NoCeO/0eoAgVB4qUNp6G5m0n4sGmmgwZ6rwOkK1PSIFkzCA7dkQ
         1XgNMSklHl62pphtKC83ij5r3sF+l+IjwauZB2syRIqyPa8bFdx3GLEAbWoecHqaT+zJ
         B4xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243303; x=1797848103;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gj80lpjHgpP7zLCBs0BoEju2lBxG8GTJAvPRsT2N5BA=;
        b=KAOzm54NwMN/oiciJVRoPmz8MHcj5wdfLLP5/U7r9K1oZnytaMWpeeE+2IkcU7WVXM
         fATS5YgrCUB3x7MmpoxngPdGFfsAtOxe0ceR6p21ORjLKCjskDyytsg3lTRu7+/z/zk0
         gK3EXcAIlQKQZ/pE4acWghYtSkOUnwQpA/lGVr9tlv1NiD5y5r8yoLuHe9Dbe/i8g8zo
         mp/qfiraqMNOkvzcLy0FxRy18czhecuh6o3cYTK1FVQ9FD98Ro2sZVRuq/Nl6OVYpUNe
         v3T08fTAuNOa/syBO0u85sV2nsKyrRVnKLqj9lh4bgGZRogUBtaI3kR9/n9q9eO6TKKr
         OqHw==
X-Forwarded-Encrypted: i=1; AL+hErG55aFpHAF5LT6y0CD0RkNvbGVJjPKZ77zz27VoJskSTRR+oCaT0mgABRuf4IMGuU2DQrKEcfQTmyg=@lists.infradead.org
X-Gm-Message-State: APuU4Z+yXS1NgWUZep1ydAMuUM6CdqUvKVlyZXkqAEiQzGZ2O1EGuwZi
	WwPrhDiBz5012Puy1BBzWyreynOId/A3G4ME8OpzY6ccDMWjps9FGIL0
X-Gm-Gg: AZFdTZcPEIG9UUWzuKLF8JdJ6ASI6PIpsCFz0VI0XW2347YvN4dYeKcZMVo7Tdc2/zw
	ZsK0onXxk+rnEr9ceL4rgY6KE6a0xnASyUrXIXdQLrkxAnITEXmW3vA9BU1yFH9Ar5hMi7AFIu0
	ulFzjpLDRvJO74fpbwz8vzgmvfwl8PHHXNTKvyinvXS8uva+tm5aOrBSyGTga63R8wtSjsjQSZB
	T+TrdlKPLOK9hp8uOgTcaiJgNZ/iy/aYn236xSUbRdvF7q2Ly592OtJBZjxTCzrvWwkJkNBx3TX
	G1BFX6n/7gsU45JPDxNcoHRsaimvHlj7Fgfe3T3JPDsJl0/wk6Iyi66wLOTmBtycnb3CpqCGY4z
	A4fdYHQe25u5jEzIlhIz2EO9GzKCyxdceSZ5JblcNjYVtv51tRcsB+7dzOL+p9l+22f4bUKkcW9
	c1nL/0imfS5nmHaSCki5DbkKgjEHfWc5aqX5lG8p43JMGMLwkdEbHRCJFLBKhxzjRt7daVONqqU
	PzbLtaLfHMEJOVyhU88x3v98os/YEwzsbSzNpqEWHjFLNA77+s/ndaHIGyRUlZ+dRr7njfUuUrH
	E+hIVwTD6tQq6gnH2KJEoRN2vcpCk4YgeUu6/NMxlORE5uooJG5QA0uiibylQPjCHjZYAvsSY6C
	okBMBMsOPDPxlBHV8Jrz7S39QKsyiIUGNRDDN8Y/6njIrpnV+e20XKh/o03vT7WkeSiPG5iKm6M
	+Ire8lxLA+RFZMqUKvL+wnZKn7CQICL5EObNE2eJMs0kKgofHEUJ4K3a7JT/sI95r76MzPeqH6h
	nWWEmcgM9aIlxQTp58UiGL3
X-Received: by 2002:a05:6830:3106:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-86474fd0aa7mr8214742a34.24.1797243303513;
        Mon, 14 Dec 2026 02:15:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:53 -0700
Subject: [PATCH v6 6/7] nvmem: disconnect cells before removing their
 layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-6-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_021505_215546_01A7F753 
X-CRM114-Status: GOOD (  22.53  )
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
later probe can register fresh cells. Releasing a cell no longer needs
to look up the layout module.

Cell reads already hold the provider's SRCU lock across post-processing.
Reuse that protection instead of adding a second lock to every read.
Unbinding a layout or rolling back a failed probe can therefore wait for
unrelated I/O on the same provider. Skip the extra grace period if
provider disconnection has already drained all readers.

An OF consumer can match the provider just before it disconnects. If
removal unlinks the cells and clears the layout pointer before the cell
lookup, the consumer gets -ENOENT and may fall back to a lookup table.
Recheck the provider under nvmem_mutex when looking up the cell so the
consumer gets -EPROBE_DEFER instead.

Publish the provider's files before binding the layout and publish any
later provider cells when they are added. Removing a layout file leaves
the provider's files and their open handles in place, without allocating
anything on the unbind path.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Cc: <stable+noautosel@kernel.org> # needs preceding cell-lifetime and sysfs patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c      | 157 ++++++++++++++++++++++++++--------------------
 drivers/nvmem/internals.h |   3 +-
 drivers/nvmem/layouts.c   |   5 +-
 3 files changed, 94 insertions(+), 71 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index e0dfbd05d05c..9334631e4248 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -37,6 +37,7 @@ struct nvmem_cell_entry {
 	int			bytes;
 	int			bit_offset;
 	int			nbits;
+	bool			disconnected;
 	nvmem_cell_post_process_t read_post_process;
 	void			*priv;
 	struct device_node	*np;
@@ -496,6 +497,12 @@ static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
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
@@ -516,7 +523,16 @@ static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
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
@@ -524,22 +540,19 @@ static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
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
 
@@ -574,6 +587,11 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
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
@@ -598,15 +616,11 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
 	kref_put(&cell->refcnt, nvmem_cell_entry_release);
 }
 
-static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
+static void nvmem_remove_cell_list(struct list_head *cells)
 {
 	struct nvmem_cell_entry *cell, *p;
-	LIST_HEAD(cells);
-
-	scoped_guard(mutex, &nvmem_mutex)
-		list_splice_init(&nvmem->cells, &cells);
 
-	list_for_each_entry_safe(cell, p, &cells, node) {
+	list_for_each_entry_safe(cell, p, cells, node) {
 		nvmem_sysfs_remove_cell(cell);
 		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
 		list_del(&cell->node);
@@ -617,8 +631,11 @@ static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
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
@@ -635,10 +652,17 @@ static const struct bus_type nvmem_bus_type = {
 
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
@@ -650,6 +674,7 @@ static int nvmem_cell_info_to_nvmem_cell_entry_nodup(struct nvmem_device *nvmem,
 						     struct nvmem_cell_entry *cell)
 {
 	cell->nvmem = nvmem;
+	cell->disconnected = false;
 	cell->offset = info->offset;
 	cell->raw_len = info->raw_len ?: info->bytes;
 	cell->bytes = info->bytes;
@@ -973,24 +998,43 @@ int nvmem_layout_register(struct nvmem_layout *layout)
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
+	bool drained;
+
+	scoped_guard(mutex, &nvmem_mutex) {
+		list_for_each_entry_safe(cell, next, &nvmem->cells, node) {
+			if (cell->layout != layout)
+				continue;
+			WRITE_ONCE(cell->disconnected, true);
+			list_move_tail(&cell->node, &cells);
+		}
+		drained = nvmem->drained;
+	}
+
+	if (list_empty(&cells))
+		return;
+
+	/*
+	 * Old cell handles retain data, never a departing layout's callbacks.
+	 * A drained provider has already waited for every reader.
+	 */
+	if (!drained)
+		synchronize_srcu(&nvmem->srcu);
+	nvmem_remove_cell_list(&cells);
 }
 EXPORT_SYMBOL_GPL(nvmem_layout_unregister);
 
@@ -1002,6 +1046,8 @@ static void nvmem_disconnect(struct nvmem_device *nvmem)
 		ops = rcu_replace_pointer(nvmem->ops, NULL,
 					 lockdep_is_held(&nvmem_mutex));
 	synchronize_srcu(&nvmem->srcu);
+	scoped_guard(mutex, &nvmem_mutex)
+		nvmem->drained = true;
 	gpiod_put(nvmem->wp_gpio);
 	nvmem->wp_gpio = NULL;
 	kfree(ops);
@@ -1153,6 +1199,12 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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
@@ -1161,12 +1213,6 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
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
 
@@ -1503,12 +1549,6 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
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
@@ -1517,6 +1557,10 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 
 	guard(mutex)(&nvmem_mutex);
 
+	/* The provider may have disconnected since nvmem_device_match(). */
+	if (!rcu_access_pointer(nvmem->ops))
+		return ERR_PTR(-EPROBE_DEFER);
+
 	list_for_each_entry(cell, &nvmem->cells, node) {
 		if (np == cell->np) {
 			kref_get(&cell->refcnt);
@@ -1524,19 +1568,7 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 		}
 	}
 
-	return NULL;
-}
-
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
+	return ERR_PTR(READ_ONCE(nvmem->layout) ? -EPROBE_DEFER : -ENOENT);
 }
 
 /**
@@ -1601,25 +1633,15 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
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
-	if (!cell_entry) {
-		nvmem_layout_module_put(nvmem);
-		ret = nvmem->layout ? -EPROBE_DEFER : -ENOENT;
+	if (IS_ERR(cell_entry)) {
 		nvmem_device_put(nvmem);
-		return ERR_PTR(ret);
+		return ERR_CAST(cell_entry);
 	}
 
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
-		nvmem_layout_module_put(nvmem);
 		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
@@ -1736,7 +1758,6 @@ void nvmem_cell_put(struct nvmem_cell *cell)
 
 	nvmem_cell_entry_put(cell->entry);
 	kfree(cell);
-	nvmem_layout_module_put(nvmem);
 	nvmem_device_put(nvmem);
 }
 EXPORT_SYMBOL_GPL(nvmem_cell_put);
@@ -1793,7 +1814,7 @@ static int __nvmem_cell_read(struct nvmem_device *nvmem,
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	rc = nvmem_access_locked(nvmem, ops, cell->offset, buf, cell->raw_len, false);
@@ -1916,7 +1937,7 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 
 	guard(srcu)(&nvmem->srcu);
 	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
-	if (!ops)
+	if (!ops || READ_ONCE(cell->disconnected))
 		return -ENODEV;
 
 	if (nvmem->read_only || (cell->bit_offset == 0 && len != cell->bytes))
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index af16acb06bf1..b1fc5a03f244 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -37,10 +37,11 @@ struct nvmem_device {
 	struct gpio_desc	*wp_gpio;
 	struct nvmem_layout	*layout;
 	struct nvmem_operations __rcu *ops;
+	bool			drained;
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
