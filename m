Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842FE60A260A
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=keVHvodg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qO74G+G/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/TyTEKBa4ZYHv+rIrc/i1QBletuEeKkIiC80bADcLxg=; b=keVHvodgqrfRz9/oujmGjm35lQ
	rddv4IepB8WVfK1j74B3DiXaC101pztX8Zf+8JeNZqoFje8LXfxQ39HESkfaTXMlHUYTBzMwj2lQf
	9YD+NfCQi7/1CIBchbrsnyIkjRWlz9uFqEf1WjloTG7MVGlwZJdilnJL5P3kH9rt8sYbMiwk16WCh
	EYahuGJuGRcpZ5mi6kF5b6TG0jHsmL/N5EBp3koB39XUbtSobMqPMIrNyrwrNTmbIExi7RQh5ts/e
	u70jHNNOczq4oex0/QlXBeVOjFuP+Tr52v67C1SApaXoWO7EKE3d0rV4xiudYTX/pnB5F7cDz61Yl
	jZ8HHe3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35K-000000074dw-0hBD;
	Mon, 14 Dec 2026 10:15:10 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35F-000000074W3-0buj
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:15:06 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-862b98b2e47so1387117a34.2
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243302; x=1797848102; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQDTwCbbuncD1dzRRUadTVvHcBx5tfrZRHiVMLsYcyY=;
        b=qO74G+G/JTPo78RS+tK8gxcEKQGRjlRz6su25rbg1qvUd3t2H/xQf5vhqqToTjGMSv
         vnAU2Z5PgaboM6FtLPPEPrOIMk01DJuUdp1c9GAhCCTmtYK2EPQzKzz3xF3K0XHz1e6m
         tltv9329pG1tpElA22UUn4BVlGTK8rF4w17/1mDrW90/9rdSVuTfu0MneZm3wOrct9Ux
         cwuAEkgKHFe8hAl+KWaDem+8JS9sd08pzkpRcAOLr/qyhqd9wWW6GhyNTwEo41bci8b5
         hmy+s0blDCMuOHA1ze2F3EL1hMf0I+KfVaql+WiRFcZwKY+OIHA4NhPds597D4M5BAe7
         51OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243302; x=1797848102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQDTwCbbuncD1dzRRUadTVvHcBx5tfrZRHiVMLsYcyY=;
        b=qACVwK+jZVWgo60/jn/Lpt2c+jAw7ws2s+UJbFL063ZeCZBYif1Rwrkq6Z/kHG34OI
         QCSoBrJKgKktmmie7hRJJDt8mEIrWNAPfJj9Uwoql9bO2Iulx2SRqBuRkr/6F+esUT8Q
         uKRNLDdn4wi2z/sc+dXRBIsH+hMWMUXcSb05ah3gchT3FwClJWcIBQUiReUB/FBoHvR9
         LSIzN5QWsk9M0xxKsO2TnXtE9ougd8hPsSMSN5Uai2LlbALQuQTIFlf7wWjlGLUmk0lc
         L4tb23WHvSmcEqNbpnfqChJRM3Qbmh/zTmFo7GK53gv+AdxOyUkBevvA2a5MDTvbfOyi
         5Tsg==
X-Forwarded-Encrypted: i=1; AL+hErFyl+BGclQydvi7Mwx59ckqDPKQCvvawPnirsS747VTAWOgaS2bA0iJ8+lShAZnGSMMqoCg+7OYOI0=@lists.infradead.org
X-Gm-Message-State: APuU4Z9+D3kKiHl5jr9vCJEqKYvi4k58pCrX+XkjGXPvI+8ft563d8su
	KzLE/tSibJAfhWd0geLL38NlCIjdG1UHHad5BQSHeXGgk2nQbCP+yQVF
X-Gm-Gg: AZFdTZeVz4ukB1+cKPjenUQwzFUehmfkcAZwIoi0xT5BpNpVKdsOC6C07C0RvaEzhDh
	+w0Vq+wETWSnJtUXLuqFkB/LcVw7fZQZTtx8FVcVwcO8/pfhJlGbeTaS5KUqwqMOv6A0zsdODmF
	5X5tsedkDDboCQh9dQSE0whEeW+7DXbDB16TxtoPhUhqh+TZmRwfR5ygw9IZSZ5kNmpam6dtg6k
	H3aw16wBI3XHcfej+dTMLmbCIeDla2q0btoq1H9H1oW61DW+PXMixw1WHdfLMf9NdjeWnB2c4u8
	1W2IuvVxMQqsKHXB5jcuGDDpFAlOpUu2UykkAbVjjF0h9E2oSIkqkjXbP9FwRJY5mM8pm51HVEL
	ku7uVGqHPaLHK/bZ661y1klTZumUWith9ClAXYCjRug19LqLbSmQPfQgUPlT6yaeq81JMhnvDIN
	nPvR52nmnkiCvVqTr3i5p/U5PUOo0gq3YEN9HE9UicbbYZKtkw6StlGBRZzvEyzeewllPzrjUUx
	J0Wl1jRgC1ilSWGDxis5aIrURt8VrdCy628DPwa0iZt/E8N4FPz5Rf3az21GyjxL/b8W5WgfW8M
	Q1+Th0ift4SVITvRqoHucBi7n2LScHTDgc2Dlw8y8DnYD/MCdFwh65S/zqQ+831n1Cy8vLZHsH9
	X2drNAZDqYklpwZ0lFtf4N0KNA8vZ+kBj3g270dGKsj0A+dL2Hu2yaL+FM7KfXK759pCIRyzsZJ
	b/ojzw8pmD1yrAwuKenDfjakrXV+9TxFGjoFNGdPapz5djVc1lZAG8gKGBz3+HaMPh6YF4qs6Eb
	qQ=
