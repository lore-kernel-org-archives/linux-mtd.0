Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71E660A2600
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GsHtHokX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhYHHeii
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ttcZGHCCu0NJ9vXl37zwGwatKrDgsuYsVwZQDT0nTx0=; b=GsHtHokXmF+DfCZdDbRSLO9cPy
	k5Uhi+yy44ZlIQAqJ1+08IcStXt/scQ218sJ8vVwsd0uogRan6Xu5P7J+u+p1rVIUYwoiFmlSVWvT
	JPjwUrVOC+G8k7YbF77b+2XxX6u58Cynn375UKJwMTlEC+v4looZvuac9zQ1nM6Bnf3gKwP2TJTZJ
	AlZS8FW2vE4GE8sEVvmyzsWLqe3nF21rQ+pB/BIaJVPd4LJyY2YD/tKi0J/EyoZHqT+4ZM50Mn9U+
	JKv+JuGhJxpXiCuBfbnV5OAvrEa4K6h/6A/yaGgCpcwotpLkknJ3UmiCOQzzhGuZiMuZbQ1Cw3ZT9
	kzA96NFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX5-0000000EabZ-13lg;
	Thu, 10 Dec 2026 10:37:51 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX1-0000000EaY5-4AFB
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:49 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-862b090e3c3so253692a34.2
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899067; x=1797503867; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=As1JxvTbZblmxeqKm64NlqGNMqsIFIR7sjd87vqczLM=;
        b=XhYHHeiiCX87QoesjagENdY1R3AktsdQnt9oM7QM0srYF/d2Is/DNZjHt1IfF2EfA7
         uQ+uK0MbJPlZTLzUPv9iEHo/21LumbQMaBv8xFt9x/G1VH658fdAqtg+mRhbToq2YKeN
         sRxjz5HT/eBenOd2uThdobZl255bEM5Pbw8Iio6O1d/1a9i+Uqp6cTdPn07JNrk7r6Uo
         0bc5720H9Y63GYOwNwhyC3Dm/jcgpg3QDIF7YTXwexOnA1cR7WXs7x8S98ZeOf29+e0N
         Lk6VKF83ilUwqypl82fUJk0uYcLT1DR4D4Ol95q3L8BEqob/LLqBCklNMvQ1gwVzSDY7
         jsjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899067; x=1797503867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=As1JxvTbZblmxeqKm64NlqGNMqsIFIR7sjd87vqczLM=;
        b=BXGFBSmlE2dSZ2vYYkcIFkv5P6RlUfSrtmBTEac7DECjRupf4bB+5HVnwt86yIV0GM
         8wYTa8Mf8Hp1ifz+Aln9NKzCqZYPT3x8yc+IQWnBL+obigK4ISAGQG0Hqi+PXikDvORQ
         IhmwFLofVBfXAqsHG2+1F3Ls3tyGdOUkUsmCeEP7UmwJU4XO4fBPGOIICGOXTgIiMKji
         dNmCGrQnm6tx0ZcscYnKsYuzAfvJGV0XCCX1dHxVmz2hYBriYR1ylg6Lkavu6h/O5Lpe
         E84MkjwrzGEOuvha47GgHqUCbHDB/pwKAYidrJP/7KVNL+LGdgLuNYRal5n3JG2tAqxx
         3M7Q==
X-Forwarded-Encrypted: i=1; AL+hErFvdFtp89DvIm97L5qiIPK9g2i+FcNJ5AWbQtxKsNTbtW9r23s0NhePq1qAsX1tg402du890ec39eE=@lists.infradead.org
X-Gm-Message-State: APuU4Z+kU+KPkW4H5u5/45a2m/+1m3gcB0s3A7dOgWXVf0V3L580S3AO
	KYkUO+nawX+xPuHHRCKatwDFEZhF5m5p9D/8xBu1w52AwyJlqF0ivO1s
