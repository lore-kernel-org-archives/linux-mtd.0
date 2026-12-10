Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6030F606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5E3Vf5K;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gunbMHOO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ww/bnOWhlsQAZfyc1vtmj7HBYYduW7k6GztbPier30I=; b=i5E3Vf5K0BZNq6eGr1k7XHnWzx
	Yz9pyqCvHcMt4B1aWwqb+DLhBrZ36y4tMlfCt1qecO4F4Gn6cZojCqS6p4IiqkgjeochgeWN+XP0L
	u4Zi0kxOg83WGaHIjOCI7yG8eUYFAFrKH4RSuW5g9RcKdwgM3TWYz0das+UP64qP4V3SlzJV/KWVr
	oNipKypKTvr/05THVFtJlIrSWSTfO8WxySfbDH0na7Fy4ya8v8oWv6l7h3PK0vP8TAoVE7i/B9wXx
	CEpDUoAW558d7sInG+fjAttAe3o7A9vOZH9RYeDCkNnhozoet6xCkAW/3SNH2zSjCUk1ePQck0dTb
	6yrUM9TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0C-0000000E4lN-3M3P;
	Thu, 10 Dec 2026 07:55:44 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ09-0000000E4l3-3GdS
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:55:43 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0634667aaso3628585ad.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889341; x=1797494141; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGUsGg5kd211nGJYHjr/fcRSy8pl/xuj+2eDUjs0U8s=;
        b=gunbMHOO+vJ9v1iYCTjCRiU55MfXm+0SQe+PL1bSKn9IWMZvozmiNNurYo3kHmBNaZ
         McncG24s6/DSHl0NICgt9TWSxVrMC2kWi7WI3P6hKho9ngRGfwCFZEItQ8Cg7Tu3tNnT
         i/GmQqegPnOIRueFZs8310RCEyNqoEwtrrVZpoAlaG27OrlUTMiNLCuilsxSb11eqOFj
         PBB12p0r8aDKaAKlpdaD00XLueetF/duyBrZPC8RxzBTVG+56M7FN1B/sizucdj3vtkU
         F/c8BmlPSrln+ryInPI/y2sQJke7csgogrVGKZjBoOvI6CIPeqjYluqLu0qajaJvkX8Y
         wlPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889341; x=1797494141;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGUsGg5kd211nGJYHjr/fcRSy8pl/xuj+2eDUjs0U8s=;
        b=eCOv8t0hxy1WCPReQPa+Kn4ato1nhCg3ngC0HfCoaGBV/FEjjvH0AzPltVn5J0PiP7
         /W4CWCdty+Cw0vyP6e9FCzm2H4AbjLsx/Qa8GKjZEAUyjWAiEG6yoLy3OU1Gbr7gRDDH
         t6gNtWxfjiKcImXLJLAxaac9Jw5GJTP78B/Db3KZu2ORJI/h3ZaVHiNpimgLJW0np1NG
         F/0sknEDH7h1XUbeYCBSzxvs55aMxURoSu64J+la1r1YyTVECwjPGPRgVrfm5rKBPanr
         gzwkL6cVWvD/o0Si3rvs7XG6YVNoUe6dFfD0JZpThzP7XxXpMrb1BRR6VLI3QDFu/+J2
         I4Nw==
X-Forwarded-Encrypted: i=1; AL+hErF8JZTASnmNLsqI/fw9hgDGjqzWw6IStA4JeX5g/mPfZbXcfbMhh4bZXh/P4xNXB4NFqZ8YRvQueH0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqrgl/ryBaOHlBbRDIoJZFia0QxOJcnLJkXWSTNjaXFpR5rvqK
	4OlYdpL/qde+q0YCJobXTYzOePJNKKEDO32VI2by6y0iTh+YYyUjSrYy
