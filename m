Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56683606A683
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 07:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3IxHPfu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q72nSlGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A2n0x/lRwpgVX+w6Nc/I/WOzgP//O8sSTpJ2SlRbCCM=; b=O3IxHPfuTV+YyUIhiwT47fAKO3
	dxkgwvUTOKkgEyY/0ZJ2vhaiISd07KD6TnS+ffJ7tWqEh+5gfMKs7qLxE2ft1iJwEL/hOMjQTDIaI
	3vKbJzkO2aoBwvvWBpMNW7czNgGVdAXJi89PGFMS//BPDk489wC4gqpGsczfBflBJycELXjoAf/la
	k9HbYhH2jIOH/DF9E972TEven05dlFRicD3ErFgkMsEEHCV9rzkG3MUgJLEDo0zxbZMDWwxA8JENV
	bzd40bfkbgZ381wbmLU+5KsxsfUCnC7J943WX87G2iZSzopsj++wxFppxHeSiuejTmQE7wuVQo23x
	P4+DsRdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiS0c-00000003ZKc-0IRn;
	Tue, 29 Dec 2026 07:52:38 +0000
Received: from mail-eastusazlp17011000f.outbound.protection.outlook.com ([2a01:111:f403:c100::f] helo=BL2PR02CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiS0Z-00000003ZJa-2mTu
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 07:52:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UOMAJlsK8Xk5iCFgwRwI0Tmr+mgfNqELQg7I+Lw2Bapj4KUeMLV3ODANVYlCUB4cyGUXLr+AWgZiZIjUm9QGPqhqMbeXXGbsnuLiKR1F4jWicIu4OrtfcSXX2M/J8hlSe1yeLHC7yJhfJWIPLXhG0RbgMdgepxkiMYL8YhZn7Ii6iqMPEZQGD1WOhwhI75aHZTv1chqkFru4Or3BDerDLe5W5jo7Udwy2QNA97yB5vvxRpHy89+gQFsui4Cwi1auZLF1JYokZ3m4PB7DCkpVWZ8t85RfYKNHvVA2lU9frryV3KlsysuU2k8F/YlKOW8LCT6eO/I7KNa7cMjzJCFjoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OoH1LHj+HgDLg9QCHx4SnGi/hVEXclh32RQGcY0RUwA=;
 b=nKDFzl3m6FMFegSMnFG+xj2H08pQkgq2Qvm8NdcxtB1T/wnPczookfopDQ4rMbHHhVtF9myTGlIf3Yo3CSmL4mwNE16PTm3ZxIR96qYx0xbFDVEqYbcq9vnjnQAWFjvR2lmjVqiamGJesBVxRE4hd4UjzAwEiaNZKEdfK+mT2TS3xKCGIZ2XTCqHA1bwCu0Pjc09IGEGV/03WBfq5fw8EfAQcCB3z6xUKzlDiJ8O5jh1dDBPI137TINAOXM2U2pXrobjz7QVQ0QPXATNzJMLAMozF82/cPMxjR5BTGTeJ1iMF3ra/4n9daHvqfCio7/Dmkx2sd9cNdDaZ/4yTgH1vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OoH1LHj+HgDLg9QCHx4SnGi/hVEXclh32RQGcY0RUwA=;
 b=q72nSlGcYQeG8BINYle6CQWSU9WWDypfu6FgJz5R5PCRO3xiNh11oqr2De7sF7nnkW8vS+htHvS8i0YyfmDL38kVomBw+iGLD9bTGaKfqIsoHiZaDElLjLLbQr8ft0Plz2GBS+A1EByu0fELlSzY3oUOgeOSH3DoYWUzI7L8WQU=
Received: from BL1PR13CA0093.namprd13.prod.outlook.com (2603:10b6:208:2b9::8)
 by LVUPR12MB999161.namprd12.prod.outlook.com (2603:10b6:408:3a2::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 07:52:28 +0000
Received: from BL4PEPF000003F1.namprd04.prod.outlook.com
 (2603:10b6:208:2b9:cafe::44) by BL1PR13CA0093.outlook.office365.com
 (2603:10b6:208:2b9::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 07:52:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL4PEPF000003F1.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 07:52:27 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:52:27 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:52:26 -0800
Received: from xhdlc220225.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:52:23 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Date: Tue, 29 Dec 2026 13:22:04 +0530
Subject: [PATCH v3 1/2] mtd: spi-nor: Store GPIO info for resetting device
 during resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261229-ospi_reset_v2-v3-1-da68eb241b3d@amd.com>
References: <20261229-ospi_reset_v2-v3-0-da68eb241b3d@amd.com>
In-Reply-To: <20261229-ospi_reset_v2-v3-0-da68eb241b3d@amd.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530739; l=2903;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=8UAJfX8N2Ofs+l9o3QdEq/cQPlp7M9Ocof6O5us5Rlc=;
 b=pz1YCYXvEZhpuOk/Z39nq6PJdv8YWo6kdxBKXYEaRhll3t3kzQBz6o+dI+qKp/TV5u+MkrJeG
 hlQ9+MccueQAMeouycd+g8R3MiIt7QXrA/Fj1Jl0kq2sUiZw70ze3/k
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F1:EE_|LVUPR12MB999161:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f5866f7-9762-4c01-6945-08df6580af16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|261223233116899003|376014|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: STBSLk4UmRmfRS58xbHxDHA4UJkm3F01avVwR6PnukBkVf9yuca2lhGKFtA7VESfgPrZEyyTQvyCFBDYAIqWqNJjQ6BFdsBJs6G0Pie6eDHsStMHRjO1/5dtxAjM0/j/DNqTuTm/ZfSXNX5JFcEOqOl5E5PAfibnr2JtGHjwmNBFibCGiL6WKiS3o3aF6arYsDOpGYcv3n6lsXvz7BovVRMRcxacX2X1CHoPbI20fXk0fstbRwiZY03y3FHqb/Ir27PguuIaRs8sgQ5B43PVG92xuSYDsk22i21dRrESw39e9hjwRVgjzK0sy4m/Q+UrbBIdmlC/Hc0YjlV8b08CEYcdOQdHNRhYAbKKg9FJwoAQNHnRkUuxk7LdWmqRaSabaXOzS4HwExC/SusTUs5Nqkk/JbRlf/ESUOR9DgzmJxAJuW0l1hKwbQA/MrcbE9aqrhB2vlt0iNbw57D3Xg8RTxqPjIYGNjC7cRVlR2yayY5lCDqOYZXhM2HmsMqbQ2RFN8GaKa2E8ioUvF2nUgIY5gGut08wWIcu5+93n8gE281bYtT3/mzS+ChdlIbb+EXAueAsVj1D6ECNX22h2y8qBW+ZZn8vUbGTAJSa7GjePS3a7OQTXUV7T6ucbsngZsOs2vCiBzwb0niHFaASiy3wrik1b2BD1EwVF0cs8ujrmvMi1qFZk9d2ixFwh99lHN6qdoRcMdFCL80Rx62wunHoOw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BpMJCxVP9b9g6nVEUS34efM1+rQVBwtXc9x3E9jAXX0HGupcFsoueLmi7akcoNtsgQBkA4rCWPNhtR7nYMbawsdmA8bbcnQri9f9C5n3rXO+uMXN+l7WayEBj2aJWKnnOLSOE2vBf+Q7CfdrPC3kxXppEiKwXDjWeYKon0G7UzGOgCHPmAvgffcelKXIdTfaSXXVExZnOgMFYBalhiSKfL5/ab0J3DOaeAVxrdbazQ8cybaHbdiBW+hrqOvQTA3QnueR3avy4uaQtcA+tKDyjOuZXtGeOMVPS4mfWOLv7s4/lLRW13UzyuKiuz9CkeIGazlpRXLm1XDb6SpYPH/AJ79JX3jvIX+5f9PP1chbJHunQk+DvJzyUVOxKtQ34ZegHk8VTkcQ5hugrHQYRBrzz6x+z3D/372Jiizb9ed5I/ZRLqdpZZSZNuxeq6NWxiwE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:52:27.7161
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f5866f7-9762-4c01-6945-08df6580af16
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999161
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_235235_735648_61887513 
X-CRM114-Status: GOOD (  16.88  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>

Upon resume, SPI-NOR triggers the hardware reset API to reset the flash
device by toggling the GPIO. This step is necessary because after resume,
the flash needs to be put in SDR mode. To facilitate this, SPI-NOR needs
GPIO information to reset the flash device.

Acquire the optional reset GPIO once in spi_nor_scan() and retain it in a
new gpio_desc member of struct spi_nor, so that spi_nor_hw_reset() can
use it later without looking it up again.

Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
---
 drivers/mtd/spi-nor/core.c  | 19 +++++++++----------
 include/linux/mtd/spi-nor.h |  2 ++
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 91e140f4721a..8bf004a38c5e 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -3449,13 +3449,12 @@ static int spi_nor_set_mtd_info(struct spi_nor *nor)
 	return 0;
 }
 
-static int spi_nor_hw_reset(struct spi_nor *nor)
+static void spi_nor_hw_reset(struct spi_nor *nor)
 {
-	struct gpio_desc *reset;
+	struct gpio_desc *reset = nor->reset;
 
-	reset = devm_gpiod_get_optional(nor->dev, "reset", GPIOD_OUT_LOW);
-	if (IS_ERR_OR_NULL(reset))
-		return PTR_ERR_OR_ZERO(reset);
+	if (!reset)
+		return;
 
 	/*
 	 * Experimental delay values by looking at different flash device
@@ -3466,8 +3465,6 @@ static int spi_nor_hw_reset(struct spi_nor *nor)
 	usleep_range(100, 150);
 	gpiod_set_value_cansleep(reset, 0);
 	usleep_range(1000, 1200);
-
-	return 0;
 }
 
 int spi_nor_scan(struct spi_nor *nor, const char *name,
@@ -3500,9 +3497,11 @@ int spi_nor_scan(struct spi_nor *nor, const char *name,
 	if (!nor->bouncebuf)
 		return -ENOMEM;
 
-	ret = spi_nor_hw_reset(nor);
-	if (ret)
-		return ret;
+	nor->reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
+	if (IS_ERR(nor->reset))
+		return PTR_ERR(nor->reset);
+
+	spi_nor_hw_reset(nor);
 
 	info = spi_nor_get_flash_info(nor, name);
 	if (IS_ERR(info))
diff --git a/include/linux/mtd/spi-nor.h b/include/linux/mtd/spi-nor.h
index b3e3c6b10186..79775d5d8d0a 100644
--- a/include/linux/mtd/spi-nor.h
+++ b/include/linux/mtd/spi-nor.h
@@ -374,6 +374,7 @@ struct spi_nor_flash_parameter;
  *                      settings that can be overwritten by the spi_nor_fixups
  *                      hooks, or dynamically when parsing the SFDP tables.
  * @dirmap:		pointers to struct spi_mem_dirmap_desc for reads/writes.
+ * @reset:		optional GPIO descriptor used to reset the flash device.
  * @priv:		pointer to the private data
  */
 struct spi_nor {
@@ -415,6 +416,7 @@ struct spi_nor {
 		struct spi_mem_dirmap_desc *rdesc;
 		struct spi_mem_dirmap_desc *wdesc;
 	} dirmap;
+	struct gpio_desc	*reset;
 
 	void *priv;
 };

-- 
2.44.4


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
