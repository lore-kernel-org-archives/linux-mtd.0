Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21702606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fZA+sZF6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkglZufw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dd2uMlHHhqI57Y9q+x93xEBtCLlbR5bh+nE/R5vII10=; b=fZA+sZF6DVe1Qp/71yGUXUWsok
	1HBSrN2xoyPtkwc5XAPnmbmLijiynB+vSUHQjUazL+2lol7Y1uCFLVT9TIl8R/sa9C3RV388hhx4d
	luilNFOJZIO1oW6Ysx6JfUDbtImgPokPGFUgBDkhlX/zMhTyRv9vEXpTCxOTCpevb88DC2Qdu0G63
	JchrE+pjkn/awPu6q0Zigak0NFiY0T+Hd++FJB39aTCHVZH8WDZ+BaoA/KUhDJ0cXYq4H7iSu9gJE
	6FNx4LyFGySR0eJBMJZYuGzkJOWe0MigL0oubx82mKKmtZ4d1uWCaJPO6wMTi5geUReQByfb2/dWj
	qupiqZmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGcT-00000002aov-063Z;
	Sat, 12 Dec 2026 06:30:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGcR-00000002ao6-0B31
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:30:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C3F560DF1;
	Sat, 12 Dec 2026 06:30:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057006;
	b=gFBdwpn69DrTEj70xN8uHvE4WhetMcVt4QHnj8BkA2jWcxpWeV63j9YTsvfJ8B3vwkls
	 nOY1e/RNyCb9abGvoITm884VhrFu/RNBi26wfvG69GgijPbeiDQR/uByd8rJH/obQYFcA
	 SYamARJWf1HbO78T+vH2cTouGE9nfKP/KRl3eQ03c5VvgsDCaxJtI5NsfJonVzJ/IHf/m
	 4qeabzP5c1h6rYjJ++ogkz1m7zk7vLD6dgqp0eoykIDYBf570kx2B3M17SF4M4g0XdDf1
	 jG30vv5f4ne8jukYq2WFUf/BTX39DGWENUi6j6Ysj9qoRk9gUGCjSOU79/xf9SusSew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057006;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pfadG/iqDOmhAfxQxKAenE9MNL+nhEkoKkiYPcmuTMQ=;
	b=y3Jcy39pwLifx2J3c9DoF1XrLNggnzUqxBO9lDNHKtbP86WW7pTjWaFGKQrYtYXoQ6Z6
	 kmmg03n5nqiwWC6PBI/nEMD6xIDfdWQz5DilkFeAGP8wjTHNK704pRVfDLzgDqSp0c2ow
	 b+ml6Y9t6U504IKPjPcoxMKfrtFJTB5taYbuf7afVy6D7wyMm8OlNVKPiBRm4Meizk0vw
	 oiYSmHpgz1P1QlH6mCJIqVM/rLzerQCxHoPrk/p3EyoikrmTKJLfkou+4/TsAjohlTZfp
	 /ydJ51Z5URa/5Si55ExhaAJKbF0oHMLFElXG76RtLMjFsZrglsrMaDu6SVANf7xJuCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B36B31F01566;
	Sat, 12 Dec 2026 06:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057006;
	bh=pfadG/iqDOmhAfxQxKAenE9MNL+nhEkoKkiYPcmuTMQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JkglZufwvjHpHvEr3+X+FkLhHvYhr/S/5n1WHr6fimynR9NOkCOYZus2aPRdAPqPr
	 QjLUFAtkQlV79ueKwUOQcqQpmpewXERREVc+WQRBDXJw1wzn/1NBWzBzmGWKicvlga
	 zhqkcmuKGxRlFgivXiTenszCbiYxJhRBeqoftzDaM98sez3OuUe97/aKCdBq5HPY/D
	 yAZUzhRzQ+tZSrEuDJ2IStXfjqsxgoujwNGg3HtuEaJAD42BIW/6ipKloWchavCLSt
	 rKjU5trHCzrGePDZGBl6ow6NJSUdigu2QjwOkMmbgQN7djHTwC0TYkmDu51jX9Dpaw
	 VkT6sk0ploGyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4662B52CB8;
	Sat, 12 Dec 2026 06:30:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:30:04 +0300
Subject: [PATCH RFC 1/2] mtd: Hold the owner across the device callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-mtd-callbacks-v1-1-66268d573fdc@gmail.com>
References: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
In-Reply-To: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: James Hilliard <james.hilliard1@gmail.com>, 
 linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057003; l=1998;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ijXDVSvRF1/rmQPpA5yPOVKkCYFsfVMs3ry8g7VpQXs=;
 b=f6hZbR1TilsZ+f4069nxvVIXD7YreBxQ+3IIiU946U/6UtQHgaKd9Y2MMxEd2zP9EqRIsra8H
 7r7bdvKpTHzBLBgTL407U8t/vkGg1AUwRT1GUIXsy1rsFLU/gxykRCi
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

An MTD driver may release its last private reference in _put_device().
Pin its module before invoking _get_device() and save the owner for the
matching put after _put_device() returns. This keeps both callbacks in
live code and avoids reading master after the driver can free it.

Link: https://lore.kernel.org/all/sashiko-outbox-258556@kernel.org/

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/mtdcore.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8..9140898bf2c0 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1330,18 +1330,18 @@ EXPORT_SYMBOL_GPL(get_mtd_device);
 int __get_mtd_device(struct mtd_info *mtd)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
+	struct module *owner = master->owner;
 	int err;
 
+	if (!try_module_get(owner))
+		return -ENODEV;
+
 	if (master->_get_device) {
 		err = master->_get_device(master);
-		if (err)
+		if (err) {
+			module_put(owner);
 			return err;
-	}
-
-	if (!try_module_get(master->owner)) {
-		if (master->_put_device)
-			master->_put_device(master);
-		return -ENODEV;
+		}
 	}
 
 	while (mtd) {
@@ -1435,6 +1435,7 @@ EXPORT_SYMBOL_GPL(put_mtd_device);
 void __put_mtd_device(struct mtd_info *mtd)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
+	struct module *owner = master->owner;
 
 	while (mtd) {
 		/* kref_put() can relese mtd, so keep a reference mtd->parent */
@@ -1448,11 +1449,11 @@ void __put_mtd_device(struct mtd_info *mtd)
 	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
 		kref_put(&master->refcnt, mtd_device_release);
 
-	module_put(master->owner);
-
-	/* must be the last as master can be freed in the _put_device */
+	/* _put_device() can free master. */
 	if (master->_put_device)
 		master->_put_device(master);
+
+	module_put(owner);
 }
 EXPORT_SYMBOL_GPL(__put_mtd_device);
 

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
