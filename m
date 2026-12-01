Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12D0606A325
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 12:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OW/j8Gca;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jb95jLfq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NJVFumxTW5jo8SHxi1zNyA6eSaqFNamkvuFkNaRgnJc=; b=OW/j8Gcaly+kxcOFr6sO9EjBkP
	o/W1BVIXCljAcvQq6PRnFWmxBL6gjilZcT3m+edEeDAFfBTIHiyMrvdd92dtfxBkKDOsW8d1uZWqv
	eNVxYVnGbtngvarW9lwNX1g9wnI43wj8xRMPoe52/TatLF2koWqnOcQmbtEzF8YdgEPLp9EZCG/Da
	4R9YhYgNEp2QX4vq3Cp2lQ6PmNo5Yp/oasnfhXUJpfDty9PdMfxb+1oLjbJkP29xmD3qkSr2O26rG
	f52z9KQYc4Io2qouXAl9BGPKUwkL7/+fknrAbL9KAP3CN5dg0GqLB2XhLSub6cHZYIbrn7KR812sm
	Sto7MqCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN9R-00000007nyy-2M17;
	Tue, 01 Dec 2026 12:40:05 +0000
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN9P-00000007nxo-1NMf
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 12:40:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HINyFFhne7ulgUNdzLXPCGvpDLvHXy7KGO8JpQTpudZJzyJiQTjOKT6aLmaUVOlkSgUnRqxEa50CQanMTuyILbVUcvR+5tK14zF9c/PnAACXG5EdJtuXtKhPZo7gczG3sjZP3cZJSghluNykL7PyQvKRLA6IOHPZ8yx/rFUP1APnSApkz7s4urf8T/VPXLI+QEEqsDskUvLfrh+V7Fc+8Jn7sk2kYBllS808mDTtgSIBjDKmsHm6JNgihGgpBhEO/IjDRU3DKn4RQjILybecsKIeoxYEDhsElxkCcLYrWqj4i4hmNLVf83Z/V45fjguvGZHghqAbGqyomPJ8IIUpog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n+e/um50pdi4Z3dXa1fLgXEHk76sxjiCaFQJ9HxMjGM=;
 b=ptWJ7erdR69amgHca2JGqIh9oTbc8h1x9bAHJ0v8yJG+CLEtgnPg+VjsPoDiwTcrmNfdw+kFAuqY/h8dC7qXYSKNW2IheTJKHjCz5bSic/OY2gvWBfdrHnAoHUWzyPHoI5SkfPYdQDVyiPnuxxhpbTiLIWFa1kSG58BK2hEkuo7+V+ZGgwZCmpqkpXxiQjWWHSt0Kw2YP6ndE33ICVikl7puS9lEa/04cnl0MUrnmpgKJc8JgIIiBabHser6E2Sgyj2wkZBI4XOpyonEPfIR5bSzdGLzoQ7W5oyQvu65qYDI7rpLJkQJMukr+ylrZyDXiogNLTBncuYTFn6FLYE9pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n+e/um50pdi4Z3dXa1fLgXEHk76sxjiCaFQJ9HxMjGM=;
 b=Jb95jLfqJKh1p6IK1cXqOPgi6tjgjp8iqh/q7tn+tsiq85KSxq2/dn3OqqdivgMu0Nl9UfuO6s3N5I5K4m2hEh97BRo2qFajvNjLii0g492S6sI+fuBatY3xri/1V6VUUG2ussoC2lW02kjVS3eMoz+LSdw85CairJ9QVo8unaQ=
