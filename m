Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85656606A6A8
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 07:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DL1gIw7v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANix2Eo8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ed0cF7+4Tc5qGCeTuWaQV0u4o/Tm5DRNrzgPYw3KXwU=; b=DL1gIw7vRvsVAc3cN+/qYybKbp
	4mych/h2Q9JknIvdxSxKMZh7P0h16JMEmTeLuC2i0DVW5HzEsIGkNyjJIy3opVQGUwGoOgK4mEBgC
	yiUGUH1lWJ5qBm5N3ZslKJdkJyBj43oXdU8GcPhRDX29ki0zjQBYsr0kcPdjyRZFOVIEAxr48TJFm
	CMFY447FZSxuulBRg2UaDp1bpOF2qZC8VaB0XhAYIMxGKFalvAvw3biopd9UpLq9W90ohMAElN+zd
	xbMwb5KNIzJSPKo29tqYYVls7Fp8J0LiJ06mxyAvUemyZM71e3h3yctsLruNYOExsooTihW+4wpom
	Y8kgvjeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Ob-00000003M5C-17oN;
	Sun, 06 Dec 2026 07:10:53 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6OY-00000003M2n-26W4
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 07:10:51 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-845788309b4so1026305a34.1
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 23:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541049; x=1797145849; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
        b=ANix2Eo8sHV8H/ZKp39RB0Fd21j9t0vW4SIlmCPgaGkOf5dFxFVASyv3/h+xbEnjHh
         odZEmvdY/mQ6kNtuZqC/RHWH2yFINtL/s5xi2NI61vY5SVVj9C0gWuzBU1Fbcdw+0cHH
         6yarkqp9LMYbpN54wvI5PUoZ4lbQK/y1QkoOBXaHW8Qnk+IqqNmK04ZyXvYXfbtPrwmu
         pk6SNLI9LE5jofioUrc+1lAInOztLXRl35Y2VF2sTRNnumcaMxePhaBADH/wGL+tFqcO
         pYZdNw4zfW8bbsNSm7bQ94JXE/PP1xw6yZQXV9gUPSEIT3Pzs6w1hTjyySDDUjEMX92r
         8vaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541049; x=1797145849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
        b=Wjtdovm5HZMjdMnt9mYdsIZIXCC0SC2AZ8ZtY4/Js4i7Lapzues3n0nhreAhitQaPL
         osf2bRvduXookdve+YvZkLETE7dRc18Eq+i3NQvRbnsNfsxqB6BZidA7kmIpBJKCbcOM
         8VT4Jl+9tJXWG+N9siQDGH92aA1atgVvgW+juRO7rIudzH8NYzH3HmGBpPji0oMm7UYz
         Cm66I8zKmpJt1cs+pl0nnlSLreBBACDYLQMwa8VmxUly1UGc67ldbX9lCMzmxbUI+5Fy
         vB8jNxF1lET1eiiB5c4QKAi10VZYZPI9L8QeI8MKoBzbC4015bAsBh2mbf/pRJPuta0h
         iV0A==
X-Gm-Message-State: APuU4Z/mLPofvlxRSKcoLChmO5hspWyxaP/eHUZgmsLbjevjOOWDh0FK
	ogxDnaqf/GTKjM3dA71Fq2KUOuCZQ9A+fg5U+dZaLJ2PKp9xbm+cUNz9
X-Gm-Gg: AZFdTZdyALRpb/4zAOvsbuYgnjjPg6WKQ7N52VLm6yGuTFPYh00U6Xq173L/3OkXMIp
	ASBDf361Xt5SPuEaqxLMEl+jl3aiLmF5+SXWATXrrTvwrMi1hbnuphp8pYkIRiOc0bCP2/87xH/
	9GIgYyM1xQmxTEU4LyIg89muS4LvuRDM9Ybjfiekb1RQMaQw3FBt7FDgi16a3vH+zF1L4phTa9d
	AuZVFMduwrRu6y1lZWV6XrcAb7aaZp/SoSbdvDJ5RbSQVWJI+ArVTCtrv4vPwp2iX43oHJAUYlV
	wOKloDwQavIUTxyLTrT8EkRgFuzS3MONtKuFXyGeetdZh9sqbnd5fgjoqdeJ/9UGJq0+H1Q42vE
	KyIF8Ica2peiR3xZaCXhGnnkm99P2JUFGXbGpe+ZS6nbdA7hLtzNyaZk0zK4bJeOhR4pkd973Zb
	PnVoT6iEFnaQdQdA9gLDw8J2h/T5/my2GAQ9W3C+CQL+XxxF9ZxmTWtIv/OTAnwjNQQDZQ/7mUe
	3X/0BfcvO8kcxghEltI/l+id9RKFcIGQQkQDHUQn8kOsSzBZAJ03+/52lW3+/tDCMaGkv6lRigl
	aRblJ1qme2j2kel0NorWheVQVIzZOn6IN/yr42XudRW57INzK+2AqRYyWERDWizYvoSGTJTIh6g
	0uHtyVhtnLZAq2lM22S5Fz8p09M4TKXnJI3oGTQI7vMpVwRrOw2J+HFKteOkNeJt/FaOwIE7AeV
	DtspHIXl00cITDsyIviJ7qN5OZROeHfM5hnsfkpZztbIzNOgq4NcMiaA==
X-Received: by 2002:a05:6830:6412:b0:845:8d86:9f7a with SMTP id 46e09a7af769-863f898bf2amr7436103a34.10.1796541049576;
        Sat, 05 Dec 2026 23:10:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:37 -0700
Subject: [PATCH v2 4/5] mtd: docg3: return the requested spare bytes in the
 selected OOB mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-4-3b0c523d750c@gmail.com>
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
X-CRM114-CacheID: sfid-20261205_231050_557409_74CB3C9C 
X-CRM114-Status: GOOD (  20.15  )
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
index c9fdd84353d7..aa43f4b9862b 100644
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
@@ -1319,8 +1338,7 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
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
