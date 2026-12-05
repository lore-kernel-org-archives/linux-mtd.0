Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC38606A334
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 06:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ANkypO7U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8BPkaiz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AruVjKYFv+JqaG+ALABPsXvCyQiK0XQvBD+5nWKby/A=; b=ANkypO7UavRR1uKCw4myDxtKwM
	CKnNLAq8Y6fs9X6CZN7UuThB7arFMBEwixFygrpeE/qO05ZJ4yFfLsFVEtFLJcMpSCBQsj37FEAjy
	/SY7LJhU4ffUHS0JFi3VWgeB36plW9vXhOxfuX7xwCdFFNnUoAejhjU2I1M/ZsxovZfHEld5NlhR/
	DJdobAo6GHbgq4+3YuDLtJ321VnO56/TOjLt/lviwug0Ag3134jDZwt4wlIlX6A1KpAOePx/QGFZk
	AWlndSa1HaAtbqQBJWO2rZEFJ6m7abypVh/Lb7+dFYDdd4/htdwxobbvVkZL2hSmjg1slprRu1BjM
	QPI1bYrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjeZ-000000025yY-2yMI;
	Sat, 05 Dec 2026 06:53:51 +0000
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjeU-000000025wp-1JSw
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 06:53:49 +0000
Received: by mail-oi1-x22c.google.com with SMTP id 5614622812f47-4a451915d8aso1313689b6e.2
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 22:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453625; x=1797058425; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MECUfGgcEd3mwb+q21PQRh4PK9kakqvDYX1Wo7faYYM=;
        b=Y8BPkaizdavlOzDGEPVyR+Dh64OBPP2tIx/WyiIrWRf77ywyW1Soxi4N04xxXtKAER
         WU+Dmo+0Pw0yhzdzmHwzNmbQhDQX61rl86Ue3Xfb+MAsPBoB+YRn8h8BCN2nSUzLbx3W
         AGutBfSPaU8UybG8wsKVdBhxs+JbXBJpkI4M3I3YddXsl//D3/kgy/PhY29cVaRLRw2y
         1w4kWKps9+MuXMIRhUILa8GrCeVPrD+dizd5HNj9IrEIH/tmp/8jdqVi0KkvIHQZW2NQ
         v1peskM15hzMP2AtFdzjb354L8UVMNDBSQuF7eSdtD4Hc0v5uuymt5PqmLe+BY9CvwKq
         Melw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453625; x=1797058425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MECUfGgcEd3mwb+q21PQRh4PK9kakqvDYX1Wo7faYYM=;
        b=1T2w9EHpYO8COFcroKPBxDFfpIFZDAQAcT0p4dos52j09icD/1PzawXw3YMry/r70r
         BlqA90hY975VZuCS0FHifMH25c4o6goJXvqKwEUVQdh252wU8VEaYSW4DsFI/5Z1AeDg
         KuSr3Zp8ai/JTbKeQZMrq3BiifVmFhyXqvFF5rQT3Gj4MUd3FZr/ni856jrpywpKHEC4
         zCZBY5zp8LTaqlXxpvYzvZz7mDDR/ewi8f0W1KFyf2bran5wGnywM1KOUpJ1h5pXptsZ
         NHiH+xN4YDtw3g+GDw/OAe47BX0yz2X0bgADYxTh6wwz3v2EpzT3tEVSlWmpCcd5fgCz
         t9zw==
X-Gm-Message-State: APuU4Z9nwFa12RI8yJVsHjEXLwv9s+suUl9ARbwHLSPPFcijAnkP+lr0
	eUHxlhlnUMrxRYz0Q2ZndSqi16IevEbYsH0LYYTgBy4oRUEswNS6Qmz3
