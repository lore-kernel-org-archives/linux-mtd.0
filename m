Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9046A606A322
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 17:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZffWOjYk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NimaHgi+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mDfQyqsKiB49KInxWupAkPsHcvWBotPPLHEb0tkuB3c=; b=ZffWOjYkh/khh5YaU3lO5J1HVB
	T7mff8KKVqkn1yB5VrI7EMzn+x837aKrfUZiHv49usCw6GixpauVI8zexOjOXUcB0ncbOGDNQDC+1
	Ii2R0ICS0ewRp5d+4zh0XRp7w4l4NMhKwtd7WwIYCAyGczaw+7PAa7xrkev9BLG9A4P5Gha2Ux76C
	y2kzxWOA/idSlqVxoxxLc3lCruWzFO+NQ+BCbERFsVtjf7pu7t8B6Pw20jidL58wwvLcNxUCSdu5Q
	7QOKp185HshDXxxu7/eu3NSSkUz3ziyz6p8R8VPNJmKdjfLSI4MQezhLnMmddlAkvTUeeBvWGO8lR
	Ta0oGPSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYS0r-00000008zgy-1oCa;
	Tue, 01 Dec 2026 17:51:33 +0000
Received: from mail-pj1-x1064.google.com ([2607:f8b0:4864:20::1064])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYS0o-00000008zg2-3JYv
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 17:51:32 +0000
Received: by mail-pj1-x1064.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1633124a91.0
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 09:51:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147490; x=1796752290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LoOcghS/lmKF4CTpBJboJdRhTb6FMLieU39beppyPR8=;
        b=m+31qnCGdp6bKrPtwE2YE3374TANpNcLNGBTGenFxhTVQPL6uHlIb0Y9jZSTpzCav2
         1V/FpgtRwQ33zepQ6i+ZGN55/F4z1Bk3P98zrU7AXZz9j2LI8BsxHuJ32c31o0BUltvF
         wYkJcDQ51P6OSd9Mp6T+DWbvYGDZkQVlwc4CbrZZ35HPL3olGBCAnA3TInzG76ZaPiGn
         72/IqxDCgZ+omhNWtUH3nn6SQfOEg9zFwx9xrwGBkVmGuMHFgllFEecqNdpgTCqPZE2S
         +lTlVZJtoQd3JlH6AqjDWJmUlj6MvuoO2/leiHxfeq27ThIamZ64LLR+wtdqArd568l3
         IlEg==
X-Gm-Message-State: APuU4Z8t6Ea8PPK7yoRYyFqOzxiqUbF/CzxDohEYDKPO69td86Fm4c3t
	w1tmn8X9eQgKYl5p4/+1pL0JjWV0DoRx682ygpYkHQBkmsGmba9eMuS9C1q1uxhKyG/KADj6Qim
	mLZH9q4r4Jj2q7D2ezps6E1SFCeoxfkJLUnoDr8+2E4hGAg/vhMFwXP1xbb6haER92A3Agu9pKF
	tmu/VC5ywxAx4k/xi9IUysp23++U+MszR16WagJT29/cDX8Ao8H1kflhvw02J+rrcrkJ3SKUY08
	aRGXIIf0mlBbJOcQCt7pT9Hfg==
X-Gm-Gg: AZFdTZe2DDWXl72vZXznyiXcVCz2rOIsYbGcZcTndPPxbSmTWYKgyvZoCdUQwh344c2
	Ofp46zKgrKljOO9mGMb5hYwqFuyV3/ErkrBoSNarWi4gWtlnMb4gLN781IDFCRs1B0MqfEEaPNy
	gxcfYBJ5zRazVmLQsDecS2XN9YLOC0p4lJyDTAkbqkvYw4xrFc9avIrL1ClZ2ZXz/weSYK3S6rN
	LS9pcpMmPnQZrVyOV9G6SemNXJ+b9xb2MXwEmrkopfqgYpZqx3CLdknnsG53r2wXlQK8dbm4FaK
	kjnZnahOk7P0+oH23h6PbdToFOLTVxiJp4ItvDUJPQNixm3+lYsrDdpR7zrLEmkVq1Yoox/uKI0
	DI7A45mo7UpGY4Xfl9bWTzR7DoirUd7Vecr3lPaprOlxJROYk8Lx69t4XGP4a5VLcW0hM2ILEwB
	UQc19W/M+c6o7oHbFEzVV88Hb0+3CwZGU+OdPvRgpDIKQ=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:9bfa:72b1 with SMTP id 98e67ed59e1d1-3b41c942d13mr39331699a91.49.1796147489565;
        Tue, 01 Dec 2026 09:51:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff51aa0sm10424544a91.2.2026.12.01.09.51.29
        for <linux-mtd@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:51:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so1257803385a.0
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 09:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147488; x=1796752288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LoOcghS/lmKF4CTpBJboJdRhTb6FMLieU39beppyPR8=;
        b=NimaHgi+fKqEwjw6aOZTHmowFa9ESqFlp9aPEGKr/8kL1X4JP5mw9sc+LW6X0ZUl8q
         GPMQ7Z+XPumfGUmQcUpHQ7Goq4xo7u9q58svLD/T7OGu9eYcKhBoIKFQxpkbjdFWcsdp
         0lcL1z+HOnQcR8WM8ym9YSzlwIl0b0htFWldg=
X-Received: by 2002:a05:620a:f0f:b0:949:57b4:388b with SMTP id af79cd13be357-949bab0eb6cmr7414563685a.41.1796147488369;
        Tue, 01 Dec 2026 09:51:28 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:949:57b4:388b with SMTP id af79cd13be357-949bab0eb6cmr7414555685a.41.1796147487707;
        Tue, 01 Dec 2026 09:51:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3ba04bsm2913344985a.24.2026.12.01.09.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:51:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	David Regan <david.regan@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
Date: Tue,  1 Dec 2026 09:51:20 -0800
Message-Id: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_095130_864736_A6C4D4EE 
X-CRM114-Status: GOOD (  12.01  )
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

Add support for the FM25S01, identified by device ID 0xa1. It has the
same manufacturer ID, read/write/update cache variants, 1 Gbit array
organization and 1 bit/512 bytes ECC requirement as the already
supported FM25S01A, but has a 128 byte OOB area per page instead of 64
bytes.

Unlike FM25S01A it exposes an ECC OOB region (64/64 split with the ECC
bytes in the upper half). This is the same layout as FM25G01B, so reuse
fm25g01b_ooblayout.

Signed-off-by: David Regan <david.regan@broadcom.com>
[florian: commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:

- re-use fm25g01b_ooblayout rather than create a new one
- update commit message description to be more specific about the
  device's geometry

 drivers/mtd/nand/spi/fmsh.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
index 6352e9c9e502..a2bdf3a44503 100644
--- a/drivers/mtd/nand/spi/fmsh.c
+++ b/drivers/mtd/nand/spi/fmsh.c
@@ -216,6 +216,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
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
+		     SPINAND_ECCINFO(&fm25g01b_ooblayout, NULL)),
 	SPINAND_INFO("FM25S01A",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
 		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
