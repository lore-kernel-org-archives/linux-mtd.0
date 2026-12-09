Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C138B606A689
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 20:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8n+D5Fr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqNNfngc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=twpeX0l3Fos+7wgyPUuCivSRxn2vp81FYH5Hvfcgxxg=; b=e8n+D5FrctJIEGJM46u+zc8yU1
	2zmvGaV2V8AChBzAv3657Zlhed3u4SajaQ0iJTzmxj8zQqt6IYcuHSCr83up9jonpjIeFclVXCtN4
	8lx9yzRnRVb6swQzjFKTjoTqTDprqmLK8K8znPYIpTEM8mzPppPJ5ey8xgmpWdI/zEB21WIwERTzK
	z9ZaOfsKkiZCKrKxzc9fdxp/JxWST+gjaIEREwDmoZ1l4tBHD8H9v61omfTaXpflTjlOzC8ddj88F
	Yk+1EiFp38+qhY5Bz5zdusLwnrYF54ozq80kd9DKmynlnz/J4IYQwqwCRmh+uU3cTkM2VPvjF9I88
	J/0tUaSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbORf-0000000DGL4-02XH;
	Wed, 09 Dec 2026 20:39:23 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbORc-0000000DGKN-1gof
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 20:39:21 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8633b750a12so727448a34.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 12:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848759; x=1797453559; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
        b=DqNNfngc7nIukHTRytmDcRvBqJSzh4ehK7pdsQ4uzfYB+OO6heCzs2WqPu1dFoCvsw
         cMG9VLUtHgFfVXZsMOmrLhJkd1+mwB4PA1G1hAGs6gH2qkOo78xBnTrztcxkI5N2f+pp
         gqmcEivhToXqPRvwDfbKhU2AroyYs6yfgzZptxFLXjuFFzj3crI3K9GOc75LqtbiacI9
         aU06sZHPlvjrI58xzDoP69bAyDqWwfuOhRDfyXsiM03w5SwAQGoRqbJzJyJmbHqKDYhX
         XrQlMou075k/Co/CedNx/EWFsUTJ7AKqYjLgDM0I9ykhJmiA9CtBTvewz3ODrThZbOcl
         NFRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848759; x=1797453559;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JQQTW9LUi3W/A38GenLhjrk4pcgoQNlJiVvU1Dkkmz0=;
        b=pnt07G47ZYqm4VpApfpw251qqEZBqRqivBCNAZBIFsPiMoHACjfZvNDGzXnp9Squxh
         VHaOBfHIFCfe/eUyzsxDDW4uf5/A7AE//0UhpI14+Kblp1vNhwMQdj6J/dvYRbpxxInj
         XAchePbjBCy/UbWdVaeWrMy8yKscVk5I1qQhdvWCwuBhQXZwQT1KHYf67cnM329BNfDB
         iz7bWbGXfW/JV6+34QSysjbbaA+VgcPDPFcrK0yYIiIVwbto5Jx1xArK0ofAoIZ8VuNT
         i9UE4vDD+88H0cRtEDLyrTMzQri7Ugy3dX5bUIL/UPQq4l6UldxHiYJNK9vTVlvgVHJ0
         Knxw==
X-Gm-Message-State: APuU4Z/W7o6kvunUecw0SAND78N72lRSMyQ33tH00MGRGRRnA3nBPbxk
	yCfXmYwqLE34QUVCkQmrlWPLHAZ0XBF6rKIKe/usAKj1SLvTx6bkhg4vDgL6iwHj
