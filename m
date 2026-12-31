Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176F8606A683
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfIRDUi2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IWTR9/aV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=H6+Fv4wY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DZyi1pyTU/pL+A94UPPV2cXA6lWoAuixyy4Vd0RCUNM=; b=TfIRDUi2hakao++cmDDYLDhZMe
	iwNhDcGZgqZmBM1pejBNxz5Aoq4WeQwe8YG5UjdVhH5jBE1WvcGA0/RE3AcUC4AXt0VAFabXsJ7xQ
	FgOz8x4exerRhwiB/fG7fRBJZRIrZYazQlLiZ0MQadIe4DuvqEIqNxwXw4CebCDuqV23Dbjrme+yX
	1rG2vZ0QFcb8JJ79tggyEYI8yplVfxplwnWvyYoTD07RKHD53Z79PJhOHmeh0uCL5/jcZhntdJAum
	TjVN0GcbltN94XcF77UNhFxco2Ed7dv1G63oeAIpBVAXUIHdsEhjdERMP9kj4Lt4eSytAWMMBMhkM
	xm2DKFPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7ig-00000006rLG-3M84;
	Thu, 31 Dec 2026 04:24:54 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7ie-00000006rIe-0dpH
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:24:53 +0000
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUJjaYO242188;
	Wed, 30 Dec 2026 22:24:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1k5r7H+IkJbcstsS+baQ3SCj62FWx2vnDgUQ2Q766
	T0=; b=IWTR9/aVwy2Ua9YThbT44vUU0TCDJp0WAg9Gtn96975pMaKTlnB6kMJcl
	KQ7UA9euv/+LjwuF8Gcoa7QfPuOHmzB8IaPLnObxPeoASzCun9E4LwtIk/p2S/aa
	XL5NEivcoHE/UqXtPk5TInRMHAoJ78XBmmWyXvHRYN9gWzdThgL0RwGVGTBg+QzS
	yxmKBXL1nrCCTMw/ksoQsHIsoVFM/Tyn2VXyIxROB8z+Z6ZlUFOUvjFbbiS42+gN
	JVd038B5ww86RFaGsQ9a3xe6oK+QVhfhtCEdhY9bdwHrHlBIbd6KH+qrgDVjceMJ
	RadIrPYAGJjWkWIKrd+aZmioHe3ug==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010050.outbound.protection.outlook.com [52.101.56.50])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jw1je3fsb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:43 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oF6r2vICTQQZZoiguHlj4+0zTRptiHf7sxBOnKPEvCrj2XEVPq9XoeM0xvdLLbjb3613MQk6aS3zLzC2WHYxY5+wKnRSWhXI8h8OSOl7IyTmarJ1qqyB4oDBNhhLAAxsqTsJEO3e9M+Zx8msun4wuGtmoQevdEIUoRc3EkOg2EjjC8AE1OS4Hx5v8zDNz5KxYN6UcxSxawmS7t6EXeMuEQdK5CejnVduZrQZB4ILaySZRQPR04EGQqQZmsbdDKgSKMg2Foj5i3S3Y9Eb/cQeMyBtwstnoDUI0FhL8XHB9+ebnB1Li+3WMT8HLpX63OIwGc1HsJUiK+LB0GjZOo8ePw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1k5r7H+IkJbcstsS+baQ3SCj62FWx2vnDgUQ2Q766T0=;
 b=d/zHH73vrCp9bVA/34Kd0X49FJyegDQ6DjWbJEbZ9fP8j/KkQ3uf29D7Pm0+Bh5Q1HtOovMFOh+oqjh75q6pbwbySXdq7rnhewg6gqcF5O35bjF9iHbIoNrnqTdp0hwDojsF0Ufif9XLv9L7k24pSElT2TYApAk5+c+zRRBmU5y4cGjbOHlABiNcAoxNvDwOAE8ADfv+ofE4XryUAC1vnt+4P1IOZzmK8HVOUZStlvZkY43JTfeTDPGwguPRQ14xq+FZqXivoM8J/4VTcnQXbP1rXEHayuuM+s6pxkL6X8NyRxotFEUSA5DCxdvj/ZF5lTxpW4YG/ZVVdbdqslk6pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1k5r7H+IkJbcstsS+baQ3SCj62FWx2vnDgUQ2Q766T0=;
 b=H6+Fv4wYf5R/FD/U3nxgN6y1H9x7nf74RhEJrJ8y+CJY96oFXy6ujFtvQN6inAbOlovUJIptH5niTi0u7tU7D8+GMMjovLbJKYRnEQga9mjBIxM76RVb/N2Nxne9kzkiXxrwwIk82QJ0JL2ncBroX0leTukUwVW8AvIpTU4wgkE=
