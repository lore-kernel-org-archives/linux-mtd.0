Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22084606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 22:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=End9nQ9N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnZ8McRu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4q1We+1wfchdxO3gjtJuVCAjA13LMRfo/NJhepVhV4o=; b=End9nQ9NqXE66JECN2V9FFqZds
	hqvAr8RAKTdq9sxD1oSIopmRx/G+7eVWv7WoIfivbUHTwODrmYVeL/FjE7pgKYltYxivYgMcXMTJF
	dSnSrdj7NOo/nhRo6xHAf1AQH4g6Q8QEaOSXpe3oeYrZT1+TXbmTBFCklrfaPWdAVwV8NGmSTivz7
	O718z45tat3f+WHBc7sBpH9eyGAxPOsTgKO+6SJGQoHobB/MjhsE+qUKGLDhiLo5mLiH6E7mnVqbz
	Jxg8oTw6hB1OQjF0Mb/zXyZQdy9IQ+CnrU4buIvgqj7/1tBY+n3KBMxAB2POS9Qtx4CVJ8VoPv98j
	XcFOLQMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbyV-00000001gvH-1CCk;
	Fri, 04 Dec 2026 22:41:55 +0000
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbyS-00000001guY-24ZP
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 22:41:54 +0000
Received: by mail-oi1-x22d.google.com with SMTP id 5614622812f47-53dbe9b8d6eso1416369b6e.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 14:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796424111; x=1797028911; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNZN4HN0iarz8uiHWLWlVZj+K8LaQpc5Il8O8NMbuXc=;
        b=fnZ8McRu/IYbDmffVHzORQAljAVaPw0E4kdFTEMlVaTJpNvKkJALHtB3tctKHQfU14
         Atp8iEbMUpYLjUNilsp4JYhJNVPj3YmFFXVhXniLcYpTi+mVlqZv1T1Fmw8w3LLZtpAo
         +hzTiGqFlDpGRO9gffgI/4BCGzO+GtxL0IhdWojIQhp3wb/49d4MBARiPSJE8IEfNDhT
         tk44UMERoKUUCM4x2yJ329LNh/g3pxBgQMAyk9Mop4JL2Ab1dmOr+XtSJZJ78670Kzcf
         G5Zr9P4gSDSQ6UWav9inszwLwqM7S9+huuluXmXRHRWlLQEaxG08yCUL3ur4xtb79hbk
         yXOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424111; x=1797028911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNZN4HN0iarz8uiHWLWlVZj+K8LaQpc5Il8O8NMbuXc=;
        b=E9NcPxAFt83khifrankGDCnjNDAw7qb67olKY6oGrIZSTHDdkdZJyF+ZYk1NFKrDx0
         WJqQE96VxvVih7D2VDIxh1/TBAA28huS1N8USuuRpc5v8Gx20ZcHGrlvxrLsGclYp7II
         iIhCU33zm3fNP96Vztyvul1Lu2vipYS1IB/AXDX3SJMlH/Zqd/NKFvbsi4dJc27LS2SU
         oTJNgtpF9P26FOT4mfYgTRK1ZFg8ZCR5NVIn4o/TPTIwrZjdYFkgegYmBAXI2wRIPnMz
         GWOKDYcyAUQSReTs1ggZYY5fxjSOnoMtQQg7kah5Ilfv8cLEJAcrlb5Po7p0qqqImx0y
         +ygg==
X-Gm-Message-State: APuU4Z/cn/o7X5D9U38Ib4t2TLxWcgIfNzhUjf1apRir+DuMquExbEQo
	GPKUh9XIOAahF8I0l/wPaWBHLTs4w6CJaQVZC5n/Fg62K+uERZxKC5/rVUnT+aru29w=
