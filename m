Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F89A60A262A
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i3QRI9s4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVF1JmlZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZufyRO3qNcFUBPrpkorf5A1EmnmIfI70a1mePa2SIuY=; b=i3QRI9s4peR0bn4lm2kq4STVT3
	EseC/S9NXt1oJMovVKrsWr642Z+BlbrIF0K0nntpWkNEx7Feitin8VQhjXAapkEtS/3IoK9mz9RFf
	fstH45WYgjW02ZHuayvf5eWzTPspBig7HP1ZC8G2hdPmmfuzhU5Lya5PJQ3VjIWr37ccWTAfDAbzU
	UZwTj9nD6VchkSSMmLQOphx1Q7cRxdF0Njcf2v91kYy6to96T6Xz5vYvMQP10vb1hUIY/Z4WptBiC
	jhIrHIzv134HEhKFT6UyGwufCK/7qQjlJZak4sp9djppusTvyHfCWpUtNQ9kQ/nMPvOLPsaPV7Ky/
	As8u/4TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35F-000000074YU-46e0;
	Mon, 14 Dec 2026 10:15:05 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35A-000000074TE-2lrf
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:15:01 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-862a5b64755so1750234a34.2
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243299; x=1797848099; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN3DAvkIWMjHdTvc6ndTMKvaw0qAVsf7ptTdjYmqf0g=;
        b=fVF1JmlZnYa9F8/3i4fgpXe0Q9tOHg/cczybTCcSgFL69me30m0KAKUXwKnvoxHShd
         gdT2yyS3gG/GpemzPX+w67DxARX3LEy3wphbkqYVNGkSkvBiwI/x+eSazxAdoD+q6mgf
         NTd6j7nBnH+QdMjtgtwu1atv2xp0+fZDp7D1zsjXS0eG3I7pMVjoiZJzGBI7r6lURWGV
         DWGZfCKgFUDSMqPr3lt2LOzapqWtI88kCIm2TTV92+zV1xdzFT/79AR8D5zRhabGE9mv
         0wJ8s8x/EHtUrz5hKNhUA3WiLcaNhCimoqYH/VgZpoSlQJjyDYui4nc8DY64alE1YA8u
         X8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243299; x=1797848099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UN3DAvkIWMjHdTvc6ndTMKvaw0qAVsf7ptTdjYmqf0g=;
        b=np8nlAsc34cmul36hb/lggeb3AfdI9Y66/+6bFZiqpon+iqRf98T3Mk9QdmQ5nCf4B
         zczRTKXozsWdFXZEI+p2YXvzGUG0X1mwfclvlv1owE5Bg3JyGrrQZbDNrtgvBn9FStnj
         YoZ8UP7EAilfPhtGiWaxqwqYJKmII4aY9EAk08Agn7ueeqbh/Bj0BksnuCrNKQo4FZSt
         5w1L9o5ka4/FxXvnXo40EAp/YpJ0U9lMvpDTkhC6DapRGwq6ygPQup9py+N09H2i+jbr
         Gyl6vFTIeOoAv6QWqOk7A8+EZNyqJmGPwonubtr83zc0WtOannmfLrXDTw5IdPguITke
         OX0Q==
X-Forwarded-Encrypted: i=1; AL+hErFDgTPMk0ABWMFa7c18B37tVfjZCH/cB7B6vZx57o22RkfkIondJ4rSQU1cNoPPNhS970UzYlar1ao=@lists.infradead.org
X-Gm-Message-State: APuU4Z+hfx73O57i0gE/KK6H0mCmVVMKrIBdwszyWnG5kMAFcGIPmU1d
	CHchGwY97gjG/Vrkcp1Djmps1qZXKaSBu7QRc0a5dSLX6yaqQGwSw2LP
X-Gm-Gg: AZFdTZeLsn2w1OLI5nwYnQdU1zVmadQDLuxiKUMWKn87msF6/AbgOtvLtZ8D6dX/L1Z
	57302kMB/afL3r8W0FYRy1eT9JgIhAJdXrVb/tkilYMGYe8Rj+M51fJGeDHR0AlfD6tIioFKVwB
	lQHABoAKX9Z0ioUKCTjG/+p0o4ccllSItn0dIP2YriR3BQ1A6uLHjZHfjhBNyUY2/IVE2sgMFAN
	HCDCCdmADC28kP4/RXeyFyXPZ9LyACbCOkgBe0G/JNVUXO0G3n3e3QXjMqH3oc8KYNsSNwdH45+
	YrYEOZa9fNmtPN5kvq1UahkALBpsliGENt+rWPbY5KCMrFDhBv/n+ALaoeb3cbfWIA+LKFhhPsX
	ncaka42ziFsSGfNNFJZkqXkVy7V8iGL+Y1eY9WRoKrP3IWEDgknlORsigz9gVmJVcYZ4x4gypr+
	zzZus48dQsyjPSf4NZu+ft/AVMwsLH4RQFvdndoMoXDceDTloqZWn0wRmyeOS66fErPGpCyJSy6
	jExNefCrh1Dv4N+6usYazU+c8aSYQBaT/J+gycT7VN/FicDqkDmQrowc1fpNDtQBVwlMv2qCVaB
	H6sxleqrtWugzYNYfXiOh+0YLLWxUE3Vv53zNfZQu53Mr8ZzTMCLVaXE+0MPKsOUCNur/4GOxrq
	8LR3gjn+H30zeEHEywjjM3wIHg603TFQl7PSNnoavd1fk1AMi1KJL6ZPngSxVyzAU3Ja0ZCRjS3
	Xe56Vb4Lbq8K/T8IEGYADbzBC7CB4s7LMvIIDc5LAvv7J4UrYJVjAGR+YRi+ZV/EPSWImn3L5gG
	e0=
X-Received: by 2002:a05:6830:903:b0:862:c4ae:7ff4 with SMTP id 46e09a7af769-86474e76fd3mr6716245a34.3.1797243299590;
        Mon, 14 Dec 2026 02:14:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:50 -0700
Subject: [PATCH v6 3/7] nvmem: reference cell entries independently of
 their provider list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-3-6d0b64fc971f@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_021500_711088_4B1CD015 
X-CRM114-Status: GOOD (  13.88  )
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
index df1dbfc6d08c..541af6d7bff1 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -29,8 +29,9 @@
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
