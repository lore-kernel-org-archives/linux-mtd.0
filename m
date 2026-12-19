Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969BB60A262D
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AndWd2ym;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLcjamTn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=56GxBOxbucJ6/EVD5U3PvKJrogcdaRFs0NP9nq8sHHc=; b=AndWd2ymKMlqbV8gLRvB7VU4lw
	8dAqovlfvog9DF0pZPZlg5DWKwQ+AQ1FChBV0ROkOgARXOVaN6/bqWtqKh+JdM8ycHM29cQvYJlgt
	f8VXbwmUKUGv+ETqlRZ6kEtOaUAR6ioWKlCKUtROAJ0mXr5lrBYIh9v76imPY2ybjhdY/Z9lA/7Kg
	LHLgWCBr6iDMcwGX7UJSN/zxVC4DetsP7o0Rg/RL2z03YiV+ToVgx2Q69OdICaKtX9GQ1JMSXLlhy
	eTmzirLtCujrgjvbHREaGAJHr/1DdZWi8Tbtq/8o4u90TRmoguxiSg+4lAwJjIptSinTH7DqUuikZ
	4F6HGj/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaa-00000004y70-1HDw;
	Sat, 19 Dec 2026 14:39:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaW-00000004y51-42hf
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:39:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD89C4411B;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691147;
	b=N/MH7W5LJe2pnELXApvJUGrhJ7U/LNomJZIaeiMbdkaa27rYmsYH1FQkY9Gmx+7inQZx
	 dItikGwlaR585AKd0fuV0p8OtftNwLlNimW5Dv+bAvjtwKCtyfszwatdZIlp/rjYcHI3V
	 E1jssieH0YkJCseNAmmTF2pbEKRaYBd5e3wzlSWdOTalGiqbF2epB9XpPb2CJElksWtkC
	 GpUcB0Dh2hxKXo+2swvgsuZ8RYSLI25CsCdCiISU3hde8hrmIHlrEL8LtTI0dq+xjDXz9
	 PPWnFpvVYQYrKqUW5/dgv0leuCnGyWVDAwMCJeTSZK2oJR0cNPovOwaEOChWprVPLAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691147;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hbVtMMi/pLontuejdcOpAdt9RPgwabNOynRzQa5qIA4=;
	b=PHaA3u3nkepqjf66Nl7nb9j7L8b/OqQSyohEy3ndGvuh7LNs3K7/W5ZXYOLLnsY5FRIB
	 RIUzMGFC7L89pJ4oriU00ezlL4IICK5eGUk5JmdPZj7to/7MFogujpCRrcF120iL63qyF
	 QHVWeo09zmqVVae3MgH4YYvpoZzz+sknyq6zg+uLz+OSQ2ZDvK3rXr5Y0/Xdb/f8T1naM
	 H1c4U/QZB+/CUB7ho+I/6ALN3G2CnIw929UqBP3X9PP1K/MFIpy05ta1C1bBGLvuM8TmQ
	 4wyV9Vj552+4Ke/KAhCZLVOIPKa8odwXGDkHq1xzRCtLQJvfuBqLkJDpbM+4TOx5/Hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 229A61F000E4;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691147;
	bh=hbVtMMi/pLontuejdcOpAdt9RPgwabNOynRzQa5qIA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iLcjamTnCko6ojMjghlf1/AlcLnqfINJ+yG8CUkJxivLOHxmCrzwfAK0hshfdW63Z
	 7If9HQGoxr521F+pG5r9ujo0gEpLgbpv2L6GGlT2Laj1TWZUw9EEQs+eebv6+M+uRn
	 byGZDCRnK3JpwgauEhTIYTVf2QJ+uWV0LXDRzbL2vG8taxe6T64CsfIZTw0lzrMw2h
	 V3fb+odjvIQhXIGpd/AXEJQSY3vkw18OERUXAf0qHsujD27Lywf/vHNTP/kH0arhff
	 e+3RySxppMBR8RblnkUEfS8L7s/6teNcGzGymkcV5798lrdqHFVcOEuAVjDnqVPflB
	 YXYcUK2+aehCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3BB8558EA;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:07 +0300
Subject: [PATCH v16 4/7] mtd: rawnand: stop software ECC on raw read
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-b4-cs7542-nand-v16-4-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2614;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=txlMmhdZZkJ2BDYFr12APGCG38cTTbyJ9kxMhfLXAAU=;
 b=PRFXMI64cGA9w0HkppzlFd/+Sn+7dS7erbX3AlzG00NJT9FmFqB6tpIltitAbv3UHGPRJz1VQ
 RhdLzlXbh5oDhJMCeTBelrUlUiIH9PIFpnL6wmisG++qOBdbTng1D0c
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

A failed raw transfer can leave part of the data or spare area
unchanged. Propagate its error before calculating ECC or updating
the correction statistics. If the read failed during a retry,
restore the default threshold before deselecting the target.
Keep the first error if that cleanup also fails.

Fixes: 90424de8d064 ("[MTD] [NAND] Use ecc.read/write_page_raw consequently")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index c7f866fd934ce..9209a05379795 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2953,7 +2953,9 @@ static int nand_read_page_swecc(struct nand_chip *chip, uint8_t *buf,
 	uint8_t *ecc_code = chip->ecc.code_buf;
 	unsigned int max_bitflips = 0;
 
-	chip->ecc.read_page_raw(chip, buf, 1, page);
+	ret = chip->ecc.read_page_raw(chip, buf, 1, page);
+	if (ret < 0)
+		return ret;
 
 	for (i = 0; eccsteps; eccsteps--, i += eccbytes, p += eccsize)
 		chip->ecc.calculate(chip, p, &ecc_calc[i]);
@@ -3551,11 +3553,10 @@ static int nand_do_read_ops(struct nand_chip *chip, loff_t from,
 
 			if (mtd->ecc_stats.failed - ecc_stats.failed) {
 				if (retry_mode + 1 < chip->read_retries) {
-					retry_mode++;
-					ret = nand_setup_read_retry(chip,
-							retry_mode);
+					ret = nand_setup_read_retry(chip, retry_mode + 1);
 					if (ret < 0)
 						break;
+					retry_mode++;
 
 					/* Reset ecc_stats; retry */
 					mtd->ecc_stats = ecc_stats;
@@ -3582,9 +3583,9 @@ static int nand_do_read_ops(struct nand_chip *chip, loff_t from,
 		/* Reset to retry mode 0 */
 		if (retry_mode) {
 			ret = nand_setup_read_retry(chip, 0);
+			retry_mode = 0;
 			if (ret < 0)
 				break;
-			retry_mode = 0;
 		}
 
 		if (!readlen)
@@ -3603,10 +3604,18 @@ static int nand_do_read_ops(struct nand_chip *chip, loff_t from,
 			nand_select_target(chip, chipnr);
 		}
 	}
+
+	/* Preserve the read error if restoring the default threshold fails. */
+	if (retry_mode && nand_setup_read_retry(chip, 0) < 0)
+		pr_warn_ratelimited("failed to restore NAND read retry mode\n");
+
 	nand_deselect_target(chip);
 
-	if (WARN_ON_ONCE(chip->cont_read.ongoing))
+	if (chip->cont_read.ongoing) {
+		/* A transfer error can end the loop before the last page. */
+		WARN_ON_ONCE(ret >= 0);
 		chip->cont_read.ongoing = false;
+	}
 
 	ops->retlen = ops->len - (size_t) readlen;
 	if (oob)

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
