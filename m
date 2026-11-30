Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF1C606A337
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 22:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sed8Zho1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MuYNsx28
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3fDEzVr0srT55gBlwQQzE6kpSTIW9eTY9h30Kmh67/4=; b=sed8Zho1DaiQdyGGdsV3Z1IcGB
	njW47NFxoxLe/KxpoVzUXjy90gSxsfvQygvFx9Xu8p+meSnqBzAA5oDmaaFD5THMrR7YiZgTQi7Y5
	Fdv6t+451FNnx+VwxwRmGpeOsoeOyQbiSYp3HXAI5Er9YrE45SJYrtQ+r4PdBBUeh2jezKsqby4rY
	HPf0vlpwLUmsgO1+PMeAvlCTXVAhqDTqcZ0A/eHtPPX1cUphaLhp0XesyhowJJIaCmxYOluKmr3LX
	QUVN22h/qR+JdUd6HZYcNbsTidhA0dOPR6QNgntQgTJ+OIv657pSTby2lu4nRst3D1Hv0zNugjLT0
	cMoNavZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYACv-000000060GN-2vW9;
	Mon, 30 Nov 2026 22:50:49 +0000
Received: from mail-dy1-x1361.google.com ([2607:f8b0:4864:20::1361])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYACr-000000060Fn-3pYC
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 22:50:47 +0000
Received: by mail-dy1-x1361.google.com with SMTP id 5a478bee46e88-3869f03af6aso10374348eec.1
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 14:50:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079045; x=1796683845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hreF01eWZnaAlYwD7ww2UGEJXBkUE3YB16QrjsJ8TSg=;
        b=YpCy6QxirvtGLSBjhEkq5NXv0adBKaTZaVHxPh7rOuw+nQGw+KjhFdV70gcgPZzSG8
         MbgGakaWHwgR9H1GSgk0XoNBShRz+Egzfuf3jvas0DR3l5pHlRFk7U4u6EnPA6s7M2SK
         N2aUaklzsXe9Jq3wdU5gatYO4/SkcaJYjs9ZVk2348aNPF7Vovknns22q3YOxfkJzvPE
         F1IwMm31Elidryd2BUndHpOneri6koN7edKeJvKy5Jc1P9OH8VICzETCKusHJOwcQhpM
         HI738atZXaKDrm17LscRyNcu4jgqJ2MPjAQqVQGB1z/u/elVRh55WHUEGdgiSaaDUINE
         6LYg==
X-Gm-Message-State: APuU4Z+dkC2MVd5cKbGU4nX0DmjfZbqQCf3+VpBUhsHqFHlxSObrjTPM
	2xcYWBQUS5jvcd+Cw1iEZj6fJ7Gqf9oLClCa2/BWh0/9yuDA+Rrt46fT6HES7JtMfS58j1lSKrH
	wDeUOApvVeKbHZxri2WziyjbSoYve4ctTeXQ873Vn4VkOQ+HR8QqLbtBs1Zy+Hh5BQZN4JiJOzs
	pMen17aX+m9I0d8M0MSKkRo3yDywgwPsQBqdyKvZ/MWuAQNgT/ktzNGVKpwiMxNck0ZkU3yeO9j
	dSQLpolXzHc5ankkWW2+KHkBw==
X-Gm-Gg: AZFdTZfYcv4FuE5fpOUwepSRA9ZpWLxwvE9yw1dVFM8lTQbpn4kQupiXP0mfIZunJ62
	+sq+hO2PJLwbKoNchgzuXpAM6tHZpGbTalRp3m3zB9ZZX2yTGYOfC0DnOfALpdArwbYmklhzf5D
	ocV6BEKM8T8jdAc9hO5ut4I5cw2eUeqMkFD1WFLar95Anj2SWUHjkWckPldRSK+iP1RA7Hue42o
	VWZuBQ1bOJGFFsW21mJmwom+AlUzfIAb+6Q2Xy5ibaQB/qmdw3ROPz2Nx6zUe2ceN1W7G1arDDE
	HHvWY6+yAre1T516oDCmlJSJlIc3mnoDp5XSK6HLB/RS9PXLtYz1gFB/k1j0ZW3oE8bRchG+Ssv
	F9qt5TTnZvrqjvjySxWBQ6Xsm2NM4to5SRov/6DnIZR6CJPUQpecbiDXZySXt/ntsxAYkrOGR+f
	WRcGpJzpKOSUkA8Gl397d5UjXrh7qpZtD4OEDV/iRx
