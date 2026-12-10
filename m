Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C87606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b27aSnyX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2WMgrog
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QksBETJYFufvmLcp1TcdQRJA2jjDd5rdoRjNNqJIJQQ=; b=b27aSnyXvBQwbb4u1oGT6LyRTp
	MM22omFABN3ZPWpNzQ79lheN/nSzR9BwLsuU+HQ9KG8dhlg/kS4W0WZKnNkTmW9YuPpb9PUXxU/sN
	Xu0rKNkIMwEFt6vYOLbspOnbDRmQTknVyzEc24sADBjFsuCTWDPybLGlUnspEkZI4cn9pOqUbZOTn
	KudI6ULmGaVIzRNm1Hm9AH+sSGZtv0/UkU+D1scLsxSwMs4TJzmJr8QSeT5amdH/Rwj1Z9cnXoOjD
	8MPyRG/9tVKfj9pWo5WbkDkZP1Kd+Qrxrv7bQO9JX5LgeNUDFC5v/lYbCFgTrFTQiCRHi+R7N0aCT
	a51P+VwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0c-0000000E4sF-3dR4;
	Thu, 10 Dec 2026 07:56:10 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0a-0000000E4rM-1KPC
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:56:09 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so883828a12.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889367; x=1797494167; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n5h3dYOmA/GbXSuY22dPvAwHaQJXsc/frNi7wOpQTIA=;
        b=x2WMgrogOm+KRlIY2QDfpauEqAce/NMTFJdp8eF1jQ4e5rE3WHeTHR/h/SBtscDOXo
         YiXc6VDlLLsO7rArH2/Umz6FwZIrKYGYBJVqtOMzX/fY54vZDbbOEhM8nGADICm2dONQ
         GiiRip3+/t90xQmOmX/j7xawvIpjDfaVaCrRO6/wL5JU1z0BSgQ48ko8s4LMM0/m010o
         b8W3nGnv9Wqw8YXFjka1FP+/UtKHVd2HoNIbn/rhBiSuK2Q1YYB8B4TzHR17p+xWXxXY
         fqZ5l0KQI6vB/EbknVr0tJZDCE5ssLGBhEXuVVCdj09mHMy4bVKIeod70odQwS/nT4Vn
         OZlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889367; x=1797494167;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5h3dYOmA/GbXSuY22dPvAwHaQJXsc/frNi7wOpQTIA=;
        b=Kx28bIXNZLKJmQFjIJiojwcK+BV7iGfdEIFL8qR4Be4jvRtHiBt8ZJi5cBWehx0EWZ
         Nzq9q2R8hvCL4Dx9exutR68zfvqCqwE2pXUd3+5M+WxWa1tGEE/UjLALH7aL7PfPAyr7
         tGqM3zcOnrYkIHgSHpp7yiCIAJR7fGB8n0IRWQ3gWpIu6PnUOBPBgTrja/FZ5e/X2vYf
         1N+4DjQosNTmPHqT5kjYauDdsv4HgZTMFQUqOZvyEiHqPrp2oOgA4Jae/xkeHMRUWtN9
         443kZSuiPDoY0MvzC2q/gJOGits6fVdYzkTudn3C/Lz0Je5Ym6qT3ETai+pqh9b/ICHn
         xFeQ==
X-Forwarded-Encrypted: i=1; AL+hErGoAMINVIja+SODvvQF6DvRwlowDgL1YnCBjIVx4uxqJfV+TnH5bYDNfl1iOqvKRlQUzT2baY3mMdU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8JjK/FJwr6eaQWu8YUxaMQsOSdMvmWJIvVx9KuB7FFW0j8Mslf
	KDjO4icQ4nhA4nGITc7lC/HtoZe17moWXbEslpuT/a59E88F7q0i5qrV
