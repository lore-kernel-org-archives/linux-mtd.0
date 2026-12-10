Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C64606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bthTJWhZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izdXZINK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EvqXZsZwVqMejZvVMRmZEkV70EHGIO9HU8tWzUKuxbo=; b=bthTJWhZDnRG/B/uCC3j04AZuw
	2FUUzNGzzUstBJtv2GoURnuIa3BJ/piURSNwZwtG+VJV80aNqf7i/8ihdxJBk3phqxYc57g4x88aa
	Fg9du1Mh2Oaq9bUgwHOzZo4cXmRWFz+dAM7KzmkB1v2iHcKNwFPzLnP2qKGIreSqiCoKc/hKbh8Vc
	zPNKSdfdl9dvNygYGh43+EgoWSruEFB0csK2DdU/s/kS81n0xoNvChIVpTsVMUJqKCFG46hDt5YeK
	wKYu6UuBrhM46gq59oN3eS3GvX/a4gfBtTkUmPwXYdhXOWlFXDNpmZ2yuraRQXIf2DmcNmxsx3u1i
	Nxb+IEsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ1I-0000000E58m-2WGS;
	Thu, 10 Dec 2026 07:56:52 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ1F-0000000E57d-22OI
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:56:50 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce175672d40so685012a12.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889408; x=1797494208; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lfHRo4vhTWUcUhEF1KmMbRIXOqNQmOIqehYT8nTlbAA=;
        b=izdXZINKU5ZA6MuAEaavJIiUjetfJZv5oIlsgwrXI34BDXHhLcXYITYAgxueOUMJuq
         2OlaZsW0wJELnNO4pkrUR9uIHH4BFEerocTITyxY8R1nZC7ZfwiBM/N9vtG6wVQeUNkr
         Y1/E/m4+Kkx1GjFMfvJFpAT4zvqfe0ArGaEOFjAqH7tWn6NFba9OrUzslaN6iqPSgLcA
         bq3A6rHnVX7sJQ4MIweXERlyALAG0cyEo7QwqcYMaxe9PCBVncXPThIQSy0P/ZSVXgkc
         RxVq4Ns8ufarabMK1v3Y9qJtySCtUrwvUAhrb3DFPTfDyivI3YpjuSMyxZA8kkN3k+pW
         PMLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889408; x=1797494208;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfHRo4vhTWUcUhEF1KmMbRIXOqNQmOIqehYT8nTlbAA=;
        b=ss2koqjai1dkM6LD2It20/CU2VUb/bnnyXoxOZbmUrbSV6Ym+X5L7YrF8UT8wl491F
         ycoHVx1pKs0vQPScW7t3zJJbVZFhgfP1/bVurs5AoqXqge42in5GmPd8pYQlONYMRFUT
         2X8bnyKrIDFQ8RbeuEhqwANpoTePs9vMBsx9lfI98y0J9GFPXi8oRQs3r75pZbE86Dnc
         vq4YJcmIgUGXzA3qCEc9evGkFgvnW6XwQOwwvIDVdXrhuBpId/6q4gtzOXZpBt8un0Kj
         c6YSZ45k0dvTUzIa0WHTBund4Efq174l0EqQIWOWuQORpnQp4Ie8KFT3XhNmSjsOORDh
         J6Og==
X-Forwarded-Encrypted: i=1; AL+hErH3SZIPcnHiKlF0rBPn4iLQ9Nm/Xk+o202rKn46gv2yZOqfCJPqHY5cr9U8j+KjFOKOgy3kJBl0Eig=@lists.infradead.org
X-Gm-Message-State: AB4q+uHDfLPOxf8pLQ5OMgihLGZx8W6u4mwH1yn8pOBMIxO3IIYburxX
	AwkZNHRdfUw9mc+SxOY9i3FDX0p7FbR1CuhfBP+hHls9meV6Et56eKwF
X-Gm-Gg: AZFdTZdfEHfAVEyRqX2OAB/ad0KMUCRcoezpQJ4cMFy1iyv4K+WCa+i4+fd3t5x739z
	3wzM0AgPiwsJIB8t02/TZ3+K1ECznBvgVz2QfhAoeyXdpqLE0UK0joxPPj/Gzlvzv3yulQXF+3N
	krQoGUSpnGRezZH5YOkoXoNW4uABDW1Eh23TEDNOTXnF39MABB0PprEgHo3NaLsqf/zeLFeejic
	GBZ/jjUy/Vs+U2U3kTmvwPRZFzQIYmgydqRQaDEAM+j03UuzOwER2W2Bvx5XuB1YnFpvegr5a79
	kEx8L8hUFvvxSOpU3OQn/gjVMSD2hnTQCW+WekLEZh3tBlItVWb+/vb+zyfPeLv42S841uGdEQa
	iyZqy2p39KnAVJ+bCNUrTRDm2mPjz8y1JWOy3k36KgMiNKteRXCHTEiZ/Sbk26IR1OadPXOEMX7
	Iz4Qms5YlPrq5uGyIVBKgDD4JaxRAPoGkHGPrLgV4YGxpEJ5ipA/GBPzan04EKzkqdkVor5ccq8
	QTvjWsaag1lo5zFQhp1ur3mkxraUY8H/yLh8Ns+gO8XzDMhTqAwQp+zYT4hTZZueAfYvRogRGfE
	AraPhAPsnmTG+YArr++BTlJcdq2MheHZHQ==
X-Received: by 2002:a17:90b:54cb:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b86f3130e5mr5725669a91.34.1796889408357;
        Wed, 09 Dec 2026 23:56:48 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d39914bsm2809454a91.9.2026.12.09.23.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:56:47 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:43 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 8/9] mtd: spi-nor: gigadevice: Add support for gd55lb02gf
Message-ID: <axpbOxtVaormMt+o@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235649_543117_D762739B 
X-CRM114-Status: GOOD (  12.63  )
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

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), and S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection when CMP=0,
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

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
2097152 bytes (2.0MB) copied, 0.035100 seconds, 57.0MB/s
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
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_read
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 268435456 (256M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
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
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_read
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_test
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
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_read
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035003 seconds, 57.1MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_read
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_read2
343247fa41148a9359c44016ca1d4fc5416c2e58b1dc4e536871b2a1b1b08704  spi_test
7bf6584b17c2819f421cdb450b8320cb310352ab345bce1a3172f09d4e674457  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff |   locked | 4096
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0xffe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffdffff | unlocked | 4094
 0ffe0000-0fffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0xffe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffeffff | unlocked | 4095
 0fff0000-0fffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0xf800000 128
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
3c996854f18a227f16007cf1f4b00875ea1c41ec55f07705317d9a47d8e98963  spi_t0
3c996854f18a227f16007cf1f4b00875ea1c41ec55f07705317d9a47d8e98963  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-0fffffff | unlocked | 4095
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2 spi_b0 spi_t0

 drivers/mtd/spi-nor/gigadevice.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index fd1cc7993c61..7a775bb2f35a 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -117,6 +117,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x60, 0x1b), /* gd55lb01gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		.id = SNOR_ID(0xc8, 0x60, 0x1c), /* gd55lb02gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
 	},
 };
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
