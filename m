Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22356606A689
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 05:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zXQ8nAV7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/1eC2lR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R90zS+6PjfGw4m0Bla3/VdWrQvq3hozTUbn/b0XFLSk=; b=zXQ8nAV7k9lOYFa5c2cGk4DA3f
	J98CxufwMyjEH3LsZMtZhZUBiuCZwpGpzolWrTZObD3QKy6Ld63u7ZOY2sppBtwEyI24bWjguA6Gi
	lmP+lPIW/whllzf72teu686Bbm6JGnBdxSocxlNaXuIKsPHCWyfP0fDgvgz+7SSsoQsA+TMuAMisr
	L28B9ED9lr2cwTERVoZ/dtp0Cb3pQ+72oAPLEnOZbj7Mb+Bv5BwOwKiaxadfxlt3vZAUb51olfS93
	zMO9aaQX57xTOqFQrQN+nACnHp76p/WPY9hAu7KAcwz5km2Nva+mkSPOCWo6V6kILdg/BHKev7cxW
	ch92aF+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieW-000000022tJ-3XHd;
	Sat, 05 Dec 2026 05:49:44 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieQ-000000022r5-1FXM
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 05:49:40 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-862d919fb1cso970097a34.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 21:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449777; x=1797054577; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdNWYTaivwfWqlet+ifclW49XcjOxSr1pZYE5C2FGyw=;
        b=q/1eC2lRnJE27Zwe9tb5NGzhrJhzKA2dBjwOOIYcN7TUWc2IQ9g8/S9MtKgMNYVYNN
         yVCmp9G6TrKLd3MIGcvHHasTCtLiEaRwkjPqBPq+6GN+jaDYe3MtJU7ixFALHWa0hwaY
         6a8yPe9ZBmGfCdim+ph7M09E522CHWIPVxt+sM+G2VEbkNelMFOl2zpHsFhL5iU3YFap
         GDrZEsS5/eoUcuBMdZmV5fuNkPDBPfsfn1iYMrjuEUc0J0ypfURRFrub7nQZ/n8WMODo
         0UyPD6t10Uge0AtvRotcMgfIsUH3LshMEGg7tRTYZ6AC8gV6f9drqA2q6l80/iXerjZy
         ch/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449777; x=1797054577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VdNWYTaivwfWqlet+ifclW49XcjOxSr1pZYE5C2FGyw=;
        b=Pp8u7JVCgH9VDQw/nyPTJEnsa2XuAIv7Qztg019cLPdtgXRaBG0b4zzoJPM6606639
         M6LaGu5nC7+F0DpaC7PSegP6sRE/ojpAFejjCRHW87CGURuYT58ynyGkNik37RNWtz6T
         6xXx9TN82ti+WH+xydQV7UacrC7f7kYqQU3veDf3z6o53PDpvU31UoIQywZF3IFN4NqX
         godm9QmRka9C1pHRneQnnELT4eerSsolaYj/b+7eVtFy6qmTzWkQFuXX36rqBB03SIDO
         0xhzEIByDycdbwGfjXDEzd0AxLcJ6gQyG/9kcEKX+MzY1kHIsvBtWQNFSGhXxM44eu3c
         pASQ==
X-Gm-Message-State: APuU4Z+A9VIj4GvpOA6rwx/4uHl4RvqkiZVk8aewfevgbI9bNz/thVUX
	/CkQRWedzJwVteVFkQk0bah4rsuUZadN9kahitCOQJDZpJPea78dc5eO
X-Gm-Gg: AZFdTZcJLiREQgy/WQ1SIFuFNDGS8rRdJ/DmCe9v2s4oQvnidjirELEqBRSZR7k1LWV
	IHcdrlFa+yVEFmd2yLT9/JP7sZUmLBqc0R+g/WMcXOmx/uONn21t5OPV3KtVP1j/uxtRCt6Ox0+
	fD908Iz17oEOZYHG4cbsqfhuDETt3dphgSiiRgfJXK8MuycLw42IY3AyOzgoSOc/UGoNN9m/FcN
	fB1FAFH82G8yYXg+WxtE6MqFSjpO6rxBDkhWW0q4MAX0hzxuOsKzC4trFsHTtC07e/JrCMCSxUL
	JfDrwSD+qNYqsC4qhtRLxVNJ5lvUP1EjGNKUpbsJnKmkFo+4mr8BulNXagTXwzysVXGejMipBZD
	cFOtZJAS0JRNJOWxGniWPa6Drq50jPzTRBLK7o5JfhKHD3ibFpcixJxxzDLlRgaahkv9tW39Fjc
	0XuT0MMYj5oOe05nVpVqPhZuY6jxlujBClYh/yl58G7/gRFJPZXMgD8hdnUHHDJWyGxlMgy5jJ8
	m2vwQ7xTPYx2DrOypOeAfrmk7LnTEV3KikEutszC+kVaWtIAxAzjoE5s1hto6nNxnbVoMFymW7a
	ralRQ5fCoU5e46SnZp05kaVUm3UDlld8uN/GU1ZTmT2vF49tLoiebygpiTNR0zp/O7U5oOSrLWn
	PieKs3tJYYni8Rkwg/SCPvP+x+Gf33JOCzT5ISTAYWOt/26cvX5wBIhcRqUv/F+qbk5iA/fWiOY
	YJHNTZIH3IX/idkC8tWFYCbI/2fClJc/MMjzBP/oK8vtHJRflam+KAIDs=
