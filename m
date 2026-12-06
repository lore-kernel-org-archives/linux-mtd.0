Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773B460A2605
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHijCeon;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdWfUJF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=348Wpgv+7yx6KSmEoBzQAm2WFl2fWnejw+pPlhIRaQA=; b=QHijCeon6LLaCQGaUpXJ2lzutW
	y7Ms9JbQJXLYSS3sSZJLUl/97PuAq9r7hCpXtD3dx4+/9yAFqt1WPBnaU+ovYwqVCqijU4b0paNaw
	6SR0jIdsulTcExOEUS5syIkJ+9Iw+6BLCiruaGRZoA0LkHt7QJ7I3R3MW8IWeeqgmwdwz45fmcI8X
	jP2bwvI6Oziwv2sqzg5bRcw7hFJZ2tWhmry4/ZPlaEJ9mMAfCO8Sr7ATcimlAi1xyxt5dn+hPSDin
	S/5O9gI40g8fXICTozXeEguOJ5cYQ6Xk2P1NrUXRXk8kOol8hJS9F4Rm8LvXbZDCbrFcqsc8Xe1Zx
	0odulCug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91e-00000003Rnf-0qoL;
	Sun, 06 Dec 2026 09:59:22 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91a-00000003RlB-3pUA
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:20 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-85a5455bd3cso1335015a34.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551158; x=1797155958; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUKTrRe4ipZng/H2dPUgwPnGnsJURTCHe1IJmG01mOM=;
        b=AdWfUJF2aK+u7n0ipeslJjWL5+5tx7w06yRltmntiedrr+D3foHV/PmejyV3l2gs3x
         1YyD96Zn5aJzwbLWXeoUWXj0i2NxK3mEsym6W6oEy9TY/5gG+cwgow+JMxereaMM7TpL
         77BYIWxKJVu0c1SvvnOtukLog3MhpMkwM+mgP4vbsndT2eMTUbniHmPxlki1UsviGsIO
         HUi3TftusWiGiFYcOFM+5k7IwLgXoPvZE7Bw7tZHo21aSbfk68DH24NasCAwmkwxt668
         Hv1TCsI8WsunRYyCsAVMHkM9kOi5JRF2H4NdzR5xsIdkguwN4N9dOuvpPQGhJ1tvyFxF
         tPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551158; x=1797155958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUKTrRe4ipZng/H2dPUgwPnGnsJURTCHe1IJmG01mOM=;
        b=Vnr2OIrtEORonOpXydU4Y7Gy4aCqsqmlwUOL67viVJBQgBcYz8yEcbjzwYjDLE/lUt
         TzuTTyJXpYml7G8nXwIhvD05tWvdenGwAc6zSzezeMh8YfurO3Kk802HCI+oqsJKakaA
         i14sLdv1lcQY++6noEKRpwb5bP//NQhjim0mqoBfxysonetbkyZi+91l+eAkSm9rueEX
         TWEs7FCHu7umvtlgRK1sf8Tz13x2av2UGkQtWljBABEkThtC6M+bcAWfyRMeucEfAxZh
         GQkzAEoIdSbzN0pMe5uuKp5dxIwYQS28S6qyYTCPkmG6/9E5TFBoEjbfQw4aUI/dt0Hr
         gTWg==
X-Gm-Message-State: APuU4Z9jM9fOwMbiu68nbLot0UNiJJiUa3VNo2PFSBjYHvRiv1mDnNHg
	8tS50tep0Z7+HN+Xyn/RV1Wp4ra5CFZIBJRUOy+W/8My7TYGMPSzNm5T
