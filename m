Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9736C606A334
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 05:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ozfedNcC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiAKH5LU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yt9+ikYfuJbbNzw+cLwMnyNdPINOThPn27uYIenH0G8=; b=ozfedNcC9FMtDBQL99c2LzmY70
	vB/mBs745695loqN8GFk4umpcfaFvqeXML2BEDfZGFZD1B/kvwO/LGPRTq5K5mkaxTaTvkeDbESEC
	7bIpGzRzn1N/N+B30RJDwMWBNabMH2+CSE/WRfwHiPhkqdYq8kxiHnCfkA2jI/n1+gDHlOpPjXqeu
	K6b5+9DEHAgP9DieliPoTjssePgI6nzgJ9TXQM4BefaZvfkPLOWZ3w8a4+oaq+SWQd9d5lkYCe/ck
	4KAJMsFQMYQ+oTrUj5AoYnuODjQcHbh8x5NpTlgfKEVmExi2D4Jpf5i3/oZMpSPcU0qX4PoBwM5Ls
	IDmZ2FLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieY-000000022ub-0fHl;
	Sat, 05 Dec 2026 05:49:46 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieS-000000022sE-1p9f
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 05:49:43 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-862a19300b7so606069a34.2
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 21:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449780; x=1797054580; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5EFJsMPXbxpt+gBkuW0tfzKEPntQlgHApOhU+vX4KA=;
        b=JiAKH5LUROYLFE6uVZFoglPVtf0Pe0qrrtgBFi16t+p+BN22NO+3od2lE4n7D+KbeZ
         UxwJHMOE07UwRYvXlKOeUQV/NLAXE8fqOdf1+v7qiFnqVYFDlBJ+tFkGihoU1Ee8vYoM
         9fnmY7FbmKOWMidJ/e7Iv5gvJtV1heWsJCdPf0bXNEuZVn91eRH1uAUMOOE5rgqdyi6t
         J6DnHXgrLWxMcQaTQRYZRQcAIR1GG0Lgvdmv9sEZU8MLZI1L5MBetCrgIMqdZiWfRUPs
         sSxaa8RItPl0yvYzGJbj5gcsZgocKW65YSy2I2rnfSesYjA8MvJCBKosFucT6W950YHJ
         JH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449780; x=1797054580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5EFJsMPXbxpt+gBkuW0tfzKEPntQlgHApOhU+vX4KA=;
        b=vKz+sJbUjlaZm9G8H+nyQWvjXnmCQ3ZcVc/gCHcRV7bJtogVA4MiyqAgvQHCq9I47i
         fkHQBwbnpfF81+UEhHKs+tagJyEofkMiM6sGGVaOGmqTzfvsOMYLW40hGQf+okzyqo3E
         Qu3ajq2r6mq5a2hr4XlmPQh7OyHSrUuppLtQebJNdXm3nBd71OiPosHGsetTTmJLhCLo
         AEP3Z1d8mAOngaGtelhQFlmu/x9+H9Ev5RgjtJz4pBEUPV7Cf3ZlAkAYO2ekYnaIXuDj
         Z5sdeE5pGNNN6E+IWPaNw0GbDHX6UQCd3IVmBCq2MqJ3LWSgNEOP1oARIqU7yslQJ20W
         APtQ==
X-Gm-Message-State: APuU4Z86oYFbNeFSuvEh3+z5BBSyk17TmX0GiNR04pOQyCFQ69lP7ph4
	oIGf3JUscZGS04E3t7zWNn8v6zZJnPosqS9+lYyMSvs+vuegv+DQ58Dg
