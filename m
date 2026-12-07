Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E712606A332
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wA7JVFRF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCoFGpcR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aurAk2u+5ZjKuvUGpRyGIAnFynZ3GXL664ohHznRurk=; b=wA7JVFRForeLnqLYJQv79xNydx
	bNoekCvd2UKa1oJsNJ30iKSW4rW3Te/X3pS5D2C8t61n8VWkiq4mSaRlohPCmdpJM6Z6ki5dHYqC/
	SQ2wozuQCkYF50fGu3LPqig4HRse3PT0PydaBuaftY+dboxJ0n72gIHz3nP1OekAxxg6haTiuCqOP
	okJVS3N4VOZebYgGRc4azpOwAkIKClxY5byLnfpvqCzf7FArYl3jDaTrimWJKMhX8PlV6ggPikehv
	yxttyfoBnyOgPINP6+9QHE6s9r2gHMaVmW5G/S5uwWWV/mT5JOvtmxu/iyGYLcZTtbWlMzhnQt5DG
	OSKUfL/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcM-00000004R1U-0qgY;
	Mon, 07 Dec 2026 02:38:18 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcH-00000004Qyb-2iCS
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:16 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso1275616a91.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 18:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611092; x=1797215892; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crUPK6ZVuU6oaldN4ZodE6k1F9og+5woCP8Rh4MIv2w=;
        b=CCoFGpcRxC77NxfFZ5wHY+RFVXsFBgvGiBRyQo4xxxiJ5j3DTyk1F4Q5HWFp5RLj8w
         ST5z1j/VntDu8ou14rolUPB05bO0cBvbPWvDsVPi9Q6MmWFvtunz168hICmXIMT3wPke
         GjrosqoLA63mPPDGSNA6ppXOupRusF3SyOGVr8G5N9G8Uityo3SPaW3iKqU/qJt8z+Ag
         ZUBzzZHhYHJ3BDA3goAOMX7VEGQy/ulFaYR5E1sl+HBD0sU5sawALmf1T8488Da8qM/Y
         pOin1EipLnTQmrzU5bJZN3DJiJUopnpTdjc9tY0/QvFl0BQPQaxU311XbRKU8/pUVQ2C
         k9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611092; x=1797215892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=crUPK6ZVuU6oaldN4ZodE6k1F9og+5woCP8Rh4MIv2w=;
        b=ACc6TLHYGhvGMYGdbtAI4HRmdAWhCqUAzfpRswLdvZWtLwFSNEpglsgUu2MvR+65I7
         4CTLpv3rAk+4yUPvIWwmlvM9LVfwn8Jc/jWB/uzytDPkbxV00kI6sGiuWdps7nvDFvNP
         rmJ7ZbDROwQSRtizmBwOggVAXl41lvV3QteOPPO30Yc3Ancy/Df1w2DT66OmT2NxB9s8
         /aXDnjxcyfaYJbRCNQZwlxCaP9Oq0qliK3gwgNdrwc8LYQLRjlYoso6kvLy3RkqCiAga
         Ex+5zT2wvS8Ygk+q8HfUWtrRuvBFRqjIMx5aTIt9k6lcfB7Y1+cJSs3eUxg4sxelk9jr
         lWmg==
X-Forwarded-Encrypted: i=1; AL+hErHOy2NZDfYNt2114x0PVTIqPDS53EgSwdGjQ1/HYe7kQP/5aBrBtApPR2uNxJd0S/NEB/F/Ga3BbSQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHDyhysyCTtH1ZfziIo++jq0Gwh6RAyq1Jli2INH7ZnJ7Z9TElO
	ow3y0mWFpACzV9h/LPW2xZVFs26ECzne3Ry0/Kt/7pZqyd9CnT4shDJE
