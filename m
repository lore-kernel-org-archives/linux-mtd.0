Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590F7606A689
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 07:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3DSQ3qW9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTJR/V99
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J3gugVUcEmwDrUQmb1dChPLYgioAWKBdHR+nhh5/oyY=; b=3DSQ3qW9LhmoFf+p/061IKAy3s
	GmuLvHtPTuCUscG51M+M7rmfa+/2GwZac/P19NdqCuj4Glun6y1BMEAYTTxgrNN7MwmpfZdURUuHS
	d5StNReAPT/oF4stdVUR05Oj3kvaFN2HXCbMZ6fJTGkjUFvlsB+EV5s28/KHpcb71TJBuk2ZETxUe
	LAblHWgl2w1ioaIWIknaBuc7MCeRTCGcS07yKNBjd/UWDyFHremqghGcRuQ6tnbbUTOKH1puXBNdA
	TQTRZBssvUvsXWBKxgy8cBiON3SAEdE7zG9U3pdaEai8eDeSYQOtGdLuUsFt6ZflYUQoLWhOsSG5L
	jG/N8qRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OZ-00000003M3Q-088W;
	Sun, 06 Dec 2026 07:10:51 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OV-00000003M1c-2ile
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 07:10:49 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71ad1db7e31so2196789eaf.1
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 23:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541046; x=1797145846; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
        b=wTJR/V99TRT8/UqWEclCtgQu0XQHJjfZNtUvhXw6SYqDGNHzGytV9edtfrw8jNAH3R
         ybQg+ZqA8GFDKxbxzdrlwXyH7WZU0rMpo42vbyi/ToR1nMSwPOUWV7c//TXdmdSNM114
         qBjxSZng0uA2ptc9ChBv59lxEqlvGwCEVUYixxCLoO5iD8MX5WdI28/Dabm/EVc9bkJo
         gKYv4BhWUA1lMu2S4aT2W+CBghg56IsNNTPVFnm2G1n6z7eQXpFA4JZMSlMxNBmqZ38K
         jwuo755eL/EqXKh2jT57JZZqgRFiU351DlysQhU9u16qhIDDMMl9THi/U94aEJj+cBT0
         GOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541046; x=1797145846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
        b=FpQ6djUv0fmI/1AMeFNe+meCzp7KW/te4ip/WVsbEZUNOA5FgSSN9e0jZM+gSBuK+4
         QMH+VwygNXjswQiut6t0zgNHNKA7jiNUNNkEeMno5nRxq0g5Tr8Ynwl76yvF0V+L1ujV
         aGzWG/BNqrLmM/juhyguHFzFVW/WoSPHeYOmTAhw5eWHjvf7G07Et2q0YzFqu1J0FY/3
         uXCFQpQvvRoXZWwis65rCw8dpsk5NwagauOqAqLtMuVnk3CEeyQ5CpKElUoAxTiWNF3A
         IHFFTREfqyDqYaVfj5JLz8aWQ0imLWB351teMGA4jo4bOaDxxF1Hv2NbVP/hV5ZDdE6P
         oMaA==
X-Gm-Message-State: APuU4Z/kUmmzodTSHlzBmKvr8wOXI38wOkq4pK5hcdBHKHrYQnhc9phW
	VD+3mwK6f49jBDL/2kWz/8zixH7mXuL04EQLsX7ZSyXw/HU0mPIHGBQo
X-Gm-Gg: AZFdTZcDCCCStZqx9+ajoOCk0rZ6rpvzovHLSOWS3Myyl5+E6ImKOtVzO9JT0FwFt66
	7z+aG8ZyFO83C7VsJiOIaZXOUebKxJIvObnFmxYQnaoiCul9CV7/no5H4IM33GgwiFYjHuJhJl0
	Sk6V0WZGv2w20O9JhBfcHeBph/7cCjCmaGGHOxgr71vcU1TyHL6VCdw2K/SCWxvVEREgwymf8gx
	YcvH+Rfhf0j29NjuHjpLv04d/CxHhdM9eaJZpEneq3LtOAEIc0bQCF+RXF2GxrZe1oTd65si3MD
	1zmi59bbwePVu9QHCgxs5uf5UIfIlASPEovwzsVGOLfGNEtyV0I1mbwU15fHOS9pVjrtSFYaqZw
	WvuoBrudv0sE6EyMBUgw7TzKshkg+VWGPwqmt+p049BEIlKwlma1FWvdQCUuwCUQOlY0GU7klDE
	qy4AH0MQtlK7Gj6PwnvcF0TsI8hv1UYZQuxQirleFwE5CP9uGDUWpiAsYftEglKwLKade9GFvv+
	h3KpW/ZVSvpWEHkZ8qpGjNxua2j2i+AO4uB7dPRva+QantqQtsZ0IHr0CFI1GScNYUwDLZnZvff
	ZdWSwDr/T7zvTKM3O64/Hjat1iLQghk0v99I2rE4e7AleODJMgomLSjeqO1fzoPRIh9RZoUR9FH
	hqK1HqDunST0lyfgn3TGCjv01YyPNsdSgaC2Io+cd6VxMooaE0lfDBqjQDZrB16ziCYYHGZQi7M
	D6tVPjuPhdDyeBwHMttbIc4XhURGwltIOWBP/NYr8o195vl2G0+9xSlaSiRlLkJQ/2tF92B1LbA
	DQ=
