Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F16606A33F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 07:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIEgqnDt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0E0sGLU9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q8+WMe8cRYzvq1DOXfDIkwD4tSkqjXEJX2P2jWW4aWw=; b=kIEgqnDtvQDXvkhKHkQsdhhowh
	POhJ7rCXICfRiQKBN/dvyeCmJM8LWhkTrcALfVUELBpFfowEirZ/A5w8dAh+viL3v/+WZHpDA/Sco
	6q9+1FutVS0DkTG4aUVr9JZjsRojqkTGFZ1++X5ZfGR8K43Fas1w1liCag68X0mzOZDycSDgSyHit
	KLH/p+aacErbLkFpLqzAscDyb79S1L+Of5eZErtVvBlTskgXLe/nslfv892B49ppkP81f+CaaoTw2
	4mCtin/jFjsZ0YfFOdXhrbCPh03L5t7NYqTCWA6V3qYSbMDoc4mQwXponh/DvHoJrJYFzlDnxzag4
	kA/ZsanQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OW-00000003M27-3TR2;
	Sun, 06 Dec 2026 07:10:48 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OU-00000003M1M-14I8
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 07:10:47 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-863bc454a85so1474655a34.1
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 23:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541045; x=1797145845; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6ihg1TKmXCFa6yUzw0WTRzuFjlB3QJX/xyAH/bMcJs=;
        b=0E0sGLU9gXPlyFFlloUMwierE6f+koU1RJSTg98QbDZE+q+mnhMQyJd54p5mxEOlY9
         +B5WwcdNdzXn0qYFnG++83Mj3MWn8EfMIwkyQ0CL3IHk4WhXPMvv5AnrTV3aFk+W6/uB
         f04rM4gLMrOwdqB/52N3RuwF4UHljLIGT2SWUyQLQmPO+530iOsopxywhJxUcb7nz/X/
         EXdbGVaxt7MQYV13rbww1yXw0CWexmPiIXOIvvwI5Lu/uaNp5ciMy8y8FSOPy3lhFjiH
         yrMNg2Wx37Op9vMZz9JcpGGIlx3w2EL6Uhftpy1IVHyadTmohGlwG2bOqnZPnrfP9xJx
         ekjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541045; x=1797145845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6ihg1TKmXCFa6yUzw0WTRzuFjlB3QJX/xyAH/bMcJs=;
        b=BbTwEOeucRGQUXDyZVqd06jeiw9nDDDFEWL89zchI1j5R+iWCNjWus27mBm+H6WEkb
         +0knTHf6qVs7Ma9A/93BcW/qxd5C9nfrYUk0MWve+o5/m8VVGL0o+ePtmqjMim7iumkj
         pi8VaF1MJ97sc8GX3Efrgdaxo6jq3NHUaRaY/Wmkz20M5XXdqjUTLByrVJuL69rKfa3v
         ghOS+ELL1WkQXcHdOHCvsb9YmpOYA/w1hrIIk/jDCtKrzyWFkkdrrm3DkQ0EVPP3ihtn
         ccSQsoDTbsjWaCCkhDZE2/cRBGd7UlhCYeKffDHnC7f7EDhGRGhbc7cBcqL38SiiQDRB
         gJIQ==
X-Gm-Message-State: APuU4Z97pN4U/meyRqam0FuMzuvRpJ0w2dFFwE0p7zYwgiOMhNUmv2iF
	LMhtf2aJC7GYHI0QkNWcU8VjNaMnrhqaInps+GY/fnggg496UiIJYfi7
X-Gm-Gg: AZFdTZehXM/r7Miq7qLksYW+2DZPBwtz+sC9WgERLV+zyV0auIrAOf/v4Sr1xZm7Lvf
	pC7PPGKPYEQFojM2lagOJks+xhhmAKUsDnzp/3hjJRwuDw8Xd9f5/bdCOJip7WBE02OM9BoYGrw
	70ShSeFfmIAaFKscnkDCqPnrPgu2bpeHS+WTf/uSIKp6et69zEr5rl0TFmMrilLGoFTwr7VQVTW
	S6JrWGMH45BcG9bRb9r9ZSvgLiqYBxtMLwPPoASLa548wo3qDNSwecVmSOVuQOkXQLoE1KaE7Bg
	bKMwItjZHkSmrUMMF03o2Cz/pk1gXFTmYDSOh50zPP0ZN6t0G3hvC6tZV6ddgcFn21X2mDz2IAp
	ZjPVVbe8q6f307ceKkYYWZU9zE7NtDZtPnZLtAc5GXdQkYOrrLloUuYOZI4sxf0UEv/G0KvUQp2
	BDklmCAbvPH8WZcdUJ1OJFiXf2T9Amd07PyA9XNcqpV9XS0pbsFPDWr5l37hsuD1O4UQZlKflJV
	WpArssnwa83hFOJ1mg5Dyuo6V193FHjZBtkwR4T1zAmaJlG6SSI0kJPT/lKV7uIFt7KuzDOr4Y8
	mjcKG2buY8+CEoLV81gWD+uE4LlH//xKEJK1VlzySzbYf1y40/AFp1jlA21iciif9qi0P9K/zbm
	V0olCKPE5HV28bbEur2w79ZVB0rFSrwo1Q/WSbUJj+7ue0ITpaTW95yi7TzsTtGEEOtU8fxByc0
	zMlNqvZfUAkxCtGuS9tt+lrAuHW08v9CxwnqNvcA/cwyLXWfb8A6NRvyESidv6Itxs8BT7w46xc
	tM=
