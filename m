Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69079606A334
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 07:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UYzv4BAW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XjhusDRv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=df7Il/iU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=97FkR2kEodKs5Ip8Gg/eMXbd0Pue4moAKZUskk2wOOY=; b=UYzv4BAW7g4rjN+5XW3RehMuZ7
	bkMxjUialCVEEs5slfticG88I2vykgt8pwyZdI+SYTrm5pbcUuETo3+uRX/JBB2zCv+re8J0D9xVc
	jk7FcdrzXjGDT8AlMqFHqHf2j4tNsMvQO4b/DMtm0w4/In1JG2Aj3tfLikxmmynTi3ABdYCWEgAUQ
	8lj8YXLGSM1mIVWAXvyShm5jML6NOo1dDGS+nHiPx9TNtT3ic8045YccNPO9upsu35rmbG4VtuMGR
	SL0+jst62LfGRHGzy6cj/Oe38V4hv26k8sawcUDCebcoVx75IxOaaSRKgsxNJm7FUOnGtc5n6Vvnw
	VEWe31/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuBZ-00000009vzh-2hLV;
	Tue, 22 Dec 2026 07:21:25 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuBW-00000009vyD-2n4T
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 07:21:24 +0000
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5USdI3168568;
	Tue, 22 Dec 2026 01:21:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nzoV+D79iao5nGM5AP5AOd6mi8u0SVLutxAD6sPzc
	bc=; b=XjhusDRvoW9fO3nTcT60Vl3v4MSxeDKOfZmAYn8YdRun+8EussdiLYnu4
	S7hlsa/M8iY31nq/EXpwVUAS04hy7ipdXBf8oBfxp3a4GcrKZRRCzfPLiGmIrS9H
	13GRLa143rC9dzsWL+hnlFpRfnUWo78JPSaljyWXWJD2To/oBW/hErK7l9FxDgQx
	ffi8rjhOjsJKqNBS+bjjyIqm2LwMjPN9+aZ3mpA0zmNG8EyOBg/4QhOG/a6JFfPq
	lUmS0X7WocKLdNebYupm+dgiARUfxOCK70e0nuADHB2kDL+l9Tgx7oAgT6dF0j1R
	5ONZ+cvdogEABjWbEb2xQQYLEvzUQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012071.outbound.protection.outlook.com [52.101.53.71])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jpwjtf8a8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 01:21:07 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QZj2OrutNGaS+450BXFVVQRAKlrYjb49+mGm9NmVPuXJdt2m0Kv2FSKeygzkDoYdx8JDb5bPPiKjk+Hff6zZxw+zEH1Wq7uyA5fJ+t/+bjpke98rP2NIAkZlA32Dxfp2tCaa9zqyBANpAp8XLzU8FLeD2+L0UjRDnasiQj0L+9JYSLwTcpUjPOX1xc4H+l5ojTa9+F+ne69QyUgI72rmyJdHl993hRX91gW+ai/TY789GkJKgzzJk2rFV9h5wzuEKNSFUv2NVN2P8dL0qlklSYHJHx2OCgmtdGcfiDEfexTge4I/tm0eccaYKL9hmpYSO9dRi9pMk4NoTzBupIed7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nzoV+D79iao5nGM5AP5AOd6mi8u0SVLutxAD6sPzcbc=;
 b=CyHU61fYEek9aMXSsEif+B4CYBQUgn4Q5hIUuhpHqcMsLbR7VtORyusXwsndyrdvYJwNfYDJb8uK9r4gqMSU1es3GMh5ly+1r1cKD5oniAFbn+sF7faqlyXhTP0+d+XyL2a5rnSOJIvMWrEFLCPglub0cXHq1qq4Jzim1QKe21DgR27t9aYCZLxM7NcjrICL+BDju1znklK5xYHC49z6l2Age2j4O6/VFXRWtb+ZFCR5JUpGrcamNOuUbwTDeBjABnAJ3UE8ssTUucaoUOzUsHf+MYO3MpKV8YowrIYol75VXqE8Em7yu9uU96329KUjxpxWFbl42nd8RqAtKesIrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nzoV+D79iao5nGM5AP5AOd6mi8u0SVLutxAD6sPzcbc=;
 b=df7Il/iUtTv58dx12rYjSgLVXstgJVCn5LU3oVfLTFkko7f01sQIKMSaiNhZjDlbmsYoWYFdgSj7QwjPOW/6tk0pkiR+a8NWiPng8FtkiFq9Co7HYG01YCNQ/C9iLO562GxAFIM0wX+Ows4kxCYcG6+7Wn4XVWAd0///94rKxII=
