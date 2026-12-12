Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1296606A339
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J8vlmsBG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJy9XJaO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pR2gq/CzJjK+GGRKA8m1WcxRSHpno3H1aoEZG9QTWas=; b=J8vlmsBGvRu1pXvDz7nvPqJgms
	wUMMZ7E8bfHpdU4a/qqFETkTPwyUERskaNhroCiPxZV6yPFTcHiOKWWKD3XT8alASZrPd9VRo1Zmr
	gi2Lt0TwcLjwGGohFAJGSwzTLvlEmtqKX8VqXgd0Aw5TGJleUIaQ7RvZmz2ejzJSnUfkx4GktRWLh
	8VsWScXYsTesBfAYza4/mDVDIINfK0Pg9gHc1U5NDu7rqURTT/z80YVb9kuBIJyWbNzwJC5pNkuJL
	kAVjMKPgLSwww3RBTX/lk3wU0H+lljpg86mTtNy66wWgkPj7nJKUPvmo2ek03ZNg1BFi8vUEm2D9n
	EhOIkxqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgo-00000002bHG-2UDC;
	Sat, 12 Dec 2026 06:34:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgm-00000002bGa-09hu
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:34:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73622443E4;
	Sat, 12 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057275;
	b=cynl4YrGe7ilGubguKLhx7gybLvxCfbUI2fU+V1YCP977uPLEuAlRtk1I4gEERd64LHF
	 df+NXpqYh1+5knOCVglAAc2lbYgt128knmYD9sjg5uwGq+R0lnTrq8NaI20AU4yV3fQ6a
	 PPzniJNgGCe4gcKq/2AX5QU0EyUm90g2pg21eY5he+xwQwfCmfwBUfrVHa5VrawSWEyPa
	 qEp1BKcu0eOyKK/5PQez0m6qKcjtUoie0g4C5pgvJCO019kpst8aoGSaL5nMD/9IdnxiX
	 xOPz6MReEMg75CsSDk6PuYsw9dv3wCRuaulPIPQImYmX8g+hqWxOkKNM3exSa1yjzng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057275;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D7Va+37Y9WJTzgAVTozhZrdm6r62+XzZY5n0eLNwY3E=;
	b=n06GZUG4veXS/09qh+9Axiwp4S+kS3JxbXfAOWbMOHBRmtlgq14p5HHtklvJeitEGg3O
	 L1LCKI4ovwL9gngl8YIgo10nyOXQULCmENtMgPKLNcaCMmjCin2GvebSNRdZZ7VtmhDAh
	 vag8qCVHHVmss152o/6n9j467cNWKLy3CQTOAIDHd5k9vIbQ5PuJEjn+ezXqJFA2ntWTC
	 vr3XBiT4joB5lUj0N1zfMoSLJj2VVyAh/FWsHMkw9nCVBycorEP89GhOxdK+y+ksF3Qsm
	 vMlOTaHKn58cWByIgnx3/l+PfWxsDitgpeV99VsH78c71oYCjQQJ3tF04V8thPDLA0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC0271F00936;
	Sat, 12 Dec 2026 06:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057275;
	bh=D7Va+37Y9WJTzgAVTozhZrdm6r62+XzZY5n0eLNwY3E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AJy9XJaOmhlC9pGbC8WDExAPuA58N9NU0bJwTfwaIKUoeDPN50lbEwYX//Z2IVBkh
	 PSY8k0C/3+3BhfZj2J04quuNG6I/jyzfgcBZMGck20Dww0z6s7KlIGfU2m9XAAbtd/
	 ImE4rTHs9dVZOLPP9iAFyTe6urH6i0Ke7cYCH3cBynT2R4hCAAbxf7FSGGEcyj3dDO
	 kGS8yv74SbmsR5B8k9RGIhea+VVtYIUzz790WwLQxgrBF8uYnMBp5K1t2ac5x28oPK
	 hI8G4ye6b225oXmWftAJbhC3DMDqAygvfwvfpeU6pLYznOi0IPTlEEkr2oM2bJ91nT
	 i2QSRzqhUKdEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 402B952CB8;
	Sat, 12 Dec 2026 06:34:33 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v15 0/4] Add Cortina Systems CS7542 NAND controller support