X-Gm-Gg: AZFdTZc5TG7Mwt7YA7Qe7G6iqICar0428wUqdoKgyafI5NgaTQTyKMvbR4UMrKR6F4v
	qWhXsyekhgsv/k/xSIRAsWEWrQzskNeWPeS32pvnTMSikb+STzREUaV6foCUOQrDyRAeH1MEVqj
	/jFjscB0wcxo6370WKSS5xOdehK/+k6B6ZDwCkBbFLkKiaVf7qPAfZVILHOGKYVHuu0RucEQsgr
	SlCBHRm4/4FNBMzxtBjIDKfyqyldsc72QoAaUcIFO/lHvNfIxrndG8e7e+LzSQ7csJXPF6dT68c
	fGYr+GbB1FoUtiFTYlhFwG+3o0Cv3ISH4uCpZnGSUDsJqAgdXz2hkVLHNS00MvDKg/XkmjqkV9V
	2z/9HON+HBuqo72cChyt38xiXHAbh6S5wTE94gkc/h14r0eY+3UXzHXvEW8/l6Lp8/reo9h/tiL
	sX7WlHnm7Pb8LSLqyo1sSzbbiacgzvL7OXDCIaMx75xyktB/e5DT4LS+yV6pht8mnvXVTUiDp4x
	hBJeWEsPsmpF/cSO6hum194xpa2N/zIywWu9/4VAifbmBD439DHyyrpDTnQikgnYu3jNV0qq087
	TQERrTV6CZ37w7EZVmdEC5udIyFvkuF9ITZT6Qm/sX0oxvAWts/YXPYgIdMWy5y6lNyzmtXqb2n
	Sd7JZGnkxTdWJ5c6hIVBiRhCTlNpJtCd0lB84RBJ1q/dpiHuRzHbYQihLeCk8XirC/BFeiBQ50A
	7HYbH42OaszU8JfUFLu6ErGf9CRjIch9ZBcM3uL4WkXNF8unKLlfmOaEjFCQtKFEsKsvO5VzhgQ
	Tvk7g==
X-Received: by 2002:a05:6830:2e04:b0:862:c089:d886 with SMTP id 46e09a7af769-863f884aa57mr8479393a34.0.1796551157747;
        Sun, 06 Dec 2026 01:59:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:50 -0700
Subject: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their backing
 pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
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
X-CRM114-CacheID: sfid-20261206_015918_999084_ABC32D4E 
X-CRM114-Status: GOOD (  20.72  )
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

A MEMREAD can return the same spare bytes twice if a chunk reads past
its last data page or if an OOB-only chunk leaves the cursor unchanged.
Conversely, readers that stop at the last data page can omit the
remaining spare areas.

Plan each chunk using the current backing device's page column and OOB
width, including when a concat member differs from the first. Stop
intermediate chunks at a whole spare area and continue until both
streams finish. Track the internal flash cursor separately from the
start returned to userspace, which advances by main-data bytes only.

After a short read, advance each userspace buffer by the byte count the
device returned for that stream, but only after both copies succeed.
Resume a single remaining stream at its own flash offset. If both streams
remain, require a common restart address. Preserve -EBADMSG if the short
read cannot resume.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 125 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 109 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 2ea54fa33cd2..fe875d2e5f7d 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -584,6 +584,12 @@ static int mtdchar_check_req(struct mtd_info *mtd, u64 start, u64 len,
 	return mtd_check_oob_range(mtd, start, &ops, write);
 }
 
+static u64 mtdchar_data_pages(struct mtd_info *mtd, u64 start, size_t len)
+{
+	return len ? 1ULL + mtd_div_by_ws(mtd_oob_page_offset(mtd, start) +
+					  (u64)len - 1, mtd) : 0;
+}
+
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
@@ -593,13 +599,85 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 	if (ops->len == 0 || ops->ooblen == 0)
 		return;
 
-	pages = mtd_div_by_ws(mtd_oob_page_offset(mtd, start) + (u64)ops->len - 1,
-			      mtd) + 1;
+	pages = mtdchar_data_pages(mtd, start, ops->len);
 	oob_per_page = mtd_oobavail(mtd, ops);
 
 	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
