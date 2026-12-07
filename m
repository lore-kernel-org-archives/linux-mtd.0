Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE26606A321
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 15:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WFfckVKx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=T8VLduwt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1xg/FSYqD8u1NfEPO4YQVnE5zjbKi+eURiSZ8UguR0o=; b=WFfckVKxJSg720p7WtOELbpY/B
	hK6HlVmiVUILwVwnS6mArwpJTeFgmNthBNo+nlKmlLW2Er1Ac7DleWBFiSlZYl/gHdjP1MZVkKQFX
	At7zKqNTtU4tYWlT2WInyT+KrVtN4Kbn//+YpAhkUOWf3RfPqzQdJ+xybR38XkdVCTkcHpZdB//qV
	FBZMkx3eSqv8TlLl5eaUvZRocEqHhaHL9FUm22fWr4B8EsYNbvOg+ErOhLYlWhQpUWCWYXZLkoo2L
	pa0baON0khEXpjQGoi2kji/UxHq1vlHZcPndIwx/H/GGNyzHN10MtRu2sHjTTFB7WrqkkXAW+opwd
	ciWAyKUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab3c-00000006JrL-43WQ;
	Mon, 07 Dec 2026 15:55:16 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab3a-00000006Jqu-2Gh0
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 15:55:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oLHXKugvGgr3DJ5vML8yC+9CzaRmLdTjF28GFR4o6Aw/QTMVessrWFdv/MG30GeZrqhNHO5E6Pn0TkWkJb1rTwU6uOR04s/2vFUdUzopD86zMQcDGlJosFXVj2AHixPUFpixVFXNwwFm/oSGatfStnfVyUK6j4FjU4NOA7dTfO+OIV1KjF4CiCvZ1ZQI4wzBFWJxqrozZDdmrYy90BFPg99LWGfCu4vifYZbcuw42S9ICutP6T3RcHlcpRWAmtfhQFOmFzrps+x50aaqvFnrnolwTvvfG8o+q8Y5PBgYmVRXKtRy6PNxUPfvOLBm/sto4DAR/VdmK+zC9VhH9AfrQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qxgQSdO/7ySD4jXYig0kiMytivZjLV/MUvcjAxEwdvQ=;
 b=CGCHTwuhsYEGf/7W/Ve4PhTELgGo/Z+Lm593G5X0CtFB1aA5a9EYPxVl1xrDsDb/sguAncJiKTxQv5MULdMyvc5k5ZWPQXHKFu60407yjuC8Soc0Kbp6zYE4mxs4SeNe/7VTDKM28H3Pe5FcipcUnXvioS3r8T/GziL3KJNaSRWbMypZmFOYkpfXGQkC52Y0TOVoD+T71bFharOAyYQwK5Kbxri78uYuTsfJqtdh2mw8kIgoKy5FaG3MzXNztGkQ+KEMY6JrrDHWOtblALHHByqUbhFQxF/AlDHwu7lHJvUN6lzBFVrGQ+3lSmCGTEMm+8b2eNAceSFmEHWie8cJQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qxgQSdO/7ySD4jXYig0kiMytivZjLV/MUvcjAxEwdvQ=;
 b=T8VLduwtRLlbLu4u8O3lQgA1vkl665SZu7Icd+4rndczn+21nmH+vbJDXY03v5J2T3NyeWv7KkZDgi6ZeArB+sO24anw/O3gnh81PV1RKSrRkY+Hxcr82C0keDYnCXgoMLJnsurC2sR+5GfzcGlUDR1xQuiLSGUgmkjNrtmJOIxtdk5478EPw82q1QPOSvTbX0WXzrbLE5Ld8Jo9iTQ2VyiGWem21Xjbzok4/PVwHhMu6x20/gQx0kKUmhm5ivM6Cx0/+Bfz5gQ+IXXh7TE/cLSloOWX5k9LyXLbgeKGlk6rQRgvu73otcplr9DpQdx0aJ9QSQDYXKvVJMuNJ7/xqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI3PR04MB12633.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:55:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:55:09 +0000
Date: Mon, 7 Dec 2026 09:55:00 -0600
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
Subject: Re: [PATCH v2 1/2] dmaengine: bam_dma: Move control-word flags out
 of the generic API
Message-ID: <axbW1Adpf4_zSb3F@SMW015318>
References: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
 <20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