X-Gm-Gg: AZFdTZdIE+fyD7KbbPZdr2TedUjVrtd+lWtYg/b71t52LHR/wTG7rSVucvAUpQW4bY0
	E7gsRwPsH9Nt3h66K2a3JE4d9ytR15e8BZeQ893Msna3qj6tPUQuNHXcFlfgVcNBb8oHwAYlXoI
	3v2kYhL0W1iKAK0zktZ8thRn4eyD67y7QANpERZ2F918J+MHobGb+D6i6P6K/T1tNYPlBLOV3iH
	EAA/rfgFLCn2bdcOk/ImUZtAzhd3/zhulC4MCgng9MtGRU/VT8eeS9u8lwMhG7QxdotE7nYGxrI
	wRE5KJZe4PI3qMyOEUPIfgLlUQ9OHnzPNhrJpVnDkc+p+RspAMbQh0+EHe6yc45m0qcPH8/LOxq
	ACgLsOxzItET4r1OYpMmcpCNNmtWgORsHCXiywQBfFA8QDNDZGwN2ygALV+WGqkBmKm+qzwe/MY
	lW4G8TvC1x0YhOqA3Ina/o+YLgtlwMy7hvoQtUmhN5/1i06/ak9+WbLQ3i9qkfJZzvyhwhGuu/d
	5mkBmnIbvdHqqggms3tcj31eBqpUVcRuiyjs1AbY4oimYXgPwm7qf7CEMOjP9VJe0D+0k/XueSr
	lHt0Ew+GJYUORDKpD+3No6HB5L5RBzA2tNezTT6SzMJkqqJZMIcjXawt2b0+SBvzjAS0wRn+NcS
	ad9WbkTojp8Hd8DBE4bJzbH2T33XVJRQicwX7GculNfCAyDf2UdvC36DoeZjvP7WDAZhL5MQElQ
	NVeR0p8ETlsQ8nNy50S6IvjhRQFc2lFtYuwf+/fZPzfN9GrCS/bDQwwZo=
X-Received: by 2002:a05:6808:13c1:b0:54f:c850:fa53 with SMTP id 5614622812f47-57f20791eb4mr4491748b6e.17.1796453625146;
        Fri, 04 Dec 2026 22:53:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 23:53:34 -0700
Subject: [PATCH 2/2] mtd: onenand: take the spare-area column from the OOB
 request
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-2-6c68634d239b@gmail.com>
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225346_404468_02241681 
X-CRM114-Status: GOOD (  25.30  )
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

Reading spare bytes at an address in the middle of a data page can
return bytes from the wrong column or reject a valid AUTO read. A
combined write can likewise put the spare bytes in the wrong place.
The data address selects the page; ooboffs selects the first spare
byte on that page.

Use ooboffs only while spare bytes remain and start at column zero on
subsequent pages. Read partial spare areas into the chip's existing
buffer before extracting the requested bytes: an odd column is valid
for MTD but not for a 16-bit BufferRAM read. Have the bad-block marker
writer pass its word offset in ooboffs as well.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 127 ++++++++++----------------------
 1 file changed, 39 insertions(+), 88 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index 810966b75aa4..cfd038b5e6cd 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1042,21 +1042,34 @@ static void onenand_release_device(struct mtd_info *mtd)
 }
 
 /**
- * onenand_transfer_auto_oob - [INTERN] oob auto-placement transfer
+ * onenand_transfer_oob - copy spare bytes from the current BufferRAM
  * @mtd:		MTD device structure
- * @buf:		destination address
- * @column:	oob offset to read from
- * @thislen:	oob length to read
+ * @ops:	OOB read request
+ * @read:	number of spare bytes already copied
+ *
+ * Return: Number of bytes copied from this page.
  */
