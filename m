Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F5C606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZVEODY4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3AwiTt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ClqZnm7GJX1CcRwWu+BFI7dHPrU/wK62s3bYzu75Kgw=; b=jZVEODY4GSfE6S7b+1KFJveT4Z
	+/NwgYQ3WMKTHCtiO4nGq5y4CeYmE7Erpx4ISJCPeNR23uOdLh/2hB0orJTjsgWs2tL7SiVgXMUB9
	18cs81ikA6Jl4tuNvkfucI/krikiQzwxom9CUM2mzzEK3MdAHr2gftx3RCUTHZFifFWz/zUnTcaD/
	IzkIgqvbTq5X7ELfZOXz3+wAgS1SInVhevSsGTMVM8uVJvg+QqVAqV+r3sGIemLZiA+DNQCg86hRO
	tcPp3k61A9T0Jkqk3zPitz4jbUTFBFX74F1rErOhwfJg1FcqCKA3z+luwMQvuFQlBmsOCCQqNdq3p
	+y3Qk/mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0d-00000009oAE-0oPb;
	Tue, 22 Dec 2026 06:06:03 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0Z-00000009o7f-0TU4
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:06:02 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f71d900664so4070915ad.0
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919558; x=1798524358; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W7SrrDDjnISIKAQ7vw4GU4lOvuus7zkfMu1u46alI0w=;
        b=Q3AwiTt5Lzqbpxc4zYG6dzQYmGXFJkvr6zv8y1rYKvemNCDJdMNyGbKfrdpncFNTFV
         Hg/gTyzuhT4r4/oJL0Eux9RTvLZEq5+gDA++opENwzhHqpSLnO+Vu0FiR4hI7pllE0h/
         K3i2XH8aBIOMLgQk7QozHyraYumJbtB2z3ai4gq+uLEswGhHTKuWW8wZaqtSlAcvTYBE
         W5PnoOF/E9Sg1vRFjLp/G/Iz3O2yLnNgLD8sZa6iesBbULfVpMI8I5eriU3UNKwL3nvu
         cJ/QUjd/Z0dnVI98ipZaqBg9fpQUkg+PbhLELB4Lc3w/2vby0w8kiBITEjTdduT+e8sc
         cBXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919558; x=1798524358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7SrrDDjnISIKAQ7vw4GU4lOvuus7zkfMu1u46alI0w=;
        b=UTvoApy6aIkfLwyd5SdCkG+cnzAz8rFEHmgcgSPs/ynssDiWSsyQjErWxEB11RjybS
         GhNeJyiCgO9zN/xPrMSgmZAdKNHiN0mQ8AQtN4f6CkLC4fmraUMscnj2OO+ZhhHI27uX
         /RNqEbVvxKrkwu7LyyH4XL6lLwz6/IPManYnxV3ElTkafjnowkAF+ktF9K8/B3uhfJtY
         xAf6rqU/DUPYtycCmDJ8p9Gap3/9DACbsW9Q22chMypxwVLaK6+3nAG/8UUeN+bevMII
         JKt5wr2vgcyxnln4zA6nGszQyvLQicB4oIsxxMy6zjxMaNcn2kxExwz6uc3JE/7F0VJb
         GdKw==
X-Forwarded-Encrypted: i=1; AL+hErFJ+uRDVB8n2WAk4NkCavnEJmKkSgHWjkoAULitiyPwx9OXoVZfG3CVnpzQzQTQIH6JiwHZ1OnHjJU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGjjL3Uii+ZRHQ5F33Z2kuLREFHQ2kWwm0uY9r/ZTNo88umMsxY
	95+dCghREJVYuoNpl4sX/VSbFO7M06I+T6ZbR8LOPXjq4bmVreIRjJF5
X-Gm-Gg: AZFdTZenKtGrHZOuX/tTldbbRYbFQYm38d5xQFbJks7vNoYb/VKZw3Gl3sj7YPSZWE4
	mElsUkVXZM4pFi362O1pZqy7nUtp4AB+STJxAX1kb2IGt72ZsqExqI76NXswIkvIRDzEfCD6YlU
	fcssAm9/kIFAW6XUYP1sOZKDnYf0Q0n2ixs2zSivX+KYA6FTyIamFYjw80Cm7FOQyIJe65Mkdwl
	6YgZCuXcLcNWpeoLx9CrjE4jqbeoiZX1M7Gnb3WVCp8Wy9TkCzJIaOSM0Hun3FKh5L06fDUcbxd
	5wypgIbIMnB72xNgp+LFx/TF9FroEILr4mg9rDiegilHJpEsnxoXFYYrg59dpt0H7x3F4ClO0a2
	HA2DrdCc0sSt1tSAUaamnCRd+/J0Lsjl9IeL5KBSCwsZRdcpLgDowXd0JEmo9HnQhbd2pYw6ZjJ
	p32R/dLJvnaLPrzd4xBTNVwGQHj2wdQTeJhr/5qEFFzzb59np5k0GFtjWxLNKOBiI9FO5tRyqBj
	WHglEQJ+9q8MDed6y0GPyNQlwzXrcmOoE+tv5+4Qn0BvhPWaPX8Wo4DFTFgHlYZIIk6+0Ew8i73
	Zm/hIZLbubAn8Wg+tdl6Qd+zk7xd8vHbG15M4Xbucjn5DrPBd5qCkds=
