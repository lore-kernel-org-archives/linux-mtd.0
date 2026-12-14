Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA8460A262C
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjpmvWH/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrJimg7a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0x+/NJqH1n7zzh4YWCf1hKM6a7O75GmEpIZKk6AuUQE=; b=fjpmvWH/1q/JFRtnp2oE3eICf7
	znEB4V3HKNEGONFKFvMfhEfch4g3x5l5blwYrgN9GmbWRlJUgTXEdSdOWD/O54D/4Y+Qp6ykUNT6J
	Z9RmPt+vn/Q2f+h1jXXLEyb5XNTzUZcNTFkVqX2YGFB/GLhaevTQ1nh6quTJQZlIm563HlS0REQ53
	X4r4GyEw4ie3OALnm2COvT0NaLtnAJr+hHyoYqwTE7A493YGXMHrgNR8LLhT3kaKNsqQDESc2KBjf
	xtbUvsOmyLqWJ8GXBIPMQEmtRXzyCfrkWzKQHDpzDSJg3NmkXaVAUP3r7BHmW1BbPTO6x814xtAh4
	MVieHWXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35G-000000074Yi-0NTl;
	Mon, 14 Dec 2026 10:15:06 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35C-000000074UZ-0p4z
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:15:03 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-8643d995067so1491132a34.2
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243301; x=1797848101; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEHxr2JeSV7aCpw281KlPTdFoF3ypGmKKwWeCmjrTYg=;
        b=SrJimg7a6jU2GxuseuO90pp6NXlqnbto3YX3Wk27w1SYT6kTTfZkSsWlw1DhIuhVr9
         9EWuG3iba3MsQJjc6Yt0/MLMc7jC5JJo6nhDFuXyP+sy7BDHcI21njj3K838RGKA9/QJ
         USYiQIUX7QUdkf8jWWPHxlWELPNuMkKt9Fuw+ambvchhXfperXQd0kmfFx7AjQ41ma5T
         t/YShN98v8liwb6Ajc2UIVxxK4JDSHT6zSKukvyVn8zu2ipFiiCh7DMTq+BPKflrKXif
         5AJ9ArnwYSD0rCSCkamglyEIvKoK8cAermu1tB5r9IjDHUyPMuUcdjNSGZJscb8G75mh
         EPtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243301; x=1797848101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEHxr2JeSV7aCpw281KlPTdFoF3ypGmKKwWeCmjrTYg=;
        b=AgRVkDhRclcmxCq8Q6Ymumlm0acGIuWwkC2/28GEnjrXdUrIv8uMxT8gxWte3sPLmg
         5J9xKntrW0pfHmgE7CUCXMf4wZ5BRaOjPvthrJKK2tn85mLgMCQsfePA4tkg7K+pqvzx
         oyHVdMJtIC8Kqu1/CvoLHZ/8K02dZBSgrTthvluD7VxmNKvkH2Xa43UGI1VC9l0i1AiL
         pUfBLib+674hqYP/qBoxqThdXVjyBHvKomnCcl1+U0Rnd0/UDgK5tNHX1eozYO6bwwk0
         PMxkOEd71Gv3dhj8tKXk9KT/w131Z8rPxIgBMWxuc13bnCiItkIf6xvO5vWGQjpLbWdh
         tnYg==
X-Forwarded-Encrypted: i=1; AL+hErFNmCyQOvmyo0jbNSO1rUZ7MdgBrZJEb+/Vrnrp4bn6YiIHP8f6snx2cSL/2f3l//YlM8uCt8c1N3w=@lists.infradead.org
X-Gm-Message-State: APuU4Z/APIKZsFrZXsume0DRaC/Le650LrUfYGtV+BZ/jIgJ8wi0fEoq
	I9evgl8cylIwn6mKnwpoyQbvkQnVmJtVFScNcecR9rBgaqVz/8kC7GBG
