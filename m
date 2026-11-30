Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE223606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 13:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2qBwT/sk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gTsV5h6P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=joVPqqY+GNW7b2m1CFocWb+TMVmUmRxOnpZWUHZ8J0o=; b=2qBwT/sk/X5uxADtWWBSFOuqgl
	HcVVFrlY95iELVUCMQBo6b06EZl1T+DnHjACIgh/iBM6FFpfoNA9o1Ibar7Sn7WGknWlj8Dm5DUGB
	HagnmBEs8J30ngJfddZgZGgq96NyNuS5drz5EIPLoZSueP6vTBULmDMjTwvcu9ZOmBWVTYec33Fr9
	mKxSbel5EH806LDj7LGB8POykO+O+IUzhNYHtN+ffawpZZvGiNB7EzZSOMvuzZUVLGGsFb6oRVJKy
	jXXjRMKzsP1VLdxRy6rK7XLy1eatu4LazOG+KcSy1O4kSyB4Uax8Iy/sYUmX6uQYoLQ7lSyQYG1Km
	o2PyML8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1F0-00000004fbT-0ETi;
	Mon, 30 Nov 2026 13:16:22 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1EO-00000004fOa-3e5c;
	Mon, 30 Nov 2026 13:15:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i3pCFScqkxnKkXWeD5ud4Nykb0oaztb9FdjitIRqom4CI1ayLqeVxAkFvNGvZOeh78olFkapqg1f/HKlSyjSBcNJeMKrlfs6IKCz2rmDAfWZcjRtiwXyTTYH9z7tBmjX2LcZUkW73nCMWgKxDYgmPxZlRc1yB8fL5CQ2qW2KkHKA+8fS1aO8su08vtblU0fZr8tk42QrTZ8cnmkA6TKGHlYwI9JDK8u5Y6IFLgTt9VT0FaVi4pPRVtuffLQAcaxaYLakkYQYs6ZVRWa9gWiWJOQQ0EOkNDF0TusYnDlbrAcKv7pWoZa58MvOdUleD0ZJhdGasX4L9QLNlCLSRaoDLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RffgE5jHQ/IpV0gNR093PkJodyV5W3qv8zqlvSHtoWw=;
 b=ufnWeGBQOGHlaZf7Rqdj8Wd65co8NsvIdFNWiS7Jmw1EOooSAR/NIsT3b8jHFujDUHITJFvCTwBw1HxedaqHO8e25GtgpbOZq5z+ywqWEDW4NIPh0RzC59QyGHWW+e6HX9CgNBEmMQfzAJ36ulpUhFvGcS4n+V3pKwzJgfLNPE593g2CwHizWrh2MYMyJWghohZTAWnKRD+1AsfMxUFQyleFs00LX4zR5zbta9ePgOdqDc0T24AjbwTCstgb1j3UP/SH1+vkyFpTgVKypm9Iv+vY20zHqtjEDeesT6VCE22hfgBbmbOQQGFpMmocjQBY/CoXHnRKitQtc99/stgnJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RffgE5jHQ/IpV0gNR093PkJodyV5W3qv8zqlvSHtoWw=;
 b=gTsV5h6POdVONexZIP4qRVHRnqAwZyhlKgtyEQvGzEYhKkhIfaA2kj9deAia89ggPZ/QrCY7fuk8mN5sZVwJGZ88BIRWT7x6eCwWgT73skTVyEIR4i1/FGHzIpLP7OwGxufqZttiz66qIro9a522KBUc/vF0bmFVvri0zQm470n4K9nII1IvLqOymZ/LDS4iSzXMLVJpvR8q/y3rfdPqoj+LSHRlUDlM9G8EO3yZdeJfLGPkI+SbGcwN9zX8Sm0kS8h8RPCChJkNBAR/Tmv/mrjiwuGfjVcwLiRQOEW5EE1mWeSC0Ty3/wFe7OjVxEM9e3tgfO6KFIBCSVVU9FqtQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by AM9PR04MB7649.eurprd04.prod.outlook.com
 (2603:10a6:20b:2d8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:15:37 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:15:37 +0000
Date: Mon, 30 Nov 2026 21:20:47 +0800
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
Subject: Re: [PATCH RFC v2 22/35] spi: nxp-xspi: Reject mixed DTR modes
Message-ID: <20261130132047.igchvhjuku6hp3bq@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-22-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237651@kernel.org>
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-237651@kernel.org>
X-ClientProxiedBy: SI1PR02CA0004.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::12) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|AM9PR04MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: c57a37f0-f389-4af1-2337-08df4ee40656
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 38PMl0ugbQszxD6/rLGKi8epf88fYx/s20efEANtoigT+vxaoSyrxMohJVLangoAha0J5P6nvnsSH8lotCIrYQy+l4vBTZW0ETSQTUgoMn1QCXEiLTNggSnrcvDVvQlhdJdl8zdoeRNlBlnpgqgGqxr4+rsiVCIN31Hr/QTP5v1ItV0lv71E38G8tSmAnkMCupIC6SyUtLN3WCgbuhWVEbIq0Hz2LOu6iloLkz31l1W/JO5vAwVUTO5myL0td1m8bBPT18cCt1pFdXBJ3d1oJGXdmMv7A/mxRMX4uK00CFIcv7xpo+7fQNho+xgDwuQaLl+8+afeDei98iFLM/vYjgXva56yyRFkbqm/z1/Bf50Ie7QmSFWM2lGkVkOQ006NsNT7yBXQS8P4QzhAnRIV+RiA101bOBRfFzBe2MK5hRLgDBMTweCSiI1D5icq8Rb45bcAC4Ra11pjDdpdUJ07R+wYSU6gJLxLgDg9UNQbo+R7U2XgH9IhNyfmJzA0g2/g3/iF1yuwA6j+WlSQE6fQ8HIXwx5wDI2TwKOpQoke2tmyNCWsXl9fq87kLHKW7tXkyOSHpQjA67xsz8bswh/d1KzUOUdMNKF1fmgW/LLrunY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHA0THMyemZyd2VtSUUySEIrdTh4VmRVRlZnby9JZ0syL3dlclNNc1IxVzU5?=
 =?utf-8?B?L3plOWhSR0lQY3kwa3BGV0x5RDlvbGdlYU9EYmJmR2szREZiWVlFTlJvc3M3?=
 =?utf-8?B?dzF0QXgrakZpOXRoVDJoSzNaNlMvaWpmS0ExcFpjUTF0N3hVM1hyc0MxM3BK?=
 =?utf-8?B?M1hNd2Z5bHAwdmJRT255K2JBTFYxa3NKVGM5R2djc3lxZE9XQmtrRE1JUEZ2?=
 =?utf-8?B?aHdkVWNKWkpaSW1EOEVXM0lmK1ZER2wrS2ErakphRzFlQ2k4QnhjU2VDTHBW?=
 =?utf-8?B?Mi9KQW9heTVKRFNNcklIQ094MGRoOW9tcjVLOEV5UnR5YWJuMnUvUGtQMVZI?=
 =?utf-8?B?cmZxNzZlL1B5QUpRbzR0OURlQVF3QW16UHgzcWFpU2hiU1FnZ2N2SFlFanJk?=
 =?utf-8?B?d1JDUnQ3SVF3a0UvVkQ2YU9XR01NTUtQMlFxb0N1Uk01QnFvRlNsQzlEb1RV?=
 =?utf-8?B?Ry90NEpRSVUzK2RQZHRXZXZZNzRsUm10KzYyTE1CWExHNnF1Q01BeHFPM1Va?=
 =?utf-8?B?QXB5VjB2N2Z3Q1o0TG5tOTVjalphN2Y4MXd6UndJWjBGalRUeWxjd0hCdVZW?=
 =?utf-8?B?aUVoVUFMLytnOVZHa1VBTm9mL3A0UVVKVm44ZTNvQWJWeE9PU2tzRDhJWHdU?=
 =?utf-8?B?cDBlTFZiT0N3d252NnJvUTZYcFE1WG9PaUFhd21yRjdvSk9idlNCdk9PaFpY?=
 =?utf-8?B?aldEK3ZwZFQ2YVBzUUFaM1NFMHMxenNkTFR4RklKUUtZQmdTVDc0bnJHM2hZ?=
 =?utf-8?B?SjM2dWhpQ1FMNExvT2tQeS9nL083S3hBWUFjWjRaTlBQTjczSFpLR1FwODlj?=
 =?utf-8?B?R3F4VG9RT3J4RGdDSFdSbUp3ZVVzckVTRzRpUkZEaWRlbXR4TnlOTTRBY0Vt?=
 =?utf-8?B?dytpT29oK1JzYnlEMlpPMTFWT2toZU55ZW1RK1ptOGt6dm9CUlczZTJRK0VX?=
 =?utf-8?B?c3RlcWU0UnA4aWU2M3JpWTNQcjJLbUM4cWpSalhaWmtoQ3dwczdGUGp3dmor?=
 =?utf-8?B?Wjc4bU54ZDU4N3FqY01BZnFwNXJ5NERJdzhZNDllRVFzUkswTlp3UUZuZjZL?=
 =?utf-8?B?VFAvZ3NmaFB1dklMRHIwWXdGVlh4QVdVdHdEdE01RDJjVnQ2SlJxTWluUVhC?=
 =?utf-8?B?M1dwYkdMTVB0aTNBdXNSYjY0V1lpNTZQUWlFNTBKSDd0MTZBUlZNL3Bhendz?=
 =?utf-8?B?WU5IWU5LRGxWeUZObHphQmpHeGJqYk9VeHBIMC9RMFBjRnl5OG1kWWxCR0FO?=
 =?utf-8?B?OU44NENLRWZFWUVEY1greHhSbTl1L3hXRVRxSU9jYTNnTHNPVjRmQVdUeEsr?=
 =?utf-8?B?UlZLZU80Q1RURktTcm94czcrcm83MjRDcU9aNGdjejRuZlU2TFBRUzgvVUxP?=
 =?utf-8?B?dWtWV2tSYzE0OUFqRzJEQ2hHMm92eWpDZDFSMDluSG5yOHl0Tnh1RHVuYStj?=
 =?utf-8?B?WmY3cnAwY2VDS2VZYnlwQTNEOWNVTm9ISjRtQTFaSXZaUnhGWnpHTWVxRm5R?=
 =?utf-8?B?TlFPVWFRU2RqLy9xaDc5OE1iK05VZkIwWThIVktyL1JnK1ZNQWRoaXIwWmtz?=
 =?utf-8?B?SE1wL0UxM2t6OU52dTM3aTR3emNodFQycThGSTF0ZS94NTBBNzJYTXJ0ZExi?=
 =?utf-8?B?dnFRQTM2cmphdmNZRFY5NHpWMFFXbEhKdEJJWThDRkIzMmlxbWpnN2luMkVC?=
 =?utf-8?B?RDFadzB0WXlVTzlmNGFNaGZ6bHhIb1NQT2tNUERNejFHSWFsNERNdDdGZzdj?=
 =?utf-8?B?Mkd3cGlzWEQxS1FBbzZ0Wm5EYk1nd1hSdlZlSGpLNHNyS3gvc21mMzF4STBN?=
 =?utf-8?B?cnBObmRFMnUrUCtmd2Y2MkRDZlNiWmhza05QemV3QmdzOUx6NzR1Z1lGNkZR?=
 =?utf-8?B?YWl1SnZ6U1gwcDNUdnpPT1Q5VEwwR3dQenZvcEIzVGJKM044RWMvOFN4SHhi?=
 =?utf-8?B?YjBGQ2Z1aDZjaHdzQmNOakEzdEpYanFlOVhBZCtva0dUNFdyK1hlK2ZEc2p1?=
 =?utf-8?B?c2VQSElqQjY5c3F3M1BzWXhPdkwva2lqeG1aMkRqYjlOdkpCNzRBRXU4Wkkw?=
 =?utf-8?B?RWRhM0tBajByYjZRN00yYTZxUlBGYi9XYzhPaDJoV0tCeCtaaE83MFRnUEdo?=
 =?utf-8?B?N1o3dWZZVmtVanFPUWhrdVI3TG5SOWhlZlFtc0JEYVIxRWdscVh2S0ZLSnhl?=
 =?utf-8?B?dmQzeEo3bmZsMDIzamdmN2lVREVWbG1yMEJvcy9lUkRHSEszckNYcDBiaUdm?=
 =?utf-8?B?bHBHT1ByZ2VVcVVkOXdReW9GVmFYWjZsN0xMQTJtd2pFVGZDaTY2RU5uRzhL?=
 =?utf-8?B?TnM4ejRSamdQaDFCcmZQSFMwblZnWk8wVy9LMEJ4bFJqWnFRZDlVd21QcTdt?=
 =?utf-8?Q?VZYDYlV2hl6PVE1QgtWn/msBGmz3kDDzVw2En?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c57a37f0-f389-4af1-2337-08df4ee40656
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:15:37.8266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hd0nicQkSyxiczckHw0/LlKh2P8Q0b7AYSHrKpSaijHz0HSakwgV2hA+GKRX5oyGjJ8xaUGetmQmp6Lgjzuzdx61Tpzk23flVD/DT7Cz5Sfma4QiyfZDCO1nxAgo53hs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7649
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051548_534932_73A5565A 
X-CRM114-Status: GOOD (  20.59  )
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDI6NTg6NTFQTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01l
ZGl1bV0gc3BpOiBueHAteHNwaTogaW5jb25zaXN0ZW50IERUUiBkZXRlY3Rpb24gaW4KPiAgIG54
cF94c3BpX3N1cHBvcnRzX29wKCkKPiAtLQo+IAo+IGNvbW1pdCBjZThkN2EzZmY1ZmJlOWVjNTFh
NmQzYTE3MmQ0Yjc4OTFhYWY2MmMxCj4gQXV0aG9yOiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5
bmFsQGJvb3RsaW4uY29tPgo+IAo+IHNwaTogbnhwLXhzcGk6IFJlamVjdCBtaXhlZCBEVFIgbW9k
ZXMKPiAKPiBUaGlzIGNvbW1pdCB1cGRhdGVzIG54cF94c3BpX3N1cHBvcnRzX29wKCkgdG8gcmVq
ZWN0IFNQSSBtZW1vcnkgb3BlcmF0aW9ucwo+IHRoYXQgbWl4IERUUiBhbmQgU0RSIHBoYXNlcy4K
PiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3NwaS9zcGktbnhwLXhzcGkuYyBiL2RyaXZlcnMv
c3BpL3NwaS1ueHAteHNwaS5jCj4gPiBpbmRleCBjY2QwMGM3NDRkMTg2Li5mMmE4NDdiNWZkMjdk
IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9zcGkvc3BpLW54cC14c3BpLmMKPiA+ICsrKyBiL2Ry
aXZlcnMvc3BpL3NwaS1ueHAteHNwaS5jCj4gPiBAQCAtMzg1LDggKzM4NSwxOCBAQCBzdGF0aWMg
Ym9vbCBueHBfeHNwaV9zdXBwb3J0c19vcChzdHJ1Y3Qgc3BpX21lbSAqbWVtLAo+ID4gIAkJCQkg
Y29uc3Qgc3RydWN0IHNwaV9tZW1fb3AgKm9wKQo+ID4gIHsKPiA+ICAJc3RydWN0IG54cF94c3Bp
ICp4c3BpID0gc3BpX2NvbnRyb2xsZXJfZ2V0X2RldmRhdGEobWVtLT5zcGktPmNvbnRyb2xsZXIp
Owo+ID4gKwlib29sIGFsbF90cnVlLCBhbGxfZmFsc2U7Cj4gPiAgCWludCByZXQ7Cj4gPiAgCj4g
PiArCWFsbF90cnVlID0gb3AtPmNtZC5kdHIgJiYKPiA+ICsJCSAgICghb3AtPmFkZHIubmJ5dGVz
IHx8IG9wLT5hZGRyLmR0cikgJiYKPiA+ICsJCSAgICghb3AtPmRhdGEubmJ5dGVzIHx8IG9wLT5k
YXRhLmR0cik7Cj4gPiArCj4gPiArCWFsbF9mYWxzZSA9ICFvcC0+Y21kLmR0ciAmJiAhb3AtPmFk
ZHIuZHRyICYmICFvcC0+ZGF0YS5kdHI7Cj4gPiArCj4gPiArCWlmICghYWxsX3RydWUgJiYgIWFs
bF9mYWxzZSkKPiA+ICsJCXJldHVybiBmYWxzZTsKPiAKPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBE
b2VzIHRoaXMgRFRSIGNoZWNrIG1hdGNoIGhvdyBueHBfeHNwaV9zZWxlY3RfbWVtKCkgZGV0ZWN0
cyBEVFIgb3BlcmF0aW9ucwo+IGFuZCBob3cgdGhlIGR1bW15IHBoYXNlIGlzIHZhbGlkYXRlZD8K
PiAKPiBJbiBueHBfeHNwaV9zZWxlY3RfbWVtKCksIG9wX2lzX2R0ciByZXF1aXJlcyBkdHIgdG8g
YmUgc2V0IG9uIGFsbCBmb3VyCj4gcGhhc2VzIHVuY29uZGl0aW9uYWxseToKPiAKPiBkcml2ZXJz
L3NwaS9zcGktbnhwLXhzcGkuYzpueHBfeHNwaV9zZWxlY3RfbWVtKCkgewo+ICAgICAuLi4KPiAJ
LyogeHNwaSBvbmx5IHN1cHBvcnQgb25lIERUUiBtb2RlOiA4RC04RC04RCAqLwo+IAlib29sIG9w
X2lzX2R0ciA9IG9wLT5jbWQuZHRyICYmIG9wLT5hZGRyLmR0ciAmJiBvcC0+ZHVtbXkuZHRyICYm
IG9wLT5kYXRhLmR0cjsKPiAgICAgLi4uCj4gfQo+IAo+IFN0YW5kYXJkIE9jdGFsIERUUiB0ZW1w
bGF0ZXMgdGhhdCBvbWl0IGFuIGFkZHJlc3MsIGR1bW15LCBvciBkYXRhIHBoYXNlCj4gKHN1Y2gg
YXMgU1BJTkFORF9QUk9HX0xPQURfOERfOERfOERfT1Agb3IgU1BJTkFORF9XUl9FTl84RF8wXzBf
T1ApIGxlYXZlCj4gZHRyIGFzIGZhbHNlIG9uIHRoZSB1bnVzZWQgcGhhc2UgdmlhIFNQSV9NRU1f
T1BfTk9fRFVNTVksCj4gU1BJX01FTV9PUF9OT19BRERSLCBvciBTUElfTUVNX09QX05PX0RBVEEu
ICBUaG9zZSBvcGVyYXRpb25zIHBhc3MKPiBhbGxfdHJ1ZSBoZXJlLCBhbmQgbnhwX3hzcGlfcHJl
cGFyZV9sdXQoKSBlbWl0cyBERFIgTFVUIGluc3RydWN0aW9ucyBmb3IKPiB0aGUgYWN0aXZlIHBo
YXNlcywgYnV0IG54cF94c3BpX3NlbGVjdF9tZW0oKSBldmFsdWF0ZXMgb3BfaXNfZHRyIGFzIGZh
bHNlCj4gYW5kIGNhbGxzIG54cF94c3BpX2Rpc2FibGVfZGRyKCkuCgpUaGlzIGlzIGEgcmVhbGx5
IGdvb2QgY2F0Y2guIEkgZG91YmxlIGNoZWNrIHRoZSBzcGkgbm9yLCBmb3Igc3BpIG5vciBXUl9F
TiwKaXQgaXMgOEQtMEQtMEQtMEQsIGFkZC5kdHIsIGR1bW15LmR0ciBhbmQgZGF0YS5kdHIgYXJl
IGFsbCB0cnVlLgp4c3BpIGFuZCBmc3BpIGRvIG5vdCBydW4gYW55IE9DVCBEVFIgc3BpLW5hbmQg
YmVmb3JlLCBzbyB0aGUgYm9vbCBvcF9pc19kdHIKbWF5YmUgbm90IGNvcnJlY3QuCkNhbiB3ZSBq
dXN0IGNoYW5nZSB0aGUgc3BpIG5hbmQgdG8gYWxpZ24gd2l0aCBzcGkgbm9yPwoKUmVnYXJkcwpI
YWlibyBDaGVuCj4gCj4gSW4gYWRkaXRpb24sIG5laXRoZXIgYWxsX3RydWUgbm9yIGFsbF9mYWxz
ZSBjaGVja3Mgb3AtPmR1bW15LmR0ciB3aGVuCj4gb3AtPmR1bW15Lm5jeWNsZXMgPiAwLiAgQmVj
YXVzZSB0aGlzIGRyaXZlciBzZXRzIGR1bW15X2N5Y2xlcyA9IHRydWUgaW4KPiBueHBfeHNwaV9t
ZW1fY2Fwcywgc3BpX21lbV9jb252ZXJ0X2R1bW15KCkgY2xlYXJzIG9wLT5kdW1teS5uYnl0ZXMg
dG8gMAo+IGJlZm9yZSBueHBfeHNwaV9zdXBwb3J0c19vcCgpIGFuZCBzcGlfbWVtX2RlZmF1bHRf
c3VwcG9ydHNfb3AoKSBydW4sIHNvIGEKPiBtaXNtYXRjaGVkIG9wLT5kdW1teS5kdHIgaXMgbm90
IGNhdWdodCBieSBzcGlfbWVtX2RlZmF1bHRfc3VwcG9ydHNfb3AoKQo+IGVpdGhlci4KPiAKPiAt
LSAKPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjExMjctbWFjcm9uaXgtdXBzdHJlYW1pbmctc3BpLW1lbS1jeWNsZXMtdjItMC01YzkzZjVl
NWQ2MzBAYm9vdGxpbi5jb20/cGFydD0yMgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlz
dApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
