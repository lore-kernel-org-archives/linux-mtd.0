Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4547F606A337
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 05:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vSyPIGFy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWrmIXOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NCHoja7DWry0krx4D0ojL3Muq49GtCCWP4W11T93UZ4=; b=vSyPIGFyEtRVR7BzU53/LqWUA+
	fzyk0w8bXYTFhRGvWUFmH+3YEXDujuQsNQwUZ8a8CbLtmO820dEaJyTJkSdqj+8FqVAKG+MG5vUO7
	sGqcnPIoC08Lig9Vt419BM9alxy4TR/YQYZMh74W3L3K5ERCUatEM3Hy8Fx+fnXdfp9+UzNuXQ5yU
	xZV8b0o3kYLP8CD0ZdfnKiSn2OQ+FgpugVKV/8Zs78kb/I0qTtqjp9oCQnbhj8SEOmNZnuaXZu0OP
	Y7hfiMGN4CUn9yGhQ1K/Tw8I1pDk4cZqzPs1udDyIQxDgVqrVv+UhrVRX3ndPIGatTzMzAKPR8whO
	iZ3L2NPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGsU-00000006lGJ-1268;
	Tue, 01 Dec 2026 05:58:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGsQ-00000006lFs-3Thm
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 05:58:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D2EA45165;
	Tue,  1 Dec 2026 05:58:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796104686;
	b=c3G0GQ7WUN9+5Hsll2hEVR80FecEhUnp5CXN6METScl1NV3noF0nzF3pRg2BSmMqYEXI
	 0orpFT9vf4JV6nxpHT5Pkywk3ybE10OiqXAVjkg1ydnZdOkqTdN/bg1n9gvS08xvz/MWs
	 dM9Q3RRDEeAz/92upeIqKMoF7PD6rI/jcYKCWRvr47Icw0xEIdnWZ+eANjmzv0yhK+PK9
	 WYHDJfFTNdUNB8xmcAmqTVuC+4ltws9KahVkYaGmm2X387QUvRgTXvOAyyUWj7idopf0A
	 LXYohuEnmCePnMuViP5wjRCG91zD2OUxnQ5OPae25/XQ5+g4ZH9U8nKzrCbadB5j2bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796104686;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=fd4b3LYBPkMXh489RtFygNxWUvSvlt8n7aoK9quTrmx2Hn3X1RBEBMRrzgozQpQs6+44
	 vlQBgsKR1NqiFgUwOVQm1tr/ZSjDmAQpE1+30WPWRA88JwcUqzJ4N8R5uauvgt1JpgUOi
	 FSDs5kqkA1YGd81vMwGbF1hfbV3sOBIvifAakVZbOP0miOSrDdo/Dyt+TAiDzktTo+6IZ
	 Gy0w/WE9q92XfGboTlzSJLm/XfvUA9PAics345FyhwSRqIxi+XU98YiZ634JbiXSI9LYw
	 0cy3ADb1ktngzJZrX4zBFF/kZNjweDEpD4/GHjKfXjgCkQo+19i0MplHAqKvNDmy0IA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAB821F00919;
	Tue,  1 Dec 2026 05:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104686;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GWrmIXOZcldE9L2Q8nd4GPIFapT+4rRDcjRk414/H95WZxyfFMHALW4wPD54Uy/ji
	 A7gSgwFVCuoyOJeeQ7vL2Cl48uffumPOiGT0yEgaIvpfES2eqpzS2gZqB0otk5Zjwo
	 l/cgUAm/eRlTq2MxyisqZt0cmpFG9i7SXRB0XuOHLSU03Vu6boDM69mFE31k3C8Y+7
	 SydG4KG+f7RJUegRpykIfa5e0mXT9lSjvlOrTZgA/Yt22RZCTx+lufZpaszsq9H3Nq
	 DrVlG/pYHCK9OQPWwvbXlNnJupsaO+OB0aNluLy7OzmmALgNllf/gQ3YAKI8VxcvXz
	 0tc3GDPwzQ8KQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F64B4EBFA;
	Tue,  1 Dec 2026 05:58:04 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:58:05 +0300
Subject: [PATCH v6 3/3] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-b4-cs7542-nand-v6-3-e6b0d712745b@gmail.com>
References: <20261201-b4-cs7542-nand-v6-0-e6b0d712745b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-nand-v6-0-e6b0d712745b@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104682; l=849;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=k0G1zLfM4Qxwcp8LEzFwCNkEfCjNW435EmJBWtSiLT8=;
 b=knp8yuQaL3TDOnq5sgqHdbMJ4Yw3sHsJdweDYbGY7+5vVu/cDYCFrSvB3duIVAV8E5D3+YYW5
 DZLc9lKooAJDW/hFGQyTm65LL5+2AJW6WqdtnAoCPXUEtpHo8ZJHkX2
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..2524c5d59 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