X-Gm-Gg: AZFdTZf/acJgBWrs8VWqd22grLu+RfIsEgFrhSYOHJjTxNWnVpVxojgnXiqGDa1ZW+5
	3Ejk/dt6lNHvIA/tujJvvl79PlAfdkwQbflmRJz1K0vWRLZVu/C3s9HfsbXrBhBB9MT8Qflg6oP
	dKZEPo4ICEviA3QzARe3wc3D8R3arrQ/EnxAl55jt5UY1dDGOe2IeF8wVahprLsYL6s6QPU+5qH
	7sx7dVVpW4fpaswDyfB4jRx7Q47aIINWRnpX9dUJ4K9dWFx2HMpX5dILC6o+kbIdoez+FcGueQH
	y+Xf+DXB66blB1IqiKYIGuofMdVJJL9OhrHn3Dlu6eypLEn3I16blJiNLyjXQnd9D+oIbTXGvUO
	3fHXNhFfVR90RCCZkFKOKWOYXh0XmfFwi5GaqY4Icr3d4PdTARqd4XGjOXxXbzPW5LltU2tynjy
	7zZyNccRgTqR6SsY63FhA5dXdmJlqODF5hAaDRWOD+nO4dsV5+y1SvyyRk4hYjPeWU/drFBnx+C
	Rc0xonn8J70AlVD5h6CCzYPRnPkvJBxwNiFACNSumkFcMsDDCAI8MJcq2sg5oujTdBeiwgA1yvX
	9edlQiqjgJEBTCGS/gPrpKU+rh7ShdQcdekzsQoDYeFhXTRSam8fhv0hM/djCewe22RurU47A2o
	ndnJZkMexVrV70o9nQXm0Sf15uJ/V01Sb1QaeDpxxYL6g7qPoe/aC7ITwwAecs01V2IdbNw0Jh2
	lutWFVd+Qpq9P1cMFCRQTELT29Lv2+8ON+Y9G016ZhKAm9g19chZWfyUw=
X-Received: by 2002:a05:6808:15a9:b0:544:9281:a3a9 with SMTP id 5614622812f47-57f2078706cmr2467211b6e.19.1796424111292;
        Fri, 04 Dec 2026 14:41:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a7d01sm2535699b6e.8.2026.12.04.14.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:41:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:01 -0700
Subject: [PATCH v4 1/2] mtd: rawnand: serialize OTP operations in the core
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-1-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_144152_566020_7D2D8546 
X-CRM114-Status: GOOD (  18.58  )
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

OTP operations on Macronix MX30LFxG18AC chips switch the device into a
dedicated mode before reading or programming pages. Their protection-
register MTD callbacks bypass the raw NAND read/write wrappers. A
concurrent NAND operation can therefore access the device while OTP
mode is active, and OTP access can bypass the normal wait for a
suspended chip.

Add OTP callbacks to nand_chip_ops and route raw NAND protection-
register requests through core wrappers. The wrappers hold the chip and
controller locks around each callback, so normal NAND I/O cannot
interleave with OTP access. If the chip is suspended, OTP access waits
for nand_resume() to clear the suspended flag.
Device-specific callbacks retain target selection and OTP mode handling.

Fixes: e87161321a40 ("mtd: rawnand: macronix: OTP access for MX30LFxG18AC")
Cc: stable@vger.kernel.org
Cc: Arseniy Krasnov <AVKrasnov@sberdevices.ru>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c     | 106 +++++++++++++++++++++++++++++++++++
 drivers/mtd/nand/raw/nand_macronix.c |  32 +++++------
 include/linux/mtd/rawnand.h          |  24 ++++++++
 3 files changed, 145 insertions(+), 17 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 58dbcb004a62..5c877e2536e4 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -6180,6 +6180,98 @@ static const struct nand_ops rawnand_ops = {
 	.isbad = rawnand_isbad,
 };
 