+static void mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
+				      struct mtd_oob_ops *ops, uint64_t remaining_oob)
+{
+	u32 oob_per_page = mtd_oobavail(mtd, ops);
+	u64 len;
+
+	if (ops->ooblen == remaining_oob)
+		return;
+
+	/* Keep a page's OOB together when another chunk follows. */
+	ops->ooblen = rounddown(ops->ooblen, oob_per_page);
+	if (ops->len) {
+		len = (u64)(ops->ooblen / oob_per_page) * mtd->writesize;
+		len -= mtd_oob_page_offset(mtd, start);
+		ops->len = min_t(u64, ops->len, len);
+	}
+}
+
+static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
+				struct mtd_oob_ops *ops, u64 data_left, u64 oob_left)
+{
+	struct mtd_info *mtd = span->mtd;
+	u32 avail, column;
+	u64 step = ops->retlen;
+
+	/* A read with only one stream left can revisit the other stream's page. */
+	if (!oob_left) {
+		*start += step;
+		return true;
+	}
+	if (!data_left)
+		step = 0;
+	column = mtd_oob_page_offset(mtd, span->start);
+	avail = mtd_oobavail(mtd, ops);
+	if (ops->oobretlen) {
+		u64 pages = DIV_ROUND_UP_ULL(ops->oobretlen, avail);
+
+		step = max(step, pages * mtd->writesize - column);
+	}
+	if (ops->retlen != ops->len || ops->oobretlen != ops->ooblen) {
+		/* Both remaining streams must resume at this one address. */
+		if (data_left && step != ops->retlen)
+			return false;
+		if (oob_left &&
+		    (ops->oobretlen % avail ||
+		     div_u64(step + column, mtd->writesize) != ops->oobretlen / avail))
+			return false;
+	}
+	*start += step;
+	return true;
+}
+
+static struct mtd_oob_span mtdchar_prepare_chunk(struct mtd_info *mtd, u64 start,
+						 struct mtd_oob_ops *ops,
+						 u64 oob_left)
+{
+	struct mtd_oob_span span = mtd_oob_span(mtd, start);
+
+	ops->len = min_t(u64, ops->len, span.len);
+	ops->ooblen = mtd_oob_span_len(&span, ops);
+	if (!span.len || (oob_left && !ops->ooblen)) {
+		ops->len = 0;
+		return span;
+	}
+	if (ops->len == mtd->erasesize)
+		ops->len -= mtd_oob_page_offset(span.mtd, span.start + ops->len);
+
+	mtdchar_adjust_io_lengths(span.mtd, span.start, ops, oob_left);
+	adjust_oob_length(span.mtd, span.start, ops);
+
+	return span;
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -709,6 +787,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
+	u64 from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -748,7 +827,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -757,28 +837,26 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	from = req.start;
+	while (req.len > 0 || req.ooblen > 0) {
+		struct mtd_oob_span span;
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
-			.oobbuf = oobbuf,
+			.datbuf = req.len ? datbuf : NULL,
+			.oobbuf = req.ooblen ? oobbuf : NULL,
 			.stats = &stats,
 		};
 
-		/*
-		 * Shorten non-page-aligned, eraseblock-sized reads so that the
-		 * read ends on an eraseblock boundary.  This is necessary in
-		 * order to prevent OOB data for some pages from being
-		 * duplicated in the output of non-page-aligned reads requiring
-		 * multiple mtd_read_oob() calls to be completed.
-		 */
-		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+		span = mtdchar_prepare_chunk(mtd, from, &ops, req.ooblen);
+		if (!ops.len && !ops.ooblen) {
+			ret = -EINVAL;
+			break;
+		}
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -788,6 +866,15 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		if (ret && !mtd_is_bitflip_or_eccerr(ret))
 			break;
+		if (ops.retlen > ops.len || ops.oobretlen > ops.ooblen) {
+			ret = -EIO;
+			break;
+		}
+		if (!ops.retlen && !ops.oobretlen) {
+			if (!mtd_is_eccerr(ret))
+				ret = -EIO;
+			break;
+		}
 
 		if (copy_to_user(usr_data, ops.datbuf, ops.retlen) ||
 		    copy_to_user(usr_oob, ops.oobbuf, ops.oobretlen)) {
@@ -795,12 +882,18 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		/* Only main data advances the start address returned to userspace. */
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
 		req.ooblen -= ops.oobretlen;
 		usr_oob += ops.oobretlen;
+		if (!mtdchar_next_offset(&span, &from, &ops, req.len, req.ooblen)) {
+			if (!mtd_is_eccerr(ret))
+				ret = -EIO;
+			break;
+		}
 	}
 
 	/*

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
