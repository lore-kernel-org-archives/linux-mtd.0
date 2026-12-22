Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90642606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lLP2Mr+f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6755Cxo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qhkf6uC9XtLPFl8jSZ3xDvxhUH9v0e7CWNTyB5b1OvQ=; b=lLP2Mr+fOzGPXPpJUz2k43hMFa
	+U8/0rJF14FB7SAPOpj51IIK3PHp9icCxVbCHlg9oHrTT7EENbQwzhVv4vs9I+/92tUgHFuZY20CV
	QIcHZNrZm148Z4Te+Q1qLqvJ4VWUPPrzcRcfZlJovgaVcAKE82vpFzLctfWO4503Xa4dp5fUNNO3h
	eT6lzWPXtNe4oWEZBdFrYP1YQMB0awl85nq01rt5qgr3hMZuRT5mZ3LH/GoQjCIIH3xu0hYqvEIio
	phqrREtylbLFK3oLXIbGEguk8qwkQHkjvkrBvwtdaGFdaRU8v/SxtXoEHHHPQ4SyOxsh24dyhLpns
	no8uCWag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0m-00000009oEY-1CeR;
	Tue, 22 Dec 2026 06:06:12 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0k-00000009oDW-0wJ0
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:06:11 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f7726a6457so1368395ad.2
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919569; x=1798524369; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TgZWMTcW9Eiklwa1bqBOPAu1NmYzI0PdicBGuoF134M=;
        b=d6755Cxoynsk1QiwXGYiYmHGwoiTArTHKWNu9om3UoMJy5dBqkfbBZE00VsvMdlXUZ
         0vvBtv+TEer1fEWvci6xdIs5miQzmnBrrR1nQ7Xa4l+q8Geityhi06gYlPRdjjIryIp4
         ReDRzqZS6so71DIHbhOHbgC85VaGV1e09L3SXisVLZdfUenrvh29HXOMXmVGNEM4i+RS
         ZZzoDSuBxXx2SGyFzmJa56rZyqkOqfNM1LBcb3m0CyanK9qV7IHoGOquRARhIeFiUdJR
         CHpatS3s9VEN7keSCKhGFy9CV4+FwjSqYurIILqyCFM5BImo6KgFeeTbYQ7LaKLPN4t7
         hpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919569; x=1798524369;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TgZWMTcW9Eiklwa1bqBOPAu1NmYzI0PdicBGuoF134M=;
        b=vaDjh/e3n29n+oEvcKL6de5tONAjih2qq7OiSsFPv7Kv5g8AM4a6hqAmf9A1VATYf7
         jC66B+fbxD4ETakpybA/apXNA1H0ep9m7x8Sj1EmMJZG70d3tTkxy3t3OXQFxQF8IwZm
         5894DKhG5qBYdurXu41GJsVhFCupe7ZHrRFMtgzmIPka293jb7D/I7ngyDiYRgOyMIoY
         GDKRUQ/wVSHwGKhNKvDsqNse3C8xHgV9/6ksi4uXy+OJfAUk8W/yhOjYWdiWlXVUZwo/
         Y/ErydiVqsH0Vnmx9SM5fvvRJ4I+sUn1dsCFvogh8DQC3/pv/mCNjA1LISXAGKrj0qjx
         3Ggg==
X-Forwarded-Encrypted: i=1; AL+hErGD/LwBA6d/A60JfHR51SamtbX35u08aZfEjwURdvA1fw5zLerDcVCfocyo8vkb4qQZLXJMk2y5bec=@lists.infradead.org
X-Gm-Message-State: AB4q+uE0vpNLTZHdrCuSV2edVNmOemAAMcxP7YnUxfrgzisfXu0Mlve9
	eZgIjxooAFbWpbyHVXIjIHzutMFqDjkiNMRiC6BcbwncevwbgL5vbkK+
