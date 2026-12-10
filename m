Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D29606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhTeh7j4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMpdwbxg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=75xYSBPQtOIXrhTp6SXMKLLvx0n8AOxbp6xcBfJ8NfU=; b=mhTeh7j4gsxoEqLF+y8OCH1/q+
	orzIFSrlrCQuB6YlRjdYmb/NFcOpriP0PNm9ZnSVsJ87lbgXbb8A0qfGHz74yUVU3RhtyhBetWBI4
	/Xvsyvt+AJ8DMKsvve8fmBj9D9ytfB2fb7DyKccZrKI9nLugw34nsyreDpW1CfNPjetigfEgQ9QRf
	wACy6b3OIu5NRKrpXOuuw7mYU3xYlg0c0YlLiGa8vouza8D/fB+bUAKsyUFmw3At/xFjSl5iFR6fM
	0hC5EnBqglzo1Z2QJHqkdvj3LPnx/+kDs8f5/09zZt7LkSc7+enOQ+4U1O1nZ7YNnSEmud+xDfVeW
	X47o58og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0S-0000000E4oz-15zy;
	Thu, 10 Dec 2026 07:56:00 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0P-0000000E4o8-1wdJ
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:55:58 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso695731a12.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889357; x=1797494157; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ddCKzel3/MhhobZnHCTAKxdmbUd0+RC1bBlfFyALGLE=;
        b=LMpdwbxg5RFfmiTl//Be6HbR3vzPcmq7SYpzYexXgkv1m+C61UTMIAiu8ais6ZnbXZ
         z5X9DANt2gro6jT3orOWK0NPAJJnn+RyluY7+uNYXtphpKx8YXEyLRWRPZZT1Bd+hXPW
         FoqoIRZA1DeYGtzbTcdBkQVBDYG/tc+X3fEPMccWO9XTnYGsoCUMqbmhBLAhF3mrJEQv
         jisGNQzwyVLWIJ7etY/yLqIwAZ38j1Zh0zzwO03aIa4Z1by3QYy+sHJXNB7XZWtLPtY0
         lf8oiEyeAaG3MDxZxdq6H02ebKOWiX1euJoPK93Npa5qW6dE/4uOtRVwJUNfQWm9/FeG
         VmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889357; x=1797494157;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddCKzel3/MhhobZnHCTAKxdmbUd0+RC1bBlfFyALGLE=;
        b=hOLegBJpc4VOQXyrE23UDhy0oiiNXoEWaLM0oq6Yf9a1RpYaK60uHG5KmnSqqroaCH
         7lSUQgPYWHPkeiwbqPmFIT1dHDwQA5Xg8uxFuKsuIjVplRHwvTTt80MGZNi7vIrZXXgO
         n7qa6Fz9wyt/REcuXlR75fGX1qlcLSUGZyy1Ep56itlzpuNwiAMCb19mcq3uaxRFTxBb
         xaQvIL2u4i9mBkXQoY3UKVGKqPsBe+v+7EuNK9oJ2qeceV5+g1j9dtMtEoo5R04ZJSop
         ABxv9S6uuKY3FbggXx/rpZqg8+PKfvWNoeBiFFiLPlmcosAUchbvsJYvMwnz+h4yIH20
         Yupg==
X-Forwarded-Encrypted: i=1; AL+hErG95SU9grrNfDqehW6UbwZlpcujbAahnyX0YdUL7MdwXY0PFPJ9/EsDXslTtG6heLT1DkQykxmZTPA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHtpDXm7clpx5WpFtguXH2T+fPJbQEskeNG7Sw13zoBP6d6ueoy
	7teXRqowRuEdaVSxBD6zwJw3ixb0uX9H12leJqtHPBnBIsQv6l7c/2qb
X-Gm-Gg: AZFdTZfmIYLlVuS/icf5dqIj1dgHnPHFhPKZyfQDOfv7DSj/lIzlaNk/O12vYYtjVTd
	AahsJGSK2hqgDhYT/qfIWosPtc+8tgoaIMJWTaBNerZ73bCWvpWwCnMZ3Nnp9KVpOAZ7OvicEFy
	ddgVPRFqL8n7bJWCY3buKwF7RLdA2TNSIrUOhJ/Wvw+Kokn9AgF77AxmcTJtdHAgv5T4rMnzakm
	gYwpP09LL6i5rmyr4bbmvFs2BZwcMJzwdXQUCBonk70xXmj4MbPug4UA0ZXs+L8d+QRvoDheRPi
	FmQYfrwOvz3NMWhSpt43ft7ATHJynVqrS2l2oknU/eOmIpRQ5MCFqYvYrtaWLaOI4sQSyksCE3b
	e+9srqs7sa2XyutqbTcs95kddbPJ74vht5NyLNZpvbRGVm6jrMjfFoljJUaQUvux+9tq5rBh2Ut
	Dt+Wz8SHQ1eG2h+Z8gVMcqwL6YIfZnRGhDM59PZylh9Sk79p+nw7j+zSqE0KLwR6nV/InBdyOJz
	rlF+7xU/rqCtCxNBehDMdczg4mMVaxGvsN0J+h0LoKdNglWNJbw2KUZcm5zbeO088lezzaixBp+
	zpx8MR0ckoV0RtqhuIBlcsPcgOoXVmVrjA==
X-Received: by 2002:a17:90b:55c7:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b86f6dacf7mr4930243a91.27.1796889356543;
        Wed, 09 Dec 2026 23:55:56 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fec1ab9dsm3197581b3a.27.2026.12.09.23.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:55:56 -0800 (PST)
Date: Thu, 10 Dec 2026 15:55:49 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 2/9] mtd: spi-nor: gigadevice: Add support for gd25b512mf
Message-ID: <axpbBVO9IHDbG2f0@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235557_520343_1EDEA8C4 
X-CRM114-Status: GOOD (  13.89  )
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
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD25B512MF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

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

 drivers/mtd/spi-nor/gigadevice.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 6a2e6ebda148..fb26b0d4f4d6 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -64,6 +64,16 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x40, 0x19),
 		.name = "gd25q256",
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		/*
+		 * GD25B512MF / GD55B01GF / GD55B02GF / GD55F01GF (3.3V):
+		 * SR1 bits S2-S5 are BP0-BP3 (4-bit BP), and S6 (labeled BP4
+		 * in the datasheet) selects Upper (0) vs Lower (1) protection
+		 * when CMP=0, matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.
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
