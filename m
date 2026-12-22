Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6081606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkVITQ0k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOgGu3dP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PXH4K3XgLEHO/pDfys7KZVSzW8YY0Y0IYk5IClNXnhQ=; b=nkVITQ0kKtRs6KqPTOSHCMerRd
	otVzeSmkKN+zC06YEfM7FRHxlfYauBrDkaKTT3eWQcxPvUbT1+pgv23gaPtQpuJGAS3HMH6LQES+G
	XlgWftQEGyWzpbRpVw+MyCZDjrC50syWQjmJewIJiJuHtNYGHAAWDI97EqPEfAH/P70aS4tKy9Bs8
	EB6add1XVBDEwLoJtvxSkYELw/0FO7H/8L4Y3TRJXtfM2Y3J4nSWh6CMjabnEqhtygwymnuKhMPs+
	GmrQV9yZABIZuFUJO/RuTDti8x28aqnHANHvtMXF47BBw1AHIzcDR41EolXScMRCKIRKQcRpjqB/R
	FxPE/f7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft19-00000009oO9-2UvC;
	Tue, 22 Dec 2026 06:06:35 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft17-00000009oN3-0Euq
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:06:34 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f23e273f34so220692b3a.1
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919592; x=1798524392; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JKlW9wAPuxkvZ/ztAWFEIoSMUzf6FzJgXua+jOa4UkY=;
        b=uOgGu3dP7j57u7y1P5F0EO85ggXdssgUrSMcfSHBqfA+3busKqWgJOjI06yo9wsPLU
         c3Wp15JWatDtuz+VhTsGNpspgpkwulkCxZpWYthLEPE1mqSv4shBhho5ypcP7fHRlHf9
         UHT9AX8NSRGgaIP63rJsnH/f6UN1hKm22xSeCkUMYzcotkiWCigaT5ZJXviaUBt+Ums2
         UpmF4x+y/fqt0Hx9vAH7RfwwS0g1QsMK5xEiBfjD7mRLAncsU1ynMekzMhXzE+pTgf5v
         ATJCjKIVLEP7ut1wt/IM2shcu4IelhvCB3G63Q3BJeLFmteV7rW+qYEhpFYDZmtTU16q
         BvgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919592; x=1798524392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKlW9wAPuxkvZ/ztAWFEIoSMUzf6FzJgXua+jOa4UkY=;
        b=bX4a8jAizvLB6Pn2mik0a/XfgwXqYxLXdkMVlU+vKR4ryAHnpNYvFujKgdz10epHYj
         vBTNUAjjovdh8dn2Urb21aUAAnan4znFDv79h2lg6TyzUNyZMFesx9FlX3KCZD3XUAgl
         8LyrknhnkC5ryxHlKLmNVFv6OcWsElowdNxhoZPuRex53opxcCySicbkqYJpVrvrckHI
         8J1bJQM5mqfL647Qed5U8cytBsDNtwWBT7TDABZgbHbk85E66pyV6DcOo6PgMZIG3lP5
         p3WZ6fTT20MFyJUCxV1p50n4Ww/oTvsXiZUap4cI7K93wGHw+/YfBoPGuyi8BCpTLWD+
         I5iA==
X-Forwarded-Encrypted: i=1; AL+hErHPqnI1HjsAOSjtRJZwXZxInFZTE54/SNl9UkoaCUJ3breGMkvQEOU59CPQQ6Avk1rylsWGyDYGYC0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGr1SKS8Rl09o72/GX2NtGxSZtZ6maY7RQRKdA9EnAZH1zzdTih
	HWKwUvTox9rsvswPzylmvSPsxYvCQRJD/W3X0kTjOwb4vcfcsQEOcuJS
X-Gm-Gg: AZFdTZfJeoBkGI2AlUEIzGAWRNnvXR3xQuvkZ6TDHlURyACn4W+nrnRwuXJHWawyWr0
	FY2Le+UHjY5DmiB2UDyDS5qIpujFIbb3Wud5icl2ieuJaV5yfwvLn6B+NrFTTFLOOPSPlLCP3pe
	Rw2aHuK482H/eDB+KxA9Z1o3v5xEZ0BB1ZK+/XjPg35jw8POJsn3s+J4m4at56Q2r7a+DE7UWjN
	bMjYx1LfOr9ijLB5priZSdjYWUXmaVtawWOfbyKjJmVw+PgXuR4HseZdJLcCp/GN717nnKxuwKU
	JKAYOkEVPgjOv3/A/QUZmqd92s2T6qAL/IPt0M24loP4itT5vQDkj+M/5PfqV8UJLM8HqmL21Xk
	4kPfVGgLTfoghwQh0OA5CvFeirp6rx2tl+QTwxzYWNyagwL8PjZU0P4FYB92N+rBCTGTMwpce5T
	3W99nmKcWsbvz+LbX2U+VVpBhBUQ5uwIQGor8Wi5KgSI/H6rU5EohVkLqVVcik8HXzf6ACOGImz
	62ZZ/kgDBoEZ5k4+QzPSDrPDSC7cUlSmdr0ISvnABcG7S+NgTOPKLf2shDDtc8TW/jm8kNGsPNt
	a17yZknHdqg/KK4lbMLS3K5rdnirjxDtDGSP8uxB163xlcwIisbV4WXR8QpEYkMohCyYwDMwOkK
	3
