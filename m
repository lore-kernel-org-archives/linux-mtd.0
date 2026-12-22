Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43CF606A336
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XXlYEGwD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=V/qT082s;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ol0qcIZH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8rIhvqrT/uEHbuu8LQMYKL1f0NBl9ilNqLB+MqwWOSY=; b=XXlYEGwDqPcLsDHHxnkaycRjO0
	Fu4CrQCk2X7IPV5LVIfJTG0NAins7Efk/Mgexk+po37qB7CsDqOQIOulQSDrJA1mcF6cB3W1CDUf/
	qMZq26GBfbVQrPsXc18gCJh6xKxI8OR1p4UJX69SnlT053Z/78Al9AqwA89gLoWkNppDk6QCq3ZvN
	8DldDuG6sbmec8OlNFCxyU/bLPZpULjVCRs7FhK6FyoNVYku0N/verWb4+gcaXFh73Uuj9pycu4hS
	Ao/+/q6rk8ckmUxz8luGg1hOI06hBDQHaC19fRR1Fj64BI2GUJ0kwVc2n6dm9orIC6kVQ0uiz9TKb
	7RzxxYtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Y6-0000000BUJ0-0tVl;
	Tue, 22 Dec 2026 20:33:30 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Y2-0000000BUHZ-0Os3
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 20:33:28 +0000
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMJk2vi642685;
	Tue, 22 Dec 2026 14:33:15 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=0LvXvf78b233JXL/9Bu5hFydSLvE1d+NHshj2g3p8
	0Y=; b=V/qT082sVmJCYZvVZvpvGmn1eWhh/vMrtEK27Jn+hmCtlZ4GTjJj972qw
	eI4uZ/DrZ0KuktX1bZyINazTqwknZFkpWi9qWtAzUu3dh0FEVOWRj0IkQfd2dcsO
	4N76T0hq6I6E3a0thapo4kc74tDqb+pLlqeO/Ffabi15D7/RnO2knkYAFqrvfX0r
	24oMaEcoJ3g9w/wEOH0rebNOP26zjpDN+eUqWIOVDb4MlikiGdoZFSOnGR1SFnJk
	CN9tTMpfD02RK8SNAp2AWAKgXCbhTyBXfcYXWBtQe6+nTuVDQ1yBwt2PtrDypmIV
	Lc8UF3o4mzP/4AV5dMYOrIDGMEG7g==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010026.outbound.protection.outlook.com [52.101.61.26])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7uq9j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:15 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GNlhYib40W41CBgwhifvofXpwzLRuRG88h9UeaRq7gb9B+5S84cDYBw2EZhiqeUvr4k+OSPIP/I/T0ICcorkUwJ8t9pFtJLcXyU7HnrK8GEsM+h6KI/8xJtZiISv6mLQjnKaXH2iHor+7VHHqPnDZJUM8alMz53/uDG6SqDcyItkMKaNDt9ZDOg/xGKc6QRiCLSPDiG7oCrOIiLv0cnPETMEweWYkKhsFROkFfx/LXunX93eKXcr6RHEuahKVNS+gqZQLy1KArqnYkTAxQXpZaVTEtcI2aXJMk+3W3XqdNyPmSzYnVPsyNSETpaX/nMTnOWObtYDKkiGBvjnYXoJow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0LvXvf78b233JXL/9Bu5hFydSLvE1d+NHshj2g3p80Y=;
 b=henh4EghMA6nDdRiARN36de4wmvWcHuCqf2FpGAB8RbVgcztWrcCahYuBYN+iNmPwkNYlgtHjiIrlxY0VhBPbWzBuUNW1E3m5JtB52jTQXjbIWq6OwMjez1kBA/+GJWBO/6OQK3ZTi7FwNHdrYDoCBKMviR5TtBZVdY8HH0WDqO6y9wVkL7A+/qGXVZcGMWri0AaFvovDXk+xrZeYkbiCUmLDdoy9Dsd/1V4HlGBsET0j8V1lqYCHNoQCfnQFcOeqnFPApKdRB9r0gL4uoo4lArXpJ1L5NMwjomTgZW7oFjWC2DzkhPESneS6612TRVRGGUwKy0tJzt915qmH5RZFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0LvXvf78b233JXL/9Bu5hFydSLvE1d+NHshj2g3p80Y=;
 b=ol0qcIZHRSwvKdQ6xuuJVHYBGO4nKaiDiFcUYzTPA6SlfjOlnmqsTrOA2Wau54Gzd8TjNXuI/TnoH0rEZbYrcMHEMjpb8fjNrOp8lB5STNpunt4qvoWinCw+Tj8g1smG0VB11Xw0y5gKyfPr4vDLvoX7ZcuLVXy2HZmWGf0Zcrs=