Date: Sat, 12 Dec 2026 09:34:31 +0300
Message-Id: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XU227bMAwG4FcJfD0PpA6UFAzF3mPYhQ5U6zVO1
 jgNNhR999HJxQQLWwHDgGV/P0yZ9Nuw8HniZdjv3oYzX6dlOh3lAu2n3fDzzHX6dbv57fv9enl
 NPzhfZGUYZOVpWi6n8++bvuL63KBAEaLSYzJjXpw1ajzGYxmvOMLoMqMLGRBZfX2c43T4nE/zs
 IZf1f+5Eh5KqOAJvNVmy3XLbce1cEhU0GBGULzlpuXUcSNcezbeV6o+4ZbblruOW+HGJoxBpYK
 6bDn95Qqw4yScKUFxEi45W+5arjruhHssmouW6p3bct9y03EvPCUgT8ZUh3XLQ8v7rQsrd0HqN
 s4nzluO0Pp+71A+3JgrMiew6MB3AfhBwK3zrCei6rTKsQtQbYDvA9beS8oXFT1oxdAF6A8C1u4
 rIVbjA0EB2wWYNiD0AWv/mWqU4qgJIbQB75KQn+LxkceprJP5rxnyLgTHGgBcGO7zfOaXV5n5y
 33IhxQXHiV0ni77nQoq5pAo6Boh52QNxiTnTBC9BSdHZk1mjZp5WeLtBfa7L/cyZNfmSxlzPBx
 SzM/L/Q9ApMgX63QtTSc8SBXvfwDm86ZyjAQAAA==
X-Change-ID: 20261123-b4-cs7542-nand-87997e300079
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057272; l=3314;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=DV2+J3x/1AhKbUTBOfNxqRr9uPgGqzTnLqAYQkGZmKo=;
 b=Z2wdwwh4Ots7cJgHkEI4f9gcH5RCLVWKQygufQvUuhYGHVwX2ZxmmnCQMrylt/CgQXvNFsTr7
 wWgjPYaeaSZBTFfHtp5Vh10KO3//B0lJm11Cl5yv177TyHECXNJpH8X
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds programmed I/O support for the CS7542 NAND controller.
The driver supports a single 8-bit target on either chip select,
on-host Hamming ECC in the existing Almond+ layout, software ECC and
raw data. It uses the NAND operation parser to issue complete transfers.

This revision is for review on top of the two MTD core changes in [1].
In particular, the controller relies on the MTD owner reference covering
both device callbacks. The unregister change in that RFC concerns a
separate error path. Please consider the dependency when reviewing the
driver. The common API is still under discussion.

Changes in v15
- Translate the NOR window through both levels of ranges. NOR and
  serial flash remain in the binding. Use a single example showing
  the CPU address translation for NOR chip select zero.
- Use nand_get_data_buf() to invalidate the cache at detach.
- Leave binding and unbinding enabled. Stop new operations and retain
  chip state for existing MTD users without private module references.
- Add module author information.

The series was built for ARM and the binding was checked with valid
and invalid DT examples. On a Securifi Almond+ a RAM kernel found the
512 MiB S34ML04G1. Unbinding removed all 16 read-only partitions and
rebinding restored them. The first 16 KiB of the U-Boot and calibration
partitions matched the samples taken before unbind.

These tests used the local board DT and providers. The final RAM run
also included a separate experimental fw_devlink change to avoid
redundant proxy links when the NVMEM provider returns. An earlier run
without it restored the partitions but logged device link errors for
already bound network devices. Neither the driver nor the binding
requires that change. No writes or open-file teardown were exercised
in the board rebind test. Virtual concatenation was disabled.

OpenAI Codex helped review the v14 feedback, draft the changes and
this cover letter, check the binding and run the board tests.

[1] https://lore.kernel.org/all/20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com/
Link to v14: https://lore.kernel.org/all/20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com/

---
Fil Dunsky (4):
      mtd: rawnand: Honor controller raw page callbacks in ECC_NONE
      dt-bindings: mtd: Describe the Cortina CS7542 flash controller
      mtd: rawnand: Add Cortina CS7542 controller support
      MAINTAINERS: Add Cortina CS7542 NAND controller entry

 .../bindings/mtd/cortina,cs7542-flash.yaml         | 221 +++++
 MAINTAINERS                                        |   7 +
 drivers/mtd/nand/raw/Kconfig                       |  11 +
 drivers/mtd/nand/raw/Makefile                      |   1 +
 drivers/mtd/nand/raw/cs752x_nand.c                 | 897 +++++++++++++++++++++
 drivers/mtd/nand/raw/nand_base.c                   |  10 +-
 6 files changed, 1143 insertions(+), 4 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-b4-cs7542-nand-87997e300079
prerequisite-message-id: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
prerequisite-patch-id: 705fa5ab82cec45b3bce3ec9d8b30595c20cb854
prerequisite-patch-id: dec1eb06a3b0cdc0e94c57274d04d5041aac72a1

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
