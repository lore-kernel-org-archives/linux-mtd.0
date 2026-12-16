Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97417606A69C
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 00:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mmZVIoqC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0tYeApx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/PHs6Ek+WzoVp5KhblEQA/OPWdkl+/Ed/u5whdorhnU=; b=mmZVIoqC8UfNma0BdUWgpKWlLJ
	cBYmjSkzGbnoOx6k53u6PTVZ7vj2pYz8LPjFE/xt9FjpBYB/JKZdgnU9y7wUnYecvktbFfyb3dLu6
	H7XvAdWh3Le55nIaTAiMyi+KPRYmyOJ+/P9Rg6+m+FXFcpizHX8bgOOlq+Bzsqknw0y4AQ8ByhVeU
	fyPBrjNtAe5Vris0Uev90/cULZHiI273AgdEedk3955Tpd8xPkztHLZYEWJstdLhja24C+qQEn4Bs
	h99Xoc5wHHeySjd1bdk1D6EUKD/HR+QWUdLlgjYS2BgWYEuEUS7xnVDlsx3wpg45PWuPjz+IIistx
	PcwGYsqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDi-0000000ByJM-3um6;
	Wed, 16 Dec 2026 00:50:14 +0000
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDg-0000000ByHl-1kwH
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 00:50:13 +0000
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-48ed0b68895so946241fac.1
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 16:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382211; x=1797987011; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=d0tYeApx/xV3dp9pK8ynz0cjHatDEVQ/AO027Xeh2lcXU0yW7pT44qexePektl5SJG
         LNT70ZZAxY1nNvSOuawAJP46CIZGuERTkBxo90a2YhvnOwMIREaxQcXKr+CcPxjW73G9
         Nz8uJveFQoZqILGtfFtCLp7PYByrWi8Td7VgCp0uoB1t9UYWZYW6ey2fz9TnxvNL7CxI
         etrfKCIZfY9Q8qf8g1P1R48tCNDGmQQE/q1WMkpXb0Io+D3ALok6h45ADzMTHZoeBDtc
         i+X7JeL4NvBEp7tM6iO0ml052D7yQr8YnCm+db+6AA7FpdFZMsV0haUxqodHl8aUu+7O
         H5vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382211; x=1797987011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=0it1Kp5DNDoI4Rss9SYuoU+6kvDJxsMYYqYAp9bEJ7hjgGkZas5jRkcyji1HKeD5OS
         Ockh5qH/Uqq2ZVQgRoP4DWjEgAmkTuHnw5R3SW/RvbbP6uxjWxTpBsApWUff69PxYWNj
         JOS+2zRkQ9bJPL19+KAUJICeWA+I3jljBIp+/v9bxFwuRk/K73dm1k4cWt14NVhizEa5
         nLRSOgSvECjV1r8PrKM7nNGTqm5ZMvuCH535rtx7zhYCGQKXOwWPI6ftSUdjTbdl4mup
         2kD9Fx7CBERByPe4Dr5TYOC76hBgcq8HOgixr4V8q70x4M0g2PtFEweGIFQp1MZudtCw
         z/hQ==
X-Forwarded-Encrypted: i=1; AL+hErFHg7cXXeSTrSw64s5n1ptuDPjZG0Gi03MIRQ4TNg+Yo5RgT+f15bYhFOcRG3Xq+46LIqTjPgpK1uY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFIeE0+hsDzduZuoUq6bDCRx9DWWYC8yVURyEpS1WfKd6FlqSQb
	TguAbnWD6d6hfndsEYlq7vGMT4/iNEJs7/9LiaFWKODBGaVHfCWTwVJY
X-Gm-Gg: AZFdTZdhwhrexEDFz6ul8WUU7aQqzbg2N93hQDOCiMhqa9OyXec9PzhsXlvOx457zZK
	ixCJSpaV7VktrRg5VZCK8dKwK9mQu9oO9Kwrof03M9Fi6vlJ6UYYMpw7dY7oiH/nHjbbPzTxB6n
	aMsPI8rOt2HqG44pgnRZ7tWWecvDtEyGJeJ850r9UhUqug4Iis/z/cjG/G+iu+dadogTR2xiUdi
	dDVYCIKHp1uM96nZQHEkKvVEAVkLDbrtFxeubPHpcqkb0dZXQOllSL7jQ0NU1wgWMFwbirIglc5
	JZB/jUg3gZupbVAAWtnDJ+vzEZrHDhkOwbn07f5utjQ4//Me+p/0Vl3K2FY8mfrXIuFp5MzNpF1
	UyYgwPQqnixiPm6wTUYMJoU//LZTwY0a1RDs1uY7lEwTOA9b7M2YRNVGij8qhRedON7g3WL4G7K
	CSVu4j6140haAYulnVEK2MMaJaxPBVaUISmtlxlPZR3R+F7SKUOnsA/NbOoMpM+MAbOeUECouki
	kk443GrhIqvzN/hAHnaTd/2Xv2WH+fQ0fJzNtCKZsTqeaaYm0vMD5lFmiA8JpiwNMP4oPqoK0Zl
	C8scpzlLL6ivvxcNlvUt+tA/KrN34rYWYQC7yhUG2aVu/A4ZWEwJrRfO81/AfiKaDoLSyQckg5y
	zrB2VEtxKitc0bU3ByWdTYr8WmoSNfFotnoQ+mMmH9Sl78/IBHkEUjVE9/dtB2NGzOAhiFasHL8
	eXT3/7hv1wzVHcoT/mGl3FMrY2/bzwNGw0xBL6TaUmMirxFPlOSfUESPk/B7qnjqrNj7aXlRVH4
	hR3q3h4STs3WeNDMipIuVXktg==
X-Received: by 2002:a05:6871:431b:b0:503:f0f5:fd12 with SMTP id 586e51a60fabf-508c217fbd2mr1417882fac.21.1797382211464;
        Tue, 15 Dec 2026 16:50:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:03 -0700
Subject: [PATCH v7 2/6] nvmem: reference cell entries independently of
 their provider list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-2-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_165012_474178_9442F27E 
X-CRM114-Status: GOOD (  14.21  )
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
 drivers/nvmem/core.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index a6b558f22231..1f093c5815a8 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -28,8 +28,9 @@
 #define FLAG_COMPAT		BIT(0)
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
-	const char		*name;
+	struct kref		refcnt;
 	int			offset;
+	const char		*name;
 	size_t			raw_len;
 	int			bytes;
 	int			bit_offset;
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