X-Received: by 2002:a05:6820:1809:b0:70b:8cd5:8925 with SMTP id 006d021491bc7-71bdf63f75amr7079618eaf.12.1796541046528;
        Sat, 05 Dec 2026 23:10:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:35 -0700
Subject: [PATCH v2 2/5] mtd: docg3: invalidate staged OOB on page write and
 block erase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-2-3b0c523d750c@gmail.com>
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
X-CRM114-CacheID: sfid-20261205_231047_712267_229A8687 
X-CRM114-Status: GOOD (  27.17  )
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

A data-only write can reuse spare bytes from a page's previous program,
even after its block pair has been erased. The slot also starts out
looking valid for page zero, and a concurrent spare-only write can
replace its contents while the page is being programmed.

Start with an empty slot. Hold the cascade lock while staging or using
the spare bytes and their ECC mode. Retire the slot after a successful
program of the matching page and count only pages actually programmed.

Invalidate the slot when issuing the erase command for its block pair.
A timeout or a failure on one plane does not establish that both blocks
are unchanged. If the reset fails before the command, or the erase never
reaches that pair, keep the staged bytes.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 65 ++++++++++++++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index b72b2eab5a9a..06de6d43fe32 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1133,13 +1133,15 @@ static int doc_write_erase_wait_status(struct docg3 *docg3)
  * @docg3: the device
  * @block0: the first block to erase (leftmost plane)
  * @block1: the second block to erase (rightmost plane)
+ * @clear_oob: whether the staged spare bytes belong to this block pair
  *
  * Erase both blocks, and return operation status
  *
  * Returns 0 if erase successful, -EIO if erase issue, -ETIMEOUT if chip not
  * ready for too long
  */
