Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91006606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 19:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jys8lgTb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=SS8vZLOi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PjI4avhT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=93S79E+o4iUHFY+PnIuIke7l0VO8FL4PsIEZSx0bt1g=; b=jys8lgTbQxYStt0ghpNhc3sPz/
	m/iznI6MSR9ReHpX2j3oCKze9GVSYlNJYwakRaDosgaFjEuR2AAdavcFZB3eYi9YQpPz0hS55OOCz
	IhVAIXFphaUsr3SqKMP0mw43nIgl5/H+D38TopoVjxySyl80rYXjFHMM7eWlYTwGX0RRqYNd+/AwW
	LDX1dFlDlNZYt9JlT3AZTopz/Etr/PGkgnLMCeaV4xioJKoVjS4ORysDncb49yx4imWsuQeFoS6JS
	Qk1UHRkpsTVim0kpdvxSC9W+SHGx5l6Jx0JBdetwPWjXnqZ2hBcO/wPrK0XoYPOG4XhqauAThexyT
	YQRbDOmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizMQ-00000006ICQ-3oXr;
	Wed, 30 Dec 2026 19:29:22 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizMO-00000006IBo-2Tbo
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 19:29:21 +0000
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGJ6ck4046245;
	Wed, 30 Dec 2026 13:29:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=8qQnQ0Sauco7wFAKOTboucWlycIseiC98YzmeSOI4
	dg=; b=SS8vZLOitlNcjk8aE7a2PGBXmHZm9917cFfSmLLBXJwBJyGbyMh2LNlCF
	XxZDd+53xD34tdRbqtPf/ePjuuG3QQ2/HnFcdlrxm+M8y9HGeoCzmqLxbSBYjog8
	PKqp96bkOPkFTzhGXbVdAqlm3nIwvkpXzIcxxB2SYRs9HsNlvrZD8qI1C+3+cs4k
	P5funM75gp3BA7UjRWh32u2SwyXhCYJYe8Vx/6mxY7vfJ8pQtIlAY1BtfX2qutPM
	a5q+Z3bCgVcw+o2AcUtulxHfPECQT5zNL08p14pfSbHmPPKSg/ID25zGCA8USvbT
	EYalZNzhkO0mbJ8WCCG55yXLWHfEw==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011008.outbound.protection.outlook.com [52.101.62.8])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvy4xjanb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 13:29:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jBHtv/ynLUzGKQmcpCFG+nZ8FK3b0ClyiEwB5L/SqNyNg+Uw6QwAMiOMhIrf+yu49KOj3H1tOtFVY/XUdy881JRPkvTQPd8fmNp1db9IYl6JlkUp1K9pbFDhsTR+hj5APi4IiAP5D8EQ5e0vakeLS1OV8MmumUIec/frUGy43J/OQBnfSdis+fEbcptMo8n6/xXYeVl5r3nzvvO8mjA/usFeAcrBxvro4AkGspU0qrwRNWkKIBaAxkDeorT85ibdCwyfWcETRTp9nca2s83XAaCBrLqZHDo2xhb1NKNoaPhfrRpvjlhGAL8U6kjbYZrA8XXZM42+08XnaAoW+nhcLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8qQnQ0Sauco7wFAKOTboucWlycIseiC98YzmeSOI4dg=;
 b=t12RYQh0MWX6GTsBY6/1ItFMw0bwH+137e+emoBhvSxzMZ8XfMtZsA2zdp9jAnroDR+1qlsN/LVH2oSyNaaw829U2pssfqgrqxAcZpASke5K8ACEmrgiWEd9J9860Px2zA9Z3Ap4vQTFtMh+Y2eGLXWRv6HpgDTQvD0Zj08iAIF7Tb1ugoUU2GoBVyQWlZlqrSu6BXlJxn4mYwtMSk62fEAjYhHsnFwTYzqBNZN5DtGPpThj79QpIoj2BvBf46rQpdieln5zxZYU/dTiF5iZd0r6i9wiSlrLxEYOoxVevRoftDcFJXhCNwpCtU13OnYhm+Vf292LPpUMRt2MQ5+66w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8qQnQ0Sauco7wFAKOTboucWlycIseiC98YzmeSOI4dg=;
 b=PjI4avhTLlfjDyM5TobRK3qgMHONRl1im/5PJ0dSEVxA2W8qy2nprn3Uqxi6St0YbFRE7mWD2NQENI+XuMvLrpCpYqKW2E398bcUCiybBkl570P0+lCY/jVsQ/ufVhmNzQFTz9PMyKJ9BD/Hc6BL50179oLJDLXjS8RL17cmUtM=