Received: from DM6PR07CA0134.namprd07.prod.outlook.com (2603:10b6:5:74::17) by
 BLAPR10MB4948.namprd10.prod.outlook.com (2603:10b6:208:307::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 20:33:13 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:5:74:cafe::9) by DM6PR07CA0134.outlook.office365.com
 (2603:10b6:5:74::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:33:12 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:50 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:32:50 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:32:50 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAJ3774297;
	Tue, 22 Dec 2026 14:32:44 -0600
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
Subject: [PATCH v12 11/19] spi: cadence-quadspi: refactor direct read path for PHY support
Date: Wed, 23 Dec 2026 02:01:18 +0530
Message-ID: <20261222203126.648930-12-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222203126.648930-1-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|BLAPR10MB4948:EE_
X-MS-Office365-Filtering-Correlation-Id: b2cab854-73c9-45a7-b5d5-08df606accea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|36860700016|82310400026|1800799024|6133799003|921020|18002099003|22082099003|10067099003|3023799007|261009223027099003|261009221227099003|261028144727099003|261102123227099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261026135527099003|261022115727099003|261022113327099003|261022105027099003|261026130827099003|56012099006;
X-Microsoft-Antispam-Message-Info: +HdnfDQC5Biyez7VPEmUZZHRrzCjlnCho+TjfBsmQ3ooMGCXI7kT+sdjY6xJ3D4mKnbmIt1YVILaA/JG1lgATGzcnU//de32hF+9pUNcWyzXhY169UCWIL3OKA817ktPBQEvJzYyEPuq9BI/e75fAaQa8ex2uUnVSkMm5xuI5v0ZGCkc6s7rJRVqiEuea2EwDyH2k258+rA+cuCb9b/S3MsWrdskSZzFt75y5zCTEAlF4OWthl4ulcyZZ6FZmAoDrTgSdhE4jbV7+kcG3//RLcxAqz7eQTYH24SVsQxqY0KGhqDQUNe5k5568YONz371QQQlF4ScIPL+c2cD4UtwvP35sw0524H07Bw8ksGl5fpwt//BHL1eBmcJMjgP93mgZ5rcSHs1qiBojT1uLMfVrVcdmS6/JBuocde3ZiDE949Az60IBdV3/WJMOWo2DrGTEUjpR7LIuQClBEMO1RT9SFIBgr9DIG6Gufw5x3/nXCOaU9FtX3SlfdR6hfCXGnyH+OJZBtS5cjf3/dIk2tESthqo0HWhL22sa0EiiaAummgurrq1KFymC+cSQ6gC6d5Enh2MfBWZi0MsIZPhi5LfbuHVhPobo/FUwGcxN46FJGu1jQ+4Ba7QYjQK0BFnWpPECD21Aq4Xv6dlUg6hXoApcZPK5GKyliA4/dYy95Iz7HFaHG0LuaOvlvgTJ0490vrvQsE3eoxJXvQC9zpnXxp40zhfZ9QGztVJFkRUX+GPx0xJ080XN0ycERiHEvXGOLnO
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(36860700016)(82310400026)(1800799024)(6133799003)(921020)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261026135527099003)(261022115727099003)(261022113327099003)(261022105027099003)(261026130827099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1GbzKatUPRHRrd7T1tfm2lcDH/ra19aSzSeQMobtsUBEM+9NPxQvSaaGtCU59LO7pl9w3GOGnQx8x2ZS9fX2WA7RbEonXnutN3oN6j8AlICnisOJRwy7wzWrCRnW6uH/e3eizSV8IMcZfkWJ14V6vy+Mbz0/YRNAelYLqKScC9LV31shULx2FFaIexqitk659YYA3BTbsoW0ZgT5tT/LwM0eGUCC44QJ/mmainLgsZ28xDDT6U4D17q7BmWlO64+mAv6gw4Nj/5BzjtbmcuSZpkWZXLvQC9Lnha5fQkl83H+erRYFPjd1kkRMxdiWp4zffn6cOUZpMGACvgaIf9fZYlq3tywdlfz5AyKMHluL0Hkkvrd6dwP5iu5UVIOXQcL/DthMTFBLxeHfmHHPvaO3u9P27KH9Qaz+FFku6Et8VXJ/RF14MqZsAEBZY0Q0A/u
X-Exchange-RoutingPolicyChecked: dZAA44h49zx6+FrYyYdadHzviaGg+cEYWgQZ9svXEIpHCgyw9Uwov0DSshIVgtez3+KR2YtGWyvRvoWUCr7f5OI78TLfKwQE0Ljyk+MW8UUkRN2E91zP4BxI9geybPTLj/y4qb/5hdVDzLA/Um2nlPhk9e2xzNWAR4dn/HCMLG4u/0LQX3rg9c/M5szTHfSTGPdJv8a14Nd1x1Kyszw4kOFA/p8gab0BwDnPJE54kPL7jWnF7mG2LupAGiyF3qra6kx3FUtUqoSmmdDnN4UsV3cpKpDwLrp3osi47rekmqWqvJ7jRd59yZscPdgAstaFO7MXi9zZ61MjK6icajvfkA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:12.9819
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2cab854-73c9-45a7-b5d5-08df606accea
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4948
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfXwFYAZzl5EYMg
 6rqs6oCCnL55KmQ81MX3HbI4s8FQwKjfxwtub0KppojF0LO21lsqfEMNBGsOmpfg6hMU1c6zDrl
 XNPMsLHG75+SX2OzmF0C6dzef2SZ3G7HgmCFYBHD+22+hXrT+L9uhgD6SSntwnzubu7si9TDiCp
 /bAE2JdGpvj8BPv1TpH8HpO7C29YU3/7e4SMPPUWrQreB9je84YDhvVJDNvFO+Ypg6554530xNe
 WWb+HgS8uqGlhLMuO8v1O4Oq7NIMfZM/mbdwTP2KZ88MmG5/ly6uxxa/z16u1oOQGl0ayq4M0PT
 gYTukbXkJhKphL1hrgoISFOXHCiPQ7YATPWBis2h1QoqpqUiv4cBDNycZ8wsF8Pm2gtU5cL0QQq
 7FsLYoeJnY9nKXGjVQhBFVhPRyxIbeDggcX01oRGEuIcT7FL2uEB060sM8OFMTJiXtaadU4sOST
 FZXN3orjgY/qw4e3GNw==
X-Proofpoint-ORIG-GUID: 39f74X5scKsjR59c-2jtrTm_gMfhMO2j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX7hUQHJb4LMvu
 eIH5PK+ycGgrPxYr22atJuS+R8GcxLAClHU1bbsB1OuR/eahY+qbIVn1OzWH6w9/+SNphRGseG9
 UdFZL89gy9SzTxiJI7UzvXceVjtKT/s=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2ade8b cx=c_pps
 a=MBvOscNZ4ImqL1nQClNoCg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=xq0fwjfUgkEghiwOwAYA:9
X-Proofpoint-GUID: 39f74X5scKsjR59c-2jtrTm_gMfhMO2j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123326_502274_3BA60640 
X-CRM114-Status: GOOD (  14.73  )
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

Extract the DMA transfer code from cqspi_direct_read_execute() into a
new cqspi_direct_read_dma() helper.

Change cqspi_direct_read_execute() to take the full spi_mem_op and
post_config_max_speed_hz instead of separate buf/from/len parameters,
matching the interface needed by the PHY-aware version in the following
patch. Thread post_config_max_speed_hz from cqspi_mem_process() through
cqspi_read().

No functional change.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 35 ++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index ddb314eebb10..0e2f8203422c 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -1545,8 +1545,8 @@ static void cqspi_rx_dma_callback(void *param)
 	complete(&cqspi->rx_dma_complete);
 }
 
