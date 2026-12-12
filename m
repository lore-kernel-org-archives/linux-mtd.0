Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D0C606A33B
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T2mF0c68;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoVmLY1w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=coDXj88tPG5iwRjBgjRoVoqUTf6DYNjrIcz9peYXOu4=; b=T2mF0c682P7u/U6m8SdwjSeNQN
	xk0JayP5O0He33oWbCs/J92tDB1PYkjtv2cmExMbU0Ck5amKz0nX7jLBuO9yAQRxjm92o51IkNPfG
	wI6GWv7YlCNTklLnyiQ0dwhUjWUtkSlSwg65QBf2rk1kMus4aNVbMEcveDiudZsXylcFLoAWta3Ww
	GdcuOU8QUUBuQTRTTKNQz+lxLJam+7A8tzcxhQAtmQ5KyBb6nEt46aD5Ez7J4amm2Pl53SgvFVNSD
	ySN+whhMLHTMX2Ckcrhec1FmLHDaCNb9L6kFKoHicCIZS1zQ8ugCDv2ag4N/wBwMPx3sLvUSL/r9a
	EDkH9sgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgp-00000002bII-1l02;
	Sat, 12 Dec 2026 06:34:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgm-00000002bGg-2ae4
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:34:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0BA760E46;
	Sat, 12 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057275;
	b=FYLYE7FecDfCcFed7QE7xbohrE2ibWAGwKKbaHGarUDIMz7WECo8VGX3lfbqGTYVVRQB
	 r+hDaOPzUjnN5ZsD4lytqUA9SyKud0ZF9pvAWgeaaxYUVkBCBJ/O5krA/u0J04r4qtP7y
	 GA2TXW7yZfcSQB2TaB2cFEqqm5ByCsa6AqgBS5n/uJrJh/1dQQ+4+0pPRyZVRr5YDKzup
	 49X5K5CdxbxPgnngIf7cmIpwtaOI074FX22rei+BF6kZ9G9tlfrx2nHxZ36Wz3HSS1vqw
	 +BbHhWCDRC96F9ILA+UJMOio0EaBGjClUlOvp/dH0joim1e+rDJ1ditxT+dKje8Ym0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nUEgerjUxjJaMk5Dr63h3MRBdDbD9tLSid2Jgpxrx84=;
	b=hNnBGbCg+Kiyvkx0OAVuCp4wtfBdHJRzjzTBmVpRwyrGx1xOr6aSzf6O3J4RHuOXdA+u
	 cc7ZkCuhK6ro+//nowbfPJSchR1kMjmUjfITfdQ94d+YyXJgJ7kJRTzekdugC3UN048Hx
	 lW4vuAaXHkMyw6tECjVgLIASio9a8v0j4QNT89NQ4LVMNbe2hK0DhN6M0v05WuX0bnWSh
	 eNk8iZ1GbXQm9LXBZjWOOvGYF4yY8tVEWzl5Ghr9jyGBEPxu7emC4jZreTy6vMZVZyKXk
	 9zY2/THE+1pX+1VkKWlhsA5ADMbyN7HcL8vdccLk+Kuibu2HijBOlrFdueMYUdALGIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A2401F01569;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057275;
	bh=nUEgerjUxjJaMk5Dr63h3MRBdDbD9tLSid2Jgpxrx84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AoVmLY1w/z1suEYLoBQpNlS7x0EkauxWdjI8H85chNB8noaz+1KHXl04PMQ9fmnDg
	 /jFzMF8RHF5bai6zsih9uPX/mw+cql4v5fdDLNi0B4ddOyFumaRbAeSl1Zals3EwG6
	 mps4rtuU58yxN44/YG1rcrc+2y/WwrLPGkPUlcmmW2i9qe6eu/Uax/LAvJTTPsbGTY
	 /JMdnGwOgldKAuD1dtz/Wa3Xc1eqOLeeLi1w+Cdj0OdgJNA3x7YKnwS+0dCBqIz/2Q
	 HIdcplaqGfifcmhOUMJRplEpMuwNJCAn3mboUvG2z/kOa6Pp1FDmDBj356bhcWD04v
	 x5XFV3HoWAezA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B7AB52CD4;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:34:35 +0300
Subject: [PATCH v15 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-b4-cs7542-nand-v15-4-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057272; l=856;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=uLYeYYHt4KbX8W/j5ehScX3PgjD61oFgnC9O7lPpcQU=;
 b=ldLa4jeIQgSnmI2KO9cRYxRGwIUnT0UtQ5geR8EpqJVLj+rezmrDfzPftdRlXMsL0BbFPa6Xt
 ovXgqOzaGwoAW32vefhrBNNpr7cXLFm+gkwHeKNev5RpiJrzIHJGG2w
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

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..4945e796d158 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6919,6 +6919,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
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
