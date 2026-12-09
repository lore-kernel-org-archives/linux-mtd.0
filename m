Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61086606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ouklT6zx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNqD2F8/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xC8YWZrffOv5MUNjH77x06TZm5yrZBH6vj3X6GnPM0Y=; b=ouklT6zxNGkrGrJmqHt5d/x62g
	I80IXzndUl4eks7icTA9ytvBGJXlgDtKlONCXJVHy7BWu3cmw3zLTdE81Ngc7b0m8Ax9FmmabEv6B
	YonPwSO06T0YAeYlWWYvujfpc8bXdYgJLhX1vSSmTqwq6pFfUDA5eLwwKWAyXg/Zl41f4DDjcvn6B
	JbBSBzgqmTtgCrsY2OLBng1dAZqbubCluKvTWXz+cDs76euAf/sf2a0lBbJThYq/bgSHyFM5LJw39
	HgZzPosyti7WSmavMDOGicePd4PWXgCYLdcsjW+Lc2B6f6n0OZbg73k/5OH2FLCibYV71rGL5LQhk
	jtpTM2Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDEj-0000000BH1o-2bne;
	Wed, 09 Dec 2026 08:41:17 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDh-0000000BGkD-0xJK
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:40:40 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f0464dd6b6so4460185ad.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805612; x=1797410412; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTB4ot58FVCvztwiXRfxVGdMcfSiTQ1vn13shDeowBc=;
        b=pNqD2F8/gXlTK6rkNBu9A7ctnzwAHlG44a0t2tt1eM5aI/BWPZ2nYWRxYaFSVPvK72
         2FckcpjzUwW4vJSYhRax5WmDOL1Jyofpsq/k4r3j0DFRlth3OZuO6h67K6ExH2ZpaSCT
         g1B3VBI9N7d58hzk7xPzSOKuLkGug2ZpqxJxMRkonVPfC1bfkrvdi4qIXeYpydb5uZLD
         xs1JX0NwiR+VJXV4XgmMFurjdUmsNGkgsEV0pg7Y5wcFPrEueJ/9mKvLpYh605Gx5SKG
         pd80oDAkQTQ2bs2dvO0qIeiixXCUetTU06wAGknLvlaiZW+XAfKP2rnWQZIYZTwcx/b0
         KiOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805612; x=1797410412;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTB4ot58FVCvztwiXRfxVGdMcfSiTQ1vn13shDeowBc=;
        b=pVXVJc7VZfxIWfa2iD7YDFyoHlfmYPW+obhVgBItc6RAXb9nMEgPFiTOy30aBgPA7a
         DghBBIpbbPKQ5edLd04zIJDRfhllmMqnqX/3cpOcKxixOJhAhZAP3CAiulZ359uHJhFc
         WDkA/wcQSz+MSrvPww/+fEASdjcBsYDKaXN0aEWxCmkFoQJDLf0079/CRs8f5asgJbj3
         C6q0Jh43n32NrZXdq8VGNDHbGqL4X9cT3Kb+r3vuE0S6vk0B4Lae1gaF72lidyQoA+yi
         7wcrMr+Bb5zzdpVrxdyTU3zvazMPfJOOQ5CmyxwFV2y65kuyKJ/mc0G4Mchks9jlYKtl
         aHCw==
X-Forwarded-Encrypted: i=1; AL+hErH1i6OOz2928xNek8iitJJE3oJ7a7R/oltdpHh5diHHdyZH3OEMsDbxx2KNzWqWcVoSnkWqiklqHNw=@lists.infradead.org
X-Gm-Message-State: AB4q+uGOLUi242h7cTtKxl7aQdQWqc7mGXGQBs1MDn0x06xjcxLMnmnI
	mHsTgmqbvdUpl11xFHoZXw6RHLNP8HTr+NwOGX5pZnV7FdX5l7U3T6KV
X-Gm-Gg: AZFdTZfJw3PFtxdgIOWfxkeG9FF3J5/Af8rjFpXou9AHXhHuQ1bcqq/P6PBmHnvSwMq
	XntIapj4ube28Q3xf/MUDDGjrsE8oCUsyBPNgVI7qXIgpMVxBlyTtOoPbFRV8kJRWvk5LOZxa9i
	zwq9KVm/QxLEMcn1k2PzCliX1sJ4JXmIy4WxHKpR0kqsBadKJ4JX/a/kgZtkcd7iQSjzPW3zD9o
	S/AoFw79HEnOfyABQbMdIwVri2eA0soJnl80ZYtbpqYzif1LlYZOhK/iAdkZNPIoZuZWwpKKYaH
	LZMvYt7FebN/I85vuT32HtMA9RrmjXAjgutlzRCDw4XLxxwMpM45s4ycrMAMRkyNsxOj9seoF+r
	bCMF1CD++IzU7VE8Ylp1jVS80NXL7huGtOsvsSZZMPNCnwMHPfVD3G6XrSwTsG6GSADTgDux5vo
	Mu1SpHd7XQH39Du8Y+7Cwp2j6ZcZqaotWHeOmxcMMGAUxQgt/JCprm4Yki+Ga8Z+MtuPnLcSGkt
	L7GqjPhUrippYf/QON6ZmRxNWyhXaA3QPRkvDm8bVxsVwhw8x17krRskaFGovaf/00UB4g3RbQG
	0ElYx8fXbOx46hLVChD4htB6PoevAHr5
X-Received: by 2002:a17:903:246:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f42c3410bemr23608005ad.5.1796805612129;
        Wed, 09 Dec 2026 00:40:12 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f380asm11286685ad.59.2026.12.09.00.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:11 -0800 (PST)
Date: Wed, 9 Dec 2026 16:40:02 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 6/9] mtd: spi-nor: gigadevice: Add support for gd25lb512mf
Message-ID: <axkT4isSJQnNHB7D@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_004032_168679_38567781 
X-CRM114-Status: GOOD (  15.01  )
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

Add a flash_info entry for the GigaDevice GD25LB512MF (64 MiB, 1.8V)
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
2097152 bytes (2.0MB) copied, 0.035099 seconds, 57.0MB/s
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
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_read
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 67108864 (64M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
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
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_read
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_test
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
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_read
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035142 seconds, 56.9MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_read
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_read2
86093d162a88e544b86658909d48fe340a64141e824413f31ce618ef7d6a5366  spi_test
9be56eb0ea6cb1838b85114865c7530b4c4a8b8c8ebbe872f6c92758efa64f68  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff |   locked | 1024
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x3fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03fdffff | unlocked | 1022
 03fe0000-03ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x3fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03feffff | unlocked | 1023
 03ff0000-03ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x3800000 128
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

 drivers/mtd/spi-nor/gigadevice.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 8563b7a2c2e3..9626997713d0 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -42,6 +42,14 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.size = SZ_2M,
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		/*
+		 * GD25LB512MF / GD55LB01GF / GD55LB02GF / GD55LF01GF (1.8V):
+		 * same SR1 layout as the 3.3V parts above (BP0-BP4 at S2-S6,
+		 * no TB), with the CMP bit in SR2 (S14) instead of SR3.
+		 */
+		.id = SNOR_ID(0xc8, 0x60, 0x1a), /* gd25lb512mf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
 	}, {
 		.id = SNOR_ID(0xc8, 0x40, 0x16),
 		.name = "gd25q32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
