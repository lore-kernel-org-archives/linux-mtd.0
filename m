Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6020D606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i3dFjcRB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9TYDiWC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NDwIa/GnIue+6dWoqLcHpFIvOrDnqLyt0n55CKxOWEQ=; b=i3dFjcRB5uZ9xtklWU3c8dVWXh
	FGEWBo3kqNGUkXk2DAvCWVGVO7ifUr3tPvCsY7cEZEUWFf1n/W/sAGlZjw5dUIyLIiWQzD71K8BHk
	52h2Q4pvmQDNaebchMdiwGWg3CDFV+XJO/RLVTECXnawBSNuF10TR0mSwbXaOCQVj4YSyXxi8sR1C
	0wWucsrHCpNVJHD8cpMCxpq1PgQTcU7VxTHAWMmXvIOLmpIPX+O8SyFhBB+LNGKYPhQjwAauK/XKS
	g9eSvVkKte+tvBfCRl90hhk4NL4Pbu9Z57CNr4zejm/fxNQ0OIS93soh3c1iIk1pxxYnG78zM+xbC
	CCVfixXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDEk-0000000BH3E-06n4;
	Wed, 09 Dec 2026 08:41:18 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDu-0000000BGkn-3hLB
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:40:51 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce17a3fffaeso34362a12.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805626; x=1797410426; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sZOW2Bowao/AG66CNGAqXYGITKn+DnJixr9CPnXxVag=;
        b=X9TYDiWCjP9V7fMjKhSH33HBrY9skM4dj9Epr0IqiZA7IJ6/9SUkaz7/A50xQt1esE
         r/YJFLAkFhELLUfpq8MVSWU8kLpfI61WCeIF/RaAgUKZYjpRX3Ege2AEKDxrmQZPZwVn
         +0MaLtD8KuqwXuTno/NuvreM3MMF10yBcsD8cu9Ry/wZG5vBAGcABLfh39OsLdD6BVGd
         nY4Tp2+IswIliiEtC6nMTAbbm/mPyY8VXop1DIMOwmLbRJCTMtRHj+j7K1Zq8TKOvFwr
         qTtoD55gd/ODVX1P+whTnVjDGJ+sOL7rz9KZSu71vu7ozbpuoVYQvcAcDdA6nkobDRDF
         FtJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805626; x=1797410426;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZOW2Bowao/AG66CNGAqXYGITKn+DnJixr9CPnXxVag=;
        b=VwFaY88DZJqh1deT2aZfoho7C+t21iX24QE+Ejr3OodjWCYU6FOWihbfFCrUX4HO5M
         19VvaRkbUbRECc6vyexbRNG4p+QyDeDEpFS9JazAQxTGG2nx2yyTF0SRdr31I1GIBWf1
         /+C3aV85SZuWY0CUksvFewI/S6bOg7HobDXzGtjoyoDlZhia5JmUo2mhNqkdJv2anrd2
         lFHfshhqOMKry6y0Hc8YuLO6V+6x3UYX3kl2ral1xS/roc+ojwGWJou1KxYVgqgkc8a8
         24oN+sPGalGmFPLzHZqj3SBboDQBJ/N7DRb2vE3eXUew6l7foTLxHDPd2n+qUFgHD+ik
         PSBg==
X-Forwarded-Encrypted: i=1; AL+hErG4zzJLPYPhEqwAeVjEzxUXkitlz0+YMbFPjZ0OZwDCVdkmRNpihDqiPl1LobH+YM5K/OqRyRIsr1U=@lists.infradead.org
X-Gm-Message-State: APuU4Z+wPiKRu9eeSV505uhFmN8bbQjKk7QXcrmWJHNe7s/Dy0LnbKzr
	/9huny65vYkURn2A1l0nSQEE6mzfveNmgGRnHibWe4WIzy0oQLi1V0sk
