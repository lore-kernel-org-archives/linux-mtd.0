Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189AB606A31A
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 10:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qftK9gS4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hELWcn82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hZcMhwueAgCo83ExkJrO8aLZlKG7mZlydvG4C+Mymrs=; b=qftK9gS4Ig8afkbRD6GPGbG10j
	UrWprgkBRAbjLczf8MiXcihipM2658xXXRTayF8KVpsHPG0UN6eApF3ScFRfyywypsKUskjpG5EHi
	uSMrz5zPBhsOU5XR14QYYSo2oXibojwrkj7qQem30U5GNWm8t1TwqZy69HC6owKlO9L8LRMAVbdJj
	75c9xg0+D3lUaR/CCfvD8OXEKeHlKgfIABA1acw7/5Oo4vfU99ZONCFIknfrXAurLGNvRaklfMDvg
	H9C82SfLx9jLP78EgJ8kOwYZfC9kJkMpMlaFiNVki+2dvbuWlOIWEbQW0ykGRrtSmgR2u4RV7vC26
	gcFAQzKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxzT-00000000S1l-1vA2;
	Fri, 11 Dec 2026 10:36:39 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxzQ-00000000S0R-0VCM
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 10:36:37 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6455065e9.2
        for <linux-mtd@lists.infradead.org>; Fri, 11 Dec 2026 02:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985394; x=1797590194; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkbtptRv+8G9nLJ9agM/7ZEIO7mmVXBQTd0GoyjYtGE=;
        b=hELWcn82dN9yOk0+LrW14y3AIH6wFo0EDZ11OXLk+dY0lHWY9B8vA8qIN5IdbEpPik
         wmxAvC2V3kFXkghER6SpO7E+4sBH3+LQenw40JNJoZPvC55KrV9225ozAC7AhoIJm4rO
         L+FesPaEEhlfGnIKZssiJaiBuDZN2VHNWHxNkYu0F3pe7m0UDVghJIEM6knIspNVwdE8
         0rZOmkO/qf/oHfXQVa8Tvob/pB2qMqgJG9Z3emiqJl3H4oU/RlBrbHiOjaXrKIiRXlnz
         g8Q/UcVNvneXSG1Bf3wcKPVfhsJrJWiwljXSWmvZ4GadWOBAS9ZiWH6t4cFmGmSPlpXi
         4K3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985394; x=1797590194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkbtptRv+8G9nLJ9agM/7ZEIO7mmVXBQTd0GoyjYtGE=;
        b=j7gTktqaR2ZtFYG5tjkMTb94ePZiW72x7xRqfzDLzXocC95pPPH5W31ExNj0X/fetY
         o1nzfu0Wyvr/Gcy7Ur0HjG0O/6ZGDxQYFOSf5wHLme20Zz+7vTTTT5yfyZGWItYdwt5n
         CdWF8D/TD/Jnu3yQ0yxo2plCAFJLGHaioiBcYvSLb+2n8ubeSRrax5bwVi0umGxL4Yj/
         H797ooX4xduHP26QhZzkQXfnHHJRi25CheMbkQePF7e2gxepnuPYYFBPzZRbT0Yw0pkJ
         QiV+Fzzywq71rHLepH10VdgAgGWCMRl47gTU4jGlRi+6QJ5kS9tkGZJcG6PP4cxNBQ70
         8TCw==
X-Forwarded-Encrypted: i=1; AL+hErGzLH+zhf59NTPDyBJ2N1oOEMVceUJDYjy+A0I8L96rDQjM/oqVp+cFNkRTLXXy1V29xAy2ACWM5PQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z9JG0IgEHXaFw1h+Cnlv0o1/M1uWmjFEieY/njvs1a6wlZHOWrp
	yJvYWYfxw2SUEmDZYp3z/r2FA6Z1BxpG+rwqvwDgQ6MLMc/BtEsOCVQe
X-Gm-Gg: AZFdTZc9CHOjcKQLvBpnaEXsvCl15WvKQuJtHVghTDJlmjjLMfzpJvUMr8B+AhfrzJg
	q1WDFjHazyEMdjsP+aayqYqltppzYKcfquZml/QWxQXQ4gm7W5BFtD5RW8qnkgYKbqpWSUFzwDB
	poTWlkfJWh/9o9/oiWN5zgTRQCDxNBWjE6LQccPDZ4ODvYhivIemqNNcbu56bW20sB87Bspp1qI
	lVZAKrG1quVXMMQk9PAexppDJHi9Wg+p+0l66CPaTpUX+fLdd9pf44/s8QTLgLAXLr6YZCFVxZG
	woco2d0+z5Bi9Lh10EmMotk5eJwafDENsfzW51hFnt1WlNOyjilp7xlchNqZ9JJwHVnQ7O8dO9u
	A0Xx87QvjMzz47fH7OYXjFezrz3/v78ZbwpT/zmXh3+4/XEse35SUa3IUSqu34duxDGHR0HL6MX
	HD9FjaWwo7q+aO3Ej6gM2sHa2jjhrOxMMRpAfwfnTuhGUGrMy55GVdoo5KobDo7/2/jmaZujUwr
	qtXEcAKsV/PgTQp/HNxO2qQep3E1QJjIH3/OFcGiE9J0mn48AS2HLRmPE3qxNCqGIdSBEoa46wE
	FeCfFxU4Djb4D9hSuiFMSoLJlR0y7q3nAQ5b71IA9sRDZVZxiIE=
X-Received: by 2002:a05:600c:4f07:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bc2d6b6911mr21605525e9.11.1796985394172;
        Fri, 11 Dec 2026 02:36:34 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm60217675e9.3.2026.12.11.02.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:36:33 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Pengji Li <wjjsn@qq.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] mtd: spinand: foresee: Add support for FS35ND02G-S3Y2
Date: Fri, 11 Dec 2026 11:36:29 +0100
Message-ID: <20261211103629.353092-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
References: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023636_175016_D2A8D271 
X-CRM114-Status: GOOD (  10.46  )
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

The FS35ND02G-S3Y2 is the 2 Gbit part of the FS35ND01G-S1Y2 family.
It has the same commands, page size, OOB size and ECC requirement,
with twice the blocks:

 - 2048 blocks of 64 pages of 2048 + 64 bytes, one plane;
 - at most 40 bad blocks;
 - on-die ECC, 4 bits every 512 bytes.

It is the flash of the SigmaStar SSD202D boards, like the Industio
Purple Pi R1.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/mtd/nand/spi/foresee.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index b06e3b15fd198..ad7a254ba92a5 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -141,6 +141,14 @@ static const struct spinand_info foresee_spinand_table[] = {
 					      &write_cache_variants,
 					      &update_cache_variants),
 		     0, SPINAND_ECCINFO(NULL, NULL)),
+	SPINAND_INFO("FS35ND02G-S3Y2",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xeb, 0x11),
+		     NAND_MEMORG(1, 2048, 64, 64, 2048, 40, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     0, SPINAND_ECCINFO(NULL, NULL)),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
