Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EC1606A31F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=McY/ml3G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AMnMzivq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KdeOt65p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CWbjYWuu7Lmoib16ywhsG72kHaq0GGUHN2hLZcfBDng=; b=McY/ml3GCT4q8l0RKJIli1KF5Y
	BWc+gtYzfp998Yr9hE0ZB9KUjSUUkVrV0BE1ddbiHrRfx78KvnV95Z/VmfsJU5OAhARs3329Fvrr6
	EIdLPxqwinZ7yVs+OMQQBjNH1emKVRYn8OzFxUCQxdWqGlYQEwPTQCTc+z05H6+1lKJF6AUUTtHBt
	n1BsDE+cjjRqBRwDNEYdEsORmHOjkQiuSW64Z7bl8kx8V3k2DMDzMs8HPUXervchwafLIRqZJpb4y
	Yj6AAmsN+0XziTY35B8BD8o/8gdPL9hHU/VKE7tzr3OT03mGHgagnHDPspzTweSzZ/PISN/4q16aA
	wrDk/2GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7iU-00000006rFK-1o2k;
	Thu, 31 Dec 2026 04:24:42 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7iR-00000006rEh-35pH
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:24:41 +0000
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV3a7dB1150687;
	Wed, 30 Dec 2026 22:24:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ
	7k=; b=AMnMzivqJk9tZhmJmnZy9XZDNnI2UQIaRZj7/TPozjzIusgIorSc3KJ5t
	P7zVnHzR3aiZbgrWhpI/FDvDr8v4Wvi1PZN5kJbqGjX2cLmd0nhis/Bd+++Tjjax
	ZxQ9UPQ7ZXPhw2mnqJVzfYvi55a7LpGvDniEykjgQk5fIu0j8mvd5m1eZ2o3MBxS
	LOfIYe8DmtsnREwJ4pf9SzRgZQO1j4qiLGrBjys6rZ9e/cPCRzgHBLO8JYbgQYc2
	G65jsNK1uEQc6P4Q1HfKZfG37yDMhJtJoiV20Ohgk+sDipCQnakA9TlvCDB84Npi
	txwPRc/KdhftrXwycNZZ0S4RjFXdA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011036.outbound.protection.outlook.com [40.93.194.36])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q05bu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=keK8+cATQ9iEshtNOB5XiI7He1uNraA5VJL2LszWGKlItTYB2ZDqeogkNYXdhM6P62zIWtF6oB7IlQGffZ6sV6fjWwkySJOrz5QOZau3I+w7m3d+m9W8bH+Q37ATQtH/03BGsYLVk1JZi37cdm1T+C1Sbmr1AvITOXn7/K1s5inOsU4IshLH5mqlrUvJGeMkHM9kye9E4d2jBQwZM+IZTWGy+ZnWXp3xRJNpnYi/jb2iIOuoHg5AG6F3LuGkgUiIy2Slvh7ceUHDg58TWkRAe2i1edmeBmKsRj0S7itSIkl3/mxlTrnZryX7NXY9njQ2CuGok0/012eBHY+WA5D9vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ7k=;
 b=uWpzympqN/FQ2xP6hYixc3r0XWc6+Cpbmgh3cnR9XpkAAJNr6Y63BMJL30DUjMwhFS/X3kX6Dq6mKoS6nIBu9r81fuGdKP1TI4CWdb9JvwpDNwry2b3DnXyunzGYtQaj8M1erWXUHThf4KOvq3thXBQ4vui5bKwWNCBo4uSCW2klnnsraR9npx15Duq5g54PucuqUcTlrdbQWUvFAUlZ8ZphU8nVcv7VnbFAkfSeqF7dPQ/F/0U/sJAsoJvv2becjbnVMCTXktMNhWFpRrNlBPjuAyOi0y7w9jwVRru7sCOV4g23goRwuv03QU2NeO9smZ//QJ6sZENH/R0rvsfDRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tB6gGl+GHnVCUFDvJlaeQok2ln4BCD+udS7SRE8nQ7k=;
 b=KdeOt65po4reFT0wGWRB03UJWn3fE/UguANN5G8JoYXoT7Of5oCZkPSfV0EcUeGimBs/VBkZVcXXn1ctjv1ScY8fGDmu4enkTISKc5roJTxaLd2xu5pjwnqDBo4Fve8LBAzn+BIgBeMGtBR9S7pyQnGUMxxIwlEzDqYalOx4cwQ=
