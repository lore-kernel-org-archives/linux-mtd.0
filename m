Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC036606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f0/81mRG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEpcHUn7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lo8mb7U6exqK4fSe9wOJszIpr4DnAsrcDzhPM+tWNiA=; b=f0/81mRGQq9SzLEm/tTCbpb/40
	J2erKUiWM/dPtJCBD/tE6Z4C+X1d0TMWIXiERXgOzavKJhMK5GWk6RP/BJjfEpA26lzlu+zYZn+U7
	Lt+AHhmOZQCxxTRQsWk2Ogk72bgByU9kH6WZ84wDwfo3v4vmo36ovw59t6Ai+BxxwTPyAXHLuqb3Q
	sTh7zcXWdSAv6TEEMkQMlonY5XSk8gFGDIQ5F4meiNsliVB8aIx5hvMMGiDaTHQWHWpnHohSMWZuF
	1sWPubgEV40qbcwlBr7gnKTwLxnadqTGVwPFgFuox0Hmb2YxJgvX/MnTsV+gEOikyJU0IWSjGSLym
	7bmn7tKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0z-00000009oKC-1yjV;
	Tue, 22 Dec 2026 06:06:25 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0w-00000009oIm-40cE
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:06:24 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f77259413aso1651455ad.0
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919582; x=1798524382; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KJ9yHxmtCftkzi1ROObicDQ0xvSfxwsNHM4RATCSDmg=;
        b=mEpcHUn76ZLgabF/0Q5y8Z2FEEfn9nCiVuqRGgME/fKJszREkLvQReJ5iXU+12jwf2
         91RsiA/1aqN0x19DG4wQkno4WPIXCQOrIgQWoX4XTN5QT+ssusspiITjbv2DIHVkoouc
         2HftcN8VsJW8GSZhjlXKJ/z7bv8pDO8Wj5gFQY9Y+UupNyFNLLanCMz3o3Or51FemSaz
         as2RSNXC9bgDsE4sAVSDu+AI+GBfb0gb+mZoFFsG4f92KKxSYxEKtszBpNxiSda8DZxl
         Zzd71dXrSY8cybcAF4jIW0n1XCg6wwSde0QyAFAu3JlPgkZDMYtR5lImrr4vg77yIGCP
         Bqdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919582; x=1798524382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJ9yHxmtCftkzi1ROObicDQ0xvSfxwsNHM4RATCSDmg=;
        b=MdyoCqZLDeVGFfK8Q89ZU73AjsE0wKrpC4NPUjl0mhRIfZk74BmRwFG1jxOjj3MWal
         YBh5o5bHS/rmzyDIavGUO7DnB7OU6D7W25rt/kMqk/ohI26ahYpgHyoYQ5cynEkFBW+U
         lCPKUHkL0Y4Z8a90dNl48tIKNAt5bb/fD1e/MXOMOkqd6tQDKoRUpKUS1pv4dV2pyQ2F
         6XZ9qHd8QNxoxcrRvRtra1+3UiQeR0rfleArTO2/A5/JIIed5yFabhQ1IUUNhFtikXqE
         8M9mtiYrbL9yivzWn+JQN49KVhuRZ3B7y98cY67r2B0cQxTAppStEjCgzrcePbvdmXK9
         ++0g==
X-Forwarded-Encrypted: i=1; AL+hErE00L9UrIGKWcOnRqhPH/80Z4ujgGJZz3GdfjMRWHH01GJ5YynJs1PRQkfn6V5maPaNBxoywzclR4I=@lists.infradead.org
X-Gm-Message-State: AB4q+uEH/ufQT+cXSE4y/G5nsAyQva2p6rZiZ4BSDr+/42b5MAVksQxn
	6xnOaMKyRJWR/4ONzNCgHIU3NFJE3E7wEPB8fpch3oLSJfjcOZvuJP7z
