Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12439606A331
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZhUidmky;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=thNtxzJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TOXZk4de5zRv5PrgSrYECrljBNNoWtNYikZajbUN6G8=; b=ZhUidmkyGd3xLzqkc4ZKa7ig73
	yEdOM7e6fP30DtOKp+WeA/VK/H7s6H0LLorAaVROaUshfEvONuYBCLT6nEZamaypbyZrDlM5/9+rp
	+LhIUrIgVHvcH2UE2yTKd85h80Q8A9IXY6TQka4AdkWefNJkyZ+WrrBJjyj061BfNUMtZ4oTMcy5Y
	WXChWtHJ06kouecPv72xl1Qg0SUUWIo5sWDSHFh5DC/O7EWaVCV8TyC0k3egtcJsOutzAC707sETd
	sPW+6lgdYzsb62fqW8MFB2R8gI4FTR+6XLzCR3w/k8Htc3OzaY1hEw9Yzeq/UyD8ZEx+iVef8KVUd
	mcCDL/Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmPP-0000000DQIT-32GV;
	Wed, 16 Dec 2026 10:38:55 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmPL-0000000DQCP-36Ps
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:38:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0A8121A1ADE;
	Wed, 16 Dec 2026 10:38:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE5FC60887;
	Wed, 16 Dec 2026 10:38:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28D23103C1EDE;
	Wed, 16 Dec 2026 11:38:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417529; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yF+g4o9jVkBDXRztD/CG0zI64cctqNo38mJskJtCkAU=;
	b=thNtxzJLoLK2ciExnjYdTS9EVVH3TrGzAx2olY8/ELF7sjWxGbVxWG+jmd+e4s8MLQlx6Q
	0cNmh11lyyUwna4gB0HxFv3USZj1NqLOFtLPPVBPXUB21Z4ozus1ox387v53pxhF9CqyPL
	xRYKxxB1kZXohRD1JRN4LtvVq+FxiGwQN3syB9a5PJw3rVAPswYrDc4NctNsE8XvDGkIlI
	hGS+5Hipee2w0fFNvQAGJQOiVVbR4POjxYkOnCoIVTfIX05zW0IsDCIvRIszClHLOY8GCQ
	wo3tVZSZDDEIK5fIw46yun7yd65hmHKJWDaGKvJzgmpZyaJLLGqChTS0IeYRvQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 11:38:26 +0100
Subject: [PATCH v2 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-winbond-upstreaming-spi-nor-w25h-v2-5-3be65906a0e1@bootlin.com>
References: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
In-Reply-To: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023851_939710_4C7C8315 
X-CRM114-Status: GOOD (  10.16  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 64fd44acf039..561e8b47ef8f 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -552,6 +552,10 @@ static const struct flash_info winbond_nor_parts[] = {
 		/* W25H64RV-M */
 		.id = SNOR_ID(0xef, 0x90, 0x17),
 		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
+	}, {
+		/* W25H12RV-M */
+		.id = SNOR_ID(0xef, 0x90, 0x18),
+		.flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB | SPI_NOR_HAS_CMP,
 	}, {
 		/*
 		 * Catch all entry to make sure all chips solely relying

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
