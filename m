Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8800D606A682
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 07:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjV5TuUP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UqOvAitl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xdZh/Rtfh66FeQG6IBprRHlQG38bZ+u1hJ9ccGXrgDs=; b=zjV5TuUPlC22eAwT/WWsYWgcgA
	Nx391bgQVXVjM/3TmjS+WYkgCk36bR/AP4Qz9CxplHcuV0mCdryn62iz0BF6IXK+xMxIVUaOa9YlE
	+OHxQ3rp/x4K725zgIUAZnvlE7UtPqmqh0ZB4ZSXmI2J/vyhaczfGFxeGRzbxjfWSewQj/cjtrJpK
	TPRzlz90u/ZyLdR6I12djRAmPNxlqq+HR1qMeNRpoMFwKl04oforJKSOwNNiTMv09CyzDaVJ84dl7
	YLbzEzHALrwsP7RhDWPSfdE6tMn5IdTsJp0pCseTAU64MDuob0qAtWXNdtlgzIQf0Uoof9XSsezbx
	7dDg3qvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiS0h-00000003ZMy-13Y3;
	Tue, 29 Dec 2026 07:52:43 +0000
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiS0e-00000003ZKy-3CIg
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 07:52:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g2HV6VaQrTJwqaBYjqXrZHfNZ2bL311oBw6D/VEa/jzMEN//ELvT+GKteZy6CUtTyll+oVTgNPjzaxNC+Pt0KrRVd3b3Dyqxqe+tnz4nIAX3DIy3BPp0MgqhY/MGXSlocaWmTR79dg7S8AXc5m73wDObhvhFIeQvjoC1Tk21zMzV6N0yDJhQikISqzKhz7/a5ZWf55jxYK0Cy4jG7MH/IkIhARsFaHXYaT4LIxesgmQXcxaGbyKfx8Fma3DztZEuc1TdXt9HKGBEln2NzUsAGnphMDJiDJ9S5qrVeFKLfx5533y/SLbBHeXC45QbV3fuRYgqkVfCEVs6upZzvr6Huw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hU8iJrMsBvBVoZuuo9RLAe1xjtp7h5AjhDBPRBg3ybM=;
 b=ykiiKizvuixAaxM/b7PoxmxNy9iC+O48tt7+Yia3Opogi0NDfnFwTc9O4XGA2nZbE9sAKj6F1m6l59+Z8V2aOve1M2dICAH4Jt85GTHpZKdr7vifKnxiuAj4KJ9i2b47wMmDx8NmkfpxyTDWFpo5Wbcn+2cnqcLhc2gvCaUq+dfwNRrxs8gt3+vhoErFIcdf3RH2taCZMHKjkaH5EyU1nlY/m4AU5nVyUIZOITqV1MQ90i2Oc8HEradt3rL9urSXscolD5B14Xe2ETv+RirRBT/V6F/W/gb7T9wFi3oS1S6AeGv6AKvVOUNDJ7heg2K8JpPFVEgjMfLL3d7kMinNdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hU8iJrMsBvBVoZuuo9RLAe1xjtp7h5AjhDBPRBg3ybM=;
 b=UqOvAitlqemfbQ9fREIk5Fa/Fyys0v2mSxavdlcctiLBjPV/UocQ1L7BT978DcWOC/pTx0mprOEv0WxWkyHGthsehVlWpz8GYdPpQNwsj/q0fJJUqU1jKzHWL1k7DA3moY6JGiGYTnzwqgxpivTeokcFhY+l/QW46erAsEvsmtE=
