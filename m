Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84088606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 07:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p4mOZq2L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDXehFeW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gJrrF0ROfchEq1mOHO+m1x4kkNADlwRxCtlJoS3xnI4=; b=p4mOZq2LMrG8Lc2ajKgKjhQwR9
	R9QCOjsWinke1R2KujhQjuhBzyFHegdeCYCL+aXEHTKIiqOnkaPKTfwE9ZfwlQ9e6FzdnJGXIbw9R
	tbjM7sbF6DN+To/TU3VUJ+mbltcAL+h4A0Byc36elShScvMFquCD05EBDIJJCxmFzeKh77cabzEcq
	nRePowxOVhXFxhoAXnoHjR2iRjMREPtevfWh5GBu7ZyfcoZONPxoDB4ZOFKTEBY95fK3bwU1J9UaS
	X9I1BVUW9hK0LFiooa+1VZWdfIwNH8Ur2wMR16rgQtDZCCSH4lQBmosGmpV7+k9xXeKzhDZ/UVOky
	25Ng4BFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBn5-0000000B22b-40D2;
	Wed, 09 Dec 2026 07:08:39 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBmh-0000000B1x1-0sQ9
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 07:08:24 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-862b98b2e47so266735a34.2
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 23:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800094; x=1797404894; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
        b=wDXehFeWIJ1KM8OrBSL6Fyy6RBGxH2RLdhDIsbwq4mPHQ1FCME49zvTUHivR5LzIgi
         7fUoXJ6D57kpAcbags5oceOBpebMHG0Gw3zyGmRba/Eqkcfcq2OxOwjpvWKbtzhg1RZd
         9q4bzDlz5c5Y/FpJOhj9f2gRKyStwjtWY4jLAWmRorPsTuhAu7X5aUuBa9M58/g/jtlq
         nxHRhLFiXb7FgTeIHYaxqvHUgfzVBYa0RNJJboq0xv1aqXqdnakDxJMTCA+FU7VXFmvq
         Yu0SNeWtyoM2c7FoVkmaBqAdwYnDj6bzW0SYR4284gI44ty6f7mlI5KKfxtQfmJfSv6j
         eZcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800094; x=1797404894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
        b=Ms8Ec3rRMGXDZVegzdC2qM1vTU1UsX2DVwlKxajUetya2R6dqaj8i1vt21EL3AvwbM
         VVYuXzVZ82Jnj+TQQE4BbpjMvKxydmfdRUYxGpB40dWw6wJg0GMv4nlnhFSi7X4apRcb
         y9JKvKkGjq3bQeWaGUCf4oaLVYesri6ODlU6M9oI0slGXxlGitaTnjUK3Q1GKgh2/Bz1
         +rFvAXtHT/oy5JCp5nZpfxWO7mlgQwiHZusk5saeO8prUK9YhKAoUlhxskzkFB//kgY1
         Vb56S4DMnLF0vl6jz9SuZYGbD9+LTzWbSeLvRe1SOC4vJsgusxXt84ViokJVaFwOEHYh
         37jQ==
X-Gm-Message-State: APuU4Z81krJbWGtlp3z8AbIT87FYxMDJSnHe3eoDuaA2QaOA9Kw/NnMT
	wERdAAho2wNSl9oimB8Jtc7iyKvIyeNRr8IpJcCICvUok6s1JJQhuJOJ
X-Gm-Gg: AZFdTZeElpslLmqPQhUbfa7pWofrwpZlJoA+HnI84bw2+V9IfG+ApSntwfuZRxxJMlh
	0uiA35OdWYBysj5/SppDuwvT2zkdief32FzM710w7RsHnihm0cP2DgKLidQuWVVH5vFBji0yGhn
	vYezdPqof6ZmmZxLHH/PIR8w2fmv4Y8CEnFyPrXow4SYuRGUAmFERqgMoN+SxCvYsel9GrvxDXT
	i6WRaL9pkuYCCpg8nECGh2aYjFJbvPVCsMsYspljgBZkmSb05D84KMhyf1yDFred9Gx6PXOryP6
	Fq2ZB/qu3lUVkp4mAEOO8ma8Jdhaw4sRTkR6r7+GQAzJ/PDZ8pGlxsy6tav1e2KBLqzCWMhEw5D
	n3iFBs8LVRt7zVMg+Pu/S5ax8+s7cWRwuRADLicFviSqpAlSvYIkpNa/Poc+BYN4Y5YWj4Ztkl3
	qgDsCPCNdn3PetibelkUUjj5R59GhYb4ZE7kOs97rLGwAETzTaU49ZxjpRofuHEutRLuSGtGP9n
	9dF8KLR10rfxH/q+K582gVLghDg3bxMuTGzwR9dAXpZZ8v/2N6VlTeTijefwQDItdAbmhtuFiD4
	Be4G347153t2tB8J/7decZC7t7RpRoq8MFLbNuBhgVmWXQZQZWErn9R4DcQgIJ1VKip/iuVuYuK
	9RvdoEJeEe3uSd1SbGNHPje6dR59gAEJrrR2QiuQUDknVFHDKlsSEQXFsr+OUiEPT/I8Pq/PHTj
	VgX2GuyVwKyKW0WrqarPoNequCFGwiLrk8kBBYw5eaUbo4h46fFFjH23c=
X-Received: by 2002:a05:6830:3e03:b0:862:b15e:243a with SMTP id 46e09a7af769-8643c3b02a7mr1285522a34.17.1796800094012;
        Tue, 08 Dec 2026 23:08:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 00:08:04 -0700
Subject: [PATCH v5 2/2] mtdchar: advance OOB-only requests past the pages
 they transfer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-2-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_230820_760968_99E63C8A 
X-CRM114-Status: GOOD (  15.86  )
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

An OOB-only MEMREAD of more than erasesize bytes returns the spare areas
of its first pages again in place of later ones. Where OOB-only writes
can span pages, as on SPI-NAND, an OOB-only MEMWRITE of that size
programs its first pages again and never writes the spare areas of
later pages. Both ioctls report success.

The ioctls split a request into chunks of at most erasesize bytes per
buffer and advance the flash offset by the data bytes each chunk
transfers. An OOB-only request transfers no data, so every chunk starts
at the same page. With 2048-byte pages and 64 spare bytes, both 128 KiB
chunks of a 256 KiB MTD_OPS_RAW request at offset 0 cover pages 0-2047,
and pages 2048-4095 are never accessed.

Advance OOB-only requests by the pages whose spare areas each chunk
transferred, and end every chunk except the last on a page boundary, so
that the next chunk starts at the following page. MEMREAD advances a
private offset, so the start it returns to userspace still counts only
the data bytes.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 39 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index ad8d5cdb79e7..d8deb43aa27e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -646,6 +646,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -665,6 +666,15 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary. Leave modes without OOB bytes for mtd_write_oob()
+		 * to reject.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen && oob_per_page)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -675,7 +685,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -699,7 +712,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -749,6 +762,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -759,6 +773,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -768,12 +783,21 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		 * multiple mtd_read_oob() calls to be completed.
 		 */
 		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+			ops.len -= mtd_mod_by_ws(from + ops.len, mtd);
 
 		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+			adjust_oob_length(mtd, from, &ops);
+
+		/*
+		 * An OOB-only read advances by the pages whose OOB it read,
+		 * so end one that does not complete the request on a page
+		 * boundary. Leave modes without OOB bytes for mtd_read_oob()
+		 * to reject.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen && oob_per_page)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -790,6 +814,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		if (usr_data)
+			from += ops.retlen;
+		else
+			from += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
+
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
