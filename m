Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE730606A33F
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 07:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I3u1YiAd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKu5azH/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HtTptTAVR3WqB0gI5LdWjY8un4P34H/WseAxP0GOC1s=; b=I3u1YiAdLIsAS+PQBGGiZB2M7g
	/wtB2In/NdCjvyZyEf+53/8ReHOi3lY6BjGJ0wC913C/FL3vwZh7BVj+R0S6+mpzwImeJ+w2iksE4
	++ZVZ4gjIGSNdrDmt3GaUqo+f+EgfvmZz5USr2KdV9UQkKlVe/QkUncbclyNlVAtvWwXFFnrWf4M+
	z4hEHvaHs4PFhbC0EaALfkIRxJvVKRpRtOvaNR08NSlUKrLIV1IEa8bahQYh9gTvzhfLgNPBhJEYl
	2/U+E5B5P4NSid6egeuAMi6Wd/g+HhxwxwE6LsUk9691pYqRTYOhq9IbhSLgnsKf4OKS4VwXh+DGF
	Kp7fQ83w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYI5T-00000006sY8-2fyH;
	Tue, 01 Dec 2026 07:15:39 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYI5K-00000006sXZ-2RZo
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 07:15:31 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386d822a548so723480eec.0
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 23:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109329; x=1796714129; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yD2LieBDNOE2qFzbR5ORA2DRGXbir0sLO1h87YHzRXg=;
        b=AKu5azH/wtvIdDtfFKQ7/TNML4osHXx0JNRZLPdovE6bxeobdMpYZaYVs+gFYOpfCl
         i6VD5Zk2I804L8hthQEsthS3zTKkQ9JIHGNid5yOmbL8XZeRN8A3V0ORH23NHsKk7kpM
         v4ZXSoiCytXYvIV8ztMeFjWMO3QBe4UuvzwEdGXPfbAViP4f5A5ijr64U3D2J66o4tLI
         NVJz4LoKQ0M28mavt4jEQ3gVqkLoAHQOfDFTIM29ruZ4jeL31bLcun4xGxGYSjjXlJSR
         IHv+B6JEAr0ErHrc5odHsomT/XH5HKrxejSPtHI21ObGFcMo73d4yWF2+3eCGFllmpuX
         SIOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109329; x=1796714129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yD2LieBDNOE2qFzbR5ORA2DRGXbir0sLO1h87YHzRXg=;
        b=yztnDaI3DnFleODjfHwOSCtcQY5S++iXw7qW5FLBIhu3zwr+kzL+kjm60SVeJanPu9
         4fL7wGSJ9jAwAyi/Xhsy9YL/TY4UdsJaJ8ruhepdC47ZEjioTKV4g1Yid9bZHHJ/bGTf
         Pnh3rCkmXtOHX4hegOHwocS3Uv3uEFQM36HclQnMPNSsLNFd1VR9ixr5FbxpAods+vOV
         5ct7Jzn3Vn0FuSQzD+Bp0IuJEmvui0wy/Ylw+ssWSQplFmTMsQ6LEIeSgw75119KjktN
         c6ri3FVkAZah2yi+8V9YcUdW3ufNWMYGDaIbBAl7AwI4T/uwwFAjeZe5MwzOL+EeQQbL
         vicg==
X-Forwarded-Encrypted: i=1; AL+hErF5sebqofeO5N08Q3hvjrrTjBLPYe/HQqblt9xR/+g70nub9HYNP83tF5vVXXXsagxbcY33PAhy3/g=@lists.infradead.org
X-Gm-Message-State: APuU4Z9JpRfmmXtgXfZ7oB/z2QalCMj9v7v6z5D80xph29E8ebg7Uy11
	yiIicgWY1iyTotatviNH7DVzs1NSO2Av7ch7BKbtlhETxQlHR9+XQFyX
