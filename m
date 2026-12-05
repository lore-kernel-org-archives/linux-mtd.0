Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F06E606A6AA
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 05:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KosZ3dMT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/bRGjcA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+P945U9qT/Ej7qq3slajThJlxyUgYQkIMpd2hkJIi9k=; b=KosZ3dMTO0fk4FrHjifmSbM7pq
	7EY0XtiiuR25SxvHTFhUIuEQTcyXfrCoYZ7O6u1r6mGnT1ecXWj9tOGMTYCmplsmq2xSidyiU3Xc6
	4L9djiwyBNX+piMIDAkdanKGjuF28qUItZq0BcU3JeYpvrgOYt82uDoFThWpznBorDn/ljeVXD59D
	dEdDv+8P8ZlgwYq0Qsm/vXRplTXbpFTUa5uzQXtRfBK1aW1ihf+pIpFNpPguFjd8XG87mbwiNAozC
	mGWznk9L5V1GcNB16d3JSmvl/N9zwl8SjW1rOJ/eml+Ql8boCEwvXQCmVHxtjVhWUxpLHGnKBaSjB
	OArjjX0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieR-000000022ri-2Xym;
	Sat, 05 Dec 2026 05:49:39 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieP-000000022ql-08Uy
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 05:49:38 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8253bc5a613so1177005a34.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 21:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449776; x=1797054576; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
        b=M/bRGjcArXzZQfb/aQs5miAhW6+VPp9MlQWpF0+/YNVhG/v7vu6mx5zzxE+jzjeJQc
         44knmtbiFTuz5pIVqWFHomXZT6YDej4D8CTddtgIuS2Cd2MON6z3IGvYoSfmhHgpSa7R
         31MkkAKPdKmfPjPvdwzDqmflgwdKYgw59C7SVXSg3VeKgh6r1Bj6g5Uf5bcL6/I3nMiy
         yHJNS6yuKwVFms7Z0XNZgSwkg75eVrfP7A39JQelmSrbpyFG9R6KBnnJflBXe3P6JqlE
         pRAIuc092iLllz4a3UV8MTpWgJ/3C1nGqlz6VoLsZSZa1r3wNq809ePOzkEX10XgmAQg
         JlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449776; x=1797054576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
        b=CoZnzHE4C51qaj4VMHF6TBP64A5Ms+yUy5OGVw4B4yY54k3dl8tt71+bFuT+mQfaEI
         0C47uegzSSCf9rDoGqgw4eVNqKmLsYgexoqrd4NJKzbT0s55Rp5CXsTeJ4w9rj6mMktC
         grMD6uA0nNnDfILDvQUy3b4oepZYKq8DGZYPGhszMxwEuJtUISpJs1418kSbW+F1h3Ox
         UFjEwyQbFbN63kFdlDX3jMjnc/fCPi9YB57YmDY9tggwR7ioNAtBuiYJ5GdNERkv/yfC
         xrdsjNs6pcrCcLzEK0zHgQWODYRJE7SgAAg5TsaVpd7m+eAGQ/q+pnnMbSSF66rqwBX1
         S7lg==
X-Gm-Message-State: APuU4Z8CiCxIFrfUgRzuOIbU1IYB3CuB/1KKLZLJZx4ZW23QgPpjXy6B
	7izhvcyzMTtykD5eDdJa9iNNohp9D6S1sQZ2JwRm9JY8kbO4qj4jyWV5
X-Gm-Gg: AZFdTZcOayMTLZ9ytIql4XRFkdlPl0cPhMoSU20AsMKrg2QdYo5BWiG30hfrkg5woss
	cnEvHxaglAdiz7VqUGZEfDSg2g5a2PSUG8E01M6zpwFI4cF1Uzd2dVqQluTc7+8i4lMp6IUNoAT
	wDvsP9IdFOppd1pD+uiefCV2dLtbJUO3ax5Q9PhxPV+C2NuS7DIb1hrxshhFjRkd/1AImyiXSIX
	y9oY5l68cA035AlQpLRi+3vGEu73TRrgAsynnR6gSKIozprb1BOVEoPxcPJVq/hC3v55VkKcDI0
	q9luGPjNNuZs7x0KOT6UEeYyOMGAE4awcVzzw7SoncSbfo3GLgf2bAnueS12K89U3qnY+zJyjmc
	NDSUe6Pu7hXKeiyF8DnOGU4gpWK8zRfmEo+/QGTBm6jbB3iDDJCC+jzet0EOowvZqZ5j69DG+di
	spXA13aLJCFERaG/kRC8/Pl99mGMnh/NtrBU3hzIuz5cFn7S2dRcn4i4OM6vuX3tN5HJOTlhRs+
	UIfEycjMCwK3EuK5/Ok1VPNfZvVc6RPoyf+xJMbrzJ6fR/QM9xBJro/0A1XwVkFCOe35YBSkybD
	rBmmR5oent8sjZGBfxwXsiXW9vY+N8SGnGH3kDGeQUfV/N3FgS1PJFaf+1xdhH0VMTxyLXiEUi1
	k7Uk7O0TW20Ylinme5fsuVn3d84zF/ZBTBbOyRP1FFDSisTtWWKp5Labw6gvvC+jF3X8FZ5s6ak
	dTKvUyUaoXFdTFVe4o34uduoq51IVi/Zq5mympMaQSrjgBUcqeOSWRgHQ=
X-Received: by 2002:a05:6830:680f:b0:862:bda5:b88b with SMTP id 46e09a7af769-863f89ba341mr5277615a34.21.1796449775915;
        Fri, 04 Dec 2026 21:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:27 -0700
Subject: [PATCH 1/5] mtd: docg3: check whole-page OOB writes in the
 selected mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-1-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_214937_445319_FDA4B1EB 
X-CRM114-Status: GOOD (  22.15  )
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

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 117 +++++++++++++-------------------------------
 1 file changed, 35 insertions(+), 82 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 1f0b1b0f4a83..9617b1ebba0f 100644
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
@@ -1386,52 +1367,24 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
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

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