X-Gm-Gg: AZFdTZfGkPBHSgrXbNy0g+sdW/r2rEhILx03VfOthQgKP4aRX1F7OTEqlke0sjDwtIo
	aaBhdgtIweFOwgqIP0oarW8wY4rldaJ/qFWNwOB+l/3Yj4+E+PtQ0M7DVUcX1/V4Zz1J27KzZke
	aPzxFnvu0BQmVXFzOWh3iTnbHehCaHcZpfIPrLCUHVWkRoOJb3Zy4cneRkqqqmTzPOwx9cQgvif
	BVPOQtpeBb0CtDtx8H0Rz0sIOcIzVDOR0nyb0p8kIPmqoFMUHgdR0mhfoT3kt893jYUAXTytbfX
	KMnjbcrXEOFFyJEfZF612WK0bLLxU5Bdq3heQ0lL5xg/D458Goa+iFW95+BNE9a0ANNsFvY8oRa
	eHW2LRrDIgXzcHIaBLhZi4pe0iOfM2rR9ZEKXNB8Q6nqbxLIt/L8Cm7YYVPy8bkxnzk+kKzqivP
	uEdbUZ6cUprVwZ7mmAUB81nv2gC9cOGgAw3zxnmgvK+PRMsDOvL3bD92SYBqKwtOQ1BnrMbWhzI
	wlYxN1v+zAbXiMGwJQ+o6P0ZXKy0DUIyHwNKESNoJiTgPCdHLCALPHsfRBDtvLLvURReeweczfT
	nKDIFIzHDaP8xLs1vg9Gf+l/qKkdh/neaQ==
X-Received: by 2002:a17:902:ccc7:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f45738ff01mr13760555ad.13.1796889340718;
        Wed, 09 Dec 2026 23:55:40 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde68sm33904495ad.52.2026.12.09.23.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:55:40 -0800 (PST)
Date: Thu, 10 Dec 2026 15:55:34 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 0/9] mtd: spi-nor: Fix SWP SR1 WEL handling and add
 GD25/GD55 flashes
Message-ID: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235541_842206_7B4BE000 
X-CRM114-Status: UNSURE (   7.64  )
X-CRM114-Notice: Please train this message.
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

Patch 1 fixes a false -EIO in swp.c when unlocking a flash whose WEL bit
remains set after a rejected erase/program on a protected region: WRSR
clears WEL on completion, causing the readback check to mismatch unless
SR_WIP | SR_WEL are masked out when reading SR1.

Patches 2-9 add flash_info entries for 8 GigaDevice GD25/GD55 series
flashes (3.3V and 1.8V) with 4-bit BP and bit-6 Top/Bottom protection
(SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP | SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6),
relying on SFDP for the remaining parameters:
  GD25B512MF, GD55B01GF, GD55B02GF, GD55F01GF,
  GD25LB512MF, GD55LB01GF, GD55LB02GF, GD55LF01GF.

All 8 flashes have been tested end-to-end on ASPEED AST2700 EVB at
50 MHz ("aspeed,ast2700-fmc"), including full-chip, top, 4-bit BP, and
bottom (TB) locking with Patch 1 applied.

Changes in v2:
  - Patch 1: Add Fixes: 40b7d5cccc59 tag.
  - Patches 2-9: Enable SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 so SR1 bit 6
    (BP4, Upper/Lower selector when CMP=0) is managed by swp.c.
  - Patches 6-9: Place 1.8V entries after gd25lq128d (0xc86018) to
    preserve ascending JEDEC ID order.
  - Patches 2-9: Re-capture all 8 per-chip test logs with Patch 1 and TB
    bottom-locking tests.

v1: https://lore.kernel.org/linux-mtd/6377b02c698e42e9b1ffcb92d4d4b367@gmail.com/

Teng Wu (9):
  mtd: spi-nor: swp: Clear volatile WIP/WEL bits before writing SR1
  mtd: spi-nor: gigadevice: Add support for gd25b512mf
  mtd: spi-nor: gigadevice: Add support for gd55b01gf
  mtd: spi-nor: gigadevice: Add support for gd55b02gf
  mtd: spi-nor: gigadevice: Add support for gd55f01gf
  mtd: spi-nor: gigadevice: Add support for gd25lb512mf
  mtd: spi-nor: gigadevice: Add support for gd55lb01gf
  mtd: spi-nor: gigadevice: Add support for gd55lb02gf
  mtd: spi-nor: gigadevice: Add support for gd55lf01gf

 drivers/mtd/spi-nor/gigadevice.c | 43 ++++++++++++++++++++++++++++++++
 drivers/mtd/spi-nor/swp.c        |  9 +++++++
 2 files changed, 52 insertions(+)


base-commit: 7a7f426ca93dbbcb0a2b4f52fe48226fc2be71ca
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
