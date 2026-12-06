Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC4E60A2606
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sG0HphD/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMze2tDU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f9Vbyb1tRENbPGmplObJzCPapIjBZtjiFEVT5shmHTY=; b=sG0HphD/APt3gEURlCJZSD6FZj
	hePZ3JXpNCmmWt4W+MTBF7JL+H7tz8ntjNSs8+W6NUIT41wclAxJRU6XxA6//SfZjqo+DVoi6ah//
	SCgdCUnHVlbK7kRdZYZs2pDNsxQmr9jZIqxdbTBbLCcrvdDFe4jT9Xgea8JkXPcRAh+aS0n7Hqalm
	aPOFxKojgLUhYNCdJnea7eH2TnQ0Ve4KEay7xnshETPAv8fEpNpibU7zfWmsqU+cGnhswZFM+8E57
	T6GVDjkEB8nQg7dKUqwmaslX5udJfPwNkkERgUJIK1bU6Z9A4Glj+3vhdKQJlT2XQS1U9SJvMd9GK
	0p+tLbfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91b-00000003Rm7-3z0m;
	Sun, 06 Dec 2026 09:59:19 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91Z-00000003RkT-2J0v
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:18 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-843cf077f10so3630342a34.1
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551156; x=1797155956; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQITcRQs1Sikxs7YjmLjObix7000ODQ6FmhJSRaOK5s=;
        b=MMze2tDUUkWNcMaXnDgfDx76S3xCx5TtvaFer9pWILGmVhnHXUvSFOJcYuv5I27yVe
         6mI6nDt0DCUwAAHYIwV68OK5gO3OLPlO4oH1k+qxXdEuKdBoNknZEOAE7JtfF35kctaH
         wSsmA/z6BP7dm3ZdBtIPsEJm+sHcBzcZLttILoXdoeEdT0zjzGvLiT/wrr1CpvdmpkzS
         /95CYPerf69yBeQCQcdDcSn6RIb6cxOV1ubDm9hdtwgO1hZDnW5dqnvsHM8zurgNdCM/
         rXXyY1VwDPi/4YW7aGxSiQs80EjsbvTGSLsbvPV7/h7ecgwZap3sdB36ZEw8FubrHlnE
         uSYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551156; x=1797155956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQITcRQs1Sikxs7YjmLjObix7000ODQ6FmhJSRaOK5s=;
        b=QLLiLQmVVLu01D7u97jfDoXhGPxpcdS+GVZDyOkf/wvzd+QiM4CGRplYwFoRDM0vnb
         DFwuijddTYNUxu89BjBzNcMEqIXknVfsxepwzt3BagRbxoFP09zDBrunPOdzih5z/kAx
         bfoV/KX3wTdb7mGijGQj/1iTCnVuw63VD3Nz6go+OCFLbbOad61fEOHM7fb+mSBR9zVL
         iKrTidn+Y4nkIGp9eabgAdhuWTSMKNCnari72Y4D1JNLGUYw9ZAgfgiCI9AXazah4tAb
         FVCvniD3GRFeioU2fQZP/+rx95PwWbOOrQ3aVp687jWY3R2+rZDiGGLDCdpdU3Um/CO7
         zRzQ==
X-Gm-Message-State: APuU4Z9mAenTtDoB2Oqj5UmDNeW9T2Hc+yCrzAB75CtKF8xj94IOBOCr
	MxPxbHOgsNPdGv01pKiiV5ZMnLlFH2dkoktni+Jv3BeJzhs3H91KT18RvkCtR8MH
X-Gm-Gg: AZFdTZdQUw/oBc4nodeG2WLKliqFp9Z3/Xiy6ERZzYLJGFVYUZSdofz1ZI3Tl8xOOvF
	BMVrcMARQzx8p/WZ2Zi9xsQyXac54u09/17zx1dSpcxCpeq5AEKHNjOGufVL1SjecnitBGowdzT
	cVK5sPNGpsyF1aYm3my+Igl5+PPQaOtUAxb8zBL+jjUYMxZGSDJK1x5UMuMgcPzAd6xXXAXCspE
	t4Hlxx9EDu4xbMRnm0i4uM6pZUot4k7TD8/+3TeZlG7IiM/yQ+gLSxwL3+HmzaHPsUMF7ihVD/U
	Blw/HHgag9tiSKmN8+ltMYkzq3NVqsPAvt7lfK5YFdJoIHN3f+859NWdgmRBl7PQ2lRUwrGNXo/
	OyY28CYJu5wutrhGx/elpORG2LzrYt9+PR6J3Bs52D48YddTyt2+Uu4471r+tWZet85x1MA6dus
	AbJVjmEFaLhvqvzdHKx5s4nLwqbAoyfiuJyVZ8PiV7S1PBH6Ej3Ij27LbGO49EhV2Zs0Io26cOh
	sp7/cT0jLtkjambBCt0V1//UdyvVsVBJo2cBiItesENKTjsmyCceOXP8yNMFl/hy9OJaGhB2HJv
	HqSM39qLJlz1QehC3lEPWgNSk2a81BYE6GNCZThmaoe5QDVICgHxT47UAviOqyBYcyEZyGucEJH
	N6Qzc24AA+HAMp4hJiBSJWGYFCp80saZv52ITpLDl+Uuf4owOwYCGm9g3lVP6Pe25zQF0kV8RY/
	3u1Nqut6jrq6zKTTbd3O484X97+7oUqdiFQ/zNc/tMJd0ezLxpMnUKVKk=
