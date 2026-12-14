Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A6F606A32F
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 22:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=puVrWEmA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wzXqiyvh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BZQFcEy8ok8/Z2HHZyOp0Y/9P45oeyBTL2+xnfHA6C4=; b=puVrWEmAyWKkfidiLmsIJeESiB
	KdiHWHeK0J1K7dc8eYlMtrkmCXuWh1DLha3eP326AkCFZTpsXEGfo9ygWB5jhAzRiQc9NGNEnnG39
	U2KCGA3iKzoIEuAKoK+Ox0dzCix7iMUroruo7hCfJQyOautfqioDxh8Jl8vehS1ZSCStr44tEu0iA
	RaAGJX6cydYjOJCDR6WELN5xyVYyo4gJo0mLtoUnYLrD5KtFdJdLubda36ArKDGI52ob1GO8yOk57
	6+5Of31ScbVjq+vlndB//U/Nh/aATU3eFafcOI7WdtE7GoDnFyW6kTG45ienf0F3nm95nr0wMVGlz
	DOMD5a5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEbL-000000093nS-25il;
	Mon, 14 Dec 2026 22:32:59 +0000
Received: from mail-northeuropeazon11012031.outbound.protection.outlook.com ([52.101.66.31] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEbH-000000093lV-2UyN
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 22:32:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hXbjuWaVuBJfJDmIO6zJMPdxFMzcUhM4/XWkKBkCB+Ahu9yeNT4iwhjShvqwSpZ89Ui5C+Daba7ZV881tcIu1BZGow8MoJnJg/YDTgxdd4IIPDfiuqiBS6SnGHDFWhrfcwqvsfN5EUEZSuApcb9E1ffbm8QFA+Nc5kOoci186yrIuhH7g8lS1g2FdDOtDdJrEBpsfuGN+l/65k9sJ015i+Kd/SsWfwPZp8goiep6Z61l9ttu+ga13uLoFuT2DAl3+5WUmRl/LWok8bJ//rnehJoNxKJnP9fzXOj7LwfSOaY3x/bWNOWkoNg9GSmITWVDg+pvkXCgw8VS6gz/pzdaag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mSMGN8BXY+w/bNctOhdxDnXxFantaD+yyZFSfAWooFs=;
 b=yQMa+1+WYg4BV3U6f8oq7Q2A3TQA6+rvlo15IK9rWAOM3nnfO0brUJkcUZBlJfWhl62QhubpwwFE9rMCbhjtjX0URqZF1vgXy0SF1l/1N1mw4belk++k7yGE3/GMUd2T4+RcIVyObw+r8kXT0GSr9oVOrDNR9B36LAFz3LjFlfafA3LS2gzzh1XkL/1hmNhwYGRMzI/6K2FRQhUHcBHgJY01gd4iiM0oTP/LQcOLeaUMVKPPQ+X/cloZW97yLRZlT+KTGzohoTJ5EmwldzoOhgRuuM4PPqjpF+ShfJ/JtkMGjMuDuWvF/nK52A2DY+HIusjuUYFASvfJkhvrT+bLxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mSMGN8BXY+w/bNctOhdxDnXxFantaD+yyZFSfAWooFs=;
 b=wzXqiyvhTRkKOJWSJn3YoG62jdUTioaG5501nXD0NFWZDKYEELs57jXD0Mrey0TQT/bWt7u+bB2zLM/tjxAV5Ft5zGkVB6aajTmQwksToEZNstF5nvl8IwV1GHkJdvVaDEIpnP7YLUC6PmOo4QvTKAtP9cNsxhOwkTjsMtwfanPP+ZBsejEzOVz2ND5TXbQEttrvWJB2VBTSGuKwla8+S+jvR78KtHQ5ZzXEOQKhZn/saVhX0HZaQUcw/bRq61WCyNID4pGEgBdkf7IMPJI2VPuUKGf3cgCE5Abwr0oDKgk4W2iyfIqEfTzuEtUT+zU3UcJAHpXET96IupkMEST/kQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB984593.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 22:32:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 22:32:50 +0000
Date: Mon, 14 Dec 2026 17:32:43 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>, dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 1/3] dmaengine: bam_dma: move the control-word flag
 into a vendor range
