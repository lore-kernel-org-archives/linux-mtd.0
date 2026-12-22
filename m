Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48161606A337
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 20:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Uzznk5f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=NGZsh9dv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=fAwYlV+s;
	dkim=neutral header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CsXT05+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilo0HuGYNduDOtrzp1LEQnaw6SG7hSxdC8sDXTZcFhg=; b=3Uzznk5fFlRoU2EG2hBcRYJF/r
	BsMQbYVOa0AhZcfeePqiSyGORDvqxJU/cNGfxUD8NvKJVuFhU+ngnPSo0nKY9RH6HLTfe4pa9F0PB
	OsoR28WJITJ9y9uyVFmZQtLdjnFXoYKvYHENdT+Mq2idX5+ZIs5OrEt/d9l/W/19J9dbOqhYiZA/e
	Sgwsf2cn34rIRuv+HkazxUb2AXGeP7tTGTyGXveLzZKdIN9hVv83G5voq5YUjHXmxUaeUDCfVXX/9
	HagOVetGD5l9mMfceHSZv0/HuTr/Lb6hihVM4LLnYtIdGrVHnTaJ1XGF+xto77Hu3R76jiR7ySxZb
	tsywuAwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Z0-0000000BUzV-3RIk;
	Tue, 22 Dec 2026 20:34:26 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Yy-0000000BUxp-41Ui
	for linux-mtd@bombadil.infradead.org;
	Tue, 22 Dec 2026 20:34:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=uCa6Prz5LFkhZ0dqupATChsQ599PzZiu0ynIk36512Y=; b=NGZsh9dvMLgSBKD9chiwCUZAFR
	4SAymW0akakOnppckUGno0x0SRHBrlGJQDheYPhlNNxREn0u8b+XLPqZduujy0AXUZV8pLj+KjGDE
	Fesftsvsxg8sqGZgC888AiUVzf5F/QfGNHhj75z/tbbLm7uIdcDjSlrFYYChMwTBNedMTtcOz5t1a
	hpyLzyJJXMGvFUAwjKHrlkYQCEHSL0ZblHVffCgF+SbD4vD5SP0baFpWyD9aXXTcmLrYXIksoL7Gb
	cw8gOaGWiB/oMphUlGeI2kZlzb8yj3mBwAd025pSGaLNsF6A2bROqaisarQ40Nvkw2ob50N8zOEo2
	hGibelxg==;
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Yq-00000005eOT-0qoA
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 20:34:23 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMJjvdu2354323;
	Tue, 22 Dec 2026 14:34:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=uCa6Prz5LFkhZ0dqupATChsQ599PzZiu0ynIk3651
	2Y=; b=fAwYlV+sndrxU94o/d2Vs3v97c12Muzzpsqiqnea9J7Q0pMd9iZEmhGPO
	08vBpnWSlSqqs23XKKborPwPriltQjk976MVNWKr09NnIrfo/1i61mHQbxKKvw6X
	iWjhGhKj1iNoRzGwAhQP6tfRQ8QMWt9D2VOTarMEyFCHyGUOIdqajOTzJDzTS691
	hcMJ8l+v5mAORPoUZiE/S42+rd5cgpO6Vy9EoHNXm3XyXnAH8SVYkPsA/9KDaV1M
	wkGg89UqfbAo5QNRP3GABG9h6mJGLkFCg9T+LlV0lXkhZtyBnU3us6mVaShqxyIz
	CHOcVOcNNxWLxOxXlyHoQo+UgZYoA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012021.outbound.protection.outlook.com [52.101.48.21])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jq4wd8q1t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:33:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BKKIQQdTVtY0FNftBr839/yfYxH1+uFdgB9GpgrdJQUJXgpHoLfywx3lhioEZftlsuGtKFWzeXTtPXaEDdP0QRxUJPzDn+NsNZDRdBJMo0EBrcsmVTt/BynLR0j//pdSC5RSdd00IX390Q5hmwxtVCMqa7jizXQ1bS18n93iC2ut04rlsLQONf1ubghURXKg0Rfgz2dmcgNCXwyxhnAIP5eVENF+TIm60OypT77hisDyO4yGBVgHN4unfa2LZ/AM4JQ+KwDfacgVS73Anhy/yP49sYGVQuiReNhyhw4srsXwu56uyMaDiHb9TJvRiVpp6kDu1fgrO5fiJrddyx8Fbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uCa6Prz5LFkhZ0dqupATChsQ599PzZiu0ynIk36512Y=;
 b=UAu1FKsmvMXPYFP0RrN2jnZsWC78iLWaxnlHCDA9H7dA3MwG4oXIp2PwCkedCNsdKrKhrmG1UbXFPPjwClD2s5UAfMP+CipQr+bGPZU100+juPqVKL1aQ9aEJQVRQaHKmJe0CJEDbfDyVNlf4c+Z3QXUBBQs3vahelxNNWAnkwDd2eMKG0L7e67laPp4aH+vxFPPdwF9JBtxLOinhV4LuzGc7xLCFDYsK1a7MWR8xOuTexNZIkODesNXpnw+8Pn47yaYU8QAQCHU8hPcVQHVhwI/z4knyTAgsDBmb8C/TF+EKoXx+/2My0o53TxTLagTsen3zQ8eaY8pdMM/VelqAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uCa6Prz5LFkhZ0dqupATChsQ599PzZiu0ynIk36512Y=;
 b=CsXT05+GYQ7xkaCO4qPMlVVsVMWLmEx1OfgN5V//8TxZ2Tr29DgQugoDI/ZUDOjw6o3MiCXLol+UNnoWpVG/Kpc2lfJVsVo0lny5mK0u3ICYM2GUFTIIvWIfTNWYRtJEVotTlwR5qWt5PQpyB2Jm8eUIYpSyYqm6tZKKFFMTVjw=
