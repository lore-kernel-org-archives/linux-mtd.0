Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA048606A320
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nPV1STc7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X36lHVom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:MIME-Version:Message-ID:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8Jj2ve3Xs9cT82aZq/Kk5YziIqqF3IkMA2ZvZ7RPmD0=; b=nPV1STc7in+2kekzrIfSxk+enj
	Z1vlH1MswyALGJtc5II0TLWV+Uo/NigEk4eEPljdu109E06tHmoUG58JkpJ1YrK644GzOGqZ8wBji
	lTU2FzpFvb7rgXthK5k17Aka6PXwnyOczfaAUk8Wn5RUP8G7o6TVpW3V7HZ7rnmn4iS3v8OLoPZ9T
	XwriFpV5cUF1Pcgwt8QHOKzHy6pRHSrd7qK9JdLLuxuR3n435W2Xg0mP8v+p94p30jHuZzml24WOa
	BkKDEthihLT1PEihHti6J6zeac38IjLqnawGr1C3x9kcGcJjZ1Gc4EafTW+7RyzYmty2t+l+GGye2
	nRasgKTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN8W-00000007niM-131U;
	Tue, 01 Dec 2026 12:39:08 +0000
Received: from mail-northcentralusazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c105::5] helo=CH5PR02CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN8O-00000007nga-2yRd
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 12:39:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ynraGYdJ+jWzW1WChYL8uYRJzatdBRnBEdZcX4LJBQO2uLXA/E1eH1fGLby3LU/xqqByK6Cv5iIE0vgKDsYe6LD3Te///lJ0+ktWEL0ZHpsRmvJe9P/dlJImEJOtv45RjH9y1ZknFCOAduLDU3t1o7U+I63iPd4miZRkj9VWNU9Y0jTN3kdDrgUmSr03c5i1Tt3LzHGocyPd6QLBga0Jx7ulI4K/840yg6JDp1U0xwVmNspoBPb2NHyODAY8RwxqiU9EoGVub6Gjmsh0fdjU/F7L9GyGD8bt/KZuQb3LvrVhK/F/wxQ80hwBy1a3MjqI4TmkrZBSkeT8/FOXuG4/3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nmIRm99soz5+kY1B9qhijon4dTkVJF5UU2ZRrdHpV34=;
 b=ojwkwqhy2RAJGt3aYTplSGwlwPIDP1nQuDMF6kC8C9W/4iPWg46kvRz2vZOgjjg4IoIhzJP5CTM2We3Fv4or0I6XHfXSVMXvMKqzVhXcHYuRHuQknwdo5QyMqFMVfGehjPNsbrCEhC/IqBkb+85+rduji9Bb0HQehVBxmpRALszaviMN30RJQJOhpe2vUBn8AQj5XH2xgpT1ReIJCDp0PLYYZ7QDBErcorM/LX6faVjsA8vhiwXUMyCpu67sbbvbLDq//A9DqYf57rVNt6qO2DMCPTCPoQLYg1FbOdCZ+by51IJJ0UNpQzl8wfZ5mNl+DecVLt0vrEO7duTH+/OE9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nmIRm99soz5+kY1B9qhijon4dTkVJF5UU2ZRrdHpV34=;
 b=X36lHVomF1xPWAS4OxiTuMESoOsTmyQuZSgkjxxjniP2tYE/w8GYmwfS1psX0nBwVNJgAShCvcSIH9frECpb484/j1t8jLqSvPABNFtxVkzctVO8f7HGhE1djrC+fwVWRsg83DlmanK5/uvEUgm1cJcqH7LgkEmWO6OAl36jSEM=
