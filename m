Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72B960A2613
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AsSrTCEe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+gX801o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R1O9U4Av+OEbpHZWgRGfP6S7e+IiO+MT6It9N8uZ5iI=; b=AsSrTCEeY/j6RtTzHiT3Frv9Fj
	Ln2bfLWYj0Gvb5Kgwq3LUqDhJ7OhKc+cT5pP2aIQy6y5qzDfSAKmEHApKFcX4hXw+bh8dvT1Ld3yG
	w86zGJ5kgA/O69A+UUXT+rsuuF0NjBGIKp9K1GnR3WSvYl8/TjmgpmB5eNRPiCH9mtHUBitY+4PB8
	OS+qFktKptMJ9rKB3nNRhpcxWFgBXwiQIsA7EsDhyb1a/0TQ7bgGn/Fd/aAQkXdLkP+eZM1v5qB0C
	KLRprTGWuxBozDrzBoTmI5N0lLFq/Rj6c3M22X6+UlwdE8qZmEqJ9hLoJqS/0HFdn/n5ASf8HeWzS
	KsxLAOyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91e-00000003Ro3-1flw;
	Sun, 06 Dec 2026 09:59:22 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91b-00000003Rlp-3djM
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:21 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-862b090e41eso1296768a34.0
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551159; x=1797155959; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywTF4Ke8LkKgY383Gp+MpIBM+2gi7lVFz5LbRcIE2/I=;
        b=d+gX801oX9Yu24Hf9MoxU0Sflet537CHtVP0xbdKNlr1pCELMod4drDsvOgDXSyeh9
         V+Jqo8Rx40ejfQaYzSra6G/y/OI+qebVqK4PgDs5MstOOTxV9LkTopBqA4diByOJTq1r
         PEOMvjvCCDYSSdsnsCyU2xYZq1xq77oS8B7Ovuodku407hIDRb3NGStgf12QdqBnqfpc
         KqK5RZKeMo55DEGbmyrcuwhJiUaNxEIpHE3eH7b3JUZaJgwpP4RAU3IVDtYIJOzL6LPc
         C5FTErC2vH0ooweq5TJhV0Lez5eb2tAKYb+oh/IwRJ0mTpbXC1Q9CovGBTEpshzlf4xX
         b0Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551159; x=1797155959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywTF4Ke8LkKgY383Gp+MpIBM+2gi7lVFz5LbRcIE2/I=;
        b=fTJt/sb0xKNXSd+ia4f05wIQGb80aBxcZODM8NSHp8kLhJYm2WIgcsEdZnkseovOWZ
         p7PRLOvnBuVMLaNlGXGeW6mFkOiDJkutcbPagfJWfxKF1oq9gtN7BveqtzD3euo0pmrc
         qKRvAhBbZFdRojjyiluUptbXtuob8AYmcm4CU5zOPbDOytbP6AaxB+46R/x8BDNBd+sq
         wWcPhPt3C79YHC+LFpp/X4xELTyPLImfzyHFBKoDMHxiMi7j1b/QpisOAkXnX9vwxyNO
         kti+pE6vve+E77i14mFlrKBAivgdYLVttHDqU7C/xcBpI4gi50H6wRDVdYj0/r14o0uf
         8t0A==
X-Gm-Message-State: APuU4Z//yNawRadPNztTuuVWlQdyhwXEksks/9sLjwmR3U0NWy/OvL18
	t4X1epyzEUq3Sk17D+f35n3SSg6qRc7oKh+xgCzyRpsrp/Di9K6ZdP5a