Received: from DM6PR07CA0150.namprd07.prod.outlook.com (2603:10b6:5:74::38) by
 SAAPR10MB240674.namprd10.prod.outlook.com (2603:10b6:802:302::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:33:55 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:5:74:cafe::29) by DM6PR07CA0150.outlook.office365.com
 (2603:10b6:5:74::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 20:33:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 20:33:55 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:34 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 14:33:34 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 14:33:34 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMKVXAQ3774297;
	Tue, 22 Dec 2026 14:33:28 -0600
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
Subject: [PATCH v12 18/19] mtd: spi-nor: run controller optimization before dirmap creation
Date: Wed, 23 Dec 2026 02:01:25 +0530
Message-ID: <20261222203126.648930-19-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222203126.648930-1-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|SAAPR10MB240674:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e490beb-7be8-4e75-a47f-08df606ae5ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|261021121427099003|261009223027099003|10067099003|3023799007|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|56012099006|6133799003|921020|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: owdZxnVA8rocApxzKiTQACc3k2gtrwzuKwwsXaGSGv4/aOjMzhuZIpeS3k3byXqIaFmVWF+cCm707R2gGvmz4zkCzRsvCTiUskIFewRs5brup2pH9LcciG/F+PKHYxqR5DR2FZbKAHXjnRP9oRqjilua+7+XhPcoRXEQZvyudOu+k1TZLLNQtghZt7rOfZB+Kq1B/jEXlnahhgdNFPe+ZU0aa2Q5DWEyC1MS/1EUtCvL2FUiAf+lptwRQt4n78KoYr0hOupsRm1UHZpyzn4BLlCeawERgrWnezcGzRZ2hbBkvPX4zO+Zw1SZpjNI9JYKlvWLJ0T2GQGoNAPnPfvK3wGeqDHz7nXW+OfjOMFro3xZCQK+GjaAsQDf1KqHwFN5Nn77pSrrMQD7sG4MjfS4+LDTtEer4uYSo/oymMvmtLWwoIV7B3Ue0if0KnqfayrigcJMpIVHWeTMApXuTUgNCyo5G/hNJUUsrTommfpKXrx1t6LSSHxDIa90RgIvr02O3jCNnjY+OrA3i7mLc0L3mNIP0jrXbKxiRLU/PDkLAiz5SPF8kvcZYRssVdI64hHlP5ZoY9Ywm+mAJ6SqpOpDEzJgwTF2CA73clhgGd7qmrspjn/7GmfL6WcjLBEu3HGpmIEPXxW3jDqc4/kWzNgCxLNVnSI3P4zwBG561CxLSWsSDjJkZGOXc0TdkRqsEvPpnRzsKsrK91d9sYlMuUhXDaZVaVa9tf5cUG6bVq3VjMw1Jk3jVSWTPkgXnlCCJHhO
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(261021121427099003)(261009223027099003)(10067099003)(3023799007)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(56012099006)(6133799003)(921020)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Jih8HLO8Tbntxw4KpJQQ54KRSzLL+GlyuIZyYnSChSFbIAoGTrJVuG2B59aNVVJCsoN1dYWjF3hMCOMuW4NEkhqANiBI0VU/elygkswW5EGYY/hMIWJicjk72cBmuLlhKyvPzuPe+dyjNiintOvyrzOtmqLdsJEpZP57fdHG5eg/YNzl7esX8ddjTlOZ4K4kSYN6L8uqlZ2s4YBjP+3x16xOBpLuJ8tP8UQZDRkmgDOGhIg8Lp+b+jmUBc1PcPOyaHW4dyFdOlVOyCpvIpvX7cCfDFFxQTeqfquEpQGi4cnrslJKPpDp3yROVzLT5EhtryJBKELWcaWKpm4uxTsYy2/HdgvF8wdZExmOCHIOkgNqtWH39fmXEW1J1r9EUqCv4qgKWeJRYhhXETtGCLgtyRiBgrBIqri9AyBdwO0otyCl86i62vdWvWomjhHCJ5Pd
X-Exchange-RoutingPolicyChecked: hTKvqFPAgsJkhLY9dVbyKcN98CHznqZNdWdxRVWSFDcLCkuHKUaNRtkHDXNgmVerktcR2d6bCnBadXZ6w0XUatU/VjdEwDho3bp72BqUwXr2RgZ4esuwdG0ArZaeyHFFy+vGqL1gFmL69xJAAN4rB1a1WKkrgFLt9uJFSMDjOtBP8SjcVuC+xn+b19aHLnGmAyChnaSfY+P2D4UYAbChkPlUQGB6Y17x0CL72QOqOrhGuu6lv+/U64AFOxNK/qrWABX3HRxAmpKFlEHnTqjMU5u9S1nZVb8kM8urnwSLGDeIQQGHVhN4SDL41n5UVK5s5zZNxIVIRqMAMRFyMXqtwg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:33:55.0632
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e490beb-7be8-4e75-a47f-08df606ae5ff
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR10MB240674
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX2Nib6qWVA8LI
 zcIeJ9hEJRqeW/unRyvAWI9YTHhpUeDwxYd8of6BmC/1kHpdrOV/rel9MM9Y3Mib9a8Z2Ry+/nA
 M65BvHPYlQH0tcsfkxNeA9CSjmy0n4nB3R9LVi/nN6YsxIPoORU4UxGXI4LI5zAMpgftrES/VcG
 /4LUORu7NqVJ/fq/nDCGh1hvdDCg4BAdB1BNmgzrgtIlGnknZZezo2qPF7zQqhO1/bUq4LxDnMN
 mfGeNj8cx/XMHBFXcF6Ki212oGJ/xCbRxlQF6Q5GDQnW2mFbiVRHNPYMKWLLm/hnb/WWsxWpVPb
 kz6TfKim+V89nMYPhEjYbJa3mGqCE0jZqOs/S6Ib9DgXi7Mtz+7DohbB1sLPxaSTluB4IMgN5D6
 ZMT/+hfAk5qNMKMmE9ixUUptAoKy072POCZy0q5HTy5ikPCg6lszX3ktnaTOfkJ2Xm9qT38Wnq4
 ey3s/uGIrBZ049i0tsA==
X-Proofpoint-ORIG-GUID: NgGUi-GtwGMIWpIN_g8mWzvK2XO4t9Z-
X-Proofpoint-GUID: NgGUi-GtwGMIWpIN_g8mWzvK2XO4t9Z-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NSBTYWx0ZWRfX/CxWxZSUeHpp
 n6JopBsFHxvTQsNhauSGIJkb2zvEqsw4x0tjnF6mrvJTNDYBJkb9jv5WWmstXyMaT/5Ll1o/4Yy
 +uuVAgpJxBwj/odeIBonmjgCosvOay0=
X-Authority-Analysis: v=2.4 cv=E9FYNqdl c=1 sm=1 tr=0 ts=6b2adeb8 cx=c_pps
 a=+6ZDvk2G9QUnVG1E9ywKdQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=3Zgdyr-LJFxGGd3ZCiwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 adultscore=0 malwarescore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_203416_959070_D76A3D73 
X-CRM114-Status: GOOD (  14.35  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Run controller optimization in spi_nor_probe() before creating dirmaps
so the validated frequency is available at dirmap construction time.

Store the configured read op template in nor->max_read_op and pass it
to spi_mem_execute_tuning(). On success the controller sets
max_read_op.max_freq to the calibrated rate.

spi_nor_spimem_get_read_op() propagates nor->max_read_op.max_freq into
an op only when that op is still the one that was tuned: same opcode,
cmd/addr/data buswidth, addr.nbytes, dummy count and DTR-ness. Callers
such as spi_nor_otp_read_secr() temporarily swap in a different
read_opcode/read_proto/read_dummy to read a security register; without
this check, the calibrated frequency would be applied to that unrelated,
uncalibrated op and could corrupt the read. Ops matching the tuned op
-- the dirmap template and regular reads -- still get the validated
frequency automatically.

Optimization failure is non-fatal; the device operates at the
conservative base rate.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/mtd/spi-nor/core.c  | 29 +++++++++++++++++++++++++++++
 include/linux/mtd/spi-nor.h |  4 ++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 401cc3af07b6..1ef1a6137f0a 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -216,6 +216,24 @@ static struct spi_mem_op spi_nor_spimem_get_read_op(struct spi_nor *nor)
 	if (spi_nor_protocol_is_dtr(nor->read_proto))
 		op.dummy.nbytes *= 2;
 
+	/*
+	 * Propagate the validated frequency only if this op is still the one
+	 * that was actually tuned. Callers such as spi_nor_otp_read_secr()
+	 * temporarily swap in a different read_opcode/read_proto/read_dummy;
+	 * applying the calibrated frequency to that op would run it too fast
+	 * for its own (uncalibrated) timing.
+	 */
+	if (op.cmd.opcode == nor->max_read_op.cmd.opcode &&
+	    op.cmd.buswidth == nor->max_read_op.cmd.buswidth &&
+	    op.cmd.dtr == nor->max_read_op.cmd.dtr &&
+	    op.addr.nbytes == nor->max_read_op.addr.nbytes &&
+	    op.addr.buswidth == nor->max_read_op.addr.buswidth &&
+	    op.addr.dtr == nor->max_read_op.addr.dtr &&
+	    op.dummy.nbytes == nor->max_read_op.dummy.nbytes &&
+	    op.data.buswidth == nor->max_read_op.data.buswidth &&
+	    op.data.dtr == nor->max_read_op.data.dtr)
+		op.max_freq = nor->max_read_op.max_freq;
+
 	return op;
 }
 
@@ -3692,6 +3710,17 @@ static int spi_nor_probe(struct spi_mem *spimem)
 			return -ENOMEM;
 	}
 
