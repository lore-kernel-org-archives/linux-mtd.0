Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00987606A682
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rrE4sHsf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCUyBdqH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uZXK+c/PBk2zEpzkhYzpQgz+BXlCzia9djKiFb8FJHY=; b=rrE4sHsfppdPwfUOr7yAKFkrvl
	9MOBvg42klVxL7rv3PIvxPcnqtqW6pAmRhefo2+SdHGBJq+6yk8CP1Yx8dg36HFNndmgf5h0Tpck1
	9yR+XUiw1eIjN+KGkvhCdOIsIaDE/FUS1jo6qnabuHLeLWCEtRosngMyGRkQlWz8al/m0MYWjcuHU
	aa0Bhgtu1uM4XbAt4fLumWx2xQAEJvD7nFStot3OJHY/saTjNWZlnbWpFTz9v6O9eRGdkCfRhmK/6
	Zyl007Gwdjm9eHNCKmOw1ZJIOi/Xs3DPrqA30YPC02d40NSab2GGYMNEBxN2+s5ImupjQDX3CbPi9
	UKRtorlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcIs-00000001ixK-1Y23;
	Fri, 04 Dec 2026 23:02:58 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcI8-00000001ii1-01Lw
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:02:25 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6df5e315bd1so1436998eaf.2
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 15:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425331; x=1797030131; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
        b=MCUyBdqHIUV1D9IH1CcLeq9HK6Fm77xOwK9dgK7TRRz0Q97cce00xT3z8PnP5fcavY
         CF6Rad0HFyIj+qUVobXeLoxontAaIgUgQ9Lo8lE6/bGYSv/C1F+qhae31PjtlLyiklAa
         4FXaNfi8auTrwIZdrNBt15VWIEXt8571F8ioM/NCt9TDB8PXEBpecL9L5GBqktL/FWyE
         rZxp80R82izCZv15hk4OzpQhl+HTjfpg6ZXGfMfuUQlACoxnrs3KziFqQOa1A1Wd4BZI
         jNDv1PBqIIVD2GOQ9LNgKDC06xdfrSaLppXSpXdcHMKSoELtUzK+LByI0qVp/cF2hImA
         NVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425331; x=1797030131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
        b=Q/ksYdy14bVcCH3T9bke3hbvxFHharoTaw/a4any26zmq/sjVjZULAFzzmG0zOmQ7A
         o2MOl8M2IyCcUZ+VHJc+9JuyEhkw83ay1N+PXSHxxBcTmGs5f45d+LXZwfwrKtos/NGC
         d8r7Flroa/fjEeZpLLYXBrKXY2nRG2Pep3iEYPRWwYpWz6BoNAG7wfvruSuleNf12yUD
         af1CNGhytvu6B9kiDiYRAMOG5pLgeK3n9bBCXmesJxLyFuS1WKRXLiU9w2xp3LvmsC5v
         kKK67HIS78W8Z2tl5ytJoPFCOFCNcej/IRnMQQWtmhyDUVyHj7hTaMNX5NqksFTxIukA
         d0CQ==
X-Gm-Message-State: APuU4Z9MJqUzw0bEjqQgJsZvIXjznxtZGLa7xozxLy5ySYtvhsCYiByQ
	L/h7CNmfK3xzxDiqtKw1dX5nc2++blbRpG3WdbRfO8Xf2+G5rsSgZShF
