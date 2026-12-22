Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A15F606A334
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 20:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jlGdEKsm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LRpPd5eB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GTgta7Wo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OCSfRsJYZig/se3rHv4W7Z0SHyw5uUThaNt7gr3L1zA=; b=jlGdEKsmjs8nlNbM6BXdowzLL7
	ZEbm6rhF4kP1aT3AM0g0TmJB1r4JiXgfOc3kO7d24sgVl+cvgITplIPb4IpuWpmvvg3lWzxuSiQcM
	BiZFX/gxG2iy8+CVWUs7qwixnM+avuOXDhDRS+WYa84y0vEvPBLNtnSgxX7e9KdiWkDjLbGCF+a4X
	KEH5noKOBBqdW/gg+qkikSG0udrcg0io1MFK7OaZIWY0xBky5WdHISdOMRArPZb0A1RdwzpwIrEz0
	6k85/QbBjqmQZx/sqtEkCEZF9IuiWskJrfJF8jgEuhAPic2rIrnEn4thgnfDeqzDJwocZz9kbPl+T
	c4d6fw+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6ZA-0000000BVAv-3imT;
	Tue, 22 Dec 2026 20:34:36 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Z7-0000000BV7d-3l5S
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 20:34:35 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk5sQ2354535;
	Tue, 22 Dec 2026 14:34:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf
	8s=; b=LRpPd5eBImIl0jemi7OmW6uqIQ4+cLus/jkQPHrG5FZ4Nmom1w42az+xQ
	YozUTsjtCFegB1rakaQRiM0BcOJb0Hp7noKbfUlWA3tSd4xGpah5ozHc97BEFpTc
	Lzevm1gbzGU400+odp0FNYVOUSS4hPSZ82R4mOMdoo2nO+u0wFvhFk2/0mpOCMQx
	G8Q6ldPHpomhhHPAkaGghjcvr/qhieVf7/PIRh6sqA56BlwLNmEHGvcaaeWkMmoE
	p4SqBIfp3E7QiRIPMsAi/5gAz09Mr0pZXz/8LDFR5KxlFsSmyCoWpC67NZ5DoZH1
	CqqTP+yuCcWky5YsXjI2oNW/itsdw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013008.outbound.protection.outlook.com [40.93.201.8])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8q31-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:34:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a9s4jZqxAgLNPg0bx89wEIgYnb4wVaOXpIN+soxLd7ArbtElhO4ic+Qly8LrIuW7hDJGbA3zZUXmh1wuic3E2+eERpFaSBRwaefy8BAdifET44L5rAJw6xnhlSAPb5CYLB8zuqNhXLEyWribl3Ex54IyTnvAjJjwrzXppYa3JvUjOVqinqswj6ehuSGWHMLOAWKeDV47TQrMj2MS4Bj/6YkAdh2QzHJLeVlxgH3HNuqJvKJy1n4dLOjI+R7JZttPJQ4skZCuwYBBims272a5FcBdX0fn50OtTFvPCsqCEPeK+iHKGSvPS2ESrLmHEZewZNp1cJHqBXIOP/0QWJIgqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf8s=;
 b=UOEUC/Dey3S8EXkHN6TVQ8YLy9Cpb7zVa86KMj0wtDJsgLrf9TyJ9/bRKHZg3+h5ib2gYct3sQRS8JQ25MpGC3NmBgwDEO71Ap6XYAh2svt4QUDFKc6HCITzWiWMS0uI+t+PIFWO1/PHzdf8arOZ7PRKjD/79JsYiV56pGF6YiSduMGN6TKwSsbLKUYb8SE/o7JVQrfLhWC3bfSFVqefJzO9mBdAfqz4wkFl4nHzGQOAy3Wt1WGn5CyJ4T1qIO5ubHSYME0fIcaFpAOAi2kP4lm5Ys0F9Ts9UfcT4qVCrkW3+OulkqyhRTetPwQXEp+vkU7IHq6W8h0bQnGhy4ahcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xzCpjjtlqmphAH0SC0bO9Z1RhjN6D1tKItEjrOnWf8s=;
 b=GTgta7WoOgkAq0uZlCSkVO+d+3QFjIgwHGbRjylEtGGNwlOCcmod5vM/YSGJ5OBfWIFP14kA51aFVwr+eCgfb0JqrzHAgiY/mIwCqzhMjPyh+By1n+fFkTvO5ZQvHyvfhCTyz8cAIqchUYXV6hW5/MZcYeELXceIg7BQt382emQ=
