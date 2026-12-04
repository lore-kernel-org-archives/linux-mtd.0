Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4700B606A330
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 05:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3y0RgnGO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1s84c9Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NHUApRJskKr+3eT/rWm+agP4b1b34f72vetJWrkbXL0=; b=3y0RgnGODOILxC4+/LsyihCNCK
	RvYv+Fly8Dal3OT1L5pykT6Qri5Wfas1P28gweeSQEmcxO0RfYAICurdWwN3y0nqdzqmIsKXcSfEl
	RIEVdZ7dSUgW6ny9KjGsP7lzp7d5ObnLcLecOKlaaqoJzT+s7whfgYzjW62rism4EgxL6RE7JJXF/
	uGPQnOtwY1RsRCqotl4RtyGYndofrGctFhbgRt07ucQx4osCAIubD83yyAh7/NjD6qUAdO8Nm115Y
	k3iYioVx3nEPBMalZmP3BosBof8iaeQ3K0ZogWN/FNSCzg9q/iyQmoW34P2bj0VGsfWvp/ATbq5ug
	nG0rakHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8G-0000000GirI-3Rm0;
	Fri, 04 Dec 2026 05:46:56 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM7y-0000000GioJ-3fuq
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 05:46:55 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so415159b3a.0
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 21:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363198; x=1796967998; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+uZoQjS1BIMRWiRpM7snGk69h3ThnDcheT6OPJs5xc=;
        b=z1s84c9QRL/8S07qP4HcFcgTeXmHYwOe3FCP8hhQdUtAEJWhTjbxyIH7d+zmC5nkQk
         ELiQOvftqxispH59cz/UM6vym5gyuczGSeNWYp98y5tp/5Pjo72XGrsRGua8sBLUSBg4
         BMsK6/x7MyA6ew7jmjhyfedJXU0q7Roiv+QGCghJyh5HnmVTTkZin3rkr9ofPTvqtwGv
         /LWEZ9rbDR78P3oktj09esmAD/loHgoBIq6RWl7d2/RnUzdfEE6SIUXz9R1KCgDO2fGA
         W2MmSVypxMqe9q2/iu+xzNCSJFHVx3jWku2d6oAHusFj1q15RKKwbPt4dGPxsXWUJ+9R
         KOiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363198; x=1796967998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+uZoQjS1BIMRWiRpM7snGk69h3ThnDcheT6OPJs5xc=;
        b=YWpuducpzujdUQU5dDI+0ooMLTF5UBZWW8/kwqZMgvGgycQ0CsIVmJ13kMigGMzFpM
         6p9p3QHkWJ15nrH7iqV+S2yRIbCNS0Hucu7xoZaxaSq7JMtGT2eTbgVBo2Z6rfZ+HnPL
         g/es+X74p3k/tXLJDHpsVCxEhLzcLGuKbX2QEdTE5oN3mFODHgYlILmwxWwysxtKKN6C
         XektXbneilrevmiE+RCCrrArhJ+j53pctVd8yJ5sjOeN9IPZb55aNE/tPAb0ifP36o4B
         qJu7X1l59enuYmJ2s4AfPzSLIQI0oAbiMzHag18uoboxCcnkNpAlDW9a8MaDOQhP+x/2
         BN+g==
X-Forwarded-Encrypted: i=1; AL+hErGUkeGBoaek0s/LOJb2xAmI99LGyX9bsUWgdVkwGYnGL9pED0UU6IQqtlSF6QVSSKHuH1J/TJMJhfg=@lists.infradead.org
X-Gm-Message-State: APuU4Z92fDwUHqAOI6YD3QmKrnU5CiLdpdvye/t78fX47XnVpMc6NCfO
	TIwQWmbych0iq10N4dNcmB3qesysumYrVeiA0906SKXGnz+OGVYQBRgG