X-Gm-Gg: AZFdTZfQv6feKlYCOYL2aKgrJI9XzjGtsdJ1sxJrfV0xNPDRyH0GS5d0IhdQazJ5RAh
	qNQaEry/F+NeAsbzCaUGFSuW83EthFBthvCsE3E5mF+z05zVhT/JhCmEwneqn6ONC1ZiNwB9atw
	wrEevKkoLOenOYAYmDpEZIu+csTMw0N79+0hDUOoH0vCRJRXb0A8talB1eJBL/+wSy/gnMr8sPy
	Kvom2N/Nv9Y4LoqEPOsogx+OPRtT7qtWgpIwDhH9RHOPuyL5DvhqEuRon5EvPhZ13qRbCloBB1q
	xLzUaJtXjh3VMtaPPvM9AdileSvIrEYRlCciYgA+haYuohHcv9fQdAQBwLE7SoBGgdbbHWgUZ1u
	cqOVyl3pnSEiKiqvjtNcHkZzoRpPn5IOpsah+MPH+tvMr1iD3Zy2oM39Rszq6lbUXQgNYoMaK31
	BkfP16ulunvxFnOxX+X6fUQxu75PRDRnUAyu/jFbswf3yXXx9mNbdLTwqszWZB2eRpLFA22Z9wH
	UPecNtpMbtudTQqnA5h7D3Spu6G9AgAe0PnhYqVYlaZ+03alWQaSj88zKPGIBvYhSRaY+hrGMHA
	nXiQOsIdK+D7pK3nFrdU8SGgrKsuKGlQ
X-Received: by 2002:a05:6a20:94cf:b0:402:839c:5270 with SMTP id adf61e73a8af0-41c5c7b6908mr2321596637.72.1796805625991;
        Wed, 09 Dec 2026 00:40:25 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17471dd11sm990498a12.17.2026.12.09.00.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:25 -0800 (PST)
Date: Wed, 9 Dec 2026 16:40:21 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 8/9] mtd: spi-nor: gigadevice: Add support for gd55lb02gf
Message-ID: <axkT9SkrkmO5PeQr@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_004032_198998_C7455246 
X-CRM114-Status: GOOD (  15.10  )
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

Add a flash_info entry for the GigaDevice GD55LB02GF (256 MiB, 1.8V)
SPI NOR flash to enable software write protection while relying on SFDP
for the remaining flash parameters.

On this part, SR1 has 5 block protect bits (BP0-BP4 at S2-S6) and no TB
bit; Top/Bottom selection is handled via the CMP bit in SR2 (S14) and
the BP encoding table. Therefore SPI_NOR_HAS_TB and SPI_NOR_TB_SR_BIT6
are not set, and only SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP is declared to
cover BP0-BP3 (S2-S5) while leaving S6/BP4 untouched.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55LB02GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/jedec_id
c8601c
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 7f  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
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
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
8cad1f887c45925f160e70013e605c0467cef85ae2f923627b928b9f79c607b0  /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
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
id		c8 60 1c c8 60 1c
size		256 MiB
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
2097152 bytes (2.0MB) copied, 0.035078 seconds, 57.0MB/s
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
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_read
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 268435456 (256M)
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
Len: 0x10000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_read
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# flash_lock -l /dev/mtd6
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x10000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_read
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035050 seconds, 57.1MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_read
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_read2
b8c8c76478f57c804452c56cec27a57d4ea7e938198b44d08fc477e7e11e25ba  spi_test
db51450d7e227834660ac61a68bf9eb4e2b88f25e0572873ae58cb930ae2ec6a  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff |   locked | 4096
root@ast2700-a1:~# flash_lock -u /dev/mtd6
flash_lock: error!: could not unlock device: /dev/mtd6

            error 5 (Input/output error)
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x0ffe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffdffff | unlocked | 4094
 0ffe0000-0fffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x0ffe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffeffff | unlocked | 4095
 0fff0000-0fffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x0f800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0f7fffff | unlocked | 3968
 0f800000-0fffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 16221b5a6199..53c46fad54a5 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -53,6 +53,9 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	}, {
 		.id = SNOR_ID(0xc8, 0x60, 0x1b), /* gd55lb01gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x60, 0x1c), /* gd55lb02gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
 	}, {
 		.id = SNOR_ID(0xc8, 0x40, 0x16),
 		.name = "gd25q32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
