Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8706E606A32D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hamT8eqf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJszds3l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xdzcvkZ6jxbwgxqZkyCNuMMrhnI1Gnj6FA4e/pkaH/I=; b=hamT8eqfHzg3+wCRFQGyEu1Ha4
	JShuW84rzgODzzUrLTeyZeoMYW1/hG2EiiJcKNkGlHX5jXiBIameLxJ4nRa2QOXiVyfMFyjKYab+E
	o4UDwK65pqCdX6nWY7ZytA+F2vfMSwC4R5IJfen+/9Lcw+6oWEL+MS0f0i/CPCHTRBnJbrjhFr7hB
	8jbO2O3YcDZ0hGzum15BiZvTM3kIKAALJcUi7azjYDW/IvZssWVLFp+kAw8W4N2o3FDV4qa79tweh
	CVvwKFgQP/ls30smgm1pKAD2l41JQxczMJBXYFM4Nm6ZVjQ6sPT1s3OLIOZldfijlyqH2PbCPmFaz
	Sd/z2Jow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ1P-0000000E5CD-14wV;
	Thu, 10 Dec 2026 07:56:59 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ1M-0000000E5BI-2pT5
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:56:58 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1335654b3a.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889416; x=1797494216; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZND4APeGK8U4RtrX732/ekdn7SHJ+3fzp/5/d3/kvOQ=;
        b=OJszds3lI0kohx9dHgL7fuZh2jFg/3u0TOUv3+IERoibpoSkk5tR2tomNAD/lA7+79
         aV+VQg5eEYeNOxMoLBaKZ5m2Al99GEA2igtmImk1QQtv6E5JU3EPob0U6tXYGkQ5fJv3
         nZe9Orc3z8SDVqpt+IRWzqV5s/AHhPtxLsK1Nxxq89SCifDz/P0dOgRgHirBCzelg9t6
         aOGlb2hj+6SeBRnMad6FX1SlUChUn96bUurSFIQtBd2jRRS+TxKIykeFD14IA8uRXL8A
         fFfixovrzx8hIxTnM1/mN7YT7eMRT26ctBMNgP5c/1DpQkAy5hKekraAd7qniNd95eWx
         aFtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889416; x=1797494216;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZND4APeGK8U4RtrX732/ekdn7SHJ+3fzp/5/d3/kvOQ=;
        b=YxYkB+2rRCp+ZRwJ/lfsa0X3t8Urf59xsYSwKeF7jTpcWL239AHvoVBO90g7WYEHaj
         kyI1hemEsc2fq1j5fwcIf8GB8iStdCgvyq9XK2iD3LrGfV7U+U9aYP2lsh3bOZnytT8y
         2wZc9Rm/XYuQWejAtMJxU6qe6Qax4yALBiMoEKVnkVSDp94gkOSFDHl6EI71JSAwkxwY
         ADnL/Oi2pjxkYGdWPrh65V/U97HR+PfemY+CgLRPTOiWhrr02ZyteOEyKEzjdvjR1hEx
         QbBExGxOko9zBdWMIYlveRg1tymMia7Cg7eUHNzVpR5S+DzgWh/e+AR6XlBwDGhZri1k
         24EA==
X-Forwarded-Encrypted: i=1; AL+hErHaQtrGvO6StN07VhKVr0/BezT3PbxI2HepTQs4UCgGGQGw2iXzmmgIQ6J7zALIUne2LVPqXpthTqg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFU1LLWJgkDh/1XWcsPVj7NTNCe57D2XTC8B8RitVQTY7t6gtgz
	FIfSNPv/VhFX8Ppy4sDqdmBUKb+YmmYupo2yhtKhlBRtl2PlTWI+niYS
