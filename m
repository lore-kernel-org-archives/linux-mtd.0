Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C99160A2609
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Edrnf0Da;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFGB5Na/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1DKLAvR44vvlZ8b3NXjciNI7SYJSeDdqJQNFJg12j/I=; b=Edrnf0DaxJnwxLP/7zcge4A+EH
	enc8/kaZsLHzqf/hRRLEUwYms2Pyw+k6mDg9m9HSRp6nCeTUPztaYHR9LIhRrZgTlzzPblQVSR/Yc
	0STgbgfknpudvX83v7P61jNl4Ogt4RaDYTG/nySrE952J19GKex3YJ0uCHGOi7uLqE1qQBR0RTRdS
	BEjkxTU4IvB+b9Qqu/hpZB2dX3E3k8zCVyTCJPEmt2p6SU25p470uoEGbHC0TVGS+NJ9+sN0AoL+t
	apu4GgKn1M/fd2mFyAm8417pVIQNLFXJMDIjHWr3QullUaAQjeXYChJbDhfr1OhuTlK9GKzBjCQy+
	eaAbeXsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91Z-00000003Rkm-29BZ;
	Sun, 06 Dec 2026 09:59:17 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91W-00000003RjX-3ioC
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:16 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-6ddef424972so2048942eaf.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551154; x=1797155954; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYOqMDkwvPdiQMimGqAD20zR43hBSnnTUcSJkAuROIU=;
        b=tFGB5Na/RLUnV9jV8TmkNfttYOzc3Wo8WnFDywdQHxm/X+I/YjJYNf0oH2dL3fTgYc
         5aADjdvqH5xyFkGmUUl0uACFF9INHBO5rDWXtYenIyQHNwb2NItO60RV8zmOCoVZKYUA
         8TzHS3qTz0kUlDMjApBdzVLLkinvzTsnxfMdYagigAetdaiwPvE09eu0bfPU6862CMP5
         z6Oj7hvEg+Rb4Rrm1DhApMfvi5hL51b2Ok4tbYgxyHb6R3vy2BDaVIACRwApDj7KKe0G
         pw7qJIltPEyBeQAFLD89DAiGGcSVvWj6NoIocfqA0mR2wTWZYg4qsY249jkVnZz0cEXY
         xH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551154; x=1797155954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYOqMDkwvPdiQMimGqAD20zR43hBSnnTUcSJkAuROIU=;
        b=sEuSAf45gQMb7AkslfvX5ItPfryJrCgkN7t+WJHeS7FtE/X6M6t8/ejZM1jaNAV5Ea
         asoV56+I4cAaR84/cgB7IUkxrQBcTVOOOd09iT9gT0gyNv07uVpv9IeO1apqdljVKFGt
         dUk2okHI7o6PzKj+q7I1vxMmAjQEEtOZVwm0WIleJ00lhXvRDKTZYOGJJPBNydwr6K+D
         3puZPXLDG0LddUHJXG/GDoogHLmtY+ZElUfKs5dDim+F3S5UtPHs9QtE8WD8hLNVjqVd
         p5PuNz/dOIaMrhgLZFqzmmXQZg+2n0pvlPKX6JDOe9NH8UIniSLWpQb7iVIQl846XV9H
         HjUg==
X-Gm-Message-State: APuU4Z8uwcW2V83/Jc2HLMEtW0q4sm0qr1kaANRLhqcnbBvXG57scKMz
	wFKU8KmFXFFXdVcZIYbMDiUfh6m/ulMiXICkeWq5eObH3hWZN7CjSBvZ
X-Gm-Gg: AZFdTZf37tSA6gNok5D9fe5su4d3vKgEigTDNp/+63fRMOUGZVw3yxZn/5s0IUJ44qn
	+O6tMsATNZGFALX+ycZUY7btMHXYqpjtcQbGrPRLtfOAP04kjyNEmWCYSSpc+u6wtRvQ2kdRG6U
	gYz1J+MQcVqvicfJc5K3/37oiM6/Bd8ytotrE9ssMtCoBMz1BAL6qhMhboKiNVNMobpaRqDfOTB
	YK0KDSMTAqgNsDoI3FZVI5doo5xfY3GTupqLSpgf6zXOQmGHZ8W+Hjw2FDo0FaQN7C5pyaK4f5y
	Z2T+/xgDwEcKyTdXtJJV8cUUxaE5nUU5Gq8MvFbcWSeuQB8Eyg1hZFLF2qv4gvEB/+1tiyRWSmO
	nIzUwv3haZEpficlHq/svPUfKT1BaYYqjHKZPVQh57R42epLFKxSCcR7zEiCz8p0C0T23E9lu1Y
	pVUGO1+ooQyKDY3FImyCL5qZbBc+hKw83/pwZ8vDyJ6V+icRqdkiQzbvvjlZOXSGsBp23JxcA9Q
	e8+O6wugL/zQkOS7Td/VDa6wKbj0Od94sFX5RXJpknllOuNam4SIVqIHbp0WWkjoaXiispkSfEA
	oEJqipSttCu1yCLwKgXA5WPQVoEfZOTxiReHItt8X9NIIGfHReZ+7Qn4rqeJQ8fMHsuPwjxTAtd
	4bNupVevdfVuPMjOnAsSsO+n4F8fmaga2HockTqn00pjt8+JgflM07CsyXuCnNxm0U4bD9UjgD2
	k/vvOF+fuKzxZmTN3FDava83IE55xbDhBQ+2hrEvSsozdU82fBatYerdqJ8NuU77UrufM93Prs5
	8My