X-Gm-Gg: AZFdTZeKqEntlmocsYJX9l2BKEDVffrG4mF9Xfs6LpXDGMGno9gaRSaz5V99h0eUYC/
	MWSdL1hkS8qOCeqOWhpCHW8FqYzEjojDeIkARpJsR4E4KJ+UGwECwjHhItFWx1vopj/KxfZKVNz
	Ful0Xix9dH5lYYH8vEKrOUvBPtxM39LA5YlvErNN4cBlT2xbMbvtI4nH90L621hg4VUHL+UkT/M
	9xt3T4Yv4Kr3K3aj+wZYz9VcZKBpgobFpi6REQi1yOtLEtocfPoLIwYESfliuajAxDds7sfAJ9I
	Y9QMdQlsYhT1I5JeBUtX4Id9Ea7JBQCGPdm4tRkzlMuXDiB8gycLz57F3ixx0WK/Y+v9hzyFyf8
	nr6GYif2dcBbsjCfy6aGICwzeANVGSLo6kwXd+sNDscox1+2tPC7ywkyXAGGkFFNyKy30Z9+Jb9
	cTc3E+CBI1bP+9fTuYFFcFwuHVbPzo7XnOl6EkyuPBQWIZZIalk8i8ZK95CqF2B4n4B3n7GtnAj
	yvRdXKtHvJ/cK0Uv8nDrWKiK54lXVPwOGACWabzAKLE8NKNzDbVP5KVuCfbwHlyAs2spKOKagOo
	U9SD3D3CbaCbUt9XFzVuvZBTd8J7Fkfbt/o+jMc6bCqUcS1+Mgcft8g=
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id 98e67ed59e1d1-3bbbb6b6092mr885625a91.52.1797919581750;
        Mon, 21 Dec 2026 22:06:21 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm9861840a91.17.2026.12.21.22.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:06:21 -0800 (PST)
Date: Tue, 22 Dec 2026 14:06:12 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 6/9] mtd: spi-nor: gigadevice: Add support for gd25lb512mf
Message-ID: <ayoTVCQYuJ320XoL@gigadevice>
References: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220623_008558_8D8C9F4C 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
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

SR1 bits S2-S5 hold BP0-BP3 (4-bit BP), S6 (labeled BP4 in the
datasheet) selects Upper (0) vs Lower (1) protection, and SR2 bit 6
(S14) holds CMP, matching SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 |
SPI_NOR_HAS_CMP.

Because BFPT DWORD 15 sets QER to 001b
(BFPT_DWORD15_QER_SR2_BIT1_NO_1B_WR),
spi_nor_parse_bfpt() clears params->opcodes.read_sr2. Add a late_init
fixup to restore SPINOR_OP_RDCR (35h) so SWP can read and preserve
non-volatile SR2 bits (CMP, SRP1) during 2-byte WRSR (01h).

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

