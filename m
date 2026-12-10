Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F21606A32D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q5dCuW7V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7R3m6hX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CPPctiGJTd12Dl+q7zbtUKf21HY7KiLXTVqCF6Oa8DE=; b=q5dCuW7Vp17Qd95BJnV/En9kZl
	wfp1sEO/ZF4okeuUTKkwO89Wb2T76GkGWZE/FnlIOUVzMktjPtp60muVF0rxQqPI7PdVY5ueJqeBl
	R4v2Xo5tpPymxFDDFKXe7thYu1m506q6CfQXR8gl7pR/I+x0o+tco5BOpe5/q5yvokKxHCv0KCuMs
	w/wTEA5ewkBH2kvYwnTGAqmmG5G+a+6zDEcgynqITY88//GpdQtx93bbZ3DVF2aowBWxAi3C9/X3c
	PfTAQ/wof/zG1AC4daT30uoTtLrj14lS5a8JqAa0bHb6siHQe1SyyAeL2PW8e9uGzi9EtUGHEr6QA
	MLK0QyVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfRb-0000000FaFp-3CIu;
	Thu, 10 Dec 2026 14:48:27 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfRY-0000000FaEo-3BId
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 14:48:26 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-3861d608cdcso357406eec.3
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 06:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914104; x=1797518904; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uIPJcP4cpmRvRVQ+NEh1/aGI3zO+G2Xn0KWNjLGkhos=;
        b=z7R3m6hX6431XsZ8EhFSKvMTc5qyK/b5L/82KxIDxST82U8AT/mOxHiKD7Q67LRMvU
         WgCEpnDgLMbhVctYKjsMrVd5w2/pX7/UtxJDeVF/od6hfq1rPV/5xE0jbeVBdx8ikIAZ
         WCJez6Tk01q5kyXXTHA9kVx3RAn37ajHNw1DjiNSSxPKwD8lfH4jLYFy/M1JdvwLoAxI
         4191GFYB/UhOqR+rq+WSYEuztURiov9RgV6PW89qLsQ7xKxtdc5u0x7hAfmDu7hncfW1
         UhqygJlG5WFNPAHXmqeP7SVN6nhoUYZn4iV9YI/VD9nuAQp2YBS27+7FyTlr+NZ7E+Oc
         8N8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914104; x=1797518904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIPJcP4cpmRvRVQ+NEh1/aGI3zO+G2Xn0KWNjLGkhos=;
        b=EM+B/YaOHGaTazdhSCcrq87m/E1ly2YNemq7R2kJEy+9c/P+fq8TPua3C8KsfgVpMa
         XvxEmyDu8ivFeU8v4FvJ/tVFDPJV5UP8glLhM344sM3nPcN45CTJoN6c2O6PD1Ch8tvz
         831W0RFLoKbetsQIJQDNwnp0If+sF0aAku+3y9Qz8bGoAAlspSC1SQQ9wIUWbpSB0pde
         +Hh4G6MBhCq6Zbl/R1VcG5r/KOH//W752pHSYsnevaBm9khe+EadfoGpN1X64kjadX5S
         Ani0QPBWp3tSssLi63yzDrhbEaRu2mgfZ9W91hLXZA2v98gw2v56pCc7Wt8AF6rd2NTy
         CuJQ==
X-Forwarded-Encrypted: i=1; AL+hErFddqgNIOOQKJAtJsLa6wtnew4CguT5i7u1tigvvOjQdWdvtUrtkaUV3TUrPxinePrvFsOwOpZ6v+Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uGb58IXeLGyFVlPu+z1YYi4bhddN09b7ZfoJf+wHsljCNiqHNV9
	knk4DQPV1OhxY+/b7JE3kSYGhH9pLdjEKibdWK5/aFkFWU3ARZCIfh5nxItI0rgxWiY=