-static int doc_erase_block(struct docg3 *docg3, int block0, int block1)
+static int doc_erase_block(struct docg3 *docg3, int block0, int block1,
+			   bool clear_oob)
 {
 	int ret, sector;
 
@@ -1159,6 +1161,8 @@ static int doc_erase_block(struct docg3 *docg3, int block0, int block1)
 	doc_setup_addr_sector(docg3, sector);
 	doc_delay(docg3, 1);
 
+	if (clear_oob)
+		docg3->oob_write_ofs = -1;
 	doc_flash_command(docg3, DOC_CMD_ERASECYCLE2);
 	doc_delay(docg3, 2);
 
@@ -1186,6 +1190,7 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	struct docg3 *docg3 = mtd->priv;
 	uint64_t len;
 	int block0, block1, page, ret = 0, ofs = 0;
+	int staged_block = -1;
 
 	doc_dbg("doc_erase(from=%lld, len=%lld\n", info->addr, info->len);
 
@@ -1194,13 +1199,19 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	if (info->addr + info->len > mtd->size || page || ofs)
 		return -EINVAL;
 
+	mutex_lock(&docg3->cascade->lock);
+	if (docg3->oob_write_ofs >= 0)
+		calc_block_sector(docg3->oob_write_ofs, &staged_block, &block1,
+				  &page, &ofs, docg3->reliable);
 	calc_block_sector(info->addr, &block0, &block1, &page, &ofs,
 			  docg3->reliable);
-	mutex_lock(&docg3->cascade->lock);
 	doc_set_device_id(docg3, docg3->device_id);
 	doc_set_reliable_mode(docg3);
-	for (len = info->len; !ret && len > 0; len -= mtd->erasesize) {
-		ret = doc_erase_block(docg3, block0, block1);
+	for (len = info->len; len > 0; len -= mtd->erasesize) {
+		ret = doc_erase_block(docg3, block0, block1,
+				      block0 == staged_block);
+		if (ret)
+			break;
 		block0 += 2;
 		block1 += 2;
 	}
@@ -1323,25 +1334,23 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
  * @to: the page offset in the chip
  * @ops: the OOB size and buffer
  *
- * As the docg3 should write a page with its OOB in one pass, and some userland
- * applications do write_oob() to setup the OOB and then write(), store the OOB
- * into a temporary storage. This is very dangerous, as 2 concurrent
- * applications could store an OOB, and then write their pages (which will
- * result into one having its OOB corrupted).
- *
- * The only reliable way would be for userland to call doc_write_oob() with both
- * the page data _and_ the OOB area.
+ * Some applications supply spare bytes before writing the page data.
+ * Another spare-only write can replace those bytes between the two calls.
+ * Callers that need the data and OOB to stay together can supply both in
+ * one write.
  */
 static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 {
 	struct docg3 *docg3 = mtd->priv;
 
+	mutex_lock(&docg3->cascade->lock);
 	docg3->oob_write_ofs = to;
 	docg3->oob_autoecc = ops->mode != MTD_OPS_RAW;
 	if (ops->mode == MTD_OPS_AUTO_OOB)
 		doc_fill_autooob(docg3->oob_write_buf, ops->oobbuf);
 	else
 		memcpy(docg3->oob_write_buf, ops->oobbuf, DOC_LAYOUT_OOB_SIZE);
+	mutex_unlock(&docg3->cascade->lock);
 	ops->oobretlen = ops->ooblen;
 }
 
@@ -1352,11 +1361,10 @@ static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *
  *       size
  * @ops: the mtd oob structure
  *
- * Either write OOB data into a temporary buffer, for the subsequent write
- * page. An OOB-only write supplies one page in the selected mode. If a data
- * buffer is provided as well, issue the page write.
- * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
- * still be filled in if asked for).
+ * An OOB-only write stages one page's spare bytes. Use them only for a
+ * matching write without an OOB buffer. MEMWRITE retains its OOB buffer
+ * in later chunks after the last spare byte; those pages use a zero-filled
+ * spare area and the requested ECC mode.
  *
  * Returns 0 on success or a negative error code.
  */
@@ -1387,15 +1395,23 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
-	while (!ret && len > 0) {
+	while (len > 0) {
+		int page_autoecc = autoecc;
+
 		memset(oob, 0, sizeof(oob));
-		if (!ops->oobbuf && ofs == docg3->oob_write_ofs)
-			memcpy(oob, docg3->oob_write_buf, DOC_LAYOUT_OOB_SIZE);
-		else if (ooblen > 0 && ops->mode == MTD_OPS_AUTO_OOB)
+		if (!ops->oobbuf && ofs == docg3->oob_write_ofs) {
+			memcpy(oob, docg3->oob_write_buf, sizeof(oob));
+			page_autoecc = docg3->oob_autoecc;
+		} else if (ooblen && ops->mode == MTD_OPS_AUTO_OOB) {
 			doc_fill_autooob(oob, oobbuf);
-		else if (ooblen > 0)
-			memcpy(oob, oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ret = doc_write_page(docg3, ofs, buf, oob, autoecc);
+		} else if (ooblen) {
+			memcpy(oob, oobbuf, sizeof(oob));
+		}
+		ret = doc_write_page(docg3, ofs, buf, oob, page_autoecc);
+		if (ret)
+			break;
+		if (ofs == docg3->oob_write_ofs)
+			docg3->oob_write_ofs = -1;
 
 		ofs += DOC_LAYOUT_PAGE_SIZE;
 		len -= DOC_LAYOUT_PAGE_SIZE;
@@ -1730,6 +1746,7 @@ static int __init doc_set_driver_info(int chip_id, struct mtd_info *mtd)
 	if (docg3->reliable == 2)
 		mtd->erasesize /= 2;
 	mtd->writebufsize = mtd->writesize = DOC_LAYOUT_PAGE_SIZE;
+	docg3->oob_write_ofs = -1;
 	mtd->oobsize = DOC_LAYOUT_OOB_SIZE;
 	mtd->_erase = doc_erase;
 	mtd->_read_oob = doc_read_oob;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
