Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF60606A697
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=404PZ+an;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubZ9b6Gi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9BgUdrWstt1zBPbc1BE7K1OzMGQpIHbrj0EzHHQGauw=; b=404PZ+anXsVZNh+SyYWLPPD875
	+P5Q0Doberd6Zkn0pBCV6UEov+S9p9uJdqfml0bnrvK6/2Z9Aapjl5Rxsnxd79/0gNSPAJjG2rGd3
	vejYiGwRiB4DOC23TyO937rKwru2VXzcQ/OVj32s+eaBIt4JH/qSnAszRnliY7z3F4jNlG5zXpgqL
	d+5MODLk0auX+Vs+rsT0quH9DSnyWB8GIeSNORgI9LglTvheVEHMafLcPCa7lQosQOfEPU2aSsIxO
	7ZRNCc1Z8PIKUbLdVCKvdMbeNp9YPdD2PxqUJmX/482umnles7hmKNQeXtOAhfFtAODqc0uALfK/F
	U3bNP95w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDE8-0000000BGq5-3Xhx;
	Wed, 09 Dec 2026 08:40:40 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDU-0000000BGfH-42ja
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:40:10 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f04fab527eso6751895ad.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805600; x=1797410400; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ndAB50TErxS6yJ7iUOQh2eazq80+lvcQmuVbcFWMkZg=;
        b=ubZ9b6GityQ1pYGnibQGE9yauWq1WF6KD4B4dbIDRs6srxlCSACQo/0JpZInuuLDHf
         TXqH98zcU8knsjoFXmgKzwDvJtymsqjW522Ae1/58u49dO732TIrXSjOykWbroh+1jnx
         DRqJ6XK14qD/GnM/zdrLJm5NjTIxMBfKHtzRna/x8osEHquc5mHBbasd/rCN+/mqzI/m
         IzrkCmiCKbNvT4ENmmwZWWH2QYdXjnuU1+9bDReIKXByV5Mq6knfAJiV1JpzzjkxaS1l
         l3e8xfmD+z29qQgqUOKvp+FjZE0vUFWeCvVIcWuA8c3IjzbCW6nufTFp7doSKDT620+5
         KgGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805600; x=1797410400;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndAB50TErxS6yJ7iUOQh2eazq80+lvcQmuVbcFWMkZg=;
        b=Wni1TQo79rzGXPl5ZZdBFaBIEuHM1D3K1rnC8DrGUWM2nI2vy2hXaGejtpQ4w0GEaj
         yBYooZNH0kw7lQIuHsppzTBPEZOf9nm231l0IqcTqRPyq69BmQD2ZRB/0vyBPQx2h7f8
         yl270PTldY/11FXafrkqrR/xfAOoLO3E5ThA9j65jUbmI5q5STQnkCO/rg40A/P2jwuo
         QZt9gatMeQeJcCQDGLETFkcaoRTnbZohpWpATxtZacZF4w0xAsw8mGsNsYZa9hSC8Sv7
         vTOxHM+rXnRW8dShcTAxZXdvVXweg37DJ5e0UiSKLnM+Ik9ceiwsjhvfROwRURYEdCaM
         mKdA==
X-Forwarded-Encrypted: i=1; AL+hErEElOM7DWIAiWBaoUba/rUcSzgIdeqZGfqEZmYdBnnx1Y3PQ0OAKeY41Rdse4WCZkzTlIGanz9f9Kw=@lists.infradead.org
X-Gm-Message-State: AB4q+uEtynYZcQgzHRbRRk80+fgEcXEZHdsJbtXPe2LcimPhw5d67pVL
	m4ZJhlqR7BT67qzDRyC7B0G+1ZKPRI1lLBACQJ3JSSn7Z8pd82IAgp1q
X-Gm-Gg: AZFdTZevshzsw+OonCReQ2naaNEBPZ9rXG4HZK2X824pUkgV2bWPpp/1GaOAVnuDob2
	RnW5/XZxPmS8BjSfYhQUr9Re199jZk0w/bQ8pbWITdJb9bODSDGb1WebRM1qmh6l1lZaAehHxY1
	aZvfSGKuZDTrXqtkyzPeDXHqLYfnT7x6igUpcfak92PeEG4UIzTmOgGcn7taVWgDhqdTM4D7Ocj
	ChpstuLWogJhxvGQQu7jmiEKK1v9/OO4WL+yOU+d2PaPabHUIkNisg82vT2pjhEfKaNt9sow/86
	39XfMq2X4xRT8cTIWf+7cGXwgwJNXXZNFOqRq/dgJM4PoR+b5DIEOfA3479WufCoK5pfuBb064W
	UihJWS4iqheqr+eJhlfszfpLCSXuTsshHXBinkHJhiWUzlauMKQwoRBtvodanVQLotGMTFx1KKV
	hbpWCOZYFySOuapH84U2uGIP+J+gzbz12HAAnrWtCwTuH8WuPD7P+SELR2PaHv+6QcQJtjke2AE
	AxI75UB39hTxBHwbCVjJIub9KPQRegxjybHsh6Jei6XvpThgu9j5Fa6LzMKSiWHYBQDo2se3lgC
	VbJCMda4MChz59nIyId2aM6HD6/7EO2v