X-Gm-Gg: AZFdTZdDjKKAGh3D6KfGiA8bxb8L5zhsylBqU5KqopwjLStnDHTgJBTRkg3cRdbWLPA
	ffMazh7inp9Rl0G0Tq6tvl3J7XsRk3wmRAIqyJQJvTU6Qop5KxoQgsBDWbdBI1pZfTvAHrw3Kwz
	1F1hUVDMIfzTOuO3by9AiX0xqoutm17TWOv5UVjE7uE5nkd5cb+5AmG/Ud5fkPbcLS1bt/GyNyH
	8o3RTADnwxsYpmJR4xQRmNBGNKuONtf/DfFRFeOOtU5TbAcQomVUY+q1bgIk/FRPZvNVtKAuLB+
	Ys8LnP0SWwqqiXbfR8jcrwLLoYxI4i1SW5Z9ZtVLH5URfCmRzSUzgqX6qAsQiBDvu5QiTWsTRiM
	tgvdbyotLU+XTrcgwA23ebZIwUorYfPL5EN+F/paX91H1Vt8ga7miQppT4dZXjo04qsmd5v9T/U
	Ru5JUu+NRIK5/iM9hCyb6sAWla2a0zz6px2oBgNCIi1i0Re5fCcmmoLLbAmJDYg+2KdFSvzGj6K
	Wv9R8eFDlUI5mZ4ugRNo1krCDG51v9r/0OBb9N/NsG4GrX6JHNAHQj2iy7hplEcgPVohPmRE5WS
	GEjBoNlAldQHHL2eRgNWv8bwchmgnFjfMB9YynavTxhBRFFRFMFnAdl+FYyTZBrvAmMdXeHtAzQ
	liEHXvCmJBbzcH3qprsG3qA6JHggTZs1TdINCCuX8XCVfGGdbKWYgEE7yAVA4Ovd8IQl1Coth22
	aBxiydfmxPupRPKuNgyqJ3/7xTbpd5aTbT8ysJymHMPiqeUSX2tFOYEA==
X-Received: by 2002:a05:6830:264b:b0:82a:bf47:a080 with SMTP id 46e09a7af769-8643c526437mr2987037a34.27.1796848759050;
        Wed, 09 Dec 2026 12:39:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98851csm3543259a34.23.2026.12.09.12.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:39:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 13:39:05 -0700
Subject: [PATCH] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQrCMBCF4auUWTvQxFRSryIu0nRsRjCVTAxC6
 d0ddfnB438bCBUmgXO3QaHGwmtWmEMHMYW8EPKsBtvbk7H9iPKaHlyxrpJ4Cljj4HNbjByTLrE
 ZNHN0zoXRD96CZp6Fbvz+XVyuf2vjTrF+u7DvH80pUImEAAAA
X-Change-ID: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-1dc444a98582
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_123920_454032_8EFF79D6 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
derives for it. Data written with the previous layout can then fail to
read back.

These five bytes describe the density and organization of the chip,
which are the same across generations; the process node is only
encoded in the sixth byte. Match all eight bytes the TC58NVG1S3H
returns, as most other Toshiba entries do, so that other chips are
decoded as before.

Fixes: 0ee27d8e4c99 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_ids.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_ids.c
index 9b2dd246398f..ca1162ea761b 100644
--- a/drivers/mtd/nand/raw/nand_ids.c
+++ b/drivers/mtd/nand/raw/nand_ids.c
@@ -30,8 +30,8 @@ struct nand_flash_dev nand_flash_ids[] = {
 		{ .id = {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00} },
 		  SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512), },
 	{"TC58NVG1S3H 2G 3.3V 8-bit",
-		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76} },
-		  SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_512) },
+		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76, 0x16, 0x08, 0x00} },
+		  SZ_2K, SZ_256, SZ_128K, 0, 8, 128, NAND_ECC_INFO(8, SZ_512) },
 	{"TC58NVG2S0F 4G 3.3V 8-bit",
 		{ .id = {0x98, 0xdc, 0x90, 0x26, 0x76, 0x15, 0x01, 0x08} },
 		  SZ_4K, SZ_512, SZ_256K, 0, 8, 224, NAND_ECC_INFO(4, SZ_512) },

---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-1dc444a98582

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