X-Gm-Gg: AZFdTZfzRdXLzEUx06GBvhWhj9iTASYJCwkVTI6CFuglJJ+gsa5R/O5Tu2Tzaotb2uu
	otSKhJXdQIgV91u+TVUp3DPpDzheYp98GRp3XBBAwbmswpV4YGP+83zLy9INw4d/ZwOOMK1C/6K
	bKqtaR/3FN4qa+r/bknYxupLnKm/G9Ml1K7Rtl26YTn2JP6mRcFJoYbZnsh0+NFUMy54Kgt54a0
	EqyRPWIqKznY5Jrpi9miH7LV6gN50w57pTwiC66YoNUYy3+A/+6VViVIsDMQyE3EsKxmJqbQj6g
	UbOPMf3oylspqX7BIQd2VIJ+8GYriu76L/dTYls57s8QlZ3hUJ7Ul8qTzRO9hJp2RT0+YwBHbOg
	H7TaGBla8/vuvoSlZRwC5fB905ZFPIWPBuhnsfHv93RcP6znQSaBQObQm7WLhasUYf1ABATiU2L
	T96jGI1rWIhSEsKfwGrD4cO/FDnbydkg3DMzORVwomE/d59oiZfC+RiqjCu9I1FbzOlfxVBSTcS
	Kgu/Z4326THFpbVTondQZBxhx/Skd7pcRm6H++AJcYO7YM0Hg0cw9NpR4edJUFXn8OzAV4uN2wz
	0xoJXMYGEVTo63AYt2r/rRVGEwOL63wxUg==
X-Received: by 2002:a05:6a00:8c03:b0:8e1:3ccf:bc3f with SMTP id d2e1a72fcca58-8e4fb5c2730mr5224732b3a.1.1796889415567;
        Wed, 09 Dec 2026 23:56:55 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc37f5aasm3299632b3a.40.2026.12.09.23.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:56:55 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:50 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 9/9] mtd: spi-nor: gigadevice: Add support for gd55lf01gf
Message-ID: <axpbQpU7CxnfOs4N@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235656_756492_B4DA367D 
X-CRM114-Status: GOOD (  13.05  )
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

Add flash_info entry for GigaDevice GD55LF01GF (128 MiB, 1.8V) to
enable software write protection, relying on SFDP for the remaining
parameters.

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), and S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection when CMP=0,
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55LF01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/jedec_id
c8631b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 fb ff ff ff ff 3f  44 eb 08 6b 08 3b 42 bb  |. .....?D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d4 39 a5 fe  82 d8 14 58 ec 62 16 33  |.....9.....X.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 14 00 08 50 00 01  |zuzu...\)....P..|
00000070  00 00 00 00 00 00 90 0d  00 00 00 00 77 55 ff ff  |............wU..|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 20 50 16 9d f9 77 64  8f db ff ff ff ff ff ff  |. P...wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff ce 0f fe 21 5c dc ff                           |....!\..|
000000c8
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
6594636f3dbd464b7618813f0987113528f70cd98e1ff03bca5548fe82359866  /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.1/capabilities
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
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.1/params
name		(null)
id		c8 63 1b c8 63 1b
size		128 MiB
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
 SR1+SR2 write	0x01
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
2097152 bytes (2.0MB) copied, 0.035092 seconds, 57.0MB/s
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# hexdump spi_read
0000000 ffff ffff ffff ffff ffff ffff ffff ffff
*
0200000
root@ast2700-a1:~# sha256sum spi_read
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_read
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 134217728 (128M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x8000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_read
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# flash_lock -l /dev/mtd6
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x8000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_read
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034900 seconds, 57.3MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_read
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_read2
13f34d30e1e6ea989e0d85ffd04aad309f293de8e5810869c7d137c873b771b5  spi_test
a9291b291047034dc091280864e4aa3a4a1b7d576f20b38d4e39a4a08a4ce81c  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x7fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07fdffff | unlocked | 2046
 07fe0000-07ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x7fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff | unlocked | 2047
 07ff0000-07ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x7800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-077fffff | unlocked | 1920
 07800000-07ffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0001ffff |   locked | 2
 00020000-07ffffff | unlocked | 2046
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_b0
Copied 65536 bytes from address 0x00000000 in flash to spi_b0
root@ast2700-a1:~# dd if=spi_test of=spi_t0 bs=65536 count=1 2>/dev/null && sha256sum spi_t0 spi_b0
30fd4433014057792b7d86c0d459c845e1bda5a2b7810dd3b0062e76cd640532  spi_t0
30fd4433014057792b7d86c0d459c845e1bda5a2b7810dd3b0062e76cd640532  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-07ffffff | unlocked | 2047
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2 spi_b0 spi_t0

 drivers/mtd/spi-nor/gigadevice.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 7a775bb2f35a..488a1682d135 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -121,6 +121,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x60, 0x1c), /* gd55lb02gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		.id = SNOR_ID(0xc8, 0x63, 0x1b), /* gd55lf01gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
 	},
 };
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
