Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970AB606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 12:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GLhOyivF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYH4TkQe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=q2gywdwDr5eIod6U5lgk9cWMTgtiCFMDicV+Jj7IdYo=; b=GLhOyivFpxoFcrssimz2YGvK3U
	eviJV3r35MloMiI6HMsODgLRFBrU1hT3J5+o9Ylz7rmeL/2r4I0KL1Hv09xrZIczeOV+yq80KAtLu
	Nt/9TfOZZnv0k+HmyPAItst8Jty9e7ScXFmStNzETMuRjCyy/HTgXK2QQAEgXOZqN0jQTRKojYq0O
	uRYa0nf87zcYvgLQ+D8E/NrsSOIzsqapbIaLa+k5jShRUNBgRBK2ObxH1EZ1tKgziTxdfzKQ3B60s
	Op46dbBPhi/ibCTEXVbyd1WB9IqzVcYukua7Xrsino755Tsw8oAgjv+fril734BIEqs+eI5Zs8MVj
	mdB0X9Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc4J-00000007vaN-3IOd;
	Mon, 21 Dec 2026 12:00:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc4H-00000007vZv-1VgS
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 12:00:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 016A7406F8;
	Mon, 21 Dec 2026 12:00:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612E81F000D9;
	Mon, 21 Dec 2026 12:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854440;
	bh=3jrRapt30l0O1Q/cXXKWmBmH03IwP4Vyf5zwgpqSQ5o=;
	h=From:To:Cc:Subject:Date;
	b=ZYH4TkQeykJfE0UGVn0g4zhxEBk0TLiqGaiNMMn0kmjWhQqikb7uJW/OUmh4TNh4Y
	 pYSw400phsgMZBwM5KIdNchP19MC/htm0C88FrDVJ55VVWubqGFwTnJZ8IuYjNXyJI
	 YRLLcyD4WQwsUBEcKv5FVzqXY9lC1ZDPs/8YJrx5xO8NTPwuI8yIEXOe/MrHvHQsPO
	 wXOv4FDQGc9FGbzbWVjCzFrDv0k5NLK9lIekn2fF70kQhxq54rUcKMvkoA6i3VBUcP
	 7oYsCg1Rc7Kdd9YZauF0CL44DW8cN6ARL/jfjqIM2kxWap8gj3f4LqnR7ZYNyeONCu
	 HIahiLZbWD9dA==
From: Pratyush Yadav <pratyush@kernel.org>
To: Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	linux-mtd@lists.infradead.org
Subject: [PATCH] MAINTAINERS: remove myself from SPI NOR maintainers
Date: Mon, 21 Dec 2026 12:00:26 +0000
Message-ID: <20261221120030.1046262-1-pratyush@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have not been able to dedicate pretty much any time to SPI NOR over
the past year due to my focus on other subsystems. Remove myself from
the maintainer list and add a CREDITS entry.

Signed-off-by: Pratyush Yadav <pratyush@kernel.org>

---
 CREDITS     | 4 ++++
 MAINTAINERS | 1 -
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..c8d4507f3244 100644
--- a/CREDITS
+++ b/CREDITS
@@ -4545,6 +4545,10 @@ S: 542 West 112th Street, 5N
 S: New York, New York 10025
 S: USA
 
+N: Pratyush Yadav
+E: pratyush@kernel.org
+D: SPI NOR subsystem development and maintenance
+
 N: Masahiro Yamada
 E: masahiroy@kernel.org
 D: Kbuild Maintainer 2017-2025
diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c465a4..a0c152b4fade 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26521,7 +26521,6 @@ F:	drivers/clk/spear/
 F:	drivers/pinctrl/spear/
 
 SPI NOR SUBSYSTEM
-M:	Pratyush Yadav <pratyush@kernel.org>
 M:	Michael Walle <mwalle@kernel.org>
 R:	Takahiro Kuwano <takahiro.kuwano@infineon.com>
 L:	linux-mtd@lists.infradead.org
-- 
2.98.0.rc2.307.g244b56dba8-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
