Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA3B606A6AA
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ks9LiAmZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7NBcCr1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sVxRACMAxmV72x3YjzDFFdtucvIgAlYc//gDtFK6maU=; b=Ks9LiAmZ+Sz92FoHPGE3HzezKQ
	C0l4ZCPoNzbpvW/zzB/+Yq8+5f6siGcXrABCIh0hly0ph6jDf6Mi+uOq6Gi0JbKE3JG52a7zmAoCE
	7ABo3CDAld2ogclU3mONSNy5+CIctkzc5qGB4Yi7rDKUlPxkjhDJjRJ7I6NRSOkY4EtBEtKBB++jN
	qkoZXPmKkUZB8bQMiW+8VOqY9LZa5pGQNQr0iXHt7zabfVQKpGDjMqezlWXYT1Ydn9D6GZf0+8Vdl
	FmZQjhZB/9E/uu4JxvODuyaxY2L8eJZV34V/wzfNXykvjPEs7Pnhu9uGTfG7X4SiWzGg4nD63rvcu
	hIQeL8JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagva-00000007bTD-0asS;
	Mon, 07 Dec 2026 22:11:22 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvV-00000007bPU-24Nd
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:18 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-8629c7cc36eso2361699a34.3
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681476; x=1797286276; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwBklAeSADh9QEnJmqP1RGLWM9HfpekJuK7jAQZmSrY=;
        b=o7NBcCr1Pou+9sr2wimOTqV3Ig8B7Ezw3hgZeyEXAmQ3rcxS3QmzB67tyi5bx3ywib
         k6gTGgbu5JNa5JZNxT+UYzQq3d/mZFN8//lawTUrqny8vABjMPeDrMEeMQ/x120jf/Ax
         UMfTRw9io0B6l4d0JQ49f/lD1jKz66R+Nqr/j86MMJhCnUFfWxDYaerZBUbwYSUYP6M7
         o4+ulwVvwX363PRAulxEidiq1KcUaMd2/tsTDh1kFfSS25fgvKfjcljbUTAJVLKkWq4W
         TyTek79gPJCmbVTWYUDoPmhHzuqhMaQjx8L+SkaSXfRgJcJ8HVhFz+dMxAsVZ+w9bzHx
         qiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681476; x=1797286276;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwBklAeSADh9QEnJmqP1RGLWM9HfpekJuK7jAQZmSrY=;
        b=DSwGEI//rEli7SJ3wd15zGLUbE61dlyF7ZuNYUcgjNT8gL/94bRCZsRpMa08yN7Crt
         94trlU8ZvC3Ar3V+WaBQ+K2QhnnjOu2t36z02jn9ycN0bNv5s4zGxHe/OpmWvJuC/1VT
         27rSEkzTCsNwHxVQVQPuogRmNAE7e/yPqNkLGlFVGHm/2B6NJRzLkgk+XbaB943jci0C
         SY7aN+xi1riocsDPeSk7wKnMDneKcAa+aGojiOe4aGLacDTO42YqOJ9MxhBJTKEhP4d6
         eW+wvDPgW11qtKQt7u0g4p/nlHGKK/NXCJ6/90akt9g3mXB8K7pAmaRXTY1vNx0AhYjW
         vrEQ==
X-Forwarded-Encrypted: i=1; AL+hErEpTAKtU0vOLUnf2iY2hvMC3X7uRsbaRvi/U2jw6kNKYvyP5EYpjyOnvxPFSc8SvhPNGS891UNPS+M=@lists.infradead.org
X-Gm-Message-State: APuU4Z811IcPZCb0TLXBx0qhtGOZmOBwuouSiYn4S/CKj5scsnrMU4my
	xLFxlB8ltAY/16znbhvic8ahHxc5OhcJb16iZEuzujrNOvIOVUMZmdnk
