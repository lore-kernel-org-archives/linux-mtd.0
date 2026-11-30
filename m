Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424F1606A329
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZzhuLkhD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VdsRCvB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xTKcpT6iqC6qTYd95NVjyJ2y5t3LSrYWng8UV4iLV6s=; b=ZzhuLkhDQBpLPLFYUzQ4vvks9M
	P5bqjkOcvHfEfMRLUwAwR3x+muD+aY5fF7fDMv+kecDNKiyn7VvzDpjw15zuQlCjmDSgDB5r3io6u
	hVN5lQw8cbmv55EAtVzVlQ+3KcxJAW2YqFdx4ESbrunM5HijzqY2hMzu0DqW2gWGfvV0D6+kC8s3F
	NFWluhCrGrLBUKevJc/JUOH2n6yYzTgFKiPku3KqPDtKv/x/7+MZfV3AfvbXrWjecK3PLk4ZTOQp2
	tepX85/n0mm932nhQwSoDGahnGgS9V+QT4GabmyzPWH00Am6z0FepYKq29SNEAHH0qpC7/PENXEgp
	IAOpmRpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzaO-00000004Krb-0DvN;
	Mon, 30 Nov 2026 11:30:20 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzaL-00000004Kpn-0K5M;
	Mon, 30 Nov 2026 11:30:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnmcXnq4HFVUpRDGRRgfyyEQEqF+rXf/YPkgq4NUtwL/N+x9OrtCfX6OjUZp/7xkqJK9YTlc0Jm6WfWpWQmXGOQ8R3YKIjjIi18nAK++dd0aHcXtZRHRqXepjzLrXarvbOH3V+2IvD+uYa3TlZ/PUKWE93WppMlL+MU2QDaIHpDN08z5YeiM09r6wTTkVfzZU/v7os1XKwaYDoytyReIGMOpH8iRD4bHIgdh8yfW1JKA8WyvDHAxKML9HlMNnF7XBSUEuLvdx0iRZVmyHHZJ+qKhLldsDDHK+2tdCYrU4iVVdTiRrw/x9Nr4lPlJR6llF6ZwUuUxt6VoK4NmTOxw3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VFYiM0UhtI1JXADwL2MNrXE+wlcHv1+VvGhX0QSLfaI=;
 b=bVuLnAg6qcR2DlyEoMRzZOZXoYgRMbI+Ks7uWZumvn+eeIPEIAn7MKJFzhiXoWDxxPaOCeSzzBQoA3QnKT9KtGaLrwwE7lkaxdcl+XvyoeawzgY4ah9rBh/xgfzg9t8k+cxu2/ViFad2PjQmNJLk3qQA7cYn1GfhIwbnnkJnQzIZ99rsqtVcBXaFkJENLBtCzF0e2koX8oMkBlxRKedGnUUjU2KA6ds8p77m/Od/XrX329JXa+WsVc1a7EIHWH+V4bigHCB/r/Nfx0BNmEY9RCSirrfkNbHvHOoJDHtjrw6L1yFx/lKRz1+Yp597HYlIbdkB3QN5WZwHwjRPUPlhGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VFYiM0UhtI1JXADwL2MNrXE+wlcHv1+VvGhX0QSLfaI=;
 b=VdsRCvB3BOtflpdInU5qSdLmFf7Srl5f3voK6rLQ/syTAv6EzRleA7+QBOcOG99Eoccyw6XZaFJDgCfHSPjllLAGk58JzdB3UhmlP6W8SrOLA4BemqNTyPhfagEXP9EX6SiHyr9QQ3zO7EJbdpNxSbwpRD9lmseN9AGMcF2LQBK8ijL5cVArid4pankioJ/0h3C9VBO1g2i60NH/b4pYUGslcozyry2hBxjvRZ70I3eJ6pc0PuAy9pQD85KG6qaJCc0U34oBRB2pPgchzVHcUOcjMUflRFbhz3poxoPhmY2fG9p/UXUgCQLG8Oe7ebEJwyPueHpSi7JzX7Uo+2du4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by VI2PR04MB10189.eurprd04.prod.outlook.com
 (2603:10a6:800:22b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:30:09 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:30:09 +0000
Date: Mon, 30 Nov 2026 19:35:18 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Mark Brown <broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>,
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
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 19/35] spi: nxp-fspi: Reject mixed DTR modes
Message-ID: <20261130113518.vgfp7afjhxyx6drm@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-19-5c93f5e5d630@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-19-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI3PR03CA0007.apcprd03.prod.outlook.com
 (2603:1096:4:297::18) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|VI2PR04MB10189:EE_