X-Gm-Gg: AZFdTZdZGxPJjLtOiBOG7WRUIqOZEHrVKxYuKnowFCS0wp4ENcciREdNgiXwjlaWfR7
	gipsmM/Tun7DdcY8ddEFSftDr5eMnGZivVXSvu+FoPfhniFSkOHtDdPeKdybvPe4eeJNcxXGMoJ
	g2VK/+GaPXmZkbKdPBQHl2z8S3n6lLX7zT7QQWr52UI/uAutTCoSTnEobSKablOJtT14zXNZBji
	eX5Q32+usl72lyJwX813gIxgdNyvIjKNvDHKSFCSw36pFrUT5z1U5REnTP6lHHrLD4/qyFw/yPG
	K5C9qGtcM+avACWqLx/MNmkjm+z2lCH6grxG180OexGM4GPZKSI4n0y0f1hba+I6hvima/i/w1t
	H1CViAKHUHQwppbjGMt2hWR/GqTiLfMl/BT0Ks2540AgftFWuHzfB9YzEbDPw02spIxR82hPzO0
	NyWL5E4uIo1BQfS7oKqZyFtQtU3l0Scud5Iyw35VlwkKL3/57UXFwngkR5KklYSKfzRjrZakw4z
	yJE8T1+ykZzjJ9O0ayAG5LiqHGaTDOsOEJkcV7sPpTGtP7lHTSltqXyPKLEg0IxCQKecW9e8GLZ
	m5c4T1wYV107be28i8W/oVRETvEsALcmrEYZGLTQQXywHvqejk/6hgMnxQbpGKJAtr18SDxjmJF
	hOSu1hNILpaa1KX57V3Eg+nR8RZcrzYAaeotUBBDPsRB8qZzuNiL0hXrHVAUvrFW8rxHwYm/ZXf
	OUB9rV4chQ/Uf7M38EP1Hkwu2dYf7OkeZ8XtlrhJmtz3qMZHU+98splQ==
X-Received: by 2002:a05:6820:16a5:b0:6fe:a38b:cac2 with SMTP id 006d021491bc7-71bf203da93mr2972648eaf.29.1796425330800;
        Fri, 04 Dec 2026 15:02:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:02:01 -0700
Subject: [PATCH v3 4/4] mtdchar: finish OOB transfers after the data runs
 out
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-4-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150212_754670_F050FE1C 
X-CRM114-Status: GOOD (  15.48  )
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

A combined request can consume all of its data while OOB still needs
another buffer-sized chunk. The ioctl loop then stops because the user
data pointer remains non-NULL. MEMREAD reports a short OOB count and
MEMWRITE can return success without programming the remaining OOB.

Continue until both streams are exhausted. Limit combined operations to
the pages covered by their data and pass a NULL data buffer for the
remaining OOB-only operations. Advance past the pages visited by either
stream, including a final partial data page. Limit OOB-only writes to one
page, as required by the raw NAND write interface.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 41 +++++++++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 454ec3ec0c98..575fea4a6230 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -613,6 +613,20 @@ static int mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
 	return 0;
 }
 
+static u64 mtdchar_next_offset(struct mtd_info *mtd, u64 start,
+			       struct mtd_oob_ops *ops)
+{
+	u64 next = start + ops->retlen;
+	u64 pages;
+
+	if (!ops->oobretlen)
+		return next;
+
+	pages = DIV_ROUND_UP_ULL(ops->oobretlen, mtd_oobavail(mtd, ops));
+	return max(next, start - mtd_mod_by_ws(start, mtd) +
+		   pages * mtd->writesize);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -662,12 +676,12 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
 			.oobbuf = oobbuf,
 		};
 
@@ -684,6 +698,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
+		/* Raw NAND accepts only one page per OOB-only write. */
+		if (!ops.len)
+			ops.ooblen = min_t(size_t, ops.ooblen, mtd_oobavail(mtd, &ops));
+
 		/*
 		 * For writes which are not OOB-only, adjust the amount of OOB
 		 * data written according to the number of data pages written.
@@ -703,11 +721,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		if (usr_data)
-			req.start += ops.retlen;
-		else
-			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
-				     mtd->writesize;
+		req.start = mtdchar_next_offset(mtd, req.start, &ops);
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -782,13 +796,13 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
@@ -806,8 +820,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
 		if (ret)
 			break;
-		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+		adjust_oob_length(mtd, req.start, &ops);
 
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
@@ -826,11 +839,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
-		if (usr_data)
-			req.start += ops.retlen;
-		else
-			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
-				     mtd->writesize;
+		req.start = mtdchar_next_offset(mtd, req.start, &ops);
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
