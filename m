Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0E6606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 10:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i4Bl6EDf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=chMNoWe7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KQsDQYKAsC+eRTNlqjTk68VLtoAPkU+HLQL+VYCYdNs=; b=i4Bl6EDfCnW5gG4pO5cgkXsn5o
	EsdO3Oh0NpvdFCtkJJV9BqJSSds27ics6SzhZbyYMHWhS4RXQHOSHNBbRklHW6/9sMfZatRF42/oI
	vlHB09H/tmpfQHM8TJPNyz5AxpKEumR5f5lSTrylryOdmialHhdQcqmsE1sZK6Dg5zdzHw5P378My
	jmrAKtMaUMEmCSjCpO4dIdQJoXWIOrBY9Zp7+BIbN+cD04xVT/WpQrriA9hDWfJw+YJHofW+7vxrT
	8m8LckQdki2VUL1Q3WPLWf5Y7PLpxdFHGK/SUqRpawG2z8OSMt7lMoI6SaA+hUYqN8T0M1KaNyX9M
	UPAT1r8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyo5-00000004B2H-0nTj;
	Mon, 30 Nov 2026 10:40:25 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyo2-00000004B11-0pSZ;
	Mon, 30 Nov 2026 10:40:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XfN5g7v9LtuHdRj+owjW/hypAR1LhJBVBTU7Y1UITYgP23zbv5XPDYgLIaGvfu8kTaU+DDawg34/vWrIWqLgC6jg/jjhMlFTmmwmnp55ISaq4ApHjOLbBC10tr5gZubvfgTERQdN5ttlisqHnBjZgigmFM0JqyMFPAD+A/9gQAe6YyrtVRfK8pHXsp3KokzTcjWPCU1tShmA8org50Vx6I9Z2sXAQTZV4c/ov1Rgl7axHjK8+GBU+6jj1nP221+Ldvx42W8eSynpdZf7MkKHxejOnRBw/dRyApcOnwLti9TdhwdNE76tKH2iy4wFNLkN3BEZdAF2O2ekP/6ogsdHMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZLTsSKJTUsEnTRlcimtsAQzYedhLPqH1T/YUTAYggYM=;
 b=aaP4QpzhFqeNB5N34lIDk7lSC6SWTNBAgichBuZerLX6PBvU2JAxbGy1H6/sAExIVHHMy7qGiOF/8a6gwW7mrCS5t/sx4OnUxH6GwTwluGxwTfVqMY7SW/q5MyF7JId/DAvObNHAhGAEDRUKkurMsc42JnKpwjbk+IzvqGGVVqyqq0y5l6qPavcLovW+Ph0s2k/9x5W7xY/9HN/tbbxH6XMnNnTduCdUTveoTCBqWt3Up4/k6DHPlVWurJ6JVtvjjaoKYbyo3ZQRIQ2NIckc2AmYNj3ugpZ3S8jFAt3Qw1LL5DWVTPF7DsNkIuJH7nYgOclcoqinQvzhGQb4n6sTHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZLTsSKJTUsEnTRlcimtsAQzYedhLPqH1T/YUTAYggYM=;
 b=chMNoWe7wLG/Rh9m9gcY3M3v3E5XbqGBCTXkHy53x/frNV7qUUj3yx/6QNIZcneCnd6oYI5YGqnP2L8RLTRrIGCQjK3xamQuZsQdsX4DS4hXsAM3oN+FqjyOyyFyR34sxzN6J/F8akr0KYu4HZUxLCXbYaJa/IdvV+GY/kLYfpPSNRfpiXFBe7N8rpvi1gaioUNv8dTjfgJyVil190U+uudoEFbxSNZS9Per8ehkjmFan3evv5WQa4YH4qITgwCSCfsoA7XWvbKBBX2QCJ4mE+c/jRyJwkMdn0X7ANdFcyGPJipYIA/AFog2cwy5zEZyyclIBzJwIkEe9QKiZXmlEg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by PAXPR04MB8864.eurprd04.prod.outlook.com
 (2603:10a6:102:20f::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:40:15 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:40:15 +0000
Date: Mon, 30 Nov 2026 18:45:24 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Mark Brown <broonie@kernel.org>,
	Liang Yang <liang.yang@amlogic.com>,
	Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?utf-8?Q?Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-mtd@lists.infradead.org, linux-trace-kernel@vger.kernel.org,
	Frank.Li@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH RFC v2 06/35] spi: spi-mem: Add support for dummy cycles
