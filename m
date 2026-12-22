Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCBE606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tC4FlFYv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkNIcSAm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xuqreTZolzcD6KLdTF4tQtdTUCGiFMmIgyxuVv/9sxo=; b=tC4FlFYv1c6CSgoJiMCkGN+Tjs
	FA3QblCrgPdV9ueJ8XC1a9Pk+ieWMwi25FvH4Q0S+rHcxxGKZjz3+axtIlEy0eyf2uttMLT8wI5Ox
	+vf37COgvfJPFxqpS+jlGxsR9ljknkoClreN0jDY9CfcRd7d6PgKbSUlPT47vFbanZUZvpeudosS/
	MiK2JTrn5YpAGsF6L19nRZaaQClcuKTsT4dejIM7lrhJnqRNmaMEvrG785uoPpJ9dVnd+AvMVNZID
	+EuTTR0aMussfgxr5orlmjO2t9hTVVZXcjI0qMobzL9VQ/ducxPnpxEW2HSOoXws7NBkgBX8zB2YZ
	C3GW3CkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft1Q-00000009oVj-3jlN;
	Tue, 22 Dec 2026 06:06:52 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft1O-00000009oUx-1rRm
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:06:51 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f7763c26e0so890635ad.0
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919610; x=1798524410; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E7eGK4bMABAhHtVQ6PJ+saSIh6xRZssyFUvxLnTci2M=;
        b=CkNIcSAmydvxxv8IKE0MUHE1W6jLL/B2Y0iN1uFwPC/B7Q4XpQzIHh/j2nZZu/eNVD
         f+u1TCBI+IkxlXJvAdUxBlOxYZZmPHzT3vSd7l7Ax6K2A8RzLpr4DSwCgHDd3igTgEV3
         Gtzqqy2AcfzRhGVQFr81E+pnXMMEdpb9DVVhfp49reZ6avtMxOXK8hXeUzc9JbUkQs80
         LCapXo82a2qzxNsG4v76ei74BnESIO/wTaOIxL+MxNymsc4N8K0CTFmFojG7Ue1EuOMu
         8DFo1EVnAJ5PCDilYAijY2JN1ad2uGzqRbRRYeJLvSGrylendl27nkmHf0s+kDOACRmD
         ezqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919610; x=1798524410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7eGK4bMABAhHtVQ6PJ+saSIh6xRZssyFUvxLnTci2M=;
        b=yI5D9znWIEU3t8Rnn2IAVWhZ9avczOdEzkVJWDfeS01Fo1dR8/9JXXQ0j7PeAzkPpr
         AZO7995lvoRc3KsaDaCobXorVZH4tDCGne4hPf7DDWPOuDB6Q0si0FVti7w1Qhuw29BI
         UEP9ORZW2zXk/0GdaPPd9SzYC7sfWXXWqxtw2cMdhZoQBrF/WUji8xls0/pEGKURGcSy
         4lKKUKStb2MXFsXZPnyM8uIgrBQj/0zAakTlEFuUZYwOq0G1C42KzB1IKimbOdSfoEW8
         SRGJvTcVBzSJ6nl2w8rsM2yKWkldykNfK5hY1po9Il0pPVG7+qkMQfE2JEVHvlvFUa2c
         Qi0w==
X-Forwarded-Encrypted: i=1; AL+hErEIQel59u3G8MytBJYmyDn+WJyEtcL9Ptg69dEJ8BGiVOcol0FI65tTp4XqOeLmCDC/n+RkOAAHaqg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGCLvdODbirYqzd9JqyhvZJ+ZmQRROeBL9X24CoyMDdPYz1NxH4
	Hlz4U6nLtO9kMfQxaJiqMwwdcSBF7GavCR1R964gPKgkKThRHIxze7RM
X-Gm-Gg: AZFdTZcGDYY1mK6DYKUbpCyFCYTCLEr5pX+SNkzCbU51jT4dh3r0Rk1dOXW4zsh/IZf
	E4ypGliMJGDXSm60l8OE/tl4qX/xyWCJwWX3gGYAAfKU9FJjJujdprx+jzfUKl0E33+zSfkQjvz
	WcO+KwyVoet6+Sg5AblV46s5jPsDuOwnRYxOE6QJMGNNOTjhPaHv528gvKNzQ7oYj32KZ1+TSAv
	cqP/6kIZiyI6DDFyF/8dODn+qAuTCN9bD5pUdYFy2JDxKBHB5StdHn2hpC82sE/vrJH+3QLB7H1
	NJVHWziucSJy5zOgqhb2w8zJYy3niME7rAHaek97miQ7Ki1sMcpAFsjvy8pWGriFdUlTCPivBFR
	oby1V+u/gnVfAQ/MyF4R4SZTvOPpD/OQ8LDW8pfv7tov3qZ3GTUo6cBrmZjlP5myxE14MyTnmC8
	d6jYrMUjknsLWKLR6r3xexR5MF7s3ThH8hP7jli03puZ2uPRGcSa83Xe8hWGT9EQqVp3+qXB8c1
	y8QUSeJNfYcykuUqrK7/dJeQRylYGJrb46rWX5bCslzSPvItDe+dNeYDKHCtxyJLz/oiEkDLILa
	A8v1hAgE65L2FJBbkrAgXHFKTPEOb7v6Viqw1LK3QFJEGT/Exaz6ovU=
