Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCE3606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 11:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePqNPQXX;
	dkim=fail reason="signature verification failed" header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Zn46BuOo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=fnbknoKT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eDhMU0PijHk+O5lYSatbcU3XkHPz1XH06JjpwMmYzM8=; b=ePqNPQXXYe0x7yPuvOOJ8akv/v
	bkG+xUDUO465Ly2Sq7yU5mMmaD9kKEGNoQbkoF3xgU3k+tIr1Y170XdOKLC06b26QnB8c1+zPuzVS
	g8xOHF8D6FPoCJAmA/XokpE+CekJpGL4hwI1iNExP8WkHlos9umrjctNFBT0JNickCEJHoO4j+t5I
	Fo2ghskR6KgWrfZpLzm/03AeJjRNsNunRGluZtBrcMZrkLN9uzXpA4SC1j5VzhkgCZgARD1g/XPIg
	xyYvvUV9XWUxj7uZUn57lYmvOYNWoUkW0qysKinoE9smOpp1bo28sh7VTPGhTqaS+kBW8K838a42/
	BXzNbG8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWtG-00000005Nop-35xu;
	Mon, 07 Dec 2026 11:28:18 +0000
Received: from mail.mainlining.org ([5.75.144.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWtD-00000005NlJ-3IOi
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 11:28:18 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796642874; bh=JKW7X38yKElLyRBDipVP7Fy
	o3BNFQeivew34QHZz7Qo=; b=Zn46BuOoUE55CzzUaI5Y3uqUQp5Gv8LWbaKzRXt3QyDcWIX+Rv
	flIkLUxAMFLvjzvocBQ80oDi8giQUVm8UhCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796642874; bh=JKW7X38yKElLyRBDipVP7Fy
	o3BNFQeivew34QHZz7Qo=; b=fnbknoKTdSa1r7HXBkLtbKmgzXxzsym4SXZoL1Ii439LaChNna
	3U7bE4Z5f2lhYwTws1HN5QSwebihvxGsLISPX0qeCb1f4/xQ0MjT9L0O4QF9l8sGv/qz23yhuLH
	x8mfHqTs8/16Irigv9LiYbkyQ56u1tIM6e7VKHRJ/1MlNtLSuSaARd+BSklIfC8SOanQAmOFl1C
	IRXEMqjjvzLLh11oCG52DLUQlr9kTX5JYKojDVFat2KBUxpX9M0drUwRfucL+XNrDjVe73sX+gP
	F0jswSqFVxJxFG9DBSgzwKW9RwqgLnc/WY6pP1c0fN0cDjNULFOMENPt0xm7nXPvNuw==;
Message-Instance: m=1; h=sha256:B5/AtFng3Citjv3zbqS3ufqk0tQEJ1bL67nvmzuA
	b/A=:VKVEema8JbxUICYEzni8Z5XgxPtbXemQq9L2zdd9C9Y=;
DKIM2-Signature: i=1; m=1; t=1796642874; d=mainlining.org; mf=PHNldG90YXVA bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHNpcmVlc2hr b2RhbGkxQGdtYWlsLmNvbT4=,PHJkdW5sYXBAaW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtl cm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+,PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+, PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQub3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNl dG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hhcmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNv bT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJu ZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2Vy Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:eYnmwk3VQ8SwfetEGO0g VAeXwd+tTvUNZsDrhcEk16gLo+TXJWYB0rzOVZAfVSGjGPk/0mua8EwYdExACNC3DQ==| v2-mldsa44-20261206:mldsa44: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
 AAAAAAAAAA8gMkI=|v2-rsa-20261206:rsa-sha256:kdmmP6UbKRib3SczmEE3oAMtgMMp 5RBKqaHQVt0GsLpDt6noov9Xt3shop8iRdEpNjTQsoxBoU4AQTvEdU0jA0EEivKH5z6/mwOt elnu7URycn2xLRRJyG8ri5GMOHh82l8P7s41KziTKpE+zKTfjUBMJjTtJqZCKcguM9qwNEm0 35XJPyIGDmue5DJ1lbab6ZNkVoTmEBSgci24Mt/HnnrVhRoDbH/VZE2cSYw3JPpMz9VD14k3 kW/YeOBA3/IN/ZqElXZbxgFwdELZuIahKrSUhbnSxFoCDu+IyL8MiPJIFvR8nH3zMNMOsRZN fJxpMsxb9JUb8uMa4S99yXYwSg==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v2 0/2] dmaengine: Add support for immediate commands
Date: Mon, 07 Dec 2026 14:27:49 +0300
Message-Id: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhaxEZX3sOwKO0AY2yrLRIN6
 d0FPIDLl7z//gyJIlOCczFDpIkTB7+A3BVgBu17QrYLgyzlUQhR49MEh612aJ1Gdo4s65GwVkp
 UlVHKSIJl/IjU8XsLX5sfp1d7IzOutdUYOI0hfrbnSaze35NJYIknXdruYHTVkrg4zf7Onn2/D
 7GHJuf8BbkBS1rTAAAA
X-Change-ID: 20261115-qcom-bam-dma-immediate-577133c77c2e
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nickolay Goppen <setotau@mainlining.org>, dmaengine@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796642873; l=3444;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=VKVEema8JbxUICYEzni8Z5XgxPtbXemQq9L2zdd9C9Y=;
 b=6l+vnWsRZZ1prmQbRJpkSzLGhudv7fg3THydPg+js7XgglxU5LOv1bLLeXY19JXMJYyLVbHN0
 j3hXL55Y3JPAlOS0sLunSfPKStOaKX/yYxAiUgj9iwUtbseK0RdNbUv
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_032815_833312_698D16C9 
X-CRM114-Status: GOOD (  11.33  )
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

The IPA v2.x block, found on some older Qualcomm SoCs, uses BAM DMA to
send and receive packets from the AP. It also uses BAM to receive
commands from the AP (and possibly the modem). These commands are
encoded as "Immediate Commands".

Immediate (IMM) (only for BAM-NDP): Allows the software to create
descriptors of type immediate, which does not generate any data
transmissions or registers configuration, it is simply supplied to the
peripheral, the peripheral then parses its fields (which are
irrelevant to the BAM). Only the flags of this descriptor are relevant
to the BAM, address and size are irrelevant, and BAM simply passes
them as is to the peripheral. This can be used for the software to
operate peripheral-specific operations within regular data operations.
Immediate descriptors are published on the sidebands as 1 byte size
descriptor, once BAM_NDP fetches an immediate descriptor, it publishes
all recently fetched descriptors including the immediate descriptor
with immediate indication, to inform the peripheral that the last
published descriptor was immediate descriptor.

Adding support for immediate commands is trivial. Per review feedback
the control-word flags are not added to the generic dmaengine API:
they are driver-private flags in <linux/dma/qcom_bam_dma.h>, the same
approach mxs-dma uses. Patch 1 prepares this by also moving the
existing, similarly qcom-specific DMA_PREP_CMD flag out of the generic
API.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Changes in v2:
- Reworked per review feedback: the control-word flags are no longer
  part of the generic enum dma_ctrl_flags. BAM_DMA_PREP_CMD and
  BAM_DMA_PREP_IMM_CMD are now driver-private flags in
  <linux/dma/qcom_bam_dma.h>, following the mxs-dma.h approach.
- Patch 1 migrates the only DMA_PREP_CMD user (qpic NAND) to the
  private flag and drops DMA_PREP_CMD from the core API and its
  documentation.
- Dropped the client API and provider.rst patches; immediate command
  support now lives entirely in the bam_dma driver and its private
  header.
- Link to v1: https://patch.msgid.link/20261115-qcom-bam-dma-immediate-v1-0-9a0df4ca3be1@mainlining.org

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>
To: Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-mtd@lists.infradead.org

---
Nickolay Goppen (1):
      dmaengine: bam_dma: Move control-word flags out of the generic API

Sireesh Kodali (1):
      dmaengine: bam_dma: Add support for immediate commands

 Documentation/driver-api/dmaengine/provider.rst | 10 ----------
 drivers/dma/qcom/bam_dma.c                      |  6 +++++-
 drivers/mtd/nand/qpic_common.c                  |  5 +++--
 include/linux/dma/qcom_bam_dma.h                | 13 +++++++++++++
 include/linux/dmaengine.h                       |  4 ----
 5 files changed, 21 insertions(+), 17 deletions(-)
---
base-commit: 84abb955b1015477aa11a96e2f3ac1b938b77f48
change-id: 20261115-qcom-bam-dma-immediate-577133c77c2e

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