Message-ID: <20261130104524.i57i4bceokdcmoys@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-6-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237589@kernel.org>
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-237589@kernel.org>
X-ClientProxiedBy: SI3PR01CA0001.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::17) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|PAXPR04MB8864:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c6280a3-df10-4b26-6de0-08df4ece516e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261102130727099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: KsyurE4WxzOiOoazqyKy05kT1JHozrCm/gLNJhSvHw041SSmxgE1xb8/as0U9ZEaHuhWGXEBAgB2VG3ujHwh2etWL1g+JNqiYjj3GCwHMeevLwgPiUGMyLrEWDrFsgLaJamHLq+NNUowVKjCm3MSpRG2oyCC+UIastwyMzhH9xZpvnEMCjPFwtz5B8mmSvtZ/wNbTcw9klpsVf4QO8UBG/V+QbrHFY0i2PbFqQ9G7S6RVlOfbQtJE3RvFAf25M4G2oU+GSv1L1zMxkn9e8MI9ovrYI87xIsprHd2II3qQDueOnfPhQuZLK33ZqeoI/sCv17asX/zsv0Pgl7DHyfUd1bcPtBuaV6SKkJ88hL1SkJ74pVykLvAX/+LFclDdtwRavFA0WT3vzXPJ/nAJn/XsPh0DBe3VKn3n3T9F7W2CgrOehA09yvy0KSQNbJJleOutVbM7TFodCENL+a2Fww27T8caDsoNPiKc+u+cRZu1wWVit0LPZfTKUu8fChdlUAxaMTW/SwYc596WsnjjidqKsoVq5tOAoBkUFYoY0o69kykuFVMfoFZqgFGUC2aE9zJC6eoS0/GNO6vJnpCbom8BNWYqtEd6etyaJzrORYRV5k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261102130727099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NVlMMDZrWHBMM1YrelpOOE1FenM5MXlodUUrQlBDY0w4M0RTUWpNdHF2RGtj?=
 =?utf-8?B?RzkvaW1DSDdQUXpyWE9seUk4cGRZaS85U09IVmRUcEtNNDYvdmpBQ0V0ZGh6?=
 =?utf-8?B?N1VtSVgxT3ErQ3BpK0hXY1RGci82di9TZXY0ajVpNnp2NHIvbTBJaVRpdkxE?=
 =?utf-8?B?QlNCZndWaHI1QzdldThFK3NWcDNhdkh3SU9NZUZkd0lQc2JaRTlPMjZWUFJT?=
 =?utf-8?B?ekx2a0psLzAySVA2VlVUYU91ZG5mdGsxODhNanp3R1FsdmhtRElnVmxCb3Bv?=
 =?utf-8?B?ZjEyRGwwbkRsd283d0FCY1ZFamR2ZVV5Q0FPSjlOOWI1TkllbXgzd2x5RDJv?=
 =?utf-8?B?UjB1NzRnbk15bkU5TzltUXQzdXZVOHZyMllHM3RZVnFMM0xpK0phMkxxaElz?=
 =?utf-8?B?YVdhSFhyeXg3MHRTOUlBU05ydnlhMGxIcjFQa2Vaczg5U1F4NnpEWG5EWnpk?=
 =?utf-8?B?WHF3eUFJU2lMVURIQTR2NERsUURtQzlRNUw1MHUraUQzVXBtbTFPTFpNTjVz?=
 =?utf-8?B?L0kxWnFjQ29nTUdiSmwrVms0VWN1SjUwaUYvSmxRWGFmS3pPOWswMlA4VEJm?=
 =?utf-8?B?RnNHVkdxdUdWWmNIVHBVVlVRTmd3U0pUd2Rnb2lOalB5c08vbEU1OHdQWFhS?=
 =?utf-8?B?akVkdGZDeXdiOThCR3p5OC94ZThDRVVEL1c4b3lWZFJQNlBOaTUrbVJYSEV1?=
 =?utf-8?B?a216RUpqUEQ5WjZSWDVtc1RnaXBTbFo1KytOY1hLN1c1MG1PZnpGVHVoL2Ex?=
 =?utf-8?B?cy9kUTJhdWpSd1JkQ2REeEUxbVhNZkFOVjYyeWZSazlDSEhoUHVCWTQxMHg1?=
 =?utf-8?B?VkZ6S3BTTlB4bS81dVQycDVqOUJhdUJkdGNDMHFDY21DTlFUcWNqdGRpQW1Z?=
 =?utf-8?B?YUY4Nmh4OVJMbkJWTDhzT0JsRHJLU29icnhxNHZndTY4M1FMUTd3Z0dwdk9j?=
 =?utf-8?B?bUtVdnRMZldYRnlsNDk5OVdtNXZibGdObE41NDF6QVczQWlVTXVkdm9LV0k2?=
 =?utf-8?B?RGdtVGQ4NlNDd0ZWRXMxajUzMExOYlZoSE84eUY4VnVTSmhUdWtXb1UzRlJo?=
 =?utf-8?B?MTNUR2tRN1BQcE5lUUNKR0ZFeVpQdnBmdUhyWnFURUlZTVpsTlFoc0pPNTA4?=
 =?utf-8?B?ekFDVGhZeUVYRSsrS1IzMm92MlgyUmRYcFhuRUxkTVljUlc4b3pWQ0pIdlBl?=
 =?utf-8?B?czN5aDVTMWRTK3FaLzNTUCsrbjVNTzA4MGo0Y0V3akhLNUJKLzMvU25DSU4w?=
 =?utf-8?B?V0lzaUo5T2RLMkZYZW9yZE5IWlBHcUx5SHhMb0J3bWRvb3pWdjljczlpNHI0?=
 =?utf-8?B?NkZ1YVFvUVpqL1JoTHc1UGFFRWwrdzM5ZTd0Q2JlVlE5OXg2bkovWmd3eGNS?=
 =?utf-8?B?SjJoUjY1OWdSODFNeEkzTW5pN1ZwK01YVmVrVDVERk5vb0o1RXFHWXVQSkNy?=
 =?utf-8?B?azlyRUh2bm9aNkhKb21UeFMzbjd5Sk1DRjhWZVhSdDRkd21JNmVuRGM1ZmVY?=
 =?utf-8?B?dCtMaHdWc0g5cW9BTXBseWJNR1Vqcm9XdS83RmNtUHBzVGRIM1Myb3RHeW5k?=
 =?utf-8?B?dTZyR0N0SnJBaElIRFA4cjBpTjNTZzNBUlNnSFlKYTRCR3FrZCtLZVRTZGNQ?=
 =?utf-8?B?SWFLU3FqWW1zTHVMN0d4YXg0Tmd3Mm1xRStoemZFRjhFVWJGdHN1cnNXOXlv?=
 =?utf-8?B?TThFUXhONXp0YjJMK0pzOXZ3UWh4V2J0WnJ5OG40VS9CaXZhYTF5dXVKVFdR?=
 =?utf-8?B?TGNCRGkwYlBqcVowMmptSnlLSGZWZ2FVSnBqSGJraEQzeVdpU29ZaHY1bTgv?=
 =?utf-8?B?bDhWWVBBemNtekpHSU1hYnBvdTZ1M0JjNWtoM2xhbVhXSmFpdVRMQXVDMEpF?=
 =?utf-8?B?V3UyaGQ0VEMwYVkwUDBhbTZZUXFOQjhSNEFvZDlMU0pIa1N4c2tqNm9INDB3?=
 =?utf-8?B?cy8reVZ2TGY3K0JkT2dYTG9RaHJWQzVENEJTUStrZnpWTURrdVB3SlZrZUtM?=
 =?utf-8?B?b0dqZTAzeVVSNnpqWFlVOGFMMmRIbEZEbm1aRGFnUys0VjFvMXFYa2o3YUJx?=
 =?utf-8?B?TFhPSEtsN29LVHJna2s3dmJOUzlNZjJNYVpPUnFJU1B6Z0xVWUVMNTdZeGhV?=
 =?utf-8?B?dnQ2Ny8vcGoxMWhNVytDbWloazJBc2pLc21pVXV0aDBEU2Z1VXNsRmZCQndv?=
 =?utf-8?B?L2lBQkNDNHF1SHhjeWppK25xdlRFUlcxbnQ5WmRtRXdWUXhraUdxVEN0Umpl?=
 =?utf-8?B?RzZETnFnd2JWTGV3RTZJdVJWUXQ3alJ6aEp5ekhlWEZrKzAvMEZQb0VBQWhQ?=
 =?utf-8?B?NkE2WSt5VE8rZjIyNGdET3RaM3AvUGEybFQ5UDQxR2I2VFRIakVDR0JIZGdH?=
 =?utf-8?Q?5sT+zsDWKF0oTN1800uP6h8bcIcI/YUO86KmS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c6280a3-df10-4b26-6de0-08df4ece516e
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:40:15.0395
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1xg2IGg8dq6hdqKapBu+KDTVkAV6mIjZIJD65AcqfrOB9xApbm4WOnJjC1xmCyF7Y09xr7PwuP06Fq9aY10XP2FVHrBrE5FgqVHJgUPs5LOwb5gJ3VQBI6P8SHV4xZMJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8864
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_024022_379171_4B06FCDD 
X-CRM114-Status: GOOD (  27.52  )
X-Spam-Score: 0.0 (/)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDI6NDM6MDNQTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01l
ZGl1bV0gc3BpOiBzcGktbWVtOiBtaXNzaW5nIGR1bW15Lm5jeWNsZXMgY2hlY2tzIGluCj4gICBz
cGlfbWVtX2RlZmF1bHRfc3VwcG9ydHNfb3AoKQo+IC0tCj4gCj4gY29tbWl0IDUzOTk2NTQ3MjEx
OTViZmY0OTMwM2JjNjE5YTA0ZGIyOTBjMjJjNTIKPiBBdXRob3I6IE1pcXVlbCBSYXluYWwgPG1p
cXVlbC5yYXluYWxAYm9vdGxpbi5jb20+Cj4gCj4gc3BpOiBzcGktbWVtOiBBZGQgc3VwcG9ydCBm
b3IgZHVtbXkgY3ljbGVzCj4gCj4gVGhpcyBjb21taXQgYWRkcyBhIGR1bW15Lm5jeWNsZXMgZmll
bGQgdG8gc3RydWN0IHNwaV9tZW1fb3AgYW5kIGEKPiBkdW1teV9jeWNsZXMgY2FwYWJpbGl0eSB0
byBzdHJ1Y3Qgc3BpX2NvbnRyb2xsZXJfbWVtX2NhcHMsIGNvbnZlcnRpbmcKPiBiZXR3ZWVuIGR1
bW15IGJ5dGVzIGFuZCBkdW1teSBjbG9jayBjeWNsZXMgZGVwZW5kaW5nIG9uIGNvbnRyb2xsZXIK
PiBjYXBhYmlsaXRpZXMuCj4gCj4gTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIw
MjIwOTExMTc0NTUxLjY1MzU5OS0xLXNlcmdpdS5tb2dhQG1pY3JvY2hpcC5jb20vCj4gTGluazog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjUwMTE1MTM0MTU4LjE5OTA4LTEtcHJhdHl1
c2hAa2VybmVsLm9yZy8KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3NwaS9zcGktbWVtLmMg
Yi9kcml2ZXJzL3NwaS9zcGktbWVtLmMKPiA+IGluZGV4IGExZjEyOWM0NzY5ODQuLjE2NDIzODhi
NzAwNDggMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL3NwaS9zcGktbWVtLmMKPiA+ICsrKyBiL2Ry
aXZlcnMvc3BpL3NwaS1tZW0uYwo+IAo+IFsgLi4uIF0KPiAKPiA+ICsvKgo+ID4gKyAqIENvbnRy
b2xsZXJzIGVpdGhlciBwcm9ncmFtIHRoZSBkdW1teSBwaGFzZSBpbiBjbG9jayBjeWNsZXMgb3Ig
aW4gd2hvbGUKPiA+ICsgKiBieXRlcy4gQ29udmVydCB0aGUgcmVwcmVzZW50YXRpb24gdXNlZCBi
eSB0aGUgb3BlcmF0aW9uIHRvIHRoZSBvbmUgdGhlCj4gPiArICogY29udHJvbGxlciBleHBlY3Rz
Lgo+ID4gKyAqCj4gPiArICogUmV0dXJuOiAwIGlmIHRoZSBvcGVyYXRpb24gaXMgbG9zc2xlc3Ms
IC1FT1BOT1RTVVBQIG90aGVyd2lzZS4KPiA+ICsgKi8KPiA+ICtzdGF0aWMgaW50IHNwaV9tZW1f
Y29udmVydF9kdW1teShzdHJ1Y3Qgc3BpX21lbSAqbWVtLCBzdHJ1Y3Qgc3BpX21lbV9vcCAqb3Ap
Cj4gPiArewo+ID4gKwlzdHJ1Y3Qgc3BpX2NvbnRyb2xsZXIgKmN0bHIgPSBtZW0tPnNwaS0+Y29u
dHJvbGxlcjsKPiA+ICsJaW50IG47Cj4gPiArCj4gPiArCWlmIChvcC0+ZHVtbXkubmN5Y2xlcykg
ewo+ID4gKwkJaWYgKHNwaV9tZW1fY29udHJvbGxlcl9pc19jYXBhYmxlKGN0bHIsIGR1bW15X2N5
Y2xlcykpCj4gPiArCQkJcmV0dXJuIDA7Cj4gPiArCj4gPiArCQluID0gc3BpX21lbV9kdW1teV9j
eWNsZXNfdG9fYnl0ZXMob3ApOwo+ID4gKwkJaWYgKG4gPCAwKQo+ID4gKwkJCXJldHVybiBuOwo+
ID4gKwo+ID4gKwkJb3AtPmR1bW15Lm5ieXRlcyA9IG47Cj4gPiArCQlvcC0+ZHVtbXkubmN5Y2xl
cyA9IDA7Cj4gPiArCX0gZWxzZSBpZiAob3AtPmR1bW15Lm5ieXRlcykgewo+ID4gKwkJaWYgKCFz
cGlfbWVtX2NvbnRyb2xsZXJfaXNfY2FwYWJsZShjdGxyLCBkdW1teV9jeWNsZXMpKQo+ID4gKwkJ
CXJldHVybiAwOwo+ID4gKwo+ID4gKwkJbiA9IHNwaV9tZW1fZHVtbXlfYnl0ZXNfdG9fY3ljbGVz
KG9wKTsKPiA+ICsJCWlmIChuIDwgMCkKPiA+ICsJCQlyZXR1cm4gbjsKPiA+ICsKPiA+ICsJCW9w
LT5kdW1teS5uY3ljbGVzID0gbjsKPiA+ICsJCW9wLT5kdW1teS5uYnl0ZXMgPSAwOwo+ID4gKwo+
ID4gKwkJcmV0dXJuIDA7Cj4gPiArCX0KPiA+ICsKPiA+ICsJcmV0dXJuIDA7Cj4gPiArfQo+IAo+
IFsgLi4uIF0KPiAKPiA+IEBAIC0zMjEsNiArNDQ4LDkgQEAgYm9vbCBzcGlfbWVtX3N1cHBvcnRz
X29wKHN0cnVjdCBzcGlfbWVtICptZW0sIGNvbnN0IHN0cnVjdCBzcGlfbWVtX29wICpvcCkKPiA+
ICAJaWYgKHNwaV9tZW1fY2hlY2tfb3AoJmV2YWxfb3ApKQo+ID4gIAkJcmV0dXJuIGZhbHNlOwo+
ID4gIAo+ID4gKwlpZiAoc3BpX21lbV9jb252ZXJ0X2R1bW15KG1lbSwgJmV2YWxfb3ApKQo+ID4g
KwkJcmV0dXJuIGZhbHNlOwo+ID4gKwo+ID4gIAlyZXR1cm4gc3BpX21lbV9pbnRlcm5hbF9zdXBw
b3J0c19vcChtZW0sICZldmFsX29wKTsKPiA+ICB9Cj4gPiAgRVhQT1JUX1NZTUJPTF9HUEwoc3Bp
X21lbV9zdXBwb3J0c19vcCk7Cj4gCj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gU2hvdWxkIHNwaV9t
ZW1fZGVmYXVsdF9zdXBwb3J0c19vcCgpIGFsc28gY2hlY2sgb3AtPmR1bW15Lm5jeWNsZXMgaW4g
aXRzCj4gZHVtbXktcGhhc2UgRFRSIGFuZCBidXN3aWR0aCBjaGVja3M/Cj4gCj4gV2hlbiBhIGNv
bnRyb2xsZXIgYWR2ZXJ0aXNlcyBkdW1teV9jeWNsZXMsIHNwaV9tZW1fY29udmVydF9kdW1teSgp
IGxlYXZlcwo+IHRoZSBkdW1teSBkdXJhdGlvbiBpbiBvcC0+ZHVtbXkubmN5Y2xlcyB3aXRoIG9w
LT5kdW1teS5uYnl0ZXMgc2V0IHRvIDAKPiBiZWZvcmUgc3BpX21lbV9zdXBwb3J0c19vcCgpIGFu
ZCBzcGlfbWVtX2V4ZWNfb3AoKSBjYWxsCj4gc3BpX21lbV9pbnRlcm5hbF9zdXBwb3J0c19vcCgp
LiAgQmVjYXVzZSBzcGlfbWVtX2RlZmF1bHRfc3VwcG9ydHNfb3AoKSBvbmx5Cj4gdGVzdHMgb3At
PmR1bW15Lm5ieXRlczoKPiAKPiBkcml2ZXJzL3NwaS9zcGktbWVtLmM6c3BpX21lbV9kZWZhdWx0
X3N1cHBvcnRzX29wKCkgewo+IAkuLi4KPiAJLyogeFMteFMteEQteFMgaXMgbm90IGFsbG93ZWQg
Ki8KPiAJaWYgKG9wLT5kdW1teS5uYnl0ZXMgJiYgb3AtPmR1bW15LmR0cikgewo+IAkJaWYgKG9w
LT5kYXRhLm5ieXRlcyAmJiAhb3AtPmRhdGEuZHRyKQo+IAkJCXJldHVybiBmYWxzZTsKPiAJfQo+
IAo+IAkvKiBCdXMgd2lkdGggY2FuIG9ubHkgZ3JvdyBhY3Jvc3MgcGhhc2VzLCBpZS4gMS00LTEs
IG9yIDEtOC00IGFyZSBub3QgYWxsb3dlZCAqLwo+IAlpZiAoKG9wLT5hZGRyLm5ieXRlcyAmJiBv
cC0+YWRkci5idXN3aWR0aCA8IG9wLT5jbWQuYnVzd2lkdGgpIHx8Cj4gCSAgICAob3AtPmR1bW15
Lm5ieXRlcyAmJiBvcC0+ZHVtbXkuYnVzd2lkdGggPCBvcC0+Y21kLmJ1c3dpZHRoKSB8fAo+IAkg
ICAgKG9wLT5kYXRhLm5ieXRlcyAmJiBvcC0+ZGF0YS5idXN3aWR0aCA8IG9wLT5jbWQuYnVzd2lk
dGgpIHx8Cj4gCSAgICAob3AtPmFkZHIubmJ5dGVzICYmIG9wLT5kdW1teS5uYnl0ZXMgJiYgb3At
PmR1bW15LmJ1c3dpZHRoIDwgb3AtPmFkZHIuYnVzd2lkdGgpIHx8Cj4gCSAgICAob3AtPmFkZHIu
bmJ5dGVzICYmIG9wLT5kYXRhLm5ieXRlcyAmJiBvcC0+ZGF0YS5idXN3aWR0aCA8IG9wLT5hZGRy
LmJ1c3dpZHRoKSB8fAo+IAkgICAgKG9wLT5kdW1teS5uYnl0ZXMgJiYgb3AtPmRhdGEubmJ5dGVz
ICYmIG9wLT5kYXRhLmJ1c3dpZHRoIDwgb3AtPmR1bW15LmJ1c3dpZHRoKSkKPiAJCXJldHVybiBm
YWxzZTsKPiAJLi4uCj4gfQo+IAo+IHRob3NlIGNoZWNrcyBhcmUgc2tpcHBlZCB3aGVuZXZlciBv
cC0+ZHVtbXkubmN5Y2xlcyBpcyB1c2VkLCBhbGxvd2luZwo+IG9wZXJhdGlvbnMgd2l0aCBpbnZh
bGlkIERUUiB0cmFuc2l0aW9ucyBvciBkZWNyZWFzaW5nIGJ1c3dpZHRoIGFjcm9zcyB0aGUKPiBk
dW1teSBwaGFzZSB0byBwYXNzIHNwaV9tZW1fc3VwcG9ydHNfb3AoKSBhbmQgcmVhY2ggY29udHJv
bGxlciBleGVjdXRpb24uCgpJIHRoaW5rIHRoaXMgaXMgYSBmYWxzZSBhbGFybS4KClJlZ2FyZHMK
SGFpYm8gQ2hlbgo+IAo+IC0tIAo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTEyNy1tYWNyb25peC11cHN0cmVhbWluZy1zcGktbWVtLWN5
Y2xlcy12Mi0wLTVjOTNmNWU1ZDYzMEBib290bGluLmNvbT9wYXJ0PTYKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vz
c2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1tdGQvCg==
