Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9190E606A32F
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 14:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TvAjKwWW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6/WD3Lm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=46zqNQR/mcyhhMZVi+vhGpQrE9G7qOWtxVrvECrJ5HE=; b=TvAjKwWW+G5uad3LSzEV1V5UO5
	Lz6AlOHcV1qZ3LSQx7QwsnW7Z5ugho9jSNtI5DFFOQGGFXwn6WZA+vW0lm81W7Vl7WTbjfmPqSV6B
	0Jv8Wy36jcat6VomnXgTmItYQi/anlOFpsAr2+RDrh42Qexip9t2l98dxP4AQDB96AlN/7steaL4N
	wEb43ortFWfzrxV8vgRSyTGS6Ek4MgqHvc7JEKWXyjmbxoXZ6+ppK0F8E3Ec32OWiYVcAtZmO1EJF
	7cHH3/orsQQgf4mcvsSx+YS3QcQzJvURCd/TkmtP+gz/eN4qmIq4kOo0V6MmR5LHEA86w0vFZTlbP
	XxIt8cdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIkt-0000000CIAM-47yw;
	Wed, 09 Dec 2026 14:34:51 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIkl-0000000CI7T-1Yvh
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 14:34:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E35024E4192C;
	Wed,  9 Dec 2026 14:34:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B182E601DE;
	Wed,  9 Dec 2026 14:34:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CCCB311ED19DF;
	Wed, 09 Dec 2026 15:34:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796826878; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=qJ9ZceT521M86O8W0EWVDx24wYmVO7RAF72FWhqwYaQ=;
	b=b6/WD3LmeVzrt6WXEDMXyUY2e9Nn0GrejQQxEREPZyH+iA9Ottb6kDKkBgms2ulCAJa1xx
	4TQv1l5gAFn/pmvKbHhCKZ66QY/ROe5NiNPr1aSANpEjjqh3I+rq0qotVJYWSiBRzgnWHx
	vmlb9klKNv1TW0vbkQHoYJVWeTJdQtpZDaP3Lgaxjesgq8VSXjpymmUzTO6nbBVXUUP+uC
	nvd8L42qqUMPOwAIlCEp66l3ocuD+cdxtVqwA2XcSrBNFHLYbRduTA10HbbFbkXY8CCTOW
	rjbXWp60Y73O62KSz8XLjWLmNlHhDcuPBbvb7s6NcXz9oK8DX4vrHZXaTBgATA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/2] mtd: rawnand: cadence: Misc fixes
Date: Wed, 09 Dec 2026 15:34:31 +0100
Message-Id: <20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ7CIBCG4as0rMUALTS48h7GBT/TlsRCAxU1T
 e8u7UpXuny/SZ5ZUILoIKFTtaAI2SUXfIn6UCEzKN8DdrY0YoQJSqnEE8QU8H1KcwQ1Ot/jqB5
 eeYs794SEO93W2nIpLDWoKFOE/VCQy7X04NIc4mt/mOm2/m9nigkmRnLRUM05MWcdwnxz/mjCi
 DY9sw+RNb9FVkQhraatsqTV9ltc1/UNF5bN1SIBAAA=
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
X-CRM114-CacheID: sfid-20261209_063443_628792_BD925AE9 
X-CRM114-Status: UNSURE (   8.79  )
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
Miquel Raynal (2):
      mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      mtd: rawnand: cadence: Resize the bounce buffer before the BBT scan

 drivers/mtd/nand/raw/cadence-nand-controller.c | 48 +++++++++++++++-----------
 1 file changed, 27 insertions(+), 21 deletions(-)
---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
