Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B97260A2629
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XnTRTD3C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4ONZC1K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wnKiAN+ZkPicHsK+iqmS1JGKJ7jOcultvyYJ/NdiF/0=; b=XnTRTD3CVyEkOghanVLiGH/Lec
	zD1d1UFge8/dzuU9S3vHLRTzLDMcvM2ytfQO+oLXV5EISv7chTQE5V5fkpma7LNF4bsGjnZ7ji7a0
	dQfoQIvfU0b/n/1CcI4HWzFdplf0fQfcffAMdl0m6pDf3B9Hs7O4WiFC3rAZBejKUf/U2Va7W/B+T
	43ihU8SXxQ07ZaKNJkUg0aGph8twW7LIcJ0MnZXcVYghAA1vS6+9G+cUz1kghQnNVa0ftPde6CKCt
	A/WIDzEpgyThEOvtcVIZPx6/ai2s8JxuRNP94Kn7Tsk4sQdSX4mVLNI81IAsCHlt4rdTl9oJ/MVSz
	FzAL67Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaZ-00000004y6E-2FN2;
	Sat, 19 Dec 2026 14:39:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaW-00000004y4v-2nVa
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:39:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A767760D67;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691147;
	b=HMOHEDLWeatbm2HPkfJNcpPjpWd70P538rYpNF8RpURRIq/Hov1vvha3tXr7sh6w3kUB
	 zegyyorgD9PM5x31q3XRQH7R5YUA3Ey8yfAItXcgCPsq+rAiSz15Ga6qyfom/ODxkb4xt
	 i/yeo2Xg62HP/+8hGbosLPe1OlE9Le9B8iMhg1VJAHl4Ln5dM7e9WU3K93S/4/YA9llxP
	 Yyzg3KUmzDr7DtdoGP3any1o/mxMgdaXVQ/n21VQ0qebQ93MpslBbTYFs+6Gwt6aZtgd5
	 yfbr7tRY9aPkqFYpJ9JAOFfSXU2ls4QH8ZPCBI9alHCmtGC3PT/PtxUx+6fw64U2vBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691147;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8htOUBXmFKJjp3kngbjZj02+OUGUQUWw6nKCRmQ5BgI=;
	b=eX+xUshhIa10YxvFmu4z/FHiG5Kz7HCKyCQTHEAttVegf2BNkZ6Td2XtUb+9jYhxJ42G
	 5MM6eNBaR8VWMfNXS35mc1JvIjxcWE07lyYX6zO0rIhs3Xq02AaLL/JgrUN6zdymVI8iB
	 fr7JOKAKg2nhBHx7vw7iDGzuwaLkA4Wi9qpwPMQwS4blvvkhSj16MO8q6eZ1uM5acz7ni
	 SrnjKu5NmDgpYIlKbMeUjaHGSkTAAof6Rec+USIul87NaQGKOpzlB0VWYkNZYCd53B881
	 6Z1NWpxJxQ0tor9Zg+Gg77eJMfqanyzlwC0pl+qAFrr/6b7PQfH1we1Xd1R8hlIw4Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E53F1F000D9;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691147;
	bh=8htOUBXmFKJjp3kngbjZj02+OUGUQUWw6nKCRmQ5BgI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S4ONZC1KFcMVJ1ocHMsHQnaMdkv/gayU19vOOxSZEslBHvUaKqiRo279pDjde6Cfa
	 Pj53Y+3tu6rlwiBiawwGE2FALOc7LCDAXLPHPTh62eCXY22bGwjwFZ5IlNPqG+q9Sq
	 2zhL+ieNtoUwxX2XIEYnrT75l6OE/KR05vFQKvgsSEfKoE9ADEntT0bXijKO3qmlGp
	 Lvh6TSmmtDujQJdOU9tYvnBlfKWOg0KIcvjON3DrsdUz1QmejLjWDTmGebZ+YKghdJ
	 MaVqV5LHTfhMIfSZBAFAcG7Y5bO78hD5St04pOL0pDkFvcObf86v9LLaZCMIoXdJv8
	 oZZit8MnN34GQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B293D558DE;
	Sat, 19 Dec 2026 14:39:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v16 0/7] mtd: rawnand: Add Cortina CS7542 NAND controller
 support