This flash (GD25LB512MF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller
(1.8V, re-tested with v3 read_sr2 (0x35) and CMP).

Test log:

root@ast2700-a1:~# uname -a
Linux ast2700-a1 7.4.0-rc2-dirty-891c4f238fdd-gfe2d84ea2404 #1 SMP PREEMPT_DYNAMIC Thu Dec 10 16:57:46 CST 2026 aarch64 GNU/Linux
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
2097152 bytes (2.0MB) copied, 0.035158 seconds, 56.9MB/s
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
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_read
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read
Copied 2097152 bytes from address 0x00000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd6
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 67108864 (64M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0

root@ast2700-a1:~# alias show_sectors='grep -A6 "locked sectors" /sys/kernel/debug/spi-nor/spi0.1/params'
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
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_read
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_test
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
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_read
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.034783 seconds, 57.5MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd6 0 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_read2
Copied 2097152 bytes from address 0x00000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_read
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_read2
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_test
314bf57ae3ce50ab6c75e7d061a7c1354e56d11a9eff2226e0733ba3c661a1f7  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff |   locked | 1024
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff | unlocked | 1024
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
2e33db16c49f44591ba3d87d90b39068a5b838d9fa2d0bbf6ff930f219e8aebb  spi_t0
2e33db16c49f44591ba3d87d90b39068a5b838d9fa2d0bbf6ff930f219e8aebb  spi_b0
root@ast2700-a1:~# flash_lock -u /dev/mtd6 0x10000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0000ffff |   locked | 1
 00010000-03ffffff | unlocked | 1023
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# flash_lock -l /dev/mtd6 0 1023
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03feffff |   locked | 1023
 03ff0000-03ffffff | unlocked | 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 65536
Erased 65536 bytes from address 0x00000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 65536 spi_cmp0
Copied 65536 bytes from address 0x00000000 in flash to spi_cmp0
root@ast2700-a1:~# sha256sum spi_t0 spi_cmp0
2e33db16c49f44591ba3d87d90b39068a5b838d9fa2d0bbf6ff930f219e8aebb  spi_t0
2e33db16c49f44591ba3d87d90b39068a5b838d9fa2d0bbf6ff930f219e8aebb  spi_cmp0
root@ast2700-a1:~# flash_lock -u /dev/mtd6
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-03ffffff | unlocked | 1024
root@ast2700-a1:~# mtd_debug read /dev/mtd6 0 2097152 spi_after_swp
Copied 2097152 bytes from address 0x00000000 in flash to spi_after_swp
root@ast2700-a1:~# sha256sum spi_test spi_after_swp
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_test
15df5665917a0c4bf3d703a8c478e1d8d32035db06da752728da33e73c955c70  spi_after_swp
root@ast2700-a1:~# mtd_debug erase /dev/mtd6 0 2097152
Erased 2097152 bytes from address 0x00000000 in flash
root@ast2700-a1:~# flash_lock -i /dev/mtd6
Device: /dev/mtd6
Start: 0
Len: 0x4000000
Lock status: unlocked
Return code: 0

 drivers/mtd/spi-nor/gigadevice.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index acd2c5dc803f..d71f57cbf53b 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -35,6 +35,25 @@ static const struct spi_nor_fixups gd25q256_fixups = {
 	.post_bfpt = gd25q256_post_bfpt,
 };
 
+static int gigadevice_read_sr2_late_init(struct spi_nor *nor)
+{
+	/*
+	 * The 1.8V GD25LB/GD55LB/GD55LF flashes set BFPT DWORD 15 QER to 001b
+	 * (BFPT_DWORD15_QER_SR2_BIT1_NO_1B_WR), which clears opcodes.read_sr2
+	 * during SFDP parsing. Per the datasheets, these parts do support
+	 * Read Status Register-2 (35h), which is required by SWP to read and
+	 * preserve non-volatile SR2 bits (CMP at S14, SRP1 at S8) when writing
+	 * SR1&2 via 2-byte WRSR (01h).
+	 */
+	nor->params->opcodes.read_sr2 = SPINOR_OP_RDCR;
+
+	return 0;
+}
+
+static const struct spi_nor_fixups gigadevice_read_sr2_fixups = {
+	.late_init = gigadevice_read_sr2_late_init,
+};
+
 static const struct flash_info gigadevice_nor_parts[] = {
 	{
 		.id = SNOR_ID(0xc8, 0x40, 0x15),
@@ -106,12 +125,22 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		.size = SZ_16M,
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		/*
+		 * GD25LB512MF / GD55LB01GF / GD55LB02GF / GD55LF01GF (1.8V):
+		 * SR1 bits S2-S5 are BP0-BP3 (4-bit BP), S6 (BP4) selects
+		 * Upper/Lower TB, and SR2 bit 6 (S14) is CMP.
+		 */
+		.id = SNOR_ID(0xc8, 0x60, 0x1a), /* gd25lb512mf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP |
+			 SPI_NOR_HAS_TB | SPI_NOR_TB_SR_BIT6 | SPI_NOR_HAS_CMP,
 	},
 };
 
 static const struct spi_nor_fixup gigadevice_fixups[] = {
 	{ .id = SNOR_ID(0xc8, 0x40, 0x19), .fixups = &gd25q256_fixups,
 	  .fixup_flags = SPI_NOR_4B_OPCODES },
+	{ .id = SNOR_ID(0xc8, 0x60, 0x1a), .fixups = &gigadevice_read_sr2_fixups },
 };
 
 const struct spi_nor_manufacturer spi_nor_gigadevice = {
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
