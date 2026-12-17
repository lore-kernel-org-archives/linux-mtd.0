Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313F1606A695
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 10:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fOhz6KLY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo7qOlO9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=80q/21LvpC8Gyvu1UFsOdGoFc//TY6MQoB7VWR9w/vA=; b=fOhz6KLY0Sgp5A28AJ+en8ms3E
	feiZRNCM8k/ztgG9EAi3xXu0c5STOY4YIWlreD8fZoH9E28Je0JG0dwUW2qy5zY9JUpz+5ktCZ2J8
	GFpLPvTKQ7yhvPmcNzsG7mZ9ztbsqAwNPeTYjrws8uT+su+m7zib6uYJNsFpmU4yPWHTmhjmEjo4+
	qhPwwWoT4hs0PXKcHIPmtB/0r4gvPoCe7JOQOwMgunJYZp+Lz5aEgOylJFlPj3DaL7BRIM1DK0ut+
	hlVC5d5XVoos8JslJYs5TZ9RMWcK7iRR0zWbPa1kB0uDkLK7rQ41C6vcEnvuyBhRXxMx5XYVd33le
	lk9CMJIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vO-0000000GRhs-3q4r;
	Thu, 17 Dec 2026 10:41:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8vN-0000000GRh8-1668
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 10:41:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C4D0404D3;
	Thu, 17 Dec 2026 10:41:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504084;
	b=1JgR4XOS08/tvvpUOEc4AhtibapxK275PjbMGqOKUaU6y7q4VeVbYEnACMTrhjCm4LcD
	 r0+elovi0ya4WfClC1L0+YrGAhlHWrc0jvXs+t58k5jCWDI0s8588006oskYkpucnABE2
	 UU3sL5+NAwLl6QspoURwHz63lt0uLRjiV6eyeCUBrTKfXy5Aok7VYwFT1UT6Eowz3GObY
	 Wsuke97Hd8qy+IwWVCaGm3jPMzSH4bqdWtoV/6qU2IlWhNuX49QYLSBa/SvyVbhTCTd+v
	 V2qGYqDD4YobsrJJ1+NCoCL//HHWPGFynOxkmxsEVjcljkU6cAIEA2W0hurU7XOVRCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504084;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XkoQ/v9NEuUqdfYGsA4kCnt+oSXcMoe9D7tLbAKGo44=;
	b=aOx6fHe49m9sjAAdQGk5VHmDKupsee8fkV62Cs5yW/0CMX0xduXp28RjxkKb7zX1Td4v
	 TSzoZWJU4QWFvc8jlPUh3t4CMbTmjOghUHWRLZs94b12MXpKFdCHlpmPUgeu11CmMVMYV
	 PAV+SIWoqvktJyLmOVhIcFDAERnWyZ8L3usO/Hyed7eVtA0l0NJUJCkQEJdVW7Yg4ZKwt
	 oh4dT8EoNy8MjCDexnan9c6iMBHztVu9HOo4oAO/SvAj7dfA6NSysgLrQYLti31DMbnZU
	 Kg5+BqslWJ2JzAoVckw+WJLYCtZ9Gj3q7cplgfzNzj9CgbzkrXAEC73hy7Dd/EYcYUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 760AC1F00936;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504084;
	bh=XkoQ/v9NEuUqdfYGsA4kCnt+oSXcMoe9D7tLbAKGo44=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bo7qOlO9JIkWWzWJKSr3PFzRPROmGKYf6Ap6sHH9nxJo2ZKAcAGDtaU0Lr0J24fRB
	 4kqUIa3HsvHpRMMv9YJioBvE8zS2mQ69Jk3fUQAAND2L6bIZfolnQd2no8P8wjNBON
	 YghbyUJVpxEC8u4O6Yu5T9p62X3Qzj7EtxvMgpepqlFThJpW9Phj2e/fTrc+lftd7U
	 20RU37IeZEin4N1wQ8CwE+hIlbOczMkVKq0e1rOv7cLYU2NUT4YpPw5VthSpGTt08V
	 Dim92a88p1mo6jQqPAZoQYNz1lsTWC3nCQivCAwC0iezQo8+ZdAGeTA5OsQzg8EQom
	 PEAg04VwnP07A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04A2954BAD;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] mtd: spi-nor: fix die handling for unexpected SFDP
 die layouts
Date: Thu, 17 Dec 2026 18:40:32 +0800
Message-Id: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACC8I2sC/x3MQQqAIBBA0avIrBvIodK6SrSonGo2KgoRSHdPW
 r7F/wUyJ+EMkyqQ+JYswVdQo2C/Vn8yiqsGamnQpA1uHeYoPiR0sjPehMPozOZsb401ULuY+JD
 nf87L+360EkxfYwAAAA==
