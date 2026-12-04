Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A59F606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=flAOfPPm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbRsXfHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SHfQNbvp4xJJ/c94Xm34gPcybHKsX+/nzw7i38zT9yk=; b=flAOfPPmRS2PVlv7zJ+peqe74W
	woIXtgrNIn9BLwcRv1Ers87NntKoICg+lA0GsVXHjFot+kEQoAK1UWMaG8Y3AjgHrGz0KWGrGg2JL
	hqZInktL21U5Nf+gNXXeitfc2oMCgQyqK5jh4UH2yz1leaxNDlAjrrALcaqo7Mqjp1akCScsWPcwT
	QBTAbteYZDhv2bMS9/m4xDKkfHSAtAiNymjdpB4amr0oX+GJhOG2BgRZYKDNivJu8Izi8mekuyt1i
	atqt1hBGiIO7purBVC3GgSnaaT10OtA4BVibth/2yvxUSqICdrU4vxiX9Y2r7ICdjbjwN6l0W0Tif
	iY4nKH6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPj-0000000HKRR-0J1b;
	Fri, 04 Dec 2026 09:17:11 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPO-0000000HKL5-3Fjn
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:17:04 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso368011a91.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 01:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375809; x=1796980609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RR8Vimy36qW6LJy5Qh4FyHVSshx341j1F+xDGqVPbU=;
        b=rbRsXfHl69kcGhMiEe21rFWWDaTGCI+AAKSnefWnXbvjZy+6dkXd69QYdAnfqDFI2P
         Z8qF3IKcdbgKjJAuEqBnes5h4xyeMmYHiSLKi3bG0kcfQjT04gFmeuiFgYroOV3ExMPR
         jK6USMtB1oG9KaJZtMRBhhQDwOWT6iJiu+1C3frKs96BIcIUtCWsFm/qul4tNIzx1UBz
         zoQw4Q33X1+O59fJ/L810i9dL14pBh2azQ5NgeawtWVPz8wnlnLX1fvD/UblLDZtbrft
         JcbD7U0SuhgaAdECMCPzlctvPAOFXUcYSjfkaU1n+XpsSFhOqA7CJqDo1Na/dkz2JxVp
         rioA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375809; x=1796980609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RR8Vimy36qW6LJy5Qh4FyHVSshx341j1F+xDGqVPbU=;
        b=E0Bd3QKkRCY+1nfTwQxNUhkb0Db4EDj1jRPWyXZw+6TKG91ew1vEAvar3haFxTL+y7
         sQ2Wpikksz7VJM14ouYjFJtC/DPD9XPQ55S43OakPhmTk3mu7s6ILfsN1VANn1K0DnMy
         p3/Y9RAicZR+387wjlkZgVx/WXbGRYt77AoyN4QXTa9qJ7HwqryTucsTx3HDV+qnaOAE
         COZuyccJCJUlCeP7f0c2lqtBNmWe6QTpXipG14x3zi2khf0ruVLTvQh4CGNg1UdPInO+
         O+W5haLsVNcpecFrbZukKuA0zcN5XeMCiWVgtMp4LVNVEc44OhAyB7WRFsOXJUG1MUJA
         EYVw==
X-Forwarded-Encrypted: i=1; AL+hErHm44r7FFAGJP4yKpy+ThPBXQMSCpoUC/o8AVwMLzgbhLO37wdjxypvM+vOkEQZCbehnCQuEopknb4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+F3CjuRPyPt/DXvmtACCfyxxmSvGg/gi7licI8rHvG522++Vll
	XdbumlW8KHhqT2wDUiQHF1GJ0OpreB054xE1NaSNusUxC7VUWfX9oqsH
X-Gm-Gg: AZFdTZeV+yK0M6GxN66c2miUsKe/AAM+M5xzuZMgJWcDW4fDjTt4feCpc/A3563OL+j
	aUrakyZnPmd0qO3lpnripvbvG4oUkoWU6eQ4g2fUWQfOwc3x/Stvh1ElLAAa5BvxdI0su4n64vA
	5nqva3rYGc2s39EEb5PoyUyWVrIbFCW6r2Ow1EAIJyXw9Ix9EtgcM1kbEptyuS6hX6A6bc5jEdB
	qChZEk614oLxEYE+tQlwTu9O3/6b9slr/8ZrBIWOyurdVBtD1tPRm2GGZ3kJQX93E6yzuKAt2iY
	A3w+rDa0A9FOFL7ZDZcNytkqgiRqWVxcYlB0F0zn9QweBEQLkb7FXin7Wh1VdBc5TWp/ov4EfRN
	xRkbv5ttcvTRQpcLIsxPGrhu58m6P8dQP/hp3G7tZ2VPI3aywHdD5/v7xPRxdNFKCcoNNNoQfGt
	moDEUQXoR7K3X3vC35i98zVII6cqwEgM6K4upwipg/221C+MBTO8s9oYtmozG0KTnPjUVcsGVJ2
	2h4ZWvEVKRSPBQBj/8tlvBD9SeuEUN8p5IQmmQ+jXScRpR6hK8fS2XBvHwRV55ydtBaOcZRwz9V
	aMMh/cR8bsv8oaFgSm6zEaNWORIdOCQTaA==