Received: from PH8PR07CA0005.namprd07.prod.outlook.com (2603:10b6:510:2cd::29)
 by BY5PR12MB4324.namprd12.prod.outlook.com (2603:10b6:a03:209::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:38:52 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:510:2cd:cafe::8f) by PH8PR07CA0005.outlook.office365.com
 (2603:10b6:510:2cd::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 12:38:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 12:38:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 06:38:41 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 06:38:41 -0600
Received: from xhdlc220225.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 06:38:37 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Subject: [PATCH v2 0/2] mtd: spi-nor: Add flash reset support during resume
Date: Tue, 1 Dec 2026 18:08:23 +0530
Message-ID: <20261201-ospi_reset_v2-v2-0-ceb06548d531@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAL+/DmsC/yXMQQ5AMBBG4avIrDVhIhauIiK0fxkLpINIxN0Vy
 2/x3kWKIFCqkosCDlFZ5ghOE7JjNw8w4qKJMy5zznKz6CptgGJrDza+Z9855wvAUmzWAC/n96u
 b37r3E+z2Tui+H16Fx6VxAAAA
X-Change-ID: 20261201-ospi_reset_v2-fb2faddf4eec
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128717; l=1333;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=ICGxaNiPUozqkgSrJpBMOvkG09XOJpOZK8eoxSbeFaA=;
 b=XW/G05CBXTuSl18AqHSp4bydGycnSETz4gGswJMYx+jd5Jd47ZyHsBslGs2F6NglDrm7KOkA7
 1d+mmFMqeB3DxQcYvkC+b0IOAsluFg7WN1ZYxqHVewKeb3OksHLxHm8
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|BY5PR12MB4324:EE_
X-MS-Office365-Filtering-Correlation-Id: d55948cc-57ce-4967-cc27-08df4fa80e25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|11063799006|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: DRRbXgAaIk/bmLHxfx+fMJ6ZxlyRwHsYTWC+q+Ex4jq829NrhUDJ3cNhdvhZI8m2+7d8/UA0Wmrr3tAhKDWUOeJ/911STWYLRd7+ZrL2wyEfi9eQP1Qocq6SNrY0iIawMEpIwHM7UZFZW/qqQOW+t/stcEcl7j0RhLgS2Pv/S2yk+5ChyhImtTh2WQGx3BEFD0oFXZaConnUad3azhpmDXRtUvEAJGSOu4UGRVeTpi/x9ddAn89FZ/4kYeYowt6tSpet22AaLGIWVECw4Amfp817qEvlvnvx4DeoQD8CWsZyGiBTSFuxvdnMbExmn8fnzzfbD7f5YTpJ+ZXET90DZ24Iyh8LuRw1BFbBLHX3JzeaFV1Rgow+XL4VF5on78LoScsKTjyMOVnXLLLp6jIDqz0yrAU7hoXvUnx9UEH4EauEsyuyJ7IFrEb3ospzbH8cH6u+CsRpYwn7fx3ld77AhrF737epXK7OCOd8Rw0/cxF++pDUn3jpsRKf10qxCAzw6In/38b/euWV2GsrO9tQWzgrFYR9UJSgF4wVakybLTohdHfW2ARejv8Y4G24sNABHIEs3LkbLijwrR+yCBhXMZN/KcY5Je7WYNz+CaWqADCMnKmn4wePlEsxwmEvYtjYWrYectbOeFco52g/yxtfiOTpFdYU0nIzBCZjRF1BVd/Md9AEwRBrUpzwI4rkGWta8XuRQB+8gaep5W36XfITsA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5zJ5GbYw+ylN6i0+Q1n5NT+BkZceiB1FzSC0Bv/u1aP4MOXQn6Otzj9KQyOOjLoK+zrgoMgmr1koWGMhSjt34GyRcJOOGeSDzPjfF78ccaYy5JlaNQ5ID0uhpNie5l1ynHCANkIeyg17mxmFi+8gbnbIXz3NIN5UBW7tnn2vb70CtzAvVo1Tel3dNyIjAgvCcsDQE2bFc2kvOw/bVTA0JY7JhEf8uY4bWwQKM9j2LuVCmchoVnK5X7tlGEhne8Mc7B3qBZ6Gwv6YzvBZwy/LaSPurliP1smkYnnCINeFooMfFjBdr4r04XqNbWwrzqvYPlOdAmVHwB02uIR2D4/xf6pFUAtVLR/kUR2akcxKTdsgD6v34Q7GQyGlL3pSfZpxpUZWQD/ZS9YGMn6G4gksToNA9+yoEErkUH8dS88p5Na98/4bhuXYYKuthbTnIdHa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:38:51.9072
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d55948cc-57ce-4967-cc27-08df4fa80e25
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043900_772866_6098AD43 
X-CRM114-Status: GOOD (  11.78  )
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

This series adds support for resetting SPI NOR devices during resume.

The first patch stores the reset GPIO information required to reset the
flash device, and the second patch uses it to perform the reset during resume.

---
Changes in v2:
 - Get the reset GPIO once in spi_nor_scan() and
restore 4-byte address mode after the resume reset.
---

To: Pratyush Yadav <pratyush@kernel.org>
To: Michael Walle <mwalle@kernel.org>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>
To: Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: michal.simek@amd.com
Cc: git@amd.com
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>

---
Amit Kumar Mahapatra (1):
      mtd: spi-nor: Store GPIO info for resetting device during resume

Sai Krishna Potthuri (1):
      mtd: spi-nor: Reset flash device on resume

 drivers/mtd/spi-nor/core.c  | 40 ++++++++++++++++++++++++++++++----------
 include/linux/mtd/spi-nor.h |  2 ++
 2 files changed, 32 insertions(+), 10 deletions(-)
---
base-commit: 7a7f426ca93dbbcb0a2b4f52fe48226fc2be71ca
change-id: 20261201-ospi_reset_v2-fb2faddf4eec

Best regards,
--  
Srikanth Boyapally <srikanth.boyapally@amd.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
