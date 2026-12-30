Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF99F606A684
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 19:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YJCn2i3M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=lCfJqGlB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YvTznf5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wXm6jI0ZvkYsupDEiPhbbRWi0i1rOmU3NJiXONEQUoI=; b=YJCn2i3MSyUXuPmfX2HKw7Xv+U
	9j/5+kAnC8AjrDHSnQw4P9SET81ENzfq8qHatd23U/nC9i6drySARacjaRL8dFDUnDIE+SpYWW6zf
	P9PEdUk4WuvGEHmXmMNgNSmnou+LISDg7zdR2xuYHdj5JMa7AzN+4Qa6wWqKwRFFp0Ibd4Tp+r3Qg
	MKEAPh3CZbMcWlDbR5yMy/Ih7mzRi0p04eljY6ZO48av3d84QdAIy5HwdUJpbR1vS0nm6QSB4tFBJ
	dc+FX52+VVSI9CG7DmDhfeuHh2jLH3CrarIKh1r3JwXvzj+XC/lq/LHCSsjo2IuchLgU28DpmkER2
	kViLTFDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizAH-00000006GzK-071M;
	Wed, 30 Dec 2026 19:16:49 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizAE-00000006Gyg-16bd
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 19:16:47 +0000
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGJT7n4054159;
	Wed, 30 Dec 2026 13:16:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=gcVUOSvlQTv+2dZPx3daizWIlOM/68P4Y/PZBwFHh
	LU=; b=lCfJqGlBCDVCPEhRq1feYSpEp/3DkOHKJxnwduxiUrbMrhPQcZPU0pSdi
	HoK2mu94XiWA0I5G0p8ehhbeytd+6/uroYo52YArd1SYVhCX9RwavVmh8XrGs5Hh
	/984cDF0TC/pWJJvwlimT8QqtMRzYW0Q9oZnWK87uj3c4Kzt4Xq2q/Pb+hIeBOBv
	SBSVEyW2Dbmy9UgKZwmlbn6hCXey9dDqA43QFOz8Wh9Lb4gN0k2XgvOq54EASiVJ
	jUs2TNxSfBrF5PWt5igcEmXTynF7xJEjUaaAYXqOZTWyFUGEH34HOdpxFlfKUeFo
	FDfCj3WdwEfyptmN+vsFpmiHyKPmQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010065.outbound.protection.outlook.com [52.101.201.65])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jw1je1s4s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 13:16:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vMd8rzwff2JHT/bAukBudOKlhn+kw6gnM918+MOLn7hLh8bjiKW+mOkojSaw92u7ZNukShlHH/iHOlJlUrshw+DbCxqmh6ZffQAFkyIa5gTvS60H82ZHRlEoD1zvu7EWu/NmHEHvDw7BDFkvIpZdNA4gNJy0eGlsqoAa/kEFI4X+xtbtYj0YpdXPcJtk+4IORtw+iH7RHp94RGqtatwZUGmHULDN5o5EWXoPcZhDzzTlvfcNlCwg0XtxyEITWB+X8gqT+/j2bhLy1l7+xjwf0Rl/70EjqrGp+t8DyoJVUx/X6o8bBVv6Y8RbWzPOUhouIUL1WS0RtKO78RMDeFBJyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gcVUOSvlQTv+2dZPx3daizWIlOM/68P4Y/PZBwFHhLU=;
 b=Q95zsVZIwhfRF4DrLtiacAToV3g7eobn3CBiOYS2WlgYfcpQTspBni8G0oVghpOgmT67qPcLDvOZYSz4c+zrjv/ia7k/OZ6VQpjuQTlhj2/OKYVqB38XwAxQdUGDT1TC4OnawEOC8m5MqroQ744tqmvl11iI7acHkkoPfjG4/bI69aQQ5josrH5Chy8LVuJZk9L/xWNWUVG7UOwF3h7/HMB2/1hnZuJeVuw0X4S4Kl14+eWwPs81Ok/lhYg/aSHQAzCD+oIsU8fygOjDoSeUJ0xDgXgWBPEF5oLMnztO6fViJ3b52TuBphLu/yKwXysTQ5rSmL3s+ukw6uDxLwJUEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gcVUOSvlQTv+2dZPx3daizWIlOM/68P4Y/PZBwFHhLU=;
 b=YvTznf5+1TUg+/G/MvsqHfb6phbS/bQYRWXQRvBmyP42485Fr8OMHkhFD+bqvTGjn/Pz+/I8egoFen1Ya/WitNvFLosgS2Whl5W8ZeoeJOLCuuk2n9yZ63jVDNB9ygYLZqyn9lCFFWof/zAONiYf/ukx0xJ9Lkxg/G6YyyUq1rY=
