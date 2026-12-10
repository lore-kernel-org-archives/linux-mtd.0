Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA756606A327
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1JqkOpjX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olemmiz8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DanFJZVeUOt9Er7EL5bzgZjIorKTKW+fZ9XemjbpIvg=; b=1JqkOpjXZuFCzMAxijvidd4X5U
	Fxdj/t1mqh9K6Uz6bowb+4NP8Ruick9jYEis6SvK0RhKZHfTmK3xajHZH+8ZnEGeiPr1nKhYcUHh2
	OHZCD7abH+9WRg3ort/oJiW6XackZLbzE2RBGicavUKWEl7b4PoTNXS06WJ4MfL+LIjBVgDpIKAum
	HCJE+kDUKHIineElzU7M/fWfJcE+ZWRXXC5J/1ClCvxrh1QIcRvg1sNQyYXcprH9OBNje9gebJWA9
	m38sm56I+efylcrnrlnPBD9JN6Eg5FBnm4yPVhq7c9DaqOBEmSzgdtoLdGrtjKT+k5ywKrSwB73/S
	a637xfuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcst-0000000EujJ-36Ke;
	Thu, 10 Dec 2026 12:04:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcsr-0000000Euiw-4A19;
	Thu, 10 Dec 2026 12:04:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2457360CBC;
	Thu, 10 Dec 2026 12:04:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6E61F00A04;
	Thu, 10 Dec 2026 12:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904264;
	bh=DnmUS62Io37ZJ7MvEPU9U5zkyAiKxQ+GMqBhsTgHBVk=;
	h=From:To:Cc:Subject:Date;
	b=Olemmiz8w6uSYoPic/8ubx44IPkbQB4pbwUg3fjMEZ6PGCtRc+OtKz3rdoMXNwEWj
	 8DGiRD5jcrGJkFjltTmWKPe3qLM17qNVNooNfrDg8ajAyxTuVvWUa7C9bzlLQVM5RZ
	 7Nj9urs4cOKA32zDj3NhzdE7/NdiNsfEVOo5XhXow5NZUMFGrJW+ILpqZGcXxp9rRu
	 N+K20QfLhpmkBfiNOEEKdV/F0VzfgvTff2FmbzrxApFCUvvoUCDlq5KHJZzNw36qDf
	 a6sBIyal+4u/JrjDsB+KGHWQZXXdBNx/42n1wJP77ltaz/0ElIISUSPoKRlh6YwkxW
	 /XpabcKZbl6Iw==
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
	Gabor Juhos <j4g8y7@gmail.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Richard Weinberger <richard@nod.at>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>
Subject: [PATCH v2 00/10] mtd: nand: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 12:03:24 +0000
Message-ID: <20261210120417.2190495-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series addresses ten Critical and High severity reports across the
MTD raw NAND and QPIC drivers, rebased onto mtd/nand/next.  The fixes
cover Ingenic BCH register offset and ECC error-correction bounds,
Qualcomm NAND raw codeword length, bad-block error propagation, and BAM
DMA descriptor lifecycle, Renesas SH FLCTL DMA completion and unmap
handling, FSMC dead DMA removal, and Nuvoton MA35 controller subpage
buffer sizing.

v1 => v2:
 - Collect Reviewed-by tags from Paul Cercueil on the JZ4725B patches
 - Clarify the 9-bit Reed-Solomon symbol vs byte-offset bounds in
   jz_nand_correct_data()
 - Terminate and synchronise BAM DMA channels on submission error in
   qcom_submit_descs() and update the commit message for nand/next
 - Replace the FSMC DMA fix with dead-DMA removal as suggested by
   Miquel Raynal (dropping the Stable tag)
 - Rework the Nuvoton MA35 fix to grow the shared controller buffer via
   devm_krealloc() under nand->controller.lock as suggested by Miquel
   Raynal
 - Rebase onto mtd/nand/next

Cc: Abhishek Sahu <absahu@codeaurora.org>
Cc: Andy Gross <agross@codeaurora.org>
Cc: Archit Taneja <architt@codeaurora.org>
Cc: Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: Bastian Hecht <hechtb@googlemail.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>
Cc: Brian Norris <computersforpeace@gmail.com>
Cc: Gabor Juhos <j4g8y7@gmail.com>
Cc: Guennadi Liakhovetski <g.liakhovetski@gmx.de>
Cc: Harvey Hunt <harveyhuntnexus@gmail.com>
Cc: Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Linus Walleij <linusw@kernel.org>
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
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: Vipin Kumar <vipin.kumar@st.com>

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
  mtd: rawnand: fsmc: Remove unreachable DMA support
  mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips

 drivers/mtd/nand/qpic_common.c                |  19 +-
 drivers/mtd/nand/raw/fsmc_nand.c              | 181 +-----------------
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c    |   4 +-
 drivers/mtd/nand/raw/ingenic/jz4740_ecc.c     |  15 +-
 .../nand/raw/nuvoton-ma35d1-nand-controller.c |  17 +-
 drivers/mtd/nand/raw/qcom_nandc.c             |  19 +-
 drivers/mtd/nand/raw/sh_flctl.c               |  17 +-
 7 files changed, 67 insertions(+), 205 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
