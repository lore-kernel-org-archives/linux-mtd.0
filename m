Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE57606A335
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 08:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=45gMbqzu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=PI5ClLwe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S37dBwyfp5zv4tQlR+UEv9q4OETtbasNWmdb2UlGEkg=; b=45gMbqzupKTcig1f7yvQvJZCj0
	wZzo0KveXhAP/idY5z5pgh/RbcKuGcXM8KZ8yKMRjYVDDHGL0Z5cUszn4OLDNFJzU9+e6jgFUhfn0
	SQpghxvkfrRXhQ5srhoxjzMnnZH8Wzv5SfA5bCCJPokfv77Po3+bEr1vt4+peVewSgr7wzb5dK5K9
	7rknd3a4oPjVshF/b6iYH+iq5/zzJsMWCacS7BakjF6BmvCf81Pg1w1k+axq9NrdHRjWjAc21mwF4
	0WY4qC85RnIZvxNbfnnCrFi2Dfaw3bOTwiqgPXzQvsNTZ37FnsFDm72a9ia4IZ+e/5e71yhZpQdVF
	MYJmLrtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip8E-00000005Doc-378H;
	Wed, 30 Dec 2026 08:34:02 +0000
Received: from out28-148.mail.aliyun.com ([115.124.28.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip8A-00000005Dli-3p2G
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 08:34:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1798619636; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
	bh=GWv94ddR0sYtLsJ53O5kPaNZqhMZ6rBJm9hujnTT+xI=;
	b=PI5ClLwelJM4oFDlw7FlLlBBTSeJytV0e0bAzUtdssM+BEhr6GeuaPbKG7QQs+lAsAA+mRawOZr1j1YFQsMgMKLvci6w+XnRpwKO7SgoMw1b8+EC8y3xEnkWOKPBUiGqkB+P8vY6kyhxNqMDRHna/1vRb8VFCptgqCw5i6iHU+R2OunnOBq42gPFxDuvkgjqSgopUV/uQrVEJsMTv+qvBx2wjrLVOlkSIamaWmDjc6Bp7YKxjfJEbWd87rjND2JbUGZYB/6K5wCTVYQKx9pu5+0PwjxjAKbap0dzkFyiP0iD0s8xVM5vZohHsVuFG6hsdZ8Je9tN6lR0BnLE9A1Ayw==
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07436267|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0261422-0.00805035-0.965807;FP=16543704646098363841|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kZW5.qg_1798619635;
Received: from 172.16.121.183(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kZW5.qg_1798619635 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 16:33:55 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Date: Wed, 30 Dec 2026 16:33:54 +0800
Subject: [PATCH v3] mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-gpmi-nand-clk-rate-v3-1-800b7d130ea0@yinhe.ht>
X-B4-Tracking: v=1; b=H4sIAPHBNGsC/4XNQQ7CIBCF4as0rB0DQyrBlfcwLqDQMlGxgYbYN
 L27tCtXuvxfMt8sLPtEPrNzs7DkC2V6xRry0LAumDh4IFebIceTQMlhGJ8E0UQH3eMOyUwerG5
 biVZZJXpWD8fke3rv6PVWO1CeXmnefxSxrT+5IkCAc9gbhby1aC8zxeCPYWKbVvC/gFXotZIet
 baa6y9hXdcPT9h0JfUAAAA=
X-Change-ID: 20261230-gpmi-nand-clk-rate-b95532b7b71f
To: Han Xu <han.xu@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: imx@lists.linux.dev, linux-mtd@lists.infradead.org, 
 ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_003359_456328_ECC6AA83 
X-CRM114-Status: GOOD (  17.54  )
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

On i.MX8QXP, read the actual rate from the SCU clock feeding the LPCG
gate after clk_set_rate(). The SCU clock has CLK_GET_RATE_NOCACHE, so
clk_get_rate() queries the firmware rather than returning the cached
rate kept for the LPCG gate. Refresh that parent rate in
gpmi_nfc_apply_timings() before setting the rate again so a stale LPCG
cache does not skip the SCU update. Reject rates outside the valid range
for the selected timing mode, restoring the previous rate on failure.
Other SoCs continue to use clk_round_rate().

Fixes: cbbfb0b4f897 ("mtd: rawnand: gpmi: add iMX8QXP support.")
Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
---
Testing:
 - compile-tested with x86_64 COMPILE_TEST and CONFIG_MTD_NAND_GPMI_NAND=y.

Hardware validation of the clock path on i.MX8QXP is pending; the
affected board's NAND ONFI parameter page is corrupted and needs a
separate device quirk to probe.
---
Changes in v3:
- Reject clock rates above the requested rate to avoid overclocking.
- Refresh the SCU parent clock rate before gpmi_nfc_apply_timings() so
  clk_set_rate() is not skipped by a cached LPCG rate.
- Clarify the parent SCU clock rate readback rationale.
- Link to v2: https://lore.kernel.org/r/20261230-gpmi-nand-clk-rate-v2-1-f973e299b909@yinhe.ht

Changes in v2:
- Read the actual rate from the SCU parent clock instead of the cached
  LPCG rate.
- Restore the previous clock rate if the resulting rate fails the
  minimum requirement.
- Add a Fixes tag for the i.MX8QXP support commit.
- Link to v1: https://lore.kernel.org/r/20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht
---
 drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c | 42 ++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
index 0608020a0e0cfc2f091f3abc027bbf6f353d9ccd..0f03acdce85b078e4acbfc11731c9c7882ee81b2 100644
--- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
+++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
@@ -879,30 +879,49 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
 	int sample_delay_ps, sample_delay_factor;
 	unsigned int busy_timeout_cycles;
 	u8 wrn_dly_sel;
-	unsigned long clk_rate, min_rate;
+	struct clk *parent;
+	unsigned long clk_rate, min_rate, rate;
+	unsigned long old_rate = 0;
 	u64 busy_timeout_ps;
+	int ret;
 
 	if (sdr->tRC_min >= 30000) {
 		/* ONFI non-EDO modes [0-3] */
-		hw->clk_rate = 22000000;
+		rate = 22000000;
 		min_rate = 0;
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_4_TO_8NS;
 	} else if (sdr->tRC_min >= 25000) {
 		/* ONFI EDO mode 4 */
-		hw->clk_rate = 80000000;
+		rate = 80000000;
 		min_rate = 22000000;
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
 	} else {
 		/* ONFI EDO mode 5 */
-		hw->clk_rate = 100000000;
+		rate = 100000000;
 		min_rate = 80000000;
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
 	}
 
-	clk_rate = clk_round_rate(r->clock[0], hw->clk_rate);
-	if (clk_rate <= min_rate) {
-		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
-			hw->clk_rate, clk_rate);
+	if (GPMI_IS_MX8QXP(this)) {
+		parent = clk_get_parent(r->clock[0]);
+		old_rate = clk_get_rate(parent ? parent : r->clock[0]);
+		ret = clk_set_rate(r->clock[0], rate);
+		if (ret) {
+			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
+				rate, ret);
+			return ret;
+		}
+		clk_rate = clk_get_rate(parent ? parent : r->clock[0]);
+	} else {
+		clk_rate = clk_round_rate(r->clock[0], rate);
+	}
+
+	if (clk_rate <= min_rate ||
+	    (GPMI_IS_MX8QXP(this) && clk_rate > rate)) {
+		if (old_rate)
+			clk_set_rate(r->clock[0], old_rate);
+		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
+			rate, clk_rate);
 		return -ENOTSUPP;
 	}
 
@@ -956,6 +975,7 @@ static int gpmi_nfc_apply_timings(struct gpmi_nand_data *this)
 	struct gpmi_nfc_hardware_timing *hw = &this->hw;
 	struct resources *r = &this->resources;
 	void __iomem *gpmi_regs = r->gpmi_regs;
+	struct clk *parent;
 	unsigned int dll_wait_time_us;
 	int ret;
 
@@ -966,6 +986,12 @@ static int gpmi_nfc_apply_timings(struct gpmi_nand_data *this)
 	if (GPMI_IS_MX6Q(this) || GPMI_IS_MX6SX(this))
 		clk_disable_unprepare(r->clock[0]);
 
+	if (GPMI_IS_MX8QXP(this)) {
+		parent = clk_get_parent(r->clock[0]);
+		if (parent)
+			clk_get_rate(parent);
+	}
+
 	ret = clk_set_rate(r->clock[0], hw->clk_rate);
 	if (ret) {
 		dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n", hw->clk_rate, ret);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-gpmi-nand-clk-rate-b95532b7b71f

Best regards,
-- 
ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