X-Gm-Gg: AZFdTZfYDSlr1ncQ2TtJhVYJecIIWN8DoYUhjiYS4M+bS70cAXV/Faf5RSFLPYdiL5m
	SaE+mIkmiE9kUJX0T/noJAWfQLIam2KPmg3RXc64K4y3kkAJCpH03nlc9FZn3uGPAZ2YBOOxYgk
	y02ulA0uwuCAwmTX+9lYPwk7Hrk27VW2/avOBTYT8mUBzjGIpS0Ve/MUe5u3UmXJBO48WLkqP5+
	kkjFTgVa+1CM1qUkZWL5cWWNvKkAkRFzyCD17VVJXFQeNRJmx4sVhqa7LHrbpMtSFhiz2Bz3CuA
	0I3Gf++YB7P+atOQ1flret/Oy/TN02o4nfFChONrHP4aNEfixDwVuqpeGivzjma5I9Nqq5rfSxE
	r+ywzp67eBKWF6oKHGHNQqSE0pkX02T3XCG2gFr3koNqmzmSff7VY82uQhTwxHAKCRTbHBwCDDO
	NbfMftt1lLjFRPcHpu3EfjXltCvF868KwjbyGW8pXmWo3prbi6VxpNC0uRE/MFhv/S8phY1Zd3R
	MQfBQRPFzrH1CWj0mxLV+TkO+Woufkq1whUxQzYgmO/zS4D0yrANHaRk/adUIoB+n0Y0xPBajOG
	KYyHMpSwRfaXnKtuLAAWzRbhNipEavBhEw==
X-Received: by 2002:a05:6a00:e05:b0:899:632a:9613 with SMTP id d2e1a72fcca58-8de2deeffffmr1018632b3a.40.1796363197969;
        Thu, 03 Dec 2026 21:46:37 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:37 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 1/4] mtd: core: add per-device bounce buffer allocation helper
Date: Fri,  4 Dec 2026 13:46:27 +0800
Message-Id: <20261204054630.3443342-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_214654_595681_A38B53F8 
X-CRM114-Status: GOOD (  19.37  )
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
  - mtd_free_buf(): the matching release, kvfree() based.

The flag defaults to false (zero-initialized) and partitions
inherit it from their master, so a driver which does not opt in
-- on the master or any partition -- keeps today's behaviour and
can never unexpectedly receive a non-DMA-able buffer.

No functional change yet; mtdchar is converted in the following
patch.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdcore.c   | 44 +++++++++++++++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c   |  1 +
 include/linux/mtd/mtd.h | 16 +++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8f..83365c0fbf063 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -2566,6 +2566,50 @@ void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size)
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
+ * cannot be quietly broken.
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
+	return kvmalloc(*size, GFP_KERNEL);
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
index 8d10d9d2e8300..4296d255c15d8 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -368,6 +368,20 @@ struct mtd_info {
 	 */
 	bool oops_panic_write;
 
+	/*
+	 * Low-level drivers that only memcpy() the data buffers received
+	 * from the MTD layer, or which handle non-linear-map buffers
+	 * themselves (internal bounce), may set this to receive vmalloc'd
+	 * buffers, keeping the requested size intact even under heavy
+	 * memory fragmentation.
+	 *
+	 * Defaults to false: buffers always come from
+	 * mtd_kmalloc_up_to(), which gracefully shrinks the size under
+	 * fragmentation, so drivers never unexpectedly receive a buffer
+	 * that is not DMA-able.
+	 */
+	bool allows_vmalloc_bufs;
+
 	struct notifier_block reboot_notifier;  /* default mode before reboot */
 
 	/* ECC status information */
@@ -699,6 +713,8 @@ struct mtd_notifier {
 extern void register_mtd_user (struct mtd_notifier *new);
 extern int unregister_mtd_user (struct mtd_notifier *old);
 void *mtd_kmalloc_up_to(const struct mtd_info *mtd, size_t *size);
+void *mtd_alloc_buf(const struct mtd_info *mtd, size_t *size);
+void mtd_free_buf(void *buf);
 
 static inline int mtd_is_bitflip(int err) {
 	return err == -EUCLEAN;
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
