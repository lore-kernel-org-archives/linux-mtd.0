Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1196E606A68C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 15:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h8XZFqPw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XqYoJOkJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Hvj9+Iup
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EP5aYioauS1uHe+DoLp30GYQz61gTVLUJvC9+BQ9In0=; b=h8XZFqPwtJFBF6cCYf3ydi3HkZ
	vzd3dBK4XsQB+Dk0YDd5dDPFmchqYy7KIn+tGSYdACaC1xdVIQe9n77qv+S2ttA/+qxMzZXlA8nw0
	W2qSIMEVDkRABF2fRoPivKGhzxgNb/5shbTNgy+kolcBwciSKRaoMZUiz/jj9Uo0f+fpCSI47fwYl
	kLU8G48TluIFDECkQnT6KgH0FEWnDxyFsMHjrtEraYStQjUkKevebLeNI79fQFrbgi6KGKG1qg7Gu
	gQ8ZgU9+jqxmCfFTSAxog6RHpRl0X7TPNh4fKHl0tNtqU2lGhEh+XnvMUAZjZWwA0rzUsgtsW6EW7
	8S87TXvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3JT-000000052PB-15Lx;
	Mon, 30 Nov 2026 15:29:07 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3JN-000000052OU-3iHf
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 15:29:03 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AUEkwgP1568335;
	Mon, 30 Nov 2026 09:28:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Ym565B7qllbCDMFtvRr2HLG88Z8OJ+CaQuv9LFjh0
	is=; b=XqYoJOkJseMeWkU99M8MJ5VhtmWnKQMhAnifNpS8wy71MaobGq5fgjgq8
	wBHgW5I/D6SCLQ+c3X1eQ002msT4Hp947r+0badiScvYfqerxceJQCbxmKmNlZYR
	MII1s4xMMFMuIoDKjTeeeQJip1F4yh5bow+Xg3QPAzEbrH1vriYX+lu3fvrWI1vl
	+az8E6zdC/j3TpoZab8PZryzk7vfdElKxAFmlva2W2KsWQW+Wt1+jqoXeBOBWBwD
	uWcmEBgQXuAfKDWpTbIZRikXOBNSTWneHNh2qiXTO1byS/XoYm5w9HuY6MhMWR1s
	5D+odOikdxTWF0ETiaQnsa4PKe54Q==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011049.outbound.protection.outlook.com [40.107.208.49])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exjx7w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:28:43 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L5FAVQHg2UHkOJtRlhu3puPho6cwYmgKrah9hS0OgAA9GIW0d9jWl2cjeR49Phj5dWO4N2wE95ksCZKhaMA7TVvP+zCY7C/+eqhthzblWACcmJNciZ2C9vQVjxoxZcNSHW+dnTqG8ahxboqv8a7J68lM8MBiL1CSxFSMRhk6p/BW9fvaqyWedYCO3tt9p7Xyh0PzMFPuBvO2K4fQZMsEjbQlsoubso/3HjJ6sbhePRRc0yiD00fcMOX088tRlom4SYU/rywCeOgN/o65p/LKghbzLf9eTt9U4vneikKOQXx+ZoOeyZXaUmxkdOBjZ4sRWi6YmLvQK44Ykcdnl/LFqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ym565B7qllbCDMFtvRr2HLG88Z8OJ+CaQuv9LFjh0is=;
 b=yfWojlEXXMI7TI6sdQC7I/ewtWMU3xpg5tIZ1BZ2DYzevz4d0ar0ba+SW5iCVJRT9MCuYJt+dZY0ZjzS/T/j7yJu0vMfecxjrCr/bsdQJh5Elk9uQYUFbwgzj20G8vEZwom7lVbH3p9SEwLXXd6aIVG0ma54Ms766iQL7BORb/BbQJzp6ZB/pEE1PiV0aFSGzPND7HwsiT1YjmYKBoP0KAnQ2yvB7eCMdIcny/Ir/SoQflVKzE4gDFRAK4l5wer7x1m9FeLftgiVvxSGT6W5US3qO0mDCIq5iQ7W8tyPQGFDgpgFKdkRq0G/vHCC1Ro5ujEZCzeBgimsUvEcwCvvTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ym565B7qllbCDMFtvRr2HLG88Z8OJ+CaQuv9LFjh0is=;
 b=Hvj9+IupMw3OBBd0aCYN0Kz4oGFAB2PugMPlx6RKrq8GoU4DIX+zW+6O2/Mcj6pYw/rM+dcmRG8KlC6QjMuSu8cfvMvRrIIxbOvjJwfGs5xqkZjx+H1IKlpm13H9JvTzFiVTju9WnRHJd6iPYXGp7SR0s8e9HdFsMTY+Av8sVyY=