Received: from PH8PR02CA0018.namprd02.prod.outlook.com (2603:10b6:510:2d0::8)
 by DS4PPF66324196D.namprd10.prod.outlook.com (2603:10b6:f:fc00::d22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 07:21:02 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:510:2d0:cafe::a8) by PH8PR02CA0018.outlook.office365.com
 (2603:10b6:510:2d0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 07:21:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 07:21:02 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 01:20:39 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 01:20:39 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 01:20:39 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BM7KX3O2605728;
	Tue, 22 Dec 2026 01:20:34 -0600
Message-ID: <666c4c6e-51b9-457c-9a9b-3c36490fb0d6@ti.com>
Date: Tue, 22 Dec 2026 12:50:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 11/19] spi: cadence-quadspi: enable PHY for direct
 reads
To: Mark Brown <broonie@kernel.org>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <linux-spi@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-mtd@lists.infradead.org>, <praneeth@ti.com>,
        <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
References: <20261105105832.2134313-1-s-k6@ti.com>
 <20261105105832.2134313-12-s-k6@ti.com>
 <179476934046.140154.3805598097732218794.b4-review@b4>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <179476934046.140154.3805598097732218794.b4-review@b4>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|DS4PPF66324196D:EE_
X-MS-Office365-Filtering-Correlation-Id: 08b63c5c-da7d-4111-66c3-08df5ffc226d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|7416014|261021121427099003|261021123027099003|261009223027099003|10067099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|56012099006|4143699003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Si9/vAwpkR3vtgK9HntL4Q0Gr3TwBk8vmkvJ4ie4JxC2dR/npaP1+WrKeQj6klcejcsdeAbIG+LwEG6IfG1s8JiVolGTardeXFBfpa44QW0WayDp7OFeVw0d49wABKQBSYcIrk9Tk1SCtwTNt4QJ70PLHTTz4x0b1fV4DQ7ySSvuUVcReoKt7beMEYhRIzn2tI/E+HHP/rpzeZXzdLHWYfHkOaH58WbTxoPsqtBv/70PP4eDjqb+aylIv/KopO7TTHaSkN1rgf5QYPtvApIXERs3PzCbWwSeQTMhoc9C4I6WymygBpWdVUJAFbq0OnhC5CMBwnb3zkgFfwjPTM6nyGaVx5kL8Ug0zdA+tdhZnMsrMpABucO38JaNImBepoLjenqOA+KAsxh94q2jWeGp6fqgmATybDxpaI/r8Dn8zV+3q7ZyXtW40G/DfEwi/tJF5R3v9nK20Z9c9+fXMZxRupDTN0sWfGJecyGuP3308sJTARFcTT2ULzL81gd2xKNwMGeK9DAnkHV4eR5gI6LXPvSesxAiTNKUOOLd7ilKfjj7ImHCvT8jqJoXmE5pLCQZAHKSxR1us1BoAq2cmMwQxim8UD292FuZvzEpRHIzLLrlxldTgMP+55DhvAyhAthvK5+OAvpYPxxtgrs28w++h60ac9ttS0qOg4/gvexXaFyfXmHbCrkt1+i+mdZBA8AFVG2sUyo99CsBHRZFcinh5Q==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(7416014)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9Yau+KBKuMyTAwAMOPeeyBx3m3UUHKc+/U5Lk6QHBFbEHuUAH56qdYye57DoMmU14Ix/F76tDhsE8vxU96wieVDfe94L6VZWBbW3DVK11ovBaFcC4xGgWeGDAw7ufisRqFwUAvvqPosATKj4c+GcPVGZXt8le2L7rXbMvO2f3cge/lZQVnYgzaEQsskpWYj1i6pVCEhHt7v3nLwurrP3FJImfAWVSJZPcuObRKdwYwLY2CdMcdiI1L2pUmY9ZNEpugPfnnWHOOkZU0oY5rYGDv8NJOvmf+9UGW/j3hZGKvT/jBfjxxXfK5+3jBP+9AM2shbSqjZAHr/kpioZvPS9ueGYUfwnTX3yvSQfsoGC4waFVkP/88RHUkZcuFhxW2/JX7Nxzk/VVx/qeJOJhYrDRhexpRqBU+RC5Mhy2bhbRV1bpgOhkYnwDK6/z0WiE+Z9
X-Exchange-RoutingPolicyChecked: UljTstS+y3iCGaEwEmEvXmDuktyHTfOxHga8qqaoPhi123eKJHJ8fs8/Zm8qz99exL2sJWz63lXH9RqzcqrT+ssdI2WHR4gak9YNSJ6LWnWsvMZgtnYVtZzZtwP147LSSJPoFtJFP+gyiaOLb3UwpZqXZ/WDTHJDtFJRePSp1n7ea//QekIciMEwaE+5LXtkvQ1Eq+3VEPaGgUahsvbqPfGdaHxwfjxAuOE5LVYN8ExlC5KTXUN1rGHVxVKAv7zwKZetmXOPiaBvHPKgaBcmDOGMvwpfzWkrIRgkaLJxIquXmZLYgED6kEIU0JeCPnKQ33UtOXO+fwP4aI95JiVaag==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:21:02.2662
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08b63c5c-da7d-4111-66c3-08df5ffc226d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF66324196D
X-Authority-Analysis: v=2.4 cv=eaeo7LEH c=1 sm=1 tr=0 ts=6b2a24e4 cx=c_pps
 a=DSCxmJijwPVh9NBC5YRuGw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=LyFERsWbMMPSCba2vcsA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4l4udtqjerDp
 H1f4JYKZY1fP6pfOpAJTt+xalOdY8qRErkmSNSThkuisbU95bd2bM6M4aWXSySnKwAxojisrlX0
 YaKJZI5idEqJ2KOFJEzx4pX1JtgGAQ8ML9GHaRoc2sQeli3baK1hA3mBT9/2ql6CbdIbAZ5l2iz
 2e2DipV2iHv7C3uh+aDzlAlhpFzHOwbz2BhI1HuV34DCFFZjh9ofJuQIg3Iorqq36LQYI7sHMEK
 ZMP/JhsTvWxjx6pYtB+1avAfqWY3UwteKlI7H6MjqNz9Psihj3lrwxgZqN03nukewwOX8WhvBaF
 ZvltDI9Wq9kT0oje2XqLnhuPlN1KQSJSDF//D5tqt2MLLNguY+UvLFLJR0P+aTVjJ6Mf73Zllqv
 15gLR9THjqBxpI9X16B+w/9jhx30K3UGb7SzQPxwHWIJLQ+MVXkPzeJtXhFdAAv5mRKLRKTR8bu
 WhzTINYQRIuIerLRHJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXyBbRBbzI51yX
 7xjNCA438jvAUQ25dO0UgI8IECMIUo21lCxeQjWLWdZpx3nF4O4TgJU2XGex4tWrtxbk5DOV2wB
 BUNCVvQUWTTc64jB1WZD6UBoMmPZrFg=
