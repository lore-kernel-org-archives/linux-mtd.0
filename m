Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4B2606A33A
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 07:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rP3VWgtr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMM7ZhVZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=opALBx0xurQnm2h9RJa7NH8zR0eZ/mWbs8AiZCiLZuc=; b=rP3VWgtr7kfAVSqSPpH8hzdMFM
	DlARe2AXdIDxR1lMapQibCjjfeupGc5miXUjd7jQnBCVh2YdGpuGlnLx+O8Cm5K3cV+dycM1zt15f
	iDEZWsA78nKpy3C+FyzfvBeFzrm9Worb1nc9/GSZW8KTLotlxOYOikeVF1RQBasPFSB6WE42xcICL
	q7VwyagdeATc/SPKJtBbEygZKfQuGoTQcWd4+fU2toYkPcZVHqwoU6CavQD5uyseeZpenaInIC9nt
	ezmCNGI2Thg0HG6eLGfXwY8xigR/M4GXMETa3Rs9DUrcd14KEbF9U25r7Vhn9wGQcRSnMqpbOLvi4
	/9uHIATg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Oa-00000003M4R-0bIC;
	Sun, 06 Dec 2026 07:10:52 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OX-00000003M21-0Rn4
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 07:10:50 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-862a19300b7so791097a34.2
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 23:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541048; x=1797145848; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7eA23uHlKBTo6BrM2OvXcPSYpJl+m6RnxndjA94fCOM=;
        b=QMM7ZhVZU7MYzmaSm5wHme0TYqhgCy0W19knLP+SQ9ZAz8MLwzs8ldd9o8Mr/P4oeV
         8omlFhYwj8gMzcM1firy9BQa+jMqI2Xddr0O6ZL6unoNNw04gQGaLztCcJX4uLhhInJ+
         bd9kNW2pSJiWtebgCLXzZAPxjxjH0FTx+ddigx09oT/Q7uRYjZ/Y309BW/d5zGi05jif
         dIj0AO5goKYoV9BE6oiveyy/NVEXaVFRSgrUgFIaZxVrf1r6rlHrRhD8wValGLvjcClS
         FS4gT3gGADX9GD4PgdGomRLt8GanvOvF8yjKM/qbigW2p6q10uDXooB2vY8O55AqLZ8t
         aIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541048; x=1797145848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eA23uHlKBTo6BrM2OvXcPSYpJl+m6RnxndjA94fCOM=;
        b=qPfqkXvvXxMjeD4jGM6qtP7aeGgOrUXKWjN5xyf960KkbbRK6RLFE1XT2AN5AteTvI
         swdqwy0glgWo24peen0IwMnQuErXJ34eQe21An51mT65t+vjeDuQCnKS+3rVfbgOOXr/
         nAbvy1upHYQCJRoCy4pOlKk+jGXBqqYGZlSN1BXoWwqORGHF5AcReavmgv3oLi5snHkl
         YCgCVn97+85wxKNkEuP3CAsziokdUlxo2Y/sLYrvzpbgJKzdiZMIQE+JMdBYrzaMsetM
         n2uh6bvThzeXrXLafOsmK8iM8G/CTua2qHvCdE6eG5BL5e/VMXj+55Mo2iMffj5JJg/l
         dbrw==
X-Gm-Message-State: APuU4Z+4yNSSAISpFUSj0lFU97XyYfRKzAgOidOEm5bQ1yxDPotrVpbu
	tb8sObfbImdeMv+/Ry0CtQ1Wis/aBn9TyK55gEViM/11svSVqP35s5nm