X-MS-Office365-Filtering-Correlation-Id: 03d7746c-1e43-462c-f290-08df4ed54a5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|7416014|376014|1800799024|366016|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: TadOhHn31WO6BcH9+liJC4R5lJ6VV5Hpm3F/Dd3A9FICOtTS/EeIk/HwF5220qBKwUpL+BEGAayyB3dfEuYysmjbiqGSvAqV1w5VtJEfWDDWv6jIsZ+tjqNvtSB6SoPWDpuv6JHFO+r2t+JTd4hSVawAhsqW9Tg30e289s93ty8BoeIwyKD9XqH+SXPKvSOC5ApIbYWcc0xfFtc5A0z1DTvoURKzTZJootJNlKA7KahWY1EWGfOEZjZYGBGnHdMdzNimgoOsvXjxmt/T7XXDpnMs1V1EyhK/nNkNdJPh90hAHiycY3FuYX7Rn9/B5KWeIdhwlm2639as/FaG5RYn/YLN/MIOOndBJZzRXP2FNWIWgjek2irjl4DymCHpZKDAjbE/AyvavnYZKd447SOpoXf4LPyfRJs8RHQp9H2FHiNqTUUh6kmBF/RccPDyRTjbZZvngYRVLdMG+njR2v9+ddtISEsKcl7D+8D8NRVUBuiLAGAWKlTWUh/M9pWFsjdy91sCUjqWvEei902StLM0BR5mYlorJBYT8mWXFt4LfUmuaQ77yMmaJO4PapxJhW2BgbrpuRIHTjc/r29koZJpSBE35czV6ku1TI0lg4UCxvOTe6gyDJDooTIOTIr/pMVLnr8t6W58nazdHQ4fAHrnjzlW+AdKDgknSADnPTSC7bg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(7416014)(376014)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGc4ZklVRENrMHRDUENBdjNRbkhqK2lFQkhOYi9ja3M1VzBzZklDN3VWczYv?=
 =?utf-8?B?TGtDNHRCUGZJSkxRNU5IR3hIeERmTEVST3hNYjVlU2xDNU5aWG1RQTY1Smhn?=
 =?utf-8?B?ZzN1amFUc0QxNWxGclR2U2c5QUFNVkVsM2krNjQ0SWRMWnNwaTQzS29FQXRt?=
 =?utf-8?B?ZU1jbmUrSDJRTXozUmJhcEh1TXgrWUxEZVNCelFZQWVUNThLbWRRTmhEcFQr?=
 =?utf-8?B?U2I3bjJZTVlWbnpha3QwOVYrS1kxSHlmd2h0dkRuQkk3WjAvdjAzRDczcThC?=
 =?utf-8?B?eW9vUm9lY3BlYlpGaGZMbE9NQmhzSW52OHJtaXA5aWpFZ1pic3Q0WWthMWUw?=
 =?utf-8?B?M0o5bHNqd201MThuNWl0Z0xpTWVzQ3NTdU0ydEJZVFF4ejVXbERiRjZUS1BN?=
 =?utf-8?B?bWVERTV2RHJMNVUvam0xdU5wRm4yems2ZXhxR2hVVUtRREh1V2N0RG5OTUh4?=
 =?utf-8?B?Q2sxYXZqRDdyaEZxS3A4bkJ6a2FLMFl4WHhHMWdHd1RCM05uOHhJN09ZU0Fi?=
 =?utf-8?B?Y0Q1NVZLWWYweDJpQWJiVldrR09QWDF0ZCt3Rk5jT2VqQVUwWnladXIxSWt6?=
 =?utf-8?B?VTJhdUgxL2s5TFA2Q2FRK1ZNQTY3b0pjdkF5UmIxQ3E5ZVAyMTVpOGVHNXRK?=
 =?utf-8?B?Lzd6NENNZDNIc1gvemdXTGVqWG1BakttMjcycHNyVllxaFhTME5FYW1OUVRa?=
 =?utf-8?B?Y2hXeXFCenFpTHZjbm40UTdKRUw4eDRlSWJpZEFlRTNQT2NlM0k1eFJTTTBi?=
 =?utf-8?B?YlBScS9uQktKNElLWk9iMU1icjQ1L2UreFVPWGRId0FOaFZUci9DQTF1dDdG?=
 =?utf-8?B?UGhEb2N4bUl6SmxtT1NiYU85ZG11d2Y5ZWlFQ3FGKzUyQzY4d3ZMendlZXF2?=
 =?utf-8?B?U0Rkajhpd2hvTjJCTjJ4ZjBmdStGU3A3K2xIMFpkSzlVeEhLTTFUN09reUpz?=
 =?utf-8?B?L0FoR0p6blQ1YncvUlJ0cU0reTJacDlLL0ZUZVNlRE1oclFkTUFXQXdHNHk3?=
 =?utf-8?B?a2Y1N0dJOWxTNG5kKzlnZytqM3k1dkVETVp1NEk4amxQOTRQbmhoNjZMZUVz?=
 =?utf-8?B?UVpRekkyc0F1TjhOUE4xeXFvaXkrYXlRNW10T3JMenEwcXArMjh3cDN6ODUz?=
 =?utf-8?B?ZlNCRHJybXE5TER2dWxqK1gwZHFWN2cycmNQRGx5VU5OSXpMYVh5M0hpNUht?=
 =?utf-8?B?eUFxei9JWVo3eW03aEVzbDU1YjNTOG5XbmpWeHVrZmZoRDkzNGhDUHg2cHNO?=
 =?utf-8?B?akxIalFyVFlTVzFVdXE4TzVJc2lVbjRkWXlLR0hFUXJuNlBqQTNobE5NNWJj?=
 =?utf-8?B?UUQ3bTZvWTRrci9QOVdOMkNwVmlDYjRHZGlTeml3U2FML0FMSGQ1K3pqbE9B?=
 =?utf-8?B?bEN4SU5PMVFyeklEdEVwWGVuak5kVU9zMXNTd2lEb3krWG85ajMzcUhZNDgw?=
 =?utf-8?B?ZmlleG91U2psdkN0MjhCdjVjZDFGNGQrTGdnSXNRejR4amFrR0M3U251MWFR?=
 =?utf-8?B?UzZVYVRaNUxoQ1l6b0lvTmRSc3JYNmNoMjBvTVU1UWV2U1psa2VWcmMvSHJH?=
 =?utf-8?B?enVmd2ZIYldJS1FUL2pvN1JsTEI4WHJobjViYWVwTzdNWGZ4S29VN3RrYjR5?=
 =?utf-8?B?QzM0VmxvRGhuRkZzY1hObHUwQkZJejRHVHZkcTFKL2hZVGNCQ0tCVGRDa3li?=
 =?utf-8?B?c3JoSUV1cVcyVU9nc2wvV0NoTndoV1NBM01zV3dkVkxSb1l0TjNaMFBuZzB6?=
 =?utf-8?B?aWtVd1pFcXJld0dRa1doNTExL1JtczYvaWZyeHFzczZTT3VOdTFDRDdqSXhu?=
 =?utf-8?B?QTZpazhraFJWU0J4UHBCUkoxbWhrYTNadmEwRGxHRDA0bmFyZ1FwaXUzQ1lW?=
 =?utf-8?B?VXV0bnI0a1kyNTIzM1Uxc2pCbHY1WFRrdTJUV2d6ZlhDY3hKaXZBaVVMckRw?=
 =?utf-8?B?alh6bEJwNjArS293dnZGYXB1b1E2WndpOHk1bVhxZThvdFczV25xUkV2andW?=
 =?utf-8?B?bUw1M3Z0dUhNSjhNMGZjb29qZ0xtOVcxZnYvSVdOWEdOWnZXdUJwMTNEUHUr?=
 =?utf-8?B?NkR1TkwzWDZldERGUnppV2RoNWtDRGh2MnMzSkt3Umh4NEx3Z0s5UStiQno3?=
 =?utf-8?B?UUdTV0prekhVZ2JZQ0hGWVN3dTVKQi9PcktGV3RNVk5wcVA5VEowUFZuRW8w?=
 =?utf-8?B?Tjhtak45WnZ1T3JUMlhpekdTcXFhQmlLQ0s4VmhtOGdMODRmSHFLdXZJNTF6?=
 =?utf-8?B?RHpBUG45SUdZZFFXYXZxaG5sZGM1QW1SM0JwQ3ZtSnpTZllTRGhubnJCcUR4?=
 =?utf-8?B?MzV0VWRQT3h5TnNZbURVYmhhVmFlY3hGMHl4L1o0TnZyN2RxdGlncW02VXNw?=
 =?utf-8?Q?eHNkCU0MjKWWUqQd4olw228bEDxx7Q2AMgb83?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03d7746c-1e43-462c-f290-08df4ed54a5d
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:30:09.4464
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qA6dEJ0BufuxXWIhukHlCIu26uAxsGus1zWZOjXcN2qBqdhqxoE0nQvAbAQnYiMamF4jBIse71yoWJfZRHTHY6oTDjYUb5CNCvTaueeJbywPoQE3sHuUpvi2bdRw7FOK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10189
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_033017_137662_A59C5DFD 
X-CRM114-Status: GOOD (  17.30  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDM6MjI6NDFQTSArMDEwMCwgTWlxdWVsIFJheW5hbCB3
cm90ZToKPiBUaGUgY29udHJvbGxlciBvbmx5IHN1cHBvcnRzIG9wZXJhdGlvbnMgd2hlcmUgYWxs
IHBoYXNlcyB1c2UgdGhlIHNhbWUKPiBEVFIgbW9kZS4gVGhlIG1vZGUgc2VsZWN0aW9uIGluIG54
cF9mc3BpX3NlbGVjdF9tZW0oKSBhc3N1bWVzIGVpdGhlciBhbgo+IGFsbC1EVFIgb3IgYW4gYWxs
LVNEUiBvcGVyYXRpb247IG1peGVkIERUUiBvcGVyYXRpb25zIHdvdWxkIGJlCj4gbWlzY29uZmln
dXJlZC4KPiAKPiBSZWplY3QgbWl4ZWQgRFRSIG9wZXJhdGlvbnMgZnJvbSAtPnN1cHBvcnRzX29w
KCkuCj4gCj4gU2lnbmVkLW9mZi1ieTogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290
bGluLmNvbT4KPiAtLS0KPiAgZHJpdmVycy9zcGkvc3BpLW54cC1mc3BpLmMgfCAxMCArKysrKysr
KysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvc3BpL3NwaS1ueHAtZnNwaS5jIGIvZHJpdmVycy9zcGkvc3BpLW54cC1mc3BpLmMK
PiBpbmRleCBlNmZkZGVkNjdhMDAuLjA0OTk5MzY5ZGQxYiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJz
L3NwaS9zcGktbnhwLWZzcGkuYwo+ICsrKyBiL2RyaXZlcnMvc3BpL3NwaS1ueHAtZnNwaS5jCj4g
QEAgLTUzNiw4ICs1MzYsMTggQEAgc3RhdGljIGJvb2wgbnhwX2ZzcGlfc3VwcG9ydHNfb3Aoc3Ry
dWN0IHNwaV9tZW0gKm1lbSwKPiAgCQkJCSBjb25zdCBzdHJ1Y3Qgc3BpX21lbV9vcCAqb3ApCj4g
IHsKPiAgCXN0cnVjdCBueHBfZnNwaSAqZiA9IHNwaV9jb250cm9sbGVyX2dldF9kZXZkYXRhKG1l
bS0+c3BpLT5jb250cm9sbGVyKTsKPiArCWJvb2wgYWxsX3RydWUsIGFsbF9mYWxzZTsKPiAgCWlu
dCByZXQ7Cj4gIAoKQmV0dGVyIHRvIGFkZCBhIGNvbW1lbnQgaGVyZe+8jGxpa2U6IGNvbnRyb2xs
ZXIgb25seSBzdXBwb3J0IDhELThELThEIG1vZGUuIERvCm5vdCBzdXBwb3J0IG1peGVkIERUUiBv
cGVyYXRpb24uIFNvIG1vcmUgcmVhZGFibGUuCgpSZWdhcmRzCkhhaWJvIENoZW4KPiArCWFsbF90
cnVlID0gb3AtPmNtZC5kdHIgJiYKPiArCQkgICAoIW9wLT5hZGRyLm5ieXRlcyB8fCBvcC0+YWRk
ci5kdHIpICYmCj4gKwkJICAgKCFvcC0+ZGF0YS5uYnl0ZXMgfHwgb3AtPmRhdGEuZHRyKTsKPiAr
Cj4gKwlhbGxfZmFsc2UgPSAhb3AtPmNtZC5kdHIgJiYgIW9wLT5hZGRyLmR0ciAmJiAhb3AtPmRh
dGEuZHRyOwo+ICsKPiArCWlmICghYWxsX3RydWUgJiYgIWFsbF9mYWxzZSkKPiArCQlyZXR1cm4g
ZmFsc2U7Cj4gKwo+ICAJcmV0ID0gbnhwX2ZzcGlfY2hlY2tfYnVzd2lkdGgoZiwgb3AtPmNtZC5i
dXN3aWR0aCk7Cj4gIAo+ICAJaWYgKG9wLT5hZGRyLm5ieXRlcykKPiAKPiAtLSAKPiAyLjU2LjAK
PiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
