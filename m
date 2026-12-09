Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA25B606A6B0
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3hCAYi/8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpYwqk0m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p7n3jljbEnpFn4iCYQ3zxjVjKHMGWC+vEwl2uOItQtU=; b=3hCAYi/8HQmiazr3Fxcq+d1c/4
	MOkPJb/ahGdeVrT4UlPUvn5KagxANgsB104AUs7i1K+CY+EkGUjiBK2AR/yKVpWPW3P6rfM5uoIyz
	wauJJLt+MWAjn1TBvOsimoxclW6K9RuWe8D6vreGrP50peYyWXAkRnJ9Cqe5fxwspKZSHprDl2E4P
	E1CDzc5Q5uIcIUDG5rAkmoB8F8dkwkBbNMMcT6rSZ4W+hlMptGQVujFD34Ug9ZnJukUAqZ9gEJcWm
	a3/SmWbhspvPdwuzlfI3luH1U8tC6GMh6bkWDA3PtVTB8jXLIns/zbmR+IP9hNQk8K8IE+6v6TlqQ
	+ecv64ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExK-0000000BZOg-1lf3;
	Wed, 09 Dec 2026 10:31:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExE-0000000BZMO-2TkN
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:31:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC41562061;
	Wed,  9 Dec 2026 10:31:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812279;
	b=IfKYb0puzOJp8yYld6Ce7CetGJ9YbRFjkzHyDnd7cR6+urEXsNbLZeJuLXxHW5DtFJGv
	 Hwz45ZVasGHGoKHnQq/pGHwmuc+O2LbL+kkSKRSJrS3X1mBhKggIfoBkiVNYqHkJU49ee
	 /UFrqyL+Cauc6rbge4jPdacAAkhgBY+KH/R03OYTuRmxllZf1605J5I9LgfEhOtjvpLj9
	 pir6eXQ5ceUF0SCrKp3OMIEKbvDPsn8NYMGyEls5IJEqAVTlq30IBkxHlliVD6x4gmxYp
	 2CEDphWMHPafnnC4S0cuJGGg2WCO69uJ31AUaEvsY/fMo0oTEHJlfbii+rjBMe6LeQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=rxub1eCPpAzWP1nm2DfP1sUwU0ySzmvztSVq8nePOKeNfdLruERhe/CaUhNHwZTDM1Yc
	 +rFZTOjX1tgyOqQSx0ym2wnbW1rv3wyXBpn+hZzEMCvXvMUYEjxUMPtAZoYz+9vuDiDoS
	 6Des0TWyQ4biZ+pP8AEFA4Yt2d3n9bzuOJ89O0ym5MhXO8ElkTBoOWFDJeBLSXsOkVTer
	 /+mLhG7MZD9PJOPfKQhl7XpNZ2EYWyhu4Os/HTc8GGHBieJoE7pnwC+xf4zNakt/uaBkN
	 0vEYprh7SpQnMSqhdBFm7Sx1jFD3KT+5NKz9MPUxm6nOaIATo8RokcY2Ec9pFSLLh5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD9521F00A07;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812279;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lpYwqk0mvgWkVizZkdrFUCa10b4gJFBSD7TAw9TDz/okyyHuKLYCPopx/cnr5aknt
	 0OdVc47SyeClCebNCcLH8WYrNcTrWL7TrMzSHewSROvWWpJD5wQB3HMoXjjZUZ0fY8
	 4s44Rg+Oz3IRCLDtW2riwyr5A+GXDDsX8sIXAqOwYtFLY0jx02b75lX7uH+MnhVBNL
	 hkjxu8oPA1aryJvgAp9sR3Ujut6Krgod7qzBdhtr3v/Sk9/q0k7KoPPcylZshXwJNd
	 S59NlWiKIRwbbyZaKQ9Okl4l9IH0OHP5lGqh6tbNcu5lVhRR4ED8epfXbz3mXl9vUe
	 sH+fbrlNSKMog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BF4651861;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:31:20 +0300
Subject: [PATCH v14 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-b4-cs7542-nand-v14-4-4f422ea36109@gmail.com>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
In-Reply-To: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=850;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EyojFntfnoxwVR5BME5tIS8SPb72GlyivxOBp0XHe0E=;
 b=1ti+2V6ztTtZDmI2R8Ndm4gywv5nV3ygKhEKpXSR7F5Z0pPfkhpI/R196nAS6H0lr5MJtkmAr
 Y8YgRPUZmyMAcQ44+rm7pz8z94TnnEFFTrXQBam5kw61/GXBsSJZNnV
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
index 44540a1eb..ae3e2137e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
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