Content-Disposition: inline
In-Reply-To: <20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
X-ClientProxiedBy: CPCP307CA0008.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::10)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI3PR04MB12633:EE_
X-MS-PublicTrafficType: Email
client-request-id: 59246b77-69d9-4b0f-ba8c-8aa32beead0f
request-id: ef29fc48-7138-4a93-dc55-08df547a7839
X-MS-Office365-Filtering-Correlation-Id: ef29fc48-7138-4a93-dc55-08df547a7839
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|19092799006|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: OSP05VGlbaAfwab2EW0OVtEH3hWG91UhELNeStfDkBTv5iUShX/MbGClI1JiLPSupvrKhQse8yA7f+M8KRjo+aYnSv5PHZ2GSkEc80ffD4GZmkRTPxOOrBm6F0iBtPdA/cciz0VxZ4SHw9mC0BXDq2akARJVfcBcoY08LF4sLf2WE8oopVvA4w4CrTrGaSz8C0xu70f0USqAIDqQ42+oni62Isy50CnZXRxNvlwicRUgFhnYGfUgcK9ncw9B5DhFC0pP+C+oBU2JeUkoRRm3HZJAco1kCpyjjmMSNb56tFa7Km22+lPHJepcvv45hEBjyhB6oBJWH+a8WQVQb24llmPMGoGVTXjtd1T5kS9ADittY0cwKNH23cq2Uj9DZlEUGSfx0Jx8RIREIORcUoEnd6KJKK8t2hntoDD4FPPOhY7+WPKtrA8YEWd6OE9yoXuhRk8PWDvA2DIdCH84yZkGyImISm23KBYmSpMYLcx8WI6XNyLa4zNujaacp5QkvxGSguTTObhpP82W+Eq8xhf/SbqZj90rv6u8Dy0ms2XIFUmRzSjwFoffUVkE4kRi9gF2ZKClRzJSQyI3AUxBY+gRbzeXmJx6ixGQD64CAoHd2HvLfdVpQ/2p3R+VYbf9eBYnz8ZOizpivRiEajS5CKFg6l7Jk/JEYpUHJcZVGJyRKUw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oxtwEHGL4G2lNO9LqzL0uxZ1ew1OVXrqGKGVXdHDu46A2M+VYVLOl8ZfbHy/?=
 =?us-ascii?Q?q9YxG0uVasVrMVdIzepqifAXlH/qQK2whlpAO141iAYrtgEW1O3szTPxPhDe?=
 =?us-ascii?Q?E/gDKcz8SYCM4W112rqHYOFVWvYK9+RYamDIW50qTA2fy5ht0PdmXokg51oi?=
 =?us-ascii?Q?HBJOkO24YR+e4Cgg9bNOs7WeraKin833Mz1OhHuMUaHgbZReJhwFs5Q+VCQj?=
 =?us-ascii?Q?zFVtcwJ02R5eIwFZ2j+I2Bt+4L/uDspNNuOWxcyDpDyBEqd/gcVdOb10lPOi?=
 =?us-ascii?Q?Gtm20AJHQGFjWxiEU9lbMDgC/830FYDfZb/ZVbTPBhCib2aeNQVlUPGm+F0a?=
 =?us-ascii?Q?XdmHc9cEZCCoKURRWvnWmsOtKvufJeGjUJ87efmxGz1BqMkKnqMtd/6vgULC?=
 =?us-ascii?Q?O7n6aBSsfCRpqseELx+9Q3NfsksCrhwFXZygpANek33W5byoJDxfvumRnz5j?=
 =?us-ascii?Q?PHbmwsAUGo1bavq+om1fWSo3PoLqF6BypcFJ62Hl81/1ED5iEA2ykqEY1q7r?=
 =?us-ascii?Q?Ksbqk4/NclPI7zDKNZ+Tl30+LGLjBGryc/akSwP5K0KM6RDmlQbicWeaZNes?=
 =?us-ascii?Q?rvs3Ayk6FDsq/aCahRX4sR2GS8Mgr6v8BkJrt2TQI5VJH7F3UiqP5BNEV6P7?=
 =?us-ascii?Q?r7oVMLLeKiTjU5ObM3b/DLTgnv7hGCuVY1snfQ+24ewOSfOYZ5azdyvwuhf1?=
 =?us-ascii?Q?unLpE97Mw777FB2v3cImDKgrGg3FscxfVUboqOySWb3Ff8lIrUSgY8XF4eV8?=
 =?us-ascii?Q?wVYfthyIJ3hXg82FLGutXUphhgfeB3op5E/Lndyn8y9Wyo2VQCyNNxwDUqhJ?=
 =?us-ascii?Q?k1yzKPi6nftK9dLhkNG/Go+mXDSs9KHnzFEx79nhSYHbvaFHZ8WYCDvCPr5M?=
 =?us-ascii?Q?snDRdhGf/3fSxI7S2yzMT38JqE4jImEqAcOU+peMnZOKvTZNxlsl21u5BAYp?=
 =?us-ascii?Q?D2zGS3oWTauVtd29agEeeApz3QFux/lXaq+cFD741cf5M8iMMQrpOg76TsgI?=
 =?us-ascii?Q?o5SLwaPqseFiEgZfUrc+a4V48IPFOqu44rnxYje86F8Fub8NbRQSP1NCy8CB?=
 =?us-ascii?Q?AjRrJTn8aNTUTuhlmqdaXcO5iriClX4V6nqIVYx1N8BfEFPWFZZW009Kpl3J?=
 =?us-ascii?Q?XkFXbm0jYHT9+g6MaKdtFpZNwMiE+xlqoCKmjvFiiokTEKDOU9ra1VyBCmhu?=
 =?us-ascii?Q?Zkk5tq85pHZQyU0ZD3RhjoB6YYQmPMipeoR+QxrGK5pDD4fQMpHwrqx8CpRG?=
 =?us-ascii?Q?ukByVXvnTqsWNZme7AFDST0UGOldj38U848Doky8+pJzyx10WIE0R2v/DfJQ?=
 =?us-ascii?Q?LC8vouZ7nR9g9mbDJlGNNz2JAHI+KXKB9iJqfCRpFOXOE4ruBx0CkcKDXRUp?=
 =?us-ascii?Q?Qvmc/rHDZ/3LQSzvvVcZ5YGghlOaEe699o/jigI4QmIYmUWkKNXrpZMbyA0r?=
 =?us-ascii?Q?yMu96z7j+XBQHbNO/tKM4gMKsGnFdylCVWkFsQu9Z8s41+SSzvEBxvgSsap9?=
 =?us-ascii?Q?pRtiSfCLiL6dKmCA4GAdwwgw3vUtmP+m2C5JFsjOBkbVGcAFgdArryWanJ1j?=
 =?us-ascii?Q?JnluW+wilCI9/9HlWgTNCmgZh0jgCCophN7rCbHlp1esXKLRFr+jkCzLz9dS?=
 =?us-ascii?Q?vQbs7S54Y3jWl7y0GB/NR/RAwapLVYfvLRK49HCUnPb7dHdUzV2BdYgdmrrI?=
 =?us-ascii?Q?IfvrsLcoauzLszyBaSUo1glJy3XyLho682lLRN09X14p7ut1xMKd9yh/HQrM?=
 =?us-ascii?Q?1FEbQmTSg2TK0kKF/UezWuMnAjDHTzjZk3Vb7F4YqNNS0qPtG/6r?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef29fc48-7138-4a93-dc55-08df547a7839
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:55:09.2359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xwVMVq/7WM45NwrNk5tPDQ6q/ls9bQF5VHFkEaPPmrc/9ZORqQUGOp7RoZyjSPjaZhJgy4WHw8PRIGfsAJd2ElkPi9HgQxmnPl+TvWru+UeEltRMGj2WcjGkZfVKGqHZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR04MB12633
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_075514_728850_E85D5926 
X-CRM114-Status: GOOD (  33.25  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:27:50PM +0300, Nickolay Goppen wrote:
> The bam_dma driver takes preparation flags to tell it that the buffers
> passed to the DMA engine API carry control words - BAM command elements
> used for register reads and writes - instead of data to move. This is
> signalled with the generic DMA_PREP_CMD flag, which has a single user in
> the tree (the qpic NAND driver), forcing the whole dmaengine API to be
> aware of a Qualcomm-specific concept.
>
> Move the flag out of enum dma_ctrl_flags into the driver-private header
> include/linux/dma/qcom_bam_dma.h as BAM_DMA_PREP_CMD, following the
> approach used by mxs-dma (see include/linux/dma/mxs-dma.h): private
> control flags are passed through dmaengine_prep_slave_sg(), which
> forwards them unchanged, and are interpreted by the controller driver
> only. Update the bam_dma and qpic NAND drivers accordingly and drop the
> flag and its documentation from the generic API.
>
> No functional change.
>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  Documentation/driver-api/dmaengine/provider.rst | 10 ----------
>  drivers/dma/qcom/bam_dma.c                      |  3 ++-
>  drivers/mtd/nand/qpic_common.c                  |  5 +++--
>  include/linux/dma/qcom_bam_dma.h                | 12 ++++++++++++
>  include/linux/dmaengine.h                       |  4 ----
>  5 files changed, 17 insertions(+), 17 deletions(-)
>
> diff --git a/Documentation/driver-api/dmaengine/provider.rst b/Documentation/driver-api/dmaengine/provider.rst
> index be47852e5a0f..eb1027d15235 100644
> --- a/Documentation/driver-api/dmaengine/provider.rst
> +++ b/Documentation/driver-api/dmaengine/provider.rst
> @@ -602,16 +602,6 @@ DMA_CTRL_REUSE
>
>    - Terminating the channel
>
> -- DMA_PREP_CMD
> -
> -  - If set, the client driver tells DMA controller that passed data in DMA
> -    API is command data.
> -
> -  - Interpretation of command data is DMA controller specific. It can be
> -    used for issuing commands to other peripherals/register reads/register
> -    writes for which the descriptor should be in different format from
> -    normal data descriptors.
> -
>  - DMA_PREP_REPEAT
>
>    - If set, the transfer will be automatically repeated when it ends until a
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8..7e2cd8261588 100644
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
> +			if (flags & BAM_DMA_PREP_CMD)
>  				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
>
>  			desc->addr = cpu_to_le32(sg_dma_address(sg) +
> diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
> index e97043b866d2..05ce35918f0a 100644
> --- a/drivers/mtd/nand/qpic_common.c
> +++ b/drivers/mtd/nand/qpic_common.c
> @@ -279,7 +279,8 @@ int qcom_prep_bam_dma_desc_cmd(struct qcom_nand_controller *nandc, bool read,
>
>  		if (flags & NAND_BAM_NWD) {
>  			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
> -							  DMA_PREP_FENCE | DMA_PREP_CMD);
> +							  DMA_PREP_FENCE |
> +							  BAM_DMA_PREP_CMD);
>  			if (ret)
>  				return ret;
>  		}
> @@ -574,7 +575,7 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
>
>  		if (bam_txn->cmd_sgl_pos > bam_txn->cmd_sgl_start) {
>  			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
> -							  DMA_PREP_CMD);
> +							  BAM_DMA_PREP_CMD);
>  			if (ret)
>  				goto err_unmap_free_desc;
>  		}
> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
> index d9d07a9ab313..a97ccb790cda 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -7,6 +7,7 @@
>  #define _QCOM_BAM_DMA_H
>
>  #include <asm/byteorder.h>
> +#include <linux/bits.h>
>
>  /*
>   * This data type corresponds to the native Command Element
> @@ -79,4 +80,15 @@ bam_prep_ce(struct bam_cmd_element *bam_ce, u32 addr,
>  {
>  	bam_prep_ce_le32(bam_ce, addr, cmd, cpu_to_le32(data));
>  }
> +
> +/*
> + * The BAM DMA engine, like the mxs DMA engine (see include/linux/dma/
> + * mxs-dma.h), can pass control words to a peripheral instead of moving
> + * data. These control-word preparation flags are private to the bam_dma
> + * driver: clients pass them to dmaengine_prep_slave_sg(), which forwards
> + * them unchanged, and only the bam_dma driver interprets them. They are
> + * deliberately kept out of the generic enum dma_ctrl_flags, since the
> + * format of the control words is controller specific.
> + */
> +#define BAM_DMA_PREP_CMD	BIT(30)

