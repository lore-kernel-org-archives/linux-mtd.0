Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058AA606A335
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 19:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pMtR+SNh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjjDJiwX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D6vPRndxS3+L3n2rra1g5VuCukPqhKFJWljV17aih5s=; b=pMtR+SNhqV2Q17WUXJu270d6m4
	gEYJ8IaU+QhHvmAlY3LVqc7Cn2Z9WNcQzFZELsphnpXPnN8yNZ/poQ1l+y68lUS7wq+zGzFDaiN5m
	kJM/OgtmXDxdYyyYWpYJvK5RIdxtwrCEX5DuZFSyg4QeBPxEV6K7P+dM7xqnoio6ZmiAZzqvidYIE
	9IYSqsouVxjEzi52z0OpvqzUlJkvhW7yOg2VQzhExyRU7ZCGI/uZdGpFDPcVOB206RaP8AyauqZix
	stvpzzkqPMBJo6TkffZjUFlzDWTjelAUa6NUDcfuIZPkc8mBEZXgNAAKe+K+ptgI7eLJiiBs20mvp
	+6yD6TqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeVW-000000075On-42Yp;
	Mon, 07 Dec 2026 19:36:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeVV-000000075Ns-1Lw1
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 19:36:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1489E42495;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796672177;
	b=PNueLO2qZMoMHxJdmaS4AvtDLNmcBQ5dzDcRqsneM+3VhoOtBNinG+A+6TIDyisrb0mA
	 toqNcGNzgLUF49T8UBrI3kaisfaxtRN72djQ9kDjn5h5rmm5RMyNRuZcRGivOeRnwr9fU
	 ZgYFe3nod0Cd8YPvSqDM5+/6KK4R35PynD9a1zPwo6GXz3se43DBG0/mPjpvtqAXlQHGQ
	 VrFJEfoENf39j/nJm3aJeCJW5iRS1q/NtnQcPbI/2TnplrDR+e8NJ6XG/2nvnpUzvc8LG
	 KkoIthK5ZFeKfzr1JEhZuMiXkOmMNker2NeBZ3YLSNp8bgbr2HFDJeqjGphP8Qk7x+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672177;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DwNIkrVnzGT85tkvMlNVEGJtkX1cZg+OZaGfYPa7DI8=;
	b=V30bCvncuDF/SKloN5SnUufCYymTtJ+CkpMcgLIkLXOkg3rlGSif2nFHx2EqGCFvVQge
	 KFknmQMDKoKVwCWC7ple7gprtNv0yd3FCtF2MlWpf4tkLvRk97AHyohHIamGEUKxAWb6r
	 ixscodo6TOADv+i4QVWvgS4+5Ba1OsF3JN8j+zsq1PHEb9MjeqK35a4LADJeGoH7/HwjC
	 XTxxNA3rXGsrV3M6pCB0voWvZT9QnpFiFtgABhWL0U9MWr1WSIYa/UTb+ID1rQE6K6Khf
	 npL68jOkOsyryzmBJoFsICJlu6siwk2wRg05PT8xJ06qpQWlPqXHfZq8AjA1mQb0gnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F7321F00936;
	Mon,  7 Dec 2026 19:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672176;
	bh=DwNIkrVnzGT85tkvMlNVEGJtkX1cZg+OZaGfYPa7DI8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SjjDJiwXaT2UAWYRnfcGSA9a27bMwSxxXKN9OoF2GLMVkGYCUZ2MvMTJaHl8IUdAN
	 aBhdj1+wu91oxXPc32QvAIjqDlSEW9V3QZQKgxXQMwdFMJsCUGtyYabbsznBfMl+WR
	 xq8wNb2kpzPOUXh+y4heUEuWdMxeMJD9qM5DA99b3J3QEW4SIA/+rEzTs7xwcjQiSE
	 MN2k/C7PWrD4BFwFvLVY7mgTpJxDH0Cl77W+4sUTdzVQJI0vbXReXV5RQKN38aE3zH
	 ZhdDJTks8wCzQNFr/WMv0PbblubghjL0WfCHRk0owoLi+0PCi0gvmoswaj6Ed5XQKb
	 FyfvTdMI1SbVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 693C850EB6;
	Mon,  7 Dec 2026 19:36:15 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v11 0/4] Add Cortina Systems CS7542 NAND controller support
