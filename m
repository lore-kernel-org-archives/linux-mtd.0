Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFED606A693
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 22:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=061CNlpP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICfxSWI3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/PHs6Ek+WzoVp5KhblEQA/OPWdkl+/Ed/u5whdorhnU=; b=061CNlpPtPpZDGn+HVhpEzJuyH
	trYHxuX2kWG79Kcbzy/kFQP9Mn09lt5wxAcLIj9rro1jxxdD/wQOBzlXAdYcHwXoIXdBz/oLWxnx5
	CwF1EVgkEwD8yuhaHWBnPOdLSqSAB+jlZG4ANaBBoiwFeraHFitpLD/Gg5wIJGjs7wobEm0zv0e4i
	1lhKxgwvU8LytzcOTBXt02i+IaKx4bmxEdE0KD/m7nCVM8TTOpP+/WicoO86V6HTMcXbDTN/b0K4A
	n/ySYgomC4f5Ln6dWQuW/GZnN+iX5eFS33tDWmnkfGjHb6fD+01TpNRye+93tlNVESducvYW08wFn
	VkYqAqew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KK-00000005PUm-0GwB;
	Sat, 19 Dec 2026 22:54:56 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KG-00000005PT1-27ur
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 22:54:53 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-8643d4fae53so1181247a34.2
        for <linux-mtd@lists.infradead.org>; Sat, 19 Dec 2026 14:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720891; x=1798325691; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=ICfxSWI3s0Z0qcvemisXO0bmG40sDVvCHMLQ+UcQhFEM8KnEoSYHnkIph0aX+b6cXW
         UThj7xFPsdiZ/19itCJhxSEI/NeJfkA2gYBDBe+772PyAySRlBvYTnUCZcH5HsKWPJRR
         PULz/xS36rG1KeDd3yjOlmEEqVPL16Ot9EwdyNl7E/eijX4E5TRo4YSk6LJt+w9qitnS
         RF5ev0BTkVY8Gyw7lQINr2PpBVPX1x7K9A7TkBuxchXa9Atkj8e1mXUE2Ifz4r4tue9w
         j2oGZnnUR0xdTBxSIClOaXLPCkePKTi74zr/WoCm1YjYi51pdQqeVO9tDO3y+UAc7c9X
         x2AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720891; x=1798325691;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0oyKcTtqAQeUYT2HlleGw5bxwtcSfENTvAxOAkkBok=;
        b=w6bSk7rSNJVX1bXoykybWzv6vsDtTeFxAgZYe3v2d/qdwORT49fLaim5cr39H7wUJe
         aiR9xSbm1zRLEH2NmEv994uWh0Hx6GN9OTJqcODur9ZVnn+lIltVa7+IRas4rqOvBpL6
         nTmS7wZ8KWoN00Cq2dFMXUpmHLEDeI59ZCjOj2n4+9CxjcTrSgKGt2+B34seUD0xOWZF
         Uf4d0mb63RrUqJ3ZTdhaxNQWPJwYcWwrUvPRcYYtTMiCtGBFHKwJWRAS7HX4idgg/M5m
         4o8jkYsqZG6AtXGIAFyA7LzSfzy/4irRD3Fy4ScjtMlXj7fNOr7Jdnqg2UDGc4cvlDxY
         /wNg==
X-Forwarded-Encrypted: i=1; AL+hErGKxMcXTTo/d9xlIvExyhznd/8I9HhgVEEfnjR6dd36LsMiQe5IP+/lTzgrG8e9aQwey26QGOyWxgg=@lists.infradead.org
X-Gm-Message-State: AB4q+uEuFv0JI9kqStD5UkhNMzvPKPlbp+LthNGYXVW3haRWhc8s8X2c
	CWlLSI7CsKlKfkxYlbjQ0xXIStHj9T+cd+K1StIHA18gcw5Uz/Aba8Tj
X-Gm-Gg: AZFdTZeoKjKf1YK7YUWBNjH1lpQ+JRfa5xkF//hwRcWFwRfjHm81tIyydDXBqQRuMU6
	Jo6lrf3dnbPFwGSYZIRmSg9KvOvfK4vjyVVoLWSKYXn+7xG+u08Xhl+UydZdYwTN/d2VaT1dMvR
	jysccfPeScYuG5jS6OZcsxEER4UyTAf8jgRBQSMxls1mFe013VmaNnBbVNVSjL8IdwXMJsxmtrv
	0TV6ozTflhc7RB6yv661SuTTfaaDw+qLtvW55L18WkWDQxj9f1HexUIirDsTDh3AGSvVAZddfEn
	PRJy81REeNV8bwVkAVohNGjTgi9WTzR2Ot/FAaXrBdXmCPj+6X4Bc4Aw0pcqMPZRZHPLtbP3LNT
	t3RPLwI/i+TDMRwO+tNQxGn5Rjo/pTKnYMvg02uGyAMs2BSQjYJILsFaD1yoNqwNJ9YTj9aoe00
	RkT5U5dHQFcLT/t0XSTvgPwS9OKiWW0G4KdofnyFz/FWLA6UHTRdj+WLeCvxyhjLu/E5Ntygame
	7UZo9PA40DGQibbQ235TDj5WsI/dRROuhoQk0h4hYuzWLIFNvwEaoNF64DDo0MXUhWJ89U0kSms
	liN0KB8qd6vXlhGHPbM7Il7Uwo604d/ZtQhb9kGh1b20LraWvtdeseqk2Gg1IwTCG56OOjEy3Zq
	HzY+zO804IxkhrvlyJ7pELTG/B8HcquQanjDuks116h9kwJ7witqk0IrfTteonxbb2ohuyrPQ4i
	cNNTCAFRHMwXpBHBQH1uHIZPe7BlqpIL/Hvpc3ONB/h4zAuKmTV54qKkUf9sVHjOhJAkLaXVj4O
	w4=
X-Received: by 2002:a05:6830:719c:b0:816:b03e:f9dc with SMTP id 46e09a7af769-8664e5a2aebmr1736298a34.5.1797720891410;
        Sat, 19 Dec 2026 14:54:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:42 -0700
Subject: [PATCH v8 2/6] nvmem: reference cell entries independently of
 their provider list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-2-fefead5f6833@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_145452_562885_BB35193D 
X-CRM114-Status: GOOD (  14.13  )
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
