Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76646606A327
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RIct/7q6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWaiemN5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aeHyTHpDfc5r/mm4wozrIbTyFd2tGj7mkMFucxh/gJs=; b=RIct/7q6M7eLZU8lSoAqmIZc/F
	iEml6FR/gvYaOu17twoYi1Zw5k9VY6NDy5w0Xd7ZNwz4fDQ7yvMAizgFXVBXQxf+LHruFnXO/iuoy
	xvOcfgG1SW4n7PLhwf6rtZ/s2FM/0qdSjD4I5jyvwPvcqK6roU6PHXxJ9x0nMF8QHPuC76VeBg33W
	f6QhE62STj4whpjD6tXKjKkYu+Nw/BbgPLmvzonPTFSri2q9t5YO6QqpyGR+fu3XooTmEvadCA1L4
	7CK2mU0oyi52Z8IEw1AaH2L2fSd/KNtOBkUX0TgSx4SDw2aHmqGvT0+O4gaEg67tzcGJdPrwISMEs
	3KREbMug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS2D-0000000DXMD-2XKQ;
	Thu, 10 Dec 2026 00:29:21 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS29-0000000DXK5-3Htg
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:29:19 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71ab5e64742so90072eaf.3
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862557; x=1797467357; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=qWaiemN5JD7XaJNBc/DBNhMErmYm7ymwOeWDmHmTKO5EhaQGCxzT3NgAiVRBRyHa6J
         MP8RUKt0p1i+/1FqfKrjK9XmQI8qYJDBdKu15nppU71ZGlyrmHDzoPhn4i2fhuyrcNf0
         V3rAsrlkJTPsDavrR6TF6FTwWZ7fLP7PEPTYab6tqDSHYD6heuhzlwwyFq4AzoXL4j3F
         pBp/75TEV5sF7niVY5lOo4YFxvV+TKH979Vkj2BoBlN/p5E0h51eYUkClMTXnvbcwMiy
         1JL6dOBtQjL+rNrOz8w2DiMI0+AA718/WF7axkeZrUlMleVWGeQDgGNbLN8n0B+Ip0/v
         1Rrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862557; x=1797467357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=Fk2K314q4u6Cj2t6dQIJnl4gdl0aPDwAsADAPusIbFW9oNiS6XtcRVeVENfR71jz1d
         r2bY7ypudDm2DfznSFwSwYL1Vs2BRh16o0Hoz1W9F43BFalUap+Ai899ry0PHa7B31NW
         8t/g5AavFxLzJ4W1ob5ps7uHRwwzdWaDh8LfvC3+KMC4rUs4UDHxK/LLHg+pzsxG/lSp
         ZW4nYQXGTBaCiBfs5SMgF8VWvDdZj9UrCVS/vQ9gLd0BYKzZGGxNCybclyf5bn3tI9kc
         IqCB2SBOIyQtAVTvsbU2hskwUZlbtmBdwI4Ts8x5Hq5H59CSLIxJ0xCgw9+Z4cGlCe3p
         3WoA==
X-Gm-Message-State: APuU4Z81hXU/JA+TlAy9hsUNfIGkAdGWIO9cV/OrTyTbcVGCCPQkYGq/
	/HMoF15T5GlucV0gSafHDd/aao0Vi/++Pc8543ORSIfJOoprpw6p3/Nl
X-Gm-Gg: AZFdTZeN5PXQHpudNPfbFqGvR6/wJB+5FOm4UCLyNCjsASqUrrQN6aa6I9GHgM+VYck
	TPxC7TbHQgYNL9xAmRmXWL7Sajh9DHDbn5kaJt3vA6sqHITR4pmQyWbCfJiZKqQytndc3mUYQs5
	nY+iZnIToIIBUYKzCFw1hP7/g171HGSsbV4+Zrn3NvqTDTZhGSIO+vvH3vEQSH0BJ0KrlpByqVd
	GXPLI607kdkf6ozt1j1DsYfjST2J6D92QSGCUYY1tTd0KJzeLOBvHKtjp9Un/AEjK2jhes/4hA8
	3/n0cvtv3F3HbRunWIVzgkQ96S2gon/ylabBVnvL8tdiv0Cot4pe+55kpMuf+VfrqzPnouM4Tf3
	Xy7gnuYQYiv21LDyMbdYQO4iCUo8p4WF1I2B+LTsFhit9CH04dKtf4Kk2IXL+aU69qiLBGmK09B
	QOuFUfRAV7Glnqxqg0auUk0CisECdX/f5S1jvZETz36yteR9JKETfTFcLPMQLp7B+/xLX/mr/ha
	QAW4Yh+dMcH5J2EWeE3OCZcVYxGKel7uJ2E2+KCiL/zJESFoHN4g7ciEp1tN5atsU2gnzfG16uz
	Q1qadvS1Af8oNho25tbAKICOq/ZUfKJU0GfhR0ZtEC8/fQMf/Sng741Qq+zZe5WipWsdZhDPIHT
	et/z2NUp1mI1ephnsjYb3I64zOQfSQYIRg8CCTsjtg56lmbW4QbaTScm7V3Klvs9m68Gihn2vDj
	G6rD6K4ORoXDXaKmXTqldrUtz6nc+OkP7Qjpyub1q2uREZ5IEYT7mZ9Xk=
X-Received: by 2002:a05:6820:8599:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71c29bcff88mr2707486eaf.48.1796862556698;
        Wed, 09 Dec 2026 16:29:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:08 -0700
Subject: [PATCH v7 5/5] mtdchar: advance OOB-only requests past the pages
 they transfer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-5-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_162917_865831_76D90357 
X-CRM114-Status: GOOD (  16.82  )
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
the data bytes. The check before the loop rejects spare bytes in a mode
that has none, so every OOB-only chunk covers at least one spare area.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index c4d4d19adaac..35fff3aa5f84 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -665,6 +665,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -684,6 +685,14 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -694,7 +703,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -718,7 +730,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -769,6 +781,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -779,6 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -788,12 +802,20 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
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
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -810,6 +832,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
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