X-Gm-Gg: AZFdTZeqCMDRQYf8U/4SRM6M6M2mNC8XFCeCbdT6jdQWK3av8o2r2qQzjNn6myMqwj1
	NOhQ+rOOO+hdabEWHmUweVkcFIjrOnbir/mpeXRVgAuYFbcH2yMrN8MN8f/AmX6hqoMEyM3TmBy
	sSIxHeeiHwsn+TMIIPeD0xisXLBw7iJquYFhy8ZjUP2lYMfX4MCDJXU61aRzA516dDYO3xLXVvn
	lyA2D1+cRQMUGkwyMwxYVZwjYiuaDr0aAd6uIK8ZksuEUOtGxOG8jIS+VIkBP0hBdtZDCegUwOy
	4d/LdfcoWkGeQzODmmmANsZEF0X3LdSn0vs1Q9c9lceZrC8Z6vIVP+5U9PdayLThC2w6p/beTQT
	8e7eAdnFSCPZG3XDbBdH8s2jAzIavefyhz+ikAjtuxq0mouXk8ya9s75nf93qPFd1zcG4S8lbRp
	9urfq1RmRhZCp26Oyn16xu+KJikxgL2OEXJ+G16vmoqebAihEbCf+MFGUoHYoOu3CQhDPgAFecM
	FphtJ0YN+0THNOTFjrpFVIdq+bQSZgGDtOBClirCIe1FfeExuWrrXGrwWpaukyPTIBj/ARleZJn
	wq81/ZZMs2ifXyud/xC3XVTPYMiiddzPGIAhWAgv25cK2zgaVC84CyEQHyJLw7ez7gtn4E+L87Z
	iwyhtL4eqfNty9v2ouusOpOocgkW3QAWiHvkHWbGPiQCGUQAVz3n6zfXL0YebuRkRTtQ4xZTHPa
	hYKsFXx4QqpiO/Qjs19aL28E8mh0Fs3vQOHNiXP2+zFvhXW6100hmGG+/ZjgU6cE3evSeKXT5uc
	E/r9prQFh4nnBqCI9CsRyXu
X-Received: by 2002:a05:6830:6ec6:b0:864:3d56:9f46 with SMTP id 46e09a7af769-8643d56a17fmr4423289a34.3.1796899066845;
        Thu, 10 Dec 2026 02:37:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:38 -0700
Subject: [PATCH v5 4/7] nvmem: distinguish layout cells from provider cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-4-6cf034d74f35@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_023748_065499_B0EA4C05 
X-CRM114-Status: GOOD (  22.67  )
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

Layouts and providers currently add cells through the same interface.
Record the owner when a layout adds a cell so removing that layout can
leave independently registered provider cells intact.

Add layout-specific registration helpers and convert all layout drivers.
The fixed-layout driver was the only user of nvmem_add_cells_from_dt()
outside the core, so remove that exported wrapper. Keep the shared
U-Boot environment parser usable by both its layout driver and the
legacy provider, recording layout ownership only for the layout caller.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c                 | 59 +++++++++++++++++++++++++++---------
 drivers/nvmem/internals.h            |  2 +-
 drivers/nvmem/layouts/fixed-layout.c |  2 +-
 drivers/nvmem/layouts/onie-tlv.c     | 19 ++++++------
 drivers/nvmem/layouts/sl28vpd.c      |  2 +-
 drivers/nvmem/layouts/u-boot-env.c   | 22 ++++++++++----
 include/linux/nvmem-provider.h       |  8 +++--
 7 files changed, 79 insertions(+), 35 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index a6fcb83cb7a8..52a6154933c3 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -30,6 +30,7 @@
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	struct kref		refcnt;
+	struct nvmem_layout	*layout;
 	const char		*name;
 	int			offset;
 	size_t			raw_len;
@@ -696,16 +697,9 @@ static int nvmem_cell_info_to_nvmem_cell_entry(struct nvmem_device *nvmem,
 	return 0;
 }
 
