Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA38606A335
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 05:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GJ/bDxdY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSTy9uCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VMVa3SXIL2emSiezT16rlzkURFD0mCPpWa+8+wTJC4M=; b=GJ/bDxdYkGKHP3BnjyfnMV+8Qh
	NPigpHG4994QlXBJg5Uofk34xAK0Swax0TjQ6Nr9+NaUoo4bMNAhJXnPEE2wacECW5rEMFEdveueE
	DfZOFQgH+HxBH7AOnlYvNVUm+FlHrVMygjM2Ad9/TJ366iDE338o1B8zoYn4NIT+Hl4wRXrf9NEPp
	iMUgZlTFnvbhWaKre2Cbu+VT7Butv9DFX3zkv3LPdGe34MgOnHRO1yAIiA228ybtSLMeM+aqkdjND
	LJJIMPSHaRffFnKt98Rjb8GPK9kzgI7F8LbFxrx+tc5X8g1ru7loQXpitjhHk8gdNJhxkRYn0Fnym
	+F8Pj75Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieX-000000022uK-49mk;
	Sat, 05 Dec 2026 05:49:46 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieR-000000022rV-1scc
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 05:49:40 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-843b6f8e2c7so2476003a34.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 21:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449778; x=1797054578; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tde75sz3jnw8ROO19AkzKLCynjD/zEtBxzxxxq1DF9w=;
        b=GSTy9uCF49oxrZ53G25mgNsKeEVNigizilwcyBWPzn1h9u/54ZfhrWZPfsoq0fKs8L
         iMwPDwrtCRsCevUn9j8nw07NVx6Ik+nyQ7FuRIwrFSCT8e41oMOzXYKySFdtfgPcLhQU
         k4ETfanFsEmIWeXmtZWgYCIg5mkrnLAF5CRRnnYSN09ohHeaE+laQuw0rLADRw/GCg+B
         JtxaO9bDc/r/4z2UYeR2rTlbSekYJgylrVUvXVdfd13a5zsKi0ygr3I1kSg7NiKKj7DV
         MXGuuEwSDZNrXlxpKFJ6WMF85qFbyC19+Y+rM5pTTX7JrMiN4rjy+rrsk17u6Gww8jvA
         /ZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449778; x=1797054578;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tde75sz3jnw8ROO19AkzKLCynjD/zEtBxzxxxq1DF9w=;
        b=gpjkw1PoA/gRLfsSDcuU4NBYGXPcNxIr/Ui8Tc5Egr+h0VtKqX8V69TQHeBv+EQLkv
         bkvtrSWOBTqS0nnyd13Oyi0zSq2qQs+pJpI/uNneYExdR8fMNKRxBNQv/WVlFSP01JtJ
         PGFAVLQr+si07U0i5j1o9BBqj8sCVRP2l2OOd9n9xrjH7gT/guV091oc5IK5581NnL9J
         rO+lC5B14pB7NQOlcXnyBbd3nia3M7MkBAoTqH1t8QzYvW/3y+RAF+padEsjurRqId89
         gYc8qDS8xuvuJFP34u4SCxB/tBY7d2Yh6PGV7bbGxNby6quQaz4eMd8yueGuoHd+bzsE
         6jbQ==
X-Gm-Message-State: APuU4Z8BPFGsL1d8QLgHeetjGmiosI12T1pYA4BQymMpHHZkdCiVv8NY
	3f1mjcc67JRCU3lIS4rCfF8lP6phqPe+Sen/FTERP2AqKkVEV45x7j9G
X-Gm-Gg: AZFdTZfEVsD2IAAS40nkWFAaj/cZrrkP1FbaluKHWmln+yCCbF+hPY4cHnF/6qK4VLM
	prbBJA010Xerhq4jLarkBHGi73bfVJJhbLZ7tEYN+ch39Sn8+Js1QqmwkyW52cAJ93Gc/RM5csx
	3Uzt5IqflEgf7wdr4jTIj9BL974EIcg4aanZqoEB9x9f2KZiBcCuG+Y8A9Z3XprqfKD+zM0HUXn
	kEVffeqCsp1Dvf9xidyvLu1JQ4Rmu5HsoZfBPo7I/H5a+PDtRTrhmXtDMNrPZ6vneImhphUJNJW
	iFXxY/o8J/xKnFOvqe6/QTGmyrr2Qf9ViepQLtBuYyXVsS2nzAfyzgWncxvUUej8hwLqP6cZgfg
	nrE4mEdnUHAeijwSjuWPB6ot5z9ReSGf9VgfMSE0AchSztdQlddv+7h7yW8YdbIfTEwcdAYcEcq
	fA/aVUqAAEzcWr62rqwdb/mkZCAyiOYtSCRBiOPPwsXMRmVfx80x3oaLH8NTIM8qNoZSHd6lRD/
	bUsKmSDCGX2Brz8+slt1icrHqkA3L7gmCWTFH2Qyt3Wj/74dam57UdkDedGyuSWzSyPTrcnAEU0
	NHaJ8w2kGBnxPwc0T6CzQ+XtNRMTcIAknZdGAjStoUF9xLK0N1GcbPZ9RKH+4zqkfpWFV4kaeXG
	RCQV+2qod6uNmSK7LCV78scHTQWfnaF3+eaLmVbVRCUQ13lToAxfah99XC5zd51rcDE1UhLnaJ6
	scPFm12EeIdvPWOrOmHKHqOCF5WZogcRnmQWBbfg6EEu8otE8SVbkPgnU=
X-Received: by 2002:a05:6830:4391:b0:80c:4d85:9aae with SMTP id 46e09a7af769-863f89a52bcmr4959921a34.15.1796449778289;
        Fri, 04 Dec 2026 21:49:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:29 -0700
Subject: [PATCH 3/5] mtd: docg3: correct BCH errors in the buffer holding
 the affected byte
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-3-ea0bf6c535ca@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_214939_515228_640335CA 
X-CRM114-Status: GOOD (  23.51  )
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
index 5b03a596e100..5c1d667c8f8b 100644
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
