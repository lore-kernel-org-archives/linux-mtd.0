Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3329606A69E
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=49bpSr8d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn0vME5c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lg2pnvgNWN7uuEbC81T577mJNbzHuT/y3MmmaUs4Um0=; b=49bpSr8dVfd8KpuTxYRWRtdvKh
	1jKU69gSQ8ML7N95/9g0us2cXUnFd385xKxzluLgMzenAjpqb9q1jXbD2/ZyvAyrdh3Uts5XvrC9M
	1j0nvsL22O+Eb8LSKyk+OTvr5LGfReurHJreiDwiRdjafkUGLLOKw0/mI4evH43jph5AUmt9WKZtd
	ISeBULujRpNoNmIe5SY/xCww2TiqkOFh53r9JYFHD6n5atH6f401ufkFeNTUBMCwkx7QCeVppDXMy
	7tt03loOlSG5d71W2N7Trq+fehE9CPETGknxZw9/N+fCuzbf0byQJewWrzGdsfBKxRley/jmvw3wN
	6bbYQyUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwg-00000005pUO-2mfk;
	Mon, 07 Dec 2026 13:39:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwe-00000005pTw-1Zrx;
	Mon, 07 Dec 2026 13:39:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B55BA62143;
	Mon,  7 Dec 2026 13:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0AA1F00A13;
	Mon,  7 Dec 2026 13:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650795;
	bh=evGSDGi9ZiEMBJrrdusQqFFLnszxt8e89HotL/cJB60=;
	h=From:To:Cc:Subject:Date;
	b=Vn0vME5cRXK+JsuBc0u5xYTxPqEgzxPtqp7KwXUfsvnlBZX8T2q+MgQfYzFSfS0B/
	 FP93YtTMTpK5RwvMKuKkjPFwi7IlS7GH2a8J6fDfJ1grTPWvxlIdQXK9gn2UxuFCS8
	 /s3D8xK6iAdZBMKd2DK0roV6vH7tZiKhRbTLY+HeK+0mEfk2QmOELZaUJqUjheR7vU
	 sKpaeb1iWtEaHh7GLo3rNhUtW+i0y5nNJtbS/V09wrTin6THXguHW1z5ieSufdUStD
	 U8vem1ku3LzYW9crUziTHdIZhy9TwyKZhk99q7/w2eLBYUg6DlECxzpzrao+8Kn/qV
	 /Y4uTEeJ8YvZg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Abhishek Sahu <absahu@codeaurora.org>,
	Andy Gross <agross@codeaurora.org>,
	Archit Taneja <architt@codeaurora.org>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	Bastian Hecht <hechtb@googlemail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Brian Norris <computersforpeace@gmail.com>,
	David Woodhouse <David.Woodhouse@intel.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Richard Weinberger <richard@nod.at>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>,
	Viresh Kumar <vireshk@kernel.org>
Subject: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across NAND drivers
Date: Mon,  7 Dec 2026 13:38:53 +0000
Message-ID: <20261207133948.3527519-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses ten critical and high issues across Ingenic,
Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
grouped by driver.  The fixes cover ECC register offsets, return codes,
and buffer bounds, raw read and bad-block error handling, command
descriptor validation, DMA completion and unmap paths, and per-chip
subpage buffer allocation.

Cc: Abhishek Sahu <absahu@codeaurora.org>
Cc: Andy Gross <agross@codeaurora.org>
Cc: Archit Taneja <architt@codeaurora.org>
Cc: Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: Bastian Hecht <hechtb@googlemail.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>
Cc: Brian Norris <computersforpeace@gmail.com>
Cc: David Woodhouse <David.Woodhouse@intel.com>
Cc: Gabor Juhos <j4g8y7@gmail.com>
Cc: Guennadi Liakhovetski <g.liakhovetski@gmx.de>
Cc: Harvey Hunt <harveyhuntnexus@gmail.com>
Cc: Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-mips@vger.kernel.org
Cc: linux-mtd@lists.infradead.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Md Sadre Alam <quic_mdalam@quicinc.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Richard Weinberger <richard@nod.at>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Stephen Boyd <sboyd@codeaurora.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: Vipin Kumar <vipin.kumar@st.com>
Cc: Viresh Kumar <vireshk@kernel.org>

Lee Jones (10):
  mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in
    jz4725b_correct()
  mtd: rawnand: ingenic: Return corrected bitflip count in
    jz4725b_correct()
  mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
  mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
  mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
  mtd: nand: qpic_common: Clear and validate last_cmd_desc before
    submission
  mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA
    submission
  mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
  mtd: rawnand: fsmc: Reinitialise completion and sync DMA on timeout
  mtd: rawnand: nuvoton: Store subpage buffer per NAND chip

 drivers/mtd/nand/qpic_common.c                |  6 ++++++
 drivers/mtd/nand/raw/fsmc_nand.c              |  4 +++-
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c    |  4 +++-
 drivers/mtd/nand/raw/ingenic/jz4740_ecc.c     | 15 ++++++++++-----
 .../nand/raw/nuvoton-ma35d1-nand-controller.c | 14 ++++++++------
 drivers/mtd/nand/raw/qcom_nandc.c             | 19 ++++++++++---------
 drivers/mtd/nand/raw/sh_flctl.c               | 17 ++++++++++++-----
 7 files changed, 52 insertions(+), 27 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
