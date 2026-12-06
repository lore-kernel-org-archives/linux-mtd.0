Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351C860A2639
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V7mR7IAF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP3usVo6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U2I4ZatGirfrDuYe0r5U4zOpoJawpWG+QVDgCLmEzkE=; b=V7mR7IAFPGYIHyyC4vT8tdbVIw
	0fRqfhaW7EeJ34QG2ImvQZywJKgj8u2QgaR1pWRVq4KVu0etaXGcAfu9gKz8Z+epThlP4t1DBJkLX
	DneGvpHy5ud0JaD+XVARD5QyL2NI2x8OQ3jiZEVU/IwNFu+HKUdZUC/yDb447LsousSCZpGUWS3NP
	tx8uvvGOtXkHc58nzqjBf5fEM8RJtMJENF10ncOkSg+ATTtEyuYQVeFpcXcGDlvBkEZJuKe+u0Hnw
	SlLTeSV6C9go9HlAemWi3X+3vdt+NYuDobKtQhLUgTBlGMfZuDus/lmUCqPQ9lpxNJv/ZcT9a8EhD
	bc6bMuDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91g-00000003Rq9-0ef9;
	Sun, 06 Dec 2026 09:59:24 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91d-00000003Rn3-0Yq7
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:22 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-862d919fb1cso1366881a34.0
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551160; x=1797155960; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jB4cOr/rUrjSlKgxlo+NxKMqmEDY7GTOwc7A9Z9PiQc=;
        b=XP3usVo6AXNbx+uJnlEj8sFJgFHAvDchi6jaBvR3DIi4f4vOmqrJizDUsO44Be5fId
         IqETlEIIuHkerQJDc/cXIAAO/16NFry5B/Dno9mXUAao632C8Y3Q7kynQ5euVibIzIQz
         aKuH398X0a9y/Q0UJ5vtmxuEMKxIxc8xXgT6n3ByvlykqHBG7hk/0LvqsQdk/Osw48CW
         NAK9sUg63gJzVIWNkN5gW31O0VPo4dPXgE9vC6HooxoTUvcxt4NEOnG8qN6T6TCrMOYX
         mVnRMPDugMNW+RGKndDLlsMHGLfoytaGpWAIrqZit9yYYQ2JIJX77igb/JfFgxa2oskb
         PlBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551160; x=1797155960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jB4cOr/rUrjSlKgxlo+NxKMqmEDY7GTOwc7A9Z9PiQc=;
        b=Y2zgi0O6Ec4ouP+KnEoCm86UA4atZGcHGIT/cp/3Z/Ip1zb57fGmw6D68G98tmGpai
         lbZeYZKuI7stneTOS27Rld2W30yfwqw/RDrAkQmu9SvQXWdNBZMaP1Z2EgI3+VjqZTDU
         lKE3gQWa6CGPsV5MVp1pAw2RG6KS20BsV12qCBKbmdznnDopBha+/2y3p8JpXkNqEx5J
         x0PTwAFvb71MN8j+1XyBS4n9Ddfu9NW8bJKhKUbq2N8UFOwl94Srfc2ZQMP1CUYLotBw
         pgPvQWAihEgjtOFfeJ2hE5ZgZ+s46yqPmMqST8OvzMtV16L5BVlDiy+q+pxqhibGWdkG
         VZ/g==
X-Gm-Message-State: APuU4Z81R07OqBc/Qvt5+tnkPuTFXfYJh3K2drpl+DCei9/i1Zx8o+nH
	zrBWQT1RNYFyyJ5VMlbbTBtNf6crIRXvkK8jLtI6F16stSEQf0aCRVZ0
