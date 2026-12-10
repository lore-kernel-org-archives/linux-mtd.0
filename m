Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A72606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 09:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0AZRkBXq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=xtxtech.com header.i=@xtxtech.com header.a=rsa-sha256 header.s=default header.b=GD3e5P/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sMa9dc4fTjPW0HJTcdwrMUD4A3cpIxZTl3g09hF2ojs=; b=0AZRkBXqY/rsCSQuEIC9I9Z3eu
	qq1AatjMhRQuqIbBw1ZTlqUGszyuSUGUGhzsLVogGGKv2UJwXRzZSi0r8k5fFnn69th0CfnSrxwKT
	s5W7WkJIZUCb6IEqVeWbbfwtWso7nmAKrol4ZHHJMZAwHEVnI9o+F/vkAkyhUbf/f2Yxehw5ObJ1U
	VnxpeU1SwWCz5oA52NDTvzrwBPtEqDbv9S5kVd55cPfHU2kMS60uVg+51LpmTLgerlTaKUf2a8uag
	z93XQsYzImkOsJ7gxuFelqD9lxj9oubYTO5uIqPXWprhg6PgHDweDTVf9fwkrBxgm+HWIhOEJH60l
	iwkrjlzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaok-0000000ER7T-0oif;
	Thu, 10 Dec 2026 09:52:02 +0000
Received: from out28-172.mail.aliyun.com ([115.124.28.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaoh-0000000ER6P-3Gwg
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 09:52:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xtxtech.com; s=default;
	t=1796896314; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0wsKKN4UFR6EYsKmfYhEFGd3SssFM4UnNDTkYPNGnnM=;
	b=GD3e5P/2kbqoWXgZUl5ShV4UmgLGYETi8ujTb7VGfdNkqlBnYgChESR3OTaEl7vUJg/quEHZYx1vvwObhfPpgu7lvSA27pEIBZpAmvIEhShvZY1UUnxMJO9bhpVDKV+t4aEACrBOpRhpGg47JgenPGzjK6REqKm9b+Yg1RJy4MW3Vjm29lxNdbn2dgVBsr3ryx/RcNFrL9NOJs3enBA5SGbc9gyNuWveUZhs0bmUlo5Iu+Xu+/HcnwaklXBxZlzTmB4sK8G3J4zl2V5L8Wn+hY33WJcnXN95Evrx2albdDiSPXSTgUyVHlSEvozRmuinLfcx76lbMNKFUYLYFeNtZw==
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07164597|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00501396-0.00017652-0.99481;FP=8138575141889688992|4|1|2|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=weiheng.qu@xtxtech.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kKt-6DH_1796896282;
Received: from Weiheng-Qu-N.xtx.com(mailfrom:weiheng.qu@xtxtech.com fp:SMTPD_---.kKt-6DH_1796896282 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 17:51:54 +0800
From: Elijah Qu <weiheng.qu@xtxtech.com>
To: tudor.ambarus@linaro.org,
	pratyush@kernel.org,
	mwalle@kernel.org,
	miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org
Cc: Elijah Qu <weiheng.qu@xtxtech.com>
Subject: [PATCH 0/1] Add SPI NOR drivers for XTX's Q512F to Q2G.
Date: Thu, 10 Dec 2026 17:51:19 +0800
Message-ID: <20261210095120.676099-1-weiheng.qu@xtxtech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_015200_131650_40CE4CF3 
X-CRM114-Status: UNSURE (   5.28  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add SPI NOR drivers for XTX's Q512F to Q2G.

List of added five SPI NOR Flash PN(ProductName):
XT25Q512FSFIGA
XT25W512BSFIGA
XT55Q1GFSFIGA
XT25W1GBSFIGA
XT55Q2GFSFIGA

Compiler: aarch64-linux-gnu-gcc 
(Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0

Test platform: ASPEED AST2700 A2

Test hardware: ASPEED AST2700 DDR5 EVB v1.04

Test project: https://github.com/AspeedTech-BMC/linux.git 
branch is aspeed-master-v6.18 
(forked from github torvalds/linux; branch is master, tags is v6.18;)

Test log of MTD(Test Flash on spi-nor spi0.0):
[2.967809] loop: module loaded
[2.986912] spi-aspeed-smc 14000000.spi: user mode and normal read are used
[3.044714] spi-aspeed-smc 14000000.spi: CE0 read buswidth: 4 [0x406c0641]
[3.052403] spi-aspeed-smc 14000000.spi: CE0 write buswidth: 4 [0x40340602]
[3.064594] 5 fixed-partitions partitions found on MTD device bmc
[3.071439] Creating 5 MTD partitions on "bmc":
[3.076507] 0x000000000000-0x000000400000 : "u-boot"
[3.083168] 0x000000400000-0x000000420000 : "u-boot-env"
[3.090058] 0x000000420000-0x000001020000 : "kernel"
[3.096623] 0x000001020000-0x000006000000 : "rofs"
[3.102990] 0x000006000000-0x000008000000 : "rwfs"
[3.109539] spi-nor spi0.1: unrecognized JEDEC id bytes: ff ff ff ff ff ff

Elijah Qu (1):
  Add SPI NOR drivers for XTX's Q512F to Q2G.

 drivers/mtd/spi-nor/Makefile |  1 +
 drivers/mtd/spi-nor/core.c   |  1 +
 drivers/mtd/spi-nor/core.h   |  1 +
 drivers/mtd/spi-nor/xtx.c    | 45 ++++++++++++++++++++++++++++++++++++
 4 files changed, 48 insertions(+)
 create mode 100644 drivers/mtd/spi-nor/xtx.c

-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