X-Gm-Gg: AZFdTZekT6SYbDqjfOHzR9BLmCR0aQ7jdg+NeHni2LXiKoMJLsNA331k1F5AB/aeY2m
	k7YTK8sxFXb9B9icGVUYDRDzTg2fAqbZKPvf4wVOW0J5P5xLwZldO3sJ3GHQRnxrUg7YOrE7ko+
	xOE6jFUjrKlFHUSF27/GMQ5XWF8HISulAQwOBI+AAOhfUjixxl7TQ9Th0hcpKEHf+GfpoMEPJJc
	dcTii/nChE+XCE9ob2SLEGbbzx07mwupsbzfCfnI62gONhCpOshea1L4r7aMRRVHB/QY1n7YFXU
	rXduwkCwBiGaIAZYZjCpYzShkBHYeH6tJ37u2tz1DXzjLyxkGbeNo8L4xsisuO5Cy1voZSYS0Qp
	qV2cKuAIr5QBhrzwIGq8QFekQuw8CMC0dQRRoMr1/KmfcHOYmW9WP2VeJVF77Eod6bzufGoy2qR
	i1ZLeYii0HU7JIhrQs045gMZiRj/fLu/el9b9nQ8l9U63YmZ8puSwM5Y2AlKaD6FFwe05ZPmGeC
	s2Gb2GptRrYbYNi34ggAfv1PwtN3tybJ2rrM8V/YXAEdzjsu+FBT77i3lu0/UC9xyz2LaXqCjyB
	h7f76plBUD2BmDjquNAKzeL30hopz+JjrSBRbRqe+YymfK3VxKWwGcoun2k9iGUHbCarG1adQhE
	g+RWsxkJV12SbAXKhdGSC8aoUKfMkUDzwYncsAFHysFqDH36dY2ZMFISEEl4doP6iLnf+BEfevc
	gKLBNVNZ84mhyTXw/Bur88SMs4csrwfdkscooHRIgLlJq5NXefELcmXPGV7ANImH+9GFHd3clRr
	k0P
X-Received: by 2002:a05:6830:90b:b0:819:1804:d208 with SMTP id 46e09a7af769-863f89eb5cemr10858521a34.13.1796681476092;
        Mon, 07 Dec 2026 14:11:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:03 -0700
Subject: [PATCH v4 3/7] nvmem: reference cell entries independently of
 their provider list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-3-97f75ffaee6d@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_141117_570687_3E7A3289 
X-CRM114-Status: GOOD (  14.40  )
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
 drivers/nvmem/core.c | 35 +++++++++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index fa00a03f6534..0f35795e7b4c 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -29,6 +29,7 @@
 #define FLAG_COMPAT		BIT(0)
 #define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
+	struct kref		refcnt;
 	const char		*name;
 	int			offset;
 	size_t			raw_len;
@@ -56,6 +57,8 @@ static LIST_HEAD(nvmem_lookup_list);
 
 SRCU_NOTIFIER_HEAD_STATIC(nvmem_notifier);
 
+static void nvmem_cell_entry_put(struct nvmem_cell_entry *cell);
+
 static int nvmem_access_chunk(struct nvmem_device *nvmem,
 			      const struct nvmem_operations *ops,
 			      unsigned int offset, void *val, size_t bytes, bool write)
@@ -577,22 +580,30 @@ static void nvmem_sysfs_remove_cells(struct nvmem_device *nvmem)
 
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
@@ -619,6 +630,7 @@ static int nvmem_cell_entry_add(struct nvmem_cell_entry *cell)
 	scoped_guard(mutex, &nvmem_mutex) {
 		if (!rcu_access_pointer(cell->nvmem->ops))
 			return -ENODEV;
+		kref_init(&cell->refcnt);
 		list_add_tail(&cell->node, &cell->nvmem->cells);
 	}
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_CELL_ADD, cell);
@@ -786,6 +798,7 @@ nvmem_find_cell_entry_by_name(struct nvmem_device *nvmem, const char *cell_id)
 	list_for_each_entry(iter, &nvmem->cells, node) {
 		if (strcmp(cell_id, iter->name) == 0) {
 			cell = iter;
+			kref_get(&cell->refcnt);
 			break;
 		}
 	}
@@ -1437,8 +1450,10 @@ nvmem_cell_get_from_lookup(struct device *dev, const char *con_id)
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
@@ -1462,8 +1477,10 @@ nvmem_find_cell_entry_by_node(struct nvmem_device *nvmem, struct device_node *np
 	guard(mutex)(&nvmem_mutex);
 
 	list_for_each_entry(cell, &nvmem->cells, node) {
-		if (np == cell->np)
+		if (np == cell->np) {
+			kref_get(&cell->refcnt);
 			return cell;
+		}
 	}
 
 	return NULL;
@@ -1562,6 +1579,7 @@ struct nvmem_cell *of_nvmem_cell_get(struct device_node *np, const char *id)
 	cell = nvmem_create_cell(cell_entry, id, cell_index);
 	if (IS_ERR(cell)) {
 		nvmem_layout_module_put(nvmem);
+		nvmem_cell_entry_put(cell_entry);
 		nvmem_device_put(nvmem);
 	}
 
@@ -1675,6 +1693,7 @@ void nvmem_cell_put(struct nvmem_cell *cell)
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
