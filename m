Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B42606A327
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 12:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qmVm4dKT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YB5HcAY9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=64bSWRk5gaQVGkaxqVUTuRnnRHcQPBVyqDUpMt6vwao=; b=qmVm4dKT13Z0Sf8CT9RyTPa9JH
	v4FKPOBI+udVOW65o1SY9eVgIfgxU5DXV72SVlsfD0YKidVzEOE8JkVK+KpsSVdIaTjz+zoy7irgk
	YfJa+508Fr/WC12ZcZxFp0MWouwwVVIs8yAXN+PpBisbd54XDH5KC9kaRh2MzDglDwxr602007VLi
	+sIdrNISo3pRHlcCMzkXxWeRzWZyJ7t2+bpixI2G5Dvj1OaA14IbautVsYvE+SSpV/xf4DlQjG0Tv
	PMxYDTp7MB+EgRcmnvK0rsCblSiMsikS0CMCCBi5CHh3fgTbPBo4revbRPyiYfKojfb9j60JHMf9w
	XQUzUzlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0pt-00000004XcY-3UW6;
	Mon, 30 Nov 2026 12:50:25 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0pl-00000004Xbd-1MxX;
	Mon, 30 Nov 2026 12:50:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzGKoBlEPhhuLlkvkXozwfRLJD5r0WpmKngylgY1XAMoiE4PVwom7poW36lKk9eHEO9xIw/fMGLQixw7O+dRfvMY1C8Bh2LSKH5SHXLU/amDs2JiGrc+w8LAka2W6Eridm+6tKs0Rm+uo49C19SO/Dir489bv7z+/d6rLn1YW4GVhg1yuQEqyZO0LcMGviEkHd4EX2feASK4wD3ZxV47PlVV8dIk3xIjQG88lgHmfpmILyFV9ZigSUMOVNuBDJ+qE4aMmJMujRz5b4C8RoQWs3+S6gfGKA20e8xLnkrg2VwRqVSgQYdfdG7FRmfKX4hzvP2ouKkWysOSn2HZgvRnOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q5RycL2ieU1luPUm3i0Bbkt1xihiW1PFDfZq4P72/Lc=;
 b=iy9upkp6Gy0vJ4x7dqCXBAN8zPqckKfv0JYVm2nGel5V3rONoGwii6l/5bXrJv/VwhOEie06vATQDRJVG17sMQMRl0uh8YYcnrVGpKzwydFzUYMajtrK3IW0blxLSzVn47jCPuh+/eKprsWYVL8x6Cife0emtane70XeUAK+LQ1rtDqODuEKk2ZrIIYu03NUhFxGWiwRUdtOPtccz9lXESXL42EMcrqZHqLxFq/92DN5ovP7djwQMEzjxFWJemcGa/P2AEQbjtvnE79C8wvoLU83QiDQRez5/R0E7Xu+/VwuDXr2fHUjU91zJH2Q2USZCSd83v+BzNmppNFrd81n5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q5RycL2ieU1luPUm3i0Bbkt1xihiW1PFDfZq4P72/Lc=;
 b=YB5HcAY9I/mknTIX2o35V8kzAK5Mh92PCpWoEjCecWYv631tGNWjmO68dMBE2tPpe6T11/MRaJMYPn+WlvgsYvyPSDAHx1hvcuVhQKDtcFJQP5nCm+WyQN41lD2XK0K9ZmZoiqwLIjI+KdJYyihhlgfoGzbatdxmJPRRU0kQHkwodQBjgCZ+Swo8j1Bfhisr841liBfxvzMmxL604oZUItJdHYymcCdNQSRzBspu360dXDc0lLxudUKIK7DfDajIZCwA6g65f48Bke3xOGKzlB/QXlMMidl8vb1WJbgPynionmXM4FgU3C3UEaj4tUEy5YY4CrcJVHRBciWQ5relCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by AM0PR04MB7108.eurprd04.prod.outlook.com
 (2603:10a6:208:19e::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:50:10 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:50:10 +0000
Date: Mon, 30 Nov 2026 20:55:19 +0800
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
Subject: Re: [PATCH RFC v2 19/35] spi: nxp-fspi: Reject mixed DTR modes
Message-ID: <20261130125519.3jjrli4fkrnvt5qw@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-19-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237658@kernel.org>
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-237658@kernel.org>
X-ClientProxiedBy: SI1PR02CA0004.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::12) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|AM0PR04MB7108:EE_
X-MS-Office365-Filtering-Correlation-Id: 69cd02ca-a295-490b-1de1-08df4ee0777b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|19092799006|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: z6BvZnihK+nqKN+R+lNZTTsgnA8puNYEd9+vfc1IAer70SMweMhHBEt3MlT3I47UVJnzRXvLcgYJARBWHp86i7p8icNt4F6lnjbRVHH/wVxGBvLyJ8AkZ167oWSqqS+3GKV/WiuoluByGvDLId2HTezL82Cq6TH8x0ss7sssA2fhJGo4boiLecWeOhSIV2fTIs31vEyIszLrulLVabEwTsZew//vVjTzpoVzhVR89ILSIwY9MAD0JIGv8LehWM6KxPgvwIleBGuZTNCL+cJN+rc4uaQT7yM5y09X5mU0gykXQcW3stKpz6v2MLXxp5FDtGuhmmrIyufgbQrDXsse2C0BAbAIyvGrL+1HHf202QHgTRasBpM4xnPq872UVFHrVCvMz2fhJ+mUx/8CnJpl3n89YMklnFyL+173gri4j/nI190XHe5yhS7VGOs6eoNJrjqO18TcNPddDyEU9ZrXjZVhRR3+R6ngC98RqGQx8kBwGLm91zMf7CWH+7LzuOJRQhYurUXALHis/Kfv0HutlItirLxceJT4vp+N1BiVO1c1XM48JBDrhoBy98ZOi/t4Q+D6+Whhsa9Hu8SdKottzteyiPt6KDFw3EP6vgu96wk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MEVoZEdXajlCODkzV0Z3MXBJSmxmQmNQSno5cWZ0TU9TYTkwaGJoQjlSNlF2?=
 =?utf-8?B?QnRLcmVNUktXdnZ6dnFFNlB3U0lWYnhyYmluaWcwZmNTR2YrNnlEaWVTMTZH?=
 =?utf-8?B?NjJpNlRneHdmb2RPWDlTL0h5YmVCcmtzVmUzRWVGN3hERVV5dGR5YXJtWWNy?=
 =?utf-8?B?c3NtNlpEU3BJNy82aURHcnBvMlBpNVlkQ2VxYTV4NnpRZFhMZ1M4cXJRVXIw?=
 =?utf-8?B?UFdxTW9PRUhscE0ydm5CSm82d2VVK1F1L3dZRDlyU3pqRUR3Y0xxZkk3TW56?=
 =?utf-8?B?SjBhYXNVVHRuOEJnSDBjTk9EOTVuaXFydnl3NHZ1RmJCNmFkM3puK1RvWWV3?=
 =?utf-8?B?ZWZGNHlDNm5IWU9ybHNUSTBWQ0YvQzU3NXFHbDdBYzBEVmErR2lEU09OMmM0?=
 =?utf-8?B?eXVhN1dvMGd3WW1vNWxndVYxMkRYajAxYURDY3V2UlJMTFZMVkdwWG1tMFZC?=
 =?utf-8?B?OTFiQjdYdUVnUGRIRWVLVHBjMXM2Y2ZSN29VTnh5aU54M3NuSU5CVXZIbG5R?=
 =?utf-8?B?NCtRRG1pSktwQVNGTmVkV1JFakxFQlpQd3k1VTROek5aYVFxZDZQNnhJZHRR?=
 =?utf-8?B?cTJRbUVlTEkzdExyU3V0TW84b2IxSWh2TlRmTzZMV2tmR083Q0pUdmxjRnBF?=
 =?utf-8?B?aXlpN2tGMW8wbFMyS3pXUVRWNDdBMnlGOGxJUHpLbHp5Y3FFaklPeTBmNFJV?=
 =?utf-8?B?NjU1WHk5V2NxUG5jSEg1UFhEK09md25jV1FjSU1YMldYK0xCeEVNM0VxMS93?=
 =?utf-8?B?dGhkM0krcWpXNDJMS1Vham5VWkgvMllwaXc1UVNVZGlsUGxobnNMaDJLNW1K?=
 =?utf-8?B?REpEU2NONGo4dWUwQnNESit5QWpnRE5zeEZLTTJLU0orNmJZTkI3VkM0dGRW?=
 =?utf-8?B?TGMrU3NCMkplaWRBVHBCUFpWRllTSmIwN1o3ZTlGRmMxYmlRVHdlRkx1Qy9H?=
 =?utf-8?B?OXBJWU0vdnJNZnNxNFNlNEJVRG5sSVExT2JtbThRMzBqMHpMck5wL3kwTzlW?=
 =?utf-8?B?Qng3d1VKRnlRYnVaLzlVNitvcnErWGtPdk9TNHJDZnBBNGR6MUR5T0VNc1Vo?=
 =?utf-8?B?dFVBZUhQZjB0M1U1Y2pMQTVWY28ydkpWQVJyeThlZ1VCTTZ0VnF0WVQydVY2?=
 =?utf-8?B?UTNEVU9TWDlIcm9OeGo5aFBRQ1prcThwZmtjSUVhMENCZ3FoemNucUdwQzh5?=
 =?utf-8?B?YmRZTnZ2U0I5cllaRGcxS0RMcmRCUERCVm8veVpibXRhVkpZMTV2V2JGd0kx?=
 =?utf-8?B?R1BEeUFwcU4zUWRwTi9icUpqVXQ1TFRLL1JKOFlEY0VzTjZUUXBEQ3BRcG1a?=
 =?utf-8?B?ekRyRG8zVGRvTStLbHhCR3htUlNTbjNyeXhSdVdkZm9aZUtHUHdteXV3YWhx?=
 =?utf-8?B?MnV2RjNmKzBQK214cnc2NTQwM2Zxa2R5WmxDZ3F5WXVndUIvMytBRGRVRVBy?=
 =?utf-8?B?WTdEbFM0RGlmV0RMdEJiQ3dyb3VLWk1nVkJNMXQ5Y2lDYW9DTUh3emkwTER3?=
 =?utf-8?B?bzBML1hxOVhIYjh2RGw0Nm16aUwxUVpROFJqQUNKa1JaNURhdWhQNVJsaW9L?=
 =?utf-8?B?eE9kaURKc01jNDdkK1ozakZiemRZTDdPRHkwandOK242N1ZUeGJTUDR4cmVN?=
 =?utf-8?B?MGY3WFlMNWF5Qjg3L3ZoZlk2Rk5PUnpwM3VCRmc3ekZIUzBQWHNIZmtWT2lR?=
 =?utf-8?B?cmJUSjZPK1dPTEc1VjJUY0p1Q3oxcFhaaHdtdGJzUmpXdmx4Z3RRL082eXJS?=
 =?utf-8?B?UVIvdTBqektUa1l0U3pleDJsM2VnVENrTGJnRzRCTTZRSUZxeXU1ZlRXNmRh?=
 =?utf-8?B?c2VtdDlHbHI5Nm1HNkQ3dDlyWmQzSjlObU9aKzVZbVN6UXhaaGRlL1lISjlj?=
 =?utf-8?B?TzJqdTd0dDI5ckhUUlRkUDJhZ1VEeWRIRWVWWTI1cGZUQno0TTBNVGRJVTZO?=
 =?utf-8?B?Nk9yUGJYZ3ZjVTVUWmtMOHRlU0E4RUtkNnJXbk52YVB1TUk4N0JOQnVzMG8v?=
 =?utf-8?B?aVNHQmU1ZEJCRmQ0RWdpTjY3NEtPb2llcTZSVGxVbWFrMUNkRUJ6Q1FPc3pj?=
 =?utf-8?B?MFpuQXRkOUlOU0NLUklYS2pGZ3o5Z3U1QWU2T0g3cWVQVzdGSVp2aWduNk5F?=
 =?utf-8?B?aHBPV2pJblZ2MjFmN2tnTmRtRlhXalVncWZ6YUZFZFNyYkcyM1I5VVNvT1FH?=
 =?utf-8?B?eC9zRENvYTVVZWNrTXFXQVBCOVB3QmhDd0Q0V3RvbFdCYlZhSDhIOTcrMy80?=
 =?utf-8?B?Y0ZaVTlMZzNYcndmVlYrTlR6SWNFRmYzbEJRQ0NqM3Iwczg5WUN5TGJlcHpD?=
 =?utf-8?B?VWtNWWVvYVU1cnBVM0Z3VjNta2ZyQXFxNVNMT0NjZ1lybm14dG9iOWRtL3RX?=
 =?utf-8?Q?6cximkNmqw5Abu8BdcidIn6ZCh8RwWHRQwPdF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69cd02ca-a295-490b-1de1-08df4ee0777b
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:50:09.9193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w1UZft4vbS/k79EXM33h2SpXgNxuVkBFpzR5jYTpV81zoVo/Y1w93zaD4vuVTWkCbfW9tGuBqvh51mZHJG3MkxKYtQDvKr3HFJybwGXhO8lvg75YPydJO8JIDj9TqQuV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7108
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045017_380217_DC34E2A6 
X-CRM114-Status: GOOD (  21.76  )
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDM6MDA6NDVQTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01l
ZGl1bV0gc3BpOiBueHAtZnNwaTogbWlzc2luZyBkdW1teS5kdHIgY2hlY2sgaW4KPiAgIG54cF9m
c3BpX3N1cHBvcnRzX29wKCkKPiAtLQo+IAo+IGNvbW1pdCBkMTdlNzNjZDEzNjkyZmM5YWU5MmNi
ZDExNzZlZmU1NmVhNTk2ODI5Cj4gQXV0aG9yOiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFs
QGJvb3RsaW4uY29tPgo+IAo+IHNwaTogbnhwLWZzcGk6IFJlamVjdCBtaXhlZCBEVFIgbW9kZXMK
PiAKPiBUaGlzIGNvbW1pdCBhZGRzIGNoZWNrcyBpbiBueHBfZnNwaV9zdXBwb3J0c19vcCgpIHRv
IHJlamVjdCBzcGktbWVtCj4gb3BlcmF0aW9ucyB0aGF0IG1peCBTRFIgYW5kIERUUiBwaGFzZXMu
Cj4gCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9zcGkvc3BpLW54cC1mc3BpLmMgYi9kcml2ZXJz
L3NwaS9zcGktbnhwLWZzcGkuYwo+ID4gaW5kZXggZTZmZGRlZDY3YTAwZS4uMDQ5OTkzNjlkZDFi
ZCAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvc3BpL3NwaS1ueHAtZnNwaS5jCj4gPiArKysgYi9k
cml2ZXJzL3NwaS9zcGktbnhwLWZzcGkuYwo+ID4gQEAgLTUzNiw4ICs1MzYsMTggQEAgc3RhdGlj
IGJvb2wgbnhwX2ZzcGlfc3VwcG9ydHNfb3Aoc3RydWN0IHNwaV9tZW0gKm1lbSwKPiA+ICAJCQkJ
IGNvbnN0IHN0cnVjdCBzcGlfbWVtX29wICpvcCkKPiA+ICB7Cj4gPiAgCXN0cnVjdCBueHBfZnNw
aSAqZiA9IHNwaV9jb250cm9sbGVyX2dldF9kZXZkYXRhKG1lbS0+c3BpLT5jb250cm9sbGVyKTsK
PiA+ICsJYm9vbCBhbGxfdHJ1ZSwgYWxsX2ZhbHNlOwo+ID4gIAlpbnQgcmV0Owo+ID4gIAo+ID4g
KwlhbGxfdHJ1ZSA9IG9wLT5jbWQuZHRyICYmCj4gPiArCQkgICAoIW9wLT5hZGRyLm5ieXRlcyB8
fCBvcC0+YWRkci5kdHIpICYmCj4gPiArCQkgICAoIW9wLT5kYXRhLm5ieXRlcyB8fCBvcC0+ZGF0
YS5kdHIpOwo+ID4gKwo+ID4gKwlhbGxfZmFsc2UgPSAhb3AtPmNtZC5kdHIgJiYgIW9wLT5hZGRy
LmR0ciAmJiAhb3AtPmRhdGEuZHRyOwo+ID4gKwo+ID4gKwlpZiAoIWFsbF90cnVlICYmICFhbGxf
ZmFsc2UpCj4gPiArCQlyZXR1cm4gZmFsc2U7Cj4gCj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gU2hv
dWxkIGFsbF90cnVlIGFuZCBhbGxfZmFsc2UgYWxzbyBjaGVjayBvcC0+ZHVtbXkuZHRyIHdoZW4K
PiBvcC0+ZHVtbXkubmN5Y2xlcyBpcyBub24temVybz8KPiAKPiBCZWNhdXNlIG54cF9mc3BpX21l
bV9jYXBzIHNldHMgZHVtbXlfY3ljbGVzID0gdHJ1ZSwKPiBzcGlfbWVtX2NvbnZlcnRfZHVtbXko
KSBjb252ZXJ0cyBvcC0+ZHVtbXkubmJ5dGVzIHRvIG9wLT5kdW1teS5uY3ljbGVzIGFuZAo+IGNs
ZWFycyBvcC0+ZHVtbXkubmJ5dGVzIGJlZm9yZSBueHBfZnNwaV9zdXBwb3J0c19vcCgpIGFuZAo+
IHNwaV9tZW1fZGVmYXVsdF9zdXBwb3J0c19vcCgpIHJ1bi4gIFNpbmNlIHNwaV9tZW1fZGVmYXVs
dF9zdXBwb3J0c19vcCgpCj4gb25seSBjaGVja3Mgb3AtPmR1bW15Lm5ieXRlcywgYW4gb3BlcmF0
aW9uIHdob3NlIGR1bW15IHBoYXNlIGhhcyBhCj4gZGlmZmVyZW50IERUUiBzZXR0aW5nIGZyb20g
dGhlIGNvbW1hbmQsIGFkZHJlc3MsIGFuZCBkYXRhIHBoYXNlcyBwYXNzZXMKPiB2YWxpZGF0aW9u
Lgo+IAo+IFVubGlrZSBvdGhlciBkcml2ZXJzIHRoYXQgaWdub3JlIG9wLT5kdW1teS5kdHIgb25j
ZSBkdW1teSBieXRlcyBhcmUKPiBjb252ZXJ0ZWQgdG8gY3ljbGVzLCB0aGlzIGRyaXZlciBzdGls
bCB1c2VzIG9wLT5kdW1teS5kdHIgdG8gcHJvZ3JhbSB0aGUKPiBMVVQgYW5kIHRvIHNlbGVjdCB0
aGUgY29udHJvbGxlciBEVFIgbW9kZSBhbmQgY2xvY2sgcmF0ZToKPiAKPiBkcml2ZXJzL3NwaS9z
cGktbnhwLWZzcGkuYzpueHBfZnNwaV9wcmVwYXJlX2x1dCgpIHsKPiAgICAgLi4uCj4gCWlmIChv
cC0+ZHVtbXkubmN5Y2xlcykgewo+IAkJbHV0dmFsW2x1dGlkeCAvIDJdIHw9IExVVF9ERUYobHV0
aWR4LCBvcC0+ZHVtbXkuZHRyID8gTFVUX0RVTU1ZX0REUiA6IExVVF9EVU1NWSwKPiAgICAgLi4u
Cj4gfQo+IAo+IGRyaXZlcnMvc3BpL3NwaS1ueHAtZnNwaS5jOm54cF9mc3BpX3NlbGVjdF9tZW0o
KSB7Cj4gICAgIC4uLgo+IAkvKiBmbGV4c3BpIG9ubHkgc3VwcG9ydCBvbmUgRFRSIG1vZGU6IDhE
LThELThEICovCj4gCWJvb2wgb3BfaXNfZHRyID0gb3AtPmNtZC5kdHIgJiYgb3AtPmFkZHIuZHRy
ICYmIG9wLT5kdW1teS5kdHIgJiYgb3AtPmRhdGEuZHRyOwo+ICAgICAuLi4KPiB9Cj4gCj4gQWxz
byBub3RlIHRoYXQgYWxsX3RydWUgcGVybWl0cyBlbXB0eSBhZGRyIG9yIGRhdGEgcGhhc2VzIHRv
IGhhdmUgLmR0cgo+IHNldCB0byBmYWxzZSwgd2hlcmVhcyBvcF9pc19kdHIgaW4gbnhwX2ZzcGlf
c2VsZWN0X21lbSgpIHJlcXVpcmVzIGFsbCBmb3VyCj4gLmR0ciBmaWVsZHMgdG8gYmUgdHJ1ZSB1
bmNvbmRpdGlvbmFsbHkuCgpXaGV0aGVyIGFkZCBkdW1teS5kdHIgaGVyZSBvciBub3QgZG8gbm90
IGltcGFjdCB0aGUgd2hvbGUgbG9naWMuCkJ1dCBqdXN0IGFzIFNhc2hpa28gcG9pbnRlZCBvdXQs
IGFkZCBkdW1teS5kdHIgaGVyZSBhbGlnbiB0aGUgbG9naWMgb2Ygb3BfaXNfZHRyCmluIG54cF9m
c3BpX3NlbGVjdF9tZW0oKSwgc2VlbXMgYmV0dGVyLgoKUmVnYXJkcwpIYWlibyBDaGVuCj4gCj4g
LS0gCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMTI3LW1hY3Jvbml4LXVwc3RyZWFtaW5nLXNwaS1tZW0tY3ljbGVzLXYyLTAtNWM5M2Y1
ZTVkNjMwQGJvb3RsaW4uY29tP3BhcnQ9MTkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxp
c3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQv
Cg==