X-Received: by 2002:a05:6830:6f09:b0:80c:d30f:97d with SMTP id 46e09a7af769-863f8a4d9bfmr6234270a34.30.1796541045257;
        Sat, 05 Dec 2026 23:10:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:34 -0700
Subject: [PATCH v2 1/5] mtd: docg3: check whole-page OOB writes in the
 selected mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-1-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_231046_312169_0B9804D4 
X-CRM114-Status: GOOD (  22.23  )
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

DiskOnChip G3 has eight free bytes in its 16-byte spare area. An
OOB-only AUTO write of all eight bytes fails. A 16-byte request
succeeds, but the driver stages and reports only the first eight bytes.

Require one page's worth of spare bytes in the selected mode for a
staged write. MEMWRITE supplies the data and OOB lengths separately:
two data pages can have spare bytes for only the first. Require a data
page for each supplied spare area, not a spare area for every data
page. Reject partial spare areas and nonzero spare offsets instead of
using the offset to index the caller's buffer.

Use staged spare bytes only when no OOB buffer was supplied. MEMWRITE
keeps its OOB buffer across chunks, so later data pages with no spare
bytes use the normal zero-filled spare area and the requested ECC mode.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 119 ++++++++++++++------------------------------
 1 file changed, 36 insertions(+), 83 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 1f0b1b0f4a83..b72b2eab5a9a 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1288,30 +1288,6 @@ static int doc_write_page(struct docg3 *docg3, loff_t to, const u_char *buf,
 	return ret;
 }
 
-/**
- * doc_guess_autoecc - Guess autoecc mode from mbd_oob_ops
- * @ops: the oob operations
- *
- * Returns 0 or 1 if success, -EINVAL if invalid oob mode
- */
-static int doc_guess_autoecc(struct mtd_oob_ops *ops)
-{
-	int autoecc;
-
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_AUTO_OOB:
-		autoecc = 1;
-		break;
-	case MTD_OPS_RAW:
-		autoecc = 0;
-		break;
-	default:
-		autoecc = -EINVAL;
-	}
-	return autoecc;
-}
-
 /**
  * doc_fill_autooob - Fill a 16 bytes OOB from 8 non-ECC bytes
  * @dst: the target 16 bytes OOB buffer
@@ -1324,9 +1300,26 @@ static void doc_fill_autooob(u8 *dst, u8 *oobsrc)
 	dst[DOC_LAYOUT_OOB_UNUSED_OFS] = oobsrc[DOC_LAYOUT_OOB_PAGEINFO_SZ];
 }
 
+static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops *ops)
+{
+	u32 avail = mtd_oobavail(mtd, ops);
+
+	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB &&
+	    ops->mode != MTD_OPS_RAW)
+		return false;
+	if (to % DOC_LAYOUT_PAGE_SIZE || ops->len % DOC_LAYOUT_PAGE_SIZE ||
+	    (ops->ooblen && (ops->ooboffs || ops->ooblen % avail)))
+		return false;
+
+	if (!ops->len)
+		return ops->ooblen == avail;
+
+	return ops->ooblen / avail <= ops->len / DOC_LAYOUT_PAGE_SIZE;
+}
+
 /**
  * doc_backup_oob - Backup OOB into docg3 structure
- * @docg3: the device
+ * @mtd: flash device
  * @to: the page offset in the chip
  * @ops: the OOB size and buffer
  *
@@ -1338,30 +1331,18 @@ static void doc_fill_autooob(u8 *dst, u8 *oobsrc)
  *
  * The only reliable way would be for userland to call doc_write_oob() with both
  * the page data _and_ the OOB area.
- *
- * Returns 0 if success, -EINVAL if ops content invalid
  */