Received: from BLAPR03CA0076.namprd03.prod.outlook.com (2603:10b6:208:329::21)
 by CYXPR12MB9340.namprd12.prod.outlook.com (2603:10b6:930:e4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:52:32 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:208:329:cafe::76) by BLAPR03CA0076.outlook.office365.com
 (2603:10b6:208:329::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 29 Dec 2026 07:52:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 07:52:31 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:52:30 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:52:30 -0800
Received: from xhdlc220225.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:52:27 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Date: Tue, 29 Dec 2026 13:22:05 +0530
Subject: [PATCH v3 2/2] mtd: spi-nor: Reset flash device on resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261229-ospi_reset_v2-v3-2-da68eb241b3d@amd.com>
References: <20261229-ospi_reset_v2-v3-0-da68eb241b3d@amd.com>
In-Reply-To: <20261229-ospi_reset_v2-v3-0-da68eb241b3d@amd.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530739; l=2117;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=WlZt37JfQ1iUSGqSlJK5F3/tvhIqBAjPszUQsacE+sY=;
 b=qBolIj4arCUfcc5oDi0ShPPCY2y6OjaTOKOYe17R+0UqYkwYwmXMmVnN9aKqzTuluN5PSoEDa
 8xYAqMsiOPjAnGnpKgKKynMIlEt7ytrkxu1DyGPZKEHgxpqOVbZQCRR
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|CYXPR12MB9340:EE_
X-MS-Office365-Filtering-Correlation-Id: 31f753dd-3026-46a4-e668-08df6580b114
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3QhCIlP9iFV+LA+hrKmxDD2JZrtGqwc7C4FjM5M5QudvI7hSYDFZEB6TGiCtvohMj0YCwb4z2CDCtNs3V6Wj2eQLeT+wP1H90dkm03fQbjjj82t4i0eNTSMFhQRBiFdpTfH/sa0QRVygbZXdhGAtRIlwDYnkSM7Oe/gz/6yUszf0tVqnRBOYextuiOkgu8iyEVOTflFoCkrr59EGBgLFVlfj+Q2gJDWPD9axwOs9IatUTdJgF3vTyc9qDNlXc3prV51WrFjrrDSC9+ANj4HJp0vwl3TuXIX+4NGGIj3iaLlqzDr6RZwygc3vsHUIzRQYxw3P6aDiqMCH6HPM2P9UJ0dbA2VqnUtxIEi/8o01TWIKPJ3+Hhg02s3I6s4Hi34FySbZt5Zd1+nfV3vSOkuLebp14YtttzU7yIJEXsULX/rWiUG5Y96lExXXrPWw7CNMs0D48VGQt0n4umcmmB/fJrs9o4AxBzC24Nmf9o7tT5Jc93P7NRZRsHRCvoRNxeQ5VSBdFRLVR71ETUjj9erk2kmBpVRB1IDaXhcsILZDNYCudvaSPyr3gQK4bK/CuxZX8ZDEXKdVNHZxgePdFc0N3sD41zmAe4G0IjjwOb3ssJco4U0jdoGnj19d/0rLA+Sqpp+V7I28Lu/i4ly5ileqqUXg0JmjEDMuiCeqLRmSIu1HytUKpvXdwzYU4MwERAogCybbTkAuQLSUKis8uz9lKw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: g79PM1/UQoAwZPMhREQO0clH95dW3MOsPq4hOIxs6yKbSdtlA5YOKRVtDgjb8XLjlCHgyf8JFFON5Cxg7LEYy6+oQIjTTKrseDEhSCWUqhJVwwoCVXi3FD3h0gSd+HJYswcFy6e/fqc5TrDEI1cScWsyHXN4U1PspTMMD+BQvl2aDKsM/A4GClO4tZv89ofiYRWYt2NkqHIzVv/rdoyuIrxmDtVZHHom9A3qZ3HdBtz6OAaaIPLli7qibi0tkd/TLa71t6bU52wuM54B0Q/6hb60gjbXQwIqfAPCZFSPwXgjv5ZyvrdReIG3vunuC/gK484ADtyVkDBpiPmE1TLoIrs42mWRQ9oE8gB7rsTJ2agNTvLbm5McRTNS52qfQxKzuMv69j/Gkg537md2jqulCnSILKmdYebDVn80wm19GUhkO6HnCrJmYKjuMIZCobHY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:52:31.0557
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31f753dd-3026-46a4-e668-08df6580b114
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9340
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_235240_838387_03F9B66F 
X-CRM114-Status: GOOD (  16.53  )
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

From: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>

Reset the SPI NOR device before reinitializing it during resume.
This ensures that the flash is brought back to a known state before
spi_nor_init() restores the device configuration.

The reset returns the flash to its power-on address mode, which is
3-byte addressing unless the non-volatile configuration says otherwise.
Flashes such as multi-die Micron parts are put in 4-byte address mode
at probe time, so re-enter that mode after the reset. Otherwise
spi_nor_init() would use register accesses with a 4-byte address on a
flash that expects 3 bytes.

Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
---
 drivers/mtd/spi-nor/core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 8bf004a38c5e..297b8d91b983 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -45,6 +45,9 @@
 #define SPI_NOR_SRST_SLEEP_MIN 200
 #define SPI_NOR_SRST_SLEEP_MAX 400
 
+/* Perform a device reset */
+static void spi_nor_hw_reset(struct spi_nor *nor);
+
 /**
  * spi_nor_get_cmd_ext() - Get the command opcode extension based on the
  *			   extension type.
@@ -3254,6 +3257,26 @@ static void spi_nor_resume(struct mtd_info *mtd)
 	struct device *dev = nor->dev;
 	int ret;
 
+	/*
+	 * Reset the flash to a known state before reinitializing it. The reset
+	 * returns the flash to its power-on address mode, which is 3-byte
+	 * addressing unless configured otherwise in non-volatile memory.
+	 * Re-enter 4-byte address mode if it was in use, so that the flash
+	 * matches the cached address mode used by spi_nor_init().
+	 */
+	if (nor->reset) {
+		spi_nor_hw_reset(nor);
+
+		if (nor->params->addr_mode_nbytes == 4) {
+			ret = spi_nor_set_4byte_addr_mode(nor, true);
+			if (ret) {
+				dev_err(dev, "failed to enter 4-byte address mode: %d\n",
+					ret);
+				return;
+			}
+		}
+	}
+
 	/* re-initialize the nor chip */
 	ret = spi_nor_init(nor);
 	if (ret)

-- 
2.44.4


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