Received: from DSSP220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:3d3::13) by
 CO1PR10MB4482.namprd10.prod.outlook.com (2603:10b6:303:99::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 04:24:38 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:8:3d3:cafe::2) by DSSP220CA0005.outlook.office365.com
 (2603:10b6:8:3d3::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:24:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DS2PEPF00007108.mail.protection.outlook.com (10.167.23.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 04:24:36 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:02 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:02 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:02 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCO3872643;
	Wed, 30 Dec 2026 22:23:56 -0600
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
Subject: [PATCH v13 01/19] spi: dt-bindings: add spi-max-post-config-frequency-hz property
Date: Thu, 31 Dec 2026 09:53:26 +0530
Message-ID: <20261231042344.2052320-2-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231042344.2052320-1-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|CO1PR10MB4482:EE_
X-MS-Office365-Filtering-Correlation-Id: 1145fb83-d8bb-4405-045c-08df66f5fa6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|82310400026|261223233116899003|36860700016|1800799024|23010399003|56012099006|6133799003|921020|22082099003|18002099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|261026121527099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: fQPUfMNjihXlPDLxMWiUVwJ8VLSB0frpoOe741nmJAiCkrr5i6KyOQX+mJikf1exg7DCJfCPofrPgD5nE3+AIsVpZS52gc82BEQZLikV5pO7t0Xm0uQ5COhL6XeO3E+aOkYdHHQ+JTdHvBbWWNOwB2D8qc5fjXIvtMz6TqikXGOd+L5uPAF1WD9HHobQx6Kq2GeAiQWiBwkVB5FYtbAdHl9p63LOCQTlm/eAcfrbXwxHuoeEgFXl+02w9d0YfLsDskhjbazTjXBwp6TzSJiWeAeesxFRqvbG/RqTyeJGNT7LrBrFQWeA6Fe0P6LTUlNNONBnAdbmUgJ01+62ZZlUOVhhEsfW+Vm8JeccJdOxf0/gVERXIgYBFuZEU+K9GlNYKEYT2r3ywdNOvSNcYZkzvuvtU5YI1ycjH8hTu0hT6uCM3VBiW2FB+7Cr0cCpFH2SJ2VCD9qdflJP3HyY7xBUKUyTxon4XP7hOC9dcbYilXGLfINi8rfmGFRSopVEzzzM1rl40TQgkty19qUBbnDFJrHpvet+Eg3ojRomKLy99EqC3XsQ+vxkTjWHPeMstoP1wKZmB6Ha1bTkhUWNPDsX97z9lRo9jfT9mTuo/KEnJsJ4jzp/41BT8j4s++napceJuqDgrXVdK73qo9HOa6QJKFGgoqNtkQmfElmTJ94+C3ft8zFkCRWf18KMtTGN5i5AYw1LgVgPYpjnNRY8BULENZZjfh3RmWpzh2Zbg+n8xexOrMNlMJalUwsbsGmilEw3
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2TJPsibfrHTEJXzCcCfy+Q0Nd6ayyHZcDahE2YASwtBQYaAeUg0rY2c/LVvvtHGrcdBIPTJmN8h3BNAhMylD01Qb6/gLCUw6KwC4dalDIxHbEMx8WcnznHek4KDKmdDql70bZs9MFm36u6fvNjF0UC4CDWemlvxlp7IeUvkz1pkbSmKtOiMoeh7THh8hKqXw+/ft1bMjmKxpQFjiJElbvzNQoaEjXVXRgErjyo7hcYj2LjDnkBel6oFMAFSeD715RyNU1fe1dLC8pg7FfYS+XWizIVHs4XPG5v40Fk+sOl5r6vpns5TF2A7I0cCKDRIgwaR3dKNuZKxvCXLW6HvO8g1IblNwkDbTvIt+Dy/qMGACnKPtqQ6giGJ5VDo4MluDpIkSot3lxlVqwc0kK+/3NqcTCJci2whIZtv7uxStldLsecZQxpz8BBqy+z9gxDK/
X-Exchange-RoutingPolicyChecked: V/EbfftxovBO0t/kAKPjQhJeB293NhItciqxu9YeafCDFKGqbVrjxiMVfg5q4PUDiLaGaBWKRm8Ewx45OKO1O9sryu7VGczDVYEauX3L9mpmko8Mb3rR9qDoQJpm6iKKf5i+90eSiTKr8JRR3FHPogq6ha7EE43Tcx1LVUxnfuVG2DcdzgIaXXM0rDAyOBfbwI2DifwjvfPODSc79YJ+X9kFT7TLiTug/xbmmlbZIWtyDXvifzWE04g9eA+8xLsabYWHpW9yETZQt2DQKb8Lm8mExYMQ5ywJaIvBcrsli3xm2B4oHNOCIS+kMAF+4IZn8dYud+xecYEzrT+DeTGyNQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:24:36.3155
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1145fb83-d8bb-4405-045c-08df66f5fa6b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4482
X-Proofpoint-ORIG-GUID: O6wCvavhT9DYhP3q_0ON5tShBD_9C25V
X-Proofpoint-GUID: O6wCvavhT9DYhP3q_0ON5tShBD_9C25V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX1ATkmkwX4mrS
 LSp8Of6oHYKCOfxgBJApShdgIrl3MqLAZUatsFU0FMB3wf726vC35pF4lEZApeqlt1ZPaB1BVmF
 s15i2EJPpr2cJ2Ada3vQ7jQ75QovdNE=
X-Authority-Analysis: v=2.4 cv=VeVir1p9 c=1 sm=1 tr=0 ts=6b35d90b cx=c_pps
 a=9FhzUGQqNQs6ZJfz/MkW+g==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=yq2DIpI3RgEP_g99gr0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX3HsDEVGVymor
 B06wt9H/detR+/vtmE2I8gpPJbLuk4K1DtasWgs1HQIwUawwgVS1PaS+eTry99bmLk0v310aCa5
 BROBDuaZhehpBtOGDnF4MDKqPccJeOLueMfA5SkpIVdt9rB2PAJ2CKcLboNbVvYuklnEiePrAPO
 GPdOundxdBSTYBvZzOuNzfAEfUKmSEX396s8ucoIDV1RPtQN4X9u02uNYBBQpl8+fgq9gi65Ci4
 xPN/csN5lJDdOmI+w5dYROMAkx5byKuIv8UYO/h1owxqZOUqpfPqNK8T8hAlTwkjCywlGukoBE0
 DwtGCEX/xCgFmXp+9cW6RJ8I71g/1NUUCulbt+sfqn5pCywLiPEyvNFdVd1NOjV+Rzu69uSbA/p
 xxzS3fFM/sq0t8mlMDI6Jj3x2ZN8rdz+WMprKAQyUI7+LMNFsrC7YSqk05Iapi08W/q44Hto+7U
 8kO4sw+DDyOieQ5R/RA==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_202452_315511_B9C1826F 
X-CRM114-Status: GOOD (  10.01  )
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

Add spi-max-post-config-frequency-hz, a generic property for SPI
peripherals that operate at two distinct clock rates: a conservative
rate always reachable without controller configuration, and a higher
rate achievable only after controller-side configuration.

spi-max-frequency remains the conservative pre-configuration rate and
spi-max-post-config-frequency-hz gives the higher post-configuration
target, which must be greater than it. The property therefore requires
spi-max-frequency.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 .../devicetree/bindings/spi/spi-peripheral-props.yaml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
index 8a6288e6b20b..036a953254ab 100644
--- a/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
+++ b/Documentation/devicetree/bindings/spi/spi-peripheral-props.yaml
@@ -45,6 +45,14 @@ properties:
     description:
       Maximum SPI clocking speed of the device in Hz.
 
+  spi-max-post-config-frequency-hz:
+    maxItems: 1
+    description:
+      Maximum SPI clock frequency in Hz achievable after controller-side
+      configuration, such as PHY calibration. Must be greater than
+      spi-max-frequency, which remains the rate used before that
+      configuration.
+
   spi-cs-setup-delay-ns:
     description:
       Delay in nanoseconds to be introduced by the controller after CS is
@@ -173,6 +181,9 @@ properties:
       Only for STM32H7, (Master Inter-Data Idleness) minimum time
       delay in nanoseconds inserted between two consecutive data frames.
 
+dependencies:
+  spi-max-post-config-frequency-hz: [ spi-max-frequency ]
+
 # The controller specific properties go here.
 allOf:
   - $ref: arm,pl022-peripheral-props.yaml#
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
