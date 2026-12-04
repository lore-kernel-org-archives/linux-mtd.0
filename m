Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B5B606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 22:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AKbZUnk7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPWvp/Rq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RVwcCtkbZuJQi9286uZSMVsLXC2ZqYCkqnhla2pRX1I=; b=AKbZUnk7D5TuDX98ENmyBMnYi/
	xhFs1eV8YV/EV0JV2EQeUqvK5sXsCZgVP2b1toImlC/PdE+mlLjYtYozvymLzNYiAKD7h9u6IQspj
	bELpeKeNCGuOMczAFVCcDWiuKJ4KBBSsh+AaMv/qje+2dQdg4Ulq4RhwOA7Tv1udroPlE/s9KHm5Q
	pX++s9oT8XJebXmLk2C3ggcvATaNqp8nkFDK4ujGa5nM152Z0IRcrt2r304rCnGVSzPKsxoLVTRGT
	bP6XsRkH/d6j1/tp9DmK/5ahomnSgeSAkP9DNNRa6ckB/hFnda0GYznyTzL1Z3HlGIr5nrVE0AurO
	ot9y/FcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZblI-00000001fWZ-2fHg;
	Fri, 04 Dec 2026 22:28:16 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZblD-00000001fUn-3OSq
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 22:28:14 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-86288992de5so1226891a34.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 14:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423290; x=1797028090; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
        b=GPWvp/Rqp/U5vwNt0mqyJzPqeP/dSKdqEtAntMCOgirWC7N3Utq1ksDwdQXLESANVL
         i1FoZf3YufBpjvLG0mPp6wt8XnceXSY/oOcbgPMJILJG/0bTqZJ3h0D9SWX9bNShpcmr
         3S7JUqsXJz4f6bKGptFgX1NgKcdNlk8+9mpTQMbNG7dk0+oDGNDRFi41UfNdVwf9jZQK
         rIsC4mrNMiXdBnTljX2zuO42wsB0oAnv9K9VqkxzT7cdW8cKkEMfZipZwJErIlJiqHh0
         Gvl3JkvlZTn5fbKjf3korr8aT+zFxQeNqP+miF6HNJvDE5ACjjy59a+/dr7lQ4KUo3+s
         IrOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423290; x=1797028090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
        b=YuX9yrdltr4HfB2AxJ2rwnoJIXW4CYdpKmAVXxVat6BAfDrznjnWlfw3S3tJv79gUE
         epLEXd2TF4jVxVRXvoSvgx+BSqFyX3WavfAz6trkvcsbwx+MGnv1tZAvgfYLu7RqYdaY
         E/L5q3H0045DDx9oamyR3xD0eEV/T5sCFy/rWJJqtA0t4OpLf7rGtPFI1pQo64mAykNE
         NV8zcLkXE0zHGcEPHlueYfBYQhV2/pbG4ZDu3Fhff5KPCqMmIMQMKltAJIdb+X8s8VdR
         ssmWS63o9hMyYR/BaeKf2s9704132VRKo8Rf3SMgJ7qcmWlKZKg0hb1CIESO5M6wuoyc
         ACXA==
X-Gm-Message-State: APuU4Z/iwpOchcl38WuuLWaoJ+0V2ei+Xj3cHoALxmEKV//hqicUMPz/
	/3fBw6O2C0mGcHj91c7GD5BI+rUow82J79PTTGXvilgAlQAzw5UiwesF
X-Gm-Gg: AZFdTZf3Rwlh9Dm7jrElN6qqgiCLqsGJDWELD1FiqH3GPl9qTlgf3hxq5C4GpqFzqwV
	AzbTcud3hzT01KcpFYTVsCo0rx+8T0DjoiSHdp1HbhZ5GjibLhgpgKCAzRzbNaEtYF9Y0upgwNk
	mUaZ9mUMbeTL1Kwd/C78mfSbVReoBe9OJ+2fyX3kyDZOBSI471h3XPDK7bECWb9a5DUxDonFPn0
	W4HI02tiL7guDXnl8Ki7m1LzwZmsdKH9K/sQWZJ096qa8nrpagnzs4YxgYK+xwIGLGNjK7XBQs9
	/rZmw8lZAXac5743H/FMvG2CQeS1k4HeK2Z/d3pERIQAJ3AcgLyRSf5zMHuZjIsmaSPUuwjFL9N
	52s2P3P8SWcOxajXprFchNiBLnvHxcEnW6r/TB5YGvh0lYAVKm67KhPUGC7uDB1Gewicht2cMr3
	5nZ3HKYZJJ57/SeXs5IngIGcn9xMVRQf0IhV1u2mr6cf/ArJLGi4Fsc21A3q0wrYCYKkgQObXmo
	PPX+UNtKtlENbnGLgEpEb00L5onwtf4NdigB1PekyiO8GVv5kocTUoHi9B6Qp6lo75rSWFlCIoM
	vswfm7RrCsvCEhQXWKg+ewVGaFHIre9irEat7tuikzS2qboGdkEuHYpOhDHq2hEDSQmRmZwoREz
	uoneq9TRbr3XID49Bq3v0xoQGo0o7iz2kJMXPIwXGYJ7+wHotIMj2RbovvKzuPdAW01F0aeGu7t
	bYP6teQX+LyuncXs8bsl0defIX9BHgQT1pxmlktqhKwlhb1D1l82xgFvQ=