-/**
- * nvmem_add_one_cell() - Add one cell information to an nvmem device
- *
- * @nvmem: nvmem device to add cells to.
- * @info: nvmem cell info to add to the device
- *
- * Return: 0 or negative error code on failure.
- */
-int nvmem_add_one_cell(struct nvmem_device *nvmem,
-		       const struct nvmem_cell_info *info)
+static int __nvmem_add_one_cell(struct nvmem_device *nvmem,
+				const struct nvmem_cell_info *info,
+				struct nvmem_layout *layout)
 {
 	struct nvmem_cell_entry *cell;
 	int rval;
@@ -724,6 +718,7 @@ int nvmem_add_one_cell(struct nvmem_device *nvmem,
 		return rval;
 	}
 
+	cell->layout = layout;
 	rval = nvmem_cell_entry_add(cell);
 	if (rval) {
 		kfree_const(cell->name);
@@ -731,8 +726,38 @@ int nvmem_add_one_cell(struct nvmem_device *nvmem,
 	}
 	return rval;
 }
+
+/**
+ * nvmem_add_one_cell() - Add one cell information to an nvmem device
+ *
+ * @nvmem: nvmem device to add cells to.
+ * @info: nvmem cell info to add to the device
+ *
+ * Return: 0 or negative error code on failure.
+ */
+int nvmem_add_one_cell(struct nvmem_device *nvmem,
+		       const struct nvmem_cell_info *info)
+{
+	return __nvmem_add_one_cell(nvmem, info, NULL);
+}
 EXPORT_SYMBOL_GPL(nvmem_add_one_cell);
 
+/**
+ * nvmem_layout_add_cell() - Add a cell owned by an NVMEM layout
+ * @layout: Layout registering the cell from its add_cells callback.
+ * @info: Cell description.
+ *
+ * Associate the cell with the layout rather than the provider.
+ *
+ * Return: 0 or a negative error code.
+ */
+int nvmem_layout_add_cell(struct nvmem_layout *layout,
+			  const struct nvmem_cell_info *info)
+{
+	return __nvmem_add_one_cell(layout->nvmem, info, layout);
+}
+EXPORT_SYMBOL_GPL(nvmem_layout_add_cell);
+
 /**
  * nvmem_add_cells() - Add cell information to an nvmem device
  *
@@ -857,7 +882,8 @@ static int nvmem_validate_keepouts(struct nvmem_device *nvmem)
 	return 0;
 }
 
-int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
+static int __nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np,
+				     struct nvmem_layout *layout)
 {
 	struct device *dev = &nvmem->dev;
 	const __be32 *addr;
@@ -901,7 +927,7 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 		if (nvmem->fixup_dt_cell_info)
 			nvmem->fixup_dt_cell_info(nvmem, &info);
 
-		ret = nvmem_add_one_cell(nvmem, &info);
+		ret = __nvmem_add_one_cell(nvmem, &info, layout);
 		kfree(info.name);
 		if (ret) {
 			of_node_put(info.np);
@@ -911,11 +937,16 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(nvmem_add_cells_from_dt);
+
+int nvmem_layout_add_cells_from_dt(struct nvmem_layout *layout, struct device_node *np)
+{
+	return __nvmem_add_cells_from_dt(layout->nvmem, np, layout);
+}
+EXPORT_SYMBOL_GPL(nvmem_layout_add_cells_from_dt);
 
 static int nvmem_add_cells_from_legacy_of(struct nvmem_device *nvmem)
 {
-	return nvmem_add_cells_from_dt(nvmem, nvmem->dev.of_node);
+	return __nvmem_add_cells_from_dt(nvmem, nvmem->dev.of_node, NULL);
 }
 
 int nvmem_layout_register(struct nvmem_layout *layout)
diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
index b461ec6a0e86..8dfc992cbf8f 100644
--- a/drivers/nvmem/internals.h
+++ b/drivers/nvmem/internals.h
@@ -46,7 +46,7 @@ struct nvmem_device {
 #endif /* CONFIG_NVMEM_SYSFS */
 };
 
