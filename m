Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53B0606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 03:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HseX669i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=YPDCvZ3p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=b56WR8cO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JsTVWGoE6eHf9Nt0CcHubZMt+3bZ18sqquPJIH6pLNY=; b=HseX669i3YcHUXtLds/FV+5Lba
	/CSsWbcgt1u2atJgSHiJuJggdo/3+O/tVT0hPGqjv34qgqOqbW+wykAAjvfz4up5z1uxBajCzoH8Z
	v0u07w/5Zd4NkiQpgRp3BIyB2j14WGAiRYtSSk05yZBo/Q1cg8v7jhlFtLFb1entgJ9hWOSufDceu
	13iiK/uO4Xny1cdX4F1BrHJPbAo3N0ad1zb21KEHr+kfnEm2F1NqSPDJ41P9rbmllp3Jdok9RluK7
	3xW0vsptQjbG8DIM8UKTmgLXvy1m1KKS017IOnFFEdPVSAFmJJtyv5eNyWFNHS0HbthJCFOl7Y/YQ
	ybEVNgzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwaV-000000066kP-0pm3;
	Mon, 14 Dec 2026 03:18:55 +0000
Received: from smtp2.infineon.com ([2a00:18f0:1e00:4::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwaR-000000066k4-1CeR
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 03:18:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797218332; x=1828754332;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kzhm5UBjnnqyjCvbGbeiqkyFCMtIBhCfn3cX0R/nfPo=;
  b=YPDCvZ3pT1SlU/QV9Gh/WIzPJIJxBnC03rcb63mm6HTNioMAGhhSDXB5
   fKqCuMQoelpASr/VY3GqI2yRywnuQ2WzNRhPuUg7H39Kr3uqhMqnCSNT0
   pjqjCOiZfZBxxYHSzrXgi6WRQNTe706jda9sBsN8kFizGTwEVwlPPK8U6
   E=;
X-CSE-ConnectionGUID: YjYwSmQLRQi7xfHKfCRZBw==
X-CSE-MsgGUID: 1GX98hj8T2WSClyyWIf7vw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="195586081"
X-IronPort-AV: E=Sophos;i="6.29,98,1794870000"; 
   d="scan'208";a="195586081"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE822.infineon.com) ([172.23.29.53])
  by smtp2.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:18:46 +0100
Received: from MUCSE834.infineon.com (172.23.7.106) by MUCSE822.infineon.com
 (172.23.29.53) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:18:45 +0100
Received: from MUCSE806.infineon.com (172.23.29.32) by MUCSE834.infineon.com
 (172.23.7.106) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:18:44 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE806.infineon.com
 (172.23.29.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 04:18:44 +0100
Received: from DUZPR08CU001.outbound.protection.outlook.com (40.93.64.69) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 04:18:44 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hOkLA7fjLfnBbeEwrn64Db7GCBWn4U60Z64Ar18i4YJ6XFagttaYMTSfy0ThkOTLcJBdLDIalZm5k1T8hUsvEGf8FzHejlvE4dku9wQ8w5+V4OwKTm7gB/pqfUhQl7Tg5HAJoz750iRKVtlorpVmb7qq3iRK0L1D5P1xjleJWTdwvfHBlqMEZLJnEQNzoD4/YySDjD+UM5zagqrRRoA9RUUvdmwOosO902FKWK9h1pUJ3Rki9Qr3z+cKC74yDCJ8nKq6BLgxkpzW+kgEPKH53cbAXdWPYeQppbUuu+ljVMT8Vyki7kT9a37U8i0N4zFcV7AxXEdyHmn6H+fM8pvDGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kzhm5UBjnnqyjCvbGbeiqkyFCMtIBhCfn3cX0R/nfPo=;
 b=BJtG30Y5jCK8ioL7vcA0RpLErUr3h1B/6lZ3GU5flkUM4ZSXTei9FW7egBqQb1Vg/qaiahRK/pC9ZZ0gpua1riEUUnoDdDGP9FfamHaxXgvuK3oSR6ngfCuX5ATijtKujTJVGqUWrZwUsuJhhyDVLWAgAly2nQPe9PnsGMioN6N/HDB7IXd9OKMPa47nvxcsqAJtCjThSBNrNtkOex7Sw+qacDwROTQzQzVLm6MdC8Biwu/GanvG/mb8mDXqVTuQi6Pqw8rMW4bof8LkLQzIbxGvnMw4Xq7pMg5ipTnqbRCO/yJEyBE5KiPCZ40LeVkMltFin2/hRSyVkFL6/lwJdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kzhm5UBjnnqyjCvbGbeiqkyFCMtIBhCfn3cX0R/nfPo=;
 b=b56WR8cOpaBuVQ15UJbpB9TwyhFEwOWpPTmLc0+e6kDVqBG4UHUw94aUCEi1vcFsV8cQB5S3X8qVJ9V47K6IyernH1S3mWgdsQMUldG981WvINyp3QziaLI22IzHocQYKBhbst/LSp5f9y+84B3ic3yerrS2OQywUlLs9MJHE/g=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AS8PR03MB8117.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 03:18:43 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 03:18:42 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <naresh.solanki.2011@gmail.com>, <pratyush@kernel.org>,
	<mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate s25fl064k
 entry
Thread-Topic: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate
 s25fl064k entry
Thread-Index: AQHdiLWnxAHDkK5qTUaE5C+x7hidi7db4Zkg
Date: Mon, 14 Dec 2026 03:18:42 +0000
Message-ID: <MA9PR03MB672438B9D84A367D0D76ECC16293502@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
In-Reply-To: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AS8PR03MB8117:EE_
x-ms-publictraffictype: Email
client-request-id: cdaaeb90-0bae-4c0d-8528-0563554d3f16
request-id: 8e16e317-eb65-4ca4-73c3-08df5990f4bd
x-ms-office365-filtering-correlation-id: 8e16e317-eb65-4ca4-73c3-08df5990f4bd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261028144727099003|261022105027099003|56012099006|11063799006;
x-microsoft-antispam-message-info: tAcks7REKkpJXe5eOe0AIg2026iGWzguydGNplxOOUEiBL49KIvqbUXEOf77cpUBXlAJYGNXW9yCDBWWk9/17LQ4LWjrp7//ot0I2sCQoIsVCmyRxhVM0vPOmXxlxxtveW6DCADJIWzh/TKd3zEZpR0uoDHtKnKhrbWMm00hh9yeHAEumJ2bkukiz1c1ygQ8507VNIrTutYMJFSH5zppeGgETowCCsqfjTMY2RVbbdDXv1ADBiryg7CrkFfK8tAYw/S7Ly02y/h31UhjdEJ4FnUyfy8pRk17g/s1h6gb/Hc3KDelDRZZSutlZJ9eTZNgCdoyxijUTaoyx74XsD4UiP2DfS4+leu3WPcGOI5aLjYRIToPm7ats7C7L6SgEKUlnL8GoXkB2JM/DgpD9Ri+2mjBiB7CDgrfjg6CAImvusu59OUIIzsbXl889Ut1x6tqTlCJgguYNWE40+twEnhzRGARj3cHC4v19DB5MskNKkvsb3/D9eVHU2/pVw1Fs5ny03ijlHVRHOL0hxrNsbMhIRbQvM+HJpIgpfZZO28cW3ieIVEbJ0tM078ANsyRW4Ve24GQO46AtjEQV+qSjecFSoEwU4UHYgtaSI/AGngEh9TTdMyn9MELGU43Tzx0vz+kLJsM7nQ/ebC70hQbgzm1KNq+RzCZKaXETVpq+IppcM+kcz1VLT8l4ndHS3J9xtHUQ68zZ1DHxpRAt53wKUjN2PBVMFK38BNBqaFArvhsIZ0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9tHhUQkTHF+uMyH3oWT3APIzsOyBiXUWZR8JPZNHWRTe/KuQOQNK58qndY8v?=
 =?us-ascii?Q?j4tKLESmaW+k5EeGVuCSa35hagPpwJYvyhFNxiIiSqyrLrGiJGG4wi66uOJJ?=
 =?us-ascii?Q?GRKKSaieLTyCO7go+UkaVxtCGlzTFulO9wAdci9ZTa1Rvct90UwoBWod4sqN?=
 =?us-ascii?Q?1LVJkGRNzU0oBsteFWKOqhrv3erxnJVWkPlvQeMiHT5NmwbU0J3ZSroGlUGd?=
 =?us-ascii?Q?PRGBWTN4Wp1d2an1oTgWr7UFgVu1Z/8z1c3rcSSUQN75NNnmIIlr35Mufdpe?=
 =?us-ascii?Q?T6HK17945wrc7kzZiMO2aKLRNOtVLB3Tx8VsiiZ4+HYnaXpfznsssp6bIv++?=
 =?us-ascii?Q?bvO5ZTH3pPAXxcdGT8/AYYzbj4MXpEK3k4J4wy9ij9NEhzDCxA5fLbN02wk0?=
 =?us-ascii?Q?yBrnPtaZro+cXF98mQKZjIG5YSA6o7PxNTqKmC3Hs6yp9Cf9vPJJAGR38ODs?=
 =?us-ascii?Q?0QTmEg1Nb7IFKjgapYpJsMTbFPrYyUpxHFW5TEp8iYzyw0UcQzjwmzgKUbRa?=
 =?us-ascii?Q?m9N0bdrcj725EqQy4L800M8545l2J17dAshuHaaGOQr/UyGVXWLqVSiT4dzz?=
 =?us-ascii?Q?uq2XUvzSezruKxr7s6GMCZPhnXi2dC9Sdx6PQj3xFVecMAJWOqTOBZiVzRzB?=
 =?us-ascii?Q?qHBhbBU3uVoOR7ojzXpcDHWuq4eACI3rUZO55SExyHtyMLThej+YHPnlTQCk?=
 =?us-ascii?Q?DVkLOuCCtjeiUr8Mo68+aifsdVBw1kwa9vI2xXpAGyLYu8thyEnsSa+doJTh?=
 =?us-ascii?Q?famJ7tQkBNt99juHBPJZeA456j7L82QC7sCBkrWik4tRAeWcDOOPnQihNvJY?=
 =?us-ascii?Q?65ptMuazYz9xxVqCNbe2KL7PAM5rTwHL3pfH542n1uiKxNjWNnSiVXg1fSWd?=
 =?us-ascii?Q?62vZk0PMV9Vw18n6WPta76eXypL2saIZYGe9MnYmbPXbM8gLkkjerXK7nRUE?=
 =?us-ascii?Q?HFZvuzfYGoQRWUTv0k565wOxpZjXAcFDCLw8dDMBw2chyEttgiE2sAv7Kh9z?=
 =?us-ascii?Q?iNhb9Z4rCZ1LLcO66eIGrGdf+802rIkLS0gc9e5/+C8oai8d71VUp+7sOzsF?=
 =?us-ascii?Q?PMg6yEFadb38QRB1/pk6tK2Lz8vrBYjYkHLPZ+VrNTAUmhD8zCpkiN1jJDdn?=
 =?us-ascii?Q?FhQZmS1Nd/XfQ/R9CtvsUDnDwsAqV6MnjrwULZxjdiXAePOWTZLAYNy6XCv7?=
 =?us-ascii?Q?lE31gxT40afdhH9mooPe/Z38T6GGk51HIjWSMzU/c2qY33/hoLYHZFaCoIPO?=
 =?us-ascii?Q?YrZKqGiWofxBlWFUcD5u3JqQVc3R/XN6Fw5cSffZYiBhTqPu697hTcN8xxX3?=
 =?us-ascii?Q?fThAbZHKTy00LyM15/sV4CrFg84hj4xFKTh0H35XOCMbNOM8uG/lJAr8Qiuc?=
 =?us-ascii?Q?TnqRx62ptqrxAVhS0d3PeexsHTG71Ci1UJLPE3Vdp7ZHCeOGSx2OtNrafoXC?=
 =?us-ascii?Q?jpPanKfmPzXX2sX1NeECF4xfbEmbcj7Bz2E21OrUijadefTzIJGu9a1rXjMZ?=
 =?us-ascii?Q?+s2yeutfUGlAR8b5SYfkflf0ezV5I3XL3dx558x7l3iUlRhKyxoYjMrKghCe?=
 =?us-ascii?Q?7W2GzMgznCIcMvYWV4fmJAtLucVqx/hf6c+gUzJ195fx8Z5YZHzV4KFVG4W+?=
 =?us-ascii?Q?Z/9nwe+sulOXfZiLg0yHyZIgdWby4vCB+MVIZrONT/zzsU5iqtKqHbf1moMH?=
 =?us-ascii?Q?31rQ2DYkwXOlW6jrXE41aX7hqspi3lk9S6cdSAHv6/0uE7R4Ymfh3XaKj77A?=
 =?us-ascii?Q?F4WqTFmA7Q=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ihv5r0kFeCbz3So1Dh/w1vKUkndnq9fTcpXE0vWNDyUme2FQUQPeGDNZryot+S+s7ujNFQkaHDDwGSLBv/2lYoFYIqdx/ZYd5o0pfjn0YIhPXDcVEkeJYGdCvQ/dgQpJpwaur73xfVI8c59W6WOb82wnB+LhA3LhgzUyRrhHpxYmpddlT9C3JzWVJXvV1/uZLok07R/XeAcUBYVTfOtjhOKF19LNXVOjgFG9t5tI/1t5CA0YjxKm0JMDSc/cx0bO7Fc97Uwzzx9vvb1JWQxCbNoFN+8ZLzHYaD3rNAOkn8tpNDSnOVdl0i8jk9TmJrh51ECcum2HkYzeN/rkJqIudw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e16e317-eb65-4ca4-73c3-08df5990f4bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 03:18:42.5646
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ED/x66pyWvDL7D1kbemOA7fZ9nJao//C5acHZeDWk54t5uypCu16eSx/N5VJZmjevDSca+BZc99yToA1qOgF5AV1rSDar1Vllv2l/y5SMPw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB8117
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_191851_669829_5F3D97C7 
X-CRM114-Status: GOOD (  12.09  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The S25FL064K uses the Winbond manufacturer ID and has the same JEDEC
> ID as the W25Q64, ef4017. Its data sheet (Spansion S25FL064K_00,
> revision 03) also shows the same status registers: BP0-2, TB and SEC in
> SR1, CMP in bit 6 of SR2, and it supports Quad Page Program (32h).
> 
> The spansion table is searched before the winbond one, so ef4017 always
> matches s25fl064k, and the w25q64 entry, which has the locking
> information since commit 3b1fba74306b ("mtd: spi-nor: winbond:
> W25Q64JV-Q/N: Fill locking information"), is never used. As s25fl064k
> has no SPI_NOR_HAS_LOCK, the block protection is never cleared, so on a
> W25Q64 that ships fully protected, erases and writes silently fail.
> 
> Remove the s25fl064k entry so that ef4017 matches w25q64, whose flags
> also fit the S25FL064K. Keep "s25fl064k" in spi_nor_dev_ids[] for DTs
> that use it without "jedec,spi-nor": when the name has no flash_info
> entry, spi_nor_get_flash_info() falls back to the JEDEC ID.
> 
> The flash is now reported as winbond w25q64 instead of spansion
> s25fl064k in sysfs.
> 
> Suggested-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>
> Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
> ---

Reviewed-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>

Thanks!


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
