Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E3C606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhqDdOn8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbrqI9Kg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RYKQ9ZadvCnDtpG7K9g5ZiQz8X0KTlfHAANiAf8rMYY=; b=mhqDdOn8vteeVx8P+iqI+Rid7F
	D5ZcdPiH3LIgVmSCRAp76he48fNF04QYBDQ2orXiGm18NF95q2eXmRSvkTKRe7/xX+BJCTtmMIx3D
	fBm/UGCZFVrcDtU1Eh5s1kBpMsvMMuVqYRVT12oWdjKpRyFZV1z96/kdfbB+DSw3qiUz0DTUT6sZs
	LlPZqH7ZX3iEr9kd/XhqUv7ekMfyQVeKNLEA47I2D3KoqCNBQZDPG4H0UrdLOzkgNk9yXRPDwK9/Z
	9cQ5YOoxURMeRHLJbOavjSdx/doBD7COEuApJt46k6KYWXSVHSjAGJuKB3p70M6c5g2yCxcIJdfog
	dKkN6BKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft1I-00000009oSd-3DxS;
	Tue, 22 Dec 2026 06:06:44 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft1F-00000009oR9-2c0H
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:06:42 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f743644693so3174385ad.3
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919601; x=1798524401; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jC0ChhUcwsZasDQ0isbE57uhiQevA4DmQdbrFRp5/iI=;
        b=JbrqI9Kg5fizDQC6C3gNe70j75WClPzBP/aOY8gvz0Opqwj8d4N76jua+ZdpeBzJQS
         ScTW7ByJahqaWs0gIAkMF0iBDfYGJBu1LBvsJr6983Il7REVS0z4blkmQbdfl3eQie+E
         tA8t073BDbuH4CUUZqiGoN7pZewoWjOlVtZondxtRHSq8c+V/x82+/YNqltOLsWHeWIK
         ym1Esp/FrV//YzUdVgKl3VliXXJ5lfbaaF4yrx3mQC75pv0FtF4D3E1NehGnVyJEDE8w
         ciGKX+tilbUOUODaeILG0jTjW9/t51glq49is6bEyL0GGguqt38IzswCm82t6HXxWhSP
         1BiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919601; x=1798524401;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC0ChhUcwsZasDQ0isbE57uhiQevA4DmQdbrFRp5/iI=;
        b=m6c1kLbwPvVg/U7Wi8PRL8sCuZEvM4neUCikyuzS7M0XsoTulq3DbhHz0FD2SiwXmL
         RitpF9leQ43vubnh8Rrud6hTTIE69V5d06rDXH3lmzmc1k0ae0sfkqhrb++fLKt6X8qa
         AtTEN36ThFKXAPAi5r/jPnsjvpVPj0rPbYMJtWzj1T6pZlbpUX0/+DfEV6DeDBJ2LV5m
         C63SfMvZ9NNMIpvK1CPyB+Hoo3uaFFyAsshlyTNxfq+CPnf3pybHxDa5ZB/8E925wx4a
         GPGv4T9M490FyuLMrKcJS5ZI9lOyxUel5ltevLCDavcs+qeeg93+iPE1PTvGJ6VGrlA+
         874Q==
X-Forwarded-Encrypted: i=1; AL+hErFkK+tceGqx+1qd1ZbBYQsxgIj5SWd9IAKrQiOreNe4pmx0qh9mF7ItoaL/7x9MnZXGdvt1bbh/5UA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEFj/MQidnxxKbXUmAk6dHqiPUrxF2qFrABz0zoubhpfiMczIIz
	1c4GbDL0xiBUm62+tohRy20CH8ZcEhbs+tULnp0DkzBVZEMK9en4UeS4
X-Gm-Gg: AZFdTZfLD7O8VU11OKW6mjiU5SvXa2XFrpj95nj1mqhdcF76U+FJbogaG7SxFaAufmW
	Pwh9vVca5F7CEf2LLdfC1Rj6UkoLzIAiqffZ3cASnj1yvDmJ3+ppMdBuDqN4JUWOg8RJ5VbR2l5
	CKLWaa1gf0myCG95ciVDzEOyQDE6rdDHs/GcYIHMnCR+mwSSd9nZ1lN1azb+Clq2gyrHn00mRmV
	6dnIqej0MOi0rypN7MovVz8CP3C3mPl3SN/c2H2pDqag2icAU2u/1f1slIkoJxQwI44lRjUVUQM
	QvBj03xGpOTzGo48uZUP4skcsVKRCrzq9mLa5JrJEJLsvCMXMUow0dboTdBLqTqbZAk27+zpngk
	eKR/lOb1re3jnuHyYmrl21bmK0WT01A+xdFnsc2UrsH71sTqACrp7q2NYHSqXpVzNxS0I6WKjlj
	rLYTAy3FCd3gVtB601AoJHEJY+irzF+GSIOHCvZxvbWL+6hSCfIwVrwQwCxh89cvap9KrJoRx14
	x09Qo+HIJlsW4L27vPep0/8w0zkA6toUUZL6ochU5siYzANi0EWyHK+/Bl+Tq+nEyOLhV2t5lbd
	/2PLDGFTBvm6SJS9VO3PLGyXAQewBi64llGLGI1li3okmZcQoxKRy4Q=
