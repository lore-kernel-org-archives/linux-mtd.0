Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442F5606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 02:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hkxXQ4CV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=RTbr0HDg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=X/58tYo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=slgQp6y9OsRlJ9fCRVE65hcBW1U60BHj1sUZ8GyZWNA=; b=hkxXQ4CV93hxonVH543Iyq6DBn
	3kC8dwTO6fPEGyGsL7BOnbpx78LZ+9n9kQKFbt26iO7DVYyQB59gYXrt62LX2XNu1ZCKOXTMCP+nY
	jKjUtI3epyc+K1LENfxOpbrxyK7Eu38SCpmNMSkM0UdB1iKNh76BgYt7+9agJC7ZFncLrt+/UeIhQ
	TZa3ETFIsqLLMMSAbmFmty/WBEJI9KnvGKtE8ScwSJXwMo1Fki0AHFMMlq1yPbgcP2gHQUopXyhs3
	rNFfgg4EdOk11Asq2ZNR7j/4e8k1h+guyiBNRlGhWIJc2E+4VgDRPoQW1MgFfbx2Hp//w7tsao00d
	7ocu8bbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO3a-000000013em-2RoG;
	Fri, 18 Dec 2026 02:50:54 +0000
Received: from smtp11.infineon.com ([2a00:18f0:1e00:4::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO3T-000000013eE-3883
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 02:50:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797562248; x=1829098248;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
  b=RTbr0HDgz7scB6xVcR0O1EgOHXHE/2e/nW9+xKq0GNTrkfBZVeoVvVMM
   7wo7/SKohEY1wpYlKLUloAekyXzDyL4RqCQFGwNg/UiL5I0l7TKcUZ7xT
   gZh8pLjWxDg4nrZfNrmlWzJ7+FMgk6Up+8tiAeyRo4RCrJqn3xdntk91g
   U=;
X-CSE-ConnectionGUID: pscXeXOUTGS3cMDZ7AIJGA==
X-CSE-MsgGUID: lRuPDr20QvyPbnzpK9JnAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="175504561"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="175504561"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE805.infineon.com) ([172.23.29.31])
  by smtp11.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:50:45 +0100
Received: from MUCSE837.infineon.com (172.23.7.109) by MUCSE805.infineon.com
 (172.23.29.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 03:50:44 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE837.infineon.com
 (172.23.7.109) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 03:50:44 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.101) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:50:44 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qEMraHy3FOlxczLmubPUJO+qFJ6dt4f3DRU9GYpTPHoQMpFs0ayrEWKBDGKjiqrcI/oGpe+mOY9ArTjE9mzUthESuuIEYagfLNO1p443IQl223cU+fXD36drvfzAyb+fDWc8MkjqwjPWuC2YOxj5eomodIl6uqvX1jCSRpsXJiscQOTH8Ksa/6ueo2bID6ABWVea3jbkAaU2VYGLWDYzIjssaK9oZtUnl+aZLYcNK+QQjLPnzhWOsnUyC4kaDEL3SxD4wnqFEsUd8GG4oQrWMCt5c900gz5w7jC1UqTIbhuIHZe/hu7HFCvq7r2+nbhTACrUeHQuoKewCo3Gn6OX1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
 b=XeTFVaVHSEhaQa3lW6JRgi0+IJAJ/6qzHm4UQd4FKaLXXMb3JeNFEAjQVJKbeiiQS5BvP6B3iBOREjs/fUA/G3Jz9WhiddHOCjSOlidYmEeK1VZXncVx1viWiYzoQ4KDf1FRR6fMpPQEr3t/lLDPUDPPq5l+Poi+auS8fl9/ckuGSfAo9Lwwma0wqFAQ7pgDAZ0usZKQTNsySCxBu+pv3uEEVBt+RaB+Cfq4PX0VhSeZg5HyoMjerJkdqwKi68wtY4RsqVfixtHdAqG9VXLqesIAsVaJwq4mkJXsDMAq1bdKmCVMKg9K67cbwZQzPM50jgUkdvz+dKAdgwtSwRTy1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
 b=X/58tYo187OhNYNUupczO1YO+Dj5/j+U2Xr6jlKDlglJAlPHbpiYN1OUXO1+BkLpMk4PVxBK1+vEYTN0F7CIUH8Vpp3auY3gFDQroQ9bTtt7szeT33mmEKdClEqYnJr1EBl2bmdRXxvIwxxQ63xq2VL06r38cvJyqlbl2waLFsQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by WA4PR03MB968094.eurprd03.prod.outlook.com with
 HTTP via P2P; Fri, 18 Dec 2026 02:50:42 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 02:50:42 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <tudor.ambarus@linaro.org>,
	<linux-kernel@vger.kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
Subject: RE: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
Thread-Topic: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
Thread-Index: AQHdjhNPAYnuE1LgY0KW4HmCG0l1R7diDZZw
Date: Fri, 18 Dec 2026 02:50:42 +0000
Message-ID: <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|WA4PR03MB968094:EE_
x-ms-publictraffictype: Email
client-request-id: fbb0c35a-350a-46f9-b7b0-97c88eb6cc7e
request-id: 037b3e43-a34b-4809-b1fe-08df5cb1b4e7
x-ms-office365-filtering-correlation-id: 037b3e43-a34b-4809-b1fe-08df5cb1b4e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|5023799004|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: CPCv9iyejJr7qPssT+Kf9chbHpmhi7Wd0gwlCN88/t5dR96mUVQVbP/KOx3o6OOnG9B3ZToVysZPD40Nzr5Y2V1unTIUjcmnjXyhsuthmGJM0Tza83AOwWA/letlr+2a8k7H3Okx2I4m7fmZW3IB3WNZ2OcT468QOHpUDNGMXBKHFr4HPPsK0JIr4xtfiAir3Ks/OIKehUqoIofy3NhNb7slxXUtaqkK5a6a+/Lqi0mcnNjGmP2CuadDNuyJkezILW0RcFOtXxa0MNjcf2IzBc8OD2bnfYcALUxYancAqe/EMF+dmjQdZvEN3YoUpBx573JoFGb6y4qRvRwFreGf3u9Yd8Q5fDoei9YzXhR/swILhZ+hiWleFfHStU2oPHqgOGaUMcQ5CRGB0tHxkwGcT8IIT653hC+obu3lHUemp9LkRzicO8FBJPujZ3OK+5HNemB56UBVtapHO/AVbvoVrUbGC6M1YZQC1iwp2knHwHsAT+pH30blOTeF243c1Bv7cM6oSUCVbo426xzLTRcnBWuTiNsij0Cn7H6gElecn/20OIGL4kWVHXhvx0n4wwS//9ddzTuGyJz5fXkTl6sORcZW2pyTJh9ewkWZDhZdneC7PpejZcyz+wZS8CuT+e5XCxFcfG4Yivi6DI1azRZOLgtnMJxT9w+ZhcRA2EnWGi0TFeHs7m49T/IiGdHEL823/62jhis4D7S98ZvpE3e5ubQOqB77nxcOQI04LUSWz3o=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?andQTzlWUWtERWt6MzFwc2R5dDVPVnZabUJ2VlBjMG51K3BoSlBjYno1VWE0?=
 =?utf-8?B?NkRqNDBpdnJjRUx2ODBjcXhqdlliLzdtRVE2ajdlbDV6a1pudlFqUDcxaTcy?=
 =?utf-8?B?WGI2YWlKVVM1Smt3YjhUc1phYTZuUlU0Z2xIV1VKTG85azdQRkcyN2tpTkNS?=
 =?utf-8?B?RFRqOVA2MVBOM0tlMWR5NDlFNEhxUkhCUWJlVWRLYXRpTkZTaUkxcmdBZjNW?=
 =?utf-8?B?YmpJbVZKb0krOGtZWlRYNEV5eGs2QWFYTWZqNVdoWkdZQWpIeW9qUGJBSFBC?=
 =?utf-8?B?Y3FSaUdPaXNMZWtFT2hFRmZMSDY4Nk9hKzVhN1FrR1ZlcTIvZ3NIVHluN0Q3?=
 =?utf-8?B?NDlCajNGUmFpY3JMbW9paCs0YjJCMXNIeGpjNTR3V3V4VnZZQTZUWWpVL1VG?=
 =?utf-8?B?N256ODExUi8wcDA0elRhanM5S1N4Q0ltSjFCTk9kRnhPUGlQVXE0aWh5dnZO?=
 =?utf-8?B?RWVKcW5qTXFFMjFnZkJEZWRYd0t2ZU9DVjd6TFdJcGpVeE5rOWpFMnhNdEVH?=
 =?utf-8?B?RHRrOHdlV2FnQXJ0NXc5Z0dacWJFYUk0QzBhbkd2MGNFT2MxeHJsbUFOQlg3?=
 =?utf-8?B?OWlpSTFydEFVeFpsbUxwYzhlVGxWUUoxUmhrYythbjRCa29tWUNIOTVhOUow?=
 =?utf-8?B?cG9ibGdnWlRzamxmZm5UcnUrNVdMN3FlRi9GMmJIT3B5S3RteE1BL1l1VEpS?=
 =?utf-8?B?S3NEZGdYbUR2bmk0VERWNXV1Mm9EVXFZQmRXT3p2UUI5djRCaWd0a1YraEpY?=
 =?utf-8?B?SlpOSFdtMERJTVV5VkZNdWlvbVQwR1E0Rkk3ZlBGbSt6NWZnQXhTcVVJdmpB?=
 =?utf-8?B?RHBRZnVWQWYyV1ZuVVRhVWVtc1loWE5Gb2VMYmUzWlBVOFhZSmJtM3Y5Z0Ru?=
 =?utf-8?B?elhXZWx5SEFETVNOcjZpNm5PRVZKejJyRk9McSthN1dSblVQNzA2Q0hLWG5t?=
 =?utf-8?B?ekRUUk1MVFZOY1lvYUlzVE43TzdIcStyYlVWWDhkOHhTTDNtTjJRbmRISGpa?=
 =?utf-8?B?OTRZQVRXbE5mUEREYXE1Mm5DQ0NSTXpmZlNoNERTbVdZTllqMm9waEhLa1R1?=
 =?utf-8?B?SzlrR1JjdFo5eDdNYzR3LzlPNmJlSHNzT015WW96eEhnZWxnWS9XcHZ5aW5G?=
 =?utf-8?B?MmRraUFBZUlweENkMHhEa2laV1A4ZkM3U3NkWFZqanVCdFd0QnFaMDZtVjBT?=
 =?utf-8?B?T2t6WU9VWG9iWVJCaldxMjZERFB0VjA3dFl1bmpjNkk3M2dWdnZPb3JGWXFW?=
 =?utf-8?B?MFN3SkVLaVdPRjJFSmdJT3BWeU1wTGYxemdNM21yTmxVbWNMd0o3RFFMOWE2?=
 =?utf-8?B?MDhMamdSemV6VFVZN1NnbjZ1NnRhQzhJWEQvc09DeWFydWdhMnVIekExRGs3?=
 =?utf-8?B?cm5sU21PUWsvQ1lmd0tpSnkzT2E1Z2w0OE1jdXI3aFZKWWwzZ2UxaGRqZDJV?=
 =?utf-8?B?MllmTDJaQUlRSzdISzcvM3FjdkQrSTBxeHIzK0hTRjQxekxRRTdqTEI1UTNB?=
 =?utf-8?B?SHh0WXJCYkNHNzhJUHdGOThzWHo4aGxLeU5tK2FnajBLZWw3NlRHUUFTelU4?=
 =?utf-8?B?a2xxdm8zSk9EbXVWUWhXVmxYc0VQOEphWGM4L0o1dk80WUxteENEem4zSTdT?=
 =?utf-8?B?aXNJdFBtaFdmNSt5UzZXeEFJNC9wTjVLeUsvY2ZMZC9Pb21HQVhhSW9kNXpJ?=
 =?utf-8?B?MHRGc0lOMGh1UW4zU2N6L2k1S1NQbU9qNEtRanQ3ZW5NdVlOQ1laVEJ0ME5n?=
 =?utf-8?B?cXhuS0ZMVVp5VlBkU0tnV3cwUHQrMWZMejBVc295WC9OdVA5cXBYRXB5OW5N?=
 =?utf-8?B?WEcrNllVQituUmYwaWtqNm9IS0JBTmc2cFErditySDRudFZFam1ZSXBqUDJN?=
 =?utf-8?B?VzhzQWRLOWYrNk5DU3hVbWtPSlkrMHlaLzhUdnlUNGsrYmVteEZwVVRVbElw?=
 =?utf-8?B?SkdCWW9aM1JRTldJUlZWWTYxSmVKT25DazF3Vkl4VnFzY2NLM0x2TU9QQ3VK?=
 =?utf-8?B?T0hxNWRKSjZOZHZwbk4wTmh3ZGUwTGlFSGpXbFNUY203clJ3YlJITDQ5c054?=
 =?utf-8?B?Yk1qSDI5VFh2U053NlcvYXltRnZ4TDdrNXIwbXA0dmg1YmY3N2hRR1llNlQ1?=
 =?utf-8?B?bnRlK1Q3a3pYMDErNFFJUEk0WlIyRGt5OHV4OVhCd1JLS0JycDhoK2RFbTc5?=
 =?utf-8?B?ZWpJaGo4dnVQaC9CZjVHL0tobDNhS1VUZDJ4a1JOdE13TTZienV0TFJxczNx?=
 =?utf-8?B?MTBOWis5S2RyZlU2NEF6OENONVdTbklWRHRaWXBvTkxJYzcyZU83dm1kRlZM?=
 =?utf-8?B?ZERzSS9ZOWlwZHRkTEVtNjZBVDBMdFVFMFNKRkxjaksvTkhuSmFrK28xbTVH?=
 =?utf-8?Q?gsuALUoECTua4WWg=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Iw04pqzYw/xibKV6uia+JeyflUX5Zwy4XZS3afF7OqC41R5/h3D300O8MX1Ol3E/JyrHpMzmEltyayj7+mvdTtHzjFqZY/xi4Gfw1i7wmIIlRf+agAAjRWloVgcvowZi3TnA6Lnc+nK9IzbonuQSWCDVBb0F5W09+9r39ViJUzd146CF5XZ9T4Brcq8PPYp2iQyeglfHnLGxSC8GFHSUEGRIgtgLVBQYG/IjYNlUy2a1FE5hCQTfMOrDrwWZmXwICohNrPbsWnr62+nRFnbtTxthukPCtCtEzirJHU6UHXbxnmecMvwOKRFHoZiqVD0w6DBksOO8g/vwAPRplPAtQg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 037b3e43-a34b-4809-b1fe-08df5cb1b4e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 02:50:42.3778
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ac7nNVMX7WZ5iR9NcaI0jkoTxsot97/0gYhj6/iSYqajG8nVqYkkTWuKJVbo1Vks065Y+UyckvtZyhd+LdDjQMO+aYtjjzVJb9u3yer00hw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR03MB968094
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_185048_325380_30A14B18 
X-CRM114-Status: GOOD (  28.65  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> 
> spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
> and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
> spi_nor_parse_sccr(). When SFDP lists the multi-chip map but no usable
> SCCR map (none, or one shorter than 22 DWORDs, which is rejected and
> rolled back), vreg_offset is still NULL, devm_krealloc() allocates it
> without zeroing, and entry 0 is never written. The Spansion fixups then
> use it as the die 0 register address; their check
> (!n_dice || !vreg_offset) does not catch it.
> 
> The parameter headers can come in any order, and when the multi-chip map
> is listed before the SCCR map, spi_nor_parse_sccr() later resets n_dice
> to 1 and the offsets of the other dice are lost.

Yes, this needs to be fixed.

> 
> Parse the multi-chip map after all other parameter tables, so it always
> extends a parsed SCCR map, and reject it when there is none, so it is
> dropped like any other bad optional table.
> 
> Found, fixed and tested with an AI coding assistant (Claude); reviewed
> and submitted by the author.
> 
> Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> v1 -> v2:
> - Subject was "ignore the SCCR multi-chip map without an SCCR map": the
>   multi-chip map is now parsed after all other parameter tables, so a
>   map listed before the SCCR map keeps its offsets (v1 left that case as
>   it was). A multi-chip map without an SCCR map is still dropped.
> ---
>  drivers/mtd/spi-nor/sfdp.c | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
> index 4d77354ee..4baa1285f 100644
> --- a/drivers/mtd/spi-nor/sfdp.c
> +++ b/drivers/mtd/spi-nor/sfdp.c
> @@ -1422,6 +1422,14 @@ static int spi_nor_parse_sccr_mc(struct spi_nor *nor,
>         size_t len;
>         int ret;
> 
> +       /*
> +        * The table only describes the additional dice. Die 0 comes from the
> +        * SCCR map, so without a parsed SCCR map vreg_offset[0] would be left
> +        * uninitialised.
> +        */
> +       if (!params->n_dice || !params->vreg_offset)
> +               return -EINVAL;
> +

Even if SCCR map is missing, should we collect SCCR MC info anyway so that
vendor/chip fixup can just fill the vreg_offset[0]?

>         len = sccr_mc_header->length * sizeof(*dwords);
>         dwords = kmalloc(len, GFP_KERNEL);
>         if (!dwords)
> @@ -1537,6 +1545,7 @@ int spi_nor_check_sfdp_signature(struct spi_nor *nor)
>  int spi_nor_parse_sfdp(struct spi_nor *nor)
>  {
>         const struct sfdp_parameter_header *param_header, *bfpt_header;
> +       const struct sfdp_parameter_header *sccr_mc_header = NULL;
>         struct sfdp_parameter_header *param_headers = NULL;
>         struct spi_nor_flash_parameter *save_params;
>         struct sfdp_header header;
> @@ -1695,7 +1704,8 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
>                         break;
> 
>                 case SFDP_SCCR_MAP_MC_ID:
> -                       err = spi_nor_parse_sccr_mc(nor, param_header);
> +                       /* It extends the SCCR map: parse it after the loop. */
> +                       sccr_mc_header = param_header;
>                         break;
> 
>                 default:
> @@ -1716,6 +1726,15 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
>                 }
>         }
> 
> +       if (sccr_mc_header) {
> +               save_params[1] = *nor->params;
> +               if (spi_nor_parse_sccr_mc(nor, sccr_mc_header)) {
> +                       dev_warn(dev, "Failed to parse optional parameter table: %04x\n",
> +                                SFDP_PARAM_HEADER_ID(sccr_mc_header));
> +                       *nor->params = save_params[1];
> +               }
> +       }
> +

I think the change like below can address the case SCCR map comes later
than SCCM MC map, doesn't it?

@@ -1389,9 +1389,10 @@ static int spi_nor_parse_sccr(struct spi_nor *nor,
                        ret = -ENOMEM;
                        goto out;
                }
+               
+               params->n_dice = 1;
        }
        params->vreg_offset[0] = dwords[SFDP_DWORD(1)];
-       params->n_dice = 1;
 
        if (FIELD_GET(SCCR_DWORD22_OCTAL_DTR_EN_VOLATILE,
                      dwords[SFDP_DWORD(22)]))

Thanks,
Takahiro

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
