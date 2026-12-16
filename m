Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDA3606A324
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 02:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NijK99YC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=aRpujYma;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=iuVOUMYQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EVIJ7ix7lomtJ0Nfobs7sWaxZB5Yvn+oSYQlhFA2nQ8=; b=NijK99YC+En2dF8Ti1l55Y9xno
	gT3+ZSkRRNUQq143Yq390JXUGcI3SuPprIlSNFwVXgufE3AqwD5dfPGitddDYdtPKFNbAfDkhSACB
	+HZq6eM0usjDzvEMQNl9ASAFgqsSYD9VmQ19eDurXkGW6iFHsXXBrgpC8x4cf9VdSEA6OyFnsP1N7
	f5qI5rg/XZB8RkyS1AT14RBD8obYdvVGA+2hpAypSEH5tDMJ1YVx6oEVR7jjHt3bf9TiDiJKiyzH4
	tNOK+HwVzl10TzLcB++ksTwb5PROR2WxMH3h8HEbSfOkyOlh84UbYSoHEfFnHdyJuSXS+zs6IKbfB
	VHUjREaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdei4-0000000C5y3-3Nbb;
	Wed, 16 Dec 2026 02:25:40 +0000
Received: from smtp14.infineon.com ([2a00:18f0:1e00:4::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdei1-0000000C5uF-10fS
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 02:25:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797387937; x=1828923937;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
  b=aRpujYmaqnp5wEwOpTOjxPR7aBgF7fNDS3inUkf+kqnD4eqsGMiz5/48
   /5fXolkjnocYd/xLf/pck2GzBTrLJz3Zhst/Rx0zYxWy+//5ID5oAShxd
   th7NtdMpivLAfg8S629aL4GtSevhiMPWcYeAsmgobw+v69RBHsNnbfDrh
   4=;
X-CSE-ConnectionGUID: 8eDg/X97Q/+OJWbVQVDY4A==
X-CSE-MsgGUID: sLlPK3yyQlWOm0TgXG8rxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="160820692"
X-IronPort-AV: E=Sophos;i="6.29,104,1794870000"; 
   d="scan'208";a="160820692"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
  by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:25:32 +0100
Received: from MUCSE813.infineon.com (172.23.29.39) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:25:32 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE813.infineon.com
 (172.23.29.39) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:25:31 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 03:25:31 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.97) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:25:31 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UuPZ8GcMMfVCbGmGgO97yke8cSlowgYZ237P9Tz7ms6PjVfjESI1aX+ZZEstjhgbgcI6sYYK8K/sQ8XN9/0Dz3vCeGxePgGPKpeputtNcNSUe97+7/KeNMcpv0ENN7Lkai4zbxXJHGaAhxZOMhIX/5PJ/IYlmpmT4L/D7Z913WznR+cz+Bm9jFYKdKxfWxL4ejH8wecGjWcRYPWw+VtdNxg7h9DZiLPh+sdl3LFOIF40N80xscVOlSsrqVQhWaPFtkg0ACWdaAagJLGSTLxl3ttoy0w5PpcA95+KwMsr+vdzVuWGYOSV3/uyO2+vDzflmfdqwDqDogib8l/u3ve7sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
 b=ZAzZbXUG1w9vSl5xMup62aXQAbI4SJNfQ9i1vbOiBiAGw7WlClKywC2pxgB/CJZED8t8voZ1fPE9e2lSlx8t3EBKsfSpsBovbSuQFQBBrTckv/9U7y8lkP2a0DihxwhSiJI0mAUfRT+Qw0eT7PEuyX56/1HCv8dgw9U7XCSQKQo85dvX8pLxBIle22Y/2pEWiPDNDMltdcD9SMqRgycEPLiPGt1NVwm3a1yfMT+6z+MX7q5eb4vSfHOYgNE5s/6LlGKoA/5GGx85oh5/Nol0Ss0lbALCpPj3H2tEs8OiMAEJaEcVNHaKPR7QZqlSinN3bVvzmxX+P5pYjjprtA6sFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
 b=iuVOUMYQ5aA9aRTUe3QXr+UJZrIPbPSjxZRB6g/slw8+ILWYRTDOg0mfp/5JO6+Jrao9zogmE4gxaLe36BAAgfeunsmFjEU1wi5mmAkknA7jFAK61Jc/8MwuxOpPn08SkSeY/dyTwmWqiZKz5zVN+GY5/G+8yTredCxWRc22TWQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by GV1PR03MB9870.eurprd03.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 02:25:22 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 02:25:21 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <tudor.ambarus@linaro.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
	<vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2
 Gb parts
Thread-Topic: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of
 2 Gb parts
Thread-Index: AQHdiQfKFr9ToDgb3UiIxOqc0ogiRbde8tfg
Date: Wed, 16 Dec 2026 02:25:21 +0000
Message-ID: <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
 <20261211003619.178630-2-ericyunlinchiang@gmail.com>
In-Reply-To: <20261211003619.178630-2-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|GV1PR03MB9870:EE_
x-ms-publictraffictype: Email
client-request-id: 0a1f46a4-86fd-4dcc-b55a-5c028f01c581
request-id: 7614d0df-0133-4a45-d186-08df5b1bd56f
x-ms-office365-filtering-correlation-id: 7614d0df-0133-4a45-d186-08df5b1bd56f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|4143699003|3023799007|38070700021|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: rr26KyKC9PMWOdj3IF40y138x8IYphfq9azx/rNTJGaQ9TFijMIlDUC1391VBtI6NxDb5jmiF5uvzAbW3t+yFWMCczZ/DB+7quWwpP3PC9iXhNTLMEe1jEefn6j+QqllYpAak7QyQP3VpTNk9xURK0HMFFyhJAshAAAtD2jxIQlP8ivATeCC2ZMHndlnMW4NiOASWnqg+Ads0KjZ69W3cQZV1hUN9zXFuAMnx+TJnpk99YYyL/tVPMroRPQnVCkIwJUadjf3UkY+pawapBWPkbqzzt56lHJ2dL6lSZxIRmeIBoWdOGZvdgWhlcDrm8/e73nJ7Xt3QQ1qgIr8FLmaLWR/7alu0iet2OqOIlejSkYSkWXC36fyPnzDLCzq3pkFmrz8rpvvAKnFRR4Ugx/O7Bse9Krevd78uS6le9pnd8ng6t/Wh+QfA2XXGbcWuJYxuySFXNIQg/tSNk8HLUm7ClFC+Ah25VKdFdNUp6e+JsR3r69HGHSf0HZyS4cIU4VycAhCOY3SJDOHsIXhLFGqf3rkiyxFv07Z3Yv0H89vk3ei6bOh65lG+tLxEkXHW69y4Xps/FV+rGC99QDNGeQ6RMWrHlHPydRQEP4Cp4r8cudiKVbAFMyPe32s9vTEvCDeLdKZ1POHqfZj3m1IcRtWqKzzO61lXgW/4EQrB0pT+jL3RNZ2g3/Wa1YMx6iFvsPDFc6vhDuAdEGgJK1N2illp8IZiTG+x8GrNJ8EsW2RlIQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ftEzV7bAbttSUowuMTGXpRTjszNozdNt62WEbDJg7hFk1o7KtRP8RuzAWJxm?=
 =?us-ascii?Q?SW8fcnXBGeeuPkwOWnwWhw64mViSyPuP2WILQUL1yiAegdn3gHd0vF3qLgah?=
 =?us-ascii?Q?LJ4iBf8uq6JJd+q8puBKlKjfBboK2j3rbycBeWnzRzKlfh7r+BbX+PTDu407?=
 =?us-ascii?Q?YEbctcnp7AbbFq8vHxt8ehkpS61Aze9rsNRpas+IkUDfLa1gqlAf6iqUXRX1?=
 =?us-ascii?Q?KR5bD5nI64J5HA2I63Kxl9c6EwC0a+IYJXMF6N7ThdkZyyaIBXyEOcUMYnZg?=
 =?us-ascii?Q?CnhHjFoDlyCluWhZnUqPhy0iovLXTOEA1aTIYZVJ+I+S4Of5LB5OK3nDNXAL?=
 =?us-ascii?Q?y7b97ju+flb39MOnPAKOtwSptG6VDVWcQ8CVX0g4mqhQ1euLdz5uyvu5m7S+?=
 =?us-ascii?Q?oRkpRxPJDnrp4wN1BtQAeeAoSIWw2BnqhNUgtyi0ui+WXkehkOi6gBsdMP8Y?=
 =?us-ascii?Q?aTnTNbAt0pQUGOt/dKCfmGwm8uenJf9tC709ug89Q49pZ70/9HDSU58pBNbD?=
 =?us-ascii?Q?7gr/cxlZK/FwnMWmOUz/F2nhxjD6hDu6VmqCSrzcI8/jSRVBoPOXY/XwnOEq?=
 =?us-ascii?Q?oNveDxfIQ8+qZWiLL8OHSUFJ0AkOpgngbZI009dyY1kwOm9FCz1oeocp1ajB?=
 =?us-ascii?Q?o2HanM3iIPViXr0RYHb5iNEP5F3f4MO9s5fdpkUgUEw1ZFa5dGMrjCKoV9bf?=
 =?us-ascii?Q?NN+YyZ2RK4VTKxmSxQPlpf8CqWZi0tZXSwdeXBHPl27r35U9mIfIebKemZfi?=
 =?us-ascii?Q?RJ57hrI257oezAo2Cwx3CnFmMZQWVnwlpmwOm4KjJX1Jy2bd0HRz4F74mQjG?=
 =?us-ascii?Q?VZl81jbitkL5tL4CbOWYnQZXDuyb9jtfvkGLavBzmgfJoA1eiRREH59hFtrZ?=
 =?us-ascii?Q?z8JESERbnkRNJzUnNzEBUKMVu4p1XQq3fcBKcv2StX5uZQoUVnFXyiMO65X4?=
 =?us-ascii?Q?GxFIJAZj109Mfpkhw8V/Uy0sMuYj6T3WfRgm2CKOMz6rFHIX/sgV9/7RwdpG?=
 =?us-ascii?Q?PtQhO4krwcYhRAoGdFfTc1rCblXVcmWe+IQFp+vro7N6k8inTZXVAR50/SNF?=
 =?us-ascii?Q?nF9e9I7IhExuz8YC9bpdoX+DRxbpHuyahjZHgFcgFqr/ACvIXUDz8wc0D7GP?=
 =?us-ascii?Q?UZP/F0ZjZMi1kh4PaMXfW4u9FGx7+8KZ0JRtW7eyKc1cZx+w4l8eAA/6Of2g?=
 =?us-ascii?Q?7K2VYqH3pkE1EIP5aoYc9VWHiGpLEOaKf8RNjIc7MDx8HfawKRpX0kVcqkhB?=
 =?us-ascii?Q?X4hDdMMurpy7IPK6YSdfUCLnBOkbdZADAqfrMknAkbJ6h6c7BGPYji1oTpNL?=
 =?us-ascii?Q?eXSQclNgJOwQ7qz/t77l4NiTWSq675FrkPUqXMHCHpOTfDpjB/ZrRi4mvqyZ?=
 =?us-ascii?Q?Hjuuyx9L26A54ZRrJugaIjJ1SRVgCqm7sBKmm+tVlzN1AewTD8v/OinJUTkq?=
 =?us-ascii?Q?tKbBgmdeLd7iwYXv1CKoJWCGJPEDsIk5fu0AdHMTAoR4RipnX+f/oV3j4ne7?=
 =?us-ascii?Q?bx3Zm4h4IPQ7UUGoz4jPorngBMGcKdRxfbDoxPhujiuE1IQ4HFDtMBBBw72H?=
 =?us-ascii?Q?OFb7pNCpwSkHHQhN+pS20nVkApaTfrUT0fJP5f75V/Hxjey1KQxz2cKHHzGt?=
 =?us-ascii?Q?xyLdX8pK+NriWhir8XvgR7csm8yR1QKv/xoBhQsjLR0ecmLnDHjQCfLBMS2A?=
 =?us-ascii?Q?whceiD6QrO3IpwbSnbfxzuAYiI2XLFv3bQ5gOa8zqc26TKZ473Fl4928il5W?=
 =?us-ascii?Q?PgvXomEz0w=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n3f6mh01rdYlfsVCOj1cxU7RQExyxNFXrHM6f/EFLVYwO07VQOReFXBuTrkDzSMYVaITEvBMDJg0s3CbyoiD65h9l1MhzgJ5oDOKvmw4F1UGDf8R73blmwOBn/W9PY0eKEe+qF7qMo589ADpav6WmjJellXVAknHvSXcEWEXLIP01wGYwkBr1BgtP9iNPR6wl6ki+QA3AVfhFdFSjEoByZqOQLiWvnO6OQBh4p98Cu92cX9CmMCcU4Br/Yfn5HLvzkBIMpFE0fZgPLTt52ep7KU6oIawzTkDGq2GTmrdibV4GSL7C46yjQWLpBbQkJtgHaEHut36XiMP5SfiXYfFqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7614d0df-0133-4a45-d186-08df5b1bd56f
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:25:21.2647
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DI7TgMU4JI7Ehta7SFSjs1l9hT8hfFedXiIO75HwuwHFKGWDD56kMAjbVFy05+jjDwUj4ufrRvUt9LVB9RJ31pcZSeh9BL4UXFQbxt2QbLc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB9870
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_182537_620470_DC0A8F55 
X-CRM114-Status: GOOD (  12.89  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> The post_sfdp fixups of the s25hx_t and s28hx_t families set n_dice to 2
> on 2 Gb parts, because those parts advertise four dice in SFDP. The
> assignment also raises the count when SFDP describes fewer dice, for

In s25hx_t and S28hx_t families, 2Gb parts are dual-die stacks.
If SFDP reports fewer than two dice, it should also be overridden with
n_dice = 2, although we are not aware of any such devices.

> example a table with an SCCR map but no SCCR multi-chip map. Then
> vreg_offset holds a single entry, and the per-die loops (page size
> detection and status checks) read vreg_offset[1], which was never
> written, and use it as a register address. The volatile quad enable and
> octal DTR setup loops use the same entry (from reading the code).
> 
> Only apply the override when it lowers the count.
> 
> devres rounds the allocation up to the kmalloc bucket, so the read stays
> inside the object: KASAN does not report it, KMSAN does.
> 
> The problem was found with an AI coding assistant reviewing the SPI NOR
> code.
> 
> Fixes: df6def86b9dc ("mtd: spi-nor: spansion: Add support for s25hl02gt and s25hs02gt")
> Fixes: 68a86d183390 ("mtd: spi-nor: spansion: add support for S28HS02GT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---

Thanks,
Takahiro


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