X-Received: by 2002:a05:7301:3c0b:b0:386:d466:51f1 with SMTP id 5a478bee46e88-386db4e2b51mr23702840eec.4.1796079044466;
        Mon, 30 Nov 2026 14:50:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386a58bd934sm5188813eec.29.2026.11.30.14.50.44
        for <linux-mtd@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:50:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92125693bc6so214895336d6.1
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 14:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796079043; x=1796683843; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hreF01eWZnaAlYwD7ww2UGEJXBkUE3YB16QrjsJ8TSg=;
        b=MuYNsx28T2v5b6lrThu9XmA7TWZxljBTfutXs2nH5lgzUgmdSEeV5ZLPDBcGFCbgt1
         Nx9CfiyLZhUmFbDOsGchkozpeBhasNk/ewt0wcy5VcoisBfZfLfMZB2obi4NTCmytwpX
         CPGvc7F27N1LS1+cB3LlRM35CAMFcm8sBugPk=
X-Received: by 2002:a05:6214:c63:b0:921:4321:f5d6 with SMTP id 6a1803df08f44-9214321fbadmr547611916d6.34.1796079043168;
        Mon, 30 Nov 2026 14:50:43 -0800 (PST)
X-Received: by 2002:a05:6214:c63:b0:921:4321:f5d6 with SMTP id 6a1803df08f44-9214321fbadmr547611316d6.34.1796079042490;
        Mon, 30 Nov 2026 14:50:42 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm302808546d6.45.2026.11.30.14.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:50:41 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	David Regan <david.regan@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Aleksandr Mineev <sanderrrs@gmail.com>,
	Ziyang Huang <hzyitc@outlook.com>
Subject: [PATCH] mtd: nand: spi: fmsh: add FM25S01 support
Date: Mon, 30 Nov 2026 14:49:42 -0800
Message-Id: <20261130224944.1690846-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_145045_955930_EFD5538C 
X-CRM114-Status: GOOD (  13.78  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Regan <david.regan@broadcom.com>

FM25S01 is an earlier, lower-density sibling of the already supported
FM25S01A (same manufacturer ID, same read/write/update cache variants
and memory geometry, 1 bit/512 bytes ECC requirement), identified by
device ID 0xa1. Unlike FM25S01A it exposes a real ECC OOB region
(64/64 split) rather than none.

Signed-off-by: David Regan <david.regan@broadcom.com>
[florian: commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/mtd/nand/spi/fmsh.c | 39 +++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
index 6352e9c9e502..2bf73e6dfb7a 100644
--- a/drivers/mtd/nand/spi/fmsh.c
+++ b/drivers/mtd/nand/spi/fmsh.c
@@ -112,6 +112,31 @@ static int fm25g01b_ecc_get_status(struct spinand_device *spinand,
 	return -EINVAL;
 }
 
+static int fm25s01_ooblayout_ecc(struct mtd_info *mtd, int section,
+				 struct mtd_oob_region *region)
+{
+	if (section)
+		return -ERANGE;
+
+	region->offset = 64;
+	region->length = 64;
+
+	return 0;
+}
+
+static int fm25s01_ooblayout_free(struct mtd_info *mtd, int section,
+				  struct mtd_oob_region *region)
+{
+	if (section)
+		return -ERANGE;
+
+	/* reserve 2 bytes for the BBM */
+	region->offset = 2;
+	region->length = 62;
+
+	return 0;
+}
+
 static int fm25s01a_ooblayout_ecc(struct mtd_info *mtd, int section,
 				  struct mtd_oob_region *region)
 {
@@ -185,6 +210,11 @@ static const struct mtd_ooblayout_ops fm25g01b_ooblayout = {
 	.free = fm25g01b_ooblayout_free,
 };
 
+static const struct mtd_ooblayout_ops fm25s01_ooblayout = {
+	.ecc = fm25s01_ooblayout_ecc,
+	.free = fm25s01_ooblayout_free,
+};
+
 static const struct mtd_ooblayout_ops fm25s01a_ooblayout = {
 	.ecc = fm25s01a_ooblayout_ecc,
 	.free = fm25s01a_ooblayout_free,
@@ -216,6 +246,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&fm25g01b_ooblayout,
 				     fm25g01b_ecc_get_status)),
+	SPINAND_INFO("FM25S01",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xa1),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(1, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     0,
+		     SPINAND_ECCINFO(&fm25s01_ooblayout, NULL)),
 	SPINAND_INFO("FM25S01A",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
 		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
