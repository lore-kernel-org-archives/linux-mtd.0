Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738EF606A689
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4EZL0exi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kKA0nqw/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PDtCd//A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kY83q7T6r4JIVGfH3PoIHLgWONJj4d2UZ/1hMID3k40=; b=4EZL0exinWXCmYu2ZWTkP4CcaG
	16TieeKXn5iFKAu77m/CUsgLJp/IOCHZTrmFZHPPxFaIn94L8xWwVIEZAkoEDbff1BilbECnMjLA4
	IR0Lav0uCURDr9cWswT3XjQBvVJBc5d9XZu4YyunzLOsUCaMMjCAXVApXW3O9nkp+6QauYEU0RM1D
	A+SxESpblw9IKjH2dbA/hbO2k2RNqtTEYQk8HJG4gD1/rg/+HIkIIT4ExUglPyG6qw/MEp2nkfgLD
	R6gIL/9RFizp66MUKnrssTGkXBPFig1ZAdR+k02fjTbOCVyjEnX5IRukYDeAaE8kwyT8Y39dljDRT
	bgpzaEaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7iq-00000006rSN-0j4P;
	Thu, 31 Dec 2026 04:25:04 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7il-00000006rOa-1zno
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:25:02 +0000
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUNq5rE687612;
	Wed, 30 Dec 2026 22:24:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Z7dcL3WQri7T0N60piM3mgEB06JERNTbgHgOu1i0A
	Cs=; b=kKA0nqw/GB6rWZwwgIXGyZEQDd5FGnKZbVAowLZhKe2RoPF7yzOD9z/Jo
	uT6eDd1l6xLmvbD2sUe9MFSCvIr+TjLZ7JN68e77CVKSzYvRHPUD6Hudz+Pfedzf
	wkXYAq2icULj8s7sG+91gwt3H3zuoKdwEK04pvKLKo2xGy6RVLRpmXEcZ872TxgO
	1siTiexeX3X1/zIS3N1gQvpSIxORQUIx3x/u7AET7YqyJx+LPCKhP84innxARcmz
	ko4bMADoXulxgp4MoDU1S5gxHNaC+gJe8Ox3AMDE6MxK6n168zrCQ2ZSsN15c+BR
	2Mugv96HAjk9y+NRYwbpIfNznskRw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012031.outbound.protection.outlook.com [40.93.195.31])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jwc0bgvw3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 22:24:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OW/Vv4ccjRpI9zjJOXSkcHy5zrXEkj3L7MW3vTEcckZUA0nfdZK+rWSRqrMDMua1RyGTibp95EqCVFtoDKMMJPayE8r5A9cEI8R66s/nLDbgiI1J6V7GtJIdpg2j75WFHJPjAsE/rZ0uF/s4JXUPvklSDQmEi1/G+jqCBeLuVQsQRzIfbSxo3UdVi4AZpq+J6cKqKTzSElcoeiuVJo9P8Efagan8dbzR+5DtbxjaU5/Ik7x0hyhB10/wzAxchIprqEG1JnmSOchuz2y6lHqEZa4p0Ab0Q94UEl9DFatC+OFbUchygRaMMX4aYUUhXby021bwJiqQbRZCyY1F/bQr4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7dcL3WQri7T0N60piM3mgEB06JERNTbgHgOu1i0ACs=;
 b=Mo9HE2WQpnXI6u7vIbix2h8OQabb7YnQpfDLQL6vi4HcaEEmvnRkV5LqKib+H0C6wfddOf26w5OqugYV4PrQ9Fx2ia9Dr/Y/PXcH3E9AaRoEdzQBMc1qFtUl5gvJ7tIHUcBXUUp/Sy/JPk5NK6j/Asao4MaPNIFx60XSSRHcvYR4V5ta/Ar7Ob1x16agRA7JEwtHgg+pOXUnFJFicUWdogrY/85ZhYCXHzwJIa6ApueslogVmShWgtKpTa9CX8j1yGLn9X7Pr/sPTwp4nPdNCR8ux9wlmz4I9u+k4HH5JFsW3pSenzrjupakkUCHoJcrp0eoBQYb//JI93Voqd8QMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7dcL3WQri7T0N60piM3mgEB06JERNTbgHgOu1i0ACs=;
 b=PDtCd//AKmaYT5MLPJKk4rb3MjuHDFniL2v1dJ7x4CCfK/NMHN670cndeal9DXz/KtcWOabhbPlaT/yt2HaNRC3bvbmZKaQU+EsAGn77Ffg710g8rQFHVAsh+vO4kWJf8pwyVF39roBQ6PaGq9keMvjxMPxzhgjVi27SmPhUJHw=