X-Received: by 2002:a17:90b:2784:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b5e061cd8amr1118370a91.17.1796375809002;
        Fri, 04 Dec 2026 01:16:49 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:48 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v4 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Fri,  4 Dec 2026 17:16:37 +0800
Message-Id: <20261204091640.444442-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_011700_927316_3CB0A1AD 
X-CRM114-Status: GOOD (  19.43  )
X-Spam-Score: -2.1 (--)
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

Introduce mtd->allows_vmalloc_bufs and two helpers for the callers:

  - mtd_alloc_buf(): by default buffers come from
    mtd_kmalloc_up_to(), which gracefully reduces the size under
    fragmentation so that drivers never receive a buffer which is
    not DMA-able.  Drivers that only memcpy() the buffer, or which
    bounce it internally, may set the flag in their probe to get
    kvmalloc()'s vmalloc fallback instead, so the requested size is
    kept even when the buddy allocator is too fragmented to serve a
    contiguous block; this avoids degrading large transfers into
    many small ones.  The size reduction is intentionally not kept
    as a last resort for those devices: an allocation failure is
    reported to userspace rather than silently shrinking the
    buffer, so that the declared contract cannot be quietly broken.
    __GFP_NORETRY is passed so the vmalloc fallback does not
    invoke the OOM killer either.
  - mtd_free_buf(): the matching release, kvfree() based.

The flag defaults to false (zero-initialized) and partitions
inherit it from their master, so a driver which does not opt in
-- on the master or any partition -- keeps today's behaviour and
can never unexpectedly receive a non-DMA-able buffer.

No functional change yet; mtdchar is converted later in this series.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdcore.c   | 45 +++++++++++++++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c   |  1 +
 include/linux/mtd/mtd.h |  9 +++++++++
 3 files changed, 55 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8f..a96eb69407758 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -2566,6 +2566,51 @@ void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size)
 }
 EXPORT_SYMBOL_GPL(mtd_kmalloc_up_to);
 
+/**
+ * mtd_alloc_buf - allocate a bounce buffer for an MTD device
+ * @mtd: the MTD device the buffer will be used for
+ * @size: requested size, updated to the size actually allocated
+ *
+ * By default (see mtd->allows_vmalloc_bufs) buffers come from
+ * mtd_kmalloc_up_to(), which gracefully reduces the size under
+ * fragmentation so that drivers never receive a buffer which is not
+ * DMA-able.
+ *
+ * Drivers that declared themselves vmalloc-safe (they only memcpy()
+ * the buffer or bounce it internally) get kvmalloc()'s fallback
+ * instead, so the requested size is kept even when the buddy
+ * allocator is too fragmented to serve a contiguous block; this
+ * avoids degrading large transfers into many small ones.  The size
+ * reduction is intentionally NOT kept as a last resort for those
+ * devices: an allocation failure is reported to userspace rather
+ * than silently shrinking the buffer, so that the declared contract
+ * cannot be quietly broken.  __GFP_NORETRY is passed so the vmalloc
+ * fallback does not invoke the OOM killer either.
+ *
+ * Buffers must be released with mtd_free_buf().
+ *
+ * Returns a pointer to the allocated buffer on success; otherwise, NULL.
+ */
+void *mtd_alloc_buf(const struct mtd_info *mtd, size_t *size)
+{
+	if (!mtd->allows_vmalloc_bufs)
+		return mtd_kmalloc_up_to(mtd, size);
+
+	*size = min_t(size_t, *size, KMALLOC_MAX_SIZE);
+	return kvmalloc(*size, GFP_KERNEL | __GFP_NORETRY);
+}
+EXPORT_SYMBOL_GPL(mtd_alloc_buf);
+
+/**
+ * mtd_free_buf - release a buffer allocated with mtd_alloc_buf()
+ * @buf: buffer returned by mtd_alloc_buf()
+ */
+void mtd_free_buf(void *buf)
+{
+	kvfree(buf);
+}
+EXPORT_SYMBOL_GPL(mtd_free_buf);
+
 #ifdef CONFIG_PROC_FS
 
 /*====================================================================*/
diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe77e0..9c245ad421a55 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -75,6 +75,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 	child->oobsize = parent->oobsize;
 	child->oobavail = parent->oobavail;
 	child->subpage_sft = parent->subpage_sft;
+	child->allows_vmalloc_bufs = parent->allows_vmalloc_bufs;
 
 	child->name = name;
 	child->owner = parent->owner;
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e8300..e746c9d490041 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -368,6 +368,13 @@ struct mtd_info {
 	 */
 	bool oops_panic_write;
 
+	/*
+	 * Set if the driver can handle vmalloc'd buffers (memcpy-only
+	 * or internal bounce).  Defaults to false: buffers always come
+	 * from mtd_kmalloc_up_to().
+	 */
+	bool allows_vmalloc_bufs;
+
 	struct notifier_block reboot_notifier;  /* default mode before reboot */
 
 	/* ECC status information */
@@ -699,6 +706,8 @@ struct mtd_notifier {
 extern void register_mtd_user (struct mtd_notifier *new);
 extern int unregister_mtd_user (struct mtd_notifier *old);
 void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size);
+void *mtd_alloc_buf(const struct mtd_info *mtd, size_t *size);
+void mtd_free_buf(void *buf);
 
 static inline int mtd_is_bitflip(int err) {
 	return err == -EUCLEAN;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
