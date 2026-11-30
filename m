Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB157606A320
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6ewB+aW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gu4DdwTH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jbUVFT+VixYCAMMei//5JvtqpLZkHnFLezJ4S6wDLIQ=; b=J6ewB+aWmjrW5SXpl6J5E1arag
	9J29cyOTSV48866gCmb9V3rgGfp7kKCVQ2nnY7BC43fzZgcElTMOZv7nc+YNdhOCP0//Ey9jec+MY
	dHt7PqjQgZDChOReyVqN9qbyUf1mnu3PC1I5UdUVyshOnQyIEE86DvgoPTCXQuIR41u+v/gHOD9yO
	N988Mzjx0bNt42TT2PbejtG8suIykaD/2FgUbrxXVnGJVrz8c/NceCmLfbuufIqZsQofyQmIHhfBY
	pOjAU3Ce8EmvVOrjgJcaydyQbnDlKOnX1oauRSB+ZuMMJOiqz++qaTLeR7x6Hm+fff1YYKA38znOY
	Iaq6SKWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzWj-00000004KGT-2QcQ;
	Mon, 30 Nov 2026 11:26:33 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzWc-00000004KEz-0gxQ;
	Mon, 30 Nov 2026 11:26:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YoZFYOPa6l5OhOMo7/UGS3bQTzoCu3TsNAsRiODvdzYIVzUEO380fVU8IAt/5UMywpd2FrPLjodMmmXI4VfpKq9FY1dANYRhslOGro4RiJOEuU0BJfMW1p6vj07VGsI2x3qQdxwrgMebBQTPUZ9nAuevkr28fhL83Fes7Ee1QuTN5HRmHSSJpb2CNYn1g14MlDZ4MVCggFZ3cScaE5wL//6PtRU1iZwndeiJeg86Vl9UHCTd6mPy8RN4z3PKHkyXTIYvfXqY8TD+qQm1skxEm0VCsgTs5W8Md5dOnaUSHa+r4vFgQxXn3962faalWrHJjM4bIVSdnlEcSQk6DsULhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=84uwDdqjjAZvls9uENQhUEzOpZsV8XIWU+1KsboIqDU=;
 b=a4ATAppRFaq6ohAKliZFTM97qMQ5oE9yMcM96nl0hG1MkywH7MnWpNEGxrHpNLaU0XRyLGX9HgUjE84jRr17+RuPubzFReUNXC6JqS1yREdauMXlLrYIoQJLFR1JzIGgxxXDdkzPpn3yphCCN42y4ud2lZGyzh82W6XzVkmJMCQ6xC6bmhe3MEN1bjK9UGnfxAeAWs+fQ0jQQYsMSxF8Eq6CW+1msYwbhGlKbmOtTevoRcwSxsP7Qfs6IjeRx/4NhanzkhsjjK1Htm2inAMzoL7a+UHW+cRUalxT9uQHD5BkYmiQ4+PZ9+px/6+VcLxPE+1jnt77HM83rQrtQsMy2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=84uwDdqjjAZvls9uENQhUEzOpZsV8XIWU+1KsboIqDU=;
 b=gu4DdwTHvOm/bkn7iN0/lR1oB5p8DtNPl8OThOvOzTltb2RW3OJgSzv4BACBjk0gTgYy5Fc86CBR0Rz3tD/m3c1gXk0jcvf4udrxOJz/18+Y8lNBnUPnlu2U+1kOUViP+fT048lJSIcSAtT2ED30N/TmUNit0WPIikB1Va8T86xEvKm8+f0UZSBlX2ANKvephPDB0pS43pO+p4fCQA/m5TGgtcHei8Qj4jxsUUN4ZhrM2AsYnjqtVXbUX9NhA/rmPepfE/n0wHcGdMmd8p3g/LrfmWSH5CHit53NqIqGYIV5Ev0qyutMIaIfAtP3Gr7A8Rk4kZxVB0DP2HbBPkIfGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by VI2PR04MB10189.eurprd04.prod.outlook.com
 (2603:10a6:800:22b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:26:16 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:26:16 +0000
Date: Mon, 30 Nov 2026 19:31:25 +0800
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
Subject: Re: [PATCH RFC v2 18/35] spi: nxp-fspi: Consume dummy cycles directly
Message-ID: <20261130113125.v73uwhnmr2p65crc@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-18-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237610@kernel.org>
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-237610@kernel.org>
X-ClientProxiedBy: SI2PR02CA0034.apcprd02.prod.outlook.com
 (2603:1096:4:195::9) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|VI2PR04MB10189:EE_
X-MS-Office365-Filtering-Correlation-Id: 234d2585-5703-4993-6049-08df4ed4bf93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|7416014|376014|1800799024|366016|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 5zc0AdjiZx1lyqKb3hvA1sA2LqjXDmZCng3kDr41HXJ2eA8zTG/xsQaR0OxIS1Xl6e/RulAiUMvAqXFQg1LinoI7KkUgLsemn2jgf9QYoAuLS2Chh1FjWCOUjCjUJuNbK8nHRTslDGTL5jSV52nfzoXSZ26oLh7uoGrAO8X4SlqlfJZWEaYuPBcpk1yHVkiv+Lh6C0rWp16i8XCOL97a229XrS8wDbB0ivsmSHy4ZYas535NfRP1cYVk/7FUfS5FAeh6OelbCaHdPEJGC+yU1nzoc4pGdb5pekjODeOsarO+vSmLOvVsfd8b7lzcIVmrpgZN4xcT85D2jiu7XCTGCQt4aZsE/e6bUb9BLznyR9Hlihzwgbj4XOEKmtzCTzVApD4MyX+98NT5bddm/ytUUUlBbv/NamBi2ruvcUd2gReOFWdl1oH3tZ0U42D1hN704aP3Fc/VAMCh769IQMbcce23c4Gid3Rcg6TLtUTJ0xGOhiVlXeKWawnj4Yc1jL9Ng4BPYqmm/jsJlrEoV9B1IsNc27z6NLwHrQcUwWEDt+qx1eMyChm/HETuzTvBvX53Sl5LUOYu805ShqeSCBGctenByNKhpnh2yywNQKTIT5c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(7416014)(376014)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Yk9SK3RnelpucWZhbEVFZTk2YlFvdDl2QkRuMk45dm5relMxNy9nTnFLZ1F4?=
 =?utf-8?B?SjhoY3RPcW0vSHNsWVB4WUY2LzR1R2lxcHBKZVUyVjlOalhlS1NYU3kweGtL?=
 =?utf-8?B?cEVsQiszdGpUNHdMMndnRjNBdTlkMnNLTmZ0Z0tEbkVobXlvM0VjNDBvczZS?=
 =?utf-8?B?YW90bGVIUitvY25Wd0RwOVVqVHc3V3BGNHZxblZMQkdlcUNCVUhaaUdTMEdp?=
 =?utf-8?B?b3h6OVBZeEFOM0tRNlp2UXc0MVQzaXJTK2lkVEo3WEhyVmFZZGh0RGlPckZa?=
 =?utf-8?B?Ykxoc1pRRzBwUVZ1NGg3WVowNG01QVh1T1F0MnhyMFQ1TzRqRk5TUFE4T2xv?=
 =?utf-8?B?aGp6djErNDdzNUhabnRUY0g2aFRlNHQ5ZTRaZTAzcmFyVlRDMmJrODA4TVVE?=
 =?utf-8?B?RG5PYndsTmxDdlNvZm9TSkdmazR5b1VyeGFxMHRsb0J3TlVMZ0M2aUpPMW43?=
 =?utf-8?B?NVFBVWFXdUdMd1VHQWRhMVNDdEc4bjhsSGNTMFZFblo3ZGhzcmtYTE5oSUhK?=
 =?utf-8?B?WHp6dXRWTDFUaG9CaTF1ak1kdVZyN0orcHMrR0RUTlhoYnJTT1dFeHBxZFUr?=
 =?utf-8?B?SVlCdnl2bXVuUlRIUXJTTEdQVTVuMWZudGdTSnZHOWI0bVJ1RmhTZHd5ZzZx?=
 =?utf-8?B?MWlYK05sYVFhMGhFaHFPUFREd2wvUTFZNmZiREQ4N0hKNkJlakMvUUU5cS9M?=
 =?utf-8?B?Z3JsaGt6VFZFWm5SR08rUFRWVTNxam52c0xnTmQrSzNJd0haQitNc2s4ZUN4?=
 =?utf-8?B?N1h2N1NXc0VVRHVZbDQvYTQ2QVJZRHJnZTZPNkVBbDY5R1JwN3JxNWxOdHIw?=
 =?utf-8?B?TlZEeHltZnhYR3JVUEw4V1BKdDZpNDZNVXZHam5JNVcvWkdBdUxFYURDRHhL?=
 =?utf-8?B?amFaOHlkN0gxMjBWM1UxSDBNbHh5YVhaTkgxZzN5RVg1WW13cWNZV25UOWw4?=
 =?utf-8?B?aTdBTnRSL015UytKZ2F3UllkQjAxVlFBNWFaUzgzSWxLOVNZWktGbTgwU2Ft?=
 =?utf-8?B?NTltWitzb3FqS1FBcUFwdVh4b21sWWU3dTREUGJkZ2NGa1ZxNm9MUXNic2Ni?=
 =?utf-8?B?cXliN1Z1bEhCOEdoUExlQy9SRnU4QlRZNGFiRWJLNFZybk5VWE9EYi9lN1p6?=
 =?utf-8?B?QWMvbFdiS2l3NTE3bEJGR2lYWnZGWWFRK0xMckwrWWlQek9IZHhSeW5JL0FF?=
 =?utf-8?B?ZEgrbjh1dGdHQkszcEh1aG80YmhUUlZqcUNrTzhVbTl2VHdsN1djUnM1SFBL?=
 =?utf-8?B?QUlqbDFFMk5DYWZYL29ERTZVcFdHVXdmTDZTS1QvMWR0bElpa1VMQWxFRVBH?=
 =?utf-8?B?RG11N0ZYZ1lpSGVIc3R3MkJROExzLzJ2WjZ3dTNuVEZqbDd4cDVzb0VMWUZK?=
 =?utf-8?B?RHU2Z2RKMzVjSE1mbzNtaDBpL1Vzbm9OQUo3ZVJYNTFDaTV2ajVkaFdxeWd3?=
 =?utf-8?B?NzBwamRPd0VpRGVIZWpweWRGaVBwbzUyU3orVFB4RFJqNmhjL2w1WFNtS1Fy?=
 =?utf-8?B?c09RUkJLNzE3RTNyT0hhUGxzLytFWFNlN1MxWFdMR2Z2Y3A0ejRTQytLR3FS?=
 =?utf-8?B?ZWVvVU9Ybi9EM0NnSTdvMitpYktvZG4xM1JpaVcvRHNQUXA2RjBNZ2hyMU1s?=
 =?utf-8?B?TjluKy9Oa3pqQ3ZlRHk5WGdpbWthanF0MzBGaDFhZXNGZ1VpYlV5WFNnYXUz?=
 =?utf-8?B?TW42cld5WVV4QllLb1F4dFZvWEZxWTRzb2hIeTE2dVdXYWlDeWJYS0FOVnR4?=
 =?utf-8?B?cmFRaUtXUDFZL2szZHFxUTVObG5aZ3g2U2V6OXhhQWVYUklERk1PTjBRYTEz?=
 =?utf-8?B?bmkwSFo3V3lyTEJ2dmNTOUxoandma2N5U2VieSs1M2N5RGRSejhuOFVBdmxM?=
 =?utf-8?B?bGlpNmxpU2NoNXQ4NnlzNTQ4c0Q0MzlRei9UVXlrUmN5TUN5eEZLdGdkVmlU?=
 =?utf-8?B?Wk9TSk5ZR2JSeFB2Rks5WG9EUVhRVnF6ZDI2MGx0UGViWmt6YUpNemNDL0ti?=
 =?utf-8?B?OVpzbVkrZHBMbWdQc1VHejQwNGJydHo0LzFFYjJpcWo3QW1oQTZ2MnBKQm9l?=
 =?utf-8?B?OStBMzQzUE4zMEgwQVA4aU5BNGw3Z21Dam80T0tFbnRmL1dGdmxPemNlMSs4?=
 =?utf-8?B?MFF0UFFoZWhyaEh4Tk95cG15R01WTzk5c3pCaFJYUGFMSE1DUFRoOWhaQlFM?=
 =?utf-8?B?blhyN29lYm85bXZ2YVYxSTZ6SXh5aWs2L25uZy9LQ3V1MHFtenJmYVBSZTdt?=
 =?utf-8?B?Qk8rZzRiUzRDWWFKWGFVVVhNYURxRjEwTlVFQlozaXIzczY1N2tsMzUxNmI0?=
 =?utf-8?B?c280L0g2Yk0rSjlTWTgzVFgrYmhhSXZCcFNTUlFlMm5UaWpKc0hZOWFMbGtZ?=
 =?utf-8?Q?J98qEKDZeanpFOuKb09+aO2uyMy7+RMxgMX+a?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 234d2585-5703-4993-6049-08df4ed4bf93
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:26:16.7532
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7gNNXVqv6fxgJn0Bnxt3yqViudv3I4XFOsTfmpTTj0/OIZQ8BS66nrcb1Zfs+6u1BBKKTsjtu9iz0xbEukwZLbxynbVRhWMIDe9PdzXpIABuo6/BgN69uKZJKrKWk8/2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10189
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032626_981072_5E00E662 
X-CRM114-Status: GOOD (  23.19  )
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDI6NTA6MzFQTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW0hp
Z2hdIHNwaTogbnhwLWZzcGk6IExVVF9EVU1NWV9ERFIgb3BlcmFuZCBoYWx2ZWQgaW4KPiAgIG54
cF9mc3BpX3ByZXBhcmVfbHV0KCkKPiAtLQo+IAo+IGNvbW1pdCAxNTk5MjI1MTU3YzY1MWRhN2Mz
NzI4MDVlYzMwY2Y3MmNmZThiNjljCj4gQXV0aG9yOiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5
bmFsQGJvb3RsaW4uY29tPgo+IAo+IHNwaTogbnhwLWZzcGk6IENvbnN1bWUgZHVtbXkgY3ljbGVz
IGRpcmVjdGx5Cj4gCj4gVGhpcyBjb21taXQgZW5hYmxlcyB0aGUgZHVtbXlfY3ljbGVzIGNhcGFi
aWxpdHkgaW4gdGhlIE5YUCBGbGV4U1BJIGRyaXZlcgo+IGFuZCByZXBsYWNlcyB0aGUgZHVtbXkg
Ynl0ZS10by1jeWNsZSBjb252ZXJzaW9ucyB3aXRoIG9wLT5kdW1teS5uY3ljbGVzLgo+IAo+ID4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvc3BpL3NwaS1ueHAtZnNwaS5jIGIvZHJpdmVycy9zcGkvc3Bp
LW54cC1mc3BpLmMKPiA+IGluZGV4IDY2Y2I1OGY5NWZkYjEuLmU2ZmRkZWQ2N2EwMGUgMTAwNjQ0
Cj4gPiAtLS0gYS9kcml2ZXJzL3NwaS9zcGktbnhwLWZzcGkuYwo+ID4gKysrIGIvZHJpdmVycy9z
cGkvc3BpLW54cC1mc3BpLmMKPiBbIC4uLiBdCj4gPiBAQCAtNTY3LDggKzU2Nyw3IEBAIHN0YXRp
YyBib29sIG54cF9mc3BpX3N1cHBvcnRzX29wKHN0cnVjdCBzcGlfbWVtICptZW0sCj4gPiAgCQly
ZXR1cm4gZmFsc2U7Cj4gPiAgCj4gPiAgCS8qIE1heCA2NCBkdW1teSBjbG9jayBjeWNsZXMgc3Vw
cG9ydGVkICovCj4gPiAtCWlmIChvcC0+ZHVtbXkuYnVzd2lkdGggJiYKPiA+IC0JICAgIChvcC0+
ZHVtbXkubmJ5dGVzICogOCAvIG9wLT5kdW1teS5idXN3aWR0aCA+IDY0KSkKPiA+ICsJaWYgKG9w
LT5kdW1teS5uY3ljbGVzID4gNjQpCj4gPiAgCQlyZXR1cm4gZmFsc2U7Cj4gPiAgCj4gPiAgCS8q
IE1heCBkYXRhIGxlbmd0aCwgY2hlY2sgY29udHJvbGxlciBsaW1pdHMgYW5kIGFsaWdubWVudCAq
Lwo+ID4gQEAgLTY1MiwxNiArNjUxLDE1IEBAIHN0YXRpYyB2b2lkIG54cF9mc3BpX3ByZXBhcmVf
bHV0KHN0cnVjdCBueHBfZnNwaSAqZiwKPiA+ICAJCWx1dGlkeCsrOwo+ID4gIAl9Cj4gPiAgCj4g
PiAtCS8qIGR1bW15IGJ5dGVzLCBpZiBuZWVkZWQgKi8KPiA+IC0JaWYgKG9wLT5kdW1teS5uYnl0
ZXMpIHsKPiA+ICsJLyogZHVtbXkgY3ljbGVzLCBpZiBuZWVkZWQgKi8KPiA+ICsJaWYgKG9wLT5k
dW1teS5uY3ljbGVzKSB7Cj4gPiAgCQlsdXR2YWxbbHV0aWR4IC8gMl0gfD0gTFVUX0RFRihsdXRp
ZHgsIG9wLT5kdW1teS5kdHIgPyBMVVRfRFVNTVlfRERSIDogTFVUX0RVTU1ZLAo+ID4gIAkJLyoK
PiA+ICAJCSAqIER1ZSB0byBGbGV4U1BJIGNvbnRyb2xsZXIgbGltaXRhdGlvbiBudW1iZXIgb2Yg
UEFEIGZvciBkdW1teQo+ID4gIAkJICogYnVzd2lkdGggbmVlZHMgdG8gYmUgcHJvZ3JhbW1lZCBh
cyBlcXVhbCB0byBkYXRhIGJ1c3dpZHRoLgo+ID4gIAkJICovCj4gPiAgCQkJCQkgICAgICBMVVRf
UEFEKG9wLT5kYXRhLmJ1c3dpZHRoKSwKPiA+IC0JCQkJCSAgICAgIG9wLT5kdW1teS5uYnl0ZXMg
KiA4IC8KPiA+IC0JCQkJCSAgICAgIG9wLT5kdW1teS5idXN3aWR0aCk7Cj4gPiArCQkJCQkgICAg
ICBvcC0+ZHVtbXkubmN5Y2xlcyk7Cj4gPiAgCQlsdXRpZHgrKzsKPiA+ICAJfQo+IAo+IFtTZXZl
cml0eTogSGlnaF0KPiBEb2VzIHBhc3Npbmcgb3AtPmR1bW15Lm5jeWNsZXMgZGlyZWN0bHkgdG8g
TFVUX0RVTU1ZX0REUiBoYWx2ZSB0aGUgZHVtbXkKPiBjeWNsZXMgcHJvZ3JhbW1lZCBpbiBEVFIg
bW9kZT8KPiAKPiBJbiBEVFIgbW9kZSwgRmxleFNQSSBydW5zIHRoZSBzZXJpYWwgcm9vdCBjbG9j
ayBhdCAyeCB0aGUgZmxhc2ggU0NMSyByYXRlCj4gYW5kIExVVF9EVU1NWV9ERFIgY291bnRzIERE
UiBoYWxmLWN5Y2xlcyAoMiAqIG5jeWNsZXMpLiAgUHJldmlvdXNseSwgRFRSCj4gY2FsbGVycyBk
b3VibGVkIG9wLT5kdW1teS5uYnl0ZXMgdG8gYWNjb3VudCBmb3IgdHdvIHRyYW5zZmVycyBwZXIg
Y2xvY2ssCj4gYW5kIG9wLT5kdW1teS5uYnl0ZXMgKiA4IC8gb3AtPmR1bW15LmJ1c3dpZHRoIGlu
dGVudGlvbmFsbHkgZGlkIG5vdCBkaXZpZGUKPiBieSAyLCB5aWVsZGluZyAyICogbmN5Y2xlcy4g
IFdpdGggLmR1bW15X2N5Y2xlcyBzZXQsCj4gc3BpX21lbV9kdW1teV9ieXRlc190b19jeWNsZXMo
KSBkaXZpZGVzIGJ5IDIgKiBvcC0+ZHVtbXkuYnVzd2lkdGggd2hlbgo+IG9wLT5kdW1teS5kdHIg
aXMgdHJ1ZSAoYW5kIGRpcmVjdCBuY3ljbGVzIGNhbGxlcnMgcGFzcyBmdWxsIFNDTEsgY3ljbGVz
KSwKPiBzbyBueHBfZnNwaV9wcmVwYXJlX2x1dCgpIG5vdyBwcm9ncmFtcyBoYWxmIHRoZSByZXF1
aXJlZCBMVVRfRFVNTVlfRERSCj4gb3BlcmFuZCBhbmQgYnJlYWtzIERUUiBmbGFzaCByZWFkcy4K
CkNvcnJlY3QsIEkgZG91YmxlIGNoZWNrIHRoZSBSTSwgdGhlIHZhbHVlIGhlcmUgaW4gTFVUIHNo
b3VsZCBiZSAyICogb3AtPmR1bW15Lm5jeWNsZXMuCgpCdXQgdGhlIHZhbHVlIGhlcmUgZG8gbm90
IGltcGFjdCB0aGUgc2FtcGxlIHJlc3VsdCwgYmVjYXVzZSBjdXJyZW50IGZsZXhzcGkgdXNlIGV4
dGVybmFsCkRRUyB0byBzYW1wbGUgdGhlIGRhdGEgZm9yIE9DVCBEVFIgbW9kZS4KCkkgdGVzdCBv
biBpbXg4dWxwIHdpdGggb25lIE9DVCBEVFIgc3BpLW5vciBkZXZpY2UoSUQ9MHhDMiwgMHg4NCwg
MHgzYSksIG5vIGlzc3VlIGZpbmQuCgpSZWdhcmRzCkhhaWJvIENoZW4KCj4gCj4gRm9yIHRoZSBz
YW1lIHJlYXNvbiwgdGhlID4gNjQgY2hlY2sgaW4gbnhwX2ZzcGlfc3VwcG9ydHNfb3AoKSBubyBs
b25nZXIKPiBhY2NvdW50cyBmb3IgdGhlIDJ4IGZhY3RvciB3aGVuIG9wLT5kdW1teS5kdHIgaXMg
c2V0Lgo+IAo+IC0tIAo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTEyNy1tYWNyb25peC11cHN0cmVhbWluZy1zcGktbWVtLWN5Y2xlcy12
Mi0wLTVjOTNmNWU1ZDYzMEBib290bGluLmNvbT9wYXJ0PTE4CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24g
bWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtbXRkLwo=