X-Gm-Gg: AZFdTZcAQg/HebaC4pL6kLnb8MFVWLhUKXL1rBqrT3WWIUGS4yZ33OqV4QmgtYC7wFL
	Wh+mw1sKfhSj6SoKvHl/p4yc3Neg+EjYqH0+ImQ39A7MSqBmhi9JPh8txlowMcVTo9E2AikWcL0
	0tuCIFaDPEeU2BgsbySoLreAIxN8Pgw3SIcHNjv4EkIuYyFkIeqBb767zAG/c0MQxdLu6dh17JC
	b2L6YjoiakJ0jAcQ+fpvRjX+W87sBxuA5mhfZpqZJ2+tFi/wTyCqbnA76FFnIgogChA/YY7CYoU
	QyD7UBHBYsPG5NfTFe0aOH2blUfkBE2tAKNW6yE89iMX+rnx0UsIfoGEfUAacIhKkXxLb51j5f7
	mwzdL2Ft+gVlNVIMz/5LTV0Lgj4ClP/hNPL8osRYrjSs7ntPO0azTb3ZyTOXE+xX2CJusDFUS7m
	nRkoX1w+w/R0ScZTvapnLKCauAiXMSEwRUh7+sQoYqA5Umuua2CAd3HtqhaJesi0Q8BRrIE2nu5
	1XQ/UaHiPQRIIyDLfJ7YARYEK4HFJggAgmDr4OIhQIepngUKJDh9i0qFNrEZ2ev7eD0Ap77t23a
	9YWCxp0HGhxLG3aimqFwgiTxoVsaRzbL2AUa/rjT/Anh6KmwYHiZ31xujcbMSpHE+cD24Q43Dk7
	jMfMbwtXbjHDoLqPT4M3tA2UKYxuoMxHCGoO0Mg1oQAzQzYsoDoYLcXpjIm081dEPZY+JoDYQl2
	sgN6+/08cWoWiWqCkINqzt5s6s/6GBJZUc2V+c3mloXe2hsPJZc5YQ2oA=
X-Received: by 2002:a05:6830:a8b:b0:863:959c:7994 with SMTP id 46e09a7af769-863f89152dbmr7265971a34.1.1796551159025;
        Sun, 06 Dec 2026 01:59:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:51 -0700
Subject: [PATCH v4 6/9] mtdchar: keep MEMWRITE data and OOB on their
 backing pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-6-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015919_957747_83B6AC4B 
X-CRM114-Status: GOOD (  26.35  )
X-Spam-Score: -1.9 (-)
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

A combined MEMWRITE can report success after programming only the spare
bytes that fit alongside the data. An OOB-only request can also repeat
pages because the flash offset advances only by main-data bytes.

Bound each write by the current backing member and use its page column
even after the last spare byte. With an unaligned concat boundary, using
the virtual column for a data-only continuation can turn a valid NAND
subpage write into a misaligned one after the prefix was programmed.

Finish excess OOB on subsequent pages, one at a time for raw NAND and
OneNAND. Keep the OOB buffer on the data tail of a combined write so
DiskOnChip G3 cannot use a spare area staged by a separate request.
Check the returned counts before advancing. Stop a short mixed write
if the remaining streams disagree or a retry would reprogram a page.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c                   | 60 ++++++++++++++++++---------------
 drivers/mtd/nand/onenand/onenand_base.c |  1 +
 drivers/mtd/nand/raw/nand_base.c        |  1 +
 include/linux/mtd/mtd.h                 |  2 ++
 4 files changed, 37 insertions(+), 27 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index fe875d2e5f7d..5ff2702d3ac1 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -624,18 +624,19 @@ static void mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
 }
 
 static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