X-Gm-Gg: AZFdTZfYPi/M7eLODH9XksQJ2TIU/Y97VaIFIgMZdBCFlg+FR0aAI1TS4tz18ohs9/u
	uUKThG9nCrpcRCIPMHsoWBfY1sLRr35uYfYoj3C4k0IAAJNSCXFIoOtoAHZdZm+mIrzIaiCIp5R
	zzik410w/L0GAeOP3gfkQe8ORz9MQyLmkCAnDDQnWEPC8ZzgM4apj3NAZ6TPerPWq6K9GlzSANH
	zHFB+CwNjPNbxGGxnWBJGWFocRsbSWQjd2d5llzR6QEAbhW9yVvALoRo0QERDZsZUdz+WzwOUDl
	0xmCogzdWVW7hoDVDq2qcJqNbS0NGnQd4bespiNoLUP3B9GbujrxGOD4MEecBcXZ+rj1qXSuKpL
	xPT2nQ18gcs8pDsLAu4QQDGDqA86aONPn1LmmpSKEgR7c5xyfE1ggK9gMURqxDbyCRt2RY5PR8a
	Cd7v2IL+x4XkLvG4E4Z/8SOjY6hiJ52nMT0ycGMvILa618RD2vIKVOv7JsfagI3IXhlJ6+zw8rd
	aU8a8XMW5tWmrAHxFW+wJ829mlaVzl78DPksbFK7MuaeiaoeMM1misUzE1t2MXKL4DrDYwNPsL1
	fchh1OXniraPEeVyRfvN+Ts7CAkc9U3NBn/7Me0eUvlvJ2j55MGXXS2UiKb3c/yIZ91uHUtq/Uq
	7h7LCRWo0nDUOPqKCeeyPUBfMBdaSYRKDPOnHLBLETi57bQVGHvnPcN1XeAgOO20jF4SCD36Cvj
	LftAVhf+S8S/KJcOelkJ95focmazBz2JjMphdTqC9Kdh7rSbvJtn/Yqg==
X-Received: by 2002:a05:6830:411a:b0:862:9993:2d27 with SMTP id 46e09a7af769-863f89f9bfdmr6598634a34.20.1796541047996;
        Sat, 05 Dec 2026 23:10:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:36 -0700
Subject: [PATCH v2 3/5] mtd: docg3: correct BCH errors in the buffer
 holding the affected byte
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-3-3b0c523d750c@gmail.com>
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
X-CRM114-CacheID: sfid-20261205_231049_161832_109BCAE6 
X-CRM114-Status: GOOD (  22.90  )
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

A full-page read can report a corrected error in the spare area while
returning the wrong byte. The BCH codeword covers 512 data bytes and
eight spare bytes, but all corrections are applied relative to the
separate data buffer. A spare correction therefore writes past the
page data instead of fixing the spare byte.

Apply each correction to the appropriate buffer before copying the
requested spare bytes. Leave the stored BCH parity outside the data
correction range.

Fixes: d13d19ece39f ("mtd: docg3: add ECC correction code")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 48 ++++++++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 06de6d43fe32..c9fdd84353d7 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -620,16 +620,14 @@ static void doc_hamming_ecc_init(struct docg3 *docg3, int nb_bytes)
 /**
  * doc_ecc_bch_fix_data - Fix if need be read data from flash
  * @docg3: the device
- * @buf: the buffer of read data (512 + 7 + 1 bytes)
+ * @buf: the main data of the page
+ * @oob: the physical spare area of the page
  * @hwecc: the hardware calculated ECC.
  *         It's in fact recv_ecc ^ calc_ecc, where recv_ecc was read from OOB
  *         area data, and calc_ecc the ECC calculated by the hardware generator.
  *
- * Checks if the received data matches the ECC, and if an error is detected,
- * tries to fix the bit flips (at most 4) in the buffer buf.  As the docg3
- * understands the (data, ecc, syndroms) in an inverted order in comparison to
- * the BCH library, the function reverses the order of bits (ie. bit7 and bit0,
- * bit6 and bit 1, ...) for all ECC data.
+ * BCH protects the main data and the first eight spare bytes. Apply each
+ * correction to the buffer containing the affected byte.
  *
  * The hardware ecc unit produces oob_ecc ^ calc_ecc.  The kernel's bch
  * algorithm is used to decode this.  However the hw operates on page
@@ -637,10 +635,10 @@ static void doc_hamming_ecc_init(struct docg3 *docg3, int nb_bytes)
  * requiring that the bits be reversed on the result.  Thanks to Ivan
  * Djelic for his analysis.
  *
- * Returns number of fixed bits (0, 1, 2, 3, 4) or -EBADMSG if too many bit
- * errors were detected and cannot be fixed.
+ * Return: The number of bit errors reported by the decoder, or -EBADMSG
+ * if the errors cannot be corrected.
  */
