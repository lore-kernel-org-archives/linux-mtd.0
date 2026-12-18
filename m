Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF9F606A32D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 07:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V6uBswMB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=avCKZu2P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=HleY5pk0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HUkQ+zdGQ/SvcXMbSmnBRtEcPYZE0SWZMxpEzuNJJRE=; b=V6uBswMBehA2gA2YCLQiVAw4Ot
	pHylW6VwU+mzRmE3tK98MkJtwhLyvx1hI0Sa1lxQQZ3mCTEnrEiBwpCfvwmgDHDE94PujA4y3s59p
	JzwfOxMlkVTuUeGDE6Hz6eTUxKjAXU64AvooTsYQJ/Y3g0uteci6W7usKgG83C5flCMRIaD64D2j6
	MnCF0z2SCk08ppbOuH7xV1cFG6erpb0NhLt3gOrpn79SsUejBRa+bnWpHgmj5V6wBdwwXyL3RqzWj
	Cgk+7b5uFXYSXt12toQMV2AtP3MOyE4WRPlyOL+RxLqNEOvcYIc7Ak4IPV7XukhZm3f7XJmCblidb
	UQJ4GRSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSXW-00000001UOI-3YYw;
	Fri, 18 Dec 2026 07:38:06 +0000
Received: from smtp9.infineon.com ([217.10.52.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSXJ-00000001UM2-1YCi
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 07:38:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797579474; x=1829115474;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3wGu9v9eXexALT9iElVRWgN00RKWnFBb/aNLYEO95Ys=;
  b=avCKZu2PS1OnUTFUtV/UwDRGqmPRO9Ie4A1vdtZVIwR4OF6Y6+J0tcWr
   bgAocD7/un6wjQct1pI+YW8cRkHm+fq0IPg9c87LWs02AOjeAxHoF5rRD
   c1D0I8dJ9H1/XjMu+SURCVfeKrITV4qOtA045gK1upVXGxUVnu4PeTzHU
   Y=;
X-CSE-ConnectionGUID: xMskzqP8S4iobi6I4iUWXg==
X-CSE-MsgGUID: RWtzYnLZSUii45tubYjXXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="122948026"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="122948026"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE822.infineon.com) ([172.23.29.53])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:36:51 +0100
Received: from MUCSE844.infineon.com (172.23.7.73) by MUCSE822.infineon.com
 (172.23.29.53) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 08:36:50 +0100
Received: from MUCSE837.infineon.com (172.23.7.109) by MUCSE844.infineon.com
 (172.23.7.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 08:36:50 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE837.infineon.com
 (172.23.7.109) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 08:36:50 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.100) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 08:36:50 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ge7Hd8vphIKrFdXGBwDDQghnYlPxazGzncd3SSXEh2LCsfoMZE47/Mg8s8JnE5zSAF+y67gifCvSpBN7GzyLMik7jI5K30PEabaJGtrWFY8P78dDSnBRIZ51GVZxGG/TmkRX7PRSgje6EMfslIZR7yoIWpf5Kjljq1kpczpBIBCVi21RWAivk1LVchmw6ACl9PlbERS0I9hZfNLACoymUZ4u5UjdFISsb/7KHkaeeL6BiqddmiHPoAh16BMSc2nBpo5Bd2jk+Suzmq+Ctb+tPcQ7gdOfKYwqjr4BOUzY5uzXxbEgyAUzO2wTZdce6+jMg8k0hUfQXPuwy/HAD3nHxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3wGu9v9eXexALT9iElVRWgN00RKWnFBb/aNLYEO95Ys=;
 b=QYKQLaPp4oSQR6um8+KfKYnjvai6KVGVxMhiXcrCoApeGjayb65xSL3yEliplPpa+auMC0uIoC0m2QXeRE7xpi6ayNQdIItIfgdFp7U6ELUCcYDx49VJNj7nSb2M7XiEfD5CiEb6RWcZ2MM33zPM8a+qOi57gKZPCVGfHknEzgvSz2wQx6mqBUaHnbG3neiRZtifgEKy9JujnPdF/oucLnhUdpxab/xVpKph6jUn9Cfoz9JXbsYO2iYdr43e66G/3aCQHB91e+yom+yVxCuvKA9/m5Hsr9MukboDBeKenBNUq+2UQR/VJEk5EM6wQO/lwkqT0PqzahUp99cP7y6Diw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3wGu9v9eXexALT9iElVRWgN00RKWnFBb/aNLYEO95Ys=;
 b=HleY5pk0c8okqyjWlSwVUQsUWhd94uGYUkCANF38t8hZnCSdtAJh7jZzcBrZSpSf9T0vpYRybU+/hOJCAMi0ak9tpdhpG1KKinXnVrq+VzjpyQ8rY6vDWZ8T04nPaJ0CBrOtyFwAUPFInCg2UJTb4atd1F642bBPX0FPf2Br4KE=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by VI2PR03MB10906.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 07:36:47 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 07:36:44 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>
CC: <pratyush@kernel.org>, <mwalle@kernel.org>, <miquel.raynal@bootlin.com>,
	<tudor.ambarus@linaro.org>, <linux-kernel@vger.kernel.org>, <richard@nod.at>,
	<vigneshr@ti.com>, <linux-mtd@lists.infradead.org>
Subject: RE: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
Thread-Topic: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
Thread-Index: AQHdjhNPAYnuE1LgY0KW4HmCG0l1R7diDZZwgABDrQCAABQY4A==
Date: Fri, 18 Dec 2026 07:36:44 +0000
Message-ID: <MA9PR03MB6724381139ACF7E83689D0A28E935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
 <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
 <20261218061206.4187429-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261218061206.4187429-1-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|VI2PR03MB10906:EE_
x-ms-publictraffictype: Email
client-request-id: 9d70a9e6-a13d-4dba-b819-55e6421b3360
request-id: f91b1b07-ea53-4733-59bf-08df5cd9aa72
x-ms-office365-filtering-correlation-id: f91b1b07-ea53-4733-59bf-08df5cd9aa72
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: oUQz3TNNpUviIWXBYJHGs411gPpii9+yZ7RicWchL3W59lWfN9VcCxQ6wINC034azFsuRTCmmduOd1rFkutObnz+2RhvSTaHOWe/iu/5MJls38Z9HQ83eCG5MZ8o70EEZiL2BGGxLtTF0/LXk5rm8CpH4yMZ/w4YJx38XVnE8l/TTuH8yMLDjNNCaXCEAtWlcfaPIbpE2fLMg1eyTALMKRTrUxsxkf2LBuEfMEbFwDmkn7UHU4nD91QM64iClg8BcBHnT546xFBT3r/9Rb6qzTfkwAAchiyZZ217QLxk9dNz/CR8UVSzoVD/kPzyecv/n9Dw/E3XO3TqpqVL+l1wd+HMac7ul/9ctNo9qwz0JlfkXWviK3rnhK/vhpaHQzeQzErgFjm3dvbZAivgfYpruBvnR2O9uLgI7EHtDaeZTbC0rB68w6FFopV6DuXlal/eES9ctoc0ZYoUOwx3ogkfMFddS0L0jtl7k5E8iIzNBTHVJ/zdKxzH/Dy+BM1tQ+510Z4qMFchbMN/Iz24j3RQY6PjN8YXjssKXv9n3qtY/l7mYYuO/+LWA3wAgaJrdtDgQDOlUWRZRH1eNGTB6AfCWK4xOzIAQfNbnehZxDTwSCjU+ozLsyP8oMXBuKsz4yvRC7FaQENpUbM/Q43VtGtTkdHmBeOdSnyXGYHiF0oLbwgldeouFw2pzmwvTznywLRaMlFyUzDbloqRcmqJ2R2/v3TyPtFAbntt4cC1yJTd2sY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PNE764j++zqm00Llz9LcrCnHk2dZClx47zco1iE8KoOYJjwnK1Nz/2hVvY34?=
 =?us-ascii?Q?vkBNztbLEcr0fDbJFPWaA8gvKsyE0DsExaiYN8wwm/TA2MZuIF1hs55/wucu?=
 =?us-ascii?Q?BN5/JU05Zi5j+UWhwAIG5rtsssMOw00JFwGVBFJFzydZF7OGMwa3G1QeTMxS?=
 =?us-ascii?Q?A4eabwBf3C4wau721BUDcejUAowfDR+zmlYVuE2ZDU95lu2x0/BvcuIj8a/V?=
 =?us-ascii?Q?lWvNrV/z2NViyZxCjgkweIehHdm6L+CSEtPe+REZt87O6s7y3i+cCtJWyHcU?=
 =?us-ascii?Q?eIADt2FRJdad7QMhLjJ6o0kmK1XkG32cnUBFlMR1kC0IYYy9QSaSBUxrtn/4?=
 =?us-ascii?Q?vOaTOGwGkZScC+q8ky6gBqqtOaKm+JEYFszxwgoTxEHU9JmoU9kOs82zmGVE?=
 =?us-ascii?Q?Ii/K84g2CA6IeHYJkAlvSGMX0n1AckdS/6PnIGyR1DKh8A5aZp9aOao8NOIz?=
 =?us-ascii?Q?QZYI4/HCujp7mpvaeXvgeRRL4YnXkArD4Q3B7DxS+1an8CH6hDqBQB6Tvlp8?=
 =?us-ascii?Q?bfgRlVFJJ4rwjkJmbv6+lWuwOMwU27vjtS3MSBjirkVIfn3bx4VqCV9XB15D?=
 =?us-ascii?Q?4HoF3EkIQ1SM/TcYrt6nDyTN3a8asECxLaLBZBkNilGrz3WgbiuM2N9JHZjy?=
 =?us-ascii?Q?6gblhVZPZDPIPyEY1R0XPk5qZnoa8LuvmWya0TCp3tCNlKnQ1egIw476OxjA?=
 =?us-ascii?Q?wwHccnNh0kn47G4yuClu2G5GLZ5x2Dc29oYfnwDqWK+57r7UMfFL7qThd+/x?=
 =?us-ascii?Q?3AnkSfI7Oyf293pH1UaOETz/D054zLgowEW3raO7E508QgdJMQGaNhUxxqGm?=
 =?us-ascii?Q?XwSybR+pyYtj2BlzTBrJqIDFvqAM0wyHKczNjikD+onlCmq9upkIxg+jpj0h?=
 =?us-ascii?Q?jhiTf5qEk4anycPEgVeIXjteuG20J/ysfYRUhngVyFSwTSadVHGrfXA8YIvU?=
 =?us-ascii?Q?AsZuQQDA7myynXkh7sVM5kDtb9AqusjwwcVyyMTk6qqXiZq4sIQ2GdsTVCbK?=
 =?us-ascii?Q?j190693qyJiUhf5wsK5+b5pNvxgrm1XFuCHQoKZhQgy1V9iiU5JkNz0jLXz0?=
 =?us-ascii?Q?jcYYKH2/IT+9bBSVNVPXBBnNRvE5VQZfvUrhmcgzMSlUpDhH5yBUASFQQADC?=
 =?us-ascii?Q?BFOSnFbczNBjhEbeSwfbJW61WY17aW01kbPdUlqkuce0d0RW64ASfKNFb2Lg?=
 =?us-ascii?Q?2JPhSx60tcq6Rb62SZfS5mJNm7Qi3s8o7Hn6leyog2UkRfGqV5YXHxYs7Cah?=
 =?us-ascii?Q?LMNpzg498riiISAWzps7gz88OKQaAIChhFrdHGIEO7kGYy/QvEAOQV5QnNH+?=
 =?us-ascii?Q?9de6PIqj5yBiBC2/CPqbOQmqYo7P47J7hp+v1cktz+hLT+Wf7mw2duHbgHhX?=
 =?us-ascii?Q?yydwBxq1ow2go/bEUBy6E0RKnm3MMp7MRB5orCiiwZ4p3r4uI8JCPkND/vJw?=
 =?us-ascii?Q?jydzn4prvz/8EjKH0I8C5a3TQKQNy2qY1da4OV3dDQ6/Hnr6mbRq4jiXW7bW?=
 =?us-ascii?Q?XVqod4xlmp4GAEi45e08AehNrgeaqTHXIa1FhSQLzvPBg13tMn9LtB9tG4Zs?=
 =?us-ascii?Q?nXRbmZ4xfIHYTOQBjGK1T3la3h0rwjIhkPIq7aNZyNpmGHLTovmZc+3afMfm?=
 =?us-ascii?Q?Xqz61Eusuz0OT0odz9p2EB+6ZqFHRuzVt3mohqL7AxtrWCctQT3wBwpI0h5i?=
 =?us-ascii?Q?VyjCR0/Cm4DeKwqLIlCpmpT4jBW/o+9/c9O9Y/E4FYESIOdHYzSNNghM83Z5?=
 =?us-ascii?Q?MFmXG0oq0iUBTgpaZNUKceZT+6ft07E=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: khOND+lrNEF6YBPMdelF9Hb5yWMjDa3U6hiyLMeK0YQOOj5W+DMAD8yS9sDm3vvX3u5uVVq229LFD7Vx850ZMo/b8IBx3pJqd+hzAGz6Co1ml6uE4A6KR1cMJn6N27UdxHyGvCx/HHuv2WGp0Lue8bJWU/95zZZnqYSsFGxxWg66SdkPSslexIuJa+PetgkjA4LKHZAXlcnsphz4VHBNJhUtaOI4dCAHxpQerLHBvwYfKMIcnhH8u/T8DSOYCfZDfegIDELVd9mbVg4Ci60QEfD418pdCcG0Xtju97s1VHkHjGbWqvnhqRbD4U9LY7QmXMLSZeZXtWDBEeja1VFbNw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f91b1b07-ea53-4733-59bf-08df5cd9aa72
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 07:36:44.6679
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VcCc3csNYF5MRhgtsMRu971r6KjmHMf+oMrLVFNOLJiTGHkTSEOa//LoiBZm0qhQuHFuB/V1nMg77aDDPCoeaelRpqv1iyQCGUP+ejl9fyo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR03MB10906
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_233758_387053_409AF850 
X-CRM114-Status: GOOD (  22.30  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Fri, Dec 18, 2026 at 02:50:42AM +0000, Takahiro Kuwano wrote:
> > I think the change like below can address the case SCCR map comes later
> > than SCCM MC map, doesn't it?
> 
> Yes. I ran it on the KUnit setup I used for this series (S25 and S28
> 1 Gb tables with the multi-chip map listed before the SCCR map): both
> dice keep their offsets, on x86_64 and ARM32. I'll use it in v3 with
> your Suggested-by.
> 
Thanks.

> The same run also covered a multi-chip map without a usable SCCR map
> (none, or one shorter than 22 DWORDs). With your change alone,
> vreg_offset[0] is never written and the driver sent Read Any Register
> to 0x6b6b6b6f (the slab poison plus the CFR3 offset). So v3 adds one
> step after the parameter loop: if no SCCR map was parsed, drop the die
> information (n_dice 0, vreg_offset NULL).
> 
The vreg_offset is only used in spansion chips and all the spansion
chips rely on vreg_offset have usable SCCR map. No need to change.

> > Even if SCCR map is missing, should we collect SCCR MC info anyway so that
> > vendor/chip fixup can just fill the vreg_offset[0]?
> 
> No, I don't think so. The per-die loops in spansion.c
> (sr_ready_and_clear, quad_enable_volatile, octal_dtr_en/dis,
> get_page_size) all start at vreg_offset[0], and the guard
> (!n_dice || !vreg_offset) can't tell an unfilled [0]. With [0] set to
> 0 in the test, get_page_size read 0x000004 on all three tables
> (S25 and S28 1 Gb, S25 2 Gb). Table 9 of the S25HS02GT datasheet lists
> 0x000004 as CFR3N, the non-volatile copy; CFR3V is at 0x800004. The
> quad enable and octal DTR paths would then write to the non-volatile
> addresses; I didn't run those. The only fixup that sets [0] today,
> s25fs256t_post_sfdp_fixup(), allocates its own one-entry array, so a
> future part can do the same. None of the 60 public SFDP dumps I have
> has a multi-chip map without an SCCR map.
> 
> I'm dropping 1/3: as you said, you don't have 2 Gb parts whose SFDP
> describes a single die. For 3/3 I'll move the check after SFDP
> parsing, into spi_nor_late_init_params(), and turn off die erase when
> the dice don't split the flash evenly. So v3 will have two patches.
> 
> Eric

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