Date: Sat, 19 Dec 2026 17:39:03 +0300
Message-Id: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XU227jIBAG4FepfL00MwPm0Kt9j1UvOAyNV4lT2
 WnUqsq7F9JKyxrt9hLM98vgH78PKy8Tr8PD3fuw8GVap9NcBqh/3A3PC+fp9fbw1+PneH0Jvzm
 ey8wwlJn9tJ5Py9tNX7CuGwhII5IUQYm4mlGRmP2cxAUFCBMZjYuAyPTz6einw308HYcafqH/c
 yrcJZfBarCjVFsuWz52XBYOQSdUGBGIt1y1XHdcFS4tK2uzzjbglo8tNx0fC1djQO8oJJRpy/U
 fToAd14WzDpBMCS85W25aTh03hVtMkpMsuzdmy23LVcdt4SGAtlqpbDBvuWt5f3SucuPKvpWxg
 eOWI7S+PzssH07EjMwBRjRguwD8JuDWvNFqrbORFH0XQG2A7QNq9wLZRN6CJIYuQH4TUNuXnM/
 KOg0Jxi5AtQGuD6j9U1kRsZcawXUBTQEJ+wpgbSAa6ym4BBr+6v+1JMS9n59YTKle7X9dQmucM
 ywBwLh6/YNfWYTFz3FfWfldrDt/OJ7m9Hx4WXdfb+N2x3MSM7+eh+v1A3A7riJxBAAA
X-Change-ID: 20261123-b4-cs7542-nand-87997e300079
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2987;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=RJuVemvdO1u/yOBIbyBYDWEKBjlDuf+7RJ4igXTUeas=;
 b=gI6tDcY0fyKAvvnjYcfZpgrhPppt9C7/VRxSUAH46lCCHHspnCuJB/YNbjWsahobudoaJJVg3
 dP8no8OEDHdCMvbJMo6L9mCt/EN9KLn1aKdA3oL++fxwLqtB8wvO2xA
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CS7542 flash controller supports one 8-bit NAND target on either
chip select. This series adds programmed I/O and supports the Hamming
ECC layout used by Almond+ firmware, software ECC and raw transfers.

The first four patches cover raw NAND page I/O, Macronix OTP locking
and error handling, and software ECC read errors. The last three add
the binding, controller driver and MAINTAINERS entry.

Changes since v15
- Drop the MTD core dependency and the private MTD get/put callbacks.
  Use managed allocations and call nand_cleanup() after unregister.
- Serialize register access and Hamming correction with detach.
- Check ECC strength before scanning a flash-based bad block table.
- Select the default OOB layout before maximizing software BCH.
- Check the ECC region before the first flash BBT access.
- Opt in to monolithic transfers explicitly when ECC is disabled.
- Serialize Macronix OTP transfers and retain the original I/O error.
- Stop software ECC on transfer errors and restore read retry mode.
- Validate SPI NOR and SPI NAND on both chip selects.

I booted these seven patches on an Almond+ from RAM with local board
support on top. The MTD sources and headers matched this series.
All 16 partitions were read-only. Two reads of the first 256 KiB of
the kernel partition matched the SHA-256 digest from Debian. The
Hamming ECC counters showed no corrections or failures.

This test did not cover writes, erase, software ECC or Macronix OTP.
The driver does not guarantee that an open file can survive forced
unbind. I did not test that case on the board.

OpenAI Codex assisted with the changes, review and tests.

Link to v15: https://lore.kernel.org/all/20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com/

---
Fil Dunsky (7):
      mtd: rawnand: allow explicit monolithic page I/O without ECC
      mtd: rawnand: macronix: serialize OTP access with page I/O
      mtd: rawnand: macronix: preserve OTP errors on mode exit
      mtd: rawnand: stop software ECC on raw read failure
      dt-bindings: mtd: Describe the Cortina CS7542 flash controller
      mtd: rawnand: Add Cortina CS7542 controller support
      MAINTAINERS: Add Cortina CS7542 NAND controller entry

 .../bindings/mtd/cortina,cs7542-flash.yaml         |  336 +++++++
 MAINTAINERS                                        |    7 +
 drivers/mtd/nand/raw/Kconfig                       |   11 +
 drivers/mtd/nand/raw/Makefile                      |    1 +
 drivers/mtd/nand/raw/cs752x_nand.c                 | 1061 ++++++++++++++++++++
 drivers/mtd/nand/raw/internals.h                   |    2 +
 drivers/mtd/nand/raw/nand_base.c                   |   41 +-
 drivers/mtd/nand/raw/nand_macronix.c               |   16 +-
 8 files changed, 1454 insertions(+), 21 deletions(-)
---
base-commit: 714477f6119df563d305f4e231a12bda5e812cbb
change-id: 20261123-b4-cs7542-nand-87997e300079

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