X-Received: by 2002:a17:90b:2781:b0:3b9:9380:7b5f with SMTP id 98e67ed59e1d1-3bbbb48b384mr991801a91.16.1797919591717;
        Mon, 21 Dec 2026 22:06:31 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08ddd5esm15385686a91.13.2026.12.21.22.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:06:31 -0800 (PST)
Date: Tue, 22 Dec 2026 14:06:25 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 7/9] mtd: spi-nor: gigadevice: Add support for gd55lb01gf
Message-ID: <ayoTYcL0vnt2G9Vi@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220633_110614_80264DFF 
X-CRM114-Status: GOOD (  12.44  )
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

Add flash_info entry for GigaDevice GD55LB01GF (128 MiB, 1.8V) to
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

This flash (GD55LB01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(1.8V, re-tested with v3 read_sr2 (0x35) and CMP).

Test log:

root@ast2700-a1:~# uname -a
Linux ast2700-a1 7.4.0-rc2-dirty-891c4f238fdd-gfe2d84ea2404 #1 SMP PREEMPT_DYNAMIC Thu Dec 10 16:57:46 CST 2026 aarch64 GNU/Linux
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
c8601b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 3f  44 eb 08 6b 08 3b 42 bb  |. .....?D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d4 39 a5 fe  82 d8 14 58 ec 62 16 33  |.....9.....X.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 14 00 08 50 00 01  |zuzu...\)....P..|
00000070  00 00 00 00 00 00 90 00  00 00 00 00 ff ff ff ff  |................|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 20 50 16 9d f9 77 64  8f db ff ff ff ff ff ff  |. P...wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff 0e 0f fe 21 5c dc ff                           |....!\..|
000000c8
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
efb1f201a7c3e24390e177446b89c94106201c11cca24fe27472635053f695d9  /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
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
id		c8 60 1b c8 60 1b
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
2097152 bytes (2.0MB) copied, 0.034642 seconds, 57.7MB/s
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
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_read
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd0
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 134217728 (128M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0

root@ast2700-a1:~# alias show_sectors='grep -A6 "locked sectors" /sys/kernel/debug/spi-nor/spi0.0/params'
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
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_read
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_test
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
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_read
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034782 seconds, 57.5MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read2
Copied 2097152 bytes from address 0x05800000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_read
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_read2
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_test
32d9575b08dcf26030fc302337205a18560210aac2e28fb13e9f1bc51ccabff6  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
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
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0001ffff |   locked | 2
 00020000-07ffffff | unlocked | 2046
root@ast2700-a1:~# flash_lock -u /dev/mtd0 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-07ffffff | unlocked | 2047
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0 2047
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff |   locked | 2047
 07ff0000-07ffffff | unlocked | 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 65536
Erased 65536 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 65536 spi_cmp0
Copied 65536 bytes from address 0x05800000 in flash to spi_cmp0
root@ast2700-a1:~# dd if=spi_test of=spi_t0 bs=65536 count=1 2>/dev/null && sha256sum spi_t0 spi_cmp0
ac2358bd9f09660f69b2de9c7725c91eabb8b3b3111b044f8183a47c9e2c13d4  spi_t0
ac2358bd9f09660f69b2de9c7725c91eabb8b3b3111b044f8183a47c9e2c13d4  spi_cmp0
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_after_swp
Copied 2097152 bytes from address 0x05800000 in flash to spi_after_swp
root@ast2700-a1:~# sha256sum spi_test spi_after_swp
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_test
065d9b3c536729f309e782c1302399818333e141c2ffec248f8e053d0d979a93  spi_after_swp
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x8000000
Lock status: unlocked
Return code: 0

 drivers/mtd/spi-nor/gigadevice.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index d71f57cbf53b..133447b2c483 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -134,6 +134,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x60, 0x1a), /* gd25lb512mf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x60, 0x1b), /* gd55lb01gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
 	},
 };
 
@@ -141,6 +145,7 @@ static const struct spi_nor_fixup gigadevice_fixups[] = {
 	{ .id = SNOR_ID(0xc8, 0x40, 0x19), .fixups = &gd25q256_fixups,
 	  .fixup_flags = SPI_NOR_4B_OPCODES },
 	{ .id = SNOR_ID(0xc8, 0x60, 0x1a), .fixups = &gigadevice_read_sr2_fixups },
+	{ .id = SNOR_ID(0xc8, 0x60, 0x1b), .fixups = &gigadevice_read_sr2_fixups },
 };
 
 const struct spi_nor_manufacturer spi_nor_gigadevice = {
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