Received: from BN9PR03CA0112.namprd03.prod.outlook.com (2603:10b6:408:fd::27)
 by SN4PR10MB998062.namprd10.prod.outlook.com (2603:10b6:806:1ec::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 20:34:12 +0000
Received: from BN7PEPF000000AA.namprd05.prod.outlook.com
 (2603:10b6:408:fd:cafe::86) by BN9PR03CA0112.outlook.office365.com
 (2603:10b6:408:fd::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:34:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF000000AA.mail.protection.outlook.com (10.167.245.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 20:34:11 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:15 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:15 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:15 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAN3774297;
	Tue, 22 Dec 2026 14:33:09 -0600
From: Santhosh Kumar K <s-k6@ti.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
        <vigneshr@ti.com>, <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <grmoore@opensource.altera.com>,
        <marex@denx.de>, <computersforpeace@gmail.com>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
Subject: [PATCH v12 15/19] mtd: spinand: extract variant ranking logic into spinand_op_find_best_variant()
Date: Wed, 23 Dec 2026 02:01:22 +0530
Message-ID: <20261222203126.648930-16-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222203126.648930-1-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AA:EE_|SN4PR10MB998062:EE_
X-MS-Office365-Filtering-Correlation-Id: 27b90fc8-b9c0-489b-c105-08df606aefa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|82310400026|23010399003|7416014|376014|56012099006|3023799007|921020|18002099003|22082099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: qLtMzQCpuLZaDv2DKXhQ0D8YPdmXw1g6RGTjUODvhiDKIK9HjuUxYh3BLkDi47kHE6y15rZXdRcPWJQDZHDcq4deP57Ea/z7Xy6jgDWiCv4q3ScY/U46dUOAkhYDAzVKP3/lABBHsHRSVNQ/QDf9ot6tKjWdC2hd4NLemth/rvit/uwbP+xkeeMGYDU1dEjhYhEpuGJHP6HJGttKTVyEeHrI/x4E2Ba8oewEFT4avAgs0xCiMwOZyLS2hoev1ybQBBEWnH928A+OmTkJQ5Nf7nYDLINhgXcaqYbfySfenpR82LgJOZYz/PhIgIiTnuLW3POCrXI4RJvBiGOTO/0xxRJolCTlKiKA5dn9nfiq/h8bwhAMeRqySdRUjcsbsqG3YO5HmUiAvYpzCBk+toC8VTrcs+DOfHTFZ6NvcGXyFi+PDzmFoFzhwpDoluEWlZgKWp+W4d3B+BLeAWje6WzdEdrgEfSIjdxuKgRjGEyClpwM3kEaBhzR8dAPG7/NhEAuQiiyE7KwO510wJVJg9rvhJuHIOschI2JDzKYCPjSg4TQj7pj5gQ55bSKBO73ttuHcNRnK0NUvbkWHd9RzQXV3Cmdfe4ov/aF59E7dyVNsZROGhAriRHZ2EazZJp3tD2D6oOzgER78m9yET1tYWEdTMAXGhpF9VGoaaxZAg8WwGp7pB0/PTLCGzb+uRMYzJ/CUmlQ/ud6Dtu3Yrd88fe2SX60oukzTHPZAPlua1mX9FHMPUP/zrVyfwL3KBClYmg2
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(7416014)(376014)(56012099006)(3023799007)(921020)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1eK8kuZ1jBxSE+g+mhLKmJgDRNf665RPVVj378Q3eBhOM90xjBCGGBG2Dzgr24fSYkxPylbWBQuT16dRkq8X2bInAJfuJRwxRV7ZUAXgC36FKA8dr4ufKtLaoQJtkcrzCvMo+25oyY1bfdDuG8XT3FaW933PTy3oXrGMjNlS+yNDALPiFYKyS8CTgmQ2M6xEcdRRYf4DLM9+jvLqMx+kBpb6mCBr0f/ORT9O5RLUF+pdY/j86WBPoOlLrg2YxsaTt6AAk/L4IF1iDLRIGcboTKTRRBUHOfwVHpIdWza07E0AdpCE2q/sasJel9YS+9A+n6me/cZamQo5fYvFzP0/kv9kf4PgLGB3nPu/CrslqwylKYY3OawenMhAMoIXLcPxq0wrhsfZIa24b1fGrSGy0qcknfvqJt5FLix0XTyd0KRtf+jF+hUB4vf4nlIWtFQV
X-Exchange-RoutingPolicyChecked: Zp6wbpBMop/LGV43W0b8m929oOMTwYoVoXE7V0ydIprFQjH27Fth5kGp0dbRqtuVw0ZBIIQayNNaQPLPQIoH60XTCHexr0lxK6Z3NVbzt2OpV4yOjYcskf9L6t40SGxzCRD+IPpclhehxT7oCKUK0Mcua1K7Rd0/L4WELaK+RkgsNs+xdfLy3SdU2Rw61DnOnu6LSLaiC/2bvx/mepSy0PFT1EvnaNDT8hYth4mu5fWKNJr0YRan0W0vwwlK34Lrl5QOIde7V+Qf111VrggY0uA8FLkFT5dt7v/pR7BtMx8zFSxuhmZocXH19GkJpfZAOgKt4InyEIDSI1gJ5XkTww==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:34:11.2180
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27b90fc8-b9c0-489b-c105-08df606aefa5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000AA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB998062
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX3e/J5lLG8Clc
 OPaFURpPRKbAKhXclqeCB/dJ8iyLO9OXILH2kMT1jzWDG7fLDxmOgRwcVr5a1SzY5OYA2+xS/gS
 cM75KgYoKUuZRfManthVsXDoPUuCwXfNZk/UbZkvO6FLW4LIVyN95NJ+DeNM0gDL8Cyf1atipl8
 Q1ZIU7kIF/9CLnstVgGd0wiVl/mfUqpr/P7qnAdvoFyxAWdApWrme/RoUs3p5XloWxAJ9lSKRT/
 KDIl1/E8B7OLJyoQZPZ0GWuou/c5Z/WUrroGF9mKxHAQbJrx3rEE/LlOksA6Uu6cUHnU6/VdPCC
 dmVbe/biIJ+xGC3ONpeTkLMLt5CjEMy3q8vV1HW3k5HKT7KgN8KIIIFpnyryGBdJC0r54yt0FcF
 wNUrA2oEat8+DVpRCRGV9zkpqPZBWH6hZZj+WQNAY7Z6gNgsn9QH//yJFj+v2kT4Kuu3okk0F3X
 VVSyvfZPsQgrq7NlsbA==
X-Proofpoint-ORIG-GUID: 32fXIJsibFPY_JqWWCxEHrf6CVPVBr4T
X-Proofpoint-GUID: 32fXIJsibFPY_JqWWCxEHrf6CVPVBr4T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX0R6CiYIkYNM2
 VK+cn83u+0PyxRCTrsCm/31HCb3FShYIFJ5Nb4Gkl44Dy6edkOSzX6T+xGkP3josNe6mdKHGW4r
 Hi+J3izkdZx+nRSm4wvA2Dtw93MkgG4=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2adeca cx=c_pps
 a=2E9rO6gqkamS8B1JEYjvvA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=P-IC7800AAAA:8 a=sozttTNsAAAA:8 a=mFCyQ4P7OL-0BhijAlUA:9
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123433_938275_13E6DFEE 
X-CRM114-Status: GOOD (  15.68  )
X-Spam-Score: -3.2 (---)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Refactor spinand_select_op_variant() to extract the inner loop into a
shared helper spinand_op_find_best_variant(). The helper takes a
skip_mask bitmask of already-tried variant indices, enabling callers to
iterate variants in ranked performance order while skipping those
already attempted. spinand_select_op_variant() becomes a one-liner
wrapper. No functional change.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/nand/spi/core.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 649fbe277fda..ebd34903f7f8 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1569,9 +1569,23 @@ static int spinand_init_odtr_instruction_set(struct spinand_device *spinand)
 	return 0;
 }
 
+/**
+ * spinand_op_find_best_variant() - Find the fastest eligible op variant.
+ * @spinand:    SPI NAND device
+ * @variants:   full variant list to search
+ * @iface:      bus interface to consider (ODTR or SSDR)
+ * @skip_mask:  bitmask of variant indices to skip (already tried)
+ *
+ * Iterates @variants, evaluates transfer duration for each eligible op, and
+ * picks the fastest one not in @skip_mask.  Used by both variant selection at
+ * init time (skip_mask == 0) and ranked PHY tuning iteration.
+ *
+ * Return: the fastest eligible variant, or NULL when none remains.
+ */
 static const struct spi_mem_op *
-spinand_select_op_variant(struct spinand_device *spinand, enum spinand_bus_interface iface,
-			  const struct spinand_op_variants *variants)
+spinand_op_find_best_variant(struct spinand_device *spinand,
+			     const struct spinand_op_variants *variants,
+			     enum spinand_bus_interface iface, u32 skip_mask)
 {
 	struct nand_device *nand = spinand_to_nand(spinand);
 	const struct spi_mem_op *best_variant = NULL;
@@ -1579,15 +1593,16 @@ spinand_select_op_variant(struct spinand_device *spinand, enum spinand_bus_inter
 	unsigned int i;
 
 	for (i = 0; i < variants->nops; i++) {
-		struct spi_mem_op op = variants->ops[i];
+		struct spi_mem_op op;
 		u64 op_duration_ns = 0;
 		unsigned int nbytes;
 		int ret;
 
-		if ((iface == SSDR && spinand_op_is_odtr(&op)) ||
-		    (iface == ODTR && !spinand_op_is_odtr(&op)))
+		if ((skip_mask & BIT(i)) ||
+		    spinand_op_is_odtr(&variants->ops[i]) != (iface == ODTR))
 			continue;
 
+		op = variants->ops[i];
 		nbytes = nanddev_per_page_oobsize(nand) +
 			 nanddev_page_size(nand);
 
@@ -1616,6 +1631,14 @@ spinand_select_op_variant(struct spinand_device *spinand, enum spinand_bus_inter
 	return best_variant;
 }
 
+static const struct spi_mem_op *
+spinand_select_op_variant(struct spinand_device *spinand,
+			  enum spinand_bus_interface iface,
+			  const struct spinand_op_variants *variants)
+{
+	return spinand_op_find_best_variant(spinand, variants, iface, 0);
+}
+
 /**
  * spinand_match_and_init() - Try to find a match between a device ID and an
  *			      entry in a spinand_info table
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
