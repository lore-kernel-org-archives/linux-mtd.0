Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D524606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 07:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbj7H3a4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zb34wz0K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yYov+SraW6sBbdlUwr+mp2K0jVAEEGSLPnRdhuYAWig=; b=jbj7H3a44abnnIoKAlwEEI77vB
	DWvCAfztV3cmQ91a28mG8iXe68KoqDjEW3c/cOSBRxW4KHLIHNuW/tKNr/MBP31GtzpH+g5V/VUNS
	Jk9UHremHKmQ+jay0uCANsFSwJ2rDp/ZRmrMYLUW6XSzIGwAE/GQCx3P0A8r6Dcr82NPqHef7jzz8
	UTav1wo3QxjR7M0GEeqAd0z/S5PqyhV0lXtwRDmkQn+JhQTkaH4Q8ITmP21MZbnVbAbkTIOIl1IL8
	LkaEzjyF2aQCMpsw5/PbSN+yoejgv7AwRwjUBw4OU2UMKe4U3R/Hrp5KqGh2fFHADB2IxP/eNrbGr
	Qe8A0VZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0K-0000000E4mg-0ipO;
	Thu, 10 Dec 2026 07:55:52 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ0G-0000000E4lx-2B12
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 07:55:49 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f0918f9e6cso8463455ad.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 23:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889348; x=1797494148; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PFvsxyYBxPR4jaWR4fppM841wxbnhdWbFWjOHsSaAA=;
        b=zb34wz0KUlaiR0Qi9sraH3uE5oGOV2AiqeGqgJ+7vO0Rk+e5RJWapPhqpoy82q+bQA
         kfpKJtqzN/VMvM/UVPOPiYwKSm3BO0sMsP4wzlbAcs/7KjWOmXUqRTAkVL/pQjfE7O6G
         njTQFjSE+UrC/4GQcKFUFAAwn9MRhHRCKKjQ0XvDV7ILgWDB7h/Su95O5FabYArwdB9u
         0RaqBpaWH9lnRWf45uGcQjpbVN2pZKqm+sNSRWmx4a8C1E2E+DFPM5Jwb9sZdIIKKl3T
         I1YPmijTTshcquzPWtHZEY5ozBQhjo1wnRrwRtOSBAnQ6fbArGTg33/2eWPzXfZNK9pu
         cc6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889348; x=1797494148;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PFvsxyYBxPR4jaWR4fppM841wxbnhdWbFWjOHsSaAA=;
        b=HsYxzJ5D2IEn7259oQuwSkgdvOE64aFz9QG03uKP/EVAsKjN2C9dmbHHTKdxrGQz38
         XBnvMok6nxMO4L15TCgfVdYWNYaarJR3f6Eo5xT8gy/0+S7ngz7uFfmICW4UGZ9XqFK1
         e3kFG7mPOYb0pAnOHscH3AR/y3+6WoXAkpDXdjsVrD/ttdCyNHKlgiWxOQ7D0EyAfJSo
         4A7j79X9FCdwYnYdhlrmiFEKNA1SramMw22dJoZG+9HYhBwYke/P44onDRRaJfcn7emz
         oP+Q2VpqET7zgJxRd9pxORdIPCANryrSvNxt0JKH8GWsX0csjgW5v4n9bHOo1QoOhYqh
         unww==
X-Forwarded-Encrypted: i=1; AL+hErFdbk8Yo6qVqvApGBOFUnmQM9MiljT8P0aknZBI1Wj1XrsECgiMoM8I2wFCqhUo3L9B0jsRs1ULWM4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFC9XYmLWVHB3rBEpGF2a1FFDrUIfiHxzUZhInczmNa9m3kQ9wb
	cjfBgPerexjojWstbrKIsLJd0F2DpAqZtJXBvH/dB6OfZ2RNdb7ZHkYn
