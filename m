Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A669606A335
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=szIPjggX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALQdOJnt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tP2JWlgGOqObN8DloZOM4bwbmmiodtq6yVRPq7NOpd0=; b=szIPjggXe6mmq36hFCM4mN8njy
	TG+UMeNLmqkBFVMlNXRkC+VBHyCV+NalNCK8ds4pJAtgO8DBukb7uN/hPHKFobS3fLhT1ffDK7tmb
	fxVYK83glVQ6xodEra/ZvFOOax9wiQ6W0Q4bQsmxkBleYRg5VO0bNprUTC9Ilvi88ERNf0gpd1rKy
	zEDYddgmh4584injqPMXbApza9A6AazLbDV0kiF/rHw6+CLKT9M5io2kevx4SLJUISRGRvD9bXE80
	dXlNf8mXroEa3gCt+rs27C1b51Sfkr2ZbKkQOmSh3cYpC4p7Vy/b5GVFwHuXj58uTNvVlmRCugU6r
	yd1KzPMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDd-0000000BGec-0Kfb;
	Wed, 09 Dec 2026 08:40:09 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDD6-0000000BGbh-1phs
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:39:46 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cdb684859cbso341832a12.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805576; x=1797410376; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UccWp6zeNC6b2E3DXiAa0he6lBsVaUKvzALpNGBe21Q=;
        b=ALQdOJntKy0NQmpjMFiQugNWSREO86F+1JaMLWOt8+q32c7eowcOXOQNeSpiyUf3x2
         dEgTQf/P+4nwBP7cDAe6DwIUKiW6EZ6pwZ5C1M9gxCB5nR8rEdPuanYNVAdkJbXyAGMx
         T7sgDL7obYMbB1PTo8K63X9GPuO/1i8j1rbnIHRCUqc+srXF2XknWuO/5vN7x78nTQBK
         yspjIz+JqQcxNMsyPLB4w/3HMcryhecddiS3yK3+JK3gErj/veDG0An88wc8QH31kZzs
         L5xq1xi+gfY6PN/tSiAk9cOIRFqWL3q3I57W74XPLgWAx6Pu6+eU2o1H98SjvKAsae0c
         pQHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805576; x=1797410376;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UccWp6zeNC6b2E3DXiAa0he6lBsVaUKvzALpNGBe21Q=;
        b=Q2RJFtIAmZMwcuT2kqKv61NzIvi8TPPgnOLigUEy8xJhvSTGdbSIQwUUaX+J3HhOUE
         wbPxAKPsr3CUH0OhiJaU/PAFoEgTzgYeaymyi9/NLFGKyWB/BPEPcPhqLDe25HBUxTOP
         GEWxhF+ezU+4ky9QEQwvw7Ivst801HKVDw46MiC53ShH5zi8QDFU/XGJSfx3xBRBseit
         v2r+/bo8Fwud4D9HFp36jj3LHgLQKEsSzzvVIO+v5VpzC/JjVOS2tXMtSoAHvh5UhUTD
         LC0/i/MQY9wrjJzlhdbR3JIod8n7CVmAwJ919NJzngxUcGnQR3KzXux/cF1I06803i3E
         Ytnw==
X-Forwarded-Encrypted: i=1; AL+hErFsaR1qBpUWu8kHKI1Q0cWj3vqZrzxKpZ3Yc14KLTA7xzs3zWBpvCvkfxwK4SDVubW6M5Uw358qrG0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGPe/6Yv9S4Ar9OUCiXLS6r9QaH2YgNtOj7UDjxFxsAIkI8BZxc
	vKxE3RNc4qF45HcTz6CeuuqrN1DuI2NZ9LKBrZNEoEkdRQrsn7cF2ZIv
