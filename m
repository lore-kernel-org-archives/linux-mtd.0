Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8C0606A69A
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iaR27dAG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MS/0J9gK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XHJoBrWXN7E2E6vptdgvvxZSpDQ6RPJKy8vVB7w8QsA=; b=iaR27dAG/hwgjD50pb/j+Q8hsM
	L/FUsrofHbRGN4TctLMSMLC0nYt+PBFME9BWMBKwjaIKBhpd+8c1cjuGf5MRxIOJcE7Lmafl9EqGI
	766xLvQcj1xOHUIF1OYFmY9VlYUY5otwWJa2KbV9WEslEPmL3L5jpdNyQpnK8dovgaTuaEaU70YOO
	3pQLd4IC1HZfi98172l9RwhlEz3svxA+eAwlm9urqXJxg0JgoTk5fb9PQstBnMU2za63nM/HHsI50
	exx8l1lu0w4UQnEjmO30Gov9T6/KUDBTf7Mdqx+/Pq5l4ZJwMM71xrWh0r5L5BrPAb1qitFnkYqA3
	Ao+SkbIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcIM-00000001ild-06xY;
	Fri, 04 Dec 2026 23:02:26 +0000
Received: from mail-oo1-xc36.google.com ([2607:f8b0:4864:20::c36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcI7-00000001ihu-1J7X
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:02:22 +0000
Received: by mail-oo1-xc36.google.com with SMTP id 006d021491bc7-71b0d330acfso940567eaf.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 15:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425330; x=1797030130; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
        b=MS/0J9gK/noGHlTjY04TaZCPhE0bBS9kLEw9UAteVWGz2yYewOyj3tkRoOupdVp13i
         iDVN7gS/zuqDRaC0BvxQEkINZMgnVo1rrydcoeCkjXhjnJX2SMHknEMci+9qsX4H+RLK
         NBsI7sxcaNXZ6Bie8LKrt3Gqru35NkmoNXSnja9ZPZi4EFfaXX0yF2jYJEoZ+s6zU7a0
         ZxYxYrTUuUGu4eYu2S+j8BHqwLSu+yWScWgWvzVPEhW1jucepQmwKWEohX4aRTfP1eIR
         M3/HYmHFVT8Kdn65UTDbxmDWftGbFJ0hG3IkkffzoUp9/aFW4r6j51iQbRbhhr11eEom
         0QQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425330; x=1797030130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
        b=rCpfw8NIhwGJ+h1jw020PAEhUxAExllTDe+Fv83R//030oRmeJ4yawznp0z7SJkskM
         XT2GgnXvkFPee83TTc2HmEmO3XBiHq1/VbBz5ImehOJ/LtFtv/ZX08hNH5MA9HwLBi7L
         At1mAQdLGJzMQRChqPlvzriS7pZgmISkw//YvcpmeQqrwm70DAKeV4ngjsUqPnXr7yRQ
         dHx6KFEOki/y0pLxCorZIQiFaOFZvLNQ3QeD/9Mak9EV+x5pp4UminEnXl2gZkgYiEum
         vgNwj3egmhKCyOxV3asYX1p6nGbNyGZbkUeRcEgFzGYgKWgocHwGN+JTLVjq7OEPlXrv
         j7/Q==
X-Gm-Message-State: APuU4Z9mM9oTCLDxU9I5Ft2S1wW4vyrDMhlmvxWfGTjyYfHp5QBblNv4
	jBQOtjZBeaZiCmPdjd358TQ0M/mqSTg5HCTy3g2qczTHNG2Zy7AffbLn
X-Gm-Gg: AZFdTZejz/DJpvTKyk8H5iZin3drB7ICOsJS2/GcTK8fPE1Xza6oM/bJW5plYkMtimU
	ABuBqpbHd06ZJXZwFzUUIN7a0v52qAQ7YVf8qQ6gP72ZkfiiVU8oKJgVALQ4toYDfbk7/JrqfQx
	3sueT1V1VFx7vnSgiPLX6uD4GOVRd7P3jhd9WhBQF3TrkEtIO8cB5AGPYfP0f54h1ZDJV0OBvYs
	7XuRLqr0dmlnjv2sbUznDGKIM+jv4AQhSzMbIaAWJ47zGmeIl7rsswxRLO5A1bynBrETRTNx/2D
	7ddZ3V84vrswbxPXzJ8DNvPAPxxWC0jXNGJAtOCzcPLVNMu5BVtS0n+HAzZ5JulwVOL3F28cJ4Z
	HTzexNwriHnIwpQPwUEXRiwLf+aUVFhQQZh0GEXv4l/sYgqv9ZwfR+G6HP+apcqHhnVJp9giNqi
	2URhertMPYQCu5hor3yW+kMrgir1ln5JJR24nT2WpZClj9Rh463iqoQQqrmqLYFh+0FueYUJWjh
	bzpnTGoGWMg6dV7fntwFpIEfInGc3K8X38OUE028fE1DIia3etsxM9xDZKQDZjRGXtAKaUX6oA/
	Vz7av9oYDL8bHw1GVyR8gum5YgxJ54l9wNWtUTWOONtv+R8kK8WaAoC4hQArAiajUzZ71iC4O9F
	WOkYUa2wFUj5ReiR0VqBQ9DXaFyXG0sVkUSya+MSAGvEw1npQV5AWSYXQj663Z6x9jujUpahfSJ
	+uMMFmVaG3hGQe2OdEwIx4xtkDL6zSjbw9Bl3KwlBOTSMeEHYvz8v9pg==
X-Received: by 2002:a05:6820:2904:b0:71a:ee96:b2dd with SMTP id 006d021491bc7-71bdf734501mr5517305eaf.51.1796425329543;
        Fri, 04 Dec 2026 15:02:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:02:00 -0700
Subject: [PATCH v3 3/4] mtdchar: keep OOB chunks aligned with their data
 pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-3-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150212_749463_A5788E0F 
X-CRM114-Status: GOOD (  18.54  )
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

MEMREAD and MEMWRITE advance the flash address by the data bytes
transferred. OOB-only operations transfer no data, so another buffer-sized
chunk starts at the same address and repeats pages.

Advance OOB-only requests by the number of pages transferred. Round
non-final OOB chunks down to whole pages so the next call starts at the
next page, rather than repeating a partially consumed page. Allow the
buffer to hold at least one page of OOB and reject requests when the
selected mode has no OOB capacity.

When OOB is the limiting buffer, also cap the data chunk to those same
pages. Otherwise a combined request can exhaust its data before all OOB
has been transferred.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 53 +++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 25c59cc7f097..454ec3ec0c98 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -589,6 +589,30 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
+static int mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
+				     struct mtd_oob_ops *ops, uint64_t remaining_oob)
+{
+	u32 oob_per_page = mtd_oobavail(mtd, ops);
+	u64 len;
+
+	if (!ops->ooblen)
+		return 0;
+	if (!oob_per_page)
+		return -EINVAL;
+
+	if (ops->ooblen < remaining_oob) {
+		/* Keep a page's OOB together when another chunk follows. */
+		ops->ooblen = rounddown(ops->ooblen, oob_per_page);
+		if (ops->len) {
+			len = (u64)(ops->ooblen / oob_per_page) * mtd->writesize;
+			len -= mtd_mod_by_ws(start, mtd);
+			ops->len = min_t(u64, ops->len, len);
+		}
+	}
+
+	return 0;
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -628,7 +652,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			return -ENOMEM;
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -648,13 +673,17 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
-		 * the write ends on an eraseblock boundary.  This is necessary
+		 * the write ends on a page boundary.  This is necessary
 		 * for adjust_oob_length() to properly handle non-page-aligned
 		 * writes.
 		 */
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
+		if (ret)
+			break;
+
 		/*
 		 * For writes which are not OOB-only, adjust the amount of OOB
 		 * data written according to the number of data pages written.
@@ -674,7 +703,11 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
+				     mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -739,7 +772,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -761,7 +795,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
-		 * read ends on an eraseblock boundary.  This is necessary in
+		 * read ends on a page boundary.  This is necessary in
 		 * order to prevent OOB data for some pages from being
 		 * duplicated in the output of non-page-aligned reads requiring
 		 * multiple mtd_read_oob() calls to be completed.
@@ -769,6 +803,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
+		if (ret)
+			break;
 		if (ops.len < req.len)
 			adjust_oob_length(mtd, req.start, &ops);
 
@@ -789,7 +826,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
+				     mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
