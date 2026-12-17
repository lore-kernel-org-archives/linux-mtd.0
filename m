Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067E3606A327
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 02:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J3xCGpvK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfa1yTKi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JQ4RXbKpb3lmMwivfWJx53f7aZ6434lhKd3YUjrulcA=; b=J3xCGpvKCot0PhxzMpMtdWhenp
	NMHDMmbQbKUWkeyMMaTft9wSlDZXZLUZLG4hzbynoGRpBiIvDOMZ4xTmooBTV0FC9aCfx/WrUux3l
	uxLiejRam1gXyFVAoVRFpAxLpTJmYurXIOGGbt+XK/vGA3ZISKHM79y51Cw2R1HzFQun60o4gt5YH
	IFRTjh3ka7kHBEALC2TRQePbCLLmPQ+lrd4FPb14Flq7i3cqMVN6j/iX4szJjgN2W6HjI6fWrBTCs
	pGRjtvwMo7gfoB0EalSVd+GXBnTnQ80dt8PypqqjDz2GPRizjevTCuwcrx8BkB86k4AaHYTY9AO7m
	jiO5P4iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe13U-0000000FXdk-2cFE;
	Thu, 17 Dec 2026 02:17:16 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe13Q-0000000FXdO-2JKa
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 02:17:14 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f037bc348dso1818165ad.0
        for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 18:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473831; x=1798078631; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49QKcJ5urSBtG/jGSB17jqL4zNasWEvusvZQbHa+9QQ=;
        b=kfa1yTKi1ywVCUIuLEUqZx1HG5aEri+kw+0f4v6Z0khWmBq5hejCbhr1w2kGgmrjlI
         6wcp8vS3Ad1VjT+RaVreVL6EfgXnbHserDfpNiq5Ej6Btg4Oh79NJgi6MQxJVKjI5YS0
         DS/b2G4CDKXvZt4hnebXBQhRpOFk8NH4a+XbLA0qDuub5ZMlTcWy5DkPpYMHybBWZATJ
         Zy8bmrbiJQsMpNlyp3p8Hak/rRP2Vay3eaTCaSiODA2f2qNKzaM1MybtUU5K2lb1Q1ud
         iqCP8RxLZGtqNxLOqbUWr2Z9oqMT68IehjJD5RKtsVSDO4+1VE1iepY21Z8zYhO8emp7
         Nr7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473831; x=1798078631;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49QKcJ5urSBtG/jGSB17jqL4zNasWEvusvZQbHa+9QQ=;
        b=MQ5vrBTWzrfgEflXvqT59FeFjYyN4dmtX+sT2drc9Yb+jEL/st4hSjekwsxEOh4lK5
         McvDN/k+9j4zpM9U8CNePoSCNU8TN3rWEMvqxcSI6LTwpwsiQpzMA7xb1yCijNm284r2
         stutziJJjq/apZYPvBxnX+il4cg2dBNbWXYsOXLM/US/892BPniafFv4g8pnoaTF7dO2
         IssZ6GaANiY6R7ummXYuUNkidChchC9Eu2+fgpvxNDI7MJi6a0SdTMB3ke7P5HDKHal+
         +/zKeYSnd64e77FGPDJQKiImxIW+6m1sRzzoGeMy9/HDrfUb+nJ2d9KLbwxL8De0I+9m
         fDSQ==
X-Gm-Message-State: AB4q+uEckRTlPwssWAnO7ObL5oEQes6CmzPcnNZPUBmDoSS5q8QIaXTY
	yLTFfB2hfvKM+RgHPSj/StEtcDGV6R7RJpanfdEpj070oxc05SX1ttR6
X-Gm-Gg: AZFdTZcTTYsOHNem423e4hh7G6TIR5YI3t4T1wkBe/cPGQMflqCsvLes6X04Ge6V/E9
	BgrIW1Mwp2g8dobq80qY2Y7tNUkQLY3p6+qP2VvNgXMgYLD1D6z13nISoCyNXaBxmg829++z24g
	BxahIMzV/5vx7/lB9oXP00JYaY0UffSNu+kTl+7rFl6CT/fVvQ6gsW2Dow0xrGBWgtkvf7dsuZ8
	nbWUHnYQMbA2ffs5rcZdApRVVtPrFp/h7IYTaHvcYt5JQ5o9H+wTcnR11OQYD6s/FZI+sDpLRrd
	gNRmDYtYhbPPsLhhQWoWU1KSjZhdvGSnSig9Z6tTSNaDA0uBx7jgrl1FXkXffFt7s4KIQcMTk9O
	oLw/1ZrP+79C7eTaQwhvW9kJ+shni/Dex/ySTPgp6XHePz5KpnJsIgMd58NjLmeEVXcyfCwfa9Y
	Sp+kMkKojnNLplQpbtFAGV6Sh6RsUKhMx9MHmibhDVA+GIQWnRdez0omJgmUYq2iLU1wN16KuKB
	FiKrHdh2feXIy6QeFTx7Nf0nYG9dFE+TtHuAfBQzidAEjwNrtHeXSMcREgIFnwJtIEGSJXbrpXR
	2yyZgvYkqcCR0wuEyR/U6roPH5jEWjilxARjL1gDIpNNTZmf3SWapGM=
X-Received: by 2002:a17:902:fc87:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f548ed4791mr4091105ad.48.1797473830899;
        Wed, 16 Dec 2026 18:17:10 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm57778745ad.27.2026.12.16.18.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:17:10 -0800 (PST)