X-Gm-Gg: AZFdTZeq+ger1LM0smytc7fg2REJdQt3sRXc+76lLCOVmmmIzq+w8ZuNb3sLIUZffse
	57aaRT0kVsux9pDk7b4KNkl+UiOliwi7cZUraBep1ZrwQjPvDcexCbWOqYBODzc2ccZFfGSLMwM
	bM4LbgFHM3H9J1Cx1bgFaon56J8AeN6n4PHNjKCqRn0CC1zDnijtz6V/uNuNEZqt5jNX7HQsVuo
	2Gagw8dAuBwfHR0Wh19zIjs5CGK3PQBD/HDm5x8cjwALZt90xAR3N2Fyt5TvzugQLYLJIVlFkAh
	zuAS6CBvMktH2ej36qbLGmwF9d14ygKiQhqyiv2lE9GZDsbLH90kOp6MWHsAC/8dXU7WUmOJbYL
	UcVKUNHA7yXJ9fquIXlp3/X+KSA/Dh8ogjGYdJJaeUNYfyG55N8DY75fjMKAKu5mrTNFL96Bs4D
	hR/xaX4CJNz0Uay0qHcpckxJbrrgYYTNUUGipvik/qNN7VPX3odrgDvG6ItqBelpDui7dJf/AbZ
	/roAdPQzufsqRSk0NMVqsMPyOkc9qV/0AEEanHqz046sWEIdt0z+yPqw1W5Tf+2CjR4fEV1I1xx
	2nDeaX0/O3LQvv1+dbRSHYznR0Ld/Txqfg==
X-Received: by 2002:a17:902:f543:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f42c56b0afmr48040675ad.59.1796889347660;
        Wed, 09 Dec 2026 23:55:47 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5872sm34066735ad.25.2026.12.09.23.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:55:47 -0800 (PST)
Date: Thu, 10 Dec 2026 15:55:42 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v2 1/9] mtd: spi-nor: swp: Clear volatile WIP/WEL bits before
 writing SR1
Message-ID: <axpa/h2xgippjbuT@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_235548_563638_7AD66B00 
X-CRM114-Status: GOOD (  11.39  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a program or erase command targets a block-protected region, some
SPI NOR flashes (such as GigaDevice GD25/GD55 series) reject the
operation without clearing the Write Enable Latch (WEL) bit in SR1.

If a subsequent lock/unlock operation reads SR1 via
spi_nor_read_sr1_and_sr2_careful(), SR_WEL remains set in status_old[0]
and is carried into best_status_new[0]. Because WRSR ignores the
read-only WIP/WEL bits and automatically resets WEL to 0 upon
completion, the readback comparison in
spi_nor_write_sr1_and_sr2_and_check() fails with -EIO even though the
flash status register was updated as requested.

Mask out SR_WIP and SR_WEL when reading SR1 in
spi_nor_read_sr1_and_sr2_careful().

Fixes: 40b7d5cccc59 ("mtd: spi-nor: Check all the bits written, not just the BP ones")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/spi-nor/swp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/spi-nor/swp.c b/drivers/mtd/spi-nor/swp.c
index 7e667e4ca84d..d4bdeddd7973 100644
--- a/drivers/mtd/spi-nor/swp.c
+++ b/drivers/mtd/spi-nor/swp.c
@@ -237,6 +237,15 @@ static int spi_nor_read_sr1_and_sr2_careful(struct spi_nor *nor, u8 *sr)
 	if (ret)
 		return ret;
 
+	/*
+	 * Mask out volatile read-only status bits (WIP/WEL). On flashes that
+	 * leave WEL set when a program or erase to a protected region is
+	 * rejected, carrying SR_WEL into a subsequent WRSR write causes the
+	 * readback check in spi_nor_write_sr1_and_sr2_and_check() to fail
+	 * with -EIO because WRSR clears WEL upon completion.
+	 */
+	sr[0] &= ~(SR_WIP | SR_WEL);
+
 	return spi_nor_read_sr2_careful(nor, &sr[1]);
 }
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
