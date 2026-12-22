Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F6A606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQ6r/AtA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oB6sa4d1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3IFMwy7F379HGXhHY55Bd6khLUvNSIhc2sMYpWhwEMA=; b=eQ6r/AtAvEDaaiOK+ipnTnhV78
	1NtDJ5vIYfhxOL2Pv6TM92LOU1GTKnM5jxEVRcFbpzDrH1UZ9NiCe680MT15FlDY+6um/bwpkNx0Z
	1mKm9qPhIkJySsV+QwoS7MswdcQGHIVVPSD5UZGFiLcHX1U5iJpoQUHukHdf+R2b8ob8hG/UbmSl+
	Cyz9b4AHFI3FgDRhsBeti0HrQpd8X5cLYnogybNqPdvaMG0H511F5yWpUdmftbeH4vGHJFqkTIJXN
	2TQlSRcePvY29iAb0Z4wuhFM1YGaFQ6tXdSXfIk1vHWgH/eMTMsFOkZsKKnn1sCNCSE0Lh8/Ti+ew
	mJ8vjYug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0G-00000009nwb-2yzV;
	Tue, 22 Dec 2026 06:05:40 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0E-00000009nuh-2ush
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:05:40 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so217948b3a.2
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919537; x=1798524337; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IBa9lYXgUWtq68yUOwgxT3Pdbj19iKXNFWwgZ9Eq5FE=;
        b=oB6sa4d1kEQMNfIlZDMvn/qrsQclSjUP0eAMWEi/G8hNv3D07eP8eXE2jMdaSEYEEA
         gf4U8auJWyZUHOFwU1ifCH9sEiXJu5H7xDmOkLnBdGzgh7QAtVng5kLAMBv+mDCRZ0aa
         fwFyaDGp4Iaq6IceuZFVD4MbJ4uHo8uBP8xc/DTl2AvCJgZXRlzwSWtnQ82kSKt5TRmP
         o3SZ+97xOgf4vRfCB4JDhM4gsKAz1rRjr49hbByZCjfUorx/qEY5Rz+NKw3SXuDLx46a
         vOUCKm0uGem2gOBz9Td7UtFfPu+qF4B5T/WwJW9W2SBngukJPbfrfVMBaPB6rrrd/LHS
         xyZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919537; x=1798524337;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBa9lYXgUWtq68yUOwgxT3Pdbj19iKXNFWwgZ9Eq5FE=;
        b=VaiYZOFKOw+Ms/AnfdJbrzU9133SZ+hfYT08x5W5Maf+ACljRpAEQ0jyfVDfHAtv6o
         HZ7UUSRMQ2NomY4u8ES1q3KFXtsxDcCdMvFEm2pDz71a3IgPEMfkRrHeb2TLrUnHzzdg
         q375YvhbIE0TFjbFI3p2FiMQ3vEoUUzmwFc4faFk8h/+yGWSvXOzeBSy3/UckAw34V53
         fyeuhsSfacrrXMwZor6suzEeN2N2KGHSUMl/VRHSW+Y+yD9Def9cngqdoQnP4qAlF74P
         B7Ibm2hivS59thCwy76e15q60Lb/8rxNtqqMco14e8CIEvUo15miutQF8ujt3YPNoVzH
         2N+A==
X-Forwarded-Encrypted: i=1; AL+hErF6Q7JKUUQGSKqDmDfoVl19FeHSM6KNlPuW8X2KxsDRyiSSHnh8z2GVI2a8v5bxZKHABamP2uC74BU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGilLbLSofSDYsfT/oZ/CjfkeTsZD3k9LMn7yMBPtggGdqpOjv/
	RqXfxbYS9LE22oSA3Gaxa7JmjEzpWYKGQTvcsKxpN0Up+ApskvnKthIg
X-Gm-Gg: AZFdTZdvnZugB7GwOCoFffXzLlmhc7NpFo8Pz1cjNL/kWdr0pE3PTe2VB/HsY8J0LKL
	kaQVsbSbEmJguEavY3gSOD68liJwxmRSif/y+IiYmR6vAuOSJmw4PLRYudypv40Xk/cV+7GeRcJ
	ttPEoiFYO73Jf/7Ov+2wxmHIGFKxytior4NHjOviz4SrABq/AdPzVoJiTCtAH+kdsafoE6HxrvO
	66UaZ8RobiikLidx/RhLxNEeRHa4txoqn9fmOzmeolLj3O9fYlp9fPrmRTqXuyNwI9+6bO/lyK2
	kp3HwT47KtpfybCYxqJ7M/BwkNHixJ9WyPkvmC119HuQ7VNFK+3uw9Mj2Y+ETSUYrGKwDkvWkoP
	rFLzzCoCxzq9pkEz/sAAPBrd99dXBb/oKWZzuuCwFW6R6CowLGCb4rqkn1YCWwXKW+xRehFSqxX
	ubkDLcjXqqTN4b/9ncmPnY8/5e4rDiI2vT8ANhnvuNoMeAQFPqtntbjTIY+Y/3czu1dfNzVqsdZ
	l/N2TSyY3PBSHG59j9xXzkRIdet/2ioPl90e5igpUkHpdrf7gOUjijj2k5BuQUD9yloGig+jTOZ
	4aq00Cirhh/B865kj37MRznoJlpReZRyvcmDfY8CgtjvaYnarHNhhps=
