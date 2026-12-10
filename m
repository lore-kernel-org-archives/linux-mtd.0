Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A08D606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i/B9383x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxKh8gJV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R0F0W4qogWpZAzmYeCwc8opWeq4Ag2/8UTiogSaqDlQ=; b=i/B9383x4RUjQuftBCoZnOnWXV
	xgdO1oLdjZn8naNKEDzv7X3K9vNZGvjzukOeXKkwv2mxwibDh8ZpBUNcchYsPhyMCdboDAuT1pATl
	FfPOUIAzA2IsTX43jei76VvyWjyakujH5q2kCp2kGrKzpl0OcI6M3+lssPzPjwFnKkzgYD+DXdH2x
	ejcqQ/H7Aa57gketCn6PvlciChmiYtkcWHmxTyAlkXGCp4/leWPQuw/TS4irtWD6MKgnJBnPj2lRW
	H+xLGuTRcwLD+qoR8oSbxk1DR8t87ALf0LSsPxrI/JDif0sE9t5NXK/YOgsRTO1i/VdziRsi7dMFf
	479MT+fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0k-0000000E4ud-41ss;
	Thu, 10 Dec 2026 07:56:18 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0i-0000000E4tb-0b0Y
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:56:17 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so809069a12.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889375; x=1797494175; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dYpW1T530BhOmFNUIy7XsQSRBB7LG7sTChKynsymSpQ=;
        b=nxKh8gJV9WyeHlkHH2ZeSWGpjCK4xnmzJJGaEzMsYryfA4CVb4/FfBFSwybFEOioJD
         rJEmu9LxLERjS+2cAlgr0ND4uOsQ+tLKgDkSfR/V6D6k1a1UviWWYtooMp0HkC3FDI+u
         hj2dFSlVWcJjHFfbBmiAaBzXdhWJYi/MvrsxOLgbTSaunwLr1dR/+FtApkXd9uTa7W62
         gUPYGLjipXPup+ZBlJ9W/Cx7ooz2sdX+JOGS+ewRz2QhY00Vf3Zh8pfN9u8L0qbK8qQo
         Bajg8IQUoGc3KCl4kB+iUZfQWhG22otwqUVmLNJqfa06xafEtox16gp9I/d7+HGLwC8P
         5PPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889375; x=1797494175;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dYpW1T530BhOmFNUIy7XsQSRBB7LG7sTChKynsymSpQ=;
        b=qnmzGI6vKQvlidO8t5179HIs92SJbd6W6llbufRV2LQuMajseK5NQpPFucMKzE41Dn
         xIHHJhs+wAlBbXlRTvLsQjFLQed2fMjCTwUAOai1QFo+xdHzg33sxdZh8YPbTtkqQNaB
         Y086C98xtM91Nx8y35Qu1QqJ/cquB0pHb9Q0wJmLVktGnPnxMoE3W8s28FiVLY+2FLTz
         GmVQG05PwGGjTYqNuh9U7kz++j0sEh7JJKm4Uw3vA/F6jVCl8Fq9JY/A6yWJZjzjZben
         Hn8pqVvRQgy06+TuZUqnNfYM3y8M0+XmVwKF0pK3hdEVftNA9gB4raEQ/neaYfxkRadB
         LDLg==
X-Forwarded-Encrypted: i=1; AL+hErG7bwdhNcG76/GP3IFfqIQSIE6jUG7uRj6cMGSLcl6S8rHsM2hLqZitde7K6N+ZV2Q8E8jRnwMGGJA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFIyceDsKjvW6IJe3+gxfVjj4nAdt6jMoDXf+DZIa7Pn5e7XrYu
	RYXc8EyraIKq4+FVfFUW/hE548WR4I4b0YNzJdDvXIY/Pu51Oq79oLyN
X-Gm-Gg: AZFdTZca1AktuOoz1SccmWGVAzU7IiEUe4y4u66nxHmVmZ8lt50uItqNZ7fgaW3VwBz
	Y93Wf60dsncHyEu6oIFJfGrl2TAI1c7UVRFrvenvDvim17O4K3jaUYeT4ML76AnxX8ZqYpKVBe0
	tw4oX2AKTrLoTFVAam5k5fjLoB4e29aVHG9OJXtgPX1jKuuHPhai7Ukr7/cyieCPaRIS52igGHm
	e5asqFf9Lmp0/n2fJkR4RBBfRfdZ+TxT1X/8eziAgkMiDnKMaKgoWupuRgNfCb+1tZJve1O3oQr
	ixPrV1JZyeI2IPqvokrGIu/X4BT99Sy/8qnSuOVW0jRyCvQNB4vMeRRmItuqewF2SbN3+v5cOu5
	KlmdhUpMs5ZJaeoXLXZ4qvbNzryCMKUbvMvac48zPT1X4S4K4Lvxi/L2jFwkTEaoJ5lsGCBF+4l
	SUz7D/B74aSvsn6p2zeUm20cTB8xPsVP26FEWF5mx4d7ErN1fsz+leIUfGlyGV5tZ6y3yaxUMqY
	/b/hmwqNP7Y07WFwxzUJCLzLAO03qLMD11uCU9YmFpnnHbkXDypmpaYX+Kkos39PO7b4CRK7v4a
	HU2GKuz8PQ9ZTkKtjzgl4TjTcHNL0XfcmQ==
X-Received: by 2002:a17:90b:3901:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b86f177cd9mr5254045a91.5.1796889375104;
        Wed, 09 Dec 2026 23:56:15 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f94e957sm1433055a91.4.2026.12.09.23.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:56:14 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:09 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 4/9] mtd: spi-nor: gigadevice: Add support for gd55b02gf
Message-ID: <axpbGQD8OfEcrM9m@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235616_192421_E56DB374 
X-CRM114-Status: GOOD (  13.54  )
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
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55B02GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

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
index 87387c653208..0c71d6b70020 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -78,6 +78,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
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