Received: from PH8PR07CA0023.namprd07.prod.outlook.com (2603:10b6:510:2cd::11)
 by MW3PR12MB4444.namprd12.prod.outlook.com (2603:10b6:303:5c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 12:38:56 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:510:2cd:cafe::9e) by PH8PR07CA0023.outlook.office365.com
 (2603:10b6:510:2cd::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 12:38:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 12:38:56 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 06:38:44 -0600
Received: from xhdlc220225.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 06:38:41 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Date: Tue, 1 Dec 2026 18:08:24 +0530
Subject: [PATCH v2 1/2] mtd: spi-nor: Store GPIO info for resetting device
 during resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261201-ospi_reset_v2-v2-1-ceb06548d531@amd.com>
References: <20261201-ospi_reset_v2-v2-0-ceb06548d531@amd.com>
In-Reply-To: <20261201-ospi_reset_v2-v2-0-ceb06548d531@amd.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128717; l=2903;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=FRH+Vo9dnqOdnsJODvuv9jlqSeZQ76SOkpzOS2u/TSE=;
 b=8BO5qBBdIEGwCbvHNr8nwFeht2p/8YNq2nz6+9zEyShGYVnJHp33E+eZw/vGYYm/XSDOF00Yl
 cr7G9MCDDFnAJyG258DiIai4V6cAlWiVpKXhFtBLdeifW3GNPDQxCfL
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|MW3PR12MB4444:EE_
X-MS-Office365-Filtering-Correlation-Id: 9faddbf9-e5c4-4cb1-daa7-08df4fa810cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|261028144727099003|10067099003|56012099006|11063799006|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|261021123027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: 89OkI5N/Qm/ldmb4uKkdOyQfuTiQO6mVcc1KT1gbhbhmzYKKQV1vJond6cikCaM+M+cEXu9JDA/jZWf7SwqUGODSVEUTASqG7peV96BiuaoVe3rttvdLaCKNZSwpL+vmIv/78ws9csMtRS5J5qimIl7RJGkkhvEB04TY9XGHdqT+RXb4cxbqYpvkM5LKrO+X7Xhkw5TMt4voi2mmeAI3WXvcyA/rO2xEwCMSq1BzEUTTBodo7joSh3svCcrQree5a05pyg0xyAImkzc4shznWUAVmoDg3uu29l2L7XyQLm0f4oZokMi/exVe/ezZJpYCihU9dBz1s090o56Df60hkWGeMssbgAp/5fJJNDfU/9e/HbLpjHiQZ0aaQp4rVG9h2wF53eXqY1wtrvFamOkThCfYbNkXFG2a+FnnCZyqhsr7dVg6NdRpovv8It42BaF9EOAZ6Hk8JLXmDzMWnOZ/SoZMVFcEXMjYyFMLl98LNt/qGWWrc5Tq4C+iZAQiA6mkhMnwquSNiOLApav0ZN7jSJHnm/zG/4zBSiNVtYPjh/k+maIokPnLKJubClUsiBp1RL/eGvtWemQyN1bxAI6OibZq+3Tf7J55tVlBCbGeFYmsGFg15VRYxvO2UB2N2HZAzKaRrh0/t8eWHgwZY68qHrc50brC5TW0XlM+g5qP4p2qyLIk+7I0hN4fpgvA3iLm
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(261028144727099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261021123027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OSbd9K6epraJqkqA3vNFoC5Dn+i40dQRrTPBqBbHRpmHXHJ2QxR0R/xProSBO4b96M5TcjZTYbozaNEh2v0KbUHx5Vai8AzG+wWHvBEBzW+Oua7oBtLj/4zRcqecffpzpnKty8XH8OeNBCA+VXcqGWhDpSCB4kGeuCpVu1TVpfxnyXyTh94tRSTbW66Og+Ydv/NWCsPc+Uzbd7CPITWKBrwNb7XheHUDbGrXD97R5RrRH+brsl5gNq4eewwIuYjdntZBa2zYd8eOZDsH7q55oZvVPkLl5Pnr0BwhAAA+5eCVO1FAxDmalvJWSdqAdYOWL74YhaqijSxlUoSRzQjFIgHSozjrF4PLLKxBF+kyEBx+ltbl70f2NFHr96yPbGHiSyJ/pq6Iml9G6+dcbOIdv2PpiKrXycjHtOqrukaWnJkDcX4tHXRS1E0iHgHWOKyM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:38:56.3905
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9faddbf9-e5c4-4cb1-daa7-08df4fa810cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4444
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_044003_384730_07DC0F44 
X-CRM114-Status: GOOD (  16.52  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index bc9c413df8df..0e0960bc6f63 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -3383,13 +3383,12 @@ static int spi_nor_set_mtd_info(struct spi_nor *nor)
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
@@ -3400,8 +3399,6 @@ static int spi_nor_hw_reset(struct spi_nor *nor)
 	usleep_range(100, 150);
 	gpiod_set_value_cansleep(reset, 0);
 	usleep_range(1000, 1200);
-
-	return 0;
 }
 
 int spi_nor_scan(struct spi_nor *nor, const char *name,
@@ -3434,9 +3431,11 @@ int spi_nor_scan(struct spi_nor *nor, const char *name,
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
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
