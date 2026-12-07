Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B26606A33C
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LTbdLLs0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO3GccZq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kHrQdA5LwYsKwcPUgGKICaMM9S+USSF4mimzaKScpO4=; b=LTbdLLs0zvUdhN0PkupD4Xev/f
	GGmTlszvex3QDSTxSZomlX4Vm3NbuCrxWkppNmiF1xlBSSN1E2i4v7V/Epdte5ghDqn8TYv4eCrJw
	pf25LDkZr/t3bJZ+zrgjOqPpTc8Nmw2ESchfmZh9a7ms8ISxiDmeNZLA31ju08ppGdxDVQmJnEa7k
	d8f1NwKIZUYBchkxhqVqh3QGmFxRzUKywVKQ3SKQPSx8dg0cx9mqEsacp8hIJSfQANKxcJwF5W0lA
	WlhwoKkWttPtAZgOLuy0ddnu756wi0fFd/7TeVbXGss1FY/FmK/NEP/1J6x2kHIVtaXZlbvYDDRX9
	rnrXt81w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagva-00000007bTi-29Mn;
	Mon, 07 Dec 2026 22:11:22 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvX-00000007bQ9-2f8s
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:21 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-843b6f8e2c7so5553723a34.1
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681478; x=1797286278; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijIrJbsbO1TonJ2V+gGRKvivaQ0tGqzK3RwWnZ8C3Vs=;
        b=NO3GccZq7iaQ4ZtMAuG3Du1t87MFgObmpWHnGVD17goM/QfxUd7bFS0ZrF8sQuWCrY
         YXVIskm4jP6DlUk86IsVju3ltUbRS+FKpDeL17CkkVLxsGGMC709jcv2BmPEdQ8EhELj
         higCuATtJBYzYCWgZhs8KqUUwjfAoweoQ529yheVXQ4GJzAfK7A8EobTk+uCf5oL/l4u
         5UXQU28tVzjXVMl1k+QjQ3MFAuG6qHhy3/aqi8UFd3U0xqTNWV1QriefySJsl9WutPvz
         u/3N7iT23UDQdQ5HLFBVOux82hsa7hTZ3SNfIfCZVSND9tJVD1bFDPRYMjvFiIo3JA42
         eoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681478; x=1797286278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijIrJbsbO1TonJ2V+gGRKvivaQ0tGqzK3RwWnZ8C3Vs=;
        b=E3L9Ixa2eJarhuVK3kjZHHjZGe4DLUTqX7thQdFHyZGcqHk/OOYbcl2uMdhe6NceAp
         /6M+Sm8kDOCkyYCiNLCzX+B33YNqnD7yQVqUUDSbb1MeykxqjuOWiIq7IGpfST6sDL5b
         CbsHVHEY7fdn8Z2owZK7UBZY7zuhQ5WU36HZFW4yEhZiuGzc9QLK1HMU/+/T/fZ673QL
         vX2DJsg+1VXBiOi62dGhlnMOWuzl6qNhKtThCJH/LhUcxZzSRNYxDmRktojdwAAJhVwf
         /Xa7oGcaYvBzgU4jlhu0pFYWiNXHnCumhcJ07ctuaCR1p0+udHaNxI08s0OgCJfMMFag
         konA==
X-Forwarded-Encrypted: i=1; AL+hErERHMTuAiYrriv9TlJXQ/lfEHolUTgHdgOuaOgLVN1uScMULc1KYtJpSjmdZcVorKEbV0BhPo+N8wA=@lists.infradead.org
X-Gm-Message-State: APuU4Z+3dOgrMjuXRJFdrb7mPy7xj5u33LALlp68QINTJFdQiHAfil62
	34ZJ1Y1yEu+R8y9YjxtQaRN1h/AUM/pmgcNXUuONR1/DuAiDtak6AnfR
X-Gm-Gg: AZFdTZcTxy55eJbWb9VZCQgQTYNhLKc6+sWD/SSlxEq4XkxiFxVdNVovLEjpzLFU411
	9AnFyt6Fz+AEqJy+KpBDN/MlvEeTFMwmyhtpQ+EQHGNnoc/vUj5xgcecaRbNUWcuMgI8uXKeWlE
	+6M9YT+mI0uwTrrPg3Qr8jPlYZlMdXSXBOps5ICZcQWIJ0VB1vR43cb2cQpLGFQGxbQA0te4lsN
	mq2iccdMEOFxlOPuZVFdgZBTnqiikmbea6LVKyq/chUoCoTXU9yr0gZIx9dpio6CwzWLoGiJYUE
	HKulqezHnPHN5zb5Ls6bn69VWwyQv3ZAEhKHGKvWKn6VPvyZErBNgkSOdrvTD14Y4lmCf/wiQ1k
	2d0Dl6u+YMoMFSuilicxSYY1jfZD+YKFY77UcVcPw//7C0LozHE3wm8RrUEmQXwZB1RssEXu/3u
	ZzFpw5Sg1XbCJW83su2Mg1Wb3BrWJ9YLKlUr+Q2Gxb9XdtIcHgVJna003MGQYGf+AmSl0n6i0n7
	oLhRl8YadnPIdvWRpH8KaBbg/6G840zDfknJBVm0mKndMByZUWpN8EGlrqtPmeaFP8I5yP5sSI6
	Zs99IQUR1HvsYguzxHATm3CKtA1qdDfnsr8RVAn2TnBlQLInaiW4Rc/Bbi/PYFVbHfB4E3KPdfI
	X7sgSLRpFWAOgRujqysZqD2rtIRAYFfyy/lOBnmtku8D5V9Z2VKuSoIclnByapbomP8tBPVe0V2
	xC+GWcOmwlaZACVXGtnhny8Kl3b7BkuzSDygaTOZN5oYJJ9BxeUYy7/1U=
X-Received: by 2002:a05:6830:7195:b0:863:ad49:1f74 with SMTP id 46e09a7af769-863f898cd6amr10062666a34.9.1796681478074;
        Mon, 07 Dec 2026 14:11:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:05 -0700
Subject: [PATCH v4 5/7] nvmem: manage sysfs files per cell
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-5-97f75ffaee6d@gmail.com>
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
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_141119_760150_ED28E506 
X-CRM114-Status: GOOD (  18.94  )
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
index 97ce5b3f81c2..6fc1c7fd3394 100644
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
@@ -486,83 +489,80 @@ static void nvmem_sysfs_remove_compat(struct nvmem_device *nvmem)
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
@@ -575,7 +575,12 @@ static int nvmem_sysfs_setup_compat(struct nvmem_device *nvmem,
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
 
@@ -595,14 +600,18 @@ static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell)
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
@@ -1200,8 +1209,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
-	nvmem_sysfs_remove_cells(nvmem);
 
+	nvmem_sysfs_remove_cells_dir(nvmem);
 	device_unregister(&nvmem->dev);
 }
 EXPORT_SYMBOL_GPL(nvmem_unregister);
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index 49ff44bd1b63..33159945f233 100644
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
 
 int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