X-Received: by 2002:a05:6820:a09:b0:71b:ad61:fa56 with SMTP id 006d021491bc7-71c5fc54bbamr6415976eaf.78.1797243302101;
        Mon, 14 Dec 2026 02:15:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:52 -0700
Subject: [PATCH v6 5/7] nvmem: manage sysfs files per cell
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-5-6d0b64fc971f@gmail.com>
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
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_021505_214091_5D15A19D 
X-CRM114-Status: GOOD (  18.79  )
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

The cells directory contains attributes from both the provider and its
layout. A single attribute group gives the core no way to remove just
one layout's files without also invalidating open provider files.

Keep the directory until provider unregistration and store each binary
attribute with its cell. Remove the file and drain its readers before
dropping the registration reference. Release the cell-list mutex before
waiting for readers. Keep the existing one-time publication for now.

Each cell now owns its attribute and name, so the provider no longer
needs the attribute arrays and group it kept for removal at
unregistration.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c      | 133 +++++++++++++++++++++++++---------------------
 drivers/nvmem/internals.h |   8 ++-
 2 files changed, 74 insertions(+), 67 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 000fa31e2201..e0dfbd05d05c 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -42,6 +42,9 @@ struct nvmem_cell_entry {
 	struct device_node	*np;
 	struct nvmem_device	*nvmem;
 	struct list_head	node;
+#ifdef CONFIG_NVMEM_SYSFS
+	struct bin_attribute	attr;
+#endif
 };
 
 struct nvmem_cell {
@@ -484,83 +487,80 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
 		device_remove_bin_file(nvmem->base_dev, &nvmem->eeprom);
 }
 