-				struct mtd_oob_ops *ops, u64 data_left, u64 oob_left)
+				struct mtd_oob_ops *ops, u64 data_left, u64 oob_left,
+				bool write)
 {
 	struct mtd_info *mtd = span->mtd;
 	u32 avail, column;
 	u64 step = ops->retlen;
 
 	/* A read with only one stream left can revisit the other stream's page. */
-	if (!oob_left) {
+	if (!oob_left && (!write || !ops->oobretlen)) {
 		*start += step;
 		return true;
 	}
-	if (!data_left)
+	if (!write && !data_left)
 		step = 0;
 	column = mtd_oob_page_offset(mtd, span->start);
 	avail = mtd_oobavail(mtd, ops);
@@ -645,6 +646,9 @@ static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
 		step = max(step, pages * mtd->writesize - column);
 	}
 	if (ops->retlen != ops->len || ops->oobretlen != ops->ooblen) {
+		/* A mixed write must not program the same page twice. */
+		if (write && mtd_mod_by_ws(step + column, mtd))
+			return false;
 		/* Both remaining streams must resume at this one address. */
 		if (data_left && step != ops->retlen)
 			return false;
@@ -659,7 +663,7 @@ static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
 
 static struct mtd_oob_span mtdchar_prepare_chunk(struct mtd_info *mtd, u64 start,
 						 struct mtd_oob_ops *ops,
-						 u64 oob_left)
+						 u64 oob_left, bool write)
 {
 	struct mtd_oob_span span = mtd_oob_span(mtd, start);
 
@@ -674,6 +678,9 @@ static struct mtd_oob_span mtdchar_prepare_chunk(struct mtd_info *mtd, u64 start
 
 	mtdchar_adjust_io_lengths(span.mtd, span.start, ops, oob_left);
 	adjust_oob_length(span.mtd, span.start, ops);
+	if (write && !ops->len && ops->ooblen &&
+	    mtd_get_master(span.mtd)->master.oob_write_per_page)
+		ops->ooblen = min_t(size_t, ops->ooblen, mtd_oobavail(span.mtd, ops));
 
 	return span;
 }
@@ -717,7 +724,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			return -ENOMEM;
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -726,32 +734,22 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
+		struct mtd_oob_span span;
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
+			/* DocG3 uses NULL to select a staged spare area. */
 			.oobbuf = oobbuf,
 		};
 
-		/*
-		 * Shorten non-page-aligned, eraseblock-sized writes so that
-		 * the write ends on an eraseblock boundary.  This is necessary
-		 * for adjust_oob_length() to properly handle non-page-aligned
-		 * writes.
-		 */
-		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
-
-		/*
-		 * For writes which are not OOB-only, adjust the amount of OOB
-		 * data written according to the number of data pages written.
-		 * This is necessary to prevent OOB data from being skipped
-		 * over in data+OOB writes requiring multiple mtd_write_oob()
-		 * calls to be completed.
-		 */
-		adjust_oob_length(mtd, req.start, &ops);
+		span = mtdchar_prepare_chunk(mtd, req.start, &ops, req.ooblen, true);
+		if (!ops.len && !ops.ooblen) {
+			ret = -EINVAL;
+			break;
+		}
 
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
@@ -762,13 +760,21 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		ret = mtd_write_oob(mtd, req.start, &ops);
 		if (ret)
 			break;
+		if ((!ops.retlen && !ops.oobretlen) ||
+		    ops.retlen > ops.len || ops.oobretlen > ops.ooblen) {
+			ret = -EIO;
+			break;
+		}
 
-		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
 		req.ooblen -= ops.oobretlen;
 		usr_oob += ops.oobretlen;
+		if (!mtdchar_next_offset(&span, &req.start, &ops, req.len, req.ooblen, true)) {
+			ret = -EIO;
+			break;
+		}
 	}
 
 	kvfree(datbuf);
@@ -850,7 +856,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.stats = &stats,
 		};
 
-		span = mtdchar_prepare_chunk(mtd, from, &ops, req.ooblen);
+		span = mtdchar_prepare_chunk(mtd, from, &ops, req.ooblen, false);
 		if (!ops.len && !ops.ooblen) {
 			ret = -EINVAL;
 			break;
@@ -889,7 +895,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		req.ooblen -= ops.oobretlen;
 		usr_oob += ops.oobretlen;
-		if (!mtdchar_next_offset(&span, &from, &ops, req.len, req.ooblen)) {
+		if (!mtdchar_next_offset(&span, &from, &ops, req.len, req.ooblen, false)) {
 			if (!mtd_is_eccerr(ret))
 				ret = -EIO;
 			break;
diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index cfd038b5e6cd..8f1f22d3bb19 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -3902,6 +3902,7 @@ int onenand_scan(struct mtd_info *mtd, int maxchips)
 	mtd->_unpoint = NULL;
 	mtd->_read_oob = onenand_read_oob;
 	mtd->_write_oob = onenand_write_oob;
+	mtd->master.oob_write_per_page = true;
 	mtd->_panic_write = onenand_panic_write;
 #ifdef CONFIG_MTD_ONENAND_OTP
 	mtd->_get_fact_prot_info = onenand_get_fact_prot_info;
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index fe8c6dcc9c07..29c2098f1514 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -6430,6 +6430,7 @@ static int nand_scan_tail(struct nand_chip *chip)
 	mtd->_panic_write = panic_nand_write;
 	mtd->_read_oob = nand_read_oob;
 	mtd->_write_oob = nand_write_oob;
+	mtd->master.oob_write_per_page = true;
 	mtd->_sync = nand_sync;
 	mtd->_lock = nand_lock;
 	mtd->_unlock = nand_unlock;
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 2992bbe59b89..e96feae8c82b 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,7 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @oob_write_per_page: OOB-only writes must not cross a page boundary
  * @check_oob_write: check a write's mode and geometry without performing I/O;
  *	return 0 or a negative errno. standalone_oob means the entire request
  *	is OOB-only on this device.
@@ -237,6 +238,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	unsigned int oob_write_per_page : 1;
 	int (*check_oob_write)(struct mtd_info *mtd, u64 to,
 			       struct mtd_oob_ops *ops, bool standalone_oob);
 	struct mtd_info *(*oob_device)(struct mtd_info *mtd, u64 *start);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
