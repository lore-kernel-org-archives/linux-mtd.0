Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EA0606A699
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8T0IDAA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKqkwPDr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pigcNHbmh71MEHRoMEi/muhsnHoaeiJJx88CkJqDo2A=; b=G8T0IDAAWx4w++g0uWyS8tVjT0
	RXYY/NFyNdpn+gICp/lszZ9ouKyeR1SfpCXeQ1sb0DnaEy3/7zReOhwjpDxkowi0PxzL6THB2+ZKf
	rOOcAMS/7YlUHNC+hLOn1OMgyFY7S+JC6zrPWPoNXq7hjxwsSo3l6BXGDwWb7q4aayc2tmdF0FfvR
	TP0XS/Q8Y14djhaZ5w2xXedYs4oNh0n3RIVHWIJXQxbXTiFHxif6bwr8RndA2dHGNT8c+4WfwxMLL
	WOSZPHsi1wwAe5kEWiH81RD563rpth9UhF32Tc7B+qeI4RmgIgiY5jWmpGsu/8WXLchaEvu5y9GOx
	uQdNB0RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX6-0000000Eac6-0TMr;
	Thu, 10 Dec 2026 10:37:52 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX3-0000000EaYf-13DC
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:50 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-845788309b4so907560a34.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899068; x=1797503868; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThAWajd5diYufTGHULkPxve3N523RfR8jkwRMrSCPWI=;
        b=RKqkwPDr79ftwpxVU977EvOAP5g89PpMw97lxSRVx+fkYufYY0uzVVmCQb4FC/7TE0
         vqE8NwYxEztS4jTs+OrnHfOrRV3Y/7rgeiPzz4xzewBDDUbkD91CV7B3+785n+J6yPru
         vccn8Na9St7HOB9waN0GCn0X+qVqYlmYIBzbnF0G0E8pumNjH6gv1UB/+/OwnCFUfQMR
         2udrvYVSul8c8XIS4YN6NTDjS1IaT3vjgqsU8fB75OV7c7KyCQGRgQQJjGT7AaqPJCnG
         vXdYo4eE2umLreoSg710KA9lEIthGue0369UviyjJlQgLDDoejkvQJKUr2Kbqdw4SqDB
         +9AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899068; x=1797503868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThAWajd5diYufTGHULkPxve3N523RfR8jkwRMrSCPWI=;
        b=m/s3NvD7+K5AB2Vf/0bnq5j7tgTp6lXbzYnFYySioQTnnUQoK0rJzpzqmSiFwoWLQX
         YZpTLaBGtpdptU3Mg1GciOHEAoiKTXsl/868WeyGSzApBRzrlwskiMmHm5WKvGgTDr9m
         OjqzqPABjlt6V4rh2/vdIJneVL/gNhHtEz+30cKtgJm56MJNZcy1Dkdx6ryW1xP9EqSa
         KPj9P083feKYaSsNKrMTVIgiZQ7x76YPzdO0GizeAUxiChkR7kjWbYSigbw1ZqekxVkx
         Cm8a7qy/u+zqyOfKLg5Q8oBztU5vaEHWFNAdEH4zfD5m8UIrG/DlcxpGVEmWa2rg7zvk
         vimQ==
X-Forwarded-Encrypted: i=1; AL+hErGqjgBI6a7giLi98AMH6oc9oS1LQ/pCn/JAjdvXs8yVVyK4NPkBGLHHZqjxjf3U1nvd9W0Fl1SVB4I=@lists.infradead.org
X-Gm-Message-State: APuU4Z88UeIaLe40f45nZ/wCgNRI9nLlIJdr6UhQyiTLpdvUx8O11UFv
	F+VNSKoDDiByEjAyHqsalVmpOFAUM/hWUfRtIOW6Xm7Hgi/eoflSdHRc
X-Gm-Gg: AZFdTZdNWbNRa87ee8b3IGdIyYRP0ThM73vZQujnO+XxRZqV9lIcyQwHJXh/0cSMxwj
	OzJMQ6HsJEbqV5/RmJV2mrBE+uSpF4IAbnpa1xKXm9HYC8GMHWag9gyRGG1i41Mlexvwbmx3juu
	i/6Isl+pM24rdxnvjW6h7waMAVudXlYa1dEK0SjHWX/3+q+R0TamPwFastIBaelT8tViXbmyR9V
	jaYBWeSSpEFHENy29OCSTJGEwAbBCsLd1XpdftuuqjW++X6zEAuaPzhpxUUBYIggNkX8qkj49mQ
	uOZjQxBqRP6TggkyNM0mG+fF/mc1qVXsJv/pUBSWjZosaHbpe7C/koWshG+cJxADB51fLJ52+JI
	axO6W8X8ME2x9Xp1RbxSZVBxL+qGuEiw3jmd30pFRfVkFzyU9KbY9K+QaWD41od/6sunEf8nvDd
	pf+57nshq5qVw9EEQlBMkZ5fmyXEcfnbU7bACw/dk58YQf6ES25h4AcEFcHI80YWKD2nDAacJR0
	ySBBfrJdaiifxEjo7HbaOtU/tZOU/CfvO/e/XFA3+A/Nm3HwmgVrcj+60UanDbHTvtHbZ6PX4wk
	yli6vrqv9eQH/lD6h5ZfZo+O/8MjE4c/IblSwMrkznDXylluQu0smR835XzHEOJJlMap1tBJmyF
	iB6hn2qOCeE6THbV+In1veo5ZipBT5FbK2KmLZY58Y2C3/FDJ2J5WcjywfOcnjRkSDkq7mioeXg
	OLFzzIu75O//PSKsMSu9eQ+Buo531bgW4nsyALoZX5djtmzHirD/P54DlTElSPB9pv+SFgG4NEH
	0Q=
X-Received: by 2002:a05:6830:3114:b0:81b:9d18:75a with SMTP id 46e09a7af769-8643c4f89bemr5030640a34.21.1796899068144;
        Thu, 10 Dec 2026 02:37:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:39 -0700
Subject: [PATCH v5 5/7] nvmem: manage sysfs files per cell
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-5-6cf034d74f35@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_023749_313599_50AAEEE0 
X-CRM114-Status: GOOD (  18.78  )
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
index 52a6154933c3..606efe1ac51e 100644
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
@@ -1192,8 +1201,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 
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