Date: Thu, 17 Dec 2026 10:17:04 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 0/4] mtd: spinand: gigadevice: fix GD5F1GM9 continuous
 read support
Message-ID: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_181712_619765_E493B114 
X-CRM114-Status: GOOD (  10.14  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series follows up on commit 49b925421704 ("mtd: spinand:
gigadevice: Add continuous read support") to fix GD5F1GM9 continuous
read support, verified with the mtd-utils cont-read tools (nanddump -C,
flash_speed -C, and nandbiterrs -i -c):

- Patch 1 fixes continuous read ECC status reporting by querying 7Ch
  directly (C0h only reflects the last page) and decoding its 4-bit
  status code according to datasheet Table 18.
- Patch 2 moves the Winbond continuous read cache op macros into
  include/linux/mtd/spinand.h as shared SPINAND_CONT_READ_FROM_CACHE_*_OP
  helpers.
- Patch 3 adds dedicated Continuous Read Mode 1 (NR=0, CRDC=0) cache
  read op variants for GD5F1GM9 using the shared macros and wires them
  via SPINAND_INFO_OP_VARIANTS_WITH_CONT().
- Patch 4 moves the 2-byte devid GD5F1GM9 entries ahead of the 1-byte
  devid GD5F1GM7 entries with an explanatory comment.

Changes in v2:
  - Link to v1: https://lore.kernel.org/linux-mtd/919d62a832ad49a38ebc6bff4fb469e0@gmail.com/
  - Patch 2 (new): Hoist WINBOND_CONT_READ_FROM_CACHE_*_OP macros from
    winbond.c into include/linux/mtd/spinand.h as shared
    SPINAND_CONT_READ_FROM_CACHE_*_OP definitions (Miquel Raynal,
    sashiko-bot).
  - Patch 3: Reuse the shared SPINAND_CONT_READ_FROM_CACHE_*_OP macros,
    drop the redundant uncapped 0x03 variant (keep 0x0b), and avoid
    spurious indentation changes on SPINAND_CONT_READ() lines (Miquel
    Raynal, sashiko-bot). Note on CRDC: on GD5F1GM9, CRDC resides in
    feature register 0x60 bit 2 (not 0xB0, where bit 2 is reserved), so
    it cannot be cleared alongside NR in 0xB0; the unused macro is
    dropped.
  - Patch 4: Add a one-line comment explaining why GD5F1GM9 must precede
    GD5F1GM7 (Miquel Raynal), and point Fixes: to fdfb040d0bc5 ("mtd:
    spinand: gigadevice: Add support for GD5F1GM9 chips") (sashiko-bot).

Hardware test results
=====================
Tested on Allwinner T113-S3 (spi-sun6i @ 100 MHz + DMA) with
GD5F1GM9UE (3.3V, ID C8 91 01) using mtd-utils (cont-read branch) on
both Quad (0xeb) and 1-wire (0x0b) bus widths.
(Note: 1.8V GD5F1GM9RE shares the same logic and was not tested on
hardware.)

1) Quad mode (100 MHz, 0xeb):
  - 1 MiB multi-pattern (all-0x00, all-0x55, all-0xAA, random) &
    multi-page lengths (3, 5, 17, 64 pages): nanddump vs nanddump -C
    all match byte-for-byte
  - 8 MiB read (/dev/mtd0):
      Normal Read     (8 MiB): 1.42s ->  5.63 MiB/s (DMA IRQs: +4096)
      Continuous Read (8 MiB): 0.41s -> 19.51 MiB/s (DMA IRQs: +64, +246.3%)
  - flash_speed -C -c 4 /dev/mtd3:
      page read speed is 5885 KiB/s -> 64 page read speed is 22260 KiB/s
  - nandbiterrs -i /dev/mtd3 (Normal Read 1-page ECC):
      0..8 bit errors/subpage corrected, fails with -EBADMSG at 9
  - nandbiterrs -i -c /dev/mtd3 (Continuous Read 2-page ECC):
      0..8 bit errors/subpage corrected (reported 8..16 across 2 pages),
      fails with -EBADMSG at 9

2) 1-wire mode (100 MHz, 0x0b):
  - 256 KiB random data: nanddump vs nanddump -C match byte-for-byte
  - 8 MiB read (/dev/mtd0):
      Normal Read     (8 MiB): 1.78s ->  4.49 MiB/s (DMA IRQs: +4096)
      Continuous Read (8 MiB): 0.75s -> 10.67 MiB/s (DMA IRQs: +64, +137.3%)
  - flash_speed -C -c 4 /dev/mtd3:
      page read speed is 4697 KiB/s -> 64 page read speed is 11377 KiB/s

Note: GitHub Copilot assisted with analysis and drafting; all changes
were reviewed and tested on GD5F1GM9UE hardware.

Teng Wu (4):
  mtd: spinand: gigadevice: fix GD5F1GM9 ECC status handling
  mtd: spinand: move continuous read op macros to spinand.h
  mtd: spinand: gigadevice: add continuous read op variants for GD5F1GM9
  mtd: spinand: gigadevice: place GD5F1GM9 entries before GD5F1GM7

 drivers/mtd/nand/spi/gigadevice.c | 109 ++++++++++++------
 drivers/mtd/nand/spi/winbond.c    | 176 ++++++------------------------
 include/linux/mtd/spinand.h       | 106 ++++++++++++++++++
 3 files changed, 219 insertions(+), 172 deletions(-)

-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
