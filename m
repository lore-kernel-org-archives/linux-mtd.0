Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A528606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 09:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tyVSNgjC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=xtxtech.com header.i=@xtxtech.com header.a=rsa-sha256 header.s=default header.b=efp13pdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NY9qBILjNIAlPpkJ6w3viPLMCaPaKn0832g0lVc4gdw=; b=tyVSNgjCUS/BvJAXtJFyNKCM75
	CDlrGs2clU3wB1ylE8yUgKrzNW0q2+huGibqO67uzhiLFkH3/0e513XUHHco4iRH5Bl7Ru0THszUN
	DgHu6K//rfl0aCEMkLENjBS43fCVcHt1agYqZAHBA2Vj8tKzebSaI1DdR7M24JRQJXHLNX41Xd0Cq
	Boo8XJ1PqK0A3wVlM3Wbf6YaYBuDfQ/cJdEeCRpdqUGpv+JdIig5v/GrUisXxUQq3wDHNtww5Mjrq
	/IJ17BMeAy/J543ADisxkxryz4jrf2DfsoLl7i5iZdlqNlck5KY9Q/KesFCcM/6FGyJSXMAlRXOj1
	KF18AsHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaok-0000000ER7Z-1LO5;
	Thu, 10 Dec 2026 09:52:02 +0000
Received: from out28-76.mail.aliyun.com ([115.124.28.76])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaoi-0000000ER6T-0zcI
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 09:52:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xtxtech.com; s=default;
	t=1796896315; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=B/YYcPQAJPO4aLlRI0mya5C0yNefIC2JAhhPjuCLjSk=;
	b=efp13pdoWdk4h1PUeeVMlPtZOf5N34W8w1GGt+0V+rUUSsEichItjTvo+eCw9DuR1ikbI+Ga0n2zMb7720yuJLkCqCUxvffzplkmKwRhM9uthVPEyC1vU9Jwo4lIMbwLeIQqUwj//uT2gt7m1lP+p5OkKaq5foPCs5x+WBO3M6y6sipPvjgwTnBOZPatejxhtWiCTcBD3LAHOyVaERr2uCmGxOnSM8Lnr2h8aicDpy6oQxjKE7P4rjS6DACqxsEDWiWCSeHNq+9sU8GzgMYc5ZeTdm8hhcgVTR8LZxpfyTURZCOfNqVvhKvQqgGLcpH+/w2uQI976znj/dlsmHKCgA==
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07778949|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0672019-0.0224015-0.910397;FP=6831448805131953851|3|1|2|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=weiheng.qu@xtxtech.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kKt-6ha_1796896314;
Received: from Weiheng-Qu-N.xtx.com(mailfrom:weiheng.qu@xtxtech.com fp:SMTPD_---.kKt-6ha_1796896314 cluster:ay29)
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
Subject: [PATCH 1/1] Add SPI NOR drivers for XTX's Q512F to Q2G.
Date: Thu, 10 Dec 2026 17:51:20 +0800
Message-ID: <20261210095120.676099-2-weiheng.qu@xtxtech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210095120.676099-1-weiheng.qu@xtxtech.com>
References: <20261210095120.676099-1-weiheng.qu@xtxtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_015200_468409_04126AD8 
X-CRM114-Status: GOOD (  10.34  )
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
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Elijah Qu <weiheng.qu@xtxtech.com>
---
 drivers/mtd/spi-nor/Makefile |  1 +
 drivers/mtd/spi-nor/core.c   |  1 +
 drivers/mtd/spi-nor/core.h   |  1 +
 drivers/mtd/spi-nor/xtx.c    | 45 ++++++++++++++++++++++++++++++++++++
 4 files changed, 48 insertions(+)
 create mode 100644 drivers/mtd/spi-nor/xtx.c

diff --git a/drivers/mtd/spi-nor/Makefile b/drivers/mtd/spi-nor/Makefile
index 5dd9c35f6..1072cf609 100644
--- a/drivers/mtd/spi-nor/Makefile
+++ b/drivers/mtd/spi-nor/Makefile
@@ -14,6 +14,7 @@ spi-nor-objs			+= spansion.o
 spi-nor-objs			+= sst.o
 spi-nor-objs			+= winbond.o
 spi-nor-objs			+= xmc.o
+spi-nor-objs			+= xtx.o
 spi-nor-$(CONFIG_DEBUG_FS)	+= debugfs.o
 obj-$(CONFIG_MTD_SPI_NOR)	+= spi-nor.o
 
diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 20ea80450..656860305 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -1954,6 +1954,7 @@ static const struct spi_nor_manufacturer *manufacturers[] = {
 	&spi_nor_sst,
 	&spi_nor_winbond,
 	&spi_nor_xmc,
+	&spi_nor_xtx,
 };
 
 static const struct flash_info spi_nor_generic_flash = {
diff --git a/drivers/mtd/spi-nor/core.h b/drivers/mtd/spi-nor/core.h
index ceff412f7..5a46a32bb 100644
--- a/drivers/mtd/spi-nor/core.h
+++ b/drivers/mtd/spi-nor/core.h
@@ -598,6 +598,7 @@ extern const struct spi_nor_manufacturer spi_nor_spansion;
 extern const struct spi_nor_manufacturer spi_nor_sst;
 extern const struct spi_nor_manufacturer spi_nor_winbond;
 extern const struct spi_nor_manufacturer spi_nor_xmc;
+extern const struct spi_nor_manufacturer spi_nor_xtx;
 
 extern const struct attribute_group *spi_nor_sysfs_groups[];
 
diff --git a/drivers/mtd/spi-nor/xtx.c b/drivers/mtd/spi-nor/xtx.c
new file mode 100644
index 000000000..d92273c8d
--- /dev/null
+++ b/drivers/mtd/spi-nor/xtx.c
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2005, Intec Automation Inc.
+ * Copyright (C) 2014, Freescale Semiconductor, Inc.
+ */
+
+#include <linux/mtd/spi-nor.h>
+
+#include "core.h"
+
+static const struct flash_info xtx_nor_parts[] = {
+	{
+		.id = SNOR_ID(0x0b, 0x60, 0x1a),
+		.name = "xt25q512f",
+		.size = SZ_64M,
+		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		.id = SNOR_ID(0x0b, 0x65, 0x1a),
+		.name = "xt25w512b",
+		.size = SZ_64M,
+		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		.id = SNOR_ID(0x0b, 0x60, 0x1b),
+		.name = "xt55q1gf",
+		.size = SZ_128M,
+		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		.id = SNOR_ID(0x0b, 0x65, 0x1b),
+		.name = "xt25w1gb",
+		.size = SZ_128M,
+		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	}, {
+		.id = SNOR_ID(0x0b, 0x60, 0x1c),
+		.name = "xt55q2gf",
+		.size = SZ_256M,
+		.no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
+	},
+};
+
+/* XTX (Shenzhen XTX Technology Inc.) */
+const struct spi_nor_manufacturer spi_nor_xtx = {
+	.name = "xtx",
+	.parts = xtx_nor_parts,
+	.nparts = ARRAY_SIZE(xtx_nor_parts),
+};
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