X-Gm-Gg: AZFdTZcK0CeNAwGd2EgSxJF3zL1AUrPlgxyMx1ZxWiW2z2/HpJy48Nxk4OiwQmfZhhB
	948YR7vYjtQO5pGE5s8Ieh7i3H8V6YMPsXc+UsRe2jxa1Iq7D83/m9sz4F8Jcr6E5UNFD/ay1L0
	8pbvaAuO3FfCrdlVakGerAysFH8veuAy7XVeUjgb+llOu3qBxfDVIre54htFpaueJi1bhe/yF2n
	pQ9ny8PgSdGPBhNSlBRQL3Y7NKU1PJ5Bo3dg2fc6gt/wA4bz+Ro7hnZXkj3/Zx/mVLcDjVpcwza
	BO2u8VfdOZqaPDnxtr78b6rWRdC3slGAD8KaKlUutERMww0f5kp3FTmlyk6AJa5tSKCodNLnnlM
	5fWMzMPHIbyoV/JZ37nufHNjW43NIpwj+97pFuGpzX5aKJsHTOHiijxCjMPqFJkziKqIG7pb8jA
	K9EnevDY0iF8njVW2fzcnglUGFOa1fAt4p4YJt1jD0ZhgUr0FCYxTkIBYe5miOmFZNSjnmqX2jj
	WKstHym9hygnvVjSuMAXrcRWQrF3vcdPDJBzTX/EXlpp23sIkt29SxiVXtYlfjse/WrY96bH+i1
	QQDgABeZFqqS8iP0ZRqH0yTCFBtHZcHFReuqOTyEfjZc6uy5TexbzFozv7nr/6ltx1s1hPZdBdU
	BJXiumrq7IGLFtp+lHUCi6KA=
X-Received: by 2002:a05:7300:f897:b0:386:a698:6755 with SMTP id 5a478bee46e88-389c33c166fmr6923958eec.0.1796914103359;
        Thu, 10 Dec 2026 06:48:23 -0800 (PST)
Received: from ngs-Inspiron-7586.nsolanki.uk ([2406:7400:10a:2b04:1bca:bbdc:1076:6626])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm19793307eec.16.2026.12.10.06.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:48:22 -0800 (PST)
From: Naresh Solanki <naresh.solanki.2011@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate s25fl064k entry
Date: Thu, 10 Dec 2026 20:18:15 +0530
Message-ID: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_064824_799610_4F982420 
X-CRM114-Status: GOOD (  15.87  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S25FL064K uses the Winbond manufacturer ID and has the same JEDEC
ID as the W25Q64, ef4017. Its data sheet (Spansion S25FL064K_00,
revision 03) also shows the same status registers: BP0-2, TB and SEC in
SR1, CMP in bit 6 of SR2, and it supports Quad Page Program (32h).

The spansion table is searched before the winbond one, so ef4017 always
matches s25fl064k, and the w25q64 entry, which has the locking
information since commit 3b1fba74306b ("mtd: spi-nor: winbond:
W25Q64JV-Q/N: Fill locking information"), is never used. As s25fl064k
has no SPI_NOR_HAS_LOCK, the block protection is never cleared, so on a
W25Q64 that ships fully protected, erases and writes silently fail.

Remove the s25fl064k entry so that ef4017 matches w25q64, whose flags
also fit the S25FL064K. Keep "s25fl064k" in spi_nor_dev_ids[] for DTs
that use it without "jedec,spi-nor": when the name has no flash_info
entry, spi_nor_get_flash_info() falls back to the JEDEC ID.

The flash is now reported as winbond w25q64 instead of spansion
s25fl064k in sysfs.

Suggested-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>
Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
---
Changes in v2:
- Remove the s25fl064k entry instead of adding flags to it (Takahiro)
- v1: https://lore.kernel.org/all/20261201071521.216993-1-naresh.solanki.2011@gmail.com/

Data sheet: Spansion S25FL064K_00, revision 03, July 13, 2011 (Figures
6.1 and 6.2, section 7.18, Tables 7.1 and 7.2). A copy is linked from
https://dtsheet.com/model/3255399

Tested on a Tenda AC10 V5 (Winbond W25Q64) with a 6.18 kernel, using
this patch and the w25q64 flags from 3b1fba74306b without
SPI_NOR_HAS_CMP, which 6.18 doesn't have. The flash is detected as
winbond w25q64 with HAS_LOCK, MEMISLOCKED works on it, and the JFFS2
overlay is erased, written and kept across reboots. The block
protection had already been cleared by v1, so clearing it at probe is
not tested again, and writes use 1S-1S-1S, so Quad PP is not used.
Also build-tested (W=1) on spi-nor/next.

s25fl004k, s25fl008k and s25fl016k also use Winbond IDs; I left them
alone as I have no hardware to check them.

 drivers/mtd/spi-nor/spansion.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index b1b14ed..59a3c73 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -1061,11 +1061,6 @@ static const struct flash_info spansion_nor_parts[] = {
 		.name = "s25fl016k",
 		.size = SZ_2M,
 		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
-	}, {
-		.id = SNOR_ID(0xef, 0x40, 0x17),
-		.name = "s25fl064k",
-		.size = SZ_8M,
-		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
 	}
 };
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
