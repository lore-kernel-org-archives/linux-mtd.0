Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3199B606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 06:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LfIi5PST;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=SUByJLbs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wHzQoJSmy1JLXLaQBWySejUszw1NVBSym+BR6ZMiX2k=; b=LfIi5PSTogfVanfNROxnsNBRWX
	GynAlpE+dpwdluhZkj8wdnuLavfu08Rva0IUQxiK8SgmnQgxcNi6c6Ww6jF3gxlFEDQjlzUH1TnMa
	kObkkTc8b5wU3xPcfJHg58r55m/d1qQAV66AzlDeiPhkM3bHb9O/80QnnDTbvl9JGsHxczA8rMJLv
	t3voO1x8oDYfNoUlKAiQS/6M9yURAs9ltqn1JrbnhvNXMLVkPyKlsuWTv1BenprkU/1EUw45TMLos
	BbJjgC8QkW0itZnBSdkSE8sWgfgysvjmftYDn57WKXFkKL7JCdOJLj1jSc+ayZ1XelATP2TkTtC67
	qV/UqVtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xind4-0000000580B-1070;
	Wed, 30 Dec 2026 06:57:46 +0000
Received: from out28-77.mail.aliyun.com ([115.124.28.77])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xind0-000000057zk-1jpt
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 06:57:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1798613855; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
	bh=Rmqg8A6tjOx6ibmnhUPr6po2ATnbl1bjxoJUsUx4+u8=;
	b=SUByJLbspJHuZjaBC1NS2i0Ljd0JJ/AiOGJ23boodGcT+6lmyDFxcho7BhqC2qhSikDMt6r1jn3wRmM3jiOUPEkYKgpdGfUr01oD/4C+Il4q/yjG7LQgj6R5c8hNHfGCR9bH/uHnFPA+iQ5e0se6rv5UAlHQqeBiVLl8MizgXSkyOAg8XeTKLO64HdSIqFr5yvO5VAAjP02VSHx6yB2SGcbNQnas1ol9Y/y55/VIHYdKSp9o467FQMVjRV+2KYk5QH8eUocHNqBuG5N+nnoQm+GbbQEhW1Qd1egMwI3kQroQwWOABTlqNF1aCa1pwa+H3fHIJe9+KvKB0uSr00uXVA==
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07501876|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0160387-0.00226109-0.9817;FP=16507111819277447137|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kZOuZi4_1798613853;
Received: from 172.16.121.183(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kZOuZi4_1798613853 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 14:57:34 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Date: Wed, 30 Dec 2026 14:57:30 +0800
Subject: [PATCH] mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht>
X-B4-Tracking: v=1; b=H4sIAFmrNGsC/x3MQQqAIBBA0avIrBtQo6KuEi20phoqE40IwrsnL
 d/i/xciBaYInXgh0M2RT5ehCgHjatxCyFM2aKlrpUuJiz8YnXETjvuGwVyEtq2qUtvGNmqGHPp
 AMz//tB9S+gBsYFq7ZAAAAA==
X-Change-ID: 20261230-gpmi-nand-clk-rate-b95532b7b71f
To: Han Xu <han.xu@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: imx@lists.linux.dev, linux-mtd@lists.infradead.org, 
 ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_225743_308997_FF332F42 
X-CRM114-Status: GOOD (  12.53  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX8QXP SCU clock driver's determine_rate() accepts the requested
rate without querying the firmware, so clk_round_rate() returns whatever
rate the GPMI driver asks for even if the SCU chooses a different
frequency when clk_set_rate() is called later. gpmi_nfc_compute_timings()
derives timing0 and timing1 from that reported rate, and
gpmi_nfc_apply_timings() then programs the clock without checking what
rate was actually set. If the SCU rounds the request to a different
frequency, the GPMI timing registers no longer match the clock feeding
the NAND bus.

On i.MX8QXP, set the clock rate first and read it back with
clk_get_rate() before calculating the timings, so they are based on the
frequency the SCU actually provides. Other SoCs continue to use
clk_round_rate(), and the minimum-rate check still applies to the
resulting clock rate.

Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
---
Testing:
 - compile-tested with x86_64 COMPILE_TEST and CONFIG_MTD_NAND_GPMI_NAND=y.

Hardware validation of the clock path on i.MX8QXP is pending; the
affected board's NAND ONFI parameter page is corrupted and needs a
separate device quirk to probe.
---
 drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
index 0608020a0e0cfc2f091f3abc027bbf6f353d9ccd..10ec4802b07eec9551d96280eff45b1eea8bed4b 100644
--- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
+++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
@@ -881,6 +881,7 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
 	u8 wrn_dly_sel;
 	unsigned long clk_rate, min_rate;
 	u64 busy_timeout_ps;
+	int ret;
 
 	if (sdr->tRC_min >= 30000) {
 		/* ONFI non-EDO modes [0-3] */
@@ -899,9 +900,20 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
 	}
 
-	clk_rate = clk_round_rate(r->clock[0], hw->clk_rate);
+	if (GPMI_IS_MX8QXP(this)) {
+		ret = clk_set_rate(r->clock[0], hw->clk_rate);
+		if (ret) {
+			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
+				hw->clk_rate, ret);
+			return ret;
+		}
+		clk_rate = clk_get_rate(r->clock[0]);
+	} else {
+		clk_rate = clk_round_rate(r->clock[0], hw->clk_rate);
+	}
+
 	if (clk_rate <= min_rate) {
-		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
+		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
 			hw->clk_rate, clk_rate);
 		return -ENOTSUPP;
 	}

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-gpmi-nand-clk-rate-b95532b7b71f

Best regards,
-- 
ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