X-Gm-Gg: AZFdTZcubUfJZ04CG0OZW3sf7PyuUG6GVnLShlPTF8tP0i/Va7s2rMeeQIQbvikILL5
	JAL4JxcSdTu3G6ut3LcnXfKJCPEiCa/afR/t1JqM6MXPk+qXQ8RfbxRx7mic066Jlp3BFGc/3lm
	IG7DrfkZUbH6cXllRp6aYnS8ogl8gBUSkq0PNrRbqt8pp5gLcYl4DBcRqEy7/WFQBJymVWC3m4N
	BOJTKJzM68VFGS+RRN4jYVJ3cK3QXjl598BiZQpmBuaezGWdU1HSSvDReg9VUDxl8bTl0Qm7q8z
	bYd8bcFb138XqxgZmJB4X0esO8xF9uOznOIoPaL8UB5i0nxqeuL7PqTi7nh73mpupyTrWLYNOOJ
	NSjHNkXpxgahcgGuzxeXiycQTE23K72irY1J2p5dlMPZYCCtV15Q5VRSPb51h1636O16+KBMzou
	nyFuijJ2it7mX+UgU0UBd68f/69jmxJhwnMn9u1Hz++ybUF6sR62WSSbyScg8XXYoZByabFNAJt
	ASHL9qLWlk6BW3YCTRBJ11C3eSmXICXOzBiRFnZRSnFHK2ldgRk2q183dD2OofgmSN9DdOANlWU
	sW+ZRphOH26T4hQsjtuCRF7t31iVrL9c4wlERq/bK9acIjL0L//1ahjKp6+jmJUtb0SoSPboHoS
	kAygsp/77G1PnYAK/W8IFNIoU+i2Wm7NGK+kxZLJfMWZuvQWbXYAmhvnWei0pK6NeL1Pva7S5Oe
	j+zs3j11IwKuTbu47GH4PAdzsZ+KIcJ1hU8fni8J9Pza4tQ1xP6zj7T9s=
X-Received: by 2002:a05:6830:2705:b0:862:a48e:24d7 with SMTP id 46e09a7af769-863f8a15c5dmr5030126a34.23.1796449779632;
        Fri, 04 Dec 2026 21:49:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:30 -0700
Subject: [PATCH 4/5] mtd: docg3: return the requested spare bytes in the
 selected OOB mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-4-ea0bf6c535ca@gmail.com>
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
X-CRM114-CacheID: sfid-20261204_214940_500513_6A0F049A 
X-CRM114-Status: GOOD (  20.67  )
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

An AUTO read of eight bytes should return the seven page-information
bytes and the final free byte. DiskOnChip G3 instead requires reads in
multiples of 16 and copies physical spare bytes, including ECC. PLACE
reads also apply the spare offset to the destination instead of the page.

Read the physical spare area into a local buffer. Keep the chip's read
and drain phases, including the NOPs issued by an empty phase. Copy
AUTO bytes from the free regions and PLACE or RAW bytes from the
requested physical offset. Apply the offset only to the first page and
reject unknown modes before accessing the chip.

Fixes: efa2ca73a7bc ("mtd: Add DiskOnChip G3 support")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 52 ++++++++++++++++++++++++++++++---------------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 5c1d667c8f8b..c00693aba84a 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -852,6 +852,12 @@ static void calc_block_sector(loff_t from, int *block0, int *block1, int *page,
 		*ofs = 0;
 }
 
+static bool doc_oob_mode_valid(unsigned int mode)
+{
+	return mode == MTD_OPS_PLACE_OOB || mode == MTD_OPS_AUTO_OOB ||
+	       mode == MTD_OPS_RAW;
+}
+
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
@@ -871,6 +877,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
 	size_t len, ooblen, nbdata, nboob;
+	unsigned int ooboffs = ops->ooboffs, oobavail = mtd_oobavail(mtd, ops);
 	u8 oob[DOC_LAYOUT_OOB_SIZE] __aligned(2);
 	u8 hwecc[DOC_ECC_BCH_SIZE], eccconf1;
 	struct mtd_ecc_stats old_stats;
@@ -885,12 +892,9 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	else
 		ooblen = 0;
 
-	if (oobbuf && ops->mode == MTD_OPS_PLACE_OOB)
-		oobbuf += ops->ooboffs;
-
 	doc_dbg("doc_read_oob(from=%lld, mode=%d, data=(%p:%zu), oob=(%p:%zu))\n",
 		from, ops->mode, buf, len, oobbuf, ooblen);