+	/*
+	 * Populate the persistent template and run PHY tuning before dirmap
+	 * creation so the validated frequency feeds into the dirmap op.
+	 * Tuning failure is non-fatal; the device operates at base speed.
+	 */
+	nor->max_read_op = spi_nor_spimem_get_read_op(nor);
+
+	ret = spi_mem_execute_tuning(spimem, &nor->max_read_op, NULL);
+	if (ret && ret != -EOPNOTSUPP)
+		dev_dbg(dev, "Controller optimization failed: %d\n", ret);
+
 	ret = spi_nor_create_read_dirmap(nor);
 	if (ret)
 		return ret;
diff --git a/include/linux/mtd/spi-nor.h b/include/linux/mtd/spi-nor.h
index b3e3c6b10186..1f8aff53a2a8 100644
--- a/include/linux/mtd/spi-nor.h
+++ b/include/linux/mtd/spi-nor.h
@@ -374,6 +374,8 @@ struct spi_nor_flash_parameter;
  *                      settings that can be overwritten by the spi_nor_fixups
  *                      hooks, or dynamically when parsing the SFDP tables.
  * @dirmap:		pointers to struct spi_mem_dirmap_desc for reads/writes.
+ * @max_read_op:	persistent read op template updated by execute_tuning
+ *			with the validated operating speed.
  * @priv:		pointer to the private data
  */
 struct spi_nor {
@@ -416,6 +418,8 @@ struct spi_nor {
 		struct spi_mem_dirmap_desc *wdesc;
 	} dirmap;
 
+	struct spi_mem_op max_read_op;
+
 	void *priv;
 };
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
