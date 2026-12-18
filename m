Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20408606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 03:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tfamQlfy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Sy9SgmQQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=cf0a0tkx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VlenaDDq56HEpQmhV+yoQGOreHwte7ZMJF6LKfFBvhA=; b=tfamQlfyDasUOUCHE1ASsVvYXi
	GoXaIc6c7/xx+ytHCDZ0esCVzelayPL8VAPFGqb9Z7Pbo4Fbk9clS4ykcPRNlsxTgTqmjVMmfRrV1
	oyaZTKQSurBxhd0YGrxCl9RKR0ughdRFta1r0sMInBL0OenJ8kbg8OfBns2jOc5eZ5xlMqe3ZtEr2
	huJJ7BqasRDyPwAqp92BDkjtuOusKizCQ9EitDTDKlskovRqdWZ8NRQrYnmuH4GQtmJqcH7ZUo4Ti
	9OAlDLpMZyjqKSj+9WFW5OxTQX7WSmEB8V1MhXf1s5Il1rqsFb3vAVQswKEWK8f2oJD5VRSd48Rd8
	NUIGuj3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOa5-0000000176z-3TBQ;
	Fri, 18 Dec 2026 03:24:29 +0000
Received: from smtp9.infineon.com ([217.10.52.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOa1-00000001769-2rcm
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 03:24:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797564266; x=1829100266;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
  b=Sy9SgmQQ1SZOkat3NOg66aXAJ/fP7UUvDTxrOMbyqRRp+yyGUI/+lhMs
   6IJWMUQfdV77EiWHIxEt5mnBKo3RL1bHcCbc9nzeYHlsIJbZXhldw0HEP
   3UOCWF4MB4SzI9ePeve+E2xooJPiBElnjAnk66X5xmCl9O414s273e/o3
   A=;
X-CSE-ConnectionGUID: s0Pzcq0XTC2YE9UABMxtew==
X-CSE-MsgGUID: KBvMXhSdQRCNrot5IfW2vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="122924197"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="122924197"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:23:24 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 04:23:23 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 04:23:23 +0100
Received: from DB3PR08CU002.outbound.protection.outlook.com (40.93.64.87) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:23:23 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eQw4r4OR20nAJ8uM4fuwsOa9of6omJCv+qhs9BONYJ5LdpYO6QU3neS9wFYtDjGULltLJE/f0GlzdMvhEdLrJtgkLcGtB9CEx7DtWCQueKkDD+ymX88VEvasWn5tlcI18ydSHT9WklvtL0xj7tZvaCXa/klgH7bcHDnku18cKvgF9/v6qNXCr+NXKdmQuGnAnVGcExUFCZ18nBzuSWlzMmqN7/tGKC5ueDgA38s0o35C1ZVWcwwlSh6p2/xh+SLMm6pBHvZVpOnkyhBlGiPrYMzhGKA5XA0dQ0rhSR1YOp1KbNcMQxc9bl2DPR0vju+t3xFtGq7Fm7tF8p9Ykm3pEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
 b=utLxzfM1QhJIhd8/UN3gx2nAvDXtlUjtk8JsSbwWUcDsL3/ehjamoB6i/7FvUkD3H/a0xb81TW3Hen+3/KhcnIbs2IwBO0Z4ycu8uxFop2rjoCFfFuLimUmtsOwooFAUSWhjII165oY3lB4PqLFCcMg9RJpNrdhI1IIEvq0oe6KvufWMxrW+8LzGdbZ8YN6U88HTttOPiawsKLcWR25taty/sIaGUPRIgygUUt0g0YWSrka7PnaVCd74Lx2DyxTuUn86c3NeLRbJr2F9nqe8cKGVedjYexoBd1pMI1mLi6ci1kVKx5dnmAIY/sXQxQu82341aztwKp4Rpninzg3UQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
 b=cf0a0tkxhBZS2xiIl+cPLPcqJEEfMq5VFGyirjyRM8RAZQ0RTdY1nkZUWrPmFZGc9wD+FOJpo6NW8XvtJj6G1mr+xyiFcMkdhzgYNWRZZME6fA9C4cC7faa6a4Qx/fTSmuNAef5kGmqPjNcRWoMEDV6YZcM1SfDNSktmaS70Y54=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AM7PR03MB6151.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 03:23:21 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:23:21 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <tudor.ambarus@linaro.org>,
	<linux-kernel@vger.kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
Subject: RE: [PATCH v2 3/3] mtd: spi-nor: erase by die only when the dice
 split the flash evenly
Thread-Topic: [PATCH v2 3/3] mtd: spi-nor: erase by die only when the dice
 split the flash evenly
Thread-Index: AQHdjhNE8FwQE4GO7EGPZOBHrVueOLdiHDQA
Date: Fri, 18 Dec 2026 03:23:21 +0000
Message-ID: <MA9PR03MB672438AF03A8EEB1D2FBA0C7E1935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-3-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-3-c3c9f1ade589@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AM7PR03MB6151:EE_
x-ms-publictraffictype: Email
client-request-id: 95a80d99-ece1-436d-bd17-e8aabee512ea
request-id: 702f01af-0ca6-4f14-99b7-08df5cb64470
x-ms-office365-filtering-correlation-id: 702f01af-0ca6-4f14-99b7-08df5cb64470
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|260925021911599003|260925022911599003|261102123227099003|260925021311599003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: TEZC0DyNmTM7wJNmAp3x3aIcnlB4KMTrJF8i+VihZKnFNC4oZ2TBkys4T61wfTxb73JXlV8blQi0nkfd/0XQM002yoQBsuuUuTEwVPbVISCqFEZYSJwi+HJTIlI8qfc8BTZmf7vRX0vNiKJo2HgaOW+cwPlzD8T09Id36IMj2JwBNVsaF6TCfv/MBPaCIkO+lqTLCCsClPKW7CvILdFtGojaAn6FOvRRWkc6RFK2t/1r+891NqiB04xVE5DrtBqtQx8qPKTvZ+iJ+Hj/gdGPJLm1ifqKIqcTiTI6bCdwhLXHthN4fFhtIEpE75r0FjmlvfZIs83nLz9mj9El1SF6ae/bYxGNvuXyCg35GGrlv/jNASFjpcbRqzPzZ0bLvv3ToTf1cMTgJIdVnJBEuYKE4jfRRCpxLRpHZFjQ4Sinb3JYZ2Rgxk3XlaedHS+ohJuB9j+CuG8417ojxGygbPTgujwNnhemiFI1BEMScDN/Eysprna+8ZpGnzfG0MoogZwVl+L1mi2oGmz4QSOOjtry5hfgLNaKYYGRy7wwm8YItCgN8M0W4934JnDSDlfULIJnUdC4+L5lISqr28Ylmc0NKVjcHHv3L8UM7hD9BhSaGQ5S4rO8oHCQ9Hyx8+QGFeeKfG/sJ+RczO+kGWo18Mj95pFRyBQTKEDUNfsfyGK4jFY25vcrUCG6ZzvMtc375rBUbf2oG3OZnbmkUJG2Dj4/tsraCzzj+14Jf4v5MR5wbL8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925021911599003)(260925022911599003)(261102123227099003)(260925021311599003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d0gxT0FKYkNLOGtYUnV3bXNzTXNGeDE1S1JKVFgwanBLWlBrb3BFOTcyYXE1?=
 =?utf-8?B?YVMrSU1zTWY1TThxTW16Uy9IUUNNdm9Pb3V4SCt5Y0ozWDNXZDg5UlUxTzhN?=
 =?utf-8?B?TVB4WWtVbzVSTW9CZmR1OHB1TXhORE11djdNV0xWaTdhVXowUGd1eDJpdVMx?=
 =?utf-8?B?ZmcydFlDN3NNQkNLb0xBZVpYTUJmUlR3MnZrRTRzNXZSSklHczNhR0NPTWdt?=
 =?utf-8?B?eGJTSWYrYVc5d1V6b0lHNGNFdHNKalhYdDBYdzRPUXIxaTlJQkUxU2JBR2sy?=
 =?utf-8?B?S0FSWUJFRmFHQnNXbXRLVlJuWUJUOE9Mb2hVaXJiUHU4ZzkrL1hlSEg4byts?=
 =?utf-8?B?Q2RIZ0lnTDRENkxyNWswdzVPWmV3RUNoWVI0alJBbzcwa1R5M3hpblBldkds?=
 =?utf-8?B?c0dKSTJNcGdjby83cnZsam5Yem1iSldvczhwcnF3VzRiMnlsZ0h1TUlwRkd4?=
 =?utf-8?B?TkxEWEFEWWFOejVtRjdwQzZqcFhLQ2YxUUMydlVmV3hxbTlwMW1yaXpyU2ZM?=
 =?utf-8?B?MXQxbnp6MEthbXRKRm00Y1FsUTBBY1F2S3MxMHV4Y3BsdW9PYW5OZFNBNmZq?=
 =?utf-8?B?WGYrNzJ1M1Fwb25LMC9HQVNJSU4vQnFXS1hscWFlZ0RUU1JQSUYrd054ZjQ0?=
 =?utf-8?B?K1hYY0duK2kwRlUrZmdFMDQxc3hJT3g4eUwwOVE5QW5wckNaTlJFK2pBSzI4?=
 =?utf-8?B?T251QzhXNGFQS1hwMzlBeHVhUm9TWU1LMXhTU3o0Zk1yWjdEdVQ1ZlZlMmJ1?=
 =?utf-8?B?SGI2YzZuRjA3dVJ3UitMOEJPTGtiZWxaNkl3ckExT0FxemI5SW83UnI1NzNq?=
 =?utf-8?B?NHpQT0tNTXhMRHpNNTMvejdaSmtrNGhSbzVoeWRRODRpY0FPbEhmVFV2ZE45?=
 =?utf-8?B?SkpkUGJ5NFlHRzJrb3J4M2d4aDE4dDRRd04yMnRnWm44UkM2VHlWQVdLaFk0?=
 =?utf-8?B?dzZhbnBlQW5iOEVOSnJIWG1hb0N2TERoczM4US8xOEpFaVROUVBNRU5vdDlq?=
 =?utf-8?B?NGtUVWhHcVI2RnJ6OTBpNUJDOStOc0JsUEZtQkhhdzZZYk1sVHU2VXJmaHRo?=
 =?utf-8?B?RkQxY0NrK0NBN0ptMzFCNlJYdXFOb1hGWThNY3FmOTVPNjcrRVg0cEhsL1BU?=
 =?utf-8?B?QXRzSExwaUxGeVRpRm1JazFocUxoRXNPelFWaUxFd0hRdHZYTzd1VlpKS3g5?=
 =?utf-8?B?RHAyeW9ZRkUvaElKRm5yMEtaWWhyVFpqZTZsaHdxTUZ1S1hGWHlldHYyNTRT?=
 =?utf-8?B?U2pXd2drYy9LOWVrVFJxc01EWEZQY3V4TmJRQytyL3hRcm56bHVsNDdPMDk3?=
 =?utf-8?B?M2xuMkpSeUlQdDFDZjM5aVdnY3czTnIrN0s1aGhkV3FEc2JZdXRiejc0eG5L?=
 =?utf-8?B?dkUzMm4zSnY5ZDhLTzdGZ0dKTkdTUzJHV0FwcUYzQTJYVW9iZEFGM3FqeUZI?=
 =?utf-8?B?TGlFK3JGZWhxVUhBRFVoZENUTzN3SGQxS2s4T2lNQkV3NStDdmUyNDBwR3B1?=
 =?utf-8?B?OUlnYUQwVUEvb0JVVEV3MmFialpNSExRV3Y3N2lkK21QQ0JZM0w5V0FGdDcr?=
 =?utf-8?B?Q1VwREFQdG84a01FTkhkUS83VkFNeHZqUkZJZ09QT1k2ZnNuM1BWM0xjcHow?=
 =?utf-8?B?NmllZDBNVmkyNGQ3dEFubXhuTmlTTnhjN1c3Q0VCdlE3U1Y2b2Z0c2tmcFRR?=
 =?utf-8?B?ZHp5VlJRNG4xMzlzV3lIWDFldEFhTTFPSUhIWnVwSkN2Ni9ZZWhzUUNoQ1dt?=
 =?utf-8?B?S0V2R1BNZnpJeE9nMStwYmpjMjJPRHdhVTZvdXloZmh2SnpGM3dCSmJ2VVQx?=
 =?utf-8?B?RWQ4MlJUNnBuSkpxU1ZiTHg2YXhyUHN4U005SkluWUlCRCtuV2IyWWdTQWdp?=
 =?utf-8?B?am5xVnV1K2NuU1RyenVId1U3L1FDWHFsaThFL2pEdm1QblZzbnZESTBwcWJQ?=
 =?utf-8?B?ZW9iaDI4WVFyb2RCTG5LcHBEMG1ZcDJNTXpVbzNOY0Z3MDk0dDd6bVI0ckwx?=
 =?utf-8?B?VVZ1NWVjMzZlcEp6SE8yc3FuY0ZHVXQrL1E0ekF6cDBqQzd1VGhzVm5LdVBp?=
 =?utf-8?B?bGFNcHFDcDRMV3l1Y2dvWnRkS1JnVll1Nm9IWVVOTlpHWHhHR2NEa3AyN3Ar?=
 =?utf-8?B?K3lVUTdiUUVIT242K2RDWEdiam9VTzR0Ly9IY3YvNXVTSWVaMkwvYXpEUi9l?=
 =?utf-8?B?OXd0cmdCVysrOVhJVVhJdlFqTzJoS0Z6NnJDNGQ1c0xMd0kxbjV4cjZyZmdW?=
 =?utf-8?B?UkJDTzkwRGVHVU11cGN2cVBUMTFjenlPdnFHclh6bElXMUlFa2M1SlFpbFFm?=
 =?utf-8?B?ZFpDR256anlYSjgzcUJHcUNPdXA5alB0VEY5NjYrejV4Qm04T1krenorWlpn?=
 =?utf-8?Q?GRvzZX8aWXcNWdIk=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IUdLIwPi6Hkqkym9aYGqe3PqRmj8ZwYc6HTp3BKtncEXn07667nE0pkARinH5zkyz9OIS7YBii+TvnW3ANjq93rfhjLvriHa/op+ECgufopOF8HLGuzYz1IxY4HnEXreMLXI+tal7fBgopAWCmykd2rG3dwQhsvNpJZjluIRWS2TIRGxPHjc2ABNKcdyXiKibBYDq3XVOtNWAaqKNgsxju9qU4hnC45Fqx5Hf2x5kTnY84NzvMoERNLyTQrmsbjPGQhm2GUl8n2XzHQiTRVjRAR8XK7n9KHrl+wudXjOyZC7IEycfzsE3m8/0iFVDGfhKXzUzVwPqgTcHhVfPr6Wug==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 702f01af-0ca6-4f14-99b7-08df5cb64470
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:23:21.1852
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rR5LwC1XRidqGadlc0IMBEMW32H7zIz4er2vOT3LBRqFNTTeJ7JDyvCYo1ljl1+WfwNkMQ5pi18/Hf1cJ0wS6vCmXaMhvg+p/cHDjsxiniI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR03MB6151
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_192426_198918_398908DC 
X-CRM114-Status: GOOD (  24.79  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> 
> spi_nor_erase() uses die erase when the request covers the whole flash,
> or when addr and len are multiples of die_size, tested with the mask
> die_size - 1. die_size is mtd->size / n_dice. The size comes from the
> BFPT density and the die count from the SCCR multi-chip map or a vendor
> fixup, and nothing checks that they give equal, power-of-two dice. When
> they do not:
> 
> - the mask test accepts requests that are not die aligned. With three
>   dice on a 128 MiB flash (die_size 0x2aaaaaa), a 64 KiB erase at 0
>   passes and becomes an erase of the whole first die;
> - spi_nor_erase_dice() subtracts die_size until len is zero, which does
>   not happen when len is not a multiple of it, so it keeps issuing die
>   erases past the end of the flash (in the test it stopped only because
>   the fake controller refused further commands). spi_nor_erase_dice()
>   takes len as size_t; on 32-bit builds the subtraction wraps and can
>   reach zero: with one die and a 96 MiB density, a 32 MiB erase at 0
>   issued 43 whole-chip erases and returned success on ARM32, while on
>   x86_64 it ran until the controller refused.
> 
> Take the die path only when n_dice divides the size and, for a partial
> request, die_size is a power of two. Otherwise fall back to sector
> erase. Without die information (n_dice is 0) nothing changes: only a
> whole-chip request takes the die path, as before. A whole-chip request
> when n_dice does not divide the size then uses sector erase too, which
> is slow, but it only happens with these tables. So does a die-aligned
> partial request when die_size is not a power of two: slower, same
> result. All in-tree flash_info sizes are powers of two and the in-tree
> vendor die counts divide them, so no supported part changes behaviour.

Yes, and I don't expect multi-die devices with different die sizes in
the future.

> 
> Found, fixed and tested with an AI coding assistant (Claude); reviewed
> and submitted by the author.
> 
> Fixes: 9641423174d0 ("mtd: spi-nor: add erase die (chip) capability")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> v1 -> v2:
> - The die alignment check stays inside if (n_dice), as before the
>   series. v1 moved it out, so with no die maps a 4 GiB erase whose u32
>   length truncates to 0 took the die path (sashiko-bot). The older u32
>   truncation itself is left for a separate patch.
> ---
>  drivers/mtd/spi-nor/core.c | 19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
> index bc9c413df..c932f674a 100644
> --- a/drivers/mtd/spi-nor/core.c
> +++ b/drivers/mtd/spi-nor/core.c
> @@ -12,6 +12,7 @@
>  #include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/errno.h>
> +#include <linux/log2.h>
>  #include <linux/math64.h>
>  #include <linux/module.h>
>  #include <linux/mtd/mtd.h>
> @@ -1713,7 +1714,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
>         struct spi_nor *nor = mtd_to_spi_nor(mtd);
>         u8 n_dice = nor->params->n_dice;
>         bool multi_die_erase = false;
> -       u32 addr, len, rem;
> +       u32 addr, len, rem, dice_rem;
>         size_t die_size;
>         int ret;
> 
> @@ -1729,12 +1730,18 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
>         addr = instr->addr;
>         len = instr->len;
> 
> +       /*
> +        * Erasing by die needs the flash to split into n_dice equal parts, and
> +        * the alignment test needs a power-of-two die size. Neither is
> +        * guaranteed: the density and the die count may come from SFDP.
> +        */

So, why don't you check this after parsing SFDP?

> +       die_size = mtd->size;
> +       dice_rem = 0;
>         if (n_dice) {
> -               die_size = div_u64(mtd->size, n_dice);
> -               if (!(len & (die_size - 1)) && !(addr & (die_size - 1)))
> +               die_size = div_u64_rem(mtd->size, n_dice, &dice_rem);
> +               if (!dice_rem && is_power_of_2(die_size) &&
> +                   !(len & (die_size - 1)) && !(addr & (die_size - 1)))
>                         multi_die_erase = true;
> -       } else {
> -               die_size = mtd->size;
>         }
> 
>         ret = spi_nor_prep_and_lock_pe(nor, instr->addr, instr->len);
> @@ -1742,7 +1749,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
>                 return ret;
> 
>         /* chip (die) erase? */
> -       if (len == mtd->size || multi_die_erase) {
> +       if ((len == mtd->size && !dice_rem) || multi_die_erase) {
>                 ret = spi_nor_erase_dice(nor, addr, len, die_size);
>                 if (ret)
>                         goto erase_err;
> 
> --
> 2.53.0
> 

Thanks,
Takahiro

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