X-Gm-Gg: AZFdTZf5NtfLfGY2t5o3TPoLG8Ay1WYWXKDpspiXnRrU31UJXfUgdxOOV++RxknKfN0
	W39s2HvEShQHOPvqZ+oMgLDsOLd3QIFx1PRemOOZakJfxZ8fDzC1Sy8PK3nXUzTYRP0tU3mPIhG
	vewJ3LST9/fMGllv6x/62Q6AK5FKapsvhJT6sLWlcyv/Hf8lW33CMNg8cdtNJlzO95hfcdICY0q
	s0qEjv8DbCiAprpdWEh4u34mhY6F+yyclfA6wnfq9s4GyCCKRNwYmIr5FygbHAa2FN+Ygdw1ZCR
	V4dPCykw5X4CcE2qJzGmdcZT9NO/RtiMFAjARGvK0yUWRxSUpnkhvK7quJ/FRUdOCh+o0fhtD2j
	2BDrNn/wzN4ILfvCznyfHpT9m58eZTfHGOP/6XhS8VY2JWz0XYriUUAc8oflGF80SvfcbNzfKt1
	EOVrfFylppMxAqngCH1QsOl4ss5UAujaDf0Gd9/pVFIVETN1L2DSG8JDuxZMKHrya5cG0vslZBb
	HdqFdV+JAxWq3ALYjYwY29V86Uz6JguGhjEIqXH/l1mU8CzfNXRFKJLA/S5Zx/pL6O1vjwkEyVx
	Cy1heNa3VOiBGED+ptjT7thwg190TJohjmwJqMeUpTlA5yy8ulEQeKY8+qKfHosBmjKNhxoUUM+
	ovjHxmUe7ZjKXnwy3KU33OH4=
X-Received: by 2002:a05:7301:6187:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-386a8e0b29dmr46256353eec.0.1796109329345;
        Mon, 30 Nov 2026 23:15:29 -0800 (PST)
Received: from ngs-Inspiron-7586.nsolanki.uk ([2406:7400:10a:2b04:30f1:f568:da09:9faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm129847830eec.10.2026.11.30.23.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:15:28 -0800 (PST)
From: Naresh Solanki <naresh.solanki.2011@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Naresh Solanki <naresh.solanki.2011@gmail.com>
Subject: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to s25fl064k
Date: Tue,  1 Dec 2026 12:45:21 +0530
Message-ID: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_231530_625675_28C1793D 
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The s25fl064k entry also matches the Winbond W25Q64, which has the same
ID. Both protect blocks with the BP0-2 and TB bits of the status
register. Commit 3b1fba74306b ("mtd: spi-nor: winbond: W25Q64JV-Q/N:
Fill locking information") set SPI_NOR_HAS_LOCK and SPI_NOR_HAS_TB on
the winbond w25q64 entry, but that entry is never used for this ID, as
the spansion table is searched first. Set both flags on the s25fl064k
entry too.

Without SPI_NOR_HAS_LOCK the block protection is never cleared, so on a
W25Q64 that ships fully protected, erases and writes silently fail.

Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
---
Tested on a Tenda AC10 V5 router (Siflower SF19A2890, Winbond W25Q64,
OpenWrt with a 6.18 kernel). The flash ships with BP2-0 = 111: without
this patch every erase and write to it is silently ignored. With it,
the protection is cleared at probe (the BP bits are non-volatile, so
with CONFIG_MTD_SPI_NOR_SWP_DISABLE), and sysupgrade and the JFFS2
overlay work.

$ cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
ef4017
$ cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
spansion
$ cat /sys/bus/spi/devices/spi0.0/spi-nor/partname
s25fl064k
$ sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
ad4c59a94e6205cf237f8734d01ca45d67d34ed35404b364595ff420b6259d32
$ hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
00000000  53 46 44 50 05 01 00 ff  00 05 01 10 80 00 00 ff  |SFDP............|
00000010  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
*
00000080  e5 20 f9 ff ff ff ff 03  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
00000090  fe ff ff ff ff ff 00 00  ff ff 40 eb 0c 20 0f 52  |..........@.. .R|
000000a0  10 d8 00 00 36 02 a6 00  82 ea 14 c4 e9 63 76 33  |....6........cv3|
000000b0  7a 75 7a 75 f7 a2 d5 5c  19 f7 4d ff e9 30 f8 80  |zuzu...\..M..0..|
000000c0

 drivers/mtd/spi-nor/spansion.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index b1b14ed..9712ed3 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -1065,6 +1065,7 @@ static const struct flash_info spansion_nor_parts[] = {
 		.id = SNOR_ID(0xef, 0x40, 0x17),
 		.name = "s25fl064k",
 		.size = SZ_8M,
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
 	}
 };
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