-static int doc_backup_oob(struct docg3 *docg3, loff_t to,
-			  struct mtd_oob_ops *ops)
+static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 {
-	int ooblen = ops->ooblen, autoecc;
-
-	if (ooblen != DOC_LAYOUT_OOB_SIZE)
-		return -EINVAL;
-	autoecc = doc_guess_autoecc(ops);
-	if (autoecc < 0)
-		return autoecc;
+	struct docg3 *docg3 = mtd->priv;
 
 	docg3->oob_write_ofs = to;
-	docg3->oob_autoecc = autoecc;
-	if (ops->mode == MTD_OPS_AUTO_OOB) {
+	docg3->oob_autoecc = ops->mode != MTD_OPS_RAW;
+	if (ops->mode == MTD_OPS_AUTO_OOB)
 		doc_fill_autooob(docg3->oob_write_buf, ops->oobbuf);
-		ops->oobretlen = 8;
-	} else {
+	else
 		memcpy(docg3->oob_write_buf, ops->oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ops->oobretlen = DOC_LAYOUT_OOB_SIZE;
-	}
-	return 0;
+	ops->oobretlen = ops->ooblen;
 }
 
 /**
@@ -1372,12 +1353,12 @@ static int doc_backup_oob(struct docg3 *docg3, loff_t to,
  * @ops: the mtd oob structure
  *
  * Either write OOB data into a temporary buffer, for the subsequent write
- * page. The provided OOB should be 16 bytes long. If a data buffer is provided
- * as well, issue the page write.
+ * page. An OOB-only write supplies one page in the selected mode. If a data
+ * buffer is provided as well, issue the page write.
  * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
  * still be filled in if asked for).
  *
- * Returns 0 is successful, EINVAL if length is not 14 bytes
+ * Returns 0 on success or a negative error code.
  */
 static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 			 struct mtd_oob_ops *ops)
@@ -1386,57 +1367,29 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	int ret, autoecc, oobdelta;
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
-	size_t len, ooblen;
+	size_t len = ops->len, ooblen = ops->ooblen;
 	u8 oob[DOC_LAYOUT_OOB_SIZE];
 
-	if (buf)
-		len = ops->len;
-	else
-		len = 0;
-	if (oobbuf)
-		ooblen = ops->ooblen;
-	else
-		ooblen = 0;
-
-	if (oobbuf && ops->mode == MTD_OPS_PLACE_OOB)
-		oobbuf += ops->ooboffs;
-
 	doc_dbg("doc_write_oob(from=%lld, mode=%d, data=(%p:%zu), oob=(%p:%zu))\n",
 		ofs, ops->mode, buf, len, oobbuf, ooblen);
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_RAW:
-		oobdelta = mtd->oobsize;
-		break;
-	case MTD_OPS_AUTO_OOB:
-		oobdelta = mtd->oobavail;
-		break;
-	default:
-		return -EINVAL;
-	}
-	if ((len % DOC_LAYOUT_PAGE_SIZE) || (ooblen % oobdelta) ||
-	    (ofs % DOC_LAYOUT_PAGE_SIZE))
-		return -EINVAL;
-	if (len && ooblen &&
-	    (len / DOC_LAYOUT_PAGE_SIZE) != (ooblen / oobdelta))
+	if (!doc_oob_write_valid(mtd, ofs, ops))
 		return -EINVAL;
 
 	ops->oobretlen = 0;
 	ops->retlen = 0;
 	ret = 0;
-	if (len == 0 && ooblen == 0)
-		return -EINVAL;
-	if (len == 0 && ooblen > 0)
-		return doc_backup_oob(docg3, ofs, ops);
+	if (!len) {
+		doc_backup_oob(mtd, ofs, ops);
+		return 0;
+	}
 
-	autoecc = doc_guess_autoecc(ops);
-	if (autoecc < 0)
-		return autoecc;
+	oobdelta = mtd_oobavail(mtd, ops);
+	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
 	while (!ret && len > 0) {
 		memset(oob, 0, sizeof(oob));
-		if (ofs == docg3->oob_write_ofs)
+		if (!ops->oobbuf && ofs == docg3->oob_write_ofs)
 			memcpy(oob, docg3->oob_write_buf, DOC_LAYOUT_OOB_SIZE);
 		else if (ooblen > 0 && ops->mode == MTD_OPS_AUTO_OOB)
 			doc_fill_autooob(oob, oobbuf);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