X-Received: by 2002:a05:6830:3d8f:b0:862:ba03:74ff with SMTP id 46e09a7af769-863ec0d5da3mr5616031a34.8.1796423289803;
        Fri, 04 Dec 2026 14:28:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3380060a34.3.2026.12.04.14.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:02 -0700
Subject: [PATCH v4 2/2] mtd: rawnand: serialize bad-block marker writes
 during BBT recovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-2-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_142811_896753_A2B81A5C 
X-CRM114-Status: GOOD (  13.53  )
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

When erasing or writing a flash-based BBT fails, write_bbt() marks the
failed block bad before trying another reserved block. The erase and
write helpers release the NAND locks before returning, but
mark_bbt_block_bad() calls nand_markbad_bbm() without acquiring them.

A BBT update triggered by a bad-block marking request can therefore
issue the recovery marker commands concurrently with other NAND I/O or
while the chip is suspended. The chip selection and shared page/OOB
buffers are not protected on this path.

Take the chip and controller locks around the recovery marker write,
as nand_block_markbad_lowlevel() already does for normal marker writes.
Expose the raw NAND lock helpers through the internal header for this
cross-file use.

Fixes: 10ffd570f117 ("mtd: nand_bbt: scan for next free bbt block if writing bbt fails")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/internals.h | 2 ++
 drivers/mtd/nand/raw/nand_base.c | 4 ++--
 drivers/mtd/nand/raw/nand_bbt.c  | 2 ++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/internals.h b/drivers/mtd/nand/raw/internals.h
index b8b29341b88c..2668f527e637 100644
--- a/drivers/mtd/nand/raw/internals.h
+++ b/drivers/mtd/nand/raw/internals.h
@@ -81,6 +81,8 @@ extern const struct nand_manufacturer_ops toshiba_nand_manuf_ops;
 extern const struct mtd_pairing_scheme dist3_pairing_scheme;
 
 /* Core functions */
+void nand_get_device(struct nand_chip *chip);
+void nand_release_device(struct nand_chip *chip);
 const struct nand_manufacturer_desc *nand_get_manufacturer_desc(u8 id);
 int nand_bbm_get_next_page(struct nand_chip *chip, int page);
 int nand_markbad_bbm(struct nand_chip *chip, loff_t ofs);
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 5c877e2536e4..886512cf87bc 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -207,7 +207,7 @@ EXPORT_SYMBOL_GPL(nand_deselect_target);
  *
  * Release chip lock and wake up anyone waiting on the device.
  */
-static void nand_release_device(struct nand_chip *chip)
+void nand_release_device(struct nand_chip *chip)
 {
 	/* Release the controller and the chip */
 	mutex_unlock(&chip->controller->lock);
@@ -336,7 +336,7 @@ static int nand_isbad_bbm(struct nand_chip *chip, loff_t ofs)
  *
  * Lock the device and its controller for exclusive access
  */
-static void nand_get_device(struct nand_chip *chip)
+void nand_get_device(struct nand_chip *chip)
 {
 	/* Wait until the device is resumed. */
 	while (1) {
diff --git a/drivers/mtd/nand/raw/nand_bbt.c b/drivers/mtd/nand/raw/nand_bbt.c
index a18e10284b9f..a56597dfcea0 100644
--- a/drivers/mtd/nand/raw/nand_bbt.c
+++ b/drivers/mtd/nand/raw/nand_bbt.c
@@ -721,10 +721,12 @@ static void mark_bbt_block_bad(struct nand_chip *this,
 	loff_t to;
 	int res;
 
+	nand_get_device(this);
 	bbt_mark_entry(this, block, BBT_BLOCK_WORN);
 
 	to = (loff_t)block << this->bbt_erase_shift;
 	res = nand_markbad_bbm(this, to);
+	nand_release_device(this);
 	if (res)
 		pr_warn("error %d while marking block %d bad\n",
 			res, block);

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
