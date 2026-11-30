Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69E8606A337
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mZFNdOMI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sTob41x0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B+6iGo9fvD0EGv8Rmnypnm1+hy+ar39aF10yqBZsha0=; b=mZFNdOMIPVkAurvWOGU2bKd94Z
	g0E3Xr2znSbvxmisO9DBPR8sk+5HfZKKFSkE7MGTSo0WOgLExqbRC4UXSIyn/gi90OVbzA6FuGke/
	JC4mvtRclJjLlyBDjSOsv8Z8UWpsCDUHhHxnnzjq/UR8o74Pt4kGO3w0gb/2DbxU34EThvpeLWQwA
	ayDXFXlPUNLr9t07EfcSP0Y3+g3QLPB3d+8AyqTyMUeqlmUoSsb5n0ZlOuHXOPVZyurTXZo5XIIrR
	8pEHmtBA+VUJfv3m6iWV8F0lm7UO9fWoRf/gduqlStZBsuFbTxsq4ztsFSpw2XPFy0gQ0k4Y3ZGw8
	RUJdREPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzPa-00000004IpB-1Zt7;
	Mon, 30 Nov 2026 11:19:10 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzPX-00000004Imr-2cmt;
	Mon, 30 Nov 2026 11:19:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vRfyN7WTEMvUKVEdyZifaBCVWpudggtBZ8XDRSOuElhKl3CZUUXBBMoq0V0rNt3NszBMCF1OnFGZU7Mfg7b4+bCCi1VxwYRTicMU/PKAwEnLfjA+ndYIqfRpj6Zon+WNT2IQ0g02Pr14nMsMQK+X3Hv5VDjL471vawO3z9o6DXkVFgaL2iMwkOhE1T/FhOl3+HNSga39rumJyzBALFnaoiEq9qoLOISonQGHUgWeGYaXoys5XOh4V61acxg9+p49gla2KjmyPAUdrEUOR2KNsUZ2F3fbT95FC57jp5M1gD8P5tpZYalQrumZiueORhbNbbfel11Jvtl2kptrDP22jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KeT4CNlcoAUDo2k5FrFmDDGj1IJKIHGQIM/hakxcbdQ=;
 b=KuvpVU3/Kmf5K00momOUNq5xF6dnWNowrW5fBkAviIZyM+MfzxKakfSSMbLnHpaqF7TWRMFwQNV/wCyu2K+SzBuLkgLUzXSnExZ15My0Giy2gZMVE4EndvcueZzmfEkp1I+KIVv7m0CbM5CpDnwuCF9pCLJS3kud6TMSKPAvk5eoApij4ZX/DAzdXXnrRjUUhwXMTPz7aL4rMANJu2SgpgmRkITf/fZZdw32Jp+FswAR+pxfxjfoVBzJdusSVgN0YVld8wI/05zxHIhN1U4lln3gQuyehBflSwyg7AOXeUCrqoanK3re+QKtN17sZNXor8iOtlMb4e4GruFYW1x2yQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KeT4CNlcoAUDo2k5FrFmDDGj1IJKIHGQIM/hakxcbdQ=;
 b=sTob41x0BRphafTltXvVfMhOdWsIjrDeTNx4rwfuijrACNhuVXlOCbNKJYzirgLlv86Cez4Va5EpOJrwu10n8xPWuhw3wyRpiPU7wKlrZCJeeYCquzX7lrWanNXmmOJr5OSinUm+h8saMbFArznaYoVLOjAvAu9SUwkVR6wLwaBlPyBy9tmXGpzVEfsX+UTlZ4gRqGaxDZ0uR6nFaYZpA6w0PJur9ZEjnkJSSRDaHtPrH564dCb/Aq/MQOrTgZsIn2d1QEubXMKvp/f6kV3BS2QP/Bu5d3GtuJhNDbSgRsZ5Es2/n8PU7j8wRTWGe4+Jq5JzpBt7+xXdqdHcM9HXHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by PA4PR04MB7903.eurprd04.prod.outlook.com
 (2603:10a6:102:b9::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:19:01 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:18:59 +0000
Date: Mon, 30 Nov 2026 19:24:08 +0800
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
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
Message-ID: <20261130112408.koedt4v4jkh5gyh2@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI2PR02CA0012.apcprd02.prod.outlook.com
 (2603:1096:4:194::7) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|PA4PR04MB7903:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cdacb66-5fd1-47c6-925a-08df4ed3bb1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|366016|23010399003|11063799006|4143699003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: xNZv9W4sfrYUY2dbQUvtLpkj337+KBX+KWBN/zZdMQls40IT6WppDxvfjcegEsuQmPNHdaYJJ5B1m0YrLuNQOqetvZOJiBIMXtdRL1r5Abd8HnqwgtC2z5IE0fRGs8im3WXXJLrZvUAQKaTuycfkqe93Y2kcv20TL3A+rTAXpHh5Q2L7KkUfqn7mFbC9rlEd7aBrTUDLzmnIhNf2mqzDw2UiK0yUiTy4HBn7klEuc/bnIO0UFhCAb5r30IOePK/uLVF3VlBMy5+YCqYl59j5so6PxEAuouvJSgsrDGZzMq3dbrqSoQxWxdADfFUOzc3d9xL9i81XlcY8ZGqA1E/bGG0mcw35wNvbHWaEuSQoHtBYFHwh5vJRzOquWT0UQVWyDmlkaGDm8QCbBQL1ax46Z2nRu+OKVnmXn2nrxuK9Ch898FnOJ+2z4Ib7ZLnIShrDABan0JtocK0vG3StMG7ct5rmEV6grzjeUQ09Ek+7dS+S/CUY3A+BzYOODVjCI0QNhj/ITXVKwxiMAKh6yjFtQOY/LBvNJrSb223YD8XIEBob1kTXmCXRFY7dbDuxAZxo1IsVjorsCUsiZLWVCX3ArPmf8PYhiSGQo+kUjVulQ2rXeAQCVwWk/Jnn7lDewRYDqgCeyjPRM1HslUIJWftT2DAU/Hl2UyM6k3owRmVkGn8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fb2+pHnGL8RCfvtP+0/N2qQ7BtLFOYdPPz6Uq67UocGook5j9qR7hyr7L/LC?=
 =?us-ascii?Q?WECeGxIK+z5UwowWF4el5T9cofr9KJFY4YvfAwjHPr6lbktxmiUOxHA4xFCC?=
 =?us-ascii?Q?EEN6wAkcVyA1xDbdNExmVb7c/u9oSO4pmIKOwvx2NGMqW4mXls3K/dRpYrzR?=
 =?us-ascii?Q?THDT9hryj0wDTtIAjwe8nTxpkOklr3DTwLNoVTPhT0TBB096HVxnu7UDH6+/?=
 =?us-ascii?Q?iJuXf3l3MR4KEyZyW/0+m6oBNu9Byjq6ap9tUxEpgrUSZiVPLyHNkgc7RRlA?=
 =?us-ascii?Q?kpeuEqRJThD9ogVRkoMjEefVF4x11H9ap0WEM3w0t0qpLb7uPFJx46DYMe3Q?=
 =?us-ascii?Q?dSFtxo+hCC4Xbn25kLz8y+HJ8zC3l1Pmh6Jc3wJXNbyB4sCFI3GzJ+q0haAr?=
 =?us-ascii?Q?9Nsi+WgSc798Ry7ueUnmj6cfsAk4ROe74zO76f5qeC1HQdycdVARITWLjw3u?=
 =?us-ascii?Q?u7+S85eVRTnIZBO0fAixn++BCHYLyz9kRAQLhnH6Y6tL2ZhCnEw0YKLCLiHk?=
 =?us-ascii?Q?ddboyEBZgu0WWUNm2/iHqdZ0wn0GdPsww6StVrDFo5pPiyaIj10iUs6HNgz3?=
 =?us-ascii?Q?dEBQr3dK1dLIx6dTd17LVpmvF2T7ouQpW2SA2QdcgBfMjiVbZxls8UaweE1c?=
 =?us-ascii?Q?kjWztLwlq6UVaNq/KTYb+lIZ32cjyKXAaDZhchr5CmK7ktu/jDo9a1QM9OpL?=
 =?us-ascii?Q?ojVasiuMxLipSUPNHEUNoW/2YXiuXkpDEVheYVmZkhGJoWVtLfsBpxLMAbg+?=
 =?us-ascii?Q?90R2e93ap0l9e807/QAcDSPCsL1MEdYl0ccTMbO4peSsBG7pd+VAYatATHLp?=
 =?us-ascii?Q?wdniI/Uezqifq8LZUtu2/xvNOz9RYUtzz29ARKmJbnXvaAvLjL4yiHSj3x37?=
 =?us-ascii?Q?uENXpLeu8RzVZ1Buk+zKZZh9TfgJ84FmOugoEPBF9pzjYHiT7gPcDHKx3Bcu?=
 =?us-ascii?Q?NWKmBjpiWevsnkHjGP4cDno4IuUX43N2zdY6aPzDzvFUlimfBnfEvXue6UhT?=
 =?us-ascii?Q?1eavcVBa8TLYXiBTzYN7j4+FLKSjsZ0Uwp9QImTZHsV/E5zAR21F8CU+byo0?=
 =?us-ascii?Q?bNHAOh/5GQqiPEOxxl1qNNr5nzd6cJihQZsqN+E17UPcW3eGawhbnmONPAHO?=
 =?us-ascii?Q?ioLMXW+PPUcKHS/zVahQVaWasETFMzpxStBv11o1NMRX6IucvTJWY0wOag9U?=
 =?us-ascii?Q?rxnUVHAgN5YBZmxe6i3pHlLn61w5L6mCu20TgZZ92kLJ1bVVEDB7xA6E+bCy?=
 =?us-ascii?Q?Cu8g/1XjPNHTxC8f4grhuAFixLXl6y+XObkV7whTowmlQ37MUbssNZRmN3iA?=
 =?us-ascii?Q?hWsVnP2zYNWvZJbMB1MC2qv3PYAtUS0dcyrBE9FC+tHdJcM4lWLr4LivkTB3?=
 =?us-ascii?Q?thsECP8iAKNIW3FvEbEg1fSbsVW1HG3EON1hn5qmEf4IucAiI1QzGupKfwDr?=
 =?us-ascii?Q?QbQ3Z8vMeOW+zcjuC4k7YAxvDiV3LKzip93CQrCJO4MhyGfAjU+jYKfHvwQy?=
 =?us-ascii?Q?qytgnvNv/Z8KtX4m8cRHBCQ4bMFUEPDz0PJrg3pljShDfdJnfn3uPExwp8dy?=
 =?us-ascii?Q?SxJQgYkx1MBbyBPHgqKc5UpLE+plROIT/3WL8QJNyUULBWQueCGR9nGWhoGN?=
 =?us-ascii?Q?cW1mXBYAixlc5vcolUrpyUA8H5qWqW8t2CVr9c/Bw2/JF93AFPIo1bmvFH9o?=
 =?us-ascii?Q?TSQiH5ZJNaj7Ylx6HBQt4J14c8PK21i8NaBSrpl638JLHtWICmbc2NuE5YMW?=
 =?us-ascii?Q?m/UDUagS7Ewi6bqks4mACsTRfaMIMiZhMljNT/yFREbLTS9FJr1d?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cdacb66-5fd1-47c6-925a-08df4ed3bb1c
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:18:59.6986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gfKn9KVLkvyralOkxTU57pZQDVxtaV9H3fYJFtGbo9ecTV500fSPVMIfmhTRwg/NJA1o20gU0ke3IZd4SJQwxyFPmf3mIN6AsRQ5UeMhLuUSjXayoO+ktJDHgH7NN/M3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7903
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_031907_678277_FC3295A8 
X-CRM114-Status: GOOD (  20.05  )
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

On Fri, Nov 27, 2026 at 03:22:37PM +0100, Miquel Raynal wrote:
> The controller programs the dummy phase in clock cycles, but the driver
> converts the legacy dummy byte count into cycles. Advertise the
> dummy_cycles capability and use op->dummy.ncycles directly.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Test on imx6ull-14x14 evk board with one 4 bit spi-nor with the following params:
So: 
Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>


root@imx6ul7d:~# cat /sys/kernel/debug/spi-nor/spi4.0/params
name            n25q256a
id              20 ba 19 10 40 00
size            32.0 MiB
write size      1
page size       256
address nbytes  4
flags           4B_OPCODES | HAS_4BAIT | HAS_LOCK | SOFT_RESET

> ---
>  drivers/spi/spi-fsl-qspi.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/spi/spi-fsl-qspi.c b/drivers/spi/spi-fsl-qspi.c
> index d2c2090442f8..383915b3ed41 100644
> --- a/drivers/spi/spi-fsl-qspi.c
> +++ b/drivers/spi/spi-fsl-qspi.c
> @@ -399,7 +399,7 @@ static bool fsl_qspi_supports_op(struct spi_mem *mem,
>  	if (op->addr.nbytes)
>  		ret |= fsl_qspi_check_buswidth(q, op->addr.buswidth);
>  
> -	if (op->dummy.nbytes)
> +	if (op->dummy.ncycles)
>  		ret |= fsl_qspi_check_buswidth(q, op->dummy.buswidth);
>  
>  	if (op->data.nbytes)
> @@ -413,13 +413,12 @@ static bool fsl_qspi_supports_op(struct spi_mem *mem,
>  	 * to fit into a single LUT entry.
>  	 */
>  	if (op->addr.nbytes +
> -	   (op->dummy.nbytes ? 1:0) +
> +	   (op->dummy.ncycles ? 1:0) +
>  	   (op->data.nbytes ? 1:0) > 6)
>  		return false;
>  
>  	/* Max 64 dummy clock cycles supported */
> -	if (op->dummy.nbytes &&
> -	    (op->dummy.nbytes * 8 / op->dummy.buswidth > 64))
> +	if (op->dummy.ncycles > 64)
>  		return false;
>  
>  	/* Max data length, check controller limits and alignment */
> @@ -460,11 +459,10 @@ static void fsl_qspi_prepare_lut(struct fsl_qspi *q,
>  		lutidx++;
>  	}
>  
> -	if (op->dummy.nbytes) {
> +	if (op->dummy.ncycles) {
>  		lutval[lutidx / 2] |= LUT_DEF(lutidx, LUT_DUMMY,
>  					      LUT_PAD(op->dummy.buswidth),
> -					      op->dummy.nbytes * 8 /
> -					      op->dummy.buswidth);
> +					      op->dummy.ncycles);
>  		lutidx++;
>  	}
>  
> @@ -872,6 +870,7 @@ static const struct spi_controller_mem_ops fsl_qspi_mem_ops = {
>  
>  static const struct spi_controller_mem_caps fsl_qspi_mem_caps = {
>  	.per_op_freq = true,
> +	.dummy_cycles = true,
>  };
>  
>  static void fsl_qspi_disable(void *data)
> 
> -- 
> 2.56.0
> 

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