-int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np);
+int nvmem_layout_add_cells_from_dt(struct nvmem_layout *layout, struct device_node *np);
 
 #if IS_ENABLED(CONFIG_OF)
 int nvmem_layout_bus_register(void);
diff --git a/drivers/nvmem/layouts/fixed-layout.c b/drivers/nvmem/layouts/fixed-layout.c
index 635d448b3dd2..b97f39897a75 100644
--- a/drivers/nvmem/layouts/fixed-layout.c
+++ b/drivers/nvmem/layouts/fixed-layout.c
@@ -19,7 +19,7 @@ static int fixed_layout_add_cells(struct nvmem_layout *layout)
 	if (!np)
 		return -ENOENT;
 
-	ret = nvmem_add_cells_from_dt(layout->nvmem, np);
+	ret = nvmem_layout_add_cells_from_dt(layout, np);
 	of_node_put(np);
 
 	return ret;
diff --git a/drivers/nvmem/layouts/onie-tlv.c b/drivers/nvmem/layouts/onie-tlv.c
index 1e397565b928..c41aff7cbf0d 100644
--- a/drivers/nvmem/layouts/onie-tlv.c
+++ b/drivers/nvmem/layouts/onie-tlv.c
@@ -95,18 +95,19 @@ static nvmem_cell_post_process_t onie_tlv_read_cb(u8 type, u8 *buf)
 	return NULL;
 }
 
-static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
+static int onie_tlv_add_cells(struct nvmem_layout *layout,
 			      size_t data_len, u8 *data)
 {
+	struct device *dev = &layout->dev;
 	struct nvmem_cell_info cell = {};
-	struct device_node *layout;
+	struct device_node *layout_np;
 	struct onie_tlv tlv;
 	unsigned int hdr_len = sizeof(struct onie_tlv_hdr);
 	unsigned int offset = 0;
 	int ret;
 
-	layout = of_nvmem_layout_get_container(nvmem);
-	if (!layout)
+	layout_np = of_nvmem_layout_get_container(layout->nvmem);
+	if (!layout_np)
 		return -ENOENT;
 
 	while (offset < data_len) {
@@ -130,13 +131,13 @@ static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
 
 		cell.offset = hdr_len + offset + sizeof(tlv.type) + sizeof(tlv.len);
 		cell.bytes = tlv.len;
-		cell.np = of_get_child_by_name(layout, cell.name);
+		cell.np = of_get_child_by_name(layout_np, cell.name);
 		cell.read_post_process = onie_tlv_read_cb(tlv.type, data + offset + sizeof(tlv));
 
-		ret = nvmem_add_one_cell(nvmem, &cell);
+		ret = nvmem_layout_add_cell(layout, &cell);
 		if (ret) {
 			of_node_put(cell.np);
-			of_node_put(layout);
+			of_node_put(layout_np);
 			return ret;
 		}
 
@@ -144,7 +145,7 @@ static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
 		offset += sizeof(tlv) + tlv.len;
 	}
 
-	of_node_put(layout);
+	of_node_put(layout_np);
 
 	return 0;
 }
@@ -229,7 +230,7 @@ static int onie_tlv_parse_table(struct nvmem_layout *layout)
 		return -EINVAL;
 
 	data = table + hdr_len;
-	ret = onie_tlv_add_cells(dev, nvmem, data_len, data);
+	ret = onie_tlv_add_cells(layout, data_len, data);
 	if (ret)
 		return ret;
 
diff --git a/drivers/nvmem/layouts/sl28vpd.c b/drivers/nvmem/layouts/sl28vpd.c
index 79de1e6947d0..1e65a0b6c61f 100644
--- a/drivers/nvmem/layouts/sl28vpd.c
+++ b/drivers/nvmem/layouts/sl28vpd.c
@@ -124,7 +124,7 @@ static int sl28vpd_add_cells(struct nvmem_layout *layout)
 		info.read_post_process = pinfo->read_post_process;
 		info.np = of_get_child_by_name(layout_np, pinfo->name);
 
