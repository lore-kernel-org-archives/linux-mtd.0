Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF4A606A337
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 06:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=axQwzweH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0/ILsSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YpltYCRPaEOfOd6DVrdx6ZZsvM8cZ0KRvCDPmwbbQ2U=; b=axQwzweHg9Cl2dDitc6ilGcspd
	wmuULqce1hsnLISyQaxU9XoBs7XSahKu1j7Amgcp8F5xHLquvjXFiAR259O36RPynwTW/zDhSwRwh
	MAFfznscuAe9136FxmTrVNCj4w9LTFniT9y29RvZWlQ833em90yML/hSNyBHbQoTiCZAFbG2WPMu/
	aRDx+WWIJpWfvnwsK0B579W84jZ9sAMWUq0TKZsQswB1AhdTHgNIsy5s5LFBv/i0IQFUIPRgfRx7O
	zcqSUZZYrQLUXEt1DWqquyac2kkrxwkC05LEW4JH2yyjuE6yUMaFESuYPPnSNukf06iK0Du7Yw/vp
	eKr3vPgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjeX-000000025xZ-2EeN;
	Sat, 05 Dec 2026 06:53:49 +0000
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjeT-000000025wP-02Ki
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 06:53:46 +0000
Received: by mail-oi1-x22e.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1034425b6e.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 22:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453624; x=1797058424; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
        b=T0/ILsSouhzV3018zG26xIB3u9Yr1aPYwTMYyb6+HRZqjupqUdC0sVDgsyRORc3N+6
         lQpQhX1CLSFXnfJFUJTeG3WJkRjgBUm9sThqYjthwW6Cubw+KbqdHkSMDjdjVdO76VML
         tFN9wWhOKx3mLBrixFCnaog6x9qT3rk0/eong7sJs/ewYsa9qgCBsZIV3mdyIDnQxmDA
         C1KiUgodiPASJoENzempFsJZxxfXQk/oTCUPfHNnYk2meeSVCuUvU5MmxrLSkg3wv0cS
         yonZj4GxYnA9uQF9bVjrbMTNCQsrwPCgYPF/NVYr28dcTUv8Q1DrKNno0tTo3VpFVw12
         hK8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453624; x=1797058424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2Yx7vcDn/FT5s3Nw7QdK48m77ih/odroaZng2tYFOA=;
        b=YBU56ovXU2CAL/eWtj+mHtn1qLe3Lm8U9jWA1DSTW82Ee5jizplF+P//ggZbLx4Ads
         rUD+d1PyG6pS0BzrtO85+XVPDMyLu9yhAMEitUb/HIyki9uLDtp5f7mHpy/Zy3+wDe8l
         NYMrpx8O/bbtcrY5H34zbwOhVx5K6xmF5L4hT/4K88Z1mHEZ5k3cyXdstOw682olK3WG
         xqTHoveAub6jyDOt3ABFV2ViTOMpHQLRff29b8x03MBFlD4G1gAnbiviIpcycVSQogON
         LPSxHE392diGI8xg3roQu1LtfmX7c2CI0qBrk/CJzAUF019wQstm8FUF+k+Teh2MBpUe
         rcuQ==
X-Gm-Message-State: APuU4Z+uVvsHjjfi+Cw7mmiqigwQa2JPDV8tqDBSe4MMqoLCngq6isH0
	sDh7QHYj1dCVMix/D+fS8+lG/0wXJMB7bIT+ubj3JR3yBFsoia7qmW0c
X-Gm-Gg: AZFdTZcjIfz/xXOx6CauYJZLZ/huIzBX4QqPDPFQOz3z191Dpx5gNf1GEYj3M4Nk8nL
	NdHJaZanT85Oygs2jPmboXxo7O/y5f139nPvtSh+HZ9WrKTfRYjkleJlkMd+9aE3dOoguTn5F3I
	07I+9sM2sJh3Lq3RnX6u+YOQEkfwFFNemffYO+372n8TPaJXuAGjAcC6zYNOW7NmsEH7LBFPRER
	Ly98ZvXZXETmuc+AZdoPjCFatLpQUs/fulzvPQ468ImLy6+WSRJpFy6NdnXabguDKhIwYSQocr+
	RWe65DAkYqTCQ/jIndlVTE5Cd53iY+IW8Vxj+SnHSn+use684iOGvqL95Zt0m26yBSUQYfOR+fg
	pNDIV1G17QYD8P6/mjmbKz4d73gQ23gGi/Duri1T6IGJ1AilwNnrSJ4L0L72TyXaBH42ETLVe/z
	0EdI+g34kvw8//zuQ8VHhdOlo5SbYfp7BGaau8EjpQf4Mvek6o8eDu3ow+C0t/nndJqdLKaIsTF
	BoPUfKN380Ejbs4X6wPCexBJ+3mlaUjyYF/kReqhcZcOFvp7Sn0jyjdyl6/KpNjomBZdUInfuBj
	ux6yO81EyM7Z/kWvsUBWsMC68gWgOP2e5K0VDeqgzKGitmxJ5TEtYc31UDfkjUYKZMYzBAJxyrD
	TprVFayk3eoQiZ6xyiArOvC9F4B2iHhpNGtLtqpeNczPQVY8J0+UfV2qJ43Vk0fLThEj0fT1aVA
	iuwj2qLw7QXwn0rRpDRFHt9afIOrrVNzQAYeydJveeDg4DlZCYQVtIlCU=
X-Received: by 2002:a05:6808:4fca:b0:57e:78df:c210 with SMTP id 5614622812f47-57f2071beaamr5136363b6e.29.1796453623954;
        Fri, 04 Dec 2026 22:53:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 23:53:33 -0700
Subject: [PATCH 1/2] mtd: onenand: limit the last spare-area read to the
 remaining bytes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-1-6c68634d239b@gmail.com>
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225345_092674_F14527B7 
X-CRM114-Status: GOOD (  11.33  )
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

An OOB-only read spanning pages can copy and report a full spare area
for a final partial page. Each iteration limits the transfer by the
original request length rather than the bytes still outstanding.

Track the total in size_t and bound each copy by the remaining length.

Fixes: cd5f6346bc28 ("[MTD] Add initial support for OneNAND flash chips")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index bca5a3bebd41..810966b75aa4 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1346,8 +1346,8 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 {
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
-	int read = 0, thislen, column, oobsize;
-	size_t len = ops->ooblen;
+	int thislen, column, oobsize;
+	size_t read = 0, len = ops->ooblen;
 	unsigned int mode = ops->mode;
 	u_char *buf = ops->oobbuf;
 	int ret = 0, readcmd;
@@ -1380,8 +1380,7 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 	while (read < len) {
 		cond_resched();
 
-		thislen = oobsize - column;
-		thislen = min_t(int, thislen, len);
+		thislen = min_t(size_t, oobsize - column, len - read);
 
 		this->command(mtd, readcmd, from, mtd->oobsize);
 

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