X-Received: by 2002:a05:6830:448e:b0:823:e626:2764 with SMTP id 46e09a7af769-863f89a1b5emr6653802a34.5.1796551156445;
        Sun, 06 Dec 2026 01:59:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:49 -0700
Subject: [PATCH v4 4/9] mtdchar: check each member before splitting
 MEMWRITE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-4-5b23c7487d38@gmail.com>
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
X-CRM114-CacheID: sfid-20261206_015917_642006_7CFE5F61 
X-CRM114-Status: GOOD (  24.07  )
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

A MEMWRITE can program a writable member before reaching a read-only
one and returning -EROFS. On DiskOnChip G3, a partial last spare area
can likewise fail after an earlier page has been programmed. An OOB-only
call on that device stages spare bytes for a separate data write; it
cannot complete the OOB tail of a combined request.

Walk the entire request before the first write. Use each member's
writability and let the backing driver check its part of the request
without performing I/O. Reuse the DiskOnChip G3 write check and allow
staging only for a standalone OOB-only request on that device.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 11 ++++++++++
 drivers/mtd/mtdchar.c       | 22 +++++++++++---------
 drivers/mtd/mtdcore.c       | 49 +++++++++++++++++++++++++++++++--------------
 drivers/mtd/mtdcore.h       | 11 ++++++++--
 include/linux/mtd/mtd.h     |  5 +++++
 5 files changed, 71 insertions(+), 27 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 4b2d635616ec..6bef2f7bbcea 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1352,6 +1352,16 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
 	return ops->ooblen / avail <= ops->len / DOC_LAYOUT_PAGE_SIZE;
 }
 