X-Received: by 2002:a17:902:fc84:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f42c43a4c1mr21556005ad.44.1796805600100;
        Wed, 09 Dec 2026 00:40:00 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f9584sm11231935ad.62.2026.12.09.00.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:39:59 -0800 (PST)
Date: Wed, 9 Dec 2026 16:39:54 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 5/9] mtd: spi-nor: gigadevice: Add support for gd55f01gf
Message-ID: <axkT2pmW4jjqEn6O@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_004008_961376_DE1C5E91 
X-CRM114-Status: GOOD (  16.44  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a flash_info entry for the GigaDevice GD55F01GF (128 MiB, 3.3V)
SPI NOR flash to enable software write protection while relying on SFDP
for the remaining flash parameters.

On this part, SR1 has 5 block protect bits (BP0-BP4 at S2-S6) and no TB
bit; Top/Bottom selection is handled via the CMP bit in SR3 (S19) and
the BP encoding table. Therefore SPI_NOR_HAS_TB and SPI_NOR_TB_SR_BIT6
are not set, and only SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP is declared to
cover BP0-BP3 (S2-S5) while leaving S6/BP4 untouched.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55F01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
c8431b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 fb ff ff ff ff 3f  44 eb 08 6b 08 3b 42 bb  |. .....?D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d6 39 a5 fe  82 d6 14 62 ec 62 16 33  |.....9.....b.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 64 00 08 50 00 01  |zuzu...\).d..P..|
00000070  00 00 00 00 00 00 90 0d  00 00 00 00 77 54 ff ff  |............wT..|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 36 00 27 9d f9 77 64  8f db ff ff ff ff ff ff  |.6.'..wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff ce 0f fe 21 5c dc ff                           |....!\..|
000000c8
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
7d7781b92963877021b9c7b952f77777cf36df08c276384924408671191c815e  /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.0/capabilities
Supported read modes by the flash
 1S-1S-1S
  opcode	0x13
  mode cycles	0
  dummy cycles	0
 1S-1S-1S (fast read)
  opcode	0x0c
  mode cycles	0
  dummy cycles	8
 1S-1S-2S
  opcode	0x3c
  mode cycles	0
  dummy cycles	8
 1S-2S-2S
  opcode	0xbc
  mode cycles	2
  dummy cycles	2
 1S-1S-4S
  opcode	0x6c
  mode cycles	0
  dummy cycles	8
 1S-4S-4S
  opcode	0xec
  mode cycles	2
  dummy cycles	4
 4S-4S-4S
  opcode	0xec
  mode cycles	2
  dummy cycles	4

Supported page program modes by the flash
 1S-1S-1S
  opcode	0x12
 1S-1S-4S
  opcode	0x34
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.0/params
name		(null)
id		c8 43 1b c8 43 1b
size		128 MiB
write size	1
page size	256
address nbytes	4
flags		4B_OPCODES | HAS_4BAIT | HAS_LOCK | HAS_4BIT_BP | SOFT_RESET

opcodes
 read		0x6c
  dummy cycles	8
 erase		0xdc
 program	0x34
 SR1 read	0x05
 SR2 read	0x35
 SR1 write	0x01
 SR2 write	0x31
 QE		SR2 bit 1
 8D extension	repeat

protocols
 read		1S-1S-4S
 write		1S-1S-4S
 register	1S-1S-1S

erase commands
 21 (4.00 KiB) [1]
 5c (32.0 KiB) [2]
 dc (64.0 KiB) [3]
 c7 (128 MiB)

sector map
 region (in hex)   | erase mask | overlaid
 ------------------+------------+---------
 00000000-07ffffff |     [   3] | no

locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034814 seconds, 57.4MB/s
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# hexdump spi_read
0000000 ffff ffff ffff ffff ffff ffff ffff ffff
*
0200000
root@ast2700-a1:~# sha256sum spi_read
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_read
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd0
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 134217728 (128M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.0/params'
 alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.0/paramss'
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x8000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_read
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# flash_lock -l /dev/mtd0
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x8000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_read
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035918 seconds, 55.7MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read2
Copied 2097152 bytes from address 0x05800000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_read
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_read2
c3c1ee7c951c66d38c44f3494032f6ad964de4e2e7851fd922463a3d4a136732  spi_test
e5a68d72dc867fe7254ae434bd195cdb8afa1f67b1f88bbe726629d26e5648d6  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd0
flash_lock: error!: could not unlock device: /dev/mtd0

            error 5 (Input/output error)
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0x07fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07fdffff | unlocked | 2046
 07fe0000-07ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd0 0x07fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff | unlocked | 2047
 07ff0000-07ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0x07800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-077fffff | unlocked | 1920
 07800000-07ffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 7433177f6536..8563b7a2c2e3 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -80,6 +80,9 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	}, {
 		.id = SNOR_ID(0xc8, 0x40, 0x1c), /* gd55b02gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x43, 0x1b), /* gd55f01gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
 	}, {
 		.id = SNOR_ID(0xc8, 0x60, 0x16),
 		.name = "gd25lq32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