X-Received: by 2002:a17:903:181:b0:2f7:41e0:87f1 with SMTP id d9443c01a7336-2f77235b3d0mr9068945ad.38.1797919557936;
        Mon, 21 Dec 2026 22:05:57 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm31510605ad.76.2026.12.21.22.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:05:57 -0800 (PST)
Date: Tue, 22 Dec 2026 14:05:49 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 4/9] mtd: spi-nor: gigadevice: Add support for gd55b02gf
Message-ID: <ayoTPch/gERvcgEN@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220559_186629_9A940D95 
X-CRM114-Status: GOOD (  14.13  )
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

Add flash_info entry for GigaDevice GD55B02GF (256 MiB, 3.3V) to
enable software write protection, relying on SFDP for the remaining
parameters.

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), and S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection when CMP=0,
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6. CMP resides in SR3 bit 3
(S19) while SR2 bit 6 (S14) is SRP1, so SPI_NOR_HAS_CMP is intentionally
not set.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55B02GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(3.3V, no functional code change since v2).

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
c8401c
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
[[0;32m  OK  [0m] Started [0;1;39mNotify NFS peers of a restart[0m.
00000000  53 46 44 50 06 01 02 ff  00 06 01 10 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 00 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 7f  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d6 39 a5 fe  82 d6 14 62 ec 62 16 33  |.....9.....b.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 04 00 08 50 00 01  |zuzu...\)....P..|
00000070  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 36 00 27 9d f9 77 64  8f cb ff ff ff ff ff ff  |.6.'..wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff 0e ff ff 21 5c dc ff                           |....!\..|
000000c8
[[0;32m  OK  [0m] Started [0;1;39mSystem Logging Service[0m.
[[0;32m  OK  [0m] Started [0;1;39mPhosphor IPMI SSIF DBus Bridge[0m.
[[0;32m  OK  [0m] Reached target [0;1;39mMulti-User System[0m.
         Starting [0;1;39mAssert bmc_booted LED[0m...
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
 [[0;32m  OK  [0m] Finished [0;1;39mAssert bmc_booted LED[0m.
sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
450bcdb73ecde4913e7893a0390f052843080c2e5d252258f193dfad840be139  /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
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
 1S-1S-8S
  opcode	0x84
 1S-8S-8S
  opcode	0x8e
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.0/params
name		(null)
id		c8 40 1c c8 40 1c
size		256 MiB
write size	1
page size	256
address nbytes	4
flags		HAS_SR_TB | 4B_OPCODES | HAS_4BAIT | HAS_LOCK | HAS_SR_TB_BIT6 | HAS_4BIT_BP | SOFT_RESET

opcodes
 read		0x6c
  dummy cycles	8
 erase		0xdc
 program	0x34
 SR1 read	0x05
 SR2 read	0x35
 SR1 write	0x01
 SR1+SR2 write	0x01
 8D extension	none

protocols
 read		1S-1S-4S
 write		1S-1S-4S
 register	1S-1S-1S

erase commands
 21 (4.00 KiB) [1]
 5c (32.0 KiB) [2]
 dc (64.0 KiB) [3]
 c7 (256 MiB)

sector map
 region (in hex)   | erase mask | overlaid
 ------------------+------------+---------
 00000000-0fffffff |     [   3] | no

locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035516 seconds, 56.3MB/s
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# hexdump spi_read
0000000 ffff ffff ffff ffff ffff ffff ffff ffff
*
0200000
root@ast2700-a1:~# sha256sum spi_read
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x08000000 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_read
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd0
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 268435456 (256M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.0/params'
 alias show_sectors='grep -A4 "locked sectors" /sys/kernel/ddebug/spi-nor/spi0.0/params'
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x10000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x08000000 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_read
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# flash_lock -l /dev/mtd0
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x10000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_read
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034960 seconds, 57.2MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x08000000 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read2
Copied 2097152 bytes from address 0x08000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_read
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_read2
7609ad7198846226c52dfc7de55781850ee32f86745d1a12a260a57ab680daf7  spi_test
00c617f1417447f4319b7019de596b36a0a19ab6796909d8fb7e627d88f3d5e8  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff |   locked | 4096
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0x0ffe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffdffff | unlocked | 4094
 0ffe0000-0fffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd0 0x0ffe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffeffff | unlocked | 4095
 0fff0000-0fffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0x0f800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0f7fffff | unlocked | 3968
 0f800000-0fffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0001ffff |   locked | 2
 00020000-0fffffff | unlocked | 4094
root@ast2700-a1:~# flash_lock -u /dev/mtd0 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-0fffffff | unlocked | 4095
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 2d518ea3760e..f6eb76f2b94f 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -80,6 +80,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x40, 0x1b), /* gd55b01gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		.id = SNOR_ID(0xc8, 0x40, 0x1c), /* gd55b02gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
 	}, {
 		.id = SNOR_ID(0xc8, 0x60, 0x16),
 		.name = "gd25lq32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