+static int doc_check_oob_write(struct mtd_info *mtd, u64 to,
+			       struct mtd_oob_ops *ops, bool standalone_oob)
+{
+	/* Staging spare bytes is only valid as a separate one-page request. */
+	if ((!ops->len && !standalone_oob) || !doc_oob_write_valid(mtd, to, ops))
+		return -EINVAL;
+
+	return 0;
+}
+
 /**
  * doc_backup_oob - Backup OOB into docg3 structure
  * @mtd: flash device
@@ -1775,6 +1785,7 @@ static int __init doc_set_driver_info(int chip_id, struct mtd_info *mtd)
 	mtd->_erase = doc_erase;
 	mtd->_read_oob = doc_read_oob;
 	mtd->_write_oob = doc_write_oob;
+	mtd->master.check_oob_write = doc_check_oob_write;
 	mtd->_block_isbad = doc_block_isbad;
 	mtd_set_ooblayout(mtd, &nand_ooblayout_docg3_ops);
 	mtd->oobavail = 8;
diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index a702a3a977ab..2ea54fa33cd2 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -573,13 +573,15 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	}
 }
 
-static bool mtdchar_req_valid(struct mtd_info *mtd, u64 start, u64 len,
-			      size_t ooblen, unsigned int mode)
+static int mtdchar_check_req(struct mtd_info *mtd, u64 start, u64 len,
+			     size_t ooblen, unsigned int mode, bool write)
 {
-	struct mtd_oob_ops ops = { .mode = mode, .ooblen = ooblen };
+	struct mtd_oob_ops ops = { .mode = mode, .len = len, .ooblen = ooblen };
 
-	return start <= mtd->size && len <= mtd->size - start &&
-	       mtd_oob_range_valid(mtd, start, &ops);
+	if (start > mtd->size || len > mtd->size - start)
+		return -EINVAL;
+
+	return mtd_check_oob_range(mtd, start, &ops, write);
 }
 
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
@@ -626,8 +628,9 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode))
-		return -EINVAL;
+	ret = mtdchar_check_req(mtd, req.start, req.len, req.ooblen, req.mode, true);
+	if (ret)
+		return ret;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
 	if (datbuf_len > 0) {
@@ -732,10 +735,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (!mtdchar_req_valid(mtd, req.start, req.len, req.ooblen, req.mode)) {
-		ret = -EINVAL;
+	ret = mtdchar_check_req(mtd, req.start, req.len, req.ooblen, req.mode, false);
+	if (ret)
 		goto out;
-	}
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
 	if (datbuf_len > 0) {
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index af509dbf1f6c..a61f84ed19fd 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1650,23 +1650,45 @@ int mtd_panic_write(struct mtd_info *mtd, loff_t to, size_t len, size_t *retlen,
 }
 EXPORT_SYMBOL_GPL(mtd_panic_write);
 
-bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops)
+int mtd_check_oob_range(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops,
+			bool check_write)
 {
-	struct mtd_oob_ops left = *ops;
+	struct mtd_oob_ops part = { .mode = ops->mode, .ooboffs = ops->ooboffs };
+	size_t data = check_write ? ops->len : 0, oob = ops->ooblen;
 
-	while (left.ooblen) {
+	while (data || oob) {
 		struct mtd_oob_span span = mtd_oob_span(mtd, start);
-		size_t n = mtd_oob_span_len(&span, &left);
 
-		if (n == left.ooblen)
-			break;
-		if (!n || mtd_oob_page_offset(span.mtd, span.start + span.len))
-			return false;
+		if (!span.len)
+			return -EINVAL;
+		if (check_write && !span.writable)
+			return -EROFS;
+		part.len = min_t(u64, data, span.len);
+		part.ooblen = oob;
+		part.ooblen = mtd_oob_span_len(&span, &part);
+		if (part.ooblen < oob &&
+		    (!part.ooblen || mtd_oob_page_offset(span.mtd, span.start + span.len)))
+			return -EINVAL;
+		if (check_write) {
+			struct mtd_info *master = mtd_get_master(span.mtd);
+			bool standalone = !ops->len && part.ooblen == ops->ooblen;
+
+			if (master->master.check_oob_write) {
+				u64 to = mtd_get_master_ofs(span.mtd, span.start);
+				int ret;
+
+				ret = master->master.check_oob_write(master, to, &part,
+								     standalone);
+				if (ret)
+					return ret;
+			}
+		}
+		data -= part.len;
+		oob -= part.ooblen;
 		start += span.len;
-		left.ooblen -= n;
-		left.ooboffs = 0;
+		part.ooboffs = 0;
 	}
-	return true;
+	return 0;
 }
 
 static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
@@ -1686,10 +1708,7 @@ static int mtd_check_oob_ops(struct mtd_info *mtd, loff_t offs,
 	if (offs < 0 || offs + ops->len > mtd->size)
 		return -EINVAL;
 
-	if (!mtd_oob_range_valid(mtd, offs, ops))
-		return -EINVAL;
-
-	return 0;
+	return mtd_check_oob_range(mtd, offs, ops, false);
 }
 
 static int mtd_read_oob_std(struct mtd_info *mtd, loff_t from,
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index c25b2e25cfdf..5d3600a8abac 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -10,7 +10,8 @@ int del_mtd_device(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);
-bool mtd_oob_range_valid(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops);
+int mtd_check_oob_range(struct mtd_info *mtd, u64 start, struct mtd_oob_ops *ops,
+			bool check_write);
 
 static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
 {
@@ -26,23 +27,29 @@ struct mtd_oob_span {
 	struct mtd_info *mtd;
 	u64 start;
 	u64 len;
+	bool writable;
 };
 
 static inline struct mtd_oob_span mtd_oob_span(struct mtd_info *mtd, u64 start)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
 	u64 len = start < mtd->size ? mtd->size - start : 0;
+	u32 flags = mtd->flags;
 
 	while (len && master->master.oob_device) {
 		start = mtd_get_master_ofs(mtd, start);
 		mtd = master->master.oob_device(master, &start);
 		if (!mtd)
 			return (struct mtd_oob_span){};
+		flags &= mtd->flags;
 		len = min_t(u64, len, mtd->size - start);
 		master = mtd_get_master(mtd);
 	}
 
-	return (struct mtd_oob_span){ .mtd = mtd, .start = start, .len = len };
+	return (struct mtd_oob_span){
+		.mtd = mtd, .start = start, .len = len,
+		.writable = flags & MTD_WRITEABLE,
+	};
 }
 
 /* Number of requested spare bytes addressable before the end of the span. */
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 6dda43f1b56a..2992bbe59b89 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,9 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @check_oob_write: check a write's mode and geometry without performing I/O;
+ *	return 0 or a negative errno. standalone_oob means the entire request
+ *	is OOB-only on this device.
  * @oob_device: find the member of a composite MTD and translate its data offset
  *
  * This struct is embedded in mtd_info and contains master-specific
@@ -234,6 +237,8 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	int (*check_oob_write)(struct mtd_info *mtd, u64 to,
+			       struct mtd_oob_ops *ops, bool standalone_oob);
 	struct mtd_info *(*oob_device)(struct mtd_info *mtd, u64 *start);
 };
 

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