Define DMA_PREP_VENDOR 24 dmaengine.h, which indicate vendor specific
flag should start from DMA_PREP_VENDOR.

Frank

>  #endif
> diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> index 805668fbe437..65c341a2f65a 100644
> --- a/include/linux/dmaengine.h
> +++ b/include/linux/dmaengine.h
> @@ -187,9 +187,6 @@ struct dma_vec {
>   *  on the result of this operation
>   * @DMA_CTRL_REUSE: client can reuse the descriptor and submit again till
>   *  cleared or freed
> - * @DMA_PREP_CMD: tell the driver that the data passed to DMA API is command
> - *  data and the descriptor should be in different format from normal
> - *  data descriptors.
>   * @DMA_PREP_REPEAT: tell the driver that the transaction shall be automatically
>   *  repeated when it ends until a transaction is issued on the same channel
>   *  with the DMA_PREP_LOAD_EOT flag set. This flag is only applicable to
> @@ -209,7 +206,6 @@ enum dma_ctrl_flags {
>  	DMA_PREP_CONTINUE = (1 << 4),
>  	DMA_PREP_FENCE = (1 << 5),
>  	DMA_CTRL_REUSE = (1 << 6),
> -	DMA_PREP_CMD = (1 << 7),
>  	DMA_PREP_REPEAT = (1 << 8),
>  	DMA_PREP_LOAD_EOT = (1 << 9),
>  };
>
> --
> 2.56.1
>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