Received: from DM6PR02CA0222.namprd02.prod.outlook.com (2603:10b6:5:1f4::22)
 by DM3PPF35F036B4F.namprd10.prod.outlook.com (2603:10b6:f:fc00::c1e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:24:18 +0000
Received: from CY5PEPF00000E74.namprd02.prod.outlook.com
 (2603:10b6:5:1f4:cafe::5c) by DM6PR02CA0222.outlook.office365.com
 (2603:10b6:5:1f4::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:24:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY5PEPF00000E74.mail.protection.outlook.com (10.167.247.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 04:24:17 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:08 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:08 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:08 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCP3872643;
	Wed, 30 Dec 2026 22:24:02 -0600
From: Santhosh Kumar K <s-k6@ti.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
        <vigneshr@ti.com>, <pratyush@kernel.org>, <mwalle@kernel.org>,
        <takahiro.kuwano@infineon.com>, <marex@denx.de>,
        <computersforpeace@gmail.com>
CC: <linux-spi@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-mtd@lists.infradead.org>,
        <praneeth@ti.com>, <sebin.francis@ti.com>, <u-kumar1@ti.com>,
        <srikanth.boyapally@amd.com>, <m-shah@ti.com>, <s-k6@ti.com>,
        "Krzysztof
 Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v13 02/19] spi: dt-bindings: add spi-phy-pattern-partition property
Date: Thu, 31 Dec 2026 09:53:27 +0530
Message-ID: <20261231042344.2052320-3-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231042344.2052320-1-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E74:EE_|DM3PPF35F036B4F:EE_
X-MS-Office365-Filtering-Correlation-Id: 84f1c534-21e5-4ae9-687b-08df66f5ef63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|7416014|261223233116899003|22082099003|18002099003|921020|10067099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 61cJgsyaCYpFpwDb86VtO+lLJQmnuodD2GhCxWrBMXHuvvH2LdAcKOTFnFE2i7C/skAMx6THCZoHlS5vdzJzLDQ6d4GPWZ6R5nHIwkEF/XYYOf2L9omDMIUhSmmn6tKLgeReVTQYC2m60uTJw74kukmEOVhvXqmpVy7LB10Ic3v3zh977mHIJwH39LEFv6fzHJ+ZjyCr6Hdz5EPfSudeFcCzAl5AdB5lYQ6Vb54gXRB4G468ZbC8KhvRQrh44mHu6qw5ICfQxdWr+Pc48zjwSBXnrbjoCZw/1UWEAihQhuxK0GRkyGy9e87soECQKxZ51XfweV3rduHPlyTcjmJUHyiJcAzEyz2PvTl04LUv9Qv3MfgRbwlgiCD3ZDzOLIPwjZzTu/14KJOqOSLqWwmtBEJ8kLQuDqNyE/GZS81RxaGTgh8LUDIY+nQz/T8EWkkNAXpM9PWTslcoirlQLL9wLTKTZQ8BvbZEIi0Wh6R1nSYR1l9vXWdBsQ+VxJawheuKRBn0ekKQWRfjnYfSX+t83gPWB4sHj9Kgc0361jh9b4NDL4JHtbpt8SbBlW0WwSCQhKgdlrrHvug8OiZ6R4InYIdtB1nIPa+dWmeRrnXolcW7m+W6euU17Yy4Y/n2FdgjrWmBJ6ytTjgWZwlx7Nl8fDPUbKwaLg2x1hPFUW0P0fJ4ganutdN0fxDTo7psBydb88Z/wzWarHibg2mW4eFaokmcb943xqPwY3FpjtDCZDqRi4EfxnHZbBcqKv+X1iXf
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(7416014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /E3MKiuUaNKPMT387HhOOKgkzkwMw5KlJv+X3ateKl5KYtCqg33fpeAXKxbml69qCxU1ly4n7TR8TDIL4LSPWM2ETo0vHLqFXIjtPvR4nbK52+ZGaIboM6u5vkCJv9TJNLBG//BUHxg6trlkpp8YngkFC5fg9E7zLR5lqzfPNVFwqX4VzqhVUis2T0oUKIttvk6CseY/a+vuR0sYcMZgiaCcTRe01J49/G0QQA0+yREPfqc1/Xl4o/3WdYyBpe3gNgkCRifRtflxJmGDrA8KSXpW0ptzv5s0FGe35MS1xA09MaGUkc5Dj+zyv9HQ9jG0PqEfFGey85szOqeggFnwggsu8R6jzH5LGHOFXVPpYDjUJfWvnPzl4dYJjsL8lzhtQ/4qcVnEmLj+mzKzRABR5lYGK21LHuizsaYPREEzsP5kSBMlpHMDsQNDWY1mT/xX
X-Exchange-RoutingPolicyChecked: BPN0jWK7YCWucPCQSMvMlRqkheRRO+WB/Ff5DVchznboywJ9e3Qu96omnWuUPFM2xBDP4EOYIhaRK7k8XebdHsdQ/nhu7mM9PoLyinUzSgrKzOOri1lIHMLxxauSYPd/8kSjzj5/lXgstQ5nGKIfFrXV04cN0Ofnp9OcvYsTjNZlb9i8kFtJ2fojtx//o/bXimH7sbi9a2wxMkTFBy+viQ3KboTMi9nbc7ROk9ljTRY5FZQymlp7x3edBorYh5L2/8EyJsajaFC9BbfKbUjNMs1OoYYUBuuYWO1ehY6bg9PbPrjHpe6Qhr/UI0RGWslEO6+lmVQ9bbvwwGByB2PtLw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:24:17.8323
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 84f1c534-21e5-4ae9-687b-08df66f5ef63
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E74.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF35F036B4F
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b35d8f7 cx=c_pps
 a=xjw7YmzweVlW3QpdpNkTiQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8
 a=S03zC1y9aomtN7BeUG8A:9
X-Proofpoint-ORIG-GUID: 8BpSYIvudXLsdM7-gjdbp11oIA_7PnVr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX37nJhaAOswl3
 TwzNutgRZ+bsDwzB5gkJE2V4B9ZFX9JyWXwpJIiBgVq8TkbvibmQH3OBfzd5iQ5H6e75mBHUL7U
 dosY/gHVOoW48lRyg7kMkQ1unw6Tnlw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX+QBgn3y2wPfC
 yZ0EpPXciUvkONekrpMxUOI19vBS356WMhHQGTuIfBnbAprDT/ZF/cnhzsC7GldQXAGZhKVGCo7
 XUm9nVRnqcucOrmsm3TjN+7/b+Z6VS2ge/+llo1uQ7K/lIY/jh3h9bQL2++CSxK0ZDU2+e4SZ3w
 Y04e2bYfm0ekfJ0mwEy2FKg0xpU+b4fCTs741dIm8/6YQhhTpkD29rlP6Pv/gHQW+/DBKxwiFft
 dAuhTjYbpCSq9LMI8xs4yZndfJX8IlPCP8To5ABhMYn3jWZE7ymGguLWdJe7qoCxdwW633CJL+M
 t/kdPmNnGCH/87hEm7xT3vWQ279OOwFoQtk5zUCSHWMcp+3MejgQbBlsCrFo9h+0hv/GcCpWups
 uUpEwOgF86SqzGrEM0nHnH3V2a9sNJMuUCRvefYK6W8JfG7sL8Ql5ow4QgbGN8/OVbWh0y4E4KT
 FnsejLZeD4g7HIQXyeA==
X-Proofpoint-GUID: 8BpSYIvudXLsdM7-gjdbp11oIA_7PnVr
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_202440_096958_467330F3 
X-CRM114-Status: GOOD (  12.90  )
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

Add spi-phy-pattern-partition, a per-device phandle property on the
flash sub-node that allows the DT author to directly reference the
partition holding the SPI PHY tuning pattern. Used to locate the
pattern data during PHY tuning when the device cannot load the
pattern dynamically.

PHY tuning works by reading a known data pattern from the device
repeatedly while sweeping controller delay parameters until the
capture window is stable. For SPI NAND, the driver loads the pattern
into the page cache once using write-to-cache opcodes, then reads it
during the sweep. SPI NOR devices have no equivalent opcode, so the
pattern must be pre-programmed in a dedicated flash partition. One
partition per device is required to keep the procedure unambiguous
when multiple devices share a bus.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 .../devicetree/bindings/spi/cdns,qspi-nor.yaml  | 17 +++++++++++++++++
 .../bindings/spi/spi-peripheral-props.yaml      |  7 +++++++
 2 files changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
index e30840c9a321..5ba76e518005 100644
--- a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
+++ b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
@@ -226,5 +226,22 @@ examples:
             cdns,tsd2d-ns = <60>;
             cdns,tchsh-ns = <60>;
             cdns,tslch-ns = <60>;
+            spi-phy-pattern-partition = <&phy_pattern>;
+
+            partitions {
+                compatible = "fixed-partitions";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                partition@0 {
+                    label = "data";
+                    reg = <0x0 0x3fc0000>;
+                };
+
+                phy_pattern: partition@3fc0000 {
+                    label = "phy-pattern";
+                    reg = <0x3fc0000 0x40000>;
+                };
+            };
         };
     };
diff --git a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
index 036a953254ab..fefb2950f501 100644
--- a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
+++ b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
@@ -143,6 +143,13 @@ properties:
       memory is used at lower frequencies. If this property is absent,
       the DQS line, if relevant, is assumed to be wired.
 
+  spi-phy-pattern-partition:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the flash partition holding the pre-programmed SPI PHY tuning
+      pattern. Used when the device cannot load the pattern dynamically during
+      PHY tuning.
+
   stacked-memories:
     description: Several SPI memories can be wired in stacked mode.
       This basically means that either a device features several chip
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