Received: from CH8P221CA0014.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::37)
 by SJ0PR10MB4751.namprd10.prod.outlook.com (2603:10b6:a03:2db::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:24:45 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:610:25c:cafe::84) by CH8P221CA0014.outlook.office365.com
 (2603:10b6:610:25c::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 04:24:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 04:24:44 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:33 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 22:24:32 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 22:24:32 -0600
Received: from santhoshkumark.dhcp.ti.com (santhoshkumark.dhcp.ti.com [10.24.50.21])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV4NnCT3872643;
	Wed, 30 Dec 2026 22:24:26 -0600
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
        <stable@vger.kernel.org>
Subject: [PATCH v13 06/19] spi: cadence-quadspi: reprogram CS timing on every chip-select switch
Date: Thu, 31 Dec 2026 09:53:31 +0530
Message-ID: <20261231042344.2052320-7-s-k6@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231042344.2052320-1-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|SJ0PR10MB4751:EE_
X-MS-Office365-Filtering-Correlation-Id: f553d856-bb77-4ee5-0f8e-08df66f5ff56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|261223233116899003|36860700016|82310400026|376014|7416014|22082099003|18002099003|921020|10067099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|261102123227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: q6FEvRtBYvUD0c8hTqnLkt4167bY92cy4aLfFh3mXnkfPpOXYAWzWKuG+fyUzVYl6TH9zK77BDbTdX6iMj6YJaoVbz/w+ASIIH9pnjbNoLBfmhn7E9BWR00uFdJBErvVnKEoT8638KVvRuKPloFFO8M13DWVt2hUg/78Qbf+qfIPFmcLWd8UkPK89Ag9DSf7RcsEUqHM8NOKBU49SFRSCgdadFD4Wf2peDVtcGmtzVGNpF/JNNVOejt956zdjI08qZKojYwMrCtv0YWVTO7n7f5P8L3fY3PNjQ2ZN00YSNV+IhE5p04ZhXvTEfomdVkmdwxQzOvKeIU85Xf6Bel4X533/QOQVHhgtUsdrkOPeY+a4kD0p4fa8T8irGwbj+OGxdbtI2rOO3+S1QIVvwdybyPUs5tnvZ0zdX5Lglj5R8mQBx5ei7pAks1aaSLCtBQXkm6cUqNmamo/Oh/noqV6EU0lnx748RVQM3gj4erlPAd+nQ92JHX03p3v7fzR08c1GSt8IzhqfirBVX6LCNI26I0Uv6Ej9GxsRzFOoZWOWbMCMg1bfvjI1dJp97L/ogkArWHh7vUVrCmMLOZ75snS9lyIeCZKdlMIJ2pi2JRyN0v8R7vJd51hcSY2BVToLfaEK/A3/8fnUSYKfDk4usIMlFK6+gpse6iMuG1V5w1+wxb2DE8XHb8EV+H6xQcR0SjmVTcvqF15jtj39Sf+UfhaOBxNUkvGfDEd+hqK0fUmcZjEhHR0cDUPfAZ1l0WL0oPL
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(261223233116899003)(36860700016)(82310400026)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(261102123227099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VtnoGjqvo+v+wg6zecvjY0OuTw8zd2+m/AVbcW2apo79TL+YTybsek6eXxsOY6Xa13cCI9U3xAeBoJ5eHcGhzLmWRkJYDOxSdHxiRBn0Irpd5ZieBnCmVGIuhdfynqpSzP+HzkHmA5tnOAvCT3i4oFNuFr/DDOnmP6CtVta/ARzSmBLUZTC5Ghez08Y4uhks2iNtEvuL78yeRsOAp0w3e+0Li1V/6I1v67o++VbNF3gGbvFJuyIJ3cU73U9W+Zh7wu6l0c4XtJ1pPDgWbFDZ/xdLIU9r4srtt3IijLl2ILwgdoTOp4YfOx5q3pj2yvEd3MzjuzPO8f6kiJrRtX8Hh3Z4TmEUD2ToqkD0jSJvTap9z05I0Jzv93IkChyLWzPkc3JPnJI42wL7jHzSJ77BmGXJ5Rhyp6aJ5EYZjlPS2q/ayiKNa1YstzQbNRd3qO39
X-Exchange-RoutingPolicyChecked: Rh4KfWXYFrM7X4wHbgCBApAXAodl/uAG11eTFCNCUx2Zw60Dzp8rVYWUMGVU21ToVz+7dN9kWdVwolp60/kcq1yUvRxYdHTWFeWzAlV09XYz8lcj14oCclVDgU2tQTwSTtEoqZKc4DOQyCYToJmd2An/0EpQHeTUgPeE5HONTEtz8R8yIoF9Uj2WxjTOZUxig1LMgZo2LLjcbE4GiAOdrwoFCyirkpxJrzgKGqB3dWxUNol8uH5Lgsu4pwcYuND/DEmlERwFy1d5UAfY4BESWoh/EY2CYJXpDKKa/0BTQGrjDXHEfK1gL3IOuf596IDB4KZ9eHtIva4gQ/eoOrX2vA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:24:44.5773
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f553d856-bb77-4ee5-0f8e-08df66f5ff56
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4751
X-Proofpoint-GUID: FdcBV3_8OCpkXegJQoUlQGPtQm_n00eK
X-Proofpoint-ORIG-GUID: FdcBV3_8OCpkXegJQoUlQGPtQm_n00eK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfXwAolXXa8Nyca
 uCrfpPilkogtxIV0OBJYeJGlM7Ugl0GC2yNcXwRGEikfeGVPmjhocV9A89FLL6lxQcX4uTsTC67
 axKrmqBuhBgkQVP0OwC1HNMnaNQhUHg=
X-Authority-Analysis: v=2.4 cv=ELKTQFZC c=1 sm=1 tr=0 ts=6b35d912 cx=c_pps
 a=+CNvbeBFiKBwJ3WcPfu9pA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=BcUS4bL2lVE-4vrdGTEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNyBTYWx0ZWRfX/dcx60ylAwt7
 UiWplarzQOt77qYldwmgt3VKD67QXYmVv2XwrgTiTD0QTjKTu6EKkh5hFnchqVgC4oU+hCebkB3
 x9NlFUlAvFIDpRjLTDqUtv3B8J9WFIh+MR+zW2NSFZw9EEn4UdOOB5vnhsrUIrRLNxYGN1jSZpA
 N9a1xQ3vjgvnz9zB5FAazTSokN8VQkWh4EGxnlAZjX8i11yQs3XZKV95L5z4t9Wk3pH09M+nTDT
 QfhpgIRCEnaTNLxZr4wc9CQvqNe/mn0faRbfSlO1AQPAoCK6cPvb3kMue8wlQmsfo5tESqBnBae
 s6S45Qxnsf/jv8LJOmEXT/6yGLQCarMGFGXdKNbiwoIvP6MF4tU6KfvwRheu5H4Qdn+MeYzG07X
 zbJWNsWwC2i+woNFxaGPWWGyi+7NFQHSExFLDzWd3XgJLIeWBFGmyBtplHiUiKWSboDEzqF5QOg
 zMjVqYpvQOE85gdU4qA==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_202459_634327_1E6193DD 
X-CRM114-Status: GOOD (  15.29  )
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

cqspi_configure() only reprogrammed per-device CS timing
(CQSPI_REG_DELAY) and the read-capture register when the clock frequency
changed, not when the chip-select changed. In a multi-device setup where
both devices operate at the same frequency, a CS switch leaves the
previous device's timing parameters in hardware: reads from the device
switched to are captured with the other device's read delay, which can
return wrong data, and its CS timings may be shorter than it needs.

Split the update condition: baud rate divisor is updated on clock change
only (it is frequency-derived), but the per-device delay and read-capture
registers are now updated on any CS or clock switch.

Single chip-select setups, and setups whose devices use the same timing
parameters, program the same values as before.

Fixes: 140623410536 ("mtd: spi-nor: Add driver for Cadence Quad SPI Flash Controller")
Cc: stable@vger.kernel.org
Reviewed-by: Moteen Shah <m-shah@ti.com>
Signed-off-by: Santhosh Kumar K <s-k6@ti.com>
---
 drivers/spi/spi-cadence-quadspi.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 5422d7a0940d..e0ea88a6be30 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -1303,8 +1303,9 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 	struct cqspi_st *cqspi = f_pdata->cqspi;
 	int switch_cs = (cqspi->current_cs != f_pdata->cs);
 	int switch_ck = (cqspi->sclk != sclk);
+	bool reconfigure = switch_cs || switch_ck;
 
-	if (switch_cs || switch_ck)
+	if (reconfigure)
 		cqspi_controller_enable(cqspi, 0);
 
 	/* Switch chip select. */
@@ -1313,16 +1314,23 @@ static void cqspi_configure(struct cqspi_flash_pdata *f_pdata,
 		cqspi_chipselect(f_pdata);
 	}
 
-	/* Setup baudrate divisor and delays */
+	/* Update baudrate only on clock change. */
 	if (switch_ck) {
 		cqspi->sclk = sclk;
 		cqspi_config_baudrate_div(cqspi);
+	}
+
+	/*
+	 * Reprogram per-device CS timing and read capture on any
+	 * chip-select or clock switch.
+	 */
+	if (reconfigure) {
 		cqspi_delay(f_pdata);
 		cqspi_readdata_capture(cqspi, !cqspi->rclk_en,
 				       f_pdata->read_delay);
 	}
 
-	if (switch_cs || switch_ck)
+	if (reconfigure)
 		cqspi_controller_enable(cqspi, 1);
 }
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