X-Gm-Gg: AZFdTZfWBK92uHa5xHVwF96hv1mm3r4ASbZbLRLiySq7VusBKLruCnxdrygKKeGSwe1
	iLHVLwnV9iKPNn9YQTPoYEKN7GfMGFLRqdVhTU00Q/oKzmkBtj4Uv6S3BcjQ1VdgDwLcdjKyOrW
	Ae9Bsxvv7QeUHFFaTDINCRjG5fBMvGedqpOm0ua4sXEwP1v7Ts20aDz6/9GdU28yXMoYoUPZnE+
	OxyK9BfIYm3gtKpUpIXH4qD3WiyboSqBN5yRQ2xFQerSxEEvuJjDtZ7WD/1c5PBKPbj1RyAV9DJ
	01WsUEkCuzDnCjHwgsubNQYUOmdGv5Bnvo2ThpQoN76feF18mJGGWk2ClXFwXMwWA5r/Y0xqGxh
	6R5kHTQtL9w9wrOSGdQETg3gVKxqQS2+NKbtz71BZAqlG1Q90BYDCDnFbFZ5YcCPDC7Ez6QIX8E
	VH6IXmVrKDcW86hTnBFH2PEyH07RRY7a6j/IFcTrL0Q0VRxZb5YRWwfH+AggFiafgSvNkEnahCG
	XyJzIsLnNsnvlSja9iJt9XiWDWmiOi7qTPy5cws/Y5WXx5eGFlL2C2dr4w6qhDuhLKNvdIaRrGr
	1Bh+qYAz0rQomG1VxlFSkz1U1JSZIm4vRjBVwlRWkArRBYXUXvbhhbo=
X-Received: by 2002:a17:903:1a03:b0:2f7:3e99:5b52 with SMTP id d9443c01a7336-2f7722fee74mr9570375ad.49.1797919569477;
        Mon, 21 Dec 2026 22:06:09 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a35a6sm62431155ad.6.2026.12.21.22.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:06:09 -0800 (PST)
Date: Tue, 22 Dec 2026 14:06:01 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 5/9] mtd: spi-nor: gigadevice: Add support for gd55f01gf
Message-ID: <ayoTSUeKOdVFS5RZ@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220610_280825_C6F63D86 
X-CRM114-Status: GOOD (  14.16  )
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

Add flash_info entry for GigaDevice GD55F01GF (128 MiB, 3.3V) to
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

This flash (GD55F01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(3.3V, no functional code change since v2).

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
c8431b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 fb ff ff ff ff 3f  44 eb 08 6b 08 3b 42 bb  |. .....?D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d6 39 a5 fe  82 d6 14 62 ec 62 16 33  |.....9.....b.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 64 00 08 50 00 01  |zuzu...\).d..P..|
00000070  00 00 00 00 00 00 90 0d  00 00 00 00 77 54 ff ff  |............wT..|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 36 00 27 9d f9 77 64  8f db ff ff ff ff ff ff  |.6.'..wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff ce 0f fe 21 5c dc ff                           |....!\..|
000000c8
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
7d7781b92963877021b9c7b952f77777cf36df08c276384924408671191c815e  /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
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
id		c8 43 1b c8 43 1b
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
 SR2 read	0x35
 SR1 write	0x01
 SR2 write	0x31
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
2097152 bytes (2.0MB) copied, 0.035481 seconds, 56.4MB/s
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
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_read
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd0
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 134217728 (128M)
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
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_read
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_test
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
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_read
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035202 seconds, 56.8MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read2
Copied 2097152 bytes from address 0x05800000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_read
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_read2
7eaba37f34c21d6183d160bc9d769b597be09a1ac7276a020c2db9a68b3c40d9  spi_test
328a7bc1092dd9c17608b6bcbf20bb66e03ad8655f32113b6883be33c2620485  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd0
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
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index f6eb76f2b94f..acd2c5dc803f 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -84,6 +84,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x40, 0x1c), /* gd55b02gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		.id = SNOR_ID(0xc8, 0x43, 0x1b), /* gd55f01gf */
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
