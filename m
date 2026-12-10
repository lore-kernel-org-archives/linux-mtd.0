Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36E8606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UOGq1kCF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JiKACwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3qSXH5LpSnHrZfFc26ekFbEUkaoykGPVTN3w/UUa0NY=; b=UOGq1kCFg1aTJonLKKzH1JdB4l
	lzKbebcRm2r3K1sBDq8cvN+f4xC1QN6GqWV2dD5ZUbxG1p89vuX6JKQ3kXTysrfbrcYdu8oW0Mtcm
	/dhQU2Ui1CqLhoifblRGnMc4F4uEHCrpJijRPxPpw58ChHVfzQgLZvlUHmomwiMiThJEeJsv8rUkm
	OGFmlUjmH6q7ePnyn4NKuj2TGlb0b7pdCIg5vuAbl6W5CzONoI7FvFKHzKUSosJisqIN3LHLjlTWh
	ehkCxQeikY4RFA8BQfFkpdRljub45n6wadWJXb72pVIMCaH6o4kvJcKD5XC9G8YwuUL/LgJfQAPjg
	0xyCqKOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ1C-0000000E56W-1zCL;
	Thu, 10 Dec 2026 07:56:46 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ18-0000000E54u-10lD
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:56:44 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f03920c477so13753425ad.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889402; x=1797494202; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKnpCbImb8odrzE5hIlbpaLBdRdZ+x59YRJgJ1STxmo=;
        b=0JiKACwJw70eiz56+RU1wzTNhhEMhN8w7kNe+ZQwbgPXPTMeiblMX3KxloVOsJoa9y
         jHfYAhKGiYYJyMKxCTxUtXr2YiaOWLXQfwerPEn0FSfYnFAegBARvCqcAOseYZOfsBw8
         gETH/1/nKdKBfSrpcXeKmNZG3aUfoU6GbTsyxzmXrtVaKxWeqQhp41//po9xIs1o2Ea5
         IbdtJnkPlboUzMe9GcNd7oiE9lCIepMCjtwVw2zRYAa5Y111F+WeOowdxNf9Ub/pGzL/
         xtg1ljlUMXVW6CyB5TzqWbt+SVxFL5fwkSjmq5zgwyBDGo8SULwcxCXkJCIY+zhZHecI
         w0pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889402; x=1797494202;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKnpCbImb8odrzE5hIlbpaLBdRdZ+x59YRJgJ1STxmo=;
        b=lP4AnwexPoupKxMhUPGcOaEeixISKVYfS/lfhRRjwFGaXOVbH+A1Zo7/38e1hoePVQ
         KyfDZ45gTYYGNteylruiGOA2wOmLeDUbbG90Hv6t7hFeuZxINeEGM/rVC+f2nJOjXdFZ
         SVu3A4hwNcJrkC++duXQDwLKmkOvczGS+aosbMANu4I+Xp4EEddrEG/mQnaAOuIH8VPZ
         1JBwlhM47zQ62reoVlqasgW83IFofvAqcHz9NXpOCcDzqcnALsVnGcdrHLrv0aeDthhZ
         jzTxluCl3iwtTninxAoUwydyUN6erTGwiJL9D5QTd7/dDElOUU2F7vyyhm4/WSIjgz3L
         Wobw==
X-Forwarded-Encrypted: i=1; AL+hErEds2PgNhvMA/aPCyRG6getUyaG/e9zz1G/l70nv/PZXWK+IFM6xOBsmx+sz4qeN4AGhB9+Poh7538=@lists.infradead.org
X-Gm-Message-State: AB4q+uGE1ji2Y76EBchcqaAn/E95JJ1j46ROMmUzb8rN8uCOc1qYGJsK
	5CNaLR8I5meorFXa+5NU+AqTvB3LukhxVgBUiBBXriCd8bcMrmBc3oC7
