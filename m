Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DA4606A337
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 22:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tCGwwumJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIFSiZRg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JE5yq5N0t/iy7sSlPFQ3SYnof76lxV9tGaMFOoh1SRI=; b=tCGwwumJJfsg8g37pnNZ6YO7RR
	Szof8DAhTnYSAi72VzFluSYNlCCfR8WTLoNndJ4OHKfFvjdlg3Vxp9WOirSgTJdfLaLVyqpsMob8b
	r3m8qu+R8R9+mhkMGrzf1Fxw4QCEPak9Iyr9QRNk9mwkcoRtxbRsgvm9zjtHWiI1qtYv5ValQig4n
	Dzer/8lzUsmPLNQtfCZZyD8e64BPs8Eib1jn8kmMvrNz+6Rf+Wpzvb3ZXGZTbNXJxSznkTY94301h
	E+DxONVKDj15uSWgKg8JyFaCMqDs0aAcSDibDaz8VUiNr1OX3MgEMlDo8uFIbKUhpnP9TUIjoyy/y
	uiTasi2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KN-00000005PXK-1Y96;
	Sat, 19 Dec 2026 22:54:59 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KJ-00000005PTv-01OM
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 22:54:56 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-865e37abe77so2107614a34.2
        for <linux-mtd@lists.infradead.org>; Sat, 19 Dec 2026 14:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720894; x=1798325694; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XVU51kqGFUqmdTfx44CWxR1wmlockkRf7QEuj2fEQW0=;
        b=eIFSiZRgaQSOIS2xvdhT7vaFZb2CD1G965hqP9Z2RNzpOUZ7ifh2KBgiF6GqgV2hdf
         d2u/GSzH9NLNk8jHCwlGYrzU9QrEBDC9pHGB7iYzTxO4Q4qddcU6mgiN8p5CFoPjn5vc
         BsP7gDnP1iU+4LcTBok/etpBbYXfV9FvQ+31V35dpc7VchGxylYfKfrsaO9tx6ccvepS
         dVl001oKMFve8T+B2fMY+D9sy6HgzK6BrzYFLpNWlhBkujteu4VX8+bbA1Ub5wbvxkAT
         SzGkq2shJzGIsJymspkQtXPZ9/nYwIpNEeexs2HCV5Lv9TDiuaWzuAnsLqzA3hiIcASM
         jSlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720894; x=1798325694;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVU51kqGFUqmdTfx44CWxR1wmlockkRf7QEuj2fEQW0=;
        b=NqOmhQXJ5TXgAx4PdO3T0IPrNfWVKoczW6Ndd/SGgReE/jcjAGwhdeGrhwFiu4BAQ5
         OYvIKMA0hX0T2CAO/UVfuNuMNB66/VWPCA4R0HmBjx1UZ9G8flfe8GbOus1/DOBSXNEv
         MdEJCE9taVKdp0+7yduQrDotBVKl1mNIEntZt/kgH/k+gB+gtWeE2ebQl82Jrtf7+anT
         a14kI7syC9YOHwIVHlzf14SvexLa5JkqmiWJlNQeEqWib62vYYWNe+GNk3Ky6N8Riwtp
         8Y25mpurn64zFlAS3ITwEWO82GzJJbere7s9/U/4HgHNs29SlIR6pK2fabSmcH504F2K
         9tJw==
X-Forwarded-Encrypted: i=1; AL+hErHXrLBuSyRhLxxE0IpwTKvQxaAmRC7opjzja5Btkgy2jvL+luGrBqBAwU+SXgk4Sn7yY2HsXtupOu0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFCigGUYfJbapPKFInN7+4AcUhUyIz1EF550TV8hIeVvDgFR3L6
	7xTE5qTZiswxqkSPVGNya0OVk782Ohpamy6cLAUpDnTKp6+7q0OhWjMm
X-Gm-Gg: AZFdTZdRnm1kFUggszVTZ22btbBRAmp/Dy/JwMEofdAM+jtLHlQuNfke0GST65nPY8b
	Hf8bHZYgTrsgxHiXVmbqvMayTdEtumWSVRobL2ego8tvXlByX4S3T+upoXdE31nkgELKXu+GKq+
	+1Zxi5SEqD75FNFY75L8Sj7iKF0dUdBdxScPxHg3quamm3HV3x7xgDWayWhTrvM85rgviydM9Kr
	eSxFv4wVNPnO204B8t5oflnTJowMzwP+SOcDVgiK3Jxgft1lRRU1Al1SBN7ziv2cHMd7FKC7gl5
	1gLm3QbH74xCSuKS4ddagxcVjDG2wmdufUVdMNkZwTiile2BJrUrfqdQwZqtT72okNHidNxkvBv
	kLhmjZM7RJiOQrCM0Slk5Z8aNptDcn5nGa9CpjkH/KFEJbgnGDLHja51KbTx/TAcFjbYhekIje6
	ExRL/TZeNQgp2rjGD7PpO1rn9ajuHWvizvd67p5DgCJneN9T8qwL9UXOd9JY2WR/pl25i9xJqK+
	imzqwdCp2T4//oOhxZp8F6WUhWvgaWbxftpjdwd3omK2c54rYnm2GxxywhDzqLrVB2JQkAxC1yl
	YNQPzDJcPMamfsW/3CptpWYA4ZR/Kud+ZTfWALGrxDjki7ASJjXbMzKHO3WE8cTzyqgm6JSKcIh
	jde+4WTxUhMPUqnFJNDThcTEuDpXUaMw7OuJqJiAFRVVo2CO+I0Nx5pZkAdd7Hb614sy266C+Uf
	2M6WgWx4TNr6Pdlz+4131v7abe1w/Nmo5yoAdaeihm7keDfPdX9wATIIURa+u6/sNF4944Vu0qt
	D4=
X-Received: by 2002:a05:6830:2012:b0:866:5447:78e5 with SMTP id 46e09a7af769-86654477952mr1044628a34.6.1797720894040;
        Sat, 19 Dec 2026 14:54:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:44 -0700
Subject: [PATCH v8 4/6] nvmem: manage sysfs files per cell
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-4-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_145455_114427_2262753D 
X-CRM114-Status: GOOD (  19.50  )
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
 drivers/nvmem/internals.h |   4 +-
 2 files changed, 72 insertions(+), 65 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 4b2eaf6aea50..b91c18b50b52 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -41,6 +41,9 @@ struct nvmem_cell_entry {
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
index 8dfc992cbf8f..31c39f8830d3 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -39,10 +39,8 @@ struct nvmem_device {
 	struct nvmem_operations __rcu *ops;
 	void *priv;
 #if IS_ENABLED(CONFIG_NVMEM_SYSFS)
+	struct kobject		*cells_dir;
 	bool			sysfs_cells_populated;
-	struct attribute_group	sysfs_group;
-	struct bin_attribute	*sysfs_attrs;
-	const struct bin_attribute **sysfs_pattrs;
 #endif /* CONFIG_NVMEM_SYSFS */
 };
 

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