X-Gm-Gg: AZFdTZc84h3q3kCnMbGDqzfcnBxeHNfyh5+NYxbt3JVXf5jxcmOtOEKPPSo2YCSDCET
	Eaf5swMJuRNu7wxaJl3AXiNRBI3N/0hRsFKfjGhbTVOTGJ9H1h4kEgUHvDTVbqGfqCkzC6s12nw
	SXvJaobi86ddpnQosDxgJext+X+FvWxRAO4/5m5hk96/ShtGI5OwXhf5O9QssJ0U6kAFxNQ9bWF
	4Ul3queUA8J0YwUZcViZhlPMsNMBRGZ61bVNP+3gf0pOMgeIGNt/G8Vr5FqJ+EYY4HlE6DvhSjV
	uVjwrRMUuQwrtNgZNasNTBoybm4hQOnAZwZUDHwrxg96FW2HJ/5rC5W+GgL6z4rCzV/+dbIMzih
	aALvjG8nKdcFFJVfd/7AMX9kitWbA+8dgwzSnWhNesDr6gmlsZRn6+eK78wMAT7kuuOXQwqot9Y
	bAlwE3gGQiDdzvo3YCinzOoftKkydVzo1km84uXEXZSqoH2+8/hsp3WAXSsk3zRZrbMzKavipTG
	C4ssF90hCRKuJBQA3h+7j109o6ex1SsV+2tEx4S5kvUl1X8jPhx5Tr+mxMvPefQezHSwB2OJZ1f
	GCkEqnSJ2DvunZ2Pi5+GBSh0J8Ktx1QH2Q==
X-Received: by 2002:a05:6a21:ec07:20b0:41d:4793:bdf2 with SMTP id adf61e73a8af0-41d4793d226mr2275155637.89.1796889367393;
        Wed, 09 Dec 2026 23:56:07 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174740459sm3111316a12.22.2026.12.09.23.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:56:06 -0800 (PST)
Date: Thu, 10 Dec 2026 15:55:58 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 3/9] mtd: spi-nor: gigadevice: Add support for gd55b01gf
Message-ID: <axpbDiF979rGfHg5@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235608_364408_48A71BD0 
X-CRM114-Status: GOOD (  13.43  )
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

Add flash_info entry for GigaDevice GD55B01GF (128 MiB, 3.3V) to
enable software write protection, relying on SFDP for the remaining
parameters.

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), and S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection when CMP=0,
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55B01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
c8401b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 06 01 02 ff  00 06 01 10 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 00 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 3f  44 eb 08 6b 08 3b 42 bb  |. .....?D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d6 39 a5 fe  82 d6 14 62 ec 62 16 33  |.....9.....b.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 74 00 08 50 00 01  |zuzu...\).t..P..|
00000070  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 36 00 27 9d f9 77 64  8f cb ff ff ff ff ff ff  |.6.'..wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff 0e ff ff 21 5c dc ff                           |....!\..|
000000c8
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
154e574f72e35c9c959f12b2af9db45fdfc6a6c4fa8a18e708f338fab5fd2e43  /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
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
 1S-1S-8S
  opcode	0x84
 1S-8S-8S
  opcode	0x8e
root@ast2700-a1:~# cat /sys/kernel/debug/spi-nor/spi0.0/params
name		(null)
id		c8 40 1b c8 40 1b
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
2097152 bytes (2.0MB) copied, 0.035145 seconds, 56.9MB/s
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
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_read
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x05800000 2097152
Erased 2097152 bytes from address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read
Copied 2097152 bytes from address 0x05800000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_test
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
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_read
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_test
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
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_read
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034996 seconds, 57.1MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x05800000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x05800000 2097152 spi_read2
Copied 2097152 bytes from address 0x05800000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_read
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_read2
4e9e3195d646553bd71f4c61a99cc96eb4e398f06053b48098b8296b423284f1  spi_test
4558250e7cbf3fc64fc65ba77d4b8b0852d37a8f3fcc470a73c01cc2490aea3f  spi_test2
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
index fb26b0d4f4d6..87387c653208 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -74,6 +74,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x40, 0x1a), /* gd25b512mf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		.id = SNOR_ID(0xc8, 0x40, 0x1b), /* gd55b01gf */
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