X-Received: by 2002:a05:6a00:448a:b0:8f2:4226:2795 with SMTP id d2e1a72fcca58-8f274e22a11mr801768b3a.46.1797919537510;
        Mon, 21 Dec 2026 22:05:37 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm7206269b3a.47.2026.12.21.22.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:05:37 -0800 (PST)
Date: Tue, 22 Dec 2026 14:05:31 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 2/9] mtd: spi-nor: gigadevice: Add support for gd25b512mf
Message-ID: <ayoTKzhR6djy32LG@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220538_746395_89EA7697 
X-CRM114-Status: GOOD (  14.27  )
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

Add flash_info entry for GigaDevice GD25B512MF (64 MiB, 3.3V) to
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

This flash (GD25B512MF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(3.3V, no functional code change since v2).

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/jedec_id
c8401a
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
00000000  53 46 44 50 06 01 02 ff  00 06 01 10 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 00 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 1f  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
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
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
2fc728b7dbdb15daf3e685ca7f42c4894fbaa44cbbf7324910578b683744727a  /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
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
 1S-1S-8S
  opcode	0x84
 1S-8S-8S
  opcode	0x8e
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.1/params
name		(null)
id		c8 40 1a c8 40 1a
size		64.0 MiB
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
 c7 (64.0 MiB)

sector map
 region (in hex)   | erase mask | overlaid
 ------------------+------------+---------
 00000000-03ffffff |     [   3] | no

locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff | unlocked | 1024
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035034 seconds, 57.1MB/s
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
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_read
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 67108864 (64M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
 alias show_sectors='grep -A4 "locked sectors" /sys/kernel/ddebug/spi-nor/spi0.1/params'
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x4000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_read
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff | unlocked | 1024
root@ast2700-a1:~# flash_lock -l /dev/mtd6
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x4000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_read
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035190 seconds, 56.8MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_read
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_read2
07c69f14d30c40008d781bf774c1eb719782fed560d7f0ef98798feef7766a7a  spi_test
1b19f322028383518fcfcafc63fc9f849a858c11c0d396ac47030e7e00bd77ce  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff |   locked | 1024
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x03fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03fdffff | unlocked | 1022
 03fe0000-03ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x03fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03feffff | unlocked | 1023
 03ff0000-03ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x03800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-037fffff | unlocked | 896
 03800000-03ffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0001ffff |   locked | 2
 00020000-03ffffff | unlocked | 1022
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_b0
Copied 65536 bytes from address 0x00000000 in flash to spi_b0
root@ast2700-a1:~# dd if=spi_test of=spi_t0 bs=65536 count=1 2>/dev/null && sha256sum spi_t0 spi_b0
 dd if=spi_test of=spi_t0 bs=65536 count=1 2>/dev/null && shha256sum spi_t0 spi_b0
9fb166615317f19e7c759fb1c56b83b185101175a0b3fb7c11f8454298f4507c  spi_t0
9fb166615317f19e7c759fb1c56b83b185101175a0b3fb7c11f8454298f4507c  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-03ffffff | unlocked | 1023
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff | unlocked | 1024
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2 spi_b0 spi_t0

 drivers/mtd/spi-nor/gigadevice.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 6a2e6ebda148..12116eb08285 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -64,6 +64,18 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x40, 0x19),
 		.name = "gd25q256",
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		/*
+		 * GD25B512MF / GD55B01GF / GD55B02GF / GD55F01GF (3.3V):
+		 * SR1 bits S2-S5 are BP0-BP3 (4-bit BP), and S6 (labeled BP4
+		 * in the datasheet) selects Upper (0) vs Lower (1) protection
+		 * when CMP=0, matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.
+		 * CMP is in SR3 bit 3 (S19), while SR2 bit 6 (S14) is SRP1,
+		 * so SPI_NOR_HAS_CMP must not be set.
+		 */
+		.id = SNOR_ID(0xc8, 0x40, 0x1a), /* gd25b512mf */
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