Date: Mon, 07 Dec 2026 22:36:13 +0300
Message-Id: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33RwU7DMAwG4FeZeibITtI44cR7IA5L4m5F0KF2V
 KBp7447DkSJ4OjI3x/ZvnQLzyMv3cPu0s28jst4mqRAvNt16bifDqzGLA+dBu0QtVHRqrRQb7W
 a9lNWnkIgNgBAoRP0PvMwft4Sn55/6uUjvnA6bylbx3Fczqf56/blilvfn+ErKlCUGCkkQGT9e
 Hjbj6/36fTWbeGr/p9r4SGHAbwD3xtbc1PyvuFGOESX0WJC0FxzW3LXcCvceLbeD27wEWvel5w
 a3gu3fcR90DGjyTV3v1wDNtwJZxchk4RLTs2p5LrhJNxjNpyNTE9Uc19y23AvPEZw3lk7EA41D
 yVvVxc2TkHmtuQjp5ojlL7dHcrhVBqQOUKPBL4MuF6v3/hVsXP4AgAA
X-Change-ID: 20261123-b4-cs7542-nand-87997e300079
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796672174; l=8365;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=vl9hjEs/pKNLh4AuqrO1/tXM6dOVfFjHm3SrzW2an3Q=;
 b=GsoJJoPByz3KOXBEbKjSKOQUemzFRBmo32y7zBjqWO3xpYz+hf21us+V4pkW/XzvyiHi6Iw3h
 o2ud/LDLPJyAD5pxd/cIofKIiAnIrMHN2peFf7XoF5vktWdQWRDSDAr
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

Add a programmed-I/O driver for the Cortina CS7542 NAND controller.
The controller accepts complete command, address and data phases. Use
the NAND core operation parser to validate and issue those phases.

The binding describes both chip selects, both bus widths and the
Hamming and BCH engines. The driver supports one 8-bit target,
on-host Hamming with the existing Almond+ layout, software ECC and
raw data. It initializes the reset and NAND timing at probe.

On Almond+, the reviewed driver identified the 512 MiB Spansion
S34ML04G1 and read matching U-Boot and kernel samples from RAM. It
returned to the installed OpenWrt with all partitions read-only.

I tested the v9 driver from a Linux 6.18 RAM kernel on Almond+ with
one isolated spare eraseblock writable per run. Hardware Hamming,
software Hamming in SmartMedia order, and ECC_NONE each passed page
writes and reads, erase verification, auto OOB and raw data/OOB. Both
Hamming modes corrected a single changed bit. ECC_NONE returned the
changed byte without correction.

Each test restored the original erase-counter header and verified that
the remaining pages were erased. The hardware Hamming run returned
to the installed OpenWrt. The software Hamming and ECC_NONE runs
returned automatically to the original USB Debian, where the full
raw eraseblock hashes, including OOB, matched the pre-test reads.

I repeated the software Hamming and ECC_NONE cases with the v10
driver in a native Linux 7.4-rc5 RAM kernel on Almond+. Page reads and
writes, erase and raw data/OOB passed. Both runs restored the original
raw eraseblock bytes and returned automatically to the original USB
Debian. ONFI/JEDEC fallback was checked with the actual NAND parser
on the host.

---
Changes in v11:
- Describe the shared flash registers, data aperture, clock, interrupt
  and reset at the controller node. Describe NAND under the controller.
- Allow the NAND child to describe the receive and transmit sides of
  SSP DMA queue 5. The driver continues to use programmed I/O.
- Document why on-host Hamming requires whole-page writes. The page
  callback emits ECC for every step and partial writes would program ECC
  bytes for steps that must remain erased.
- Validate the binding and test the new controller hierarchy on Almond+.
  With one prechecked spare eraseblock writable per run, page reads and
  writes, erasing and OOB passed with hardware Hamming, software Hamming
  and ECC_NONE. Raw data and OOB matched before and after each run.
  All three runs returned automatically to installed USB Debian.
- Link to v10: https://patch.msgid.link/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com

Changes in v10:
- Acquire the scoped device-node reference after checking the child
  count, as suggested by Markus Elfring.
- Stop advertising commandless data transfers. The full raw page and
  OOB operations stay monolithic and the NAND core can use Change Read
  Column for later ONFI or JEDEC parameter-page copies.
- Require the register bank and data aperture in the NAND binding.
  Describe the NAND configuration of the shared flash block.
- Exercise the actual operation parser for the parameter-page fallback
  and raw I/O. Verify the binding example and the Almond+ DTB, including
  rejection of a DTB that omits the aperture.