Message-ID: <ayBui13wKJbfgrCQ@lizhi-Precision-Tower-5810>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
 <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
Content-Disposition: inline
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
X-ClientProxiedBy: CPCP307CA0007.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB984593:EE_
X-MS-PublicTrafficType: Email
client-request-id: c1a66c05-72eb-412c-8d9f-b12765c8cb9f
request-id: 0569c19a-0670-408a-9a78-08df5a322f98
X-MS-Office365-Filtering-Correlation-Id: 0569c19a-0670-408a-9a78-08df5a322f98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|4143699003|11063799006|56012099006|22082099003|18002099003|261026121527099003|261022105027099003|261021135927099003|261021123027099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: LLUHc/822CkVGCJyxHoBBfNhdBHZFv3qiPt1HoccQZi7gZ4cIn9ALR0VCfBOHEnU5ta2stxGafJq2yJnWroJ0cb1nMPQV3WAZJ9Vdatt6UN0fqioy9EbyEyXIJLEYm+cuFdBGxcqVEWJpdH7PPqq7fZgA1OTqiThIG+8IFkdP/QH2B15k8oOo7jTIX/gTXjbDhWKgRz/RHjAmrbX1IGw4op6VpaZI/R9j8kWHtcwjIarwuKdQe8+vkaVNzk6fgSE+F7TXGJs43e5gnrXihM0T4qWXdo6QH/Khal+kfIgt3IT9dW0vbwyqlB+v1hlAN1847ntccWOhhbvCjW4PJHeGN8Pp+iVerYVwmhIZ124dmh4k48kosIXM9G1ZwgG6RgDb7Js+NaaNN/BdCIvdqetUgDN7PVjOh+f2EXXGpJdgvGOps06/6td4fSS9+uNxEsc50ME+o8N+9Aq4qXUXoMqC0mIZk1ABjYkCIKezz68nvnnDmcSZxHg6EH/SdNweuQI9H1Qw05ctFvIKTVXqPbraDPSiAZmzmov/IXE87oXBd2/NHvlMLQMgPP8L/caXj0k7MQ2ySxo56ZXswhR0ivjMuHvLN1pizWQ7uQJgQXiZmNcObrREnwsGGEHIDTmja9OspItU/vMXUG2WS2Fzsg9qKGv9TUfasQLNS3g1LijnCM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ObnKUG39XrStILvQhL14hVb9Suwu+k/C1cGjnxCpBSyQ5cFEA3tsrFPTavcF?=
 =?us-ascii?Q?OvoUmNsVEY5mNAlG34jDJ7kWhBGw5Xj2gP36Yx95VcmAln/lq/3uIDYeWMOo?=
 =?us-ascii?Q?Qp3xEPev5QC+9Q4d8fUU3ZYha+5yQH1BsM1rVe5Rn7GymILsjsqs6AjZ5YDx?=
 =?us-ascii?Q?5CoCGj9OI3RW7KhamdKqGK9zv5SHkSxtsdApj6ZQxD+TtU6IVGLxwSTdTi25?=
 =?us-ascii?Q?1irfhW7N2DRbkHusHE832ex6vfes64IO3n/6kFmFVeLvKfmEu9wA5gMi+XlO?=
 =?us-ascii?Q?nebnxVDbx+TVOnRhU0RJpcRmWGCA6XpKqlpecEo1usceFT0RgXNz7QsMxBs9?=
 =?us-ascii?Q?53f6AHrDXefcdCxvyAYGZSKieiAJohQVzHXjVVjAVTha/we0JQ9/+DkoEqSl?=
 =?us-ascii?Q?WVaU1ECCf2u0dojZGFuW/NT5UDzc3luapvojwv0ao8bQCX7mj6txVkKBgUxQ?=
 =?us-ascii?Q?ntPE0XiZ4jjWIxVXsKS8TwATGYbAEwum06B97cwoIEgrOQpSHfo4P1nfN9Ms?=
 =?us-ascii?Q?DB7GQzLuOhKEMmGecZ6RjxXGXc8pIFaAcOq12VL16NP2R1gaskVQkG8k/uWe?=
 =?us-ascii?Q?8rMEvO9i4+uEbF+umfGRuim0xfLOafGunhdBO+98yvJkJhWqmy1sEqySwKrp?=
 =?us-ascii?Q?tcJkuRbNF7FTEusS6/8Btl/j80abVVCYCwc9xd9xHEdLwY2E7kaC2WJ+Y2Yi?=
 =?us-ascii?Q?CcSdNy9SOGAcbY8v/HDsVEuJfPlnuH0XiscpGO2EHPfengey2gxIahZkIo0W?=
 =?us-ascii?Q?TkccGQBW118F6Q5k1q/qpGLT2y7lIM/NIhPfyWUNb7xR1CeP5DspiYEio/P5?=
 =?us-ascii?Q?17I+EGYukEANVfaZSG5DZUG3gOJ9YCvBuYCA/c62sLjsuJoQUb+/hF8wD21G?=
 =?us-ascii?Q?ePU8y8nLMsCaLjjU1IaB3Zr2+6cMi/jU68MXChYPQUnb+hxeCo18Rmt6aWFM?=
 =?us-ascii?Q?hZ+zc4A/HrIBiqw46y5peXreSZDkzBfqoWBHcjdQ/qVRlEJLTcq6YlrmKwz0?=
 =?us-ascii?Q?FqKJvKF5ysEJLsR4nQ/OeeL9tZ4bJ5jIekeqUssYu4hkndHVm6Rd1TnsdI0E?=
 =?us-ascii?Q?LtWZaMdXtqB7UwG5EOGItf7FrakTtzCM7nF54x5zi/cj5838qO+OreYfUapB?=
 =?us-ascii?Q?HfbSqYjZTlssy6MS30ht6qw+UmccUsBke3VwOi+cO0+3idvsV1x7PY30SthP?=
 =?us-ascii?Q?REfXKU7RnmkwjeSycQNsM0A8s1xoL/R5w4XugNyb2i6Q3dViOSKoSMJQu2ND?=
 =?us-ascii?Q?tXmpeByeFn6UPchTu2q92TgwTFwESqL7KgkXYcjrWUuulKE8KdPrVANYX42Q?=
 =?us-ascii?Q?LIT/QmeWsW+gP0Fr8T2F9B77b0qCiOVieMdUqEZBVcyMeT+8qaw70aWeEDFl?=
 =?us-ascii?Q?x0N3ItYPqUuWbGjZXwNRCHOR3gGdLLAtfW/2vVjISPJW7o3FOVkGyJ0wvV+8?=
 =?us-ascii?Q?sh/38I3RznL3YILbMy+JqfizFfmOtE4xAYx9Ul2kLggkTK1UIxta1B4w8OK+?=
 =?us-ascii?Q?xujotDJU2Dx5r4UPFhdW77RqRZ/4AWBuBAaTQifGdDeP5eQhk0875RvK2zJJ?=
 =?us-ascii?Q?/Bg25L5XqhTl03pvkqXxQe9bbMEue2oh5mosDNKSujUbrv13tP4q5CUOUsux?=
 =?us-ascii?Q?g/HLYx4PnJ5wBrvATYHDrZjqh2WU2BUV8WhWNOSRJfjGg98EP1RvcSkkc5vP?=
 =?us-ascii?Q?OiK2sldTwwg4pxJh2BFxY3NRUSFbBkCdnjuyptLIG9arAP3l2CKvHlSlX8Pu?=
 =?us-ascii?Q?hWR3iAFXCWhLFIDatdhlI1oNKrJ/lEUQzj9F8JLt1qV6KHOdivNv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0569c19a-0670-408a-9a78-08df5a322f98
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:32:50.7070
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kAy7anSiAXiSetdXzJkeKb0n3fMR9mlHlyfWCAJsHO+bBdPmwqdU3LqMU+dHFY2drtpivoNx3xRbdWUqi4CIb9hsQXmuBWGYT3K85TN8kLJRf6ZmiCXHgi1YvFaAGURt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB984593
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_143255_674714_71DE1776 
X-CRM114-Status: GOOD (  30.20  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:13:06AM +0300, Nickolay Goppen wrote:
> The bam_dma driver takes preparation flags telling it that the buffers
> passed to the DMA engine API carry control words - BAM command elements
> used for register reads and writes - instead of data to move.  This is
> currently signalled with the generic DMA_PREP_CMD flag, which has a
> single user in the tree (the qpic NAND driver), forcing the whole
> dmaengine API to be aware of a Qualcomm-specific concept.
>
> Add DMA_PREP_VENDOR to enum dma_ctrl_flags to mark the start of the bit
> range reserved for vendor-specific preparation flags, and define the bam
> flag there as BAM_DMA_PREP_CMD in the driver-private header
> include/linux/dma/qcom_bam_dma.h, following the approach used by mxs-dma
> (see include/linux/dma/mxs-dma.h): private control flags are passed
> through dmaengine_prep_slave_sg(), which forwards them unchanged, and
> are interpreted by the controller driver only.
>
> Accept both DMA_PREP_CMD and BAM_DMA_PREP_CMD for now: the qpic NAND
> driver is switched to the new flag next, and the generic flag is dropped
> after that.
>
> No functional change.
>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/qcom/bam_dma.c       |  3 ++-
>  include/linux/dma/qcom_bam_dma.h | 13 +++++++++++++
>  include/linux/dmaengine.h        |  7 +++++++
>  3 files changed, 22 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8..470a6c1e555f 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -28,6 +28,7 @@
>  #include <linux/clk.h>
>  #include <linux/device.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/dma/qcom_bam_dma.h>
>  #include <linux/dmaengine.h>
>  #include <linux/init.h>
>  #include <linux/interrupt.h>
> @@ -712,7 +713,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>  		unsigned int curr_offset = 0;
>
>  		do {
> -			if (flags & DMA_PREP_CMD)
> +			if (flags & (DMA_PREP_CMD | BAM_DMA_PREP_CMD))
>  				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
>
>  			desc->addr = cpu_to_le32(sg_dma_address(sg) +
> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
> index d9d07a9ab313..97e136a8d59a 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -7,6 +7,8 @@
>  #define _QCOM_BAM_DMA_H
>
>  #include <asm/byteorder.h>
> +#include <linux/bits.h>
> +#include <linux/dmaengine.h>
>
>  /*
>   * This data type corresponds to the native Command Element
> @@ -79,4 +81,15 @@ bam_prep_ce(struct bam_cmd_element *bam_ce, u32 addr,
>  {
>  	bam_prep_ce_le32(bam_ce, addr, cmd, cpu_to_le32(data));
>  }
> +
> +/*
> + * The BAM DMA engine, like the mxs DMA engine (see include/linux/dma/
> + * mxs-dma.h), can pass control words to a peripheral instead of moving
> + * data.  These control-word preparation flags are private to the bam_dma
> + * driver: clients pass them to dmaengine_prep_slave_sg(), which forwards
> + * them unchanged, and only the bam_dma driver interprets them.  They are
> + * defined starting from DMA_PREP_VENDOR, the bit at which the generic API
> + * reserves space for controller-specific preparation flags.
> + */
> +#define BAM_DMA_PREP_CMD	DMA_PREP_VENDOR
>  #endif
> diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> index 805668fbe437..74166a8bb289 100644
> --- a/include/linux/dmaengine.h
> +++ b/include/linux/dmaengine.h
> @@ -200,6 +200,11 @@ struct dma_vec {
>   *  transaction is marked with DMA_PREP_REPEAT will cause the new transaction
>   *  to never be processed and stay in the issued queue forever. The flag is
>   *  ignored if the previous transaction is not a repeated transaction.
> + * @DMA_PREP_VENDOR: marks the start of the bit range reserved for
> + *  vendor-specific preparation flags.  A controller driver that needs
> + *  flags interpreted only by itself should define them in its own header,
> + *  starting from this bit; they are passed through
> + *  dmaengine_prep_slave_sg() and friends like the generic flags.
>   */
>  enum dma_ctrl_flags {
>  	DMA_PREP_INTERRUPT = (1 << 0),
> @@ -212,6 +217,8 @@ enum dma_ctrl_flags {
>  	DMA_PREP_CMD = (1 << 7),
>  	DMA_PREP_REPEAT = (1 << 8),
>  	DMA_PREP_LOAD_EOT = (1 << 9),
> +
> +	DMA_PREP_VENDOR = (1 << 24),
>  };
>
>  /**
>
> --
> 2.56.1
>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