-static int doc_ecc_bch_fix_data(struct docg3 *docg3, void *buf, u8 *hwecc)
+static int doc_ecc_bch_fix_data(struct docg3 *docg3, u8 *buf, u8 *oob, u8 *hwecc)
 {
 	u8 ecc[DOC_ECC_BCH_SIZE];
 	int errorpos[DOC_ECC_BCH_T], i, numerrs;
@@ -654,12 +652,15 @@ static int doc_ecc_bch_fix_data(struct docg3 *docg3, void *buf, u8 *hwecc)
 	if (numerrs < 0)
 		goto out;
 
-	for (i = 0; i < numerrs; i++)
-		errorpos[i] = (errorpos[i] & ~7) | (7 - (errorpos[i] & 7));
-	for (i = 0; i < numerrs; i++)
-		if (errorpos[i] < DOC_ECC_BCH_COVERED_BYTES*8)
-			/* error is located in data, correct it */
-			change_bit(errorpos[i], buf);
+	for (i = 0; i < numerrs; i++) {
+		unsigned int byte = errorpos[i] / 8;
+		u8 mask = BIT(7 - (errorpos[i] % 8));
+
+		if (byte < DOC_LAYOUT_PAGE_SIZE)
+			buf[byte] ^= mask;
+		else if (byte < DOC_ECC_BCH_COVERED_BYTES)
+			oob[byte - DOC_LAYOUT_PAGE_SIZE] ^= mask;
+	}
 out:
 	doc_dbg("doc_ecc_bch_fix_data: flipped %d bits\n", numerrs);
 	return numerrs;
@@ -870,6 +871,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
 	size_t len, ooblen, nbdata, nboob;
+	u8 oob[DOC_LAYOUT_OOB_SIZE] __aligned(2);
 	u8 hwecc[DOC_ECC_BCH_SIZE], eccconf1;
 	struct mtd_ecc_stats old_stats;
 	int max_bitflips = 0;
@@ -917,20 +919,20 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		doc_read_page_getbytes(docg3,
 				       DOC_LAYOUT_PAGE_SIZE - nbdata - skip,
 				       NULL, 0, (skip + nbdata) % 2);
-		ret = doc_read_page_getbytes(docg3, nboob, oobbuf, 0, 0);
+		ret = doc_read_page_getbytes(docg3, nboob, oob, 0, 0);
 		if (ret < nboob)
 			goto err_in_read;
 		doc_read_page_getbytes(docg3, DOC_LAYOUT_OOB_SIZE - nboob,
-				       NULL, 0, nboob % 2);
+				       oob + nboob, 0, nboob % 2);
 
 		doc_get_bch_hw_ecc(docg3, hwecc);
 		eccconf1 = doc_register_readb(docg3, DOC_ECCCONF1);
 
 		if (nboob >= DOC_LAYOUT_OOB_SIZE) {
-			doc_dbg("OOB - INFO: %*phC\n", 7, oobbuf);
-			doc_dbg("OOB - HAMMING: %02x\n", oobbuf[7]);
-			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oobbuf + 8);
-			doc_dbg("OOB - UNUSED: %02x\n", oobbuf[15]);
+			doc_dbg("OOB - INFO: %*phC\n", 7, oob);
+			doc_dbg("OOB - HAMMING: %02x\n", oob[7]);
+			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oob + 8);
+			doc_dbg("OOB - UNUSED: %02x\n", oob[15]);
 		}
 		doc_dbg("ECC checks: ECCConf1=%x\n", eccconf1);
 		doc_dbg("ECC HW_ECC: %*phC\n", 7, hwecc);
@@ -944,7 +946,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		    (eccconf1 & DOC_ECCCONF1_PAGE_IS_WRITTEN) &&
 		    (ops->mode != MTD_OPS_RAW) &&
 		    (nbdata == DOC_LAYOUT_PAGE_SIZE)) {
-			ret = doc_ecc_bch_fix_data(docg3, buf, hwecc);
+			ret = doc_ecc_bch_fix_data(docg3, buf, oob, hwecc);
 			if (ret < 0) {
 				mtd->ecc_stats.failed++;
 				ret = -EBADMSG;
@@ -956,6 +958,8 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			}
 		}
 
+		if (nboob)
+			memcpy(oobbuf, oob, nboob);
 		doc_read_page_finish(docg3);
 		ops->retlen += nbdata;
 		ops->oobretlen += nboob;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