-static int onenand_transfer_auto_oob(struct mtd_info *mtd, uint8_t *buf, int column,
-				int thislen)
+static size_t onenand_transfer_oob(struct mtd_info *mtd, struct mtd_oob_ops *ops, size_t read)
 {
 	struct onenand_chip *this = mtd->priv;
+	unsigned int column = read ? 0 : ops->ooboffs;
+	size_t len = min_t(size_t, mtd_oobavail(mtd, ops) - column, ops->ooblen - read);
+	u8 *buf = ops->oobbuf + read;
+
+	if (ops->mode == MTD_OPS_PLACE_OOB && len == mtd->oobsize) {
+		this->read_bufferram(mtd, ONENAND_SPARERAM, buf, 0, len);
+		return len;
+	}
 
+	/* BufferRAM is word-addressed; a spare byte can start at any column. */
 	this->read_bufferram(mtd, ONENAND_SPARERAM, this->oob_buf, 0,
 			     mtd->oobsize);
-	return mtd_ooblayout_get_databytes(mtd, buf, this->oob_buf,
-					   column, thislen);
+	if (ops->mode == MTD_OPS_AUTO_OOB)
+		mtd_ooblayout_get_databytes(mtd, buf, this->oob_buf, column, len);
+	else
+		memcpy(buf, this->oob_buf + column, len);
+
+	return len;
 }
 
 /**
@@ -1117,20 +1130,15 @@ static int onenand_mlc_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
 	size_t len = ops->len;
-	size_t ooblen = ops->ooblen;
 	u_char *buf = ops->datbuf;
-	u_char *oobbuf = ops->oobbuf;
 	int read = 0, column, thislen;
-	int oobread = 0, oobcolumn, thisooblen, oobsize;
+	size_t oobread = 0;
 	int ret = 0;
 	int writesize = this->writesize;
 
 	pr_debug("%s: from = 0x%08x, len = %i\n", __func__, (unsigned int)from,
 			(int)len);
 
-	oobsize = mtd_oobavail(mtd, ops);
-	oobcolumn = from & (mtd->oobsize - 1);
-
 	/* Do not allow reads past end of device */
 	if (from + len > mtd->size) {
 		printk(KERN_ERR "%s: Attempt read beyond end of device\n",
@@ -1165,18 +1173,8 @@ static int onenand_mlc_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 		}
 
 		this->read_bufferram(mtd, ONENAND_DATARAM, buf, column, thislen);
-		if (oobbuf) {
-			thisooblen = oobsize - oobcolumn;
-			thisooblen = min_t(int, thisooblen, ooblen - oobread);
-
-			if (ops->mode == MTD_OPS_AUTO_OOB)
-				onenand_transfer_auto_oob(mtd, oobbuf, oobcolumn, thisooblen);
-			else
-				this->read_bufferram(mtd, ONENAND_SPARERAM, oobbuf, oobcolumn, thisooblen);
-			oobread += thisooblen;
-			oobbuf += thisooblen;
-			oobcolumn = 0;
-		}
+		if (oobread < ops->ooblen)
+			oobread += onenand_transfer_oob(mtd, ops, oobread);
 
 		read += thislen;
 		if (read == len)
@@ -1218,20 +1216,15 @@ static int onenand_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
 	size_t len = ops->len;
-	size_t ooblen = ops->ooblen;
 	u_char *buf = ops->datbuf;
-	u_char *oobbuf = ops->oobbuf;
 	int read = 0, column, thislen;
-	int oobread = 0, oobcolumn, thisooblen, oobsize;
+	size_t oobread = 0;
 	int ret = 0, boundary = 0;
 	int writesize = this->writesize;
 
 	pr_debug("%s: from = 0x%08x, len = %i\n", __func__, (unsigned int)from,
 			(int)len);
 
-	oobsize = mtd_oobavail(mtd, ops);
-	oobcolumn = from & (mtd->oobsize - 1);
-
 	/* Do not allow reads past end of device */
 	if ((from + len) > mtd->size) {
 		printk(KERN_ERR "%s: Attempt read beyond end of device\n",
@@ -1283,18 +1276,8 @@ static int onenand_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 		this->read_bufferram(mtd, ONENAND_DATARAM, buf, column, thislen);
 
 		/* Read oob area if needed */
-		if (oobbuf) {
-			thisooblen = oobsize - oobcolumn;
-			thisooblen = min_t(int, thisooblen, ooblen - oobread);
-
-			if (ops->mode == MTD_OPS_AUTO_OOB)
-				onenand_transfer_auto_oob(mtd, oobbuf, oobcolumn, thisooblen);
-			else
-				this->read_bufferram(mtd, ONENAND_SPARERAM, oobbuf, oobcolumn, thisooblen);
-			oobread += thisooblen;
-			oobbuf += thisooblen;
-			oobcolumn = 0;
-		}
+		if (oobread < ops->ooblen)
+			oobread += onenand_transfer_oob(mtd, ops, oobread);
 
 		/* See if we are done */
 		read += thislen;
@@ -1346,28 +1329,16 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 {
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
-	int thislen, column, oobsize;
 	size_t read = 0, len = ops->ooblen;
-	unsigned int mode = ops->mode;
-	u_char *buf = ops->oobbuf;
 	int ret = 0, readcmd;
 
-	from += ops->ooboffs;
-
 	pr_debug("%s: from = 0x%08x, len = %i\n", __func__, (unsigned int)from,
 			(int)len);
 
 	/* Initialize return length value */
 	ops->oobretlen = 0;
 
-	if (mode == MTD_OPS_AUTO_OOB)
-		oobsize = mtd->oobavail;
-	else
-		oobsize = mtd->oobsize;
-
-	column = from & (mtd->oobsize - 1);
-
-	if (unlikely(column >= oobsize)) {
+	if (unlikely(len && ops->ooboffs >= mtd_oobavail(mtd, ops))) {
 		printk(KERN_ERR "%s: Attempted to start read outside oob\n",
 			__func__);
 		return -EINVAL;
@@ -1380,8 +1351,6 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 	while (read < len) {
 		cond_resched();
 
-		thislen = min_t(size_t, oobsize - column, len - read);
-
 		this->command(mtd, readcmd, from, mtd->oobsize);
 
 		onenand_update_bufferram(mtd, from, 0);
@@ -1396,24 +1365,9 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 			break;
 		}
 
-		if (mode == MTD_OPS_AUTO_OOB)
-			onenand_transfer_auto_oob(mtd, buf, column, thislen);
-		else
-			this->read_bufferram(mtd, ONENAND_SPARERAM, buf, column, thislen);
-
-		read += thislen;
-
-		if (read == len)
-			break;
-
-		buf += thislen;
-
-		/* Read more? */
-		if (read < len) {
-			/* Page size */
+		read += onenand_transfer_oob(mtd, ops, read);
+		if (read < len)
 			from += mtd->writesize;
-			column = 0;
-		}
 	}
 
 	ops->oobretlen = read;
@@ -1799,7 +1753,7 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 	struct onenand_chip *this = mtd->priv;
 	int written = 0, column, thislen = 0, subpage = 0;
 	int prev = 0, prevlen = 0, prev_subpage = 0, first = 1;
-	int oobwritten = 0, oobcolumn, thisooblen, oobsize;
+	size_t oobwritten = 0;
 	size_t len = ops->len;
 	size_t ooblen = ops->ooblen;
 	const u_char *buf = ops->datbuf;
@@ -1824,8 +1778,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 	/* Check zero length */
 	if (!len)
 		return 0;
-	oobsize = mtd_oobavail(mtd, ops);
-	oobcolumn = to & (mtd->oobsize - 1);
 
 	column = to & (mtd->writesize - 1);
 
@@ -1835,7 +1787,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 			u_char *wbuf = (u_char *) buf;
 
 			thislen = min_t(int, mtd->writesize - column, len - written);
-			thisooblen = min_t(int, oobsize - oobcolumn, ooblen - oobwritten);
 
 			cond_resched();
 
@@ -1851,7 +1802,11 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 
 			this->write_bufferram(mtd, ONENAND_DATARAM, wbuf, 0, mtd->writesize);
 
-			if (oob) {
+			if (oobwritten < ooblen) {
+				unsigned int oobcolumn = oobwritten ? 0 : ops->ooboffs;
+				size_t thisooblen = min_t(size_t, ooblen - oobwritten,
+							  mtd_oobavail(mtd, ops) - oobcolumn);
+
 				oobbuf = this->oob_buf;
 
 				/* We send data to spare ram with oobsize
@@ -1864,7 +1819,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 
 				oobwritten += thisooblen;
 				oob += thisooblen;
-				oobcolumn = 0;
 			} else
 				oobbuf = (u_char *) ffchars;
 
@@ -1985,8 +1939,6 @@ static int onenand_write_oob_nolock(struct mtd_info *mtd, loff_t to,
 	const u_char *buf = ops->oobbuf;
 	unsigned int mode = ops->mode;
 
-	to += ops->ooboffs;
-
 	pr_debug("%s: to = 0x%08x, len = %i\n", __func__, (unsigned int)to,
 			(int)len);
 
@@ -1998,7 +1950,7 @@ static int onenand_write_oob_nolock(struct mtd_info *mtd, loff_t to,
 	else
 		oobsize = mtd->oobsize;
 
-	column = to & (mtd->oobsize - 1);
+	column = ops->ooboffs;
 
 	if (unlikely(column >= oobsize)) {
 		printk(KERN_ERR "%s: Attempted to start write outside oob\n",
@@ -2448,7 +2400,8 @@ static int onenand_default_block_markbad(struct mtd_info *mtd, loff_t ofs)
 		.mode = MTD_OPS_PLACE_OOB,
 		.ooblen = 2,
 		.oobbuf = buf,
-		.ooboffs = 0,
+		/* Write both bytes of the word containing the marker. */
+		.ooboffs = this->badblockpos & ~1,
 	};
 	int block;
 
@@ -2457,8 +2410,6 @@ static int onenand_default_block_markbad(struct mtd_info *mtd, loff_t ofs)
         if (bbm->bbt)
                 bbm->bbt[block >> 2] |= 0x01 << ((block & 0x03) << 1);
 
-        /* We write two bytes, so we don't have to mess with 16-bit access */
-        ofs += mtd->oobsize + (this->badblockpos & ~0x01);
 	/* FIXME : What to do when marking SLC block in partition
 	 * 	   with MLC erasesize? For now, it is not advisable to
 	 *	   create partitions containing both SLC and MLC regions.

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