X-Gm-Gg: AZFdTZeov8AqKh5TqJoyN7ddmxLP4zjSBR8vJWByuaP9E5mfKYmE8hPsDnhSoyu6/7v
	9KIB2sQnwatbob/n77nYQGc+Fee5Qet7oD9bokcuA5pl+mci4MpXdjM6H4aKkYLFStZzewbKJ80
	BfSoatiIICql0XEpS6SYQoKIGOlbkdTF/vvK8WAAJpMGo5ugUaf3561XR/ygG3RDRTPR/6F1bT1
	rpr9zjnPqsUdNqHH811ZwDG8foe1JXDc4d4bBCkUoGpYFT8c8j+/EYDMTC13WE7+3WGR2j/+TA6
	VunsBUMVHZ2MAIoIUgxKGohxFASDyDZa0eXuH94eqH5d3JwXvBuO9UNVVcEz5pR9plzDbbDqVr1
	pqgUdchcd/7sWWJm6pRezdssvt4ndC6WW5bwLUFK7RJOtF9giD1jvbI4NG+Y+l2AAUr2XvoXZ/z
	M93F888SoNiMCCJsNj7h913WYchNCneGWLvg2+oNmZqhPzQOcfNl/sY73LIHu50Sx91JGOIGXnB
	9oNXDzmkwfXqmqfVNe2qoFebql/21P7vEZy0/NG+76yWliPVtOuIUlcEJ1eB9wwlg4RQDA1X6QE
	vF1wKKZZ57JX48nDmfEnaJXydaPuXuIOpgMhoLG9DdTT/lvubbY5r5wMw06TW6Y6AMwhMcdLwXI
	WN3ym9pBQnulmkN0UMJ88DjzITH5S4eOMb9fJBNKI43Kd8uHFsS070D9Wg0kFGZghkxeGagcVvS
	Xf569eUGXiN07ykQ8Cxz2rHPto8DNXENrYzyXfaMgnExZJSWza5f9SIko=
X-Received: by 2002:a05:6830:2302:b0:85a:e0c5:dc91 with SMTP id 46e09a7af769-863f8a1aacamr6604080a34.16.1796551160289;
        Sun, 06 Dec 2026 01:59:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:52 -0700
Subject: [PATCH v4 7/9] mtd: nand: check MEMWRITE alignment and raw mode
 before programming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-7-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015921_218964_CC5A2718 
X-CRM114-Status: GOOD (  18.16  )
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

A MEMWRITE can program the first pages before a later chunk reaches
a misaligned NAND subpage or a member that cannot perform a raw write.
Checking the final chunk in its driver is too late to reject the
original request without changing flash.

Check raw NAND and OneNAND data alignment for each member before the
first write. Reject unsupported OneNAND modes with -EINVAL. On raw
NAND, preserve -ENOTSUPP for an unsupported raw data-page write;
spare-only writes use a separate operation.

For SPI-NAND, reject an effective raw write with -EOPNOTSUPP when the
active on-die ECC engine forbids disabling ECC. Use the same raw-mode
decision as the write path. Other ECC engines retain their own behavior.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 24 +++++++++++++++---------
 drivers/mtd/nand/raw/nand_base.c        | 16 ++++++++++++++++
 drivers/mtd/nand/spi/core.c             | 19 +++++++++++++++----
 include/linux/mtd/mtd.h                 | 10 ++++++++++
 4 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index 8f1f22d3bb19..ab772219786e 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -2028,6 +2028,17 @@ static int onenand_write_oob_nolock(struct mtd_info *mtd, loff_t to,
 	return ret;
 }
 
+static int onenand_check_oob_write(struct mtd_info *mtd, u64 to,
+				   struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB)
+		return -EINVAL;
+	if (!mtd_oob_write_subpage_aligned(mtd, to, ops))
+		return -EINVAL;
+
+	return 0;
+}
+
 /**
  * onenand_write_oob - [MTD Interface] NAND write data and/or out-of-band
  * @mtd:		MTD device structure
@@ -2039,15 +2050,9 @@ static int onenand_write_oob(struct mtd_info *mtd, loff_t to,
 {
 	int ret;
 
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_AUTO_OOB:
-		break;
-	case MTD_OPS_RAW:
-		/* Not implemented yet */
-	default:
-		return -EINVAL;
-	}
+	ret = onenand_check_oob_write(mtd, to, ops, !ops->len);
+	if (ret)
+		return ret;
 
 	onenand_get_device(mtd, FL_WRITING);
 	if (ops->datbuf)
@@ -3903,6 +3908,7 @@ int onenand_scan(struct mtd_info *mtd, int maxchips)
 	mtd->_read_oob = onenand_read_oob;
 	mtd->_write_oob = onenand_write_oob;
 	mtd->master.oob_write_per_page = true;
+	mtd->master.check_oob_write = onenand_check_oob_write;
 	mtd->_panic_write = onenand_panic_write;
 #ifdef CONFIG_MTD_ONENAND_OTP
 	mtd->_get_fact_prot_info = onenand_get_fact_prot_info;
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 29c2098f1514..c99377d58712 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -4465,6 +4465,21 @@ static int panic_nand_write(struct mtd_info *mtd, loff_t to, size_t len,
 	return ret;
 }
 