-		ret = nvmem_add_one_cell(nvmem, &info);
+		ret = nvmem_layout_add_cell(layout, &info);
 		if (ret) {
 			of_node_put(info.np);
 			of_node_put(layout_np);
diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index 33ec2350386f..f1fb206846ff 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -49,7 +49,8 @@ static int u_boot_env_read_post_process_ethaddr(void *context, const char *id, i
 	return 0;
 }
 
-static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem, uint8_t *buf,
+static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem,
+				  struct nvmem_layout *layout, uint8_t *buf,
 				  size_t data_offset, size_t data_len)
 {
 	char *data = buf + data_offset;
@@ -78,14 +79,17 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 			info.read_post_process = u_boot_env_read_post_process_ethaddr;
 		}
 
-		nvmem_add_one_cell(nvmem, &info);
+		if (layout)
+			nvmem_layout_add_cell(layout, &info);
+		else
+			nvmem_add_one_cell(nvmem, &info);
 	}
 
 	return 0;
 }
 
-int u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
-		     enum u_boot_env_format format)
+static int __u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
+			      struct nvmem_layout *layout, enum u_boot_env_format format)
 {
 	size_t crc32_data_offset;
 	size_t crc32_data_len;
@@ -156,13 +160,19 @@ int u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
 	}
 
 	buf[dev_size - 1] = '\0';
-	err = u_boot_env_parse_cells(dev, nvmem, buf, data_offset, data_len);
+	err = u_boot_env_parse_cells(dev, nvmem, layout, buf, data_offset, data_len);
 
 err_kfree:
 	kfree(buf);
 err_out:
 	return err;
 }
+
+int u_boot_env_parse(struct device *dev, struct nvmem_device *nvmem,
+		     enum u_boot_env_format format)
+{
+	return __u_boot_env_parse(dev, nvmem, NULL, format);
+}
 EXPORT_SYMBOL_GPL(u_boot_env_parse);
 
 static int u_boot_env_add_cells(struct nvmem_layout *layout)
@@ -172,7 +182,7 @@ static int u_boot_env_add_cells(struct nvmem_layout *layout)
 
 	format = (uintptr_t)device_get_match_data(dev);
 
-	return u_boot_env_parse(dev, layout->nvmem, format);
+	return __u_boot_env_parse(dev, layout->nvmem, layout, format);
 }
 
 static int u_boot_env_probe(struct nvmem_layout *layout)
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index dcf4c52b62c6..d52e83143eab 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -147,7 +147,7 @@ struct nvmem_config {
  * @nvmem:		The underlying NVMEM device
  * @add_cells:		Will be called if a nvmem device is found which
  *			has this layout. The function will add layout
- *			specific cells with nvmem_add_one_cell().
+ *			specific cells with nvmem_layout_add_cell().
  *
  * A nvmem device can hold a well defined structure which can just be
  * evaluated during runtime. For example a TLV list, or a list of "name=val"
@@ -176,6 +176,8 @@ struct nvmem_device *devm_nvmem_register(struct device *dev,
 
 int nvmem_add_one_cell(struct nvmem_device *nvmem,
 		       const struct nvmem_cell_info *info);
+int nvmem_layout_add_cell(struct nvmem_layout *layout,
+			  const struct nvmem_cell_info *info);
 
 int nvmem_layout_register(struct nvmem_layout *layout);
 void nvmem_layout_unregister(struct nvmem_layout *layout);
@@ -217,8 +219,8 @@ static inline int nvmem_layout_register(struct nvmem_layout *layout)
 
 static inline void nvmem_layout_unregister(struct nvmem_layout *layout) {}
 
-static inline int nvmem_add_cells_from_dt(struct nvmem_device *nvmem,
-					  struct device_node *np)
+static inline int nvmem_layout_add_cell(struct nvmem_layout *layout,
+					const struct nvmem_cell_info *info)
 {
 	return -EOPNOTSUPP;
 }

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
