Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4AB606A683
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Oqu3ZAL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=khALbk/M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U3uBT4UX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/FA+ntWD6PB+UI2AD2Wwry2zCR84rbAFwxPPjIH7IRk=; b=2Oqu3ZALw51ajDFMOwCo5UnEnH
	GsqSocv+Qfdm95UaFPPLZp00CWxGnqd+R31dlZ/io2YE0T7Mf/6oqGw3MF/nr6GX1mSBhMG9rlMA3
	6Kty/5hXW2i0oEDqtu9Pm6IL5EDygg4k4ROVqtqwp9YyYd5UoWFXrKWEh2rCVGFAWO2C7nBm3ql8l
	x9+3WIuLnW/IEAl007wle46dNNbFb/kf3auGdLCJ2DaMUoz1QhdqUuMskBXRlV0ZtHZqymWK/rLQO
	oiZagalTPaAaoqFk6J9xfroX/uZ0peUcqnmnTt5HvdlXYpiZi9sAjN6ShK0iKbPrcgcg/xDXnmoml
	+fXrlJrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7jf-00000006s2b-2AmQ;
	Thu, 31 Dec 2026 04:25:55 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7jc-00000006s0n-218d
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:25:53 +0000
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUNqt00688863;
	Wed, 30 Dec 2026 22:25:41 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=r57E9ALO8qfM3j4aGd45bibqvMYLTLra6JA/MAFIE
	E4=; b=khALbk/MFiv3y/bvhDfvqo8FCl2V0MSR2P4lr7+n+OkU3jyLe7Kw9Fujr
	l90TZTtq+Z8Xwsafh5nVpo/zpj7SKxOak2IWhQWhRr6nTaa9rdnUb5FP9yxc9SCr
	5ki7Xcwffai1j/MIAJelJ+P726iDe9eiR4yVfb7v1oj4iyRhxMH9YjHV/1yAuwZc
	i+ssVt25TgkMhiOfwmDpyB1WZeR79ahb944XbRmWDeCe85Zp90PsDUExRyNUKRJ+
	qHH1B97bQMP7pbeHx1c5pHDq3Ch0vkVb22loRiRfTLW9j+jLUGzTjIPlYl8aRJba
	434GPJEyMSFmZ++XgWE0oRrY0wq2w==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012059.outbound.protection.outlook.com [52.101.43.59])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jwc0bgw1f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:25:41 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FeSah8PhJ7V4YQFTEb7uVDgb11ccnJvM1wh4yRfHedF9FCEj/rDKJDk1T/h6G/11LMcEs563XbsLcqisM2BB+Bp9Cyq1EapYhihYnx5RhfA+2vOtBVmbYg1PDZI6AoTt/YgZasb2DMVZ0346S92lcpaOyhNB6jpBBX/ORiTKBKq++XWOrPUvA0APBwUSw7VpTBEgRSmtjME6pYzrYuFH1qTNq4v2aAXGx+8UoOHUwnbCsXEju1QI0+5+OBz2MQchCHs0L02Itk8pH+OSZOxkf1UN5V0qIdFl6o9NOcIhQSJsiHsZhLEnrYzb8ctejR2lvE314Eix8wp8ZYaOiTzj9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r57E9ALO8qfM3j4aGd45bibqvMYLTLra6JA/MAFIEE4=;
 b=QyuJqdcsDibFujbFT6KLY5Miu78I/GJLdLZOwWo7w+MR7JQWfGXEPm92+bXzbpa/wkkwmkgBz8iwAoGholraKyDzRVjPvXSsEyMKkcEPShGYRe/SCtEbuvbgxkOjL8L5GqouJEJdml2lpK1JXqeF8lQOQHoXALABmV4KN7vEgaSQi1IQ8Gr+2AY1lj4/PPRRUf1NJCLy6zr7dLm3MH39QxqJN96H9mDO/aUas2qF6CDDd0OU1/l7dN7AdUtccbhusDB5HfjSnPHKaSZzd2qVPrdK7oyrOLdsN02YQBm2tgTcDRupy0BtsRdh99TzVt7kvx0gq10CbNq7hfBaQwBiig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r57E9ALO8qfM3j4aGd45bibqvMYLTLra6JA/MAFIEE4=;
 b=U3uBT4UXRloxT0gEQNmWtaLPFhUS+/Z7lmG/WZgmtSuqeIiL8AvqFKrfeDFKY+wHxRgoUDnJCCAk6Pk/cQUpjsY7jto7CmfEQWk8o+zoy3U6qFkz6j61zfJuJL4IJe7WT4PV4qinu0ZLpHiJXDAkKZUktFK3LxI5h1DDZF58qh0=