X-Gm-Gg: AZFdTZf6/qikhEM4ekIgK5rwofRYRVnc3kxT2Y6IgdlTqSY5+2n1ay/0r6O/BrZLhs8
	6zCFFFkaZIqXPw/5h2Ng5L88jk0/v/wUTHzT4i9kbT1obRl5Akv11M6WUhF5cdsfmkemgS8bGpZ
	FgokC6bioC+nG0y0fL6DgqKu3EcsLXziCw/cQ6++R9T9nPkhv6zXOxZvVAdUM6TCwC4535SnJ7S
	H4SpL9GdrzVlZSRFU4ODTgJwOgOeOwdl/2AYXKfgw33X5cBRR70shCXMxtGPxIEYmeLV8x3NoXG
	5CmFJ++cjjI9ols1zc0Bq9CAIeEOBV9d4OEe4Vxfn1042IHLFB7Wxu8s/63VoW6tH2i5rXzppN5
	8T9C/p2pic9RZuiJfIKC37iRqOct+uPCkluqdH3MHTtpTR6q8yHIrd1Fpom3ZhYPZZHJY6tib5y
	i3/c6zoaM8mW5BISreFsAKfzPBLqf2lQvgqO/JJvstWfRN+pDWqsklxqCkCTb+LEs1NZ/Cmw7H7
	siZB0r4dFhQPljpKFlCJjzIxHeb6XtvbskH9pfjvP8RG54c12n/+BxOSnGkIJufAzHUS8Z9twk1
	dPUJwaRJKVwa/P1M/QNnCOqhV3gEV6c7qw==
X-Received: by 2002:a17:90b:5346:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b5e065799dmr8722032a91.49.1796611092204;
        Sun, 06 Dec 2026 18:38:12 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:11 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Mon,  7 Dec 2026 10:37:58 +0800
Message-Id: <20261207023801.1784434-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183815_562372_081F2FD3 
X-CRM114-Status: GOOD (  19.67  )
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
    invoke the OOM killer, and __GFP_NOWARN so that the failure,
    which userspace only sees as -ENOMEM, does not splatter the
    log.  Systems without an MMU have no non-contiguous fallback
    and always take the shrinking helper.
  - mtd_free_buf(): the matching release, kvfree() based.

The flag defaults to false (zero-initialized) and partitions
inherit it from their master, so a driver which does not opt in
-- on the master or any partition -- keeps today's behaviour and
can never unexpectedly receive a non-DMA-able buffer.

No functional change yet; mtdchar is converted later in this series.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdcore.c   | 47 +++++++++++++++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c   |  1 +
 include/linux/mtd/mtd.h |  9 ++++++++
 3 files changed, 57 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8f..bc51857c13801 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -2566,6 +2566,53 @@ void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size)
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
+ * DMA-able.  Systems without an MMU have no non-contiguous
+ * fallback and always use the shrinking helper.
+ *
+ * Drivers that declared themselves vmalloc-safe (they only memcpy()
+ * the buffer or bounce it internally) get kvmalloc()'s fallback
+ * instead, so the requested size is kept even when the buddy
+ * allocator is too fragmented to serve a contiguous block; this
+ * avoids degrading large transfers into many small ones.  The size
+ * reduction is intentionally NOT kept as a last resort for those
+ * devices: an allocation failure is reported to userspace rather
+ * than silently shrinking the buffer, so the declared contract
+ * cannot be quietly broken.  __GFP_NORETRY is passed so the vmalloc
+ * fallback does not invoke the OOM killer, and __GFP_NOWARN so that
+ * a failed allocation, which userspace only sees as -ENOMEM, does
+ * not splatter the log.
+ *
+ * Buffers must be released with mtd_free_buf().
+ *
+ * Return: a pointer to the allocated buffer, or NULL on failure.
+ */
+void *mtd_alloc_buf(const struct mtd_info *mtd, size_t *size)
+{
+	if (!IS_ENABLED(CONFIG_MMU) || !mtd->allows_vmalloc_bufs)
+		return mtd_kmalloc_up_to(mtd, size);
+
+	return kvmalloc(*size, GFP_KERNEL | __GFP_NOWARN | __GFP_NORETRY);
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
