Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0CD606A683
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 19:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZUPtFJD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dtDaNmsz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nNqZnJQr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E+E+lkF2zbVfc7JETh8V1aqlYSpNq7agTsTkzXAwHIQ=; b=rZUPtFJDq75+TThp8Vl4YxuiD1
	Hb6KLcda6uVXOOt++i6vTxI7iR077xV4qzLbeVvVRwb4yTVi5hhU4FaLrj044L126QsNMX2P/AEwz
	wgvRmo/SJ0nmiub+4jWQrB0hkIPHAJyb1LomOs3DNz1pdEMz09Ywat8QoMY7ZQFcC5g9R2kpoy9FK
	jUs6vRC8J4TBm9bUKfD5m1ad24/c4fuCJ7+jtk7LZJoDUJ82j5OfkJg5o6oMd9nQujn9VK8X+5YgS
	ys1+DIEGDLvoMrLDgy8rD43S+Ts15cxhGqJikKuv78znWaIW3UlMq1LGzkRoAQ8VEesSK2BbEcIIp
	KDgbBUHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiz1m-00000006Gi5-4BKY;
	Wed, 30 Dec 2026 19:08:02 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiz1j-00000006Ghg-207U
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 19:08:01 +0000
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BUGJa3Y4086923;
	Wed, 30 Dec 2026 13:07:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=jqqWxg/0F/OlLY8ZW6vs0VnUVEkhHfBeBHNfO2KF5
	jU=; b=dtDaNmszYaILfqQS6GzkXloKP0bFW9oT76sqi3u2AbYpy1RAM9ES7Tvnc
	67meSC1UvD+YRIiDLv6p/qWzqfbuQkE74aEifokcvkOQlJKOr+pFEzaKSK76buMA
	MvZo25sqQxi9bsamV5q2SSH6RdTL7r5z7SVJ6/NZMUqUEyKa6UVHZ54gyYb4fpnj
	Fjk2BBLMbg9Uw8v78PJUc0ALBs9xHMO0KikP/QehlsiHmWp1YyN6DPg3JodGrced
	JdVuYrcjgBduxGHocRMen37bonQ2RFkuWQGHGz+5KAL7vz6Smyq13RqmvjxFKR4E
	2G96pMW/tys/F1zVBNVtiMVItYFhQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010059.outbound.protection.outlook.com [52.101.46.59])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jvwbe2rpp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 13:07:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GZfqlKVrkBnoa5Td2wRi2fl+REqXmaluka9EUaxgaPleFw9gpF9LTWE2J6Z8KZv7KrZndmXrc0oke+ybCVCfgl9LhsWh7DmjK65THmgDG9fXQwEYIAjhsV5I76d99RR9VgX23R3WYLUL5JsKY+4PmNojLYSWSSO62LJjyqJvVAJ6G+Xael7rYsYpin1CC0zua1mje+zdpTmQED7zCwcsXarq1Zs7bGlsAXRdpZC89l4i1vcXoLe5hJFc07rMTQqiq/SdFORjQcGo6H4kp68IH0dp+w6ut19vwzYow9/V2nFSPQh8jCaL9kkEDwiLC2gZCtsojp5UwzPoutLoGfgENw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jqqWxg/0F/OlLY8ZW6vs0VnUVEkhHfBeBHNfO2KF5jU=;
 b=cWJuvxcVXx7xvcumdqTXziPvjCKoKG9eKerkwyBWMNmagPnqN5uy9eV3M52ACo6Z0gfTFJOOmgBSTkYqNIKluDBuevbyfzhxRpH4NggvwBYt4986vwiQStnwEz56NJeBF/jEF3sBJUWudXxTeQMl1vm2St4eFqyRMJi9b/wwFdgsAdSCwbCiEUqIMZ6JUnA/YvAPPMuGd5ftlS4LZObIEQv3WGuUwCl3WqHaGRwPW0VOCvkGJnQYHNXzEajq4SMVmlDqa62R+jFkZeT37tKQ5kxA2ldr1XkaNratjpBeQwI37gKoGkToHSIpwbFpWCjB6ceye/SwhDRkZXpfTgREWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jqqWxg/0F/OlLY8ZW6vs0VnUVEkhHfBeBHNfO2KF5jU=;
 b=nNqZnJQrz2u2BJHDMGkZMbYbRdDzgMw+w3Ij2ocPvijObPJJwfhUyE9ytp9Rp2UkaAIBUdB20xT92HFM5xYoJfktEAWINvzLp7xnmU6JsIqIbFXJlJkKfkZ9GqsOXEXqqkbpSfSMOhzXQkXQWsWZpr579f1RtBWKFFldiwReQA4=