X-Proofpoint-GUID: kgEVy_088PVy5yGbfrQcgtXHZn2kz8NI
X-Proofpoint-ORIG-GUID: kgEVy_088PVy5yGbfrQcgtXHZn2kz8NI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 bulkscore=0 clxscore=1015
 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_232122_828388_DEDE420E 
X-CRM114-Status: GOOD (  21.32  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16/11/26 00:32, Mark Brown wrote:
>> Add cqspi_tune_phy_read() to toggle PHY mode around a direct-mode DMA
>> read. On enable: reprogram the DLL from the per-CS calibration result
>> when the hardware values differ (handles alternating PHY reads across
>> chip selects with different calibration), configure read-capture for
>> the tuned delay, assert PHY_EN and PHY_PIPELINE in CONFIG, and reduce
>> the dummy cycle count by one since the PHY data-capture pipeline
>> absorbs that latency. The controller is confirmed idle before CONFIG
>> or RD_INSTR is touched in either direction -- including on disable,
>> since the preceding read may still be draining.
> 
>> +static int cqspi_tune_phy_read(struct cqspi_flash_pdata *f_pdata, bool enable)
>> +{
> 
>> +	ret = cqspi_phy_reprogram_dll(f_pdata);
> 
> If we fail here should we just give up on using tuned mode?

Yes, a resync failure only fails that one read; use_tuned_phy stays set,
so every later PHY op retries the resync and can fail the same way.

The fix is to clear use_tuned_phy for that chip select when the resync
fails outside calibration, and serve the read untuned through
cqspi_direct_read_fallback(). Later ops then drop to the base rate via
cqspi_mem_process(). Failures inside calibration only fail that tuning
point and are left alone. The same for writes: if PHY is dropped before
any data is sent, the write is retried untuned at the base rate. This is
already there at runtime resume, so all three paths will behave alike.

Will be in v12.

> 
>> +	cqspi_readdata_capture(cqspi, !f_pdata->use_dqs, f_pdata->use_dqs,
> 
> Calibration runs the capture with CQSPI_REG_READCAPTURE_EDGE_LSB but
> that's not set for actual transfers - is that not going to be an issue
> for SDR?

You're right, cqspi_tune_phy_read() needs to set the edge bit right
after programming read capture. The disable and failed-enable rollback
must clear it again so that untuned ops don't inherit it. This will be
fixed in v12.

> 
>> +static int cqspi_direct_read_fallback(struct cqspi_flash_pdata *f_pdata,
>> +				      const struct spi_mem_op *op,
>> +				      unsigned long max_speed_hz,
>> +				      u32 post_config_max_speed_hz)
>> +{
>> +	struct cqspi_st *cqspi = f_pdata->cqspi;
>> +	loff_t from = op->addr.val;
>> +	size_t len = op->data.nbytes;
>> +	u_char *buf = op->data.buf.in;
>> +	unsigned long configured_sclk = cqspi->sclk;
>> +	bool reclock = op->max_freq == post_config_max_speed_hz &&
>> +		       configured_sclk != max_speed_hz;
>> +	int ret = 0;
>> +
>> +	/* Drop to the safe rate for this untuned transfer; PHY isn't used. */
>> +	if (reclock)
>> +		cqspi_configure(f_pdata, max_speed_hz);
> 
> Does this DTRT when we get here from cqspi_phy_check_pattern()?

No. The pattern read goes through the same exec_op path as any other
read. If it can't take the PHY path, it lands in the fallback and is
read at the base rate, so the sweep would be measuring something
other than the post-config rate.

Two things are needed. First, execute_tuning() should check up front
that the pattern read can use the PHY path, and return -EOPNOTSUPP
if not. Second, as a backstop, a calibration read that still reaches the
fallback should warn once and fail with -EINVAL instead of reclocking.
I'll add both in v12.

> 

Thanks,
Santhosh.


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