Received: from PH0P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::35)
 by DSVPR10MB997821.namprd10.prod.outlook.com (2603:10b6:8:383::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:25:36 +0000
Received: from CY8PEPF00000059.namprd21.prod.outlook.com
 (2603:10b6:510:d3:cafe::87) by PH0P220CA0012.outlook.office365.com
 (2603:10b6:510:d3::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:25:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF00000059.mail.protection.outlook.com (10.167.247.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 31 Dec 2026 04:25:34 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:03 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:25:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:25:03 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCY3872643;
	Wed, 30 Dec 2026 22:24:57 -0600
From: Santhosh Kumar K <s-k6@ti.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
        <vigneshr@ti.com>, <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <marex@denx.de>,
        <computersforpeace@gmail.com>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>
Subject: [PATCH v13 11/19] spi: cadence-quadspi: refactor direct read path for PHY support
Date: Thu, 31 Dec 2026 09:53:36 +0530
Message-ID: <20261231042344.2052320-12-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231042344.2052320-1-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000059:EE_|DSVPR10MB997821:EE_
X-MS-Office365-Filtering-Correlation-Id: 11ed6ebd-42d1-4eb0-f88e-08df66f61d4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|82310400026|376014|7416014|23010399003|1800799024|36860700016|56012099006|6133799003|3023799007|921020|22082099003|18002099003|261021130227099003|261021133027099003|261022105027099003|261021121427099003|261022113327099003|261021123027099003|261022115727099003|261022075727099003|261021135927099003|261102123227099003|261028144727099003|261026121527099003|261009223027099003|261009221227099003|261026140227099003|261026130827099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: j+Svg4/o9ocBoHmOJC6G8yfOOp3qcEG0lDwOdTQFlOCj8Xk+9AhD5ShN/UTwzSQRe0iKWu37dpRZoj3TgL1vZ2YXBvcagtYhWx+YYLc6n4/rVldFWenA+Q598p5uDXh6z6tJbITmbo0P6vUMGcpxQfaBwrtdbfKwaHjZJFJY++LZFPLTUGCgXjpiwMmOSvMpFizwys+wGP/F1PnTv6qRpNpMx7/jG/1dTGiQVta+TbmZ8vMZ3oabLf8WPKo3+rZkRwsM7h15IS4iWOOL7W+DxQFpwLavKiky/ezvD3PRULRoV/iYF0xxk3GWDmgYN+tSJiV4xagr0TNcebRMPhXoUfIcvOTVV4d9Oj7/ejpkC08m9+EEC1eB6sdeNv1qL3zcgT6Ir2b3qUjXDjwZ4N/8Yk6tQ1Qm8Hxhmhqbw51FSGNYeIM9kKXjKw26hMTaToaPzHw0KKhnrSlWrSOwZEmtspQue92rUzXWYkIAghaM78IBJhpAl637L1bmjPV/3C+hff9vbjEUi6AMfThpFu3z+qUQIlw6uTiIZ4DbJ9B8DFYrEAQd7/rxLN/4l70iCWrr7/fx0HerH5FKizhMNHy+rh3SN+GPJRFt1ZdAtIr9QxytcOsA9LeZmNtoueQk1hcunrT14zZvJjiLthmzER/SupPyiRmT73mjBxH/Ot/jDY5qUMuvqVB47ow9Wa+e/fsxVCH21ZbE1l49pdXf/ZBo1NFCDx1PZkN05BmsCNHXbvtllzfoSqjNgohT8gvOELTT
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(376014)(7416014)(23010399003)(1800799024)(36860700016)(56012099006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261021130227099003)(261021133027099003)(261022105027099003)(261021121427099003)(261022113327099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021135927099003)(261102123227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261009221227099003)(261026140227099003)(261026130827099003)(261026135527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Yp2cw8Ss7OuUs6OaOSgafybkqHdbMOeBU+PXTjHfZKYgk27RG+5S0brfzaqz2iqQbhGyolmtHnIdhz6SIAujJqmQC46QxD1RfJbemPoDGJRFVX51loS9lEP46TOC9aRaGZknyDfWg/gg8eCgumSSEw3yOYdze44kTcyeOlFw0MGTXSyLnldsrJ6U9pPDA3PPVsX4swyNlGoGNwQkKv12Prfk0968kNvvdWOPLhnICXK2ZGh/mZMxcVd/d4MzPNOH7Wh2mbly1amC6HehMktuFdOO+gyQUPGEDLslxZrTk8P3oMuR3HaYZz3/EWbLzELczVoqYW9akHSAKtxePJGXN+2QaY0jLmafRqmHNmG8Upus/7MadbJCFV5RNoxZyn09qc+tF/2nSBaAvt+oY2zEKmsy6mSg9lIe8yKuJc5LBqow6QxitwPlLY8aAE5WfM42
X-Exchange-RoutingPolicyChecked: IMliH/edTWcDXWaVctAkpxZY5KayKJf4mkE6bOS1pqD2hnAOzY3lLW4jVgbh4E3qFaJHbo1Eveju2tYpz/nrfzClL+GL1xwzr2fEYH++kqdMROYqs8tEG/WHDPQOve6WN0aj5OpDLUBqdGzRM+S4DqvT7nklE/22ZA0as4rhAGvoljwhvSqMMorFfO6hHJ6BQOiyQysXIYLmaNRP6E+6q8N+VReogu8aCbd2Hvl8NX2AMmNIW+o0wecwzh8H872nyZzCUhLvJ+vVb6/wYKrJh6DqBAxQlWdd4CyZwgs2CYBos41v0C9EHnQUejOR0Y+3wfUuVV4xtBGxJ9zWvb9snQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:25:34.8535
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11ed6ebd-42d1-4eb0-f88e-08df66f61d4c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000059.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR10MB997821
X-Proofpoint-GUID: lb6bJwG-IbbXAEu6499y0GgqgqMuMlCN
X-Proofpoint-ORIG-GUID: lb6bJwG-IbbXAEu6499y0GgqgqMuMlCN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXxxBTtYkprGEP
 xDZ2THqo67hLDxjuu+Bh/XB4vy5JHLVDu9n/3m4mey7y1vihURpVohnYRBSAvi5o+f4ulUI4+LG
 tUJJKE0tASIN0lp/0Vff6JwjsTxF/xE=
X-Authority-Analysis: v=2.4 cv=ELKTQFZC c=1 sm=1 tr=0 ts=6b35d945 cx=c_pps
 a=tVU0SsWZS/EEg8/MReKahA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=bGN6hrxdWNc46Vkv6lcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX0Yg9oKsdyh5V
 skA3SsnUP6/JtLK9s5aldDOXr8Vay3Vf3Cu2NygV67m7xOQkUgZ/tvKJ6Lt69ep68TZARUh8cz4
 Ym/569/0fdQbApb0UvdMa2zYV7wddo7OlUPU80RKOVWoS7TS2eaN5megVy/v9mUWSZs16w+1Crk
 LSqKK6xm9zqR9tbfsKvNgqebXJ3/PPksjZXaluzoI9f7lQI0atxSibDuOhpztluk06Txo1wQC5w
 RyEmez8LZklX4Q7I9FBovbPsxQBQVAC3TmQILk7xFOG4ZWSF2Glbcfdea4SWglyuxpdk8h0LsOJ
 rhxKcR6LIHVORZdpRjbwtwHfCNRgzYPGC7R9m7o0aK/UyLfbE/Wg+K3/DF+kMHzVPM0X4XfwDRZ
 uSGPRwYNoPzalBMIoWsLEnelQV4Uq3k3uQVvcJNom9SaVMSjdAvMLRc1zPPm9rzp+xhKBmmeRhR
 NNs/Dh0XfQT5i8yWFeg==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_202552_640639_85870917 
X-CRM114-Status: GOOD (  14.83  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract the DMA transfer code from cqspi_direct_read_execute() into a
new cqspi_direct_read_dma() helper.

Change cqspi_direct_read_execute() to take the spi_mem_op instead of
separate buf/from/len parameters, as cqspi_read() already does.

No functional change.

Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 89b1b0ab00a1..9a32384ffd88 100644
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
@@ -1603,6 +1598,22 @@ static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
 	return ret;
 }
 
+static int cqspi_direct_read_execute(struct cqspi_flash_pdata *f_pdata,
+				     const struct spi_mem_op *op)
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
 			  const struct spi_mem_op *op)
 {
@@ -1620,7 +1631,7 @@ static ssize_t cqspi_read(struct cqspi_flash_pdata *f_pdata,
 
 	if ((cqspi->use_direct_mode && ((from + len) <= cqspi->ahb_size)) ||
 	    (cqspi->ddata && cqspi->ddata->quirks & CQSPI_NO_INDIRECT_MODE))
-		return cqspi_direct_read_execute(f_pdata, buf, from, len);
+		return cqspi_direct_read_execute(f_pdata, op);
 
 	if (cqspi->use_dma_read && ddata && ddata->indirect_read_dma &&
 	    virt_addr_valid(buf) && ((dma_align & CQSPI_DMA_UNALIGN) == 0))
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