X-Received: by 2002:a05:6820:341b:20b0:71a:f730:32ff with SMTP id 006d021491bc7-71bf2072c8dmr4059424eaf.30.1796551153720;
        Sun, 06 Dec 2026 01:59:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:47 -0700
Subject: [PATCH v4 2/9] mtdchar: validate the full OOB range before
 splitting requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-2-5b23c7487d38@gmail.com>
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
X-CRM114-CacheID: sfid-20261206_015914_953509_6D47853F 
X-CRM114-Status: GOOD (  28.45  )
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

When MEMWRITE splits an OOB request past the end of the device, an early
chunk can program flash before a later chunk fails with -EINVAL. MEMREAD
can likewise copy part of the request to userspace. Checking each chunk
does not validate the original request.

Check the full data and OOB ranges before allocating buffers or starting
I/O. Share the mode-specific OOB range check with the MTD core. Count a
backing page's spare bytes only if the span reaches the end of that page,
even when the span starts partway through it. Compare page counts instead
of storing the device's total OOB capacity in a size_t.

For a concatenated MTD, use each member's OOB capacity in the requested
mode. Members with the same physical spare size can have different amounts
of free space in AUTO_OOB mode.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c   | 15 ++++++++++----
 drivers/mtd/mtdconcat.c | 17 ++++++++++++++++
 drivers/mtd/mtdcore.c   | 37 ++++++++++++++++++++---------------
 drivers/mtd/mtdcore.h   | 52 +++++++++++++++++++++++++++++++++++++++++++++----
 include/linux/mtd/mtd.h |  2 ++
 5 files changed, 99 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index d385dd67f98d..a702a3a977ab 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -573,6 +573,15 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	}
 }
 
+static bool mtdchar_req_valid(struct mtd_info *mtd, u64 start, u64 len,
+			      size_t ooblen, unsigned int mode)
+{
+	struct mtd_oob_ops ops = { .mode = mode, .ooblen = ooblen };
+
+	return start <= mtd->size && len <= mtd->size - start &&
+	       mtd_oob_range_valid(mtd, start, &ops);
+}
+
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
@@ -598,7 +607,6 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	uint8_t *datbuf = NULL, *oobbuf = NULL;
 	size_t datbuf_len, oobbuf_len;
 	int ret = 0;
-	u64 end;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -618,7 +626,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size)
+	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode))
 		return -EINVAL;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
@@ -698,7 +706,6 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -725,7 +732,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size) {
+	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode)) {
 		ret = -EINVAL;
 		goto out;
 	}
diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..51690d5a30ff 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,22 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+static struct mtd_info *concat_oob_device(struct mtd_info *mtd, u64 *start)
+{
+	struct mtd_concat *concat = CONCAT(mtd);
+	int i;
+
+	for (i = 0; i < concat->num_subdev; i++) {
+		struct mtd_info *subdev = concat->subdev[i];
+
+		if (*start < subdev->size)
+			return subdev;
+		*start -= subdev->size;
+	}
+
+	return NULL;
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -667,6 +683,7 @@ struct mtd_info *mtd_concat_create(struct mtd_info *subdev[],	/* subdevices to c
 	concat->mtd.oobavail = subdev[0]->oobavail;
 
 	subdev_master = mtd_get_master(subdev[0]);
+	concat->mtd.master.oob_device = concat_oob_device;
 	if (subdev_master->_writev)
 		concat->mtd._writev = concat_writev;
 	if (subdev_master->_read_oob)
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..af509dbf1f6c 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1650,6 +1650,25 @@ int mtd_panic_write(struct mtd_info *mtd, loff_t to, size_t len, size_t *retlen,
 }
 EXPORT_SYMBOL_GPL(mtd_panic_write);
 
+bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops)
+{
+	struct mtd_oob_ops left = *ops;
+
+	while (left.ooblen) {
+		struct mtd_oob_span span = mtd_oob_span(mtd, start);
+		size_t n = mtd_oob_span_len(&span, &left);
+
+		if (n == left.ooblen)
+			break;
+		if (!n || mtd_oob_page_offset(span.mtd, span.start + span.len))
+			return false;
+		start += span.len;
+		left.ooblen -= n;
+		left.ooboffs = 0;
+	}
+	return true;
+}
+
 static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
 			     struct mtd_oob_ops *ops)
 {
@@ -1667,22 +1686,8 @@ static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
 	if (offs < 0 || offs + ops->len > mtd->size)
 		return -EINVAL;
 
-	if (ops->ooblen) {
-		size_t maxooblen;
-
-		if (mtd_div_by_ws(offs, mtd) >=
-		    mtd_div_by_ws(mtd->size, mtd))
-			return -EINVAL;
-
-		if (ops->ooboffs >= mtd_oobavail(mtd, ops))
-			return -EINVAL;
-
-		maxooblen = ((size_t)(mtd_div_by_ws(mtd->size, mtd) -
-				      mtd_div_by_ws(offs, mtd)) *
-			     mtd_oobavail(mtd, ops)) - ops->ooboffs;
-		if (ops->ooblen > maxooblen)
-			return -EINVAL;
-	}
+	if (!mtd_oob_range_valid(mtd, offs, ops))
+		return -EINVAL;
 
 	return 0;
 }
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index 3e65f85ec39a..c25b2e25cfdf 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -1,8 +1,5 @@
 /* SPDX-License-Identifier: GPL-2.0 */
-/*
- * These are exported solely for the purpose of mtd_blkdevs.c and mtdchar.c.
- * You should not use them for _anything_ else.
- */
+/* Internal interfaces shared by the MTD core, its frontends and concat. */
 
 extern struct mutex mtd_table_mutex;
 extern struct backing_dev_info *mtd_bdi;
@@ -13,6 +10,7 @@ int del_mtd_device(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);
+bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops);
 
 static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
 {
@@ -23,6 +21,52 @@ static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
 	return mtd_mod_by_ws(addr, mtd);
 }
 
+/* A contiguous part of a device with one backing OOB geometry and policy. */
+struct mtd_oob_span {
+	struct mtd_info *mtd;
+	u64 start;
+	u64 len;
+};
+
+static inline struct mtd_oob_span mtd_oob_span(struct mtd_info *mtd, u64 start)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+	u64 len = start < mtd->size ? mtd->size - start : 0;
+
+	while (len && master->master.oob_device) {
+		start = mtd_get_master_ofs(mtd, start);
+		mtd = master->master.oob_device(master, &start);
+		if (!mtd)
+			return (struct mtd_oob_span){};
+		len = min_t(u64, len, mtd->size - start);
+		master = mtd_get_master(mtd);
+	}
+
+	return (struct mtd_oob_span){ .mtd = mtd, .start = start, .len = len };
+}
+
+/* Number of requested spare bytes addressable before the end of the span. */
+static inline size_t mtd_oob_span_len(const struct mtd_oob_span *span,
+				      struct mtd_oob_ops *ops)
+{
+	u32 avail, first, first_data;
+	u64 pages;
+
+	if (!span->len || !ops->ooblen)
+		return 0;
+	avail = mtd_oobavail(span->mtd, ops);
+	first_data = span->mtd->writesize - mtd_oob_page_offset(span->mtd, span->start);
+	if (ops->ooboffs >= avail || span->len < first_data)
+		return 0;
+
+	first = avail - ops->ooboffs;
+	pages = div_u64(span->len - first_data, span->mtd->writesize);
+	if (ops->ooblen <= first || div_u64(ops->ooblen - first - 1, avail) < pages)
+		return ops->ooblen;
+
+	return first + pages * avail;
+}
+
 struct mtd_partitions;
 
 int parse_mtd_partitions(struct mtd_info *master, const char * const *types,
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e830..6dda43f1b56a 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,7 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @oob_device: find the member of a composite MTD and translate its data offset
  *
  * This struct is embedded in mtd_info and contains master-specific
  * properties/fields. The master is the root MTD device from the MTD partition
@@ -233,6 +234,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	struct mtd_info *(*oob_device)(struct mtd_info *mtd, u64 *start);
 };
 
 struct mtd_info {

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
