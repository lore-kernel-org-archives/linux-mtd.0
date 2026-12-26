Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71FC606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 26 Dec 2026 15:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NjsQGX6n;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TXWHyrXw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9EwAb6YCnek8oihRlq1HpfFdwjT0TBVIiBGJ4f2JkV0=; b=NjsQGX6n7KgacpjyaWNo54kXqK
	/C5Ta7Hxs/ms7/JBVe8keK5zACundvvMuF8Q0ZoGoR8ODzVkMKRZtiF5LoUkesR3/akQBEVG/0C7l
	iduOFdrVJzPy+zF3+P6AamGEYadadF/6YOMUcNCXxQSTYgTI6of92lXWhwaBw1Xjqr80C684IoRlK
	bofOpgTKWWe2Pf/h3rVYQEJsqwdBbKv609CF+9xTHtvZW6QRTxW/ymBVWW7uvjTBS61KwmN+dcw//
	101Vgf8Xu5TTDyoiGCSzzyn5npRmIZyqWMXzDHX2pWc4mzZmEEvJiDm7C+3RHgZJXk7qfxaAEZFwz
	DhW+CZgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTal-0000000HXbZ-3oEL;
	Sat, 26 Dec 2026 15:21:55 +0000
Received: from out203-205-221-247.mail.qq.com ([203.205.221.247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTah-0000000HXb0-3fYz
	for linux-mtd@lists.infradead.org;
	Sat, 26 Dec 2026 15:21:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798298505;
	bh=Gr5x0UW/xL72qT6W4b6B4zqcKjxjINFXquBqZGqRNWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXWHyrXwbWLTG9BOgjjjJFNGdt5d74S8h6CPIn/jwWWsNHHfIsDhlMnoMXfdiprDo
	 4HN4lQz1eXkOXdLC3vrKvL20Msosaj+Z/h3UxKOnsslguvjZYw/C23Ajz9C3OdXwm3
	 lmcyPS4O4BVraFwv9jyU1IyBE0KyyO5NhCUyE7AE=
Received: from BROOKSLI-MC5.tencent.com ([2409:8a55:4e3a:fa20:b1d7:5f93:3cf3:418c])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 56B0D061; Sat, 26 Dec 2026 23:21:43 +0800
X-QQ-mid: xmsmtpt1798298503tn7oh0u9g
Message-ID: <tencent_8C44BE37164C95F26EA935E915E0B1217A0A@qq.com>
X-QQ-XMAILINFO: NWEwCzsFJJ7Km80aqriKLbk7pol0HtFnJBuYzDJRpRTDIlzyYl7vpvhqODfRJm
	 599GE4WWj4FGW3BSyoAILHMCenXUCiZeFbu/FM43zOcl9zBPmsAnfiACzAsP/iQnhu0JNztWGX8J
	 W3NQflQv/7rnnf21cQhL/KZ7XFGemm9NThAAVLLpFiQkNdEsEPRjNjEQMH+tHQqcPoZ3nWTyve77
	 77X53A1UiAuSQJQvlyzqS01CZAEsX0wQKyRvC2HJawfwWzl22DKXTgrrK9AfUCWPkmNGJrZELNSb
	 setTGhqZWAY8n3SRZ+uOFh5P3gozURmlrM/SNWM2ulAmezw/Q+FJ7zHg6g2h8vcHn8u336ZST+UA
	 iG4SYOXo0yPSJvKGP5wT2pR3+CxYdKNWBc/uW3l+G9eoHIabJ/1x02BKdidXJFK9sPYtfw+oRzbC
	 09axf7xxZU37sJi1AXQRWXpcBXiOscGny2kwQPgQ8ynINn4OgKxd6Oa9JAf2h4WWFK4Rzv7TxoS+
	 CAHU4VzyhQ8B8VBMnqyEv5G417EP8i6KmNn/ALB8DcHHanwfE7DGL0ZN3L7wAPyiA+3i6r0qI5XC
	 xa8lBFGqB0DBZD4xxf3sJRy6otOPu+KbcmsntT+fpz9o938DFXXIk79DatMdiGAfpdVWHlsOTDV3
	 it/EVeJ++G9XlcH6MXzErkQrywk/2YL9K9bZmEEhILy5O02NpCskpM8n6kVPSW+7mmXOLZT7DrLZ
	 tgOOb7HTj41zDYlBYmKShvqZf7FMRRS+wfy6Ftg2m4tXe8y0thZsASckTldvIapApFQzmhsrua7V
	 B3tZ2VH+1gB2ZxHN5aTO7yd0XnlAZbCi6vPRsUZ8kNdzyjCHJdZtFxUu7lNWqv/DcRx1Ndr0Wus1
	 rqspSxXG8ENK2YXI+mdPghJl5677uZtLkDDLRp35ESwMsHKrnoSlATogt0EUO+90u7dspl/XYuzR
	 bWUHnZSVeRIeHC8i+1j3uPBsISCotsDZOChaWYZ4WLjh4ExxTE7LcRtdQXgAj4/3kG5xi+ZmLbB8
	 CONdZAeqGPUs5UdGddUNnAA7tBxfow6vWqtq6hl/EMXweG2P5svvIyiZvLjXq574qeaBhKzNKYoo
	 PytC2CFbS+/XJ8ISNW59Nl9Y010u+cP3vengE2
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: conleylee@foxmail.com
To: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com
Cc: richard@nod.at,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Conley Lee <conleylee@foxmail.com>
Subject: [PATCH v2] mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA
Date: Sat, 26 Dec 2026 23:21:42 +0800
X-OQ-MSGID: <20261226152142.90562-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226144549.74490-1-conleylee@foxmail.com>
References: <20261226144549.74490-1-conleylee@foxmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_072152_255889_D51EF8ED 
X-CRM114-Status: GOOD (  11.00  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conley Lee <conleylee@foxmail.com>

Micron MT29F64G08CBABA is an 8GiB, 3.3V, 8-bit MLC NAND with an 8KiB
page, 744B OOB, 2MiB eraseblock and a 40-bit/1KiB ECC requirement. It
is ONFI 2.3 compliant, so its geometry and ECC requirements are parsed
from the ONFI parameter page.

Enable data randomization for this chip when the Allwinner sunxi NFC
controller is used. This is an empirical workaround for the erased-page
and uniform-pattern ECC failures observed on HAOYU MarsBoard A20, not a
requirement stated in the Micron datasheet or ONFI parameter page.

Without scrambling, writing uniform 0xFF pages (as done by UBIFS padding
nodes or when flashing sparse images) results in severe program disturb
and uncorrectable ECC errors on the A20 NFC; uniform 0x00 pages also show
elevated bitflips. With scrambling enabled, all patterns read back
cleanly.

Set NAND_NEED_SCRAMBLING in micron_nand_init() when the ONFI model
matches "MT29F64G08CBABA" so that controllers with a hardware randomizer
(e.g. sunxi NFC) can enable it without duplicating geometry in
nand_ids.c. The suffix "WP" on the tested part (MT29F64G08CBABAWP) is
only a package/lead-free code and is not part of the ONFI model string.

Verified on HAOYU MarsBoard A20 (sun7i, sunxi_nand.c, BCH 40-bit/1KiB),
test region 0xC0000000..0xC1000000 (16MiB, 8 eraseblocks), comparing the
same board/NAND with scrambling disabled vs. enabled by this change:

  Pattern / test                   scrambling OFF        scrambling ON
  ---------------------------------------------------------------------
  write 16MiB of 0x00, read x3     MATCH, ~4000 bit      MATCH, ~4680 bit
                                   corrected per read    corrected per read
                                   0 ECC failures        0 ECC failures
  write 16MiB of 0xFF, read x3     8/8 blocks MISMATCH    MATCH, ~4310 bit
                                   +16384 ECC failures   corrected per read
                                   per read              0 ECC failures
  nandtest 3 passes x 2 reads      PASS (on clean         PASS
  (pseudo-random data)             erased NAND)          0 ECC failures

Both kernels were booted from SD card with the same DTB. With scrambling
disabled, writing 0xFF produced repeated pseudo-random data on readback
(e.g. b1 41 9d 05 ...) and 100% ECC step failures; with scrambling
enabled, all patterns read back cleanly with zero uncorrectable ECC
failures.

Signed-off-by: Conley Lee <conleylee@foxmail.com>
v2: Clarify that scrambling is an empirical workaround for the
    Allwinner sunxi NFC controller on HAOYU MarsBoard A20, not a
    requirement stated in the Micron datasheet or ONFI parameter page.

---
 drivers/mtd/nand/raw/nand_micron.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_micron.c b/drivers/mtd/nand/raw/nand_micron.c
index 8807b8aade41..476fcc0a5c6a 100644
--- a/drivers/mtd/nand/raw/nand_micron.c
+++ b/drivers/mtd/nand/raw/nand_micron.c
@@ -499,6 +499,11 @@ static int micron_nand_init(struct nand_chip *chip)
 	if (mtd->writesize == 2048)
 		chip->options |= NAND_BBM_SECONDPAGE;
 
+	if (chip->parameters.model &&
+	    !strncmp(chip->parameters.model, "MT29F64G08CBABA",
+		     sizeof("MT29F64G08CBABA") - 1))
+		chip->options |= NAND_NEED_SCRAMBLING;
+
 	ondie = micron_supports_on_die_ecc(chip);
 
 	if (ondie == MICRON_ON_DIE_MANDATORY &&
-- 
2.43.7


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
