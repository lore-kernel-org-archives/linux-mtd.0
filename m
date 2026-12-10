Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5947606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RB/4OKnL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpUiRlll
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fol3HUSoI3WLhVDBTljh2dFM7V2HdSaUwB7te82/TYo=; b=RB/4OKnLYzE0+vgTWBXhKLLyNm
	kx2y+5XUqJWXNQyxTbGKTOhKsosjT6fWNNG8xaRGUqojakNWL1wpv8PDSNP6H7ilUJPKb2Dp/UxDI
	kQHtsFA/ehTNilvLMa75tt8twx5sJMdjxKZ0i4yQXC8dZUi7QkIn/k3bWUOBP6LwUEXzMW4FW6k4a
	Za4zy29PXk4C74HgULIG9ACyThif6sTFx9MJmfnE5bnMe25G6dnXtleXQvmY7iRoKkw6fcfMkgKrx
	w4VtaDqW6mHLE4Bwu2wmuNSQAGQUyLRUcNjQZXwdJOxN8bMgdPa7LYPMe/ZDcexW8NgXU40KV2yi2
	HdXWMB+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ13-0000000E52s-1bjn;
	Thu, 10 Dec 2026 07:56:37 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ11-0000000E51z-0B7J
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:56:36 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso225114b3a.3
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889394; x=1797494194; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/92xLeN4Sm1pUzp29rzsxbiPzUkgNVA/QO8mFhyJRSE=;
        b=ZpUiRlllVDNa9FdQu9AJ6jiDKRT2LOQfq4jCXAbILHgFdcp8pWSehNZ0uQLEmxsIxa
         BvzPyxIjFRU+FJOt6lwHCevXuLW9FGtdkdtCDyr56TsL41FKQrjqwJbel1CnVRrt96C8
         GL6aND6z7S78e6iWdN2oCBQvkUSvGqrxrBgVpfR7Qr96cg1zRxrLYcdkEmEY14DGFT0u
         ZqgT6+J+g2skqNkbRzuWp+wI9Q9HyOIi6+WEyTOxTTVLZWdYgHsqsUPT1NH9RFXL9J2D
         tovjgzkKCTTH+lARqD08C9o7PuzSU980sHhmJCCzhyZJ3GVzWRJy9s876weHVSTrMa9Y
         o1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889394; x=1797494194;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/92xLeN4Sm1pUzp29rzsxbiPzUkgNVA/QO8mFhyJRSE=;
        b=H1Tl0HzwfKLCJo+GTLhpRV7C1EHhNk6flhvQDcNcHbaouyJbLH6LTGM0X/PPR4uOzY
         REBuhrA1Avdt/X/r0+kwtuYo6KS78e8Yp/tfFbuHpO6w5HdMerv8ceo9k7bTf5aQuR3/
         wWZNZTFMOHmKyqeqMyt4mwhPbpoHIHRoj3vK8c09sdzg/xUMKJKH/bmhZxf005Q2/lqn
         o/krQCuHIJLjG2tQrxjKKfbsM/QA1M7IJt4eLEHT8ZkxJ5MMIN1ll6dFNqlrHwhNk412
         glc6+xm0TGb90L1s/qe67xOD/3DHVOPimH6OjKFFWduzQLVzd729mlVlBAwvy5wyorkz
         2jWg==
X-Forwarded-Encrypted: i=1; AL+hErEqc/wWFs7JFHbFX/vty0UHwYxLwqdCNTC90GoVef6L8AnKzCrhwZE7wj0zbOKM1HmMj99XFm+GZiQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFwx96TV0sArRc/B8fFyWkUte6nOzmFc+UmX9dakdW+BJPLuzdc
	HkrLfQWGxVO6Jy61LaVqM/PQ3Msilx7xDlE16nBTQUsWduSQ6drn3oQE
X-Gm-Gg: AZFdTZfY4RFxmIg+uuVC7q+6JOCVNH8SzlPEYwUnbj+kixMriYEWtrlWXgHdL0v15tm
	lnChMm5c69pSB/ujINRDu5XIRxE+EvkzCP9KJHcztdRaITE4B0j4CJycfD9Rolvwj2BayUkeDU8
	UKCAD+Wc4svO9feEV/QH7JwTS38Q9sAzUuVI7umThgrtfMh9SAo4H85qAoPJf8yXr68nVHQsbVt
	8gO0OlV2dmO8yw1ndhwqOnc3AtJO0J2fZQpwPcF8P+Kgk0HJBr7Ue1YvIFzkX2Gnv3nHUtb8jme
	zN7CBFGSIH0aDDRN2Ygz3Bzndfrsn5ACoBWglXWMhqSwraj5Lo5jO9kXuYeFFXDseAMcIIQlHbV
	kui9V2YNGhLyf1YFX+Itl3lZuech9YBbjM3cFVv8+1YXkDLewJK5liia+43AAsiplq+df1QC+gk
	7QqFGrhX+bOXyKzwRVK1jZAIX/lsPmrYs64QjxplD/5TAzfBlEEcY/bkpxTNrq3dBFLz5/U8yNx
	C94D4pjXqrDkkihXT4bWV5v/FCxQPx6llalS2rV3axyblQICkzZrcbmZBot/07As1jGFRfrBtJQ
	mP8e50HSHpoC0Uyt899oxFQAz7vI0K/QwWExUM0PlG5IkenNuTzrvi8=
X-Received: by 2002:a17:90b:1846:b0:3b1:8396:ebf8 with SMTP id 98e67ed59e1d1-3b86f7263e3mr5191450a91.36.1796889393901;
        Wed, 09 Dec 2026 23:56:33 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357d62sm2793880a91.5.2026.12.09.23.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:56:33 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:26 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 6/9] mtd: spi-nor: gigadevice: Add support for gd25lb512mf
Message-ID: <axpbKkjQQAc0owGf@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235635_102025_E5333B03 
X-CRM114-Status: GOOD (  12.32  )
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

Add flash_info entry for GigaDevice GD25LB512MF (64 MiB, 1.8V) to
enable software write protection, relying on SFDP for the remaining
parameters.

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), and S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection when CMP=0,
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD25LB512MF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/jedec_id
c8601a
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 1f  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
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
8fa8a248e0aabc3648138c46c5445826c4a2e7ffdb8808d5e9a86332c2b9662e  /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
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
id		c8 60 1a c8 60 1a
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
2097152 bytes (2.0MB) copied, 0.034848 seconds, 57.4MB/s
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
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_read
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_test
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
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_read
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_test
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
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_read
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035087 seconds, 57.0MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_read
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_read2
d4c83cd8518e176a4536c4d05b533075fffb758d82d5baf555b6bf4901578da4  spi_test
f19bf0bf81bf31bcc822973df3e8d83de9e4b2eaf5334c6fc18e137291f1142d  spi_test2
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
342be636ca3098342977a76704bcb0f3d3361b8f1907438ab7851193b6a7e249  spi_t0
342be636ca3098342977a76704bcb0f3d3361b8f1907438ab7851193b6a7e249  spi_b0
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

 drivers/mtd/spi-nor/gigadevice.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 0537f2acf157..820b08a0d8fd 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -104,6 +104,15 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.size = SZ_16M,
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		/*
+		 * GD25LB512MF / GD55LB01GF / GD55LB02GF / GD55LF01GF (1.8V):
+		 * same SR1 layout as the 3.3V parts above (S2-S5 = BP0-BP3,
+		 * S6/BP4 = Upper/Lower TB selector when CMP=0).
+		 */
+		.id = SNOR_ID(0xc8, 0x60, 0x1a), /* gd25lb512mf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
 	},
 };
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
