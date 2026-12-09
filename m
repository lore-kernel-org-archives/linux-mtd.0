Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FB5606A330
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HUq4NKdL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAhAIlbl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ytyq0LXmz8CYKAoiY8Bejkl2oaZT5Bu1cPVY2FPhS7w=; b=HUq4NKdLYtAtEya2TCFLOHZnKq
	yurolcKxH9Gm0dh9aXDsJtJTO8D9iPsjvwi46DTD99Ggvvihc5O+2UtimKz7tBLtWaHhA73Li3oaf
	vetOFy4LYxeeC3pj9r6qLDagYWjPhzQsN8H5nK0/x+tasWfmxFgq0fVC0H+P0EfT8oZJvtszyD5qu
	W7woeVxd2ZoBUxXPObRN3MO+d7nqQsAWYFR6tjdk2RQ04fit8+W2jVpl/aQ3ztWJxV5mEK341WO14
	FXodCOJ0Diw5f69QIGWvLTrKcua0joVHY2wTN3FYYF31v2a4AMRTOAQxf0eEHRARH7SSWKJyMNTkA
	ite4QPxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDEk-0000000BH3R-0eMy;
	Wed, 09 Dec 2026 08:41:18 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDE2-0000000BGpt-1DoE
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:40:51 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cc758830601so394700a12.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805633; x=1797410433; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51vrKGGyrEk2QUmd5bN9LWbODGjIAPjhMmxuul3qtQI=;
        b=gAhAIlblEYEao6Zp8JhdqSRvNenhT/reoUO5b4Bq6A8NknD2JEFWCdAF/Qmmqg6FmO
         Lviu8Fj5cvdjMO6DTAfD5MVJlGluo8VAl2z7PIovV/JP5M3T0XtHLDx3nJM9q3UxtB8k
         KYGcqfgwKMtbW4BnyuxeKm/RDBiFT6YzSE++C+rc0Np9Dsq4XOYF3ST3k99q9pXxvD3V
         SEbAQx9ZSFJMn1PgtmNUAQntNCNRv+flLj/q1LgmbARqTO3JlVJkIrdUBbELXGgWJoAa
         zWP8R0AayzN2JzVhIi2V/yGULF3++1ehuGf/NlN69kT6jcpEBRVoBfy4MdEuiG8hnIR5
         p5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805633; x=1797410433;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51vrKGGyrEk2QUmd5bN9LWbODGjIAPjhMmxuul3qtQI=;
        b=tKlnzDh0SbfHNuj0bseBplD4sbBYmJmhrwqrFnlraugsJnJn1Ev6GtAabWp4f4y3yK
         6WYYA4tadyeh6oQsH7Mxx1FNSZ3gs6Cnr0qCTWbyXHr9svJ21JmL09PTZA9v2+u1BU15
         Lkb7+VTSMcwEgQk/Ql/Ty4QVgSsGY/ncdTJWpIaLpU437/nm1DWJdqTHey0fwrzYEbz4
         qHYGMDyWtcYFRsMOhmHZOdlqr5SUWqvwSrDXLqDcYZXh73hnruYQ2XkpQgshZI8AC0IU
         i1qNR8ti05/tWKdoQNPsAYrc4gjlqTN5owPQ6hu+XHSr+bjUMEFZIqeHfwlmTcFvH7an
         0NJA==
X-Forwarded-Encrypted: i=1; AL+hErFLF4V/MTyMgmYv9HavTBY0Z8tSIPA7D7fCZ6+X0LUf3hCc//avCxGP6K/trlMXBf+VGTrMYAjE8ws=@lists.infradead.org
X-Gm-Message-State: APuU4Z+7dYrr6UaMWvIxWJuaeIOtLAu5g34MbrBSs++Q4artU2JgQKAr
	zgEv5iZdT+rRrpmkP4S7Vm7fpQ8LzoCdrmB9dVFC6FSrA1LS0WqVE5cE