X-Gm-Gg: AZFdTZenMxKicEZkEi1AG2EXIlPwqpfRHwi/XZ2PTbIJL5I+yrqNqc1l1OAkdiKfVoC
	HkOIymoo4e0FhtZ8LNaZQIdC7XpFQH3oEZRg/D6a8ZtFqwO+J5LUFxP1773DzaPbfQq7qAMCkQy
	J0DU7wsVxjLygnNdhaMvQcACk3u41UikZkgi9cyFRxL+Nxyg7868ORcnheVtZKa9ifC5QnPRFlF
	424/SK7yK93spBA+3Jelb87vPqbtMHgxonnZP8xMkY5w0qLd3XvUrgbjC7FlRd7heZ9uSVQCPtl
	SyM1QAPwsa4S/GSAfa0f2vTFqhOO+70qs+zu+XbdrQHTOCIGwBzRTBSE+ee9EGxliI0tE3vwTUF
	GKSX4uxigVmZfCScnUbDUytjSvl+Va/2RvBkmA7qvZlrlQITGIOm4M6fdW1V9QZHYoG0sEXe+a6
	DG2efO3D4G/M9THGSD9FaS04e0sOv+sYpe3M5o/r2z+tCCL1jqFxT0+KAvsIM4hBrR4MQBQan36
	OsgqaTlGbDqlHhAAk/9YY3ak6EvPc/3PRu99Br2z/+tqIpwSBLU2ToxXTI6kL6fWUOhWCePKz1I
	4L83VXJm4xnHnmDgFnUPivRXqzoioVho
X-Received: by 2002:a17:90b:3812:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b86f3b1ff9mr2728225a91.38.1796805575461;
        Wed, 09 Dec 2026 00:39:35 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8844cc08esm1184380a91.6.2026.12.09.00.39.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:39:35 -0800 (PST)
Date: Wed, 9 Dec 2026 16:39:30 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 2/9] mtd: spi-nor: gigadevice: Add support for gd25b512mf
Message-ID: <axkTwiX20p7JJq4C@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_003940_704853_B17F95DA 
X-CRM114-Status: GOOD (  15.93  )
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

Add a flash_info entry for the GigaDevice GD25B512MF (64 MiB, 3.3V)
SPI NOR flash to enable software write protection while relying on SFDP
for the remaining flash parameters.

On this part, SR1 has 5 block protect bits (BP0-BP4 at S2-S6) and no TB
bit; Top/Bottom selection is handled via the CMP bit in SR3 (S19) and
the BP encoding table. Therefore SPI_NOR_HAS_TB and SPI_NOR_TB_SR_BIT6
are not set, and only SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP is declared to
cover BP0-BP3 (S2-S5) while leaving S6/BP4 untouched.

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
flags		4B_OPCODES | HAS_4BAIT | HAS_LOCK | HAS_4BIT_BP | SOFT_RESET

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
2097152 bytes (2.0MB) copied, 0.035048 seconds, 57.1MB/s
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
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_read
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_test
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
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_read
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_test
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
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_read
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035049 seconds, 57.1MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_read
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_read2
f91a3d2ce7c8000912d9d8dcc2887ce7d828875951b1b05f820c3f64834f1bf9  spi_test
4e7af28e080675d136460669207df66d95db9f57b35d52ea2f5c24481d85decb  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff |   locked | 1024
root@ast2700-a1:~# flash_lock -u /dev/mtd6
flash_lock: error!: could not unlock device: /dev/mtd6

            error 5 (Input/output error)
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
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff | unlocked | 1024
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 6a2e6ebda148..f7cadcf43bab 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -64,6 +64,16 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x40, 0x19),
 		.name = "gd25q256",
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		/*
+		 * GD25B512MF / GD55B01GF / GD55B02GF / GD55F01GF (3.3V):
+		 * SR1 has 5 block protect bits (BP0-BP4 at S2-S6) and no
+		 * TB bit; Top/Bottom selection is handled via the CMP bit
+		 * in SR3 (S19) and the BP encoding table. SPI_NOR_4BIT_BP
+		 * covers BP0-BP3 (S2-S5) while leaving S6/BP4 untouched.
+		 */
+		.id = SNOR_ID(0xc8, 0x40, 0x1a), /* gd25b512mf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
 	}, {
 		.id = SNOR_ID(0xc8, 0x60, 0x16),
 		.name = "gd25lq32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
