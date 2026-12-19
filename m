Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AF760A2633
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cv8jL08r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMTb5HJ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lqza0haMrra/sdLNHQVKVe776sOjwX4lmG5sa18uyyM=; b=Cv8jL08rZq0hp7axrvXZX/rXPE
	EPmhdq8dUQTlhIcMrlcr8k1hbm0jE4rrnUtZ0rdxsefMIjCTInCYcxzRSK0qvEPo4+QFzXqoYy9Oa
	eOVYqIZfDUtxcIHLnA0FkfvL5ehiWHva5hxhfIje5i8JwGgT9rRpZA25WA1Yy5PTjqFkR1GdK35DM
	Eq//ZXzT9ktw9jFBFxG9NE1yu4YG/r9tfsl8DNuzTWntm+lhQo35/JeHYKfc7B2u7k3uOn7PjOLvu
	N/pl9q5bU1pJPxw/U4N9rvjJPjhS64vkutv/dEnOid4zBeNoKi12Ihy5/p2fky5RkkBbJrf3zvsic
	b5DY0yxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaa-00000004y7E-1wnc;
	Sat, 19 Dec 2026 14:39:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaX-00000004y54-0NP6
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:39:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CE8440425;
	Sat, 19 Dec 2026 14:39:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691148;
	b=gNqJwnGp2Y3FBGKyAlIRkqAfIJJxS4guNnMg2ULjY7Q/wXovHl0kAcbPobVHqs0YlN0w
	 MX8APfuOUblkDGrlrWLRDfnvm1pRzCQhRuqgSC1wri4J3p4T2aVTByKKljHvwpfRBTI/d
	 VZmQbiSdR0/ooYU61R2CeM4YYjtJRWafw7V5fJshfeq/axLXSyXjaZIDugDMN3wKrmz5Q
	 /ksWdRwtPRuYt5CJhx2LEAI3M+/C5DHJ6j9OPq3sDpKpfg4IsVm1JXiSu+aa5ZZHm/PaJ
	 LHKyREcBAID9w0SnkgtVJIs7AwnaD0GSrwi4DribvtrFZnwEb882+G37meV6p5VpIgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZfCITqx11Hko275FgqY+nmhnfrYUbt8o72GaHSRrs4g=;
	b=fD5kmUPK6yJdKcs0lH/BLAxyQpb5tW2+yuJSSfU4myAhm+X3P7ExdbHmbR2eZjhF6i1/
	 C9MkuJhf8Mu81hvjSNTOmTiPaYZneRygYmsa6ivqJ+rRKbCcpDWmWv7rd/4ho4U22YaCs
	 jAOGTLgc2gvLcdzTzY2KWp8E2m78lUrkjYSIwoy5iIrHatvZJWiqV+L/CtuFZOlTpKEYl
	 L8ldiUK28Zk8PuQGQ3H90WJ0UzE8B32Vs2Sg8MymoQHeJx/jqgET3m76NqhkktukH/kjz
	 mE8pASQb1O76XjqhFr3jGfYLh+6EbHO6pn0EnOiVDAG5cN+mWm9IkvXdJnGUI8bA8og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E49EE1F000DC;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691148;
	bh=ZfCITqx11Hko275FgqY+nmhnfrYUbt8o72GaHSRrs4g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eMTb5HJ44qKuYDzLnjwuS5n/VLtknFgAFmj3kknnq3eMASdTYb+IO3tDQkqsMK7j9
	 6PKYqDfoD6p5CunO6cLo1Ecs17+rqXkH3vW/NqRgXZwt1R9nxQU2zrtwJJM/WHet2I
	 ezFr0W+NiNTyL0OO9xiWD6Icf/TP7rHaSvwIlv3aSvwIRplNj1BrK0Ytsb7Cci1AjY
	 Q0b4GhBSoz8bY1osP3U7S0AYseysQVLv3yiSnohm9RYz8rq7VZT5rCJBmeith7kBGN
	 PehKAm+Ko9uT3qlc1cZ6SAn4sbNR+J8xdgfIgFm5RAhNqfofAucHi8C4gK0oQOiAxv
	 2kibz2S1U/xMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73E57558E6;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:06 +0300
Subject: [PATCH v16 3/7] mtd: rawnand: macronix: preserve OTP errors on
 mode exit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-b4-cs7542-nand-v16-3-76c5fac6bae5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2025;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=qMTUvcsUh3NGVC8fjdcp4kC2lvEXmjO1RROaSbKDwF4=;
 b=Ch35uRXmEZ+TT5FkOhrak5sQpRP7ux0gRcVzGM6dj8ZJf+Y9F5o9JGbAKLryM9OIlPltlrkJR
 YRYDMayszzKAPeqyr6jDGE6fwWKJuuZP6rYl7fgoxQoqCebPF9cbNJf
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

A successful exit from OTP mode can turn an earlier read or write
error into success. Return the original error in preference to a
cleanup failure and report the number of bytes transferred before
the first failure.

Fixes: e87161321a40 ("mtd: rawnand: macronix: OTP access for MX30LFxG18AC")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_macronix.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_macronix.c b/drivers/mtd/nand/raw/nand_macronix.c
index 4fe7036ae9921..de0cd308c3239 100644
--- a/drivers/mtd/nand/raw/nand_macronix.c
+++ b/drivers/mtd/nand/raw/nand_macronix.c
@@ -374,10 +374,10 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 					u_char *buf, bool write)
 {
 	struct nand_chip *nand;
-	size_t bytes_handled;
+	size_t bytes_handled = 0;
 	off_t offs_in_page;
 	u64 page;
-	int ret;
+	int ret, cleanup;
 
 	nand = mtd_to_nand(mtd);
 	nand_get_device(nand);
@@ -390,7 +390,6 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 	page = offs_in_flash;
 	/* 'page' will be result of division. */
 	offs_in_page = do_div(page, MACRONIX_30LFXG18AC_OTP_PAGE_SIZE);
-	bytes_handled = 0;
 
 	while (bytes_handled < len &&
 	       page < MACRONIX_30LFXG18AC_OTP_PAGES) {
@@ -415,21 +414,20 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 		page++;
 	}
 
-	*retlen = bytes_handled;
-
 out_otp:
+	*retlen = bytes_handled;
 	if (ret)
 		dev_err(&mtd->dev, "failed to perform OTP IO: %i\n", ret);
 
-	ret = macronix_30lfxg18ac_otp_disable(nand);
-	if (ret)
+	cleanup = macronix_30lfxg18ac_otp_disable(nand);
+	if (cleanup)
 		dev_err(&mtd->dev, "failed to leave OTP mode after %s\n",
 			write ? "write" : "read");
 
 	nand_deselect_target(nand);
 	nand_release_device(nand);
 
-	return ret;
+	return ret ?: cleanup;
 }
 
 static int macronix_30lfxg18ac_write_otp(struct mtd_info *mtd, loff_t to,

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