X-Received: by 2002:a17:902:fc85:b0:2f7:13f8:9017 with SMTP id d9443c01a7336-2f772373accmr10087775ad.56.1797919600557;
        Mon, 21 Dec 2026 22:06:40 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm56491145ad.46.2026.12.21.22.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:06:40 -0800 (PST)
Date: Tue, 22 Dec 2026 14:06:34 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 8/9] mtd: spi-nor: gigadevice: Add support for gd55lb02gf
Message-ID: <ayoTakaDJhUwejl8@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220641_673020_B3811B82 
X-CRM114-Status: GOOD (  10.45  )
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

Add flash_info entry for GigaDevice GD55LB02GF (256 MiB, 1.8V) to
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

This flash (GD55LB02GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(1.8V, re-tested with v3 read_sr2 (0x35) and CMP).

Test log:

root@ast2700-a1:~# uname -a
Linux ast2700-a1 7.4.0-rc2-dirty-891c4f238fdd-gfe2d84ea2404 #1 SMP PREEMPT_DYNAMIC Thu Dec 10 16:57:46 CST 2026 aarch64 GNU/Linux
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
2097152 bytes (2.0MB) copied, 0.034938 seconds, 57.2MB/s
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
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_read
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 268435456 (256M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0

root@ast2700-a1:~# alias show_sectors='grep -A6 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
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
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_read
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_test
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
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_read
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035113 seconds, 57.0MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_read
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_read2
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_test
3194de12470b547bd7d0414f0002821ec56d006664d8f410a7ae6aa4ea32109e  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff |   locked | 4096
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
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
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0001ffff |   locked | 2
 00020000-0fffffff | unlocked | 4094
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_b0
Copied 65536 bytes from address 0x00000000 in flash to spi_b0
root@ast2700-a1:~# dd if=spi_test of=spi_t0 bs=65536 count=1 2>/dev/null && sha256sum spi_t0 spi_b0
d99ab6d74fb692651a8cf6e88cb1c1e4139fdb86bf8dd96c727d3d6da6fdf25e  spi_t0
d99ab6d74fb692651a8cf6e88cb1c1e4139fdb86bf8dd96c727d3d6da6fdf25e  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-0fffffff | unlocked | 4095
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 4095
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffeffff |   locked | 4095
 0fff0000-0fffffff | unlocked | 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_cmp0
Copied 65536 bytes from address 0x00000000 in flash to spi_cmp0
root@ast2700-a1:~# sha256sum spi_t0 spi_cmp0
d99ab6d74fb692651a8cf6e88cb1c1e4139fdb86bf8dd96c727d3d6da6fdf25e  spi_t0
d99ab6d74fb692651a8cf6e88cb1c1e4139fdb86bf8dd96c727d3d6da6fdf25e  spi_cmp0
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_after_swp
Copied 2097152 bytes from address 0x00000000 in flash to spi_after_swp
root@ast2700-a1:~# sha256sum spi_test spi_after_swp
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_test
38a6c44ff56621c9a667e16e39dabd6782be15a909c1837e075adf27a8748079  spi_after_swp
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x10000000
Lock status: unlocked
Return code: 0

 drivers/mtd/spi-nor/gigadevice.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 133447b2c483..8060dea656a2 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -138,6 +138,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x60, 0x1b), /* gd55lb01gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x60, 0x1c), /* gd55lb02gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
 	},
 };
 
@@ -146,6 +150,7 @@ static const struct spi_nor_fixup gigadevice_fixups[] = {
 	  .fixup_flags = SPI_NOR_4B_OPCODES },
 	{ .id = SNOR_ID(0xc8, 0x60, 0x1a), .fixups = &gigadevice_read_sr2_fixups },
 	{ .id = SNOR_ID(0xc8, 0x60, 0x1b), .fixups = &gigadevice_read_sr2_fixups },
+	{ .id = SNOR_ID(0xc8, 0x60, 0x1c), .fixups = &gigadevice_read_sr2_fixups },
 };
 
 const struct spi_nor_manufacturer spi_nor_gigadevice = {
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