X-Received: by 2002:a17:903:3787:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f772385b1dmr10629265ad.60.1797919609230;
        Mon, 21 Dec 2026 22:06:49 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm60056265ad.69.2026.12.21.22.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:06:48 -0800 (PST)
Date: Tue, 22 Dec 2026 14:06:43 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 9/9] mtd: spi-nor: gigadevice: Add support for gd55lf01gf
Message-ID: <ayoTcyR0b4hmUXIF@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220650_497123_A39D232C 
X-CRM114-Status: GOOD (  10.99  )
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

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection, and SR2 bit 6
(S14) holds CMP, matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 |
SPI_NOR_HAS_CMP. Register gigadevice_read_sr2_fixups to restore
SPINOR_OP_RDCR (35h) for SR2 reads after BFPT QER=001b parsing.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55LF01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(1.8V, re-tested with v3 read_sr2 (0x35) and CMP).

Test log:

root@ast2700-a1:~# uname -a
Linux ast2700-a1 7.4.0-rc2-dirty-891c4f238fdd-gfe2d84ea2404 #1 SMP PREEMPT_DYNAMIC Thu Dec 10 16:57:46 CST 2026 aarch64 GNU/Linux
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
flags		HAS_SR_TB | 4B_OPCODES | HAS_4BAIT | HAS_LOCK | HAS_SR_TB_BIT6 | HAS_4BIT_BP | SOFT_RESET | HAS_SR2_CMP_BIT6

opcodes
 read		0x6c
  dummy cycles	8
 erase		0xdc
 program	0x34
 SR1 read	0x05
 SR2 read	0x35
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
2097152 bytes (2.0MB) copied, 0.034878 seconds, 57.3MB/s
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
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_read
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 134217728 (128M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0

root@ast2700-a1:~# alias show_sectors='grep -A6 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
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
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_read
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_test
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
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_read
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034831 seconds, 57.4MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_read
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_read2
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_test
11b21a76756031ecd56c570085d3b7e9e8766a9ebe07ac4fdb0973d5b435f899  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x07fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07fdffff | unlocked | 2046
 07fe0000-07ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x07fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff | unlocked | 2047
 07ff0000-07ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x07800000 128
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
b0ffc78900896873601123df487bc6b75e4c34284987af8c2e98099466c6315b  spi_t0
b0ffc78900896873601123df487bc6b75e4c34284987af8c2e98099466c6315b  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-07ffffff | unlocked | 2047
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 2047
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff |   locked | 2047
 07ff0000-07ffffff | unlocked | 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_cmp0
Copied 65536 bytes from address 0x00000000 in flash to spi_cmp0
root@ast2700-a1:~# sha256sum spi_t0 spi_cmp0
b0ffc78900896873601123df487bc6b75e4c34284987af8c2e98099466c6315b  spi_t0
b0ffc78900896873601123df487bc6b75e4c34284987af8c2e98099466c6315b  spi_cmp0
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_after_swp
Copied 2097152 bytes from address 0x00000000 in flash to spi_after_swp
root@ast2700-a1:~# sha256sum spi_test spi_after_swp
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_test
bb74a8b1848d0687b712d8215249bc03c8a024a56d410c19dec1b52312876e89  spi_after_swp
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x8000000
Lock status: unlocked
Return code: 0

 drivers/mtd/spi-nor/gigadevice.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 8060dea656a2..d94b3a248bca 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -142,6 +142,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x60, 0x1c), /* gd55lb02gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x63, 0x1b), /* gd55lf01gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
 	},
 };
 
@@ -151,6 +155,7 @@ static const struct spi_nor_fixup gigadevice_fixups[] = {
 	{ .id = SNOR_ID(0xc8, 0x60, 0x1a), .fixups = &gigadevice_read_sr2_fixups },
 	{ .id = SNOR_ID(0xc8, 0x60, 0x1b), .fixups = &gigadevice_read_sr2_fixups },
 	{ .id = SNOR_ID(0xc8, 0x60, 0x1c), .fixups = &gigadevice_read_sr2_fixups },
+	{ .id = SNOR_ID(0xc8, 0x63, 0x1b), .fixups = &gigadevice_read_sr2_fixups },
 };
 
 const struct spi_nor_manufacturer spi_nor_gigadevice = {
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