X-Received: by 2002:a05:6830:2318:b0:81e:b506:592d with SMTP id 46e09a7af769-863f8a5242fmr5664299a34.27.1796449777097;
        Fri, 04 Dec 2026 21:49:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:28 -0700
Subject: [PATCH 2/5] mtd: docg3: invalidate staged OOB on page write and
 block erase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-2-ea0bf6c535ca@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_214938_491218_02699274 
X-CRM114-Status: GOOD (  24.04  )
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

A combined write at offset zero can program a zero-filled spare area
instead of the caller's bytes because the staging slot initially looks
valid. The slot can also outlive a page program or a block erase, so a
later data-only write can reuse spare bytes meant for an earlier write.

Start with an empty slot and give explicit OOB precedence. Protect the
staged address, bytes and ECC mode with the same lock as programming.
Use them only for a data-only write to the matching page. Retire the
slot when that page is programmed or its physical block pair is erased.

Keep the slot on a failed program and count only successfully
programmed pages in the returned data and OOB lengths.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 55 ++++++++++++++++++++++++++++-----------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 9617b1ebba0f..5b03a596e100 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1186,6 +1186,7 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	struct docg3 *docg3 = mtd->priv;
 	uint64_t len;
 	int block0, block1, page, ret = 0, ofs = 0;
+	int staged_block = -1;
 
 	doc_dbg("doc_erase(from=%lld, len=%lld\n", info->addr, info->len);
 
@@ -1194,13 +1195,20 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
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
+	for (len = info->len; len > 0; len -= mtd->erasesize) {
 		ret = doc_erase_block(docg3, block0, block1);
+		if (ret)
+			break;
+		if (block0 == staged_block)
+			docg3->oob_write_ofs = -1;
 		block0 += 2;
 		block1 += 2;
 	}
@@ -1323,25 +1331,23 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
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
 
@@ -1352,11 +1358,9 @@ static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *
  *       size
  * @ops: the mtd oob structure
  *
- * Either write OOB data into a temporary buffer, for the subsequent write
- * page. An OOB-only write supplies one page in the selected mode. If a data
- * buffer is provided as well, issue the page write.
- * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
- * still be filled in if asked for).
+ * An OOB-only write stages one page's spare bytes. A data-only write uses
+ * staged bytes for the matching page, or a zero-filled spare area otherwise.
+ * A combined write uses the spare bytes supplied with the data.
  *
  * Returns 0 on success or a negative error code.
  */
@@ -1387,15 +1391,23 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
-	while (!ret && len > 0) {
+	while (len > 0) {
+		int page_autoecc = autoecc;
+
 		memset(oob, 0, sizeof(oob));
-		if (ofs == docg3->oob_write_ofs)
-			memcpy(oob, docg3->oob_write_buf, DOC_LAYOUT_OOB_SIZE);
-		else if (ooblen > 0 && ops->mode == MTD_OPS_AUTO_OOB)
+		if (ooblen && ops->mode == MTD_OPS_AUTO_OOB)
 			doc_fill_autooob(oob, oobbuf);
-		else if (ooblen > 0)
+		else if (ooblen)
 			memcpy(oob, oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ret = doc_write_page(docg3, ofs, buf, oob, autoecc);
+		else if (ofs == docg3->oob_write_ofs) {
+			memcpy(oob, docg3->oob_write_buf, sizeof(oob));
+			page_autoecc = docg3->oob_autoecc;
+		}
+		ret = doc_write_page(docg3, ofs, buf, oob, page_autoecc);
+		if (ret)
+			break;
+		if (ofs == docg3->oob_write_ofs)
+			docg3->oob_write_ofs = -1;
 
 		ofs += DOC_LAYOUT_PAGE_SIZE;
 		len -= DOC_LAYOUT_PAGE_SIZE;
@@ -1730,6 +1742,7 @@ static int __init doc_set_driver_info(int chip_id, struct mtd_info *mtd)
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
