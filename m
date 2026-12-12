Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232D8606A31D
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zhGm0WJ7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSwiDnrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o+XjhPMWYXduWhcJtoIRY25uPi1WVajzWFW3fhArw5U=; b=zhGm0WJ7OQbjdWH6vdjGY/mKz0
	X4pnAqcfrA9H5Y3FSUYGfqwdf4gpF2No4QRwm3V1AG4IvZ3qZdeuCwtHaUdgyYohIUsm/wSjeZ/CG
	WuZThIua1DqNFK4ohxc6sE4TR/ZaBC9IlQ4W8/MDQWXOkSgNI3Ff4YaxeB3ExWmvAVbMwlUbzxlIN
	o5htubIsBnHERBW//QX4wI2GvvilNo39PafZWC1Lk+oImYA0yW1V1L6wEw7wWnAuw3CDAlrNm+UgK
	pJoaH4bqGbPwiQ+fetq86Qw3aj1z3lopr/LACzXouaICiYo7EhrfbI4QO+4WFR6NQ2pFJEkiMA49j
	jdT1QzAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGcV-00000002apG-15X9;
	Sat, 12 Dec 2026 06:30:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGcR-00000002ao9-3dzL
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:30:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7D46611AE;
	Sat, 12 Dec 2026 06:30:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057006;
	b=KXV9IuaZTnITIURxrkUrmHqnlqWvoGoT8TVwIV+NQO5Y4dIF1YCWHdWKnW+a1XvhleTt
	 0e72LIsVt5d1UH4JnO6DirKcfWslIABT2Kygfr/hr/ULw8dipgWI72yD3h6/s7mAFVz5m
	 0c1mdNItr1tGmgunOmAK0HaTiMp24HllFlVZX90wDsaYhHOf2Ee3Kty4Di+nBZdLc1O5h
	 bBfHE5swcbT21garQw/cqt31ppY9+lzjbpA51uf2Mm0tQ8atLxO0obf9+SsebVzBvNLD7
	 gmc25Ca5SDOoEdV6v0v9hRHqCmuL0xvuU67sole37e8Fqgx8iQJ44sw5TuORCZ6rJCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057006;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T9/64vgCBGfaahhEDgoRFZZARnT6MX2dBBFdpHHwTug=;
	b=E1ICzT+cXzI3aiRU1+eB0He6xNFxTSgHILZDyKXWQMZhZU3U+aWXrL+jA1G6184sBnLW
	 5x92NFAZxPhUxtnBywVRKEvLrpbk4i0X27vMgqbOc7ZmDXr+gGmsuboOxoi5IbnfKhydE
	 D7HkZFqcE4hA8TWsE8C+/cJPFro6do6uzljZSMP/yMRE7hS6eMaE3ZX3UBFZF8JMyeYfP
	 3H94KPUFUI33TCyiC46Q2sXRL07hFroAGXDpgsvd60s8tPiZlqyxtW/AbYQbU6XJtATww
	 hksahvhsIZxFDb9OZuFs3ikibotO7LrJcV1wRE9ipAw8WAqyBl7sqUkK+0Bp+Vihotw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E37EB1F01568;
	Sat, 12 Dec 2026 06:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057006;
	bh=T9/64vgCBGfaahhEDgoRFZZARnT6MX2dBBFdpHHwTug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oSwiDnrBi85YTyc7WPjGF6kGXBNKRhsGQWchdgKwEZQXf366CyXS/qSg4r1Y2E41M
	 xBxm6bucfg7KlKu647kQZ6XRF+vmpVrNV9ot1QlquoBGlg5uxojxlmdoLl7QfyDeJV
	 QWNDgUahSaiN8OwPuwHAHbT/2ekzeVngssUH0RGxNuuKwT4wLLiwN487gJNy90oWt+
	 1yaz/fbv4AGk/zzQYpuuLLtjD5vWpI5ztVZezCjBVcfd8PLtKLxwaYRPShxYyLQuJf
	 mhMailEBZYFy22pt8lrz/F1XfVAKPMOYxvSifE0l0Y7Snm8ucRGGLxu+0gf/kIhJv0
	 oqAfBjxWVEtpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76DF352CC3;
	Sat, 12 Dec 2026 06:30:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:30:05 +0300
Subject: [PATCH RFC 2/2] mtd: Finish removing the master if a partition was
 already absent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-mtd-callbacks-v1-2-66268d573fdc@gmail.com>
References: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
In-Reply-To: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: James Hilliard <james.hilliard1@gmail.com>, 
 linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057003; l=1481;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=eBo4mgmPJAeJg9DOzQX+QgRFLwslWEeBbKXo4NYcMKs=;
 b=7kSCaSYhBY5Pt9q/HDFcbKsOTzP8zC1sLdHf4TrZHzXqQI7LEysf44zqsjn5eGF7M3gQQ+JFD
 i63nbLrsAFUDhNk7VmGmufQrlN2RKIwANxdowMcjkbthpiOFobhlLBg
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

Partition removal walks the whole list and reports -ENODEV if an entry
is missing from the device table. The master may still be registered.
Drop its registration reference as usual and retain the partition error
for the caller. Preserve the existing early return for other errors.

Link: https://lore.kernel.org/all/sashiko-outbox-258556@kernel.org/

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/mtdcore.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 9140898bf2c0..24d307d88cfb 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1204,7 +1204,7 @@ EXPORT_SYMBOL_GPL(mtd_device_parse_register);
  */
 int mtd_device_unregister(struct mtd_info *master)
 {
-	int err;
+	int err, ret;
 
 	if (master->_reboot) {
 		unregister_reboot_notifier(&master->reboot_notifier);
@@ -1220,13 +1220,17 @@ int mtd_device_unregister(struct mtd_info *master)
 			return err;
 	}
 	err = del_mtd_partitions(master);
-	if (err)
+	if (err && err != -ENODEV)
 		return err;
 
-	if (!device_is_registered(&master->dev))
-		return 0;
+	/* An already absent partition does not prevent removing the master. */
+	if (device_is_registered(&master->dev)) {
+		ret = del_mtd_device(master);
+		if (!err)
+			err = ret;
+	}
 
-	return del_mtd_device(master);
+	return err;
 }
 EXPORT_SYMBOL_GPL(mtd_device_unregister);
 

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