-static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
+static int nvmem_sysfs_add_cell(struct nvmem_cell_entry *cell)
 {
-	struct nvmem_cell_entry *entry;
-	unsigned int ncells = 0, i = 0;
+	struct nvmem_device *nvmem = cell->nvmem;
+	struct bin_attribute *attr = &cell->attr;
 	int ret;
 
-	guard(mutex)(&nvmem_mutex);
-
-	if (list_empty(&nvmem->cells) || nvmem->sysfs_cells_populated)
+	if (attr->attr.name)
 		return 0;
 
-	/* Allocate an array of attributes with a sentinel */
-	ncells = list_count_nodes(&nvmem->cells);
-
-	const struct bin_attribute **pattrs __free(kfree) = kzalloc_objs(*pattrs, ncells + 1);
-	if (!pattrs)
+	sysfs_bin_attr_init(attr);
+	attr->attr.name = kasprintf(GFP_KERNEL, "%s@%x,%x", cell->name,
+				    cell->offset, cell->bit_offset);
+	if (!attr->attr.name)
 		return -ENOMEM;
 
-	struct bin_attribute *attrs __free(kfree) = kzalloc_objs(*attrs, ncells);
-	if (!attrs)
-		return -ENOMEM;
+	attr->attr.mode = 0444 & nvmem_bin_attr_get_umode(nvmem);
+	attr->size = cell->bytes;
+	attr->read = nvmem_cell_attr_read;
+	attr->private = cell;
 
-	/* Initialize each attribute to take the name and size of the cell */
-	list_for_each_entry(entry, &nvmem->cells, node) {
-		sysfs_bin_attr_init(&attrs[i]);
-		attrs[i].attr.name = kasprintf(GFP_KERNEL, "%s@%x,%x", entry->name,
-					       entry->offset, entry->bit_offset);
-		if (!attrs[i].attr.name) {
-			list_for_each_entry_continue_reverse(entry, &nvmem->cells, node)
-				kfree(attrs[--i].attr.name);
-			return -ENOMEM;
-		}
+	ret = sysfs_create_bin_file(nvmem->cells_dir, attr);
+	if (ret) {
+		kfree(attr->attr.name);
+		attr->attr.name = NULL;
+	}
 
-		attrs[i].attr.mode = 0444 & nvmem_bin_attr_get_umode(nvmem);
-		attrs[i].size = entry->bytes;
-		attrs[i].read = &nvmem_cell_attr_read;
-		attrs[i].private = entry;
+	return ret;
+}
 
-		pattrs[i] = &attrs[i];
-		i++;
-	}
+static int nvmem_populate_sysfs_cells(struct nvmem_device *nvmem)
+{
+	struct nvmem_cell_entry *cell;
+	int ret;
+
+	guard(mutex)(&nvmem_mutex);
+	if (!rcu_access_pointer(nvmem->ops))
+		return -ENODEV;
+	if (nvmem->sysfs_cells_populated || list_empty(&nvmem->cells))
+		return 0;
 
-	memset(&nvmem->sysfs_group, 0, sizeof(nvmem->sysfs_group));
-	nvmem->sysfs_group.name = "cells";
-	nvmem->sysfs_group.bin_attrs = pattrs;
+	if (!nvmem->cells_dir) {
+		nvmem->cells_dir = kobject_create_and_add("cells", &nvmem->dev.kobj);
+		if (!nvmem->cells_dir)
+			return -ENOMEM;
+	}
 
-	ret = device_add_group(&nvmem->dev, &nvmem->sysfs_group);
-	if (ret) {
-		i = 0;
-		list_for_each_entry(entry, &nvmem->cells, node)
-			kfree(attrs[i++].attr.name);
-		return ret;
+	list_for_each_entry(cell, &nvmem->cells, node) {
+		ret = nvmem_sysfs_add_cell(cell);
+		if (ret)
+			return ret;
 	}
 
 	nvmem->sysfs_cells_populated = true;
-	nvmem->sysfs_attrs = no_free_ptr(attrs);
-	nvmem->sysfs_pattrs = no_free_ptr(pattrs);
-
-	return ret;
+	return 0;
 }
 
-static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
+static void nvmem_sysfs_remove_cell(struct nvmem_cell_entry *cell)
 {
-	int i;
-
-	if (!nvmem->sysfs_cells_populated)
+	if (!cell->attr.attr.name)
 		return;
 
-	device_remove_group(&nvmem->dev, &nvmem->sysfs_group);
-
-	for (i = 0; nvmem->sysfs_pattrs[i]; i++)
-		kfree(nvmem->sysfs_pattrs[i]->attr.name);
-
-	kfree(nvmem->sysfs_attrs);
-	kfree(nvmem->sysfs_pattrs);
+	if (cell->nvmem->cells_dir)
+		sysfs_remove_bin_file(cell->nvmem->cells_dir, &cell->attr);
+	kfree(cell->attr.attr.name);
+	cell->attr.attr.name = NULL;
+}
 
-	nvmem->sysfs_cells_populated = false;
+static void nvmem_sysfs_remove_cells_dir(struct nvmem_device *nvmem)
+{
+	if (nvmem->cells_dir) {
+		kobject_del(nvmem->cells_dir);
+		kobject_put(nvmem->cells_dir);
+		nvmem->cells_dir = NULL;
+	}
 }
 
 #else /* CONFIG_NVMEM_SYSFS */
@@ -573,7 +573,12 @@ static int nvmem_sysfs_setup_compat(struct nvmem_device *nvmem,
 static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
 {
 }
-static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
+
+static void nvmem_sysfs_remove_cell(struct nvmem_cell_entry *cell)
+{
+}
+
+static void nvmem_sysfs_remove_cells_dir(struct nvmem_device *nvmem)
 {
 }
 
@@ -593,14 +598,18 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
 	kref_put(&cell->refcnt, nvmem_cell_entry_release);
 }
 
-static void nvmem_device_remove_all_cells(const struct nvmem_device *nvmem)
+static void nvmem_device_remove_all_cells(struct nvmem_device *nvmem)
 {
 	struct nvmem_cell_entry *cell, *p;
+	LIST_HEAD(cells);
+
+	scoped_guard(mutex, &nvmem_mutex)
+		list_splice_init(&nvmem->cells, &cells);
 
-	list_for_each_entry_safe(cell, p, &nvmem->cells, node) {
+	list_for_each_entry_safe(cell, p, &cells, node) {
+		nvmem_sysfs_remove_cell(cell);
 		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_REMOVE, cell);
-		scoped_guard(mutex, &nvmem_mutex)
-			list_del(&cell->node);
+		list_del(&cell->node);
 		nvmem_cell_entry_put(cell);
 	}
 }
@@ -1195,8 +1204,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
-	nvmem_sysfs_remove_cells(nvmem);
 
+	nvmem_sysfs_remove_cells_dir(nvmem);
 	device_unregister(&nvmem->dev);
 }
 EXPORT_SYMBOL_GPL(nvmem_unregister);
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 8dfc992cbf8f..af16acb06bf1 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -38,12 +38,10 @@ struct nvmem_device {
 	struct nvmem_layout	*layout;
 	struct nvmem_operations __rcu *ops;
 	void *priv;
-#if IS_ENABLED(CONFIG_NVMEM_SYSFS)
+#ifdef CONFIG_NVMEM_SYSFS
+	struct kobject		*cells_dir;
 	bool			sysfs_cells_populated;
-	struct attribute_group	sysfs_group;
-	struct bin_attribute	*sysfs_attrs;
-	const struct bin_attribute **sysfs_pattrs;
-#endif /* CONFIG_NVMEM_SYSFS */
+#endif
 };
 
 int nvmem_layout_add_cells_from_dt(struct nvmem_layout *layout, struct device_node *np);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
