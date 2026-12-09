Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729B5606A6A1
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OmId9Xso;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xU0ueOM8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S3EHwkSgJY5cSg3CVmOHHULraebI+EuV5bFS9MjwUNk=; b=OmId9Xso+3AAAGGe8ryqEf6W5K
	M35CONBvZYic4URx0PzyhtFsnYuMkZxY51vcffTFCuWorF6p34XMuuHhLblEP2OofVV2ZNfw6edEx
	Kcpm7u7j3+ENuBu4Qj/gy9N8YakMLZXhisjCAAfZjtCeDkFFNB4VyRVwVHsyUcDL0J9OtN8yF5NHD
	ZJY/o8T2ooElhm27OGuGRKLTJPQw1s0w5jqRRA/GR3BPot44BrLS53jm1AUfgX3tMCZ6GbmMW6uCg
	wldNR8cxYngCjF2gLzTlu2r8cWlVwAhisF/XPl67UNHIofPx/6wFnZLsMOcnp0smOqqnnekgvv/06
	HnmHIrhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDE9-0000000BGrk-0QiB;
	Wed, 09 Dec 2026 08:40:41 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDN-0000000BGf8-1VXk
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:40:10 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8dfd7870927so423880b3a.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805592; x=1797410392; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OgBr17dfInv627zynWGhx2t0jerma7UjPLuQrbvdSOk=;
        b=xU0ueOM8ZTN/zARLS8BwLWDoSNwzVYQUON+d4lnlKdNMrvTxKo3lBXJdqpZvp0pkZF
         u3ANB+DJuQrSHWU9L+glW7PspFQibSGNC7lka5V3+MFDW+kDdnhrKy5pDrKJH7wggyi1
         ipLE/K9E4N+ZAcC8ZAUyppFpEs/nuIPcLw9BR8kuSiiv5dQmLTrH7GXZHI96xsKfDumr
         L3+vQXK0Ueed1+p0y/RpvR/zVXkbHMO7SWsPMg4FfEYBhuVD+kPUVF2+ySZuC4cKUefR
         ClvARcWyxI0VIfkeR/TF0upzdnVOG2rR2YaRR//NLuBqgT9sFvSPiR+4cTOQPxfRD0WS
         eWuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805592; x=1797410392;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OgBr17dfInv627zynWGhx2t0jerma7UjPLuQrbvdSOk=;
        b=ESWGtav4uplXUMvtqmL8QjnKZMxRhE0tmXRcBtS9gQAPBqLT96HVRGXdK11O1BTJwK
         8AjDLIPAfFjp9t0d+5O2f9JrA5PAefYkBNrKmpkmf67XEtKEvQa7Z9SZMWXBXGtpgnoU
         OLpD4N91cv2TqqwEUTLFhXuL+DEokLqE/PCu9TWSC+9MqGk46q2sSnvx5BA4BTF7jIKD
         23CMeG5bMIQtYEcM5c4hIZYgmfGMpUVnxzZqJEkJaGFqzZcDp0++Rc2ppYO+dJpPamgX
         L+KIOkUKRDq/UlQwsi/DweBOirKN/piGaYhtYiymGMGA5kx0G3NKK8HyZ0Bd5bFEEQiJ
         mH0g==
X-Forwarded-Encrypted: i=1; AL+hErE1IOUJjSXV2QBZRb+2qesiMVmKGtWAGOnlTG7iXSePnnMr+xQO7njMj+V6tru9a7XpMzcNO5T1fu0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGSM3is8jZJuihYtGS+hketWmkUur/aCuRIn6RxrQJDCNYeA1Ao
	oLT917hh/tw82pfejF09HFLD3y+5kTJFsbXNsNh3Q73tsfCZWRdu2tKb
X-Gm-Gg: AZFdTZdu1cwuvC3kDJp95KziaySVsAoYltY+d72u1yD0BiStF8MahShkoZAMq3YJW9G
	10HzGM/c7geuhPJjXl0hJI4j3d483isf+6IBNxv5eign8Yj7ysQhc1IdbD4dqOFYng+OLxBGOeq
	xL6oHDuXQGblzyk4ym+oR7CuHYvjLMyWmh6w+X91jbbHhPzszmWZeQC30iJbMQtjNDld1UwGqj8
	v8pfNfKghiXtX34wrARWUMucJrbZAtqv/2a/mte3/W3l0/6/OXKC6APstwMBSI0Oo8wEwszOqwi
	RB7HBYUgELzK/pRXtU9buPtbA4FGmJ4UuYjJtZKAnuM8NH5/tiINWHgjXYdXicLD2SctgU1+9+a
	UQwTzolmgEnO5ek/hG5Wpe529y1Ds2zjXb+u/aMmV9GVBn83vz/HHsaN5p+6QiBfhNUhmHjRA3Y
	CprPOF6NBWHZKSyjVlA/sCDu9x4PDolObR8d/vKsWd0u+pwXXdn6+wexiwkdgjlasplqUVmc7dM
	QaEGmKQxW2LVn7gtNsInPEuatGCwoZrjU35TE1O2Uo+cT3qJwW/6jmQjgPhWqEl7Qk9iFJQIW3q
	H+ba7dGgHjb6pSRu0diOIM5a5QPR55aG
X-Received: by 2002:a05:6a00:18a1:b0:8e0:632:bf4 with SMTP id d2e1a72fcca58-8e4fa61f4e6mr2482474b3a.3.1796805592483;
        Wed, 09 Dec 2026 00:39:52 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17b1f2sm1255668b3a.34.2026.12.09.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:39:52 -0800 (PST)