+static int nand_check_oob_write(struct mtd_info *mtd, u64 to,
+				struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+
+	if (!mtd_oob_write_subpage_aligned(mtd, to, ops))
+		return -EINVAL;
+	/* Spare-only writes use write_oob_raw, not write_page_raw. */
+	if (ops->len && ops->mode == MTD_OPS_RAW &&
+	    chip->ecc.write_page_raw == nand_write_page_raw_notsupp)
+		return -ENOTSUPP;
+
+	return 0;
+}
+
 /**
  * nand_write_oob - [MTD Interface] NAND write data and/or out-of-band
  * @mtd: MTD device structure
@@ -6431,6 +6446,7 @@ static int nand_scan_tail(struct nand_chip *chip)
 	mtd->_read_oob = nand_read_oob;
 	mtd->_write_oob = nand_write_oob;
 	mtd->master.oob_write_per_page = true;
+	mtd->master.check_oob_write = nand_check_oob_write;
 	mtd->_sync = nand_sync;
 	mtd->_lock = nand_lock;
 	mtd->_unlock = nand_unlock;
diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 75a012770f63..be3d4accf9de 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1058,18 +1058,26 @@ static int spinand_mtd_read(struct mtd_info *mtd, loff_t from,
 	return ret ? ret : max_bitflips;
 }
 
+static bool spinand_write_is_raw(struct mtd_info *mtd, const struct mtd_oob_ops *ops)
+{
+	return ops->mode == MTD_OPS_RAW || !mtd->ooblayout;
+}
+
+static int spinand_check_oob_write(struct mtd_info *mtd, u64 to,
+				   struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	return spinand_write_is_raw(mtd, ops) ? -EOPNOTSUPP : 0;
+}
+
 static int spinand_mtd_write(struct mtd_info *mtd, loff_t to,
 			     struct mtd_oob_ops *ops)
 {
 	struct spinand_device *spinand = mtd_to_spinand(mtd);
 	struct nand_device *nand = mtd_to_nanddev(mtd);
 	struct nand_io_iter iter;
-	bool disable_ecc = false;
+	bool disable_ecc = spinand_write_is_raw(mtd, ops);
 	int ret = 0;
 
-	if (ops->mode == MTD_OPS_RAW || !mtd->ooblayout)
-		disable_ecc = true;
-
 	mutex_lock(&spinand->lock);
 
 	nanddev_io_for_each_page(nand, NAND_PAGE_WRITE, to, ops, &iter) {
@@ -1983,6 +1991,9 @@ static int spinand_init(struct spinand_device *spinand)
 
 	mtd->_read_oob = spinand_mtd_read;
 	mtd->_write_oob = spinand_mtd_write;
+	if (nand->ecc.engine == &spinand_ondie_ecc_engine &&
+	    (spinand->flags & SPINAND_NO_RAW_ACCESS))
+		mtd->master.check_oob_write = spinand_check_oob_write;
 	mtd->_block_isbad = spinand_mtd_block_isbad;
 	mtd->_block_markbad = spinand_mtd_block_markbad;
 	mtd->_block_isreserved = spinand_mtd_block_isreserved;
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index e96feae8c82b..92b591c8873a 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -6,6 +6,7 @@
 #ifndef __MTD_MTD_H__
 #define __MTD_MTD_H__
 
+#include <linux/align.h>
 #include <linux/types.h>
 #include <linux/uio.h>
 #include <linux/list.h>
@@ -485,6 +486,15 @@ static inline u32 mtd_oobavail(struct mtd_info *mtd, struct mtd_oob_ops *ops)
 	return ops->mode == MTD_OPS_AUTO_OOB ? mtd->oobavail : mtd->oobsize;
 }
 
+static inline bool mtd_oob_write_subpage_aligned(struct mtd_info *mtd, u64 to,
+						 struct mtd_oob_ops *ops)
+{
+	unsigned int subpagesize = mtd->writesize >> mtd->subpage_sft;
+
+	return !ops->len || (IS_ALIGNED(to, subpagesize) &&
+			     IS_ALIGNED(ops->len, subpagesize));
+}
+
 static inline int mtd_max_bad_blocks(struct mtd_info *mtd,
 				     loff_t ofs, size_t len)
 {

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
