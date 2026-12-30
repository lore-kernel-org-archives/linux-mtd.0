Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A61606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 19:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hm2F/2vx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XFFK4irV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sQZB+QPA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qt4fVXPPPpUP1kpSXXujCKSPZTH467MTUkE9qQutxVs=; b=hm2F/2vxvVaC/AFr/JPc+LUHOP
	fjMs4kyuHKjoOEef8NmtgH0/Vr1q+q5SvwCug2LUVyzydcPLwMf9Fqwf1jDLY2F/8B8E8V8nWrUjF
	sngqOr552bPaiT9c2qdr7UUKG05pLY9Id/w1s4O5AQB2lm0FdELuAY24n1Lc+FtzXeeeC7FSIKFUL
	s+y37z4PokFIp7DtW2QvfYnMIs+FFPwjCAOQqPcCLonmSB2vyKZrg9TZzdBUbq/iJQ3JXTCperIVh
	4V0Q4Yi/vytQZcPtanx6wILchd6La4KsCFxYavWFhzTlAKfIt5TM6C9plQ2MszfPiK2lFzxHhZ9q8
	k4oR9FkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizHx-00000006HPY-0ytD;
	Wed, 30 Dec 2026 19:24:45 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizHt-00000006HPC-2RqB
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 19:24:43 +0000
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGIxuE4046043;
	Wed, 30 Dec 2026 13:24:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=mCbLuFrzBdxr0N12jJn80Pix9lcJfE04JU16e9Gpq
	Pk=; b=XFFK4irVfQ2JxuqyBkD0BwxkV44U8zm3ixSrSnTF2aRc2nb3ntbFSCXWD
	7RXz4qyeGmAW18Nf7xkc8Q/sFMc9XL+PER28902yRuIxIxBCyHeBKpyBCbTaHhv0
	R6nC9yGFmF695zT8ISSsx8JHwUAdWUUYThStHLgkxfngTVoKytQoD3cUGbsvjfZj
	/7/ziT2w6UrWfPxoFcvpkvkYZUn+S6FEu/MuCyJAG+P1GUyiYGF7x0n1lgEutTFI
	C3xXEFdieFC8cf4RAnQiF4qiROTLYKdS0A+59p/ReQkvlUFJ/hoiLskotxtqiSL0
	8jnUfsZFYEOltCAu/HQJVDFONDUGw==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011027.outbound.protection.outlook.com [40.107.208.27])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvy4xja7x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 13:24:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ij6AkWBXb0eu5q+6XZwcjut3r63KnTjjA9rRPnlLracQN7iwKD2bUSrDVbxe+ywoJOVjyGAxcMmCvoY0yDD/NcABh8Q2esjMn7Bxf3zoOOKkx77TvjoRCoBDVUrXGY95TifV4LzrCWR8qUBBOGFsnih8nJYAgDHdPGqLudJdMvK9AlViwVqyWsYdhruxM23kTzlFYYcfEQeAgDvthMzlxtTDjr77wGGHaMVye5xaYE4dkUtO1UlBKvonqKC0R8AwivfnXTAf7OUrnJys7DfNz5FVfRyQSpHNJb0+9DTK/P8YVuRNpI2UsQr8OjoK+ypQZ45i3DrJCuAWlgIOnimOfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mCbLuFrzBdxr0N12jJn80Pix9lcJfE04JU16e9GpqPk=;
 b=Hf912G1vVI4aUeeY6WS46IfOEHQgAwA9kQhpu8w+lKK09hZxyvqx09F3swpTAZJX63+75/xcKTjlZX+XmwONAHrs4JYAHawn5e5jkYjasJj7q3jn1ByYm5OpRKzQkwQ9qPQhHLha2jM+DDn9Jnkt6r3pjl4zjIqD0fJUXR0ZqmRI4JbacUJFWxEsQucCLiEOzAgmF2MCwxMV5vMGoAN7xhUXOSj9yJb+LCHDqGN5LTCr7HQ4UGvycfoB2S9U93q/9ZOp8zmqwAl/Q2+NPbnCzwSYfB0u+vkr8I4KLaplr8fN8cP4LqFooPq/H6+VqWZpPpkcUxsDGV+Lx9mNo/ADDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mCbLuFrzBdxr0N12jJn80Pix9lcJfE04JU16e9GpqPk=;
 b=sQZB+QPAJUR7O6FQkWALfTPBq+AkUivLP8XfDMWI6Fa1hYP07ytxfNfWhTC60faf9Fi7dY0iQL+y2vR5ChXOr+bygX1/2a3gO/i9jKDGKLqZ/LVELA9UuPACl19lN/jEmZamMUF+E5KC5jQ5Od8GC4VwdJ/e44spdjfn6R0hbxs=
