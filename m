Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D8B606A33A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 11:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LO43x3eA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Uo3+3bX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3i4MdrtTRZZw730iM97n9w/I9xrcg4b7yLMSziEiFcE=; b=LO43x3eAQith5FjCwpan2rZScg
	jf5ekbt/eEcPCXQOIJmc46vYUI1Kr8mwPgEW7++/Em9miiMxokvKXhQeNouRANuWSUqYo4nPcXOgP
	gB21KO28NW4zQgBVXeuBRthJn6NKAA/lvzLAFq1/IJCgae2b72UCGueOGvXIQwtQ1dbo/KlB/A3S+
	/20U4QMjOvxgiUNoG6Rh6aadgfSSTLaEV6eZqXL/GxBtxk7ch5SxaWFk0Q/YZmT3UCtH0CBKWSwlg
	7KuIq/PoICIAUN8sjtDKI+3gVJk5mNIEtrBrVcCWCoDK2cq7dsHAfyVgRc2MwpsqAFqhXFNMWULu1
	cbdoDorA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcSz-0000000EoOT-2j4P;
	Thu, 10 Dec 2026 11:37:41 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcSx-0000000EoNF-0mX1
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 11:37:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 501BEC08CBA;
	Thu, 10 Dec 2026 11:37:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C509C604ED;
	Thu, 10 Dec 2026 11:37:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8CFFE11ED1F9B;
	Thu, 10 Dec 2026 12:37:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902651; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=WSiP6fOSG2di45hqoNuQAMHLr91IyFXuGleKiY7xggs=;
	b=0Uo3+3bXFlrj4A2zoU0DAOzsYyr3GLGJ7d07fGetmKelLj+Hp/5XpUnBFrFGtGI/XqB/yM
	TPy/osSW3BoLjo091YN45VtbPZ5BaVqWEZDvEI7tI9WIIAusjvmMZHQKNfLhcvORTv1Iez
	imJfDLPeFfWfg/RpRen/VhV2Y8v8gb2QSENuB1RPX2lm2tIKrhhONDScEmlsaOf1NgrrUx
	R3G0NvaiK+XXpcPoJlQJV1+CTfbfd9xD9wwUW0+MRrewxRw2z5R9TNNaiwQPxMk4GeVMno
	5uXV88rMzYe0E0SA2g/i2Dn+eQmKtcQctPGbdQumLKErduO60Ohn32UnJ466jQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v4 0/4] mtd: rawnand: cadence: Misc fixes
Date: Thu, 10 Dec 2026 12:37:20 +0100
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OSw6CMBCA4auQrq3pFCjWlfcwLvoCmkhLWkQN4
 e4WNmpcyPKfSb6ZCUUTrInomE0omNFG612KYpch1QrXGGx1akQJZQDAcW9C9PjWxyEY0VnX4CD
 uTjiNa/swEdeyyqUuOdOgUFL6YNZFQs6X1K2Ngw/P9eAIy3S7PQImmChesgJkWRJ1kt4PV+v2y
 ndo0Uf6IdLiv0iTyLiWUAlNKql/xfwtUrLhxzyJh0JTxhlRpIJvcZ7nF0qhjrF0AQAA
X-Change-ID: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033739_373627_6D1A92D1 
X-CRM114-Status: UNSURE (   9.00  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Small series fixing a report dating from September on the Cadence
controller.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v4:
- Fix the resizing logic.
- Make sure we do not copy stale OOB data.
- Serialize the resize to avoid a possible UAF.
- Link to v3: https://lore.kernel.org/r/20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com

Changes in v3:
- Drop a patch that has been applied (from Frank Li).
- Rebase on top of nand/next, fixed, conflicts.
- Link to v2: https://lore.kernel.org/r/20261124-perso-upstreaming-rawnand-fixes-v2-0-69db17ad07bd@bootlin.com

Changes in v2:
- Add a patch resizing the bounce buffer before the BBT scan, which
  fixes a potential heap buffer overflow reported by Sashiko.
- Convert the buffer mapping in cadence_nand_slave_dma_transfer()
  to dmaengine_get_dma_device() so both ends of the transfer are mapped
  against the same device, again as suggested by Sashiko.
- Link to v1: https://lore.kernel.org/r/20261119-perso-upstreaming-rawnand-fixes-v1-0-0c95641b550c@bootlin.com

---
Miquel Raynal (4):
      mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      mtd: rawnand: cadence: Only copy the delivered OOB bytes
      mtd: rawnand: cadence: Size the bounce buffer correctly
      mtd: rawnand: cadence: Serialize the bounce buffer resize

 drivers/mtd/nand/raw/cadence-nand-controller.c | 63 ++++++++++++++++----------
 1 file changed, 39 insertions(+), 24 deletions(-)
---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