Received: from SJ0PR03CA0211.namprd03.prod.outlook.com (2603:10b6:a03:39f::6)
 by PH7PR10MB6402.namprd10.prod.outlook.com (2603:10b6:510:1ac::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:28:38 +0000
Received: from MWH0EPF000DD30E.namprd05.prod.outlook.com
 (2603:10b6:a03:39f:cafe::91) by SJ0PR03CA0211.outlook.office365.com
 (2603:10b6:a03:39f::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 15:28:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MWH0EPF000DD30E.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 15:28:37 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 09:27:40 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 09:27:39 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 09:27:39 -0600
Received: from [10.249.32.14] ([10.249.32.14])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AUFRdZv429240;
	Mon, 30 Nov 2026 09:27:39 -0600
Message-ID: <de891213-30eb-4ac1-8df3-030bf3655a22@ti.com>
Date: Mon, 30 Nov 2026 09:27:39 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: nand: realtek: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, <miquel.raynal@bootlin.com>
CC: <richard@nod.at>, <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
References: <20261130130844.79829-1-hppiscas@163.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261130130844.79829-1-hppiscas@163.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30E:EE_|PH7PR10MB6402:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ed64759-ed56-477a-1c01-08df4ef69af5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: BAG2uSnXYAT7IcUkukpe+OT6lMxXT5X8SClpFX9gQoPW5xjVslxkQ8bkP2FWKce43dj38PrMOjh3dJo0gFKdb+JJXQ80TGJofV2EZ/wWdY1lmv/TXARPc6cF0+b+L7LBjkG6QXot28gaQmc45j5ZpTcpwcqXvnORNg4hOwNoX59LPeqeR9BSmY7MLr3Ezg66Tb7V+v1XsHh/vp/Tm4Hx/uuj2tgwRDUl1nbpx358WtbEkEi8gJaLQ1FsRWiyLA/RTmsW8F4CZlilxokY6cRZmgThbKcA4YXGeAtHay20Xdh4i2iHllolmyu2kRjmUcVzBlCelsQBDn2p6uumdZ2qtvDbIrGDXypeC9obrCVJi/S+ksy0c0NWwQIRi/B1C5sTwYOszG8CGmn7Jz+532WHu0OK9oPQFJLhRAKjCb6XonYCEpwzBWi0+ax1hPQ7pprVy/EoRgNffTwivUAaO1Ba9MIhWeANM+D/t24xMC4i5TRaX4aaTExiR+Z5WvMWzeiPz13ME811s78bLItayyNUS0v1372KoN0SSz8xNhwDHE6/Fg0KfNjhdDwmHM76sZRo2fkXzI0bn7rlNO5zo1Ybtmdvq/8baz5dnhLzb7OUvg63K4Q2YyNnwKeEd0mvoSOa8eiZDn/gT9KnKYIEdy66RShBinqFeHhumJdszjATBvWk1pQlWa2UnF/jA4JsJnhqPCvYSdo2BkKac5TXHtjtyw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fBT+3rUgBFdop3UzA+fhdoa5q1Bxi3u57pDj8O4EtS3XU0I1T2swavRnr6G2KyPikKL3c27JC1f5mwjnvTVh1g/vwWCdtmFIWLKya0kw4KMfwRQeKY+OQmcnxQTq4PKiMz+KFE3Gzv2ZpBjVGvSOSV60eDCwvn/OmwnJg8QqS8BrGgYfwjabaHok4NOgq+PWeaTmuO1JADqRpVeqzML7+L1tDQo3kXk5PcCIVLCA5x9FX3sDNcxVRmwNnPJ9Pozw6j5oRKrYlzXv4jHco4/0DMKD5XuYPkOXJ3QOqSbBn8HmVpgGwXcTdKKb428hdUiIlBBPzgBqvnmeqi+W5Nb/ynm1+bQLFMQsdoJwY5F6Wa9gM4Y9dBbefwbd0J7c6P7IWRpb2WBEQeciBqo7yYnwF7tayDoEGv9Pq1vua1A13cJa3ySllX/EZZXcooYsCXax
X-Exchange-RoutingPolicyChecked: nzQTk5KnFo8jA93CqwmMdrx/r5litO5WWEGhge09OFQ/KTZ5W7C4QmYYo9DIlDGfvCfQnXom0YVzhjUlQKO/gttf5TetO98mvq+95kHmxub2xD0z+91I8K4iG1bdyuHbeXwhYi/mGCvq8ChzPP20talxjRBMUDdiVuJ5EopSk4or2NTkV38gvRWzA0W/n7wVG1u6NFWe8n12vk2Lwjwmi6LCVaHN4B/vNJMmKn1ThDr7zZ/vcDjfCW6Rra3CfBmYsUnSd1v845j5of6VEE2hZ2xtmmOfiXPqbz5LiHfLP83WHUFqyP1d7UtKZ3FOVUl92NoyE+N/ht/2/PBKqi4ZKg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:28:37.7296
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ed64759-ed56-477a-1c01-08df4ef69af5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6402
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d962b cx=c_pps
 a=9TxNVFKjsEmGPsTOmRxrqw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=Byx-y9mGAAAA:8 a=oakT_8Wa6Og20dASq9cA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Xbs3Z3l-PdscVuapRJy_cCoapZ_jowxT
X-Proofpoint-ORIG-GUID: Xbs3Z3l-PdscVuapRJy_cCoapZ_jowxT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX2jg3ls67YAB9
 18/+yRK3uI6FgfWQ5xGmGyAoCBZ+/YUetRqnaQ4/6EXFntK0wheV8LpRTTCILbBjQtGiIzADp96
 0NBgU9ztrLcJ3JJ/VxBOiovvI+xkhZ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXwY2pLBRiLAxA
 BXxOzlsJ4Jt1syxR92CxvlBkmStsj6QlyHYchMBrMMYzYucPqoDhDOY86Y0jObhiyeQEZ64Mnbn
 CBnN8k170oHUZ2KZytEveZvziZf+nDbZ2NWnK1zqADDmOWAUJ5ERGOD8TBgu76xjR2C1mRjaUbL
 nusihx2dbOFL8mU4Jv+4C/LQgt7+rmjGBO6k7oyOYjhRZA15KreQCfO0vpjin4WuzhqhvThvRXt
 iHlN2mZQDb2kXAI05QAVrbOyKsJOcjB7uRCL9DS8LPN68WQCY3IvS8kY9Bz+L9cLskXdRk3spJs
 oeshwHmn5xPUvhJI1CxYsNlxvQcFVYTxxaKAvJmNzXrwOhhoP3VUsizNabhAwvsfDdk/OxIHVnx
 D5iqZ5+RI1v05tK0GUDT12J1Sp8LP/qjkOQLZ025S7X0QlopSIEF6kbnW6xw8aIHEmMAHX5SP4Q
 8xwDVq0IckKeAAcxcTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1011 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_072902_099416_DE1B32C7 
X-CRM114-Status: GOOD (  17.91  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 7:08 AM, Pengpeng Hou wrote:
> ecc-realtek.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MTD_NAND_ECC_REALTEK does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 3148d0e5b1c5 ("mtd: nand: realtek-ecc: Add Realtek external ECC engine support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>   drivers/mtd/nand/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/mtd/nand/Kconfig b/drivers/mtd/nand/Kconfig
> index 1e57c8d..1d256d9 100644
> --- a/drivers/mtd/nand/Kconfig
> +++ b/drivers/mtd/nand/Kconfig
> @@ -66,6 +66,7 @@ config MTD_NAND_ECC_REALTEK
>           depends on HAS_IOMEM && HAS_DMA
>           depends on MACH_REALTEK_RTL || COMPILE_TEST
>           select MTD_NAND_ECC
> +	select REGMAP_MMIO

While using tabs for indenting is correct, if you look at the line
added in this patch it doesn't match the surrounding indention (which
is incorrectly using spaces). Why not fix that up while here? (or add
a pre-patch to fix that)

Andrew

>           help
>             This enables support for the hardware ECC engine from Realtek.
>   
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> 


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
