Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48597606A321
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQ28FShP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcUeuEEm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H16hpWHL+ed2tgf5+28nErFvoPkyEcNr6otyrJcYBTg=; b=hQ28FShPKHbZzdDRu/3X0/cXUd
	mPYRt/DqL5G9w9QBr0wFk3bD55c864azJXHl3g8aKnrczl23ExvvmHbAB0ebQBOtR4ya+qW2I4Ixd
	pRL5Hr5dBdye08b9mbb21Z+tVzUIgk7aEQ8fRxoPzAVcGLfvYcnAlZxESnQAVVqVNX0pfReM/9Ppn
	fLwJUWcWkWl+mCT6R6jnbUN3eDw3C9TmxcCofjEJBUBvmvsqggJwGUjly07VsG+jpUHkuiMxMSV6N
	qKB0+BoOt71FQ2/w6xwo9/a0ffaowFINv8N/vwBY6HufppoubobnN08gBA7mmBConBv6BoZ3gpCk4
	3aDMbTOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO86-00000009w3b-0rZA;
	Tue, 15 Dec 2026 08:43:26 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO84-00000009w3B-0UHV
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:43:25 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso255160a91.1
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 00:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324203; x=1797929003; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpdJt3eoqRscgE7XzsSnHraUvaVbOGESFyn5xiW7Tz8=;
        b=FcUeuEEmFZWYvI2HBlnkoaG+tNSl1cBbQRsdJWdilzJgaU5NlEb+tZVxdbmCUYPPrp
         dRx7N+KnuGaQ6L2r8i3sRyp7T3+agX1JVN8VNofEQqWNJkYKWXQXrEZw4SIGAUmLN2vJ
         VsAi7y6tY9+fKMnMwqO3e23j3crmcKM/fkIybYF+fDqwi5S5S/7txggI+F/dow1w0mDI
         k/degeDQcwftbYVFkqoIjuPQ7u3ln7YKK1kz6ey/PZ9Y4FxSUdSt7+AKrniTirrZ8zDq
         f0JLTt3ieMxwthvDOx7xkWZnGpqNNktb/+kbtRFlcnHFNHTdcAPpIsiWTLJ6xaSyjsIT
         rRSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324203; x=1797929003;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpdJt3eoqRscgE7XzsSnHraUvaVbOGESFyn5xiW7Tz8=;
        b=Yrhaql5r1wVTlllfqlwRpLb8YpHAH/pMXo6MyJ5dV53hsfL1sM1wSPm8E6s4ancdjs
         Rkjw8uSUJJz5+9jLlI2SR4hdRdGGERwr5e7qubD4E+6roJXlfP3i1SkqPJMyO879b6mh
         bcU77qSdcwyw7lO4/M0sOhbZhPW+31r6zTOWyKw1iysBEkS6ZahHnSQbeTqbMK24tGeR
         X3RE6n6H+SaZKGE5A9VyWERsnMVrL5Hfhmtvv3vQ4u4fxog6ECMFmZ671q4bzYD8F4PK
         rG72Z7APn1moVhDfbW+iW2mAQCtjjNeNJGtlfKrAvW4Gt4PXzibemYaiBd8faSlMiFMi
         1/Ew==
X-Gm-Message-State: AB4q+uHKW4imdBHwSDf7MIgJYRsbbG+USur7J/JUofiMotX4qfdNSLuh
	Nqn0WYTkjGm7GwdKeZx6otGllJc8MBldZU4jkopIJ+tge0ZATBOl/8a4
X-Gm-Gg: AZFdTZfVVNR/U2QEQ1O6QNraVz42DQFSn5oJzi0iJ5ZZEb2mybgrPtifJ0hMRwvBKtQ
	fKFmgeeD6FDBu8ArtwMl+KB1G6aSBr0umA6Z1THm5peVF3WOhDTMk8uRi7f62Wy345cKnjXLsdw
	HbJ0pHhOsL2A1Xt+dTDlAUaRD6sDnwsMbCIjTENEoDNi7HDkSjc1YK8BZFxGEo6Uoo86OT01MvB
	/Cn3BRgW22x0vElz4Elx/kwy+IgSX2I2wTgt0QuXBhxyVY4vI5yeUKipcmw2w2QOz1woBrHnhy3
	B1nHzbYc8nZr4zYvJTz2a6Ccn9lw7U652h4oy67iOAE8+PMojmWM3jLsmWKLjIFeFAMkesnm2EI
	Y/xsG2PQNMfF7KOcUKJk/1vbWjTwmeOC1V/CI00eCKqPsRN15F9w3mfTwwKVgPOyHj7dPSufhai
	qJr6COcNoIl+a483NZWmD1YkmMeUvEDbDk3fdoxSuGYNSz/KWOuyv0w0TIZMI3iR4qLyJVpZBKr
	O+mjLyXSjPSJLTOv05pZiPQ2lk9u3OgigWFI4baYFl5auk7QodiWshNZgjFBw/tWKXDtlwh3k9Z
	+cyxbNDz1WixMRyzWV6ARcKIPAsio3t5Dg==