Received: from CH0PR03CA0190.namprd03.prod.outlook.com (2603:10b6:610:e4::15)
 by DS4PPF5E3A27BDE.namprd10.prod.outlook.com (2603:10b6:f:fc00::d20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:07:25 +0000
Received: from DS4PEPF000001C1.namprd21.prod.outlook.com
 (2603:10b6:610:e4:cafe::22) by CH0PR03CA0190.outlook.office365.com
 (2603:10b6:610:e4::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend
 Transport; Wed, 30 Dec 2026 19:07:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS4PEPF000001C1.mail.protection.outlook.com (10.167.23.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.1 via Frontend Transport; Wed, 30 Dec 2026 19:07:25 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:07:07 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:07:07 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 13:07:07 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUJ700E3174697;
	Wed, 30 Dec 2026 13:07:01 -0600
Message-ID: <b7379e37-ed4e-421e-b458-4a849314324b@ti.com>
Date: Thu, 31 Dec 2026 00:37:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 03/19] spi: parse spi-max-post-config-frequency-hz
 into post_config_max_speed_hz
To: <sashiko-reviews@lists.linux.dev>, <broonie@kernel.org>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <grmoore@opensource.altera.com>,
        <marex@denx.de>, <computersforpeace@gmail.com>
CC: <devicetree@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-4-s-k6@ti.com> <sashiko-outbox-284956@kernel.org>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <sashiko-outbox-284956@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C1:EE_|DS4PPF5E3A27BDE:EE_
X-MS-Office365-Filtering-Correlation-Id: 96affe31-f019-4472-7710-08df66a823dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|4143699003|56012099006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: XIM3OVyNxKpFEwSCBGhkJ/mT8kvL82ByhqXOTsISKmswsC5w0Beh87+Tpw9We//mgl1czrS/9nhwbXSQSbdynldwgBNnZqy2ESFOH06TuR3FE11tdJ8sM2dGcSXy/WxfgQ5lSYv/kfQp06OuF77r2vS7oE7xOjgEUAdDGWBYlbPbwo0vBclZdtcUznZyjybBhj9rP1FkixrVKqIXwtGb/RrghoAHSH1gHKh4qx/69pMK1VtSgErG995VhojxFsv45EcxcoH3dV1j6JHAkIcMyFP/pHig9pTV6cDrIjgfCaXyNqpJWvQKoUtDJH8t4/Y0e0wbIuYanFDL0aK2qUtRdTGMroAvMmd1V8URPUwPxehcUDKK+hHVmz5wKsdZV65qH7K5hfIeneLcSTYf11C/I9TIH8eLAgTyNXlS2863ZoFJVrLTqb8MY0ZxxC3SoMIjYdlpSicneqKqjuTaMRrnn4N2YMtPqOiyY03HEX+2rIOD1uyCOsM1AYkO+W8xw4ViVdV3XZt1yRISiBLhntebm4vugMZbXrMnXI3c+UEpl6NjlM8IcmmIYNN9F8uOLdI6GAhHwNpOAMdNTN1rEV0RCRYjXE18/s7tnM0ZIySxlK0CefZLXSF0jpN6kC9OIKgSBg5UACA5YwRsX7F8/P/hj+Q0vcZtmZvoWZXHs8TgPrjpzeOvGHnlFfVQchQwQ0Hu2s0Zk9EAXsgvBusQmZbtOzEEN5bZjpCFkrklz8vyP2BplmtrGDteHGq2ZCQD3d6y
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(4143699003)(56012099006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8s70oBpwglPa7+yLp1pB/mxSmUTO7URHW66UppoJ8SCx5LuhGlavLpF9AS8TxXmeaJH4cbNURpOsPrWrSdNr3MtWbESn5nuld+TC+XDlPjEnpt5ZQyAkU0qiIftu6grID9jJdOdvPaQ6WcTZabo4V2eHkPq1vvcFht+DpQkKy+8/3ZVYG2w2kLn9UCCsL+WoVbzxd7TKvRt1UQ9QEm2Y/TmZF/+WlWCJZIIO+eKLOYj/JBRJrJTj32Mph2B85g6GWrdJMxHxE6eR0A+vFFdU1iey5UCiukPAow9NbBy4Nli6KwwSGzh1ESPlRXZzt0bf1d52a1u7RV5WOEKuVTyntND7riss4goJbxDJWO7ofjmbN5jUrgIAdv3p3+jkLcZJaWxRrcNF+zT1ElB/z/FbzRVs6icGMZD2WbLqhtJSQKX+PYq23o0tjFDAuqDL0mvY
X-Exchange-RoutingPolicyChecked: Y2kPPZxS6EbZr/IdEMoY/1iwY3CC1XLy5GXaECibHj3peuq1B4rn8V+kKuOiJfiQSk5+K0pRR906e9Sh3XXBys/SzNZb9Mp9w3x+OSL54mlB6n/0epQBgZmlZOcGbf1+fBgWuKJ4D4dsKKp25dK3QfStnhrmPZrE02LLwwVVcbxLeOF1Lx5POPxWjeW72J3d6YMiN79FyY6WHnuq/VrBbBGtUFwX9rPU9yTf1qsRKMb4vXJyPftrLIFz+BiDXm02d19LTl9KdVb3vgpbiEiB7oaCishBtL3kx7jcaqm2tQ3kYq599JmUMtN6CwfXg3/ZIhFb+ia+zLCSahM2SemtxA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:07:25.1084
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 96affe31-f019-4472-7710-08df66a823dc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C1.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF5E3A27BDE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NCBTYWx0ZWRfX2GaJCsXJ+woc
 w+wNfkMZOZjTbDlCYTIHv5hNOohSNo96PCSNo8wmN+obF197RajkwMCRwIk0dmGGZAv739cxPzq
 q34+JNlKEgFHgC++hN5hVjKcoM+uqV8duj0s7q/CrshIWNkGxpw4UZn6btcVyjDMeZyD4IBofKN
 Cf4e15EHOdYX9oez9iLhX5VbODJwiiLl6Id2J6kkATBGzmTsqiXlZtgznhfhpZMWl0v/RZE/2JP
 FhooM2iWP5oJ+mFhDcWBHz9Iwt2Nn9QeuwinvVNs50HcLnBRPL3K8UxHQwo8vU5ixrWBA26LAMC
 i1KOADRIjC+JV+Dx6qLhSFVVteCTTghkHjubP4EpugsF6Nmlpd8ACOobnJ1Ium0BZky0cIs5wvO
 HiaQdZLK58as/+gyf9wjqdDG8q6pCUXs4Glu1zOs0UsqfGNCW84azMkAWGVBd6xmnY+TsRvQS7j
 F+ELenSQddUBvYGGqAg==
X-Authority-Analysis: v=2.4 cv=brfZl0ai c=1 sm=1 tr=0 ts=6b355672 cx=c_pps
 a=4QxnTjFVIeqV5CvpKlqXuw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=lG5EHn35Cznn4z9eRK8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iHCPoj21pRavtKiX-lRlpm9xhihDmGs3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NCBTYWx0ZWRfXw+KFwINlwozA
 I1knPXR9OryOnda5ob9aWiaGfrRqcPz6YiWMRgwSiSqS6tF3EzTWNiJq1y9K6qiwh8lFWnRZ7mA
 oyVVd0IiyxMCZnD0Pg4SJLQEUby3e/s=
X-Proofpoint-GUID: iHCPoj21pRavtKiX-lRlpm9xhihDmGs3
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1011 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_110759_791628_523E78C8 
X-CRM114-Status: GOOD (  17.97  )
X-Spam-Score: -2.9 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 23/12/26 02:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] spi: __spi_setup() accepts post-config speed when max_speed_hz
>    is zero
> --
> 
> commit ee66dcbd578838b496b0022ccef978c83af73599
> Author: Santhosh Kumar K <s-k6@ti.com>
> 
> spi: parse spi-max-post-config-frequency-hz into post_config_max_speed_hz
> 
> This commit adds post_config_max_speed_hz to struct spi_device, parses it
> from the spi-max-post-config-frequency-hz property in __spi_add_device(),
> and caps and validates it during initial __spi_setup().
> 
>> diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
>> index 198cd81715239..17704bf7a8ecc 100644
>> --- a/drivers/spi/spi.c
>> +++ b/drivers/spi/spi.c
> 
> [ ... ]
> 
>> @@ -4432,6 +4434,20 @@ static int __spi_setup(struct spi_device *spi, bool initial_setup)
>>   	     spi->max_speed_hz > spi->controller->max_speed_hz))
>>   		spi->max_speed_hz = spi->controller->max_speed_hz;
>>   
>> +	if (initial_setup && spi->post_config_max_speed_hz) {
>> +		spi->post_config_max_speed_hz =
>> +			min_not_zero(spi->post_config_max_speed_hz,
>> +				     spi->controller->max_speed_hz);
>> +
>> +		/* A post-config rate is only meaningful above the base rate */
>> +		if (spi->post_config_max_speed_hz <= spi->max_speed_hz) {
>> +			dev_warn(&spi->dev,
>> +				 "setup: post-config speed %u Hz not above max speed %u Hz, ignoring\n",
>> +				 spi->post_config_max_speed_hz, spi->max_speed_hz);
>> +			spi->post_config_max_speed_hz = 0;
>> +		}
>> +	}
>> +
>>   	mutex_lock(&spi->controller->io_mutex);
>>   
>>   	if (spi->controller->setup) {
> 
> [Severity: Low]
> Can this leave spi->post_config_max_speed_hz set when no base
> spi->max_speed_hz is configured?
> 
> When spi-max-frequency is absent (leaving spi->max_speed_hz == 0) on a
> controller that leaves controller->max_speed_hz == 0, min_not_zero()
> preserves spi->post_config_max_speed_hz and the <= 0 check does not fire.

v13 will ignore the property when max_speed_hz is zero.

> 
> Also, because this runs before spi->controller->setup(), controllers that
> set spi->max_speed_hz inside ->setup() (such as mtk_nor_setup()) can raise
> spi->max_speed_hz at or above spi->post_config_max_speed_hz, leaving it
> non-zero despite not exceeding max_speed_hz.

And will move the check after spi->controller->setup().

Regards,
Santhosh.


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
