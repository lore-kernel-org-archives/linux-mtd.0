Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F81606A335
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hq0OMCNQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mhfc2t8J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ptOYpoi8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z2127HyqpFZ9oyx2mmbAcymi8FOzNeCNBerE93PF4Fk=; b=Hq0OMCNQ44RNoUa1QXwIo+Zqdf
	iAacuNF+ekNd/5M7FwOtfWuMjS3ydLnWCWBPZTzAsKyv03jTDsnoDJaQ+FkechWqqy2dEkqAx1RFB
	LbU9lQJbvhn+jNqc/fIubd9lGBcqyATzsZWkUXSiD4Qd6g794QHfANLEa8lg7sciJK2NLWcBs3HAW
	LMsClJJb390fRKVFv/s5AnzAYV/ufjTjINOsdY9Ti1ewyy6GX1T22Fw4yA8YGzHiAC9PgrhXZZ8np
	ihcsTkttgRs326AhFuClrJk7qeNU5Ecyh0Gf00tydqVUS4MeehDOS49Dwh7IgrlrPlYsmpXA4iHcd
	yrr2WiDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJu-00000000cuu-2EVh;
	Fri, 11 Dec 2026 12:01:50 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJt-00000000csi-27GX
	for linux-mtd@bombadil.infradead.org;
	Fri, 11 Dec 2026 12:01:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=pBNpyy3amXYhgmVR1puInifB7iu6DtFXIgNxd1PdNtc=; b=mhfc2t8JX/o292ulE3N0eCzlyW
	Had7IUNjZCIlg2ZYcb8u947TY6vBKqVN8Jb47OXTmqacfAbP7TL1ldTkkQ9DwFpbAoNk9Y2DQL+B5
	55+Dr/2BVEC7XA5xuyT92EwmjC/jgd5A+TV3fzvo9XRCZ9F4NcVcJkn1vRB4E/81NrNapyJfWgFcW
	P77P9VC9Zheuz702Mx/mdPTQ+KcbP+hoQJ7NNoSUUPva8pc4duNUV6Y0uXMUjeKMESXNYkOLLKi2D
	xVQ7bYrwstQerapc73xgXZ5wUitqWX0I4fuTFFghGLy/ZWCvmMuh0gOhELIpQEcNbrJEw1GnarDAp
	PkkJALHQ==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJq-00000002b8q-18vQ
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:01:48 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 001DAC0A240;
	Fri, 11 Dec 2026 12:01:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 14D1C60223;
	Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1D73B11ED00CA;
	Fri, 11 Dec 2026 13:01:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796990504; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pBNpyy3amXYhgmVR1puInifB7iu6DtFXIgNxd1PdNtc=;
	b=ptOYpoi8s4w9cvJG+4mQ2+GHm2yxc4f+z+3KXovfXbX8fqDwdAk/QyWTFBMvLANU9sweW1
	bJfe0sKgCY90vDVLo+aiPKFqM/Pupjj2EdjOqhqWUPRd6NZqdN1xkl0XWnRy/xHfaem74S
	KiXdFHXa0kCrnvnOS82mMkohB1e//tcOoqQjNSmlDh84DOYhZVyqj7R6w7P2szRhEIATcR
	cLWUwuwwhkHY+hD0h69J5BP6+X0GRNZySomABRAmBdk0m8sn8K839ENNwPcUuVYgQRq+SY
	UIuxjp8itnQfh7uo3/IgTaGUHj+6jdtPNS7uS2ziYHRLoSzB/s4rKBA3RfAGBQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Fri, 11 Dec 2026 13:01:15 +0100
Subject: [PATCH 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-winbond-upstreaming-spi-nor-w25h-v1-5-73aedf953359@bootlin.com>
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
In-Reply-To: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_120146_288309_61AD4FCE 
X-CRM114-Status: GOOD (  10.42  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W25HxxRV devices are Winbond new automotive 3.3V SPI-NORs. The -M
variants use a different JEDEC ID (EF90xx) than the -Q ones which share
the W25QxxRV IDs (EF40xx).

16 bytes chunks are protected against single errors. In case a
non-aligned or repeated write happens, ECC is locally disabled until
the next erase.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
No available part to test.
---
 drivers/mtd/spi-nor/winbond.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/spi-nor/winbond.c b/drivers/mtd/spi-nor/winbond.c
index 324a1f9aa238..6c217653a806 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -552,6 +552,10 @@ static const struct flash_info winbond_nor_parts[] = {
 		/* W25H64RV-M */
 		.id = SNOR_ID(0xef, 0x90, 0x17),
 		.flags = SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
+	}, {
+		/* W25H12RV-M */
+		.id = SNOR_ID(0xef, 0x90, 0x18),
+		.flags = SPI_NOR_QUAD_PP | SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
 	}, {
 		/*
 		 * Catch all entry to make sure all chips solely relying

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