Received: from SJ0PR03CA0337.namprd03.prod.outlook.com (2603:10b6:a03:39c::12)
 by DS4PR10MB997647.namprd10.prod.outlook.com (2603:10b6:8:31f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:27:57 +0000
Received: from MW2PEPF00014678.namprd04.prod.outlook.com
 (2603:10b6:a03:39c:cafe::28) by SJ0PR03CA0337.outlook.office365.com
 (2603:10b6:a03:39c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 19:27:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 MW2PEPF00014678.mail.protection.outlook.com (10.167.249.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:27:56 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:27:37 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:27:36 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 13:27:36 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUJRUNW3199137;
	Wed, 30 Dec 2026 13:27:31 -0600
Message-ID: <4ae48ff1-6386-4934-b727-24b0329795d0@ti.com>
Date: Thu, 31 Dec 2026 00:57:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 16/19] mtd: spinand: negotiate optimal controller
 operating point before dirmap creation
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
 <20261222203126.648930-17-s-k6@ti.com> <sashiko-outbox-284979@kernel.org>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <sashiko-outbox-284979@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014678:EE_|DS4PR10MB997647:EE_
X-MS-Office365-Filtering-Correlation-Id: 760806f2-3333-4f38-f63d-08df66ab01ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|261223233116899003|7416014|82310400026|23010399003|1800799024|22082099003|18002099003|921020|10067099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: vu/j5qk91HWrdtuWrjeG9tFSo3lTl+nguIo1UD1HrdbIn8flarEz8yUACPYSAsgnvlvgFJFx+K5HUjUJilNjAmdOhy+hU1arsqqeYPmBFjewnC7D5fe2ZP4XROnCFRpJfB1nA7gjvR2J1ZLmwAJGIpaoFL7zxRDO9UFHjwnZxEbhVQtPub/IHZYmIDB+U6oAEKJYO5l/wCqlU73LgCv1FGpWxAl/Tj5HynwuJS7jEqTrYKp2XWskcvO3J8RllzWc+AOCn15OEOnOcALLFI3e4eW9f2st9s2DKuZrtOAkRdPITaFYPjOFS2oVlUVzaB3+QIpq6VsVtKVB0Fwek0Ae1eU3jpFKewwG4URQKejCIc2H9dcaGy7S94cdKHQJVJwGTLtx0+0a5li2pR+3rqSZ3dvKvqfRlMEFfP7g2ZCmI+aZzHb7SUuuEXmbD3X0a09xK674pjmDS+L36uNJRXN0lQz8QK9NHLX8GUvPfeVoSB6GtpOt3UAc1M04X9WDGFpyF7no9xOdG0fRBvaKnYwIxzjYZsSQJFf6EUYJ2ZxWwetvrgx/jnw2+WPsrN1KePMCLLhK8XqP5U6914mG7Cz2iwNhk1tpHy2vKu5NnQauZMSbtadbXIR2yyeVhjrukrYijrk0kuZwQQAwaDVcIiaxrvPDK67gCpc5cMFER0J48g5O/fVagaz0Kd4RgwQQq+ITr4YGYbYEJRwp3eunGWf9DouHXkELtYjOrXSA9elxZu93rXYWGmBb4cKTzl0Hxef2
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(261223233116899003)(7416014)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(921020)(10067099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qWSOv2OQ3+Sb9bdHVfXmVwClqX/1k48JrD69NH6lx/0c5kpRp5qhxji5d4jzETSf+nxKLL6B4FGLQLQLMFnucBLpbeCb2Z8sSOrUlqG8k0U49n7mHIIJe3BBAvB++zefLlZcBbOCG4mgI/YP8KZb8EbIEPZCgiRsJq5b81hZ4w9cRvaPgB3lt9JZPD9seHlbCE3l0wssanqpMcMdngmhiAwjcruIpgy+GV/xMGlkvXIa8y+G+wknF0AnfRpzFBt/8LEeLGlSpsLc4coQYA9htN0RjfcBW7CB7ZfncxOvQeX/Wv1TLu/de43KT2R0b/X1PBY9niDMyEpRmzqJnsRo6LMx5juVlOWqVrqLqDGv7mYSp1pXVL6NPptU0J0Q/TI79+kEcqiGCx2taHBXP5ix/wP1rxTmzQBghvou+OkPqIByYnRX4+3dKvG2Fz/lrAeO
X-Exchange-RoutingPolicyChecked: g6WFj2PwuIKIDUlTA8yOaY1ZguRDTB8DKLqQ067DfPg7AWMFk74TuEGXy6PBgQobNC1DWxXk56nN6YepIGIAel5lUxPjSVMpcONDT3ZNMXHUjfqrHgDMuCAjLY89EhdmCBQknJ7+P6xKXVzCe4g3a6OE0us/H6shJIP/Ytdi3cb9K/2qe25/cM73iMsii2JoF5CI4X6oHDBYhVA0PuFsYTux5vmuxnV48RHNdehbgjrZMjFAIUUwF9GYugGAUPTYehgXk5THcSImi1PdQ5ywuzxD5tZ8OySRlUuUbwsVN1Snh6lh/gSIXiKvNvKbmEZdMhflZqDxf1IUu76N4j2Z8A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:27:56.6130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 760806f2-3333-4f38-f63d-08df66ab01ea
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW2PEPF00014678.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR10MB997647
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX+Qd0mroYiiiu
 GOfX62U7+IXajsVAcIViJJd0sXlM5ilUYUBgrNmd6ajOShoNvMCGPMNCK5rNz8Q3h6V8caIDs5d
 OSSUZOWou6DGJCKWWoe0RSuqKQj8apxN+FDiJ3ltECYlbD95LZYiZeLg6HEXjZXLT5xQ6ztDEaH
 0TEmxDjS376VloMzGCZreQslousVaEqPYLq7TA/klYruvIpt3hyOZjrNX2uCdohVVD4ZgN/7aC9
 /57ctZKQpM7iodzIJXVCyhuDdOz+Zy3aNqN2LPextKzYeK0/kflNAbVXfKhPY7fxdQL9SyHdJKx
 dvT8a8RIUOyHD5x0iZP1ZiBeVtQOP17ju1d6sd3eovbn5yzAodsqOW7J3o0BLB1qx9mbGkUL0vH
 pRgz/otIbC/U4D3T17IzvESq0xy0GFTqM7W5In6xz3S84G8iWOekVwUEFgYHB9nrHhzrHhyMJN6
 oKm0tUWggYVB/km+2Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfXzA1kh1gLl1cV
 qVUK7EAT6YauNBkt4oYPcHNLqYX1mFaPVwlEIPOX9+SZt8thr3s8R0EtyTa6z0/F8/LKb+nlkGZ
 z2poxH1cgmIn2/Gkdc3On+RMP3qRLFo=
X-Proofpoint-ORIG-GUID: vP_hfD-55OYJTSvUcQPzemBwChc7qGkX
X-Authority-Analysis: v=2.4 cv=Y81tIReN c=1 sm=1 tr=0 ts=6b355b84 cx=c_pps
 a=fYaSdR3m0whpxnlOBVIaHQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=2verlnqNDkQjjw3rlGsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: vP_hfD-55OYJTSvUcQPzemBwChc7qGkX
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 impostorscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112920_759972_887AAFB9 
X-CRM114-Status: GOOD (  21.43  )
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



On 23/12/26 02:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] mtd: spinand: ranked tuning fallback can demote to slower bus
>    mode
> - [Medium] mtd: spinand: cont_read_possible stays false after tuning
>    switches op
> - [Medium] mtd: spinand: 1S-1S-1S fallback sets W35N0xJW SINGLE_SDR with
>    octal writes
> - [Medium] mtd: spinand: missing write enable before
>    spi_mem_execute_tuning()
> - [Low] mtd: spinand: write_cache tuned freq applied to mismatched
>    update_cache
> --
> 
> commit 126f8c457a26a50219cc71d387c22a08b8932a57
> Author: Santhosh Kumar K <s-k6@ti.com>
> 
> mtd: spinand: negotiate optimal controller operating point before dirmap creation
> 
> This commit adds spinand_optimize_controller() to tune SPI NAND read and
> write op frequencies before dirmap creation, falling back through ranked
> variants and from ODTR to SSDR when a per-op skip occurs.
> 
>> diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
>> index ebd34903f7f88..ec40b656564b0 100644
>> --- a/drivers/mtd/nand/spi/core.c
>> +++ b/drivers/mtd/nand/spi/core.c
> 
> [ ... ]
> 
>> @@ -1309,6 +1316,8 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
>>   	info.length = nanddev_page_size(nand) + nanddev_per_page_oobsize(nand);
>>   	info.primary_op_tmpl = *spinand->op_templates->update_cache;
>>   	info.primary_op_tmpl.data.ecc = enable_ecc;
>> +	spinand_apply_tuned_freq(&info.primary_op_tmpl,
>> +				 spinand->max_write_op.max_freq);
>>   	desc = devm_spi_mem_dirmap_create(&spinand->spimem->spi->dev,
>>   					  spinand->spimem, &info);
>>   	if (IS_ERR(desc))
> 
> [Severity: Low]
> Can spinand_apply_tuned_freq() apply a tuned frequency validated on
> write_cache to an incompatible update_cache op?
> 
> spinand_optimize_controller() and spinand_try_ranked_variant() pass
> templates->write_cache to spi_mem_execute_tuning(), while
> spinand_create_dirmap() builds wdesc from op_templates->update_cache.  In
> drivers/mtd/nand/spi/winbond.c, write_cache_octal_variants includes
> 1S-1S-8S whereas update_cache_octal_variants does not.
> 
> On a controller supporting 1S-1S-8S without 1S-8S-8S, write_cache is 8-bit
> while update_cache falls back to 1-bit 1S-1S-1S, so the 8-bit tuned rate is
> applied to the 1-bit op without checking buswidth or DTR compatibility.
> Checking that update_cache matches write_cache's buswidth and DTR mode
> before applying the tuned rate would avoid the mismatch.

Not with cadence-quadspi. Here, write_cache and update_cache resolve to
the same width, and the write op is used only to load the pattern, at
the base rate. A shape check can be added if another controller needs one.

> 
> [ ... ]
> 
>> @@ -2080,6 +2168,277 @@ static void spinand_cleanup(struct spinand_device *spinand)
> 
> [ ... ]
> 
>> +static void spinand_pair_cont_read(struct spinand_device *spinand,
>> +				   struct spinand_mem_ops *templates,
>> +				   const struct spi_mem_op *read_op,
>> +				   enum spinand_bus_interface iface)
>> +{
>> +	if (!spinand->all_cont_read_variants)
>> +		return;
>> +
>> +	templates->cont_read_cache =
>> +		spinand_find_cont_read_variant(spinand, read_op, iface);
>> +	if (!templates->cont_read_cache)
>> +		spinand->cont_read_possible = false;
>> +}
> 
> [Severity: Medium]
> Can spinand->cont_read_possible remain permanently false after tuning
> switches to a read_cache variant that supports continuous read?
> 
> spinand_cont_read_init() runs inside spinand_init() before
> spinand_optimize_controller() and only sets cont_read_possible when the
> initial op_templates->cont_read_cache is non-NULL.  On Winbond W25N01JW, if
> the pre-selected 1S-1D-2D or 1S-1D-1D read variant (which has no
> cont_read_cache op) is replaced during tuning by a variant like 1S-2S-2S
> that does have one, spinand_pair_cont_read() sets
> templates->cont_read_cache but never re-enables cont_read_possible.
> 
> As a result, spinand_create_dirmap() skips the secondary continuous-read
> template and all multi-page reads fall back to page-by-page transfers.
> Moving spinand_cont_read_init() after spinand_optimize_controller() would
> evaluate cont_read_possible against the final op templates.

Right. Rather than moving the init, v13 will re-evaluate
cont_read_possible whenever tuning re-pairs cont_read_cache, using the
same rules as spinand_cont_read_init().

> 
> [ ... ]
> 
>> +static int spinand_try_ranked_variant(struct spinand_device *spinand,
>> +				      struct spi_mem *mem,
>> +				      enum spinand_bus_interface iface,
>> +				      u32 *tried_mask)
>> +{
>> +	const struct spinand_op_variants *variants = spinand->all_read_variants;
>> +	struct spinand_mem_ops *templates = iface == ODTR ?
>> +		&spinand->odtr_op_templates : &spinand->ssdr_op_templates;
>> +	const struct spi_mem_op *orig = templates->read_cache;
>> +	const struct spi_mem_op *best;
>> +	int ret = -ENOENT;
>> +
>> +	while ((best = spinand_op_find_best_variant(spinand, variants, iface,
>> +						    *tried_mask, NULL))) {
>> +		*tried_mask |= BIT(best - variants->ops);
>> +
>> +		templates->read_cache = best;
>> +		if (spinand_configure_iface(spinand, iface))
>> +			continue;
>> +
>> +		spinand->max_read_op = *best;
>> +		spinand->max_write_op = *templates->write_cache;
> 
> [Severity: Medium]
> Can switching templates->read_cache to a 1S-1S-1S variant leave Winbond
> W35N0xJW configured in single-lane mode while writes remain octal?
> 
> On W35N0xJW, w35n0xjw_vcr_cfg() sets the flash IO mode VCR solely from
> ssdr_op_templates.read_cache.  If SSDR ranked iteration walks down to the
> 1S-1S-1S entries in read_cache_octal_variants, spinand_configure_iface()
> programs W35N01JW_VCR_IO_MODE_SINGLE_SDR while templates->write_cache and
> templates->update_cache stay octal (1S-8S-8S or 1S-1S-8S).
> 
> That sends octal program load commands to a chip in single-lane mode during
> tuning, and if 1S-1S-1S tuning succeeds, spinand_create_dirmap() builds an
> octal write dirmap for a single-lane chip, corrupting later writes.

No, single SDR mode (VCR 0xFF) is the chip's power-on mode, and the chip
accepts octal program loads in it. Also, with the duration check below
and the in-tree rates, a 1S-1S-1S candidate will not be tried.

> 
>> +		ret = spi_mem_execute_tuning(mem, &spinand->max_read_op,
>> +					     &spinand->max_write_op);
>> +		if (ret == -EOPNOTSUPP)
>> +			break;
>> +		if (ret)
>> +			dev_dbg(&mem->spi->dev, "%s optimization failed: %d\n",
>> +				iface == ODTR ? "ODTR" : "SSDR", ret);
>> +		if (!ret && spinand->max_read_op.max_freq) {
>> +			spinand_pair_cont_read(spinand, templates, best, iface);
>> +			return 0;
>> +		}
>> +	}
> 
> [Severity: Medium]
> Can this fallback accept a tuned variant that is slower than the untuned
> pre-selected variant?
> 
> Neither spinand_try_ranked_variant() nor spinand_optimize_controller()
> compares a tuned candidate's transfer duration at post_config_max_speed_hz
> against the untuned pre-selected op at max_speed_hz.
> 
> For example, on Winbond W35N01JW with max_speed_hz at 50 MHz and
> post_config_max_speed_hz at 80 MHz, a per-op skip on 8D-8D-8D (16
> bits/cycle, 800 Mbps untuned) falls back to tuned 1S-8S-8S (8 bits/cycle,
> 640 Mbps) and permanently clears odtr_op_templates; if wider SDR variants
> fail tuning, the loop can continue down to 1S-1S-1S.

It can. v13 will try a candidate only if it is rated for the post-config
rate and, once tuned, reads a page faster than the pre-selected variant
does untuned. The switch to SSDR will be skipped when no SSDR variant
meets this.

> 
> Comparing each candidate's duration via spi_mem_calc_op_duration() against
> the untuned baseline before tuning or accepting it would avoid silently
> demoting throughput.
> 
> [ ... ]
> 
>> +static void spinand_optimize_controller(struct spinand_device *spinand,
>> +					struct spi_mem *mem)
>> +{
>> +	enum spinand_bus_interface iface = spinand->bus_iface;
>> +	u32 tried_mask;
>> +	int ret;
>> +
>> +	/* Skip entirely when no post-config target is configured. */
>> +	if (!mem->spi->post_config_max_speed_hz)
>> +		return;
>> +
>> +	/* Pass the datasheet ratings in; tuning returns the tuned rate or 0 */
>> +	spinand->max_read_op = *spinand->op_templates->read_cache;
>> +	spinand->max_write_op = *spinand->op_templates->write_cache;
>> +
>> +	ret = spi_mem_execute_tuning(mem, &spinand->max_read_op,
>> +				     &spinand->max_write_op);
> 
> [Severity: Medium]
> Does spi_mem_execute_tuning() need spinand_write_enable_op() before running
> max_write_op, both here and in spinand_try_ranked_variant()?
> 
> After spinand_reset_op() (or a VCR write in spinand_configure_iface()), WEL
> is 0, and controller tuning helpers such as cqspi_write_pattern_to_cache()
> execute the program load write_op directly without sending write enable.
> 
> On flashes that require WEL=1 to accept program load commands (such as the
> Winbond W25N family), the cache load is ignored, pattern checking fails
> with -EAGAIN, and spinand_optimize_controller() aborts tuning and leaves
> the flash at its base speed.
> 
> Issuing spinand_write_enable_op() before spi_mem_execute_tuning() and
> disabling write enable afterward would align tuning with
> spinand_write_page().

It does. v13 will send WRITE ENABLE before each tuning attempt. It will
not send WRITE DISABLE afterwards, because no program execute follows
the load, and spinand_write_page() does not send one either.

Regards,
Santhosh.

> 


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