X-Gm-Gg: AZFdTZc+pd01a0Jop7uy50lFvZIwTnMdMmfQDXw3NHVyuFb9g0oUTV/sygjGKqQAIgT
	NrmCuCPxdaCQ2Br+m02wSJaSQz9E/E92jn8ikR/ORS+8VBNDAvtc9smB9Hy3LlLvV8XyXcLnLmH
	SuLPWKtlCKIiLhfh5dDzi6XF56VXF2qP/OfLMRwM1XJY45NSJlpRMpiXV9T+qQvl2eqV92KpkrT
	rp/8FP4WZkiIYhjmV77zCQIYA1/STlmYZHoTvl0lOwX/FGI6hnY2TyiteTYpsE+KORoRoAYaMlP
	df56q/KKxWjwUcAe97/ZhjlqyxQt1w0AUo8QDPV9QIYl2cwZndMrLSJ9vPO2meqPZRQDQyweWeB
	SJtd+TrMQp7k++W3Z1oig/X4OU/CFymkjy/AQ7gP0cgPtsIRbJaiFqJ0xwtuIbEs0jwpnYWbKV4
	F4OXMvfpbDngMhHaBYu+MwC6MeOGXX98TykyO8GoNYmMiuK/LCABitzZ3bp5H6iTE/dwbxpgqub
	vEkY6UApvtEE0eHs8XtG+bZhZ3u9b216OrloJyVhPS9k/etWgxpXc0yCF7dD1ywU/yXihdIPJg0
	j7hW2vKST4UsWxURd0gh49le8cJiOlPIjA==
X-Received: by 2002:a17:903:2a8f:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f42c40d0admr54806475ad.26.1796889401494;
        Wed, 09 Dec 2026 23:56:41 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f9584sm33305365ad.62.2026.12.09.23.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:56:41 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:36 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 7/9] mtd: spi-nor: gigadevice: Add support for gd55lb01gf
Message-ID: <axpbNPZJMyJR9KTp@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235642_304483_54C68C61 
X-CRM114-Status: GOOD (  12.73  )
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

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), and S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection when CMP=0,
matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD55LB01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/jedec_id
c8601b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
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
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
efb1f201a7c3e24390e177446b89c94106201c11cca24fe27472635053f695d9  /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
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
id		c8 60 1b c8 60 1b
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
2097152 bytes (2.0MB) copied, 0.034977 seconds, 57.2MB/s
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
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_read
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 134217728 (128M)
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
Len: 0x8000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_read
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# flash_lock -l /dev/mtd6
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x8000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_read
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035094 seconds, 57.0MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_read
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_read2
dc246b2469038291b713a889087c138c936d5be185d5a4baced21681eda718ac  spi_test
6663fd3ef9ed56103816a70d9082b88fe0858a3738f446ff7c8ad2bed313cd82  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x7fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07fdffff | unlocked | 2046
 07fe0000-07ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x7fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff | unlocked | 2047
 07ff0000-07ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x7800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-077fffff | unlocked | 1920
 07800000-07ffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0001ffff |   locked | 2
 00020000-07ffffff | unlocked | 2046
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_b0
Copied 65536 bytes from address 0x00000000 in flash to spi_b0
root@ast2700-a1:~# dd if=spi_test of=spi_t0 bs=65536 count=1 2>/dev/null && sha256sum spi_t0 spi_b0
a8d14106d734c7da29d3a22ad0d5f3ee88c11b5507659e52a6f174338bcaef75  spi_t0
a8d14106d734c7da29d3a22ad0d5f3ee88c11b5507659e52a6f174338bcaef75  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-07ffffff | unlocked | 2047
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2 spi_b0 spi_t0

 drivers/mtd/spi-nor/gigadevice.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 820b08a0d8fd..fd1cc7993c61 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -113,6 +113,10 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.id = SNOR_ID(0xc8, 0x60, 0x1a), /* gd25lb512mf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
 			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
+	}, {
+		.id = SNOR_ID(0xc8, 0x60, 0x1b), /* gd55lb01gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6,
 	},
 };
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