X-Gm-Gg: AZFdTZf6DnwoAnUgZDlD1MghlE5/l1eFOxdj5x+ghvUFvfY+vdZ1r5/9VHSPRMvA7B+
	XWa4txWLPf2EVzdiFAZMYTGHw8D9ZZ7njLxymLcZzkIysONvvkbabKniHUM55goEBX0gToSkkV8
	G1gI39a76oYDH5VH3QZTpnzwoysRg20nFwxfePOD090g9CZ/gyUPngTQA8pNWsGVRPZQppaH0bT
	Gwz5mSkg8PxmGPtULbwe+5ZV452XC/tcXSG25N6aC6T1HXl2v6IycHkS3TBLsiEc/m2KBdK542Y
	GOo6RkTeOuSA0nPvEyo9Gz/dfVnqd6vpTu5arowa9rkP0PT8akoHhH7U1wnBovk9bot1bsl8ZYl
	XBOQUro4blETqz2t5yb4BzBEk0cOI8RR1/O/AQuPqCY1RdBD7L4ygiVZDWKBGpoaRtqRjHollLD
	LaAUhmpLMO9MEEV8f4DsVp1b1i2JchiPQv/RpkbptBcre9H/5boWiIhrA/sBm2fIEhnrac/cqfz
	BHjLNgQpCDfhPFP8avth7N8LdrZzHNxk+itnu7pBT//h8j5im+RjOTwiqEiPNRwSt5gZXeHiBtl
	8E46C3ZlL2f/9Kf7DUwFCHoVP2c8rJXB
X-Received: by 2002:a05:6a21:458f:b0:40a:50b3:f8a9 with SMTP id adf61e73a8af0-41c5a613623mr2225924637.14.1796805633377;
        Wed, 09 Dec 2026 00:40:33 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm1004563a12.20.2026.12.09.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
Date: Wed, 9 Dec 2026 16:40:28 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 9/9] mtd: spi-nor: gigadevice: Add support for gd55lf01gf
Message-ID: <axkT/I/UuQ9aPaRW@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_004040_890269_42EBE35D 
X-CRM114-Status: GOOD (  15.57  )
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

Add a flash_info entry for the GigaDevice GD55LF01GF (128 MiB, 1.8V)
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

This flash (GD55LF01GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/jedec_id
c8631b
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.1/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
00000000  53 46 44 50 07 01 02 ff  00 07 01 14 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 01 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 fb ff ff ff ff 3f  44 eb 08 6b 08 3b 42 bb  |. .....?D..k.;B.|
00000040  fe ff ff ff ff ff 00 ff  ff ff 44 eb 0c 20 0f 52  |..........D.. .R|
00000050  10 d8 00 ff d4 39 a5 fe  82 d8 14 58 ec 62 16 33  |.....9.....X.b.3|
00000060  7a 75 7a 75 04 bd d5 5c  29 06 14 00 08 50 00 01  |zuzu...\)....P..|
00000070  00 00 00 00 00 00 90 0d  00 00 00 00 77 55 ff ff  |............wU..|
00000080  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000090  00 20 50 16 9d f9 77 64  8f db ff ff ff ff ff ff  |. P...wd........|
000000a0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000b0  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
000000c0  ff ce 0f fe 21 5c dc ff                           |....!\..|
000000c8
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
6594636f3dbd464b7618813f0987113528f70cd98e1ff03bca5548fe82359866  /sys/bus/spi/devices/spi0.1/spi-nor/sfdp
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
id		c8 63 1b c8 63 1b
size		128 MiB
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
2097152 bytes (2.0MB) copied, 0.035665 seconds, 56.1MB/s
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
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_read
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_test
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
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_read
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_test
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
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_read
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035196 seconds, 56.8MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_read
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_read2
55eae0e8fabbe9d993c3595b46cfa0647cf0def5374a6f7e39410c8f807e51d0  spi_test
6321cb5e0b3683b8e15b9d6331570b5fc23e96fc45f5e0b5e0645ad3c23b9544  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff |   locked | 2048
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x07fe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07fdffff | unlocked | 2046
 07fe0000-07ffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x07fe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07feffff | unlocked | 2047
 07ff0000-07ffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0x07800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-077fffff | unlocked | 1920
 07800000-07ffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-07ffffff | unlocked | 2048
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index 53c46fad54a5..ffb387bccb73 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -56,6 +56,9 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	}, {
 		.id = SNOR_ID(0xc8, 0x60, 0x1c), /* gd55lb02gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x63, 0x1b), /* gd55lf01gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
 	}, {
 		.id = SNOR_ID(0xc8, 0x40, 0x16),
 		.name = "gd25q32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