X-Gm-Gg: AZFdTZffBq6JTik+3E31Ve0YG9IVCilHxNuH8z8l5W8OQstvCoPudgzkXutlJMpNhE+
	iJ02v2dce5PQMFYDogHYMDXGtWP2gDISLC3imD6bGIL+CSk4i636v6MnXjXmYEI/MpMIq8SFKmf
	S784f7UJpLgC0L1j4tMWFGUzKDCvaK+BvfnHU9RJHkJNmsAYIuppOeGos1rxUJ6SUdHTwVP0JwB
	SARBLjRAzjdFjY2iLK8J/0wyy81MnxSLPXSwpYQmd5cG5yTUnwxxuJLHIL7UQg828tpTlVznsP3
	8pI1qYbwJ4moZ/8YHgSJAC92yqzKUDzOrEv0RR5+rpixq1yWQ+o0BxrrsJbTFu7dYC8XKO9VbxD
	fWIxN7vx7O72zL9RT+AKVQ+NTtXubGiv4C2xTZz/LAE6qqP+AVAAFwt2PNziGtfkZhkuZs+otpr
	4Mgbij4QKxHHVJ0a2T7HouN2EFyqAv+mddytqE/XOh9jI239EIM4RYXpsQjLLEfyOatrkz0rMv/
	uAfXfQftxQoOFQa4V274FU8xDSp0XsAnTU9HGeQlBzJkXsGoK+z1WCaRLuGiMq7SV+htgyd7ppR
	+K9iV4lNkEasnbcEHzydQYLiWb7NVi/hod5svnD2Nta5E5lt4ZKsOkkpymdODaiv0unFThmxnPw
	0WPTqcOUpA0X365j1+B6SzFdJr0uGFJWgg6218GyafUeXK3zA2jw1JmNGeOihFuAq5ihBfPhdTR
	SgnPQkuV/vVN5HVO8+6/DjxPzeTo+o+bS4Zxuzca6e0uQL5UGTXO1SwQFIUhDgILIcHUI3NxFO7
	2U=
X-Received: by 2002:a05:6830:2e05:b0:863:7bc2:478 with SMTP id 46e09a7af769-8646f55284bmr10654111a34.3.1797243301031;
        Mon, 14 Dec 2026 02:15:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:51 -0700
Subject: [PATCH v6 4/7] nvmem: distinguish layout cells from provider cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-4-6d0b64fc971f@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_021502_270293_9F5FEF2B 
X-CRM114-Status: GOOD (  21.89  )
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
 drivers/nvmem/core.c                 | 62 ++++++++++++++++++++++++++++--------
 drivers/nvmem/internals.h            |  2 +-
 drivers/nvmem/layouts/fixed-layout.c |  2 +-
 drivers/nvmem/layouts/onie-tlv.c     | 19 +++++------
 drivers/nvmem/layouts/sl28vpd.c      |  2 +-
 drivers/nvmem/layouts/u-boot-env.c   | 22 +++++++++----
 include/linux/nvmem-provider.h       |  8 +++--
 7 files changed, 82 insertions(+), 35 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 541af6d7bff1..000fa31e2201 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -31,6 +31,7 @@
 struct nvmem_cell_entry {
 	struct kref		refcnt;
 	int			offset;
+	struct nvmem_layout	*layout;
 	const char		*name;
 	size_t			raw_len;
 	int			bytes;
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
@@ -731,8 +726,41 @@ int nvmem_add_one_cell(struct nvmem_device *nvmem,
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
+ * On success the cell takes ownership of the reference to @info->np,
+ * if present. On failure the caller must put that reference.
+ *
+ * Context: Process context. May sleep.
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
@@ -857,7 +885,8 @@ static int nvmem_validate_keepouts(struct nvmem_device *nvmem)
 	return 0;
 }
 
-int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
+static int __nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np,
+				     struct nvmem_layout *layout)
 {
 	struct device *dev = &nvmem->dev;
 	const __be32 *addr;
@@ -901,7 +930,7 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 		if (nvmem->fixup_dt_cell_info)
 			nvmem->fixup_dt_cell_info(nvmem, &info);
 
-		ret = nvmem_add_one_cell(nvmem, &info);
+		ret = __nvmem_add_one_cell(nvmem, &info, layout);
 		kfree(info.name);
 		if (ret) {
 			of_node_put(info.np);
@@ -911,11 +940,16 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 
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