Received: from CYZPR10CA0001.namprd10.prod.outlook.com (2603:10b6:930:8a::25)
 by IA3PR10MB608012.namprd10.prod.outlook.com (2603:10b6:208:712::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:16:11 +0000
Received: from EA8PEPF00000005.namprd05.prod.outlook.com
 (2603:10b6:930:8a:cafe::2f) by CYZPR10CA0001.outlook.office365.com
 (2603:10b6:930:8a::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 19:16:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 EA8PEPF00000005.mail.protection.outlook.com (10.167.249.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:16:10 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:15:48 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:15:47 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 13:15:47 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUJFfn83184914;
	Wed, 30 Dec 2026 13:15:41 -0600
Message-ID: <b2c918ad-f401-4b93-a279-4164c33f8192@ti.com>
Date: Thu, 31 Dec 2026 00:45:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/19] spi: cadence-quadspi: add PHY tuning support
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
 <20261222203126.648930-10-s-k6@ti.com> <sashiko-outbox-284973@kernel.org>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <sashiko-outbox-284973@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000005:EE_|IA3PR10MB608012:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f8078fa-ae67-4ac0-1ea5-08df66a95d1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|82310400026|376014|261223233116899003|36860700016|1800799024|23010399003|56012099006|4143699003|6133799003|921020|22082099003|18002099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261009221227099003|261026121527099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: soFtTmw57ehUxdcO82jgJSuTVB2ke/QZd7mhMm9ElhQsHiaiTfHlugSJCgROb88pMpGMjIxj6qRoboiZp13cmOniYP+tPYnsHWT0JF3dBFMNmXr2l9+tNpFuUxW2JMIIcCMFtKVNHkIh0nGv/HMMKag6OnyXXT2G7RoZJtz5vR0qfg+DYMGoBY8RLzmSuA8bNYL8raTIA7PaeKKkDjtjY4c/iAT+sykYQnwczSZFWEVA26R7lor/X07WOCObSW92G+617lFqMlDpQJYrEf61AQZcj47g6GQmUecICiB5ka4XoYXFT21K5IeRLV6UTXWELFQUAmgeLX+lAcyxf69jQqJg+3fz4UJZsnZHmw+zOcCnJ3GLKDlYG/E+RhL8NZuLLTn03KwSWQantsdDFu9flfrAOlvO6tjwAI8zbPZac7Kq6QsHhRndhDKHjssTQi53AH0w/xL2IHhnKJN6uZs81qaLfjbK5D0HiteG0/Uq3wietIixhx8Dv5WopPYj5H77ov5oCGNWcA7sPuAtjJaYWVvautbglrpxp0+BWZrTOBoKynoE4Z+2aCTcCQn1yQkHguCDMqhd3UUGZ5pnJIbCkw6RZwSfSngkQzTO9hiQmRc5aPNANxNeUNkzm5HDlbWaZLPtT+Te+NIGRlBzaTV9qULJqEqqyGvDCUdSUaogHDHJ1va1kHxJMS8ihvTLlW+dTWfBRSLPmL2p/n3SgwtuVDTXxyhh6C7G3P9UgZOtQaqVUmnezTR6Z7TthCnPkd34
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(261223233116899003)(36860700016)(1800799024)(23010399003)(56012099006)(4143699003)(6133799003)(921020)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009221227099003)(261026121527099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qA9cLWT63/Hz6uo2qMbg/1njSrwU28Z/qc5ZF14MDYVuk28u6VQG0rYrg4KsdW5xX2fDBOZvlj+4XHx58y1z6jgJ1M0zy0Mq6jJ1varYDIlfPSbCECY2HuibAGH2x6kFlsDlQB2p1usrTQyuFUhYokhbOd2nF2N7IVkkXIcUBfTHcOfBRdIHKz+rBtU1WVjtBES8onLpSMZihCuB+YBNxyaKdsnAcNce/4DpVfK3zEeXnCwzEU+IOXNqp1NrQmV0ZsETTXqwOTGbNjIL6EU5iNVnam2lvN0UdRvf+UybBgeW79TKLb+x2lqp4tO2itXNRehnW4QjAYvRkI3HWl1tFfoD1+omNmC3k4Zjnw6uQCSU65mDvMQkE/MbxAg2h3kR6I2IUb1U/1H1fVZqHN2hvh7P3K+CPPaqIDmFNmRgRNIOw8ldCIORFqQh15dN7DsV
X-Exchange-RoutingPolicyChecked: m0EKr+wEEavXZ6JMyeC3o/DXudqaSTN6eqLtLgWCUVtz1PNyaBTWglmXsi/8Pi79Y9vN15YPLQHT/Kg5G23I2BRVXJQO+seu3+wlZUl/SfZu+wuLM3SvvV28BTJP7NkgxATeuwB3ddNDbYy7FJPV0tSF2RTcikAYHMYRjC9VgGcghRKimGoN86hWCXoW/549iCLiVcDOEU8CJKh6awkh0pfDbKSddiGBOofLO2sbjm6ce4Vd05O/vJU/BnM1kxkAsaePOt9kqVW46l7I7P7FYeQA/E+xMjKi7DqRUlp/w5MEz8B6qXdd0JJueTGWNAb48ZFQNWz0+zTO8mH6jhVMBQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:16:10.6299
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f8078fa-ae67-4ac0-1ea5-08df66a95d1e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000005.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB608012
X-Proofpoint-ORIG-GUID: ib-h5rhHJBwXeyUwWiL_NwK9WSS2HlKp
X-Proofpoint-GUID: ib-h5rhHJBwXeyUwWiL_NwK9WSS2HlKp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NCBTYWx0ZWRfX8R0wux6sheR0
 g4ZLp87rfQ0SNRZBSEl+mtBGVN+DQmjVAa324lAWuesU0CKb18WIC6ceZYOrT/03DqSPYgoTw78
 JHPIka6SyhIBk17P2vezpYjRqV6J5qw=
X-Authority-Analysis: v=2.4 cv=VeVir1p9 c=1 sm=1 tr=0 ts=6b355893 cx=c_pps
 a=Lj9o+5Kg1g76LDS8oSCIAA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=_rAXbT_5IwfgpW_46L8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NCBTYWx0ZWRfX7Bd5fOrmn1Oi
 X4l9mGaw0mFoKDzFpM49IYfkKHqSL/jLW+NqwI3q8GCCTarGErXlZpfLmHhNBop57cFFPwwRa4C
 EOqDS27EAmzLfi60jTDZ/1kAvlIUyGiFbGLNQb9UU6c7WCLBLu6PCy7f7mm5+MtIOAbj/iSPtG/
 O0EgMUMMcl3ln8Pw0FUWJL0kgfQBBWqT+bYwM3LqzRsru2scrYeKQLx9iYjKGpzrH4DRh1vaHiC
 yMaHoHP6+imUOi/NBGFspag/AQW75TBLSJi1rupnDknkLIqmE/lAINOt3IBP6NADNiD3xc1UhlA
 WkEIB/co/WdcRtj5jb7FLDX4Wov/bf5gtZLWWtJK2gavwtF/3CjOhNzHzJ+B/EY9vv17Tgt7dj1
 qhrTnpo1hPSm1mq61jRj23XHDE5dTd3k8BTsnGAIHbwHUk9++NAHPZgbxybDi7DiAFL5h2g0JAr
 A6hMWR1qduTdVMzBbng==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_111646_468924_A657E6DA 
X-CRM114-Status: GOOD (  17.95  )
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



On 23/12/26 02:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] spi: cadence-quadspi: cqspi_mem_op_execute_tuning() omits
>    refcount/inflight_ops shutdown guards
> - [Medium] spi: cadence-quadspi: PHY tuning search loops swallow fatal
>    and timeout errors
> - [Medium] spi: cadence-quadspi: PHY helpers modify registers while
>    controller is active
> --
> 
> commit 98554f39ff259a5fb60c626b9cdf25685bc372a1
> Author: Santhosh Kumar K <s-k6@ti.com>
> 
> spi: cadence-quadspi: add PHY tuning support
> 
> This commit adds an execute_tuning spi-mem callback for am654-based OSPI
> controllers to calibrate the Cadence QSPI delay-line PHY for DDR and SDR
> read operations using a 128-byte tuning pattern.
> 
>> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
>> index 56875563f923e..cc66a000ad823 100644
>> --- a/drivers/spi/spi-cadence-quadspi.c
>> +++ b/drivers/spi/spi-cadence-quadspi.c
> 
> [ ... ]
> 
>> @@ -1568,10 +1733,1549 @@ static bool cqspi_supports_mem_op(struct spi_mem *mem,
> 
> [ ... ]
> 
>> +static void cqspi_phy_pre_config(struct cqspi_st *cqspi,
>> +				 struct cqspi_flash_pdata *f_pdata,
>> +				 const bool bypass)
>> +{
>> +	void __iomem *reg_base = cqspi->iobase;
>> +	unsigned int reg;
>> +
>> +	cqspi->phy_tuning_active = true;
>> +
>> +	cqspi_readdata_capture(cqspi, bypass, f_pdata->use_dqs,
>> +			       f_pdata->phy_setting.read_delay);
>> +
>> +	reg = readl(reg_base + CQSPI_REG_CONFIG);
>> +	reg &= ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
>> +	reg |= CQSPI_REG_CONFIG_PHY_EN;
>> +	writel(reg, reg_base + CQSPI_REG_CONFIG);
>> +
>> +	cqspi_phy_set_dll_master(cqspi);
>> +}
>> +
>> +static void cqspi_phy_post_config(struct cqspi_st *cqspi,
>> +				  const unsigned int delay)
>> +{
>> +	void __iomem *reg_base = cqspi->iobase;
>> +	unsigned int reg;
>> +
>> +	cqspi->phy_tuning_active = false;
>> +
>> +	/*
>> +	 * Clear the EDGE bit set by cqspi_phy_apply_setting, then restore the
>> +	 * READCAPTURE register to its non-PHY state (bypass, DQS, and delay).
>> +	 */
>> +	reg = readl(reg_base + CQSPI_REG_READCAPTURE);
>> +	reg &= ~BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
>> +	writel(reg, reg_base + CQSPI_REG_READCAPTURE);
>> +
>> +	cqspi_readdata_capture(cqspi, !cqspi->rclk_en, false, delay);
>> +
>> +	reg = readl(reg_base + CQSPI_REG_CONFIG);
>> +	reg &= ~(CQSPI_REG_CONFIG_PHY_EN | CQSPI_REG_CONFIG_PHY_PIPELINE);
>> +	writel(reg, reg_base + CQSPI_REG_CONFIG);
>> +}
>> +
>> +static int cqspi_phy_apply_setting(struct cqspi_flash_pdata *f_pdata,
>> +				   struct cqspi_phy_setting *phy)
>> +{
>> +	struct cqspi_st *cqspi = f_pdata->cqspi;
>> +	unsigned int reg;
>> +	int ret;
>> +
>> +	reg = readl(cqspi->iobase + CQSPI_REG_READCAPTURE);
>> +	reg |= BIT(CQSPI_REG_READCAPTURE_EDGE_LSB);
>> +	writel(reg, cqspi->iobase + CQSPI_REG_READCAPTURE);
>> +
>> +	cqspi_set_dll(cqspi->iobase, phy->rx, phy->tx);
>> +
>> +	ret = cqspi_resync_dll(cqspi);
>> +	if (ret)
>> +		return ret;
>> +
>> +	f_pdata->dll_locked = true;
>> +	f_pdata->phy_setting.rx = phy->rx;
>> +	f_pdata->phy_setting.tx = phy->tx;
>> +	f_pdata->phy_setting.read_delay = phy->read_delay;
>> +
>> +	cqspi_readdata_capture(cqspi, !f_pdata->use_dqs, f_pdata->use_dqs,
>> +			       phy->read_delay);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should these PHY helpers wait for the controller to go idle and disable
> CQSPI_REG_CONFIG_ENABLE_MASK before modifying CQSPI_REG_READCAPTURE,
> CQSPI_REG_CONFIG, and the PHY DLL registers?
> 
> cqspi_configure() disables the controller before cqspi_readdata_capture(),
> and cqspi_resync_dll() waits for idle and clears
> CQSPI_REG_CONFIG_ENABLE_MASK before updating CQSPI_REG_PHY_CONFIG and
> CQSPI_REG_PHY_DLL_MASTER.  Here cqspi_phy_pre_config() runs right after
> cqspi_direct_read_execute() (which does not call cqspi_wait_idle()) and
> writes all three registers while the controller is enabled, and
> cqspi_phy_post_config() does the same on teardown.
> 
> In cqspi_phy_apply_setting(), CQSPI_REG_READCAPTURE and cqspi_set_dll()
> (including RESYNC) are written before cqspi_resync_dll() waits for idle
> and disables the controller, and cqspi_readdata_capture() runs after
> cqspi_resync_dll() has already re-enabled it.  Updating these registers
> while active can glitch the SPI/PHY interface or corrupt read-capture
> and DLL state transitions.

Yes. In v13 the pre/post config helpers will first wait for idle,
cqspi_resync_dll() will write the DLL taps with the controller
disabled, and read capture will be written only once the controller is
idle.

> 
>> +static int cqspi_find_rx_low_ddr(struct cqspi_flash_pdata *f_pdata,
>> +				 struct spi_mem *mem, struct cqspi_phy_setting *phy)
>> +{
>> +	struct device *dev = &f_pdata->cqspi->pdev->dev;
>> +	int ret;
>> +
>> +	do {
>> +		phy->rx = CQSPI_PHY_RX_LOW_SEARCH_START;
>> +		do {
>> +			ret = cqspi_phy_apply_setting(f_pdata, phy);
>> +			if (!ret) {
>> +				ret = cqspi_phy_check_pattern(f_pdata, mem);
>> +				if (!ret)
>> +					return 0;
>> +			}
>> +
>> +			phy->rx += CQSPI_PHY_DDR_SEARCH_STEP;
>> +		} while (phy->rx <= CQSPI_PHY_RX_LOW_SEARCH_END);
>> +
>> +		phy->read_delay++;
>> +	} while (phy->read_delay <= CQSPI_PHY_MAX_RD);
>> +
>> +	dev_dbg(dev, "Unable to find RX low\n");
>> +	return -ENOENT;
>> +}
> 
> [ ... ]
> 
>> +static void cqspi_phy_find_gaplow_ddr(struct cqspi_flash_pdata *f_pdata,
>> +				      struct spi_mem *mem,
>> +				      struct cqspi_phy_setting *bottomleft,
>> +				      struct cqspi_phy_setting *topright,
>> +				      struct cqspi_phy_setting *gaplow)
>> +{
>> +	struct cqspi_phy_setting left, right, mid;
>> +	int ret;
>> +
>> +	left = *bottomleft;
>> +	right = *topright;
>> +
>> +	mid.tx = left.tx + ((right.tx - left.tx) / 2);
>> +	mid.rx = left.rx + ((right.rx - left.rx) / 2);
>> +	mid.read_delay = left.read_delay;
>> +
>> +	do {
>> +		ret = cqspi_phy_apply_setting(f_pdata, &mid);
>> +		if (!ret)
>> +			ret = cqspi_phy_check_pattern(f_pdata, mem);
>> +
>> +		if (ret) {
>> +			/* The pattern was not found. Go to the lower half. */
> 
> [Severity: Medium]
> Should the six cqspi_find_*() sweep helpers and both
> cqspi_phy_find_gap*_ddr() binary searches abort on errors other than
> -EAGAIN instead of treating every failure as a pattern mismatch?
> 
> cqspi_phy_check_pattern() returns -EAGAIN for a pattern mismatch, while
> exec_op() and cqspi_phy_apply_setting() return errors like -ETIMEDOUT,
> -ENOMEM, or -ENODEV.  Because spi_mem_execute_tuning() holds
> ctlr->bus_lock_mutex and ctlr->io_mutex for the entire tuning run,
> retrying past a 500 ms DMA timeout in cqspi_direct_read_execute() stalls
> the SPI bus for up to 320 seconds in cqspi_phy_tuning_sdr() (640 retries)
> or 132 seconds in cqspi_phy_tuning_ddr()'s primary rxlow sweep before
> masking the error as -ENOENT.
> 
> Likewise, a persistent DLL lock timeout in cqspi_resync_dll() (which
> tight-polls with sleep_us = 0 for up to 600 us per call) turns into
> hundreds of milliseconds of uninterrupted CPU busy-waiting.  In
> cqspi_phy_find_gaplow_ddr() and cqspi_phy_find_gaphigh_ddr(), ignoring
> fatal errors also steers the binary search into the wrong half instead
> of returning the error to cqspi_phy_tuning_ddr().

Good catch. Only -EAGAIN will move a search on to the next point;
any other error, including one in the gap searches, will end
tuning.

> 
> [ ... ]
> 
>> +static int cqspi_mem_op_execute_tuning(struct spi_mem *mem,
>> +				       struct spi_mem_op *read_op,
>> +				       struct spi_mem_op *write_op)
>> +{
>> +	struct cqspi_st *cqspi =
>> +		spi_controller_get_devdata(mem->spi->controller);
>> +	struct device *dev = &cqspi->pdev->dev;
>> +	int ret;
>> +
>> +	if (!cqspi->ddata || !cqspi->ddata->execute_tuning)
>> +		return -EOPNOTSUPP;
>> +
>> +	/* Tuning programs registers between ops; keep the controller resumed */
>> +	ret = pm_runtime_resume_and_get(dev);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = cqspi->ddata->execute_tuning(mem, read_op, write_op);
>> +
>> +	pm_runtime_put_autosuspend(dev);
>> +
>> +	return ret;
>> +}
> 
> [Severity: Medium]
> Can cqspi_mem_op_execute_tuning() run after cqspi_shutdown() and either
> wake the stopped controller or trigger a second cqspi_runtime_suspend()?
> 
> Unlike cqspi_exec_mem_op(), this callback does not check cqspi->refcount
> or track cqspi->inflight_ops before calling pm_runtime_resume_and_get().
> When the controller is runtime-active at shutdown, cqspi_shutdown()
> stops it directly without changing PM runtime state to suspended:
> 
> CPU0                              CPU1
> cqspi_shutdown()
>    spi_bus_lock(cqspi->host)
>    refcount_set(&cqspi->refcount, 0)
>    cqspi_runtime_suspend(dev)
>    spi_bus_unlock(cqspi->host)
>                                    spi_mem_execute_tuning()
>                                      cqspi_mem_op_execute_tuning()
>                                        pm_runtime_resume_and_get(dev)
>                                        execute_tuning() -> -EBUSY
>                                        pm_runtime_put_autosuspend(dev)
>                                          ...
>                                          cqspi_runtime_suspend(dev)
>                                            <-- unclocked MMIO & double
>                                                clk_bulk_disable_unprepare()

I don't think this can happen. Tuning runs only from the flash probe,
with the bus lock held, and device_shutdown() waits for running probes
and blocks new ones. v13 will still add the refcount check, so that the
callback returns -EBUSY once the controller is stopped.

> 
> If the controller was runtime-suspended at shutdown instead,
> pm_runtime_resume_and_get() wakes and re-enables the controller for the
> autosuspend window across reboot/kexec.  Omitting inflight_ops tracking
> also leaves direct register writes between nested exec_op() calls
> unguarded against cqspi_remove().

The refcount check will cover the first case. For remove,
spi_unregister_controller() unbinds the flash before cqspi_remove()
touches the hardware.

Regards,
Santhosh.

> 


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