Received: from DS1PR04CA0004.namprd04.prod.outlook.com (2603:10b6:8:44f::19)
 by CY8PR10MB6633.namprd10.prod.outlook.com (2603:10b6:930:57::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:24:20 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:8:44f:cafe::56) by DS1PR04CA0004.outlook.office365.com
 (2603:10b6:8:44f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 19:24:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:24:19 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:23:34 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 13:23:34 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 13:23:34 -0600
Received: from [10.24.50.21] (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUJNSjm2156899;
	Wed, 30 Dec 2026 13:23:29 -0600
Message-ID: <755e2871-d456-4803-8386-f3080cb4a277@ti.com>
Date: Thu, 31 Dec 2026 00:53:28 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 12/19] spi: cadence-quadspi: enable PHY for direct
 reads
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
 <20261222203126.648930-13-s-k6@ti.com> <sashiko-outbox-284970@kernel.org>
Content-Language: en-US
From: Santhosh Kumar K <s-k6@ti.com>
In-Reply-To: <sashiko-outbox-284970@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|CY8PR10MB6633:EE_
X-MS-Office365-Filtering-Correlation-Id: a7fe3230-ab9d-4313-3af7-08df66aa80c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|376014|7416014|82310400026|36860700016|23010399003|1800799024|4143699003|56012099006|6133799003|921020|22082099003|18002099003|261026130827099003|261022075727099003|261026140227099003|261021135927099003|261022105027099003|261021123027099003|261021130227099003|261021133027099003|261021121427099003|261022113327099003|261102123227099003|261009223027099003|261022115727099003|261026135527099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jvJedxs0Lim/mlsH9Mb0HnlJe1jWFgKe4S9WHvp+0o+yMyOsT3Tl50dAlCDf/QMeCj7/YYuupyD+Hj+MOvfueJ07+F762XITsJFDYXj6wL9ApSzppKFflLxOdoryPmPxWiaDgfKgsUJ6/rknzxmXc/f1V8WsOkkXz3mnACeXt1K2G+zHNTIgehuFmVnpFD0xNw9g3Pi+8VE79dauePT0vZ2Clh7ivQ5X7NbTzEcXSZbzgB8A+foNY/gK67TUn82fZGmkwuNJJ2FfzI0RFRB2Wg3m7lZHQnFzWUEkKZ/Ks5i/0ZJ7ZeNih3nO/+N+jT5F0vQrqBOwCdNq9UVSfiHY4WtuZ71jtv50yOrfXT3rLybz+dZJsGd6Ce5BdDCD3e/ke1Z1b2r7mwlLoP+KI8+Ggi5vh2ZCDKIni8T22P8YUwx/6QamIU29WgWnMVQhSM1Yt4XZUVewQH+DuzxPBkGHOLIa4ajPpgS/jROUMlMRai+j9qwKzQ0SpXqyKdpxmUJiSLPdB99N6DZQoJ1eq9ns0fjKBsV++PX610pwWAm1el1nXqpcQ9peBB2SFG/zAhrNEv3ABMnr5kJST8MuuYvC54cRPxH3yy7s7vbedNoA9re8A5XWgko8IFC3Jd12iAO9K/Ljwgv+Er9QafiKpT5YibypLGQATBB7sY5Di0jtNRapDXC5Mcbo5F4t+Bmq/G5qsGtmf1miF1PICyyTdISj9K09knfu63XrdX/iHFwLqpEitW2XPDAT1kRV+KAw7v2o
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261026130827099003)(261022075727099003)(261026140227099003)(261021135927099003)(261022105027099003)(261021123027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261022113327099003)(261102123227099003)(261009223027099003)(261022115727099003)(261026135527099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cVHiHQv3CTTcNMQvapFcBskYXxOA92C/AMrM69u3qMFzxP0jIi3W6r7YQSKwdgj4gGm4dC3bHoheduByBaqpzpe5Cn6HlF4NVeLnA/wdZj81Wv4jZWeDUMeI7IuCj+A7oi5w1sXYUldsT6WpACDUfKMFfHulLRzcqrShKVabm939JkZrLbpnNhdoIOk8JWhN+0IMN+eZ2obJmebdORXNYcPAMZoAJ6vOMZ4WoYPYedFztIV0Z8l5CDzNBS1BGS66+R0LWWEkAf/tAi6+hNyFBWH/y3iglIM2j5ZDxRSsLjO8EkzKdL0aM4L4ZEuHi7d54ygiWcKXEh20z543ua6SIbJIFGg0jPW3TqjJJPdclE226vDMer61l343Yu/gu7acOPNFLEKGjiq4MgMjnxhq8GCJeEpRwZrHS/u0TDJKjpMyyHbuZBsRzTUojBLxM9KF
X-Exchange-RoutingPolicyChecked: CnmPsq0xypGLaEyn1eWvTk5Msmtfc8uda9Xt33qwUPxqfu6sgtEwKRGJavz21taWSa6YoTsg5g7DxH8E2m0EwxbpUK8vjpsQPVX5WeOAlFsiQtS1GwCpRChZgUFYD9FS0pvIwkVUB1PiTac7u3DrmslelEzGLv+HgnZXrTswbIfH3PUgMaA4fY/eFgYPz4wgl3ISASDaIb3w4awC7BotIbijv1y1pMsdQYJUEIv/wrDdo30aE1omUf2MweTfPvi/TO0QlpAIa3lNgDetlbmyQJWtpjtMl6ckhGFRTWVKcT5sjhcri9/5fAQUrTTSqtIP5fArv+P4Grd40BK3qYZ6vw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:24:19.9959
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7fe3230-ab9d-4313-3af7-08df66aa80c7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6633
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfXzhKRmSpmpdoM
 Xp1lb7Vz/hE1MpQUoarnoHZux/AhB2Vrer05ISlIcyDtZzxlAoq9jq+pSgZRDxSbfwOMR/j5m6H
 tefD4eR69EQ2ZeBTH+GJNAjRAjJyGdUaxlqQAxB2tczowpuuX6is/Nw5lKTw0NJZc0mdjNZpnkc
 fnMXp+v3/SKmfjPtN5fzNJlr3LgH4I5CMM8zumYZSyHgOTrCM5bc5bq97Sb1P5K/b6AKuxSJ9Zl
 lr/kvzYnm6mQqkQoU6VbL0Y87Qr6x2lUUQU3UF2Ob5mCUxBGA9ci+Doaezwt0jQDpXhz+XkfXJ+
 nlMwq6/zevREn2c41JW4jy8QOZNf2zE9TIK+otU2zwVjLeV+h5yiEcVjj0kvjrw7NYsD00H1nuc
 XIlvbGRnDZsgFyZlU8mtBOM0UZgzuRZ8zAEy7Lkh5M7cqJwx/vUl6awf+JcOYpwM2sk1PwOV0JE
 bTGbqzHdZ2S4b161pRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX+XlxC0WhoY8s
 EP3UR+vLxb9vI2gtmiQTUN345eATJX9rfo1K3fyCuInOCeyYPrDBT5CAo+JpjMDCQEppZzC/K39
 wNSofuqQl54iI3wdIvYPYI7uxB6aWek=
X-Proofpoint-ORIG-GUID: zLz-HJLq45Dy4bkaz3iEOXmAy0xdFEp4
X-Authority-Analysis: v=2.4 cv=Y81tIReN c=1 sm=1 tr=0 ts=6b355a6d cx=c_pps
 a=iNm6N7YJuWyXLwPauF+ZSw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=kovLo370MzuvqgE-e88A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: zLz-HJLq45Dy4bkaz3iEOXmAy0xdFEp4
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 impostorscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112441_757588_CB48EEBE 
X-CRM114-Status: GOOD (  21.50  )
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



On 23/12/26 02:20, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] spi: cadence-quadspi: unsafe reclocking in
>    cqspi_direct_read_fallback()
> - [High] spi: cadence-quadspi: PHY direct reads >= 64 KiB violate K3
>    UDMA alignment
> - [Medium] spi: cadence-quadspi: global PHY DLL lock state tracked
>    per-CS in f_pdata
> - [Medium] spi: cadence-quadspi: double reclocking on indirect and
>    fallback reads
> --
> 
> commit f3a7bfe29b02956a15d00f31139408a8523fccc5
> Author: Santhosh Kumar K <s-k6@ti.com>
> 
> spi: cadence-quadspi: enable PHY for direct reads
> 
> This commit adds cqspi_tune_phy_read() to enable the calibrated PHY around
> eligible direct-mode DMA reads and restore the untuned configuration
> afterward.  Reads that cannot use the PHY fall back to the base clock rate
> in cqspi_direct_read_fallback(), cqspi_read(), and cqspi_mem_process().
> 
>> diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
>> index 0e2f8203422ca..3befc0ff75761 100644
>> --- a/drivers/spi/spi-cadence-quadspi.c
>> +++ b/drivers/spi/spi-cadence-quadspi.c
> 
> [ ... ]
> 
>> @@ -1079,6 +1083,123 @@ static int cqspi_resync_dll(struct cqspi_st *cqspi)
>>   	return ret;
>>   }
>>   
>> +static int cqspi_phy_reprogram_dll(struct cqspi_flash_pdata *f_pdata)
>> +{
>> +	struct cqspi_st *cqspi = f_pdata->cqspi;
>> +	void __iomem *reg_base = cqspi->iobase;
>> +	unsigned int reg;
>> +	int ret;
>> +
>> +	/* CQSPI_REG_PHY_CONFIG is global; resync if it doesn't match this CS. */
>> +	reg = readl(reg_base + CQSPI_REG_PHY_CONFIG);
>> +	if (!f_pdata->dll_locked ||
>> +	    ((reg >> CQSPI_REG_PHY_CONFIG_RX_DEL_LSB) &
>> +	     CQSPI_REG_PHY_CONFIG_RX_DEL_MASK) != f_pdata->phy_setting.rx ||
>> +	    ((reg >> CQSPI_REG_PHY_CONFIG_TX_DEL_LSB) &
>> +	     CQSPI_REG_PHY_CONFIG_TX_DEL_MASK) != f_pdata->phy_setting.tx) {
>> +		cqspi_set_dll(reg_base, f_pdata->phy_setting.rx,
>> +			      f_pdata->phy_setting.tx);
>> +		ret = cqspi_resync_dll(cqspi);
>> +		if (ret) {
>> +			f_pdata->dll_locked = false;
>> +			/* Calibration fails the point instead; otherwise stop using PHY */
>> +			if (!cqspi->phy_tuning_active) {
>> +				dev_warn(&cqspi->pdev->dev,
>> +					 "PHY DLL resync failed: %d, disabling PHY\n",
>> +					 ret);
>> +				f_pdata->use_tuned_phy = false;
>> +			}
>> +			return ret;
>> +		}
>> +		f_pdata->dll_locked = true;
>> +	}
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should dll_locked live in struct cqspi_st rather than per chip select in
> struct cqspi_flash_pdata?
> 
> CQSPI_REG_PHY_CONFIG and the PHY DLL are shared across all chip selects.
> When cqspi_resync_dll() times out, it has already cleared DLL_RESET and
> RESYNC while leaving the written rx/tx delays in CQSPI_REG_PHY_CONFIG, so
> the shared DLL is unlocked.  Clearing only the current CS's
> f_pdata->dll_locked (and leaving other CSes untouched on error in
> cqspi_phy_apply_setting()) lets another tuned CS with matching rx/tx taps
> skip cqspi_resync_dll() and run PHY reads with an unlocked DLL, risking
> silent read corruption.

Yes. v13 will track it once in struct cqspi_st and update it on every
resync, so a failed resync clears it for all chip selects. A CS will
skip the resync only when the DLL is locked and PHY_CONFIG holds that
CS's taps.

> 
> [ ... ]
> 
>> @@ -1598,25 +1727,88 @@ static int cqspi_direct_read_dma(struct cqspi_flash_pdata *f_pdata, u_char *buf,
>>   	return ret;
>>   }
>>   
>> +static bool cqspi_use_direct_read(const struct cqspi_st *cqspi, loff_t from,
>> +				  size_t len)
>> +{
>> +	return (cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
>> +	       (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE);
>> +}
>> +
>> +/* PHY reads need a direct-mode DMA transfer with 16-byte aligned bounds */
>> +static bool cqspi_phy_read_possible(const struct cqspi_st *cqspi, loff_t from,
>> +				    size_t len)
>> +{
>> +	return cqspi_use_direct_read(cqspi, from, len) && cqspi->rx_chan &&
>> +	       len >= CQSPI_PHY_MIN_DIRECT_READ_LEN &&
>> +	       IS_ALIGNED(from, 16) && IS_ALIGNED(from + len, 16);
>> +}
> 
> [Severity: High]
> Can PHY direct reads of 64 KiB or more violate the 16-byte alignment and
> minimum-length requirements on TI K3 UDMA?
> 
> cqspi_mem_ops does not cap op->data.nbytes, so a standard 64 KiB aligned
> SPI-NOR read passes len == SZ_64K straight to dmaengine_prep_dma_memcpy().
> For len >= SZ_64K, k3-udma caps alignment to 8 bytes:
> 
> drivers/dma/ti/k3-udma.c:udma_get_tr_counters() {
>      ...
> 	if (align_to > 3)
> 		align_to = 3;
> 
> realign:
> 	*tr0_cnt0 = SZ_64K - BIT(align_to);
>      ...
> 	*tr0_cnt1 = len / *tr0_cnt0;
> 	*tr1_cnt0 = len % *tr0_cnt0;
>      ...
> }
> 
> For a 64 KiB read, udma_prep_dma_memcpy() splits this into a 65528-byte TR
> ending at 0xfff8 (not 16-byte aligned) and a trailing 8-byte TR from
> src + 0xfff8 (neither 16-byte aligned nor >= CQSPI_PHY_MIN_DIRECT_READ_LEN),
> risking corrupted reads or bus stalls.  PHY direct reads need to be capped
> below SZ_64K or split into 16-byte-aligned chunks under SZ_64K.

The split is right, but the TRs of one memcpy are contiguous, so the
controller sees a single sequential read, and cqspi_phy_read_possible()
checks the bounds of that read. I verified this on AM62Px SK (8D-8D-8D,
166 MHz) with 200 passes of a 16 MiB readback for each read size:
65536, 65520, 131056, 196592, 327648, 1M and 4M. All passes matched.
Splitting reads below 64 KiB costs about 14% throughput, so v13 will
keep one transfer per read.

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
>> +
>> +	if (!cqspi->rx_chan || !virt_addr_valid(buf))
>> +		memcpy_fromio(buf, cqspi->ahb_base + from, len);
>> +	else
>> +		ret = cqspi_direct_read_dma(f_pdata, buf, from, len);
>> +
>> +	if (reclock)
>> +		cqspi_configure(f_pdata, configured_sclk);
>> +
>> +	return ret;
>> +}
> 
> [Severity: High]
> Can the AHB direct read here reorder ahead of the posted APB register
> writes in cqspi_configure()?

Yes. v13 will drop cqspi_direct_read_fallback() and decide whether to
use the PHY before the single cqspi_configure() call, so that the clock
is set before cqspi_read_setup(), whose register read-back orders it
ahead of the DAC access.

> 
> cqspi_read_setup() has already run, and cqspi_configure() ends with an
> unflushed writel() in cqspi_controller_enable(cqspi, 1).  On TI K3 SoCs,
> where the APB register space and AHB DAC region sit on separate endpoints
> as described in commit 1ad55767e77a ("spi: cadence-quadspi: Flush posted
> register writes before DAC access"), the immediate memcpy_fromio() or
> cqspi_direct_read_dma() can execute while the controller is still disabled
> or still clocked at post_config_max_speed_hz without PHY.
> 
> Also, neither cqspi_configure() call here nor the indirect-mode fallback in
> cqspi_read() waits for cqspi_wait_idle() before disabling the controller,
> which can race with a still-draining DAC burst after the read or after a
> DMA timeout.  Finally, when this fallback runs after a DLL lock failure
> cleared f_pdata->use_tuned_phy, the trailing cqspi_configure() still
> restores post_config_max_speed_hz even though the PHY is now disabled.

Both reclocks will go away, so cqspi_configure() will run only at the
start of an op, as it did before this series. After a DLL lock failure,
the op will be served untuned at the base rate.

> 
> [ ... ]
> 
>> @@ -1647,22 +1843,32 @@ static int cqspi_mem_process(struct spi_mem *mem, const struct spi_mem_op *op)
>>   {
>>   	struct cqspi_st *cqspi = spi_controller_get_devdata(mem->spi->controller);
>>   	struct cqspi_flash_pdata *f_pdata;
>> -
>> -	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
>> -	cqspi_configure(f_pdata, op->max_freq);
>> -
>> -	if (op->data.dir == SPI_MEM_DATA_IN && op->data.buf.in) {
>> +	unsigned long sclk = op->max_freq;
>> +	bool is_read = op->data.dir == SPI_MEM_DATA_IN && op->data.buf.in;
>>   	/*
>>   	 * Performing reads in DAC mode forces to read minimum 4 bytes
>>   	 * which is unsupported on some flash devices during register
>>   	 * reads, prefer STIG mode for such small reads.
>>   	 */
>> -		if (!op->addr.nbytes ||
>> -		    (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
>> -		     !cqspi->disable_stig_mode))
>> +	bool use_stig = is_read &&
>> +			(!op->addr.nbytes ||
>> +			 (op->data.nbytes <= CQSPI_STIG_DATA_LEN_MAX &&
>> +			  !cqspi->disable_stig_mode));
>> +
>> +	f_pdata = &cqspi->f_pdata[spi_get_chipselect(mem->spi, 0)];
>> +
>> +	/* Tuning inactive, or STIG (no PHY handling of its own): use safe rate. */
>> +	if (sclk == mem->spi->post_config_max_speed_hz &&
>> +	    (!f_pdata->use_tuned_phy || use_stig))
>> +		sclk = mem->spi->max_speed_hz;
>> +
>> +	cqspi_configure(f_pdata, sclk);
> 
> [Severity: Medium]
> Does clocking up to post_config_max_speed_hz here before checking PHY
> eligibility cause two controller disable/reconfigure/re-enable cycles on
> every indirect or fallback read?

The same change fixes this: PHY eligibility will be check up front,
and there will be no trailing reclock, so non-PHY ops stay at the base
rate.

Regards,
Santhosh.



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
