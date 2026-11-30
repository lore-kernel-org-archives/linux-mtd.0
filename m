Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5F6606A685
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 10:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y1fptFlI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YGje0bWc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aHxFj3gK+P3mo6YitMRVN5L2vDNT6MPCp2a7/9+Z7MY=; b=Y1fptFlIKrxgubBmyL0KGsbwc+
	5sD7frgzwwKxkhCHzgRiTKczaQcp5CVmDmZgZfgvxrek6Gu90d2VS/ki3mDR5tLSEfX0+2gc/ajhQ
	zWIfQFPMnXK68u9IS+FOw9HeD15RKjypMTJSnQXtsApWqCU7yW0yYXrxtSwTKmN+XqX1SvwylChf9
	N3fbSc6Vd1rm+RBPqD0LE1RhHSQOdZETLZAe/hoFz98e99MIHZak6teKLn8m97vl6n4uqtYujS4Z6
	QBkMJ1qwrxJAwCJpDn1BvshV2FIDtclNnSiWqDOGlIPPhiA28dej+EUHhCyODrOLNbTd1BTa92Tvr
	ELvwIzJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyZx-0000000488m-253C;
	Mon, 30 Nov 2026 10:25:49 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyZr-0000000486i-2iEV;
	Mon, 30 Nov 2026 10:25:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JAuURUaAMJKnU0v68Ap725rAq3Z5Pum1Ov8p9FF6R7CluxDemMP0BBujwVYuDb+dJ8riiFGxw1Vxz1SB96qEm05vgEJIXq1NMKWawGdA4mt6umYyWjwZFuQtIIv1lu/Znex887dIw+cyq4KoJqjWHr88JH7g62qhBSto7DmqKRujDLCMSsHQPNxXEDSjteW9kEbYa7PysT354Bs1XZWgznu85zZUM8ZOF4v/l+nuifjLvkeSBmZOpF7xBBKntXkraEuby/PO2Q6BDg0nbmaWOP1iS1ke9yaaBkD4FTQQ+yRfrWYYc9xprx9gy6H1BSlrizO85GSdFyHATR89IdKUFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0/prIGJqY1to0FMw5s1WNHurkpdU3xneC6SbnAk3q3c=;
 b=IYXP4WK/ATRwMJi7Izo1bcBZkz0V3+XahQUcRlt2C9SRquepEcM2Q1RU010HQsqh4HTUUMWWwwvW7qNzU+gX/Pox7CMyFMeRgOHdaDJmCLeiS4I+562PXXemRgMMdVYQTF3oGXVwflNgHE4WdTF6lSWE801iG58z1VcYb5drXHEYIDxgE4ZBl1QAUhMJjjJPd6exhF1OsUQ73SmsTqbW4fed/p71l5HKt3z13oLWtLDNFIaLV9lWVDHWJCGl033FDPEvdN9yPJA0T9axs4wq4Big+n7s1dzjMmPNbYuajuUpbOjeesEzsNw3wR0S67QOgHvUzS5osIuOCgx2uTzb9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0/prIGJqY1to0FMw5s1WNHurkpdU3xneC6SbnAk3q3c=;
 b=YGje0bWcUusoeO9NtCbpDM+phMjSsTkFuw5tzcj/e9TI1RpkpCh2XSDfiu9VCzI8cN9MmofLO82NWzIsg0QE1ZE92hEsR8d0LHGxmnbh7PEuhy+/w9W7d+RT4twUhwIO4Z8rawEo2bIrGHhj6CfOzTtpSNKaYJg/lJu4sRd5/SusFPFwBmgPq4z0+obGW9XT/zONbZHa4fCJVo4Bhy/lde+/lVlJL/m14cuq4TUbQ8WqA6EGjRvECakFGDmnMb5Hm62YSFbfI13DYYK9cVHWGCzFOpBNJqWljpOuglrGz3Y8gkdXd6tnm3L76rww/ReyGalemZuRkpVN4njOTYzU9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by AS8PR04MB9510.eurprd04.prod.outlook.com
 (2603:10a6:20b:44a::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.592.10; Mon, 30 Nov
 2026 10:25:32 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:25:32 +0000
Date: Mon, 30 Nov 2026 18:30:40 +0800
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
Subject: Re: [PATCH RFC v2 04/35] spi: spi-mem: Sanitize mixed DTR modes
Message-ID: <20261130103040.4yj5iue7j4hkmxnm@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-4-5c93f5e5d630@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-4-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI1PR02CA0048.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::11) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|AS8PR04MB9510:EE_
X-MS-Office365-Filtering-Correlation-Id: fc7cdfdf-e2db-483f-f4d0-08df4ecc4318
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|19092799006|23010399003|4143699003|5023799004|261022075727099003|261028144727099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|56012099006|11063799006|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: FwjrjdfHp2vFMgSjG8cGOmf84VvgS3Ss6dOzrXRBVSIWNqt/TqLe9AFoM8glDNDjKhRVtABy6Parnqc4uFemPBPsskyfBeTo6zQBYaj6R+UR+j4uj716xyyumaWu3HQ9X6kZuSz+GoFSX08tKAn/yweBlQRFG2rcz1OrwgbndYZpZRWBfg4S9gs/7suN68AJyDoMMZ62YUXP2Abx6vp4qbffOrFsz8ON8Srj9qk5JCx5r8HIayfm0psN4MB8XF/Y0pD/9bTdncpv0uuR9wq/TgZmdTXAg2O97QcZUDsDuln2aRoRc9g2OsU75ZggaVYddZfn+vZpLPTq/gTmXmEBPBstUrephKIfdV0fykmDyoEsbaTzYLvvqmrt9ksMr9SUjvUYpvAdVET+vBvwpdMa6B9dFJl4/gDjVQqVcjwnfMU4kVytrbnDL8Umq/kVYb1lnSdP6y3QS4PgTWuVVDUVDxZw42aw6Y6x32N8l0nkQU17JY+uKJwo2QQIlHKRRakexDKgYJGAIqVJOgyGCpoQCRdBzGrFIiesx21o1Obdy2dwS/4sltOLZryz7NR13NipWRfBFxsmZyFK5601KnibszcpJj/20+fOEKQ8dsTPfpVxIe/Zy5E2SyoBEqd2/RUYfyrgEG6GYObWZg6iJBSvnEzAjnElI9eAaHZgxNtEgHk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(19092799006)(23010399003)(4143699003)(5023799004)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/B5qQhdnqojXtxAuev2EkbMcFTu25S0NNiCVroGHcM+gzLwVgJRB3TeuOS/u?=
 =?us-ascii?Q?5xElq/MMIX5sZAO+xbFvcqmnqRlfYp6Hnegoa1xd9kkuO9klStnXiW1NDMFA?=
 =?us-ascii?Q?2KuQk+Z3D0Kazuu3zE47mTsc2Ye9sOkWHhkaWKSfWTHefzwB9OApPeAFf99H?=
 =?us-ascii?Q?/wmXUSGfGFHk/X4rFB7dZRGuf11sbKb9y0db4r9pfoHflKp2pZrF/NfBByl/?=
 =?us-ascii?Q?OFsbSPqLIy/+LVPK9+KMEFQUbNE+YNsf5c31ZhZFJIZAew7xHfIe0KtnH/3j?=
 =?us-ascii?Q?zAwW9jzpusJKRs9F5OocmQM9rOMSFLz1ovOATGDgKce9zhQl9SNRbnoYf0DA?=
 =?us-ascii?Q?lUyYUcLid6tuCS2/OIjHxkX7AhTYtos/xvX9fRYhzVVbFNwVJhUbn0z9d9KA?=
 =?us-ascii?Q?R7L1iUPl//WmzF0paeZKZ83GtSCuFlv5n1oKHg1+FIGV8Io3Ygwf9qnhol2a?=
 =?us-ascii?Q?C5hP1rEWcqf3EwwPL3B+4ptzA5bdmydB6nc/+jBvFdqyAawh/xA4CfYgEylV?=
 =?us-ascii?Q?jjFlJ6de1OUS8ZYIKToOYvDwgmJfrei9kI0ZW6nuMEQhhdYfIqIxNURnSYHn?=
 =?us-ascii?Q?Jlab/dkRL0igXKVqJEFxK8rtANb8nQIkdhn0rBcXNJHBYBBaBt0BgG5q4p04?=
 =?us-ascii?Q?LiQGw1RHo50RmO7RoCKjtlCq4F/Bx64frXchCtUXBya4F100aXlYtwvPjQpm?=
 =?us-ascii?Q?xhOtAO9OsJxtqc2ejNCH4hkpp4EpDYjtPo58w9PV+Kw4i1c9i9+2movlo7k3?=
 =?us-ascii?Q?Dw8L/T2g1Uh/ig4C1NAXsyAwyQzx1XKgleu3n1bg2Rxsnz27mG7xikEUaAVa?=
 =?us-ascii?Q?dpNOYyE74SjgGSTitgWmQuUBUPXK4MOjNEc/30OzZSCNhyP7aw8dViwcOfDc?=
 =?us-ascii?Q?3ig4QE03zSdFdSgaob9zopXFEwJRjPDbWJlB721dtay5gwQD+WVEoJ2hIRk9?=
 =?us-ascii?Q?626kfgdM2oDvnd/2n+qch/+3ve8bMRLy9p85WB3eIu95bjRENsPBilEIyBfO?=
 =?us-ascii?Q?ILAWJI01I/m8D+0Ui6a0jbmaxtOJNYqlxJUhW0NfBsdj9f8QSNKQYqoQmnBY?=
 =?us-ascii?Q?SdWKAihZxsXbob0yE8LV+LeAJ8/FXqrN15hWdwJ+UNeqgMiADKNte31Ou+Hc?=
 =?us-ascii?Q?1YwNYCA21biLPQi1MjxDqm275Qvr7cxJnZG5UxDHIdVv9anMImIWasSNZmrm?=
 =?us-ascii?Q?fGSqZ9z5wqnnFz3+yCnrAIP+x1/XJ5Ks8fhSHxSriCPQWfy0f+zmCROPLIHi?=
 =?us-ascii?Q?/r6/W19mqXWrBFvj6HGSaqJfNDf6EW58K/G00BIrAtUg6x4bsqkWeUk1rwkj?=
 =?us-ascii?Q?Qtyd6qZZBBuvKoZl2E773jhpJqfn9cHW/KcZ0iw6r+vs3sTmMfJVdGYYllaR?=
 =?us-ascii?Q?71HFxU+T1YfK7BBVwaTArL8/WqzO9vBgvGA9TWLwoGbF2CLK5d/wDjJZR4nQ?=
 =?us-ascii?Q?IZczPu7J0uKgaCmv6THEW0EQB5p84IRxc2uqIITUHGNg2ITMWVueR8P/3IxV?=
 =?us-ascii?Q?1HEEb549/LY9qhrdLsG4wKdQkX7ygXIQlmbed6KOzGxtMuJRNbblz0Cx19O6?=
 =?us-ascii?Q?GwnoSNmEoh7Dw3Icsh6V1YK2CWXfoaV8IYh5Py4YK2BmAa2MhdIRWlvlYN8g?=
 =?us-ascii?Q?lm4cOHNQeUd36Zq1qZXIxlqniD1uYleTkGqWoYxx7otjMeyXT2vJSuCL4W3B?=
 =?us-ascii?Q?1VoA2+wkUluTGSGmdllgpS1g6ha9dzsgdWpZlXK3I0cF5S9gFELeSFf2f+7U?=
 =?us-ascii?Q?3WRc3JpGdzneLgiEyvSN72C8VLchkJsdM/jiNlQBCI/Opht7fgeb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc7cdfdf-e2db-483f-f4d0-08df4ecc4318
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:25:32.0139
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xDuyw1EeF/JPeN5gnQcsQ74Zi7xgqUBq2Hd8QpCQtzsZz/h5YL5lgknXavoxMaey/OksQFWaq2wNL2ZookL5L1uv/ptbQGDQspLNyjzPBuLAcJqxswMDByg/A1NA6RL2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9510
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_022546_574770_3EE5BA53 
X-CRM114-Status: GOOD (  19.16  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:22:26PM +0100, Miquel Raynal wrote:
> The following operations are supported:
> - S-S-D
> - S-D-D
> - D-D-D
> But the following are not:
> - S-D-S
> - D-D-S
> - D-S-S
> 
> Make sure these cases are refused by the core.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>  drivers/spi/spi-mem.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> index 3989017dd86f..25f795d5e9ba 100644
> --- a/drivers/spi/spi-mem.c
> +++ b/drivers/spi/spi-mem.c
> @@ -195,6 +195,27 @@ bool spi_mem_default_supports_op(struct spi_mem *mem,
>  		return false;
>  	}
>  
> +	/* xD-xS-xS is not allowed */

better change the comment to xD-xS-xS-xS, add dummy inside.

> +	if (op->cmd.dtr) {
> +		if ((op->addr.nbytes && !op->addr.dtr) ||
> +		    (op->dummy.nbytes && !op->dummy.dtr) ||
> +		    (op->data.nbytes && !op->data.dtr))
> +			return false;
> +	}
> +
> +	/* xS-xD-xS is not allowed */

Same here.

Regards
Haibo Chen
> +	if (op->addr.nbytes && op->addr.dtr) {
> +		if ((op->dummy.nbytes && !op->dummy.dtr) ||
> +		    (op->data.nbytes && !op->data.dtr))
> +			return false;
> +	}
> +
> +	/* xS-xS-xD-xS is not allowed */
> +	if (op->dummy.nbytes && op->dummy.dtr) {
> +		if (op->data.nbytes && !op->data.dtr)
> +			return false;
> +	}
> +
>  	if (op->data.ecc) {
>  		if (!spi_mem_controller_is_capable(ctlr, ecc))
>  			return false;
> 
> -- 
> 2.56.0
> 

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