To: pratyush@kernel.org, mwalle@kernel.org
Cc: miquel.raynal@bootlin.com, tudor.ambarus@linaro.org, 
 linux-kernel@vger.kernel.org, richard@nod.at, vigneshr@ti.com, 
 linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504050; l=4630;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=PFM3/xAz465SRTL///9D1xQe2DfIoALbXnUJS0lSpzs=;
 b=Nv8LeK5QbbPaFoJuCVRmJb9z0xKAMdGIRB8izAeRTJk7uhXOQT3sfrRaIAVm2xMZS8sUwz2ol
 Y05NB4SgYcAAWUiYM5mNy9YGzcGyrJjUWkE78Z5r0OviYMZBgdSQVkl
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: ericyunlinchiang@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These fix three ways a die layout taken from SFDP can make SPI NOR use
memory it never wrote or erase more than asked:

1. spansion: the 2 Gb override raised n_dice to 2 even when SFDP gave a
   single die, so the per-die loops read a vreg_offset entry that was
   never written.
2. sfdp: an SCCR multi-chip map without a usable SCCR map leaves
   vreg_offset[0] unwritten, and a multi-chip map listed before the SCCR
   map lost its offsets.
3. core: die erase assumes equal, power-of-two dice. With three dice, a
   64 KiB erase at offset 0 erased the whole first die and kept going
   past the end of the flash; with a 96 MiB density and one die, a
   32 MiB erase issued 43 whole-chip erases on 32-bit and returned 0.

Changes in v2:
- Patch 1 (Takahiro): the 2 Gb parts are dual-die, so the s25hx_t fixup
  now adds die 1 with the offset from the public datasheet (002-12340
  Rev *S, Chinese edition, table 87, p.206) when SFDP describes one die
  at the datasheet's die 0 offset; otherwise, and for s28hx_t (no public
  value), it keeps one die and warns. Subject changed.
- Patch 2: the multi-chip map is now parsed after the other parameter
  tables, so the result does not depend on the header order. Subject
  changed.
- Cc: stable dropped from all three patches: no affected part is known.
- Each commit names the AI tool and what it did in one line.
- Patch 3 (sashiko-bot): the die alignment check stays inside
  if (n_dice), as before the series. v1 moved it out, so with no die
  maps a 4 GiB erase whose u32 length truncates to 0 took the die path.
  The older u32 truncation itself is left for a separate patch.

v1: https://lore.kernel.org/r/20261211003619.178630-1-ericyunlinchiang@gmail.com

All three need an SFDP table that does not describe the part as the
datasheet does. I do not know of a real part with such a table and have
no multi-die part, so this is not tested on hardware.

Testing: KUnit tests, not included here, that call the real
spi_nor_parse_sfdp(), spi_nor_scan() and mtd->_erase() behind a fake
spi-mem controller serving synthetic SFDP images, and log every erase
and read-any-register command. Run under QEMU (kunit.py, clang 21) on
x86_64 and ARM32 with KASAN, and on x86_64 with KMSAN:
- patch 1: 2 Gb s25hx_t and s28hx_t IDs; SFDP with 2 or 4 dice gives two
  dice and die 1 registers at the SFDP offset; one die gives two dice
  with die 1 at 08800000h for s25hx_t, and one die with a warning for
  s28hx_t or for a die 0 offset other than 00800000h. Before the series,
  the one-die cases read die 1 at an unwritten offset: KMSAN reports it,
  KASAN does not (devres rounds the allocation up to the kmalloc bucket).
- patch 2: the multi-chip map with no SCCR map is dropped; listed before
  or after the SCCR map, it gives the same two dice and die 1 offset.
- patch 3: the erase command sequences in the list above before; after,
  16 or 8192 4 KiB sector erases for the partial requests and one chip
  erase for a whole single-die flash. Two-die whole-chip and die-sized
  erases keep the die path.
With 42 public SFDP dumps from the list archive (sha256 checked against
the posted value; 9 with an SCCR map, 1 of them with a multi-chip map),
the series changes neither the parsed parameters nor the erase command
sequences (1172 erases), on x86_64 and ARM32.
drivers/mtd/spi-nor/ builds with W=1 after each commit on x86_64 (clang),
ARM32 and arm64 (gcc) with no warnings. I can send the tests if they
are wanted.

Not done: the volatile quad enable and octal DTR loops write registers
at the per-die offsets; that is from reading the code, not run. Flash
larger than 4 GiB is not covered.

All three patches were found, fixed and tested with an AI coding
assistant (Claude): it found the problems while reviewing the SPI NOR
code and drafted the fixes and the tests. I reviewed them and am
submitting them; each commit says so in one line.

---
Eric Yun Lin Chiang (3):
      mtd: spi-nor: spansion: fix the die count of 2 Gb parts
      mtd: spi-nor: sfdp: parse the SCCR multi-chip map after the SCCR map
      mtd: spi-nor: erase by die only when the dice split the flash evenly

 drivers/mtd/spi-nor/core.c     | 19 +++++++---
 drivers/mtd/spi-nor/sfdp.c     | 21 ++++++++++-
 drivers/mtd/spi-nor/spansion.c | 83 +++++++++++++++++++++++++++++++++++++++---
 3 files changed, 110 insertions(+), 13 deletions(-)
---
base-commit: 7a7f426ca93dbbcb0a2b4f52fe48226fc2be71ca
change-id: 20261217-b4-spinor-dice-v2-69d7bd858787

Best regards,
-- 
Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