-static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
-				     u_char *buf, loff_t from, size_t len)
+static int cqspi_direct_read_dma(struct cqspi_flash_pdata *f_pdata, u_char *buf,
+				 loff_t from, size_t len)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	struct device *dev = &cqspi->pdev->dev;
@@ -1558,11 +1558,6 @@ static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
 	dma_addr_t dma_dst;
 	struct device *ddev;
 
-	if (!cqspi->rx_chan || !virt_addr_valid(buf)) {
-		memcpy_fromio(buf, cqspi->ahb_base + from, len);
-		return 0;
-	}
-
 	ddev = dmaengine_get_dma_device(cqspi->rx_chan);
 	dma_dst = dma_map_single(ddev, buf, len, DMA_FROM_DEVICE);
 	if (dma_mapping_error(ddev, dma_dst)) {
@@ -1603,8 +1598,26 @@ static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
 	return ret;
 }
 
+static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
+				     const struct spi_mem_op *op,
+				     u32 post_config_max_speed_hz)
+{
+	struct cqspi_st *cqspi = f_pdata->cqspi;
+	loff_t from = op->addr.val;
+	size_t len = op->data.nbytes;
+	u_char *buf = op->data.buf.in;
+
+	if (!cqspi->rx_chan || !virt_addr_valid(buf)) {
+		memcpy_fromio(buf, cqspi->ahb_base + from, len);
+		return 0;
+	}
+
+	return cqspi_direct_read_dma(f_pdata, buf, from, len);
+}
+
 static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
-			  const struct spi_mem_op *op)
+			  const struct spi_mem_op *op,
+			  u32 post_config_max_speed_hz)
 {
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	const struct cqspi_driver_platdata *ddata = cqspi->ddata;
@@ -1620,7 +1633,8 @@ static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
 
 	if ((cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
 	    (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE))
-		return cqspi_direct_read_execute(f_pdata, buf, from, len);
+		return cqspi_direct_read_execute(f_pdata, op,
+						 post_config_max_speed_hz);
 
 	if (cqspi->use_dma_read && ddata && ddata->indirect_read_dma &&
 	    virt_addr_valid(buf) && ((dma_align & CQSPI_DMA_UNALIGN) == 0))
@@ -1648,7 +1662,8 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
 		     !cqspi->disable_stig_mode))
 			return cqspi_command_read(f_pdata, op);
 
-		return cqspi_read(f_pdata, op);
+		return cqspi_read(f_pdata, op,
+				  mem->spi->post_config_max_speed_hz);
 	}
 
 	if (!op->addr.nbytes || !op->data.buf.out)
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