- Link to v9: https://patch.msgid.link/20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com

Changes in v9:
- Keep the shared flash interface out of reset without pulsing it.
  Validate the chip-select child first and reset the local NAND FSM.
- Reset the local FSM on controller and Hamming timeouts. Avoid
  advertising panic writes, relax sleepable poll intervals and keep
  both bounded PIO deadlines.
- Handle target-less checks without advertising unsupported cache reads.
- Restrict NAND children to the two chip selects and omit the
  deprecated ECC-mode property from the binding example.
- Link to v8: https://patch.msgid.link/20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com

Changes in v8:
- Use the NAND operation parser and transfer data directly to and from
  the caller's buffers.
- Reject unsupported transfers before programming the controller.
- Reset the controller and program its default asynchronous timing.
- Keep controller-supplied raw page callbacks in the NAND core for
  ECC_NONE. Disable on-host ECC for software ECC and NONE. Keep the geometry
  checks and the full-page write constraint local to on-host Hamming.
- Use the standard MTD name and remove informational probe messages.
- Link to v7: https://patch.msgid.link/20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com

Changes in v7:
- Keep the 100 ms PIO transfer budget independent of NAND WAITRDY.
- Use time-based tight polling for generic PIO completion.
- Reproduce the v6 regression and check full parameter and page reads,
  readiness errors and a stuck request in mocked MMIO; compile the
  affected ARM object for Linux and OpenWrt.
- Share the 100 ms transfer budget across Hamming page data and OOB.
  Keep separate ECC and ready/busy waits, and the per-word stall limit.
- Treat a cleared request bit on the final word as completion. Cover
  expiry at the boundary, a delayed observation of completion and a
  final request still pending at the deadline in the MMIO model.
- Before the final-word change, the driver in an OpenWrt RAM kernel
  on Almond+   matched ECC data and raw/generic OOB for 128 pages across all four
  banks, with all MTD partitions read-only. The watchdog returned to
  OpenWrt. The Hamming write and timeout faults were tested in MMIO
  mocks with GCC and Clang.
- Link to v6: https://patch.msgid.link/20261201-b4-cs7542-nand-v6-0-e6b0d712745b@gmail.com

Changes in v6:
- Bound each PIO transfer with one deadline and preserve the cached
  read position when rejecting a change-column request.
- Link to v5: https://patch.msgid.link/20261127-b4-cs7542-nand-v5-0-45b1a92bd13d@gmail.com

Changes in v5:
- Select the available NAND child, including CS1 when CS0 is disabled.
- Reject ECC_NONE; retain software ECC and monolithic raw transfers.
- Check the changed attach and probe paths with actual-source tests.
- Link to v4: https://patch.msgid.link/20261126-b4-cs7542-nand-v4-0-38e488f6f8b1@gmail.com

Changes in v4:
- Address Miquel Raynal's binding and driver review on v2.
- Describe controller capabilities rather than only the initial driver.
- Add the AXI clock, flash IRQ, optional reset and data aperture binding.
- Separate supports_op() and remove the NAND opcode whitelist.
- Use core page helpers for hardware ECC; allow software ECC/raw transfers.
- Support either chip select and reject multiple connected targets explicitly.
- Preserve bus timing through clock rate exclusivity; do not pulse flash reset.
- Clarify the vendor EXTADDR convention; retain the existing Hamming layout.
- Link to v3: https://patch.msgid.link/20261125-b4-cs7542-nand-v3-0-0b6d141c102e@gmail.com

To: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>
To: Vignesh Raghavendra <vigneshr@ti.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Fil Dunsky (4):
      mtd: rawnand: Honor controller raw page callbacks in ECC_NONE
      dt-bindings: mtd: Describe the Cortina CS7542 flash controller
      mtd: rawnand: Add Cortina CS7542 controller support
      MAINTAINERS: Add Cortina CS7542 NAND controller entry

 .../bindings/mtd/cortina,cs7542-flash.yaml         | 114 +++
 MAINTAINERS                                        |   7 +
 drivers/mtd/nand/raw/Kconfig                       |  11 +
 drivers/mtd/nand/raw/Makefile                      |   1 +
 drivers/mtd/nand/raw/cs752x_nand.c                 | 773 +++++++++++++++++++++
 drivers/mtd/nand/raw/nand_base.c                   |  10 +-
 6 files changed, 912 insertions(+), 4 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261123-b4-cs7542-nand-87997e300079

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
