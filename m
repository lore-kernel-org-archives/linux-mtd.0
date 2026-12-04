Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD90F606A338
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 07:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FgWA4F2v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=d-robotics.cc header.i=@d-robotics.cc header.a=rsa-sha256 header.s=d-robotics header.b=eNoDQ+LB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:From:CC
	:Date:To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7Pud68bTAeoAq5brxiAGEpMRc6Ee4HNxFYoBDPFkXQE=; b=FgWA4F2vEgRYL605bTpptQV1a3
	FdZQLRDPKl4chx31uC4O9kh1Nc55MLrliYgHsKn2sBhZUvZesnQwOAqt1JDJVQnA5ihR45jTO/HQE
	SNgkezaQ/BWRLXa1ZIfgQ2i8/Aa04EhsPvqwCbfLvSbjrV0D65NgvnpzJuv0s3CJ/2Y+iCtUcbL85
	5a+sQcPmygRjHbmD+SRg2nBc9mFkkyws4hvWV+vTk4HLcagGaLuxTd/MGl+s9E0cdK3SuSgD5AOF2
	LdyVSaXjgAbAwXxMatLzm6bqbzrRuAoq+2N7sjozDJZxc5TWsFaVhNgQA1P+hIdJ2k8mEWevxCY+t
	ZsEh5d3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZO3z-0000000H1MJ-0KwP;
	Fri, 04 Dec 2026 07:50:39 +0000
Received: from spam01.horizon.auto ([42.62.85.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZO3n-0000000H1HI-1YGK
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 07:50:34 +0000
Received: from spam01.horizon.auto (exchange003.hobot.cc [10.69.1.10])
	by spam01.horizon.auto with ESMTPS id 6B47nKV7016735
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NO);
	Fri, 4 Dec 2026 15:49:20 +0800 (+08)
	(envelope-from tao.lan@d-robotics.cc)
Received: from localhost (10.9.0.252) by exchange003.hobot.cc (10.69.1.10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA256) id 15.1.2308.27; Fri, 4 Dec 2026
 15:49:20 +0800
X-Lms-Return-Path: <lba+26b12707e+dd8985+lists.infradead.org+tao.lan@d-robotics.cc>
To: <miquel.raynal@bootlin.com>, <linux-mtd@lists.infradead.org>
Date: Fri, 4 Dec 2026 15:48:39 +0800
X-Mailer: git-send-email 2.43.0
CC: <richard@nod.at>, <vigneshr@ti.com>, <broonie@kernel.org>,
        <linux-spi@vger.kernel.org>, <vikrantyadav4802@gmail.com>,
        <linux-kernel@vger.kernel.org>
From: =?utf-8?q?=E5=85=B0=E6=B6=9B?= <tao.lan@d-robotics.cc>
Subject: [PATCH] mtd: spinand: Avoid encoding the plane select bit twice
Message-ID: <20261204074839.3822300-1-tao.lan@d-robotics.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Original-From: tao.lan@d-robotics.cc
Received: from server-P1GENOA-D12-ATX.. ([58.250.251.58]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 15:49:17 +0800
X-ClientProxiedBy: exchange001.hobot.cc (10.9.15.110) To exchange003.hobot.cc
 (10.69.1.10)
X-DKIM-Results: exchange003.hobot.cc; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: spam01.horizon.auto 6B47nKV7016735
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-robotics.cc;
	s=d-robotics; t=1796370569;
	bh=UKP22uiopxBNjIQYIcCzpMv0mzM7yA2MhUN1xPWGh3U=;
	h=To:Date:CC:From:Subject;
	b=eNoDQ+LB4fUnocHI8kSkgKjecSwb1WPTAZzebXSLsoO6Q98KLq2g9V0Y/lt4sBBYl
	 aTnuZJAnbjil4pIjq1stmMJw7SB6RZ/DKLsOgS3CpHiHPhDn4iyZ/83m2Q+bPm3wcj
	 jWJtnwEQNze7wsXY3ZYsHLAttxg4JnzGqM89d24/6G4dJhY0rBw5Nl1sWrzuV12CuH
	 eCgnrTsSqmPQt+YBlVNhsg1bgnIzofDQ3NAx/ZP1+OolzR27FDm1xQ/jUkleDzfXqV
	 1oWYeayEKnCrun/BTw4hOLv3DrJ7WbcE0ubnd5TR/C3a/cpjGA+JQPF5JFvEN1Y8BR
	 MjLya7a/RTRww==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_235027_976996_D549F502 
X-CRM114-Status: GOOD (  10.01  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "tao.lan" <tao.lan@d-robotics.cc>

spinand_create_dirmap() already encodes the plane in each descriptor's
base offset. For devices with an explicit plane-select flag, the cache
read or write path also encodes it in the column passed to spi-mem.
The dirmap fallback adds the base and the column, so plane 1 on a device
with 4 KiB pages starts at column 0x4000 instead of 0x2000.

On an FPGA platform with an MX35UF4G24AD, programming odd eraseblocks
completed without an error, but the blocks read back as erased. On the
vendor kernel, removing the extra encoding stopped the whole-block
write loss. The tested device sets SPINAND_HAS_PROG_PLANE_SELECT_BIT
but not SPINAND_HAS_READ_PLANE_SELECT_BIT, so the read-side change was
not tested on hardware.

Keep the plane encoding in the dirmap descriptor only. Pass a column
relative to that descriptor to both dirmap helpers, as required by the
spi-mem API.

Fixes: ca229bdbef29 ("mtd: spinand: Add support for setting plane select bits")
Cc: stable@vger.kernel.org
Signed-off-by: "tao.lan" <tao.lan@d-robotics.cc>
---

Notes:
    OpenAI Codex helped adapt the existing fix for upstream, draft the
    commit message, and run local build checks. No new hardware tests were run.

    The Airoha-only proposal (Message-ID:
    20261130162743.12168-1-vikrantyadav4802@gmail.com) addresses a controller
    that interprets offs as a buffer offset. This patch keeps offs relative
    at the common SPI NAND callsites without changing the spi-mem fallback.

 drivers/mtd/nand/spi/core.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index e88374529..176fd8bcf 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -531,9 +531,6 @@ static int spinand_read_from_cache_op(struct spinand_device *spinand,
 	else
 		rdesc->info.op_tmpl->data.ecc = false;

-	if (spinand->flags & SPINAND_HAS_READ_PLANE_SELECT_BIT)
-		column |= req->pos.plane << fls(nanddev_page_size(nand));
-
 	while (nbytes) {
 		ret = spi_mem_dirmap_read(rdesc, column, nbytes, buf);
 		if (ret < 0)
@@ -625,9 +622,6 @@ static int spinand_write_to_cache_op(struct spinand_device *spinand,
 	else
 		wdesc->info.op_tmpl->data.ecc = false;

-	if (spinand->flags & SPINAND_HAS_PROG_PLANE_SELECT_BIT)
-		column |= req->pos.plane << fls(nanddev_page_size(nand));
-
 	while (nbytes) {
 		ret = spi_mem_dirmap_write(wdesc, column, nbytes, buf);
 		if (ret < 0)

base-commit: 14b6830335eb6d70dec7a235094d66c22d38eb07
--
2.43.0

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
