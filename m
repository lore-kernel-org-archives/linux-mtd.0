Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAE4606A336
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 00:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4j7yJNc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7NHHeby
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F93PgEGblY6dLsQYAfPQsLFi+a3GzgLtZruNbIjFl4U=; b=D4j7yJNcRuG4EnrjiCEUS8x/4C
	2Aq8ahKCnoKDvQ8nhAtGDALZwrLeMwsMQ24xAggYV8VKXH+Hs8Yi6Vx5wr9ll2Yj1V88u5z0ml7AP
	NCzcEjg9YltAkORrh/CnBTxDFuGdVXS5JJD51yL20AwbrQXd4hbiv3RlELjedUwIdAan0RL9wErfu
	V8rcEpYsjNzUIl96/xF2L0wBJbRwyoyrVnv/AfXr03AYkfB88nYK+YN/OQUGX6A76mX0bT+u1QrkC
	SDV6R/1jTP7SrjtwMR982bCv7GwgHgz6JA1BO2pbLMftwRITsaRCumyUwsFhRulrU4CRXpGpiYuy0
	Q0w+nUEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodb-0000000GwMw-3sOJ;
	Fri, 11 Dec 2026 00:37:27 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodF-0000000GwIp-26MB
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 00:37:06 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so157743b3a.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 16:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949425; x=1797554225; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkGcgbfyD41WFa1dIPT+CXurncnLhst/3f9XCG5aK4w=;
        b=C7NHHebyS9kQyf6foM9aPj0F9SuGURHaJP/2yO07nrv2p1e9CnG97wqeJ3s23GcBSQ
         J00zIwg0+WIhqoiiVOupCGHhvjSO6rM5i/ra10mghlFUbjMx9/yn8zjYrc0uTohrOb2w
         Ip9uYmRSYhVHZFXWVcG/cMbPtcy1CR1XpS/wiTaFMgDKP0ClGKCn4j5/VR8ahCQFORwg
         Fhrdke2Gp41xDGbpay1990hGNO3SmlFraxhO7h2tC73QWlGwnrEFFsZmHSgmP4m896Kz
         KF0UsxkIeZwa25ETm2T6KY6qACH7fvB0eo8gI41aQL1+K2RAXtLZHoOLUMXe3sLN0CLA
         KTcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949425; x=1797554225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HkGcgbfyD41WFa1dIPT+CXurncnLhst/3f9XCG5aK4w=;
        b=nLaROvWTCBGUd/dir4GfkSn/uPEsCom0u/x4gZ0WNMXZJvh7bS+TsvHCAMHGqTueVc
         QfdO7qHqRGc/ISuxH6epEBLQshH1g1pFy+2+BBjWf1Kv0LQrUGBv96I4Cer1J5SyEHtI
         T67XljpW7BQpQL7xWygSHwH/B9+1LE3mQ3QfCo64EO2V+/L5mn0VnV7biVYRH0IoT3sL
         KMdCiCYnO0/9yMq9bQNyS8x4yVOdC9i+tz5lHWqnkgmMQOEiIzRvuDwkbhia2KlTvChy
         YVT5T9DtyCD3yIC47WU/pqlm3f9QHmT8T0FlaYLZz1UKT4goXbCR+7qxdfkhvzhfiDIY
         cOyQ==
X-Forwarded-Encrypted: i=1; AL+hErGh6IH3111sJAXno8VA//H/u+2kfCPp0kZ8DXTzbCqLdUTOptVj1lSUcmV4CFetM0iI+XQ6sY9t8Gc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFL6nBO2w5PKJasbn1spwciSntOomB1kPI+INRT8qJ01/rvwLni
	lnKF1QykCeSLBQtKhqYGFHG04pVum+Ni6Bb/FV56DrJeUsk04sH3VKbe
X-Gm-Gg: AZFdTZf07wVSKsRRGjp6XXcjLLFHWPv5TktIS2EIdzSDy6/AmNR6yExwtoUeXPJ2ilL
	LK4xyoJ3otZ3TIC12HI2YynXftSzlF+MMLYfnkuQIr2mOGJI/IaPoMR/RU65XWzMPT8cui0ofyz
	EQjbTsBPvZYwo+/n7pgR6AJhf4n7ZQvABAXxVC82EtD2Q8mAZbDs5YYF65TU9rfiCTBUft3w76/
	d4K6rB9q0HjtWNpf4r3439cRTyxGkQwTRGyCf5GxaXaNhGDz+LVWIO6lcDEn9W1wIcHh1XqLGTU
	FpyFJo+IRIibIwgV3sJvtQ/TAQ9ObnreReVdMNytZ4lT59ous/E4xxBkmW1uEwI3Rm8ZbtY3v/s
	dXY3zg8As+g/5aaAi0YYDsXKv9JTF+RoLTZPBTPy0k5cY4y5CeluR2LhC45ycPwXROXVWwYoGPj
	AmoApCqd+sxIgfBFkkqrgVqr/BYe6gyC4DxesEd9YLwSeD5vj/Xy+kRzsdmU8MDdiizjpvx9vki
	Pb1QCRKvDVQRDKa4i7zuSqEASP1Ppxq008FpezwjCw+97DuriwqjepGl/0Ctuh1tHwsooPXUypJ
	hKjx+fkCQBka528CNGfyLg9ZLXIm1lR72PKK55Q6SGQJJ1nK6Fzctzl2KPz8Y0qzSLlOmWLoR6l
	usunrRHAiWB/GR18=
X-Received: by 2002:a17:90b:1805:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8ba1c66b0mr663158a91.1.1796949424537;
        Thu, 10 Dec 2026 16:37:04 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:37:04 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 2/3] mtd: spi-nor: sfdp: ignore the SCCR multi-chip map without an SCCR map
Date: Fri, 11 Dec 2026 08:36:18 +0800
Message-ID: <20261211003619.178630-3-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_163705_559236_2761166A 
X-CRM114-Status: GOOD (  13.64  )
X-Spam-Score: -2.1 (--)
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

spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
spi_nor_parse_sccr(). When SFDP lists the multi-chip map but no usable
SCCR map (none, or one shorter than 22 DWORDs, which is rejected and
rolled back), vreg_offset is still NULL, devm_krealloc() allocates it
without zeroing, and entry 0 is never written. The Spansion fixups then
use it as the die 0 register address; their check
(!n_dice || !vreg_offset) does not catch it.

Reject the multi-chip map in that case, so it is dropped like any other
bad optional table. Tables that list the multi-chip map before the SCCR
map already lost the multi-chip offsets before this patch, because the
SCCR parse resets n_dice; that is unchanged.

This relies on the previous patch: with a table that lists the
multi-chip map before the SCCR map, the multi-chip map is now dropped
and vreg_offset ends up with one entry, which the 2 Gb override would
otherwise read past.

The problem was found with an AI coding assistant reviewing the SPI NOR
code.

Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
 drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee..6755496eb 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1422,6 +1422,14 @@ static int spi_nor_parse_sccr_mc(struct spi_nor *nor,
 	size_t len;
 	int ret;
 
+	/*
+	 * The table only describes the additional dice. Die 0 comes from the
+	 * SCCR map, so without a parsed SCCR map vreg_offset[0] would be left
+	 * uninitialised.
+	 */
+	if (!params->n_dice || !params->vreg_offset)
+		return -EINVAL;
+
 	len = sccr_mc_header->length * sizeof(*dwords);
 	dwords = kmalloc(len, GFP_KERNEL);
 	if (!dwords)
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