Date: Wed, 9 Dec 2026 16:39:45 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 4/9] mtd: spi-nor: gigadevice: Add support for gd55b02gf
Message-ID: <axkT0dmtNw4CVnsZ@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_004008_662466_A6F1F7AC 
X-CRM114-Status: GOOD (  15.47  )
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

Add a flash_info entry for the GigaDevice GD55B02GF (256 MiB, 3.3V)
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

This flash (GD55B02GF) is populated on the ASPEED AST2700 EVB board
and was tested at 50 MHz using the "aspeed,ast2700-fmc" SPI controller.

Test log:

root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
c8401c
root@ast2700-a1:~# cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
gigadevice
root@ast2700-a1:~# hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 06 01 02 ff  00 06 01 10 30 00 00 ff  |SFDP........0...|
00000010  c8 00 01 03 90 00 00 ff  84 00 01 02 c0 00 00 ff  |................|
00000020  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
00000030  e5 20 f3 ff ff ff ff 7f  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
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
root@ast2700-a1:~# sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
450bcdb73ecde4913e7893a0390f052843080c2e5d252258f193dfad840be139  /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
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
id		c8 40 1c c8 40 1c
size		256 MiB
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
2097152 bytes (2.0MB) copied, 0.035210 seconds, 56.8MB/s
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# hexdump spi_read
0000000 ffff ffff ffff ffff ffff ffff ffff ffff
*
0200000
root@ast2700-a1:~# sha256sum spi_read
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x08000000 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_read
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_test
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
4bda3a28f4ffe603c0ec1258c0034d65a1a0d35ab7bd523a834608adabf03cc5  spi_read
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_test
root@ast2700-a1:~# mtd_debug info /dev/mtd0
mtd.type = MTD_NORFLASH
mtd.flags = MTD_CAP_NORFLASH
mtd.size = 268435456 (256M)
mtd.erasesize = 65536 (64K)
mtd.writesize = 1 
mtd.oobsize = 0 
regions = 0
root@ast2700-a1:~# alias show_sectors='grep -A4 "locked sectors" /sys/kernel/debug/spi-nor/spi0.0/params'
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x10000000
Lock status: unlocked
Return code: 0
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x08000000 2097152 spi_test
Copied 2097152 bytes from spi_test to address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_read
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_test
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# flash_lock -l /dev/mtd0
root@ast2700-a1:~# flash_lock -i /dev/mtd0
Device: /dev/mtd0
Start: 0
Len: 0x10000000
Lock status: locked
Return code: 1
root@ast2700-a1:~# mtd_debug erase /dev/mtd0 0x08000000 2097152
Erased 2097152 bytes from address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read
Copied 2097152 bytes from address 0x08000000 in flash to spi_read
root@ast2700-a1:~# sha256sum spi*
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_read
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_test
root@ast2700-a1:~# dd if=/dev/urandom of=./spi_test2 bs=1M count=2
2+0 records in
2+0 records out
2097152 bytes (2.0MB) copied, 0.035133 seconds, 56.9MB/s
root@ast2700-a1:~# mtd_debug write /dev/mtd0 0x08000000 2097152 spi_test2
Copied 2097152 bytes from spi_test2 to address 0x08000000 in flash
root@ast2700-a1:~# mtd_debug read /dev/mtd0 0x08000000 2097152 spi_read2
Copied 2097152 bytes from address 0x08000000 in flash to spi_read2
root@ast2700-a1:~# sha256sum spi*
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_read
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_read2
ea3c55c3a50c1637c039c7c8d00fbc39958ee89a3c05280cb2b17887cfac90f7  spi_test
30116001c726fd50af9e61008866fce54bb04d14642831b9841e5ef6babfdce9  spi_test2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff |   locked | 4096
root@ast2700-a1:~# flash_lock -u /dev/mtd0
flash_lock: error!: could not unlock device: /dev/mtd0

            error 5 (Input/output error)
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0x0ffe0000 2
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffdffff | unlocked | 4094
 0ffe0000-0fffffff |   locked | 2
root@ast2700-a1:~# flash_lock -u /dev/mtd0 0x0ffe0000 1
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0ffeffff | unlocked | 4095
 0fff0000-0fffffff |   locked | 1
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# flash_lock -l /dev/mtd0 0x0f800000 128
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0f7fffff | unlocked | 3968
 0f800000-0fffffff |   locked | 128
root@ast2700-a1:~# flash_lock -u /dev/mtd0
root@ast2700-a1:~# show_sectors
locked sectors
 region (in hex)   | status   | #sectors
 ------------------+----------+---------
 00000000-0fffffff | unlocked | 4096
root@ast2700-a1:~# rm -f spi_test spi_test2 spi_read spi_read2

 drivers/mtd/spi-nor/gigadevice.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/spi-nor/gigadevice.c b/drivers/mtd/spi-nor/gigadevice.c
index beb55060eb35..7433177f6536 100644
--- a/drivers/mtd/spi-nor/gigadevice.c
+++ b/drivers/mtd/spi-nor/gigadevice.c
@@ -77,6 +77,9 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	}, {
 		.id = SNOR_ID(0xc8, 0x40, 0x1b), /* gd55b01gf */
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
+	}, {
+		.id = SNOR_ID(0xc8, 0x40, 0x1c), /* gd55b02gf */
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP,
 	}, {
 		.id = SNOR_ID(0xc8, 0x60, 0x16),
 		.name = "gd25lq32",
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