+static int nand_get_fact_prot_info(struct mtd_info *mtd, size_t len,
+				   size_t *retlen, struct otp_info *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.get_fact_prot_info(chip, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_read_fact_prot_reg(struct mtd_info *mtd, loff_t from,
+				   size_t len, size_t *retlen, u_char *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.read_fact_prot_reg(chip, from, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_get_user_prot_info(struct mtd_info *mtd, size_t len,
+				   size_t *retlen, struct otp_info *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.get_user_prot_info(chip, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_read_user_prot_reg(struct mtd_info *mtd, loff_t from,
+				   size_t len, size_t *retlen, u_char *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.read_user_prot_reg(chip, from, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_write_user_prot_reg(struct mtd_info *mtd, loff_t to,
+				    size_t len, size_t *retlen,
+				    const u_char *buf)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.write_user_prot_reg(chip, to, len, retlen, buf);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_lock_user_prot_reg(struct mtd_info *mtd, loff_t from,
+				   size_t len)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.lock_user_prot_reg(chip, from, len);
+	nand_release_device(chip);
+
+	return ret;
+}
+
+static int nand_erase_user_prot_reg(struct mtd_info *mtd, loff_t from,
+				    size_t len)
+{
+	struct nand_chip *chip = mtd_to_nand(mtd);
+	int ret;
+
+	nand_get_device(chip);
+	ret = chip->ops.erase_user_prot_reg(chip, from, len);
+	nand_release_device(chip);
+
+	return ret;
+}
+
 /**
  * nand_scan_tail - Scan for the NAND device
  * @chip: NAND chip object
@@ -6443,6 +6535,20 @@ static int nand_scan_tail(struct nand_chip *chip)
 	mtd->_block_isbad = nand_block_isbad;
 	mtd->_block_markbad = nand_block_markbad;
 	mtd->_max_bad_blocks = nanddev_mtd_max_bad_blocks;
+	if (chip->ops.get_fact_prot_info)
+		mtd->_get_fact_prot_info = nand_get_fact_prot_info;
+	if (chip->ops.read_fact_prot_reg)
+		mtd->_read_fact_prot_reg = nand_read_fact_prot_reg;
+	if (chip->ops.get_user_prot_info)
+		mtd->_get_user_prot_info = nand_get_user_prot_info;
+	if (chip->ops.read_user_prot_reg)
+		mtd->_read_user_prot_reg = nand_read_user_prot_reg;
+	if (chip->ops.write_user_prot_reg)
+		mtd->_write_user_prot_reg = nand_write_user_prot_reg;
+	if (chip->ops.lock_user_prot_reg)
+		mtd->_lock_user_prot_reg = nand_lock_user_prot_reg;
+	if (chip->ops.erase_user_prot_reg)
+		mtd->_erase_user_prot_reg = nand_erase_user_prot_reg;
 
 	/*
 	 * Initialize bitflip_threshold to its default prior scan_bbt() call.
diff --git a/drivers/mtd/nand/raw/nand_macronix.c b/drivers/mtd/nand/raw/nand_macronix.c
index 16847f28b19d..30e42594daec 100644
--- a/drivers/mtd/nand/raw/nand_macronix.c
+++ b/drivers/mtd/nand/raw/nand_macronix.c
@@ -326,7 +326,7 @@ static void macronix_nand_deep_power_down_support(struct nand_chip *chip)
 	chip->ops.resume = mxic_nand_resume;
 }
 
-static int macronix_30lfxg18ac_get_otp_info(struct mtd_info *mtd, size_t len,
+static int macronix_30lfxg18ac_get_otp_info(struct nand_chip *nand, size_t len,
 					    size_t *retlen,
 					    struct otp_info *buf)
 {
@@ -368,18 +368,16 @@ static int macronix_30lfxg18ac_otp_disable(struct nand_chip *nand)
 				 feature_buf);
 }
 
-static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
+static int __macronix_30lfxg18ac_rw_otp(struct nand_chip *nand,
 					loff_t offs_in_flash,
 					size_t len, size_t *retlen,
 					u_char *buf, bool write)
 {
-	struct nand_chip *nand;
 	size_t bytes_handled;
 	off_t offs_in_page;
 	u64 page;
 	int ret, cleanup_ret;
 
-	nand = mtd_to_nand(mtd);
 	nand_select_target(nand, 0);
 
 	ret = macronix_30lfxg18ac_otp_enable(nand);
@@ -418,11 +416,13 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 
 out_otp:
 	if (ret)
-		dev_err(&mtd->dev, "failed to perform OTP IO: %i\n", ret);
+		dev_err(&nand_to_mtd(nand)->dev,
+			"failed to perform OTP IO: %i\n", ret);
 
 	cleanup_ret = macronix_30lfxg18ac_otp_disable(nand);
 	if (cleanup_ret)
-		dev_err(&mtd->dev, "failed to leave OTP mode after %s\n",
+		dev_err(&nand_to_mtd(nand)->dev,
+			"failed to leave OTP mode after %s\n",
 			write ? "write" : "read");
 
 	nand_deselect_target(nand);
@@ -430,22 +430,22 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 	return ret ? ret : cleanup_ret;
 }
 
-static int macronix_30lfxg18ac_write_otp(struct mtd_info *mtd, loff_t to,
+static int macronix_30lfxg18ac_write_otp(struct nand_chip *nand, loff_t to,
 					 size_t len, size_t *rlen,
 					 const u_char *buf)
 {
-	return __macronix_30lfxg18ac_rw_otp(mtd, to, len, rlen, (u_char *)buf,
+	return __macronix_30lfxg18ac_rw_otp(nand, to, len, rlen, (u_char *)buf,
 					    true);
 }
 
-static int macronix_30lfxg18ac_read_otp(struct mtd_info *mtd, loff_t from,
+static int macronix_30lfxg18ac_read_otp(struct nand_chip *nand, loff_t from,
 					size_t len, size_t *rlen,
 					u_char *buf)
 {
-	return __macronix_30lfxg18ac_rw_otp(mtd, from, len, rlen, buf, false);
+	return __macronix_30lfxg18ac_rw_otp(nand, from, len, rlen, buf, false);
 }
 
-static int macronix_30lfxg18ac_lock_otp(struct mtd_info *mtd, loff_t from,
+static int macronix_30lfxg18ac_lock_otp(struct nand_chip *nand, loff_t from,
 					size_t len)
 {
 	/* See comment in 'macronix_30lfxg18ac_get_otp_info()'. */
@@ -459,7 +459,6 @@ static void macronix_nand_setup_otp(struct nand_chip *chip)
 		"MX30LF2G18AC",
 		"MX30LF4G18AC",
 	};
-	struct mtd_info *mtd;
 
 	if (match_string(supported_otp_models,
 			 ARRAY_SIZE(supported_otp_models),
@@ -474,11 +473,10 @@ static void macronix_nand_setup_otp(struct nand_chip *chip)
 	bitmap_set(chip->parameters.set_feature_list,
 		   ONFI_FEATURE_ADDR_30LFXG18AC_OTP, 1);
 
-	mtd = nand_to_mtd(chip);
-	mtd->_get_user_prot_info = macronix_30lfxg18ac_get_otp_info;
-	mtd->_read_user_prot_reg = macronix_30lfxg18ac_read_otp;
-	mtd->_write_user_prot_reg = macronix_30lfxg18ac_write_otp;
-	mtd->_lock_user_prot_reg = macronix_30lfxg18ac_lock_otp;
+	chip->ops.get_user_prot_info = macronix_30lfxg18ac_get_otp_info;
+	chip->ops.read_user_prot_reg = macronix_30lfxg18ac_read_otp;
+	chip->ops.write_user_prot_reg = macronix_30lfxg18ac_write_otp;
+	chip->ops.lock_user_prot_reg = macronix_30lfxg18ac_lock_otp;
 }
 
 static int macronix_nand_init(struct nand_chip *chip)
diff --git a/include/linux/mtd/rawnand.h b/include/linux/mtd/rawnand.h
index 43fefff02025..b08aaadf133c 100644
--- a/include/linux/mtd/rawnand.h
+++ b/include/linux/mtd/rawnand.h
@@ -1191,6 +1191,16 @@ struct nand_legacy {
  * @unlock_area: Unlock operation
  * @setup_read_retry: Set the read-retry mode (mostly needed for MLC NANDs)
  * @choose_interface_config: Choose the best interface configuration
+ * @get_fact_prot_info: Get information about the factory protection area
+ * @read_fact_prot_reg: Read the factory protection area
+ * @get_user_prot_info: Get information about the user protection area
+ * @read_user_prot_reg: Read the user protection area
+ * @write_user_prot_reg: Write the user protection area
+ * @lock_user_prot_reg: Lock the user protection area
+ * @erase_user_prot_reg: Erase the user protection area
+ *
+ * Protection-register callbacks are called with the chip and controller
+ * locked. They select and deselect the target as required.
  */
 struct nand_chip_ops {
 	int (*suspend)(struct nand_chip *chip);
@@ -1200,6 +1210,20 @@ struct nand_chip_ops {
 	int (*setup_read_retry)(struct nand_chip *chip, int retry_mode);
 	int (*choose_interface_config)(struct nand_chip *chip,
 				       struct nand_interface_config *iface);
+	int (*get_fact_prot_info)(struct nand_chip *chip, size_t len,
+				  size_t *retlen, struct otp_info *buf);
+	int (*read_fact_prot_reg)(struct nand_chip *chip, loff_t from,
+				  size_t len, size_t *retlen, u_char *buf);
+	int (*get_user_prot_info)(struct nand_chip *chip, size_t len,
+				  size_t *retlen, struct otp_info *buf);
+	int (*read_user_prot_reg)(struct nand_chip *chip, loff_t from,
+				  size_t len, size_t *retlen, u_char *buf);
+	int (*write_user_prot_reg)(struct nand_chip *chip, loff_t to,
+				   size_t len, size_t *retlen, const u_char *buf);
+	int (*lock_user_prot_reg)(struct nand_chip *chip, loff_t from,
+				  size_t len);
+	int (*erase_user_prot_reg)(struct nand_chip *chip, loff_t from,
+				   size_t len);
 };
 
 /**

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