-	if (ooblen % DOC_LAYOUT_OOB_SIZE)
+	if (!doc_oob_mode_valid(ops->mode) || (ooblen && ooboffs >= oobavail))
 		return -EINVAL;
 
 	ops->oobretlen = 0;
@@ -900,10 +904,12 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	mutex_lock(&docg3->cascade->lock);
 	old_stats = mtd->ecc_stats;
 	while (ret >= 0 && (len > 0 || ooblen > 0)) {
+		unsigned int spare_len;
+
 		calc_block_sector(from - skip, &block0, &block1, &page, &ofs,
 			docg3->reliable);
 		nbdata = min_t(size_t, len, DOC_LAYOUT_PAGE_SIZE - skip);
-		nboob = min_t(size_t, ooblen, (size_t)DOC_LAYOUT_OOB_SIZE);
+		nboob = min_t(size_t, ooblen, oobavail - ooboffs);
 		ret = doc_read_page_prepare(docg3, block0, block1, page, ofs);
 		if (ret < 0)
 			goto out;
@@ -919,16 +925,16 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		doc_read_page_getbytes(docg3,
 				       DOC_LAYOUT_PAGE_SIZE - nbdata - skip,
 				       NULL, 0, (skip + nbdata) % 2);
-		ret = doc_read_page_getbytes(docg3, nboob, oob, 0, 0);
-		if (ret < nboob)
-			goto err_in_read;
-		doc_read_page_getbytes(docg3, DOC_LAYOUT_OOB_SIZE - nboob,
-				       oob + nboob, 0, nboob % 2);
+		/* Both spare-area phases issue NOPs, even if one is empty. */
+		spare_len = nboob ? sizeof(oob) : 0;
+		doc_read_page_getbytes(docg3, spare_len, oob, 0, 0);
+		doc_read_page_getbytes(docg3, sizeof(oob) - spare_len,
+				       oob + spare_len, 0, 0);
 
 		doc_get_bch_hw_ecc(docg3, hwecc);
 		eccconf1 = doc_register_readb(docg3, DOC_ECCCONF1);
 
-		if (nboob >= DOC_LAYOUT_OOB_SIZE) {
+		if (nboob) {
 			doc_dbg("OOB - INFO: %*phC\n", 7, oob);
 			doc_dbg("OOB - HAMMING: %02x\n", oob[7]);
 			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oob + 8);
@@ -958,15 +964,28 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			}
 		}
 
-		if (nboob)
-			memcpy(oobbuf, oob, nboob);
+		if (nboob && ops->mode == MTD_OPS_AUTO_OOB) {
+			int err;
+
+			err = mtd_ooblayout_get_databytes(mtd, oobbuf, oob,
+							  ooboffs, nboob);
+			if (err) {
+				ret = err;
+				goto err_in_read;
+			}
+		} else if (nboob) {
+			memcpy(oobbuf, oob + ooboffs, nboob);
+		}
 		doc_read_page_finish(docg3);
 		ops->retlen += nbdata;
 		ops->oobretlen += nboob;
-		buf += nbdata;
-		oobbuf += nboob;
+		if (nbdata)
+			buf += nbdata;
+		if (nboob)
+			oobbuf += nboob;
 		len -= nbdata;
 		ooblen -= nboob;
+		ooboffs = 0;
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
@@ -1316,8 +1335,7 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
 {
 	u32 avail = mtd_oobavail(mtd, ops);
 
-	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB &&
-	    ops->mode != MTD_OPS_RAW)
+	if (!doc_oob_mode_valid(ops->mode))
 		return false;
 	if (to % DOC_LAYOUT_PAGE_SIZE || ops->len % DOC_LAYOUT_PAGE_SIZE ||
 	    (ops->ooblen && (ops->ooboffs || ops->ooblen % avail)))

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