X-Received: by 2002:a17:90b:17d2:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b8ea034b3emr7488891a91.51.1797324202842;
        Tue, 15 Dec 2026 00:43:22 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm2552122a91.15.2026.12.15.00.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:22 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:17 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 0/3] mtd: spinand: gigadevice: fix GD5F1GM9 continuous read
 support
Message-ID: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004324_183035_EF2EEF56 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
gigadevice: Add continuous read support"). My earlier testing did not
adequately cover continuous read paths and bitflip injection; while
re-testing GD5F1GM9UE more thoroughly with the mtd-utils cont-read tools
(nanddump -C, flash_speed -C, and nandbiterrs -i -c), I found and fixed
three issues:

- Patch 1 fixes continuous read ECC status reporting by querying 7Ch
  directly (C0h only reflects the last page) and decoding its 4-bit
  status code according to datasheet Table 18.
- Patch 2 adds dedicated Continuous Read Mode 1 (NR=0, CRDC=0) cache
  read op variants via SPINAND_INFO_OP_VARIANTS_WITH_CONT() so the
  dummy cycles match the datasheet and eliminate the 2-byte quad read
  shift.
- Patch 3 moves the 2-byte devid GD5F1GM9 entries ahead of the 1-byte
  devid GD5F1GM7 entries so GD5F1GM9 devices are matched properly.

The patches are ordered so each intermediate commit remains bisect-safe.
Sorry for missing these in the initial submission.

Hardware test results
=====================
Tested on Allwinner T113-S3 (spi-sun6i @ 100 MHz Quad + DMA) with
GD5F1GM9UE (3.3V, ID C8 91 01) using mtd-utils (cont-read branch).
(Note: 1.8V GD5F1GM9RE shares the same logic and was not tested on
hardware.)

1) 256 KiB random data consistency (nanddump vs nanddump -C):
  ebcd54c00c8062f37a945c93d5a40113f3fa7f61a66384790b20e139314ae44b  in.bin
  ebcd54c00c8062f37a945c93d5a40113f3fa7f61a66384790b20e139314ae44b  n.bin
  ebcd54c00c8062f37a945c93d5a40113f3fa7f61a66384790b20e139314ae44b  c.bin
  (byte-for-byte match)

2) 8 MiB read throughput & IRQ delta (/dev/mtd0, nanddump vs nanddump -C):
  Normal Read     (8 MiB): 1.42s ->  5.63 MiB/s (DMA IRQs: +4096)
  Continuous Read (8 MiB): 0.41s -> 19.51 MiB/s (DMA IRQs: +64, +246.3%)

3) flash_speed -C -c 4 /dev/mtd3:
  eraseblock read speed is 21333 KiB/s
  page read speed is 5885 KiB/s
   2 page read speed is  5688 KiB/s
   4 page read speed is  9142 KiB/s
   8 page read speed is 13128 KiB/s
  16 page read speed is 17066 KiB/s
  32 page read speed is 19692 KiB/s
  64 page read speed is 21333 KiB/s

4) nandbiterrs -i -c /dev/mtd3 (2-page continuous read bitflip injection):
  Successfully corrected 0 bit errors per subpage
  1..4 bit errors/subpage -> Read reported 8 corrected bit errors (2 pages)
  5..8 bit errors/subpage -> Read reported 10 / 12 / 14 / 16 corrected errors
  9 bit errors/subpage    -> Failed to recover 1 bitflips (-EBADMSG)

Tool-assisted disclosure
========================
GitHub Copilot assisted with datasheet-to-driver analysis, drafting the
changes in drivers/mtd/nand/spi/gigadevice.c, and test scripting. All
patches were verified with W=1, scripts/checkpatch.pl --strict, and
before/after hardware tests on GD5F1GM9UE.

Teng Wu (3):
  mtd: spinand: gigadevice: fix GD5F1GM9 ECC status handling
  mtd: spinand: gigadevice: add continuous read op variants for GD5F1GM9
  mtd: spinand: gigadevice: place GD5F1GM9 entries before GD5F1GM7

 drivers/mtd/nand/spi/gigadevice.c | 157 ++++++++++++++++++++++++++----
 1 file changed, 126 insertions(+), 31 deletions(-)

-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
