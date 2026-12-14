Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7824A606A321
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bzEZ6bXX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PkI3SNKW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zeNs4CiZea1KqpuRC2yaswthsn5Ve8an/cVbdZv2v2U=; b=bzEZ6bXX0cqFCEHZnHJ+lq+gEi
	qFeOhS0Z2qpneGXLKA1Pwj2Q6S7XAK8uU+2Va5gF5ChsByKDB7H8uCiF4FrBHaUmIgSUNgsGeOiYy
	uvzl0pgmkvh5n9qZWk9jMbO4TiZNRVgtTrugWgD2RBhcSOJNPdipPDZNQ0aLs3Iqy+KNfAfUDlpE7
	5c4WrG7U/2Gd++Bc4bqxFr9KomexMeLPm6r1OIa0vr2wxFoQ1rH9x+dp+9vuT5K1JvNCBdGFgv7K1
	CpgE3njlkmJ59QeMBzlluF/kUQm5OUHSYHazEdrsG2yk3Z1Y8FJq++LdTScNg2pUOiGFvAhvDG3lH
	azI+RQaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEcm-000000094Dx-0lB5;
	Mon, 14 Dec 2026 22:34:28 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEcj-000000094Ci-2MPX
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 22:34:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bH3XVSA/kTTWpxURwm9TQ8NLfQ6pvUc1Alh+0BtjAHmsfv25GLVkKNfOoIRMKAz1NDlEKgWGqGS29Klu6cog7hU6eQlr0ijKWNat+hVrpJU+mjUkaE7nPBceLDwnCm5iaFbBxnPlVe7T1nf3GzEdoK7pUhN+iByPD2Bk4rasAvvjp06JwzOWj4k01NjWoUZxZG+AHTczqDcARVu53vaIdlrx0eBxaDUOT+T1DlChENTjMAT2KA3JcI8dEEYWVfgtzg5u0oMxIqrMAtfmJ3aajjG6A5lTj8lRcXogcF73D6QbgM+B38+cCQ9x1ZeL8A/g7/yRLG57nJLXODwA3Y0VqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=znRf0g81FtN84o5QGnz7fTOfZYDbCCFhpT4iiNBNypw=;
 b=hktmI5dx556KUecYuVz8EBu98wCx8sZUNkpMutYU8lzYChuUQxL7KQKg5t944Hm5AaD+qgaYp4HJZ5gOTta8uU82H/FNDVQoeG+0LCJ4m3QCSSIcmxYI/0uGplWdOkBjlS7ZPXbs6l8KRcsSF/tSoOf7NDVgTpULpEJhKYM13pTfnS6X9OmJ7qmIY5xNMKoSK2WxPUZCiZkPSL7AYLE7J596GjwATMNBg/2Qpr09lvqp3eW8/Qh+qT213ejy8thgtZd8NpRFAMMz9hCQPx6swMy1wx+1DhN5G1mbYB5NwjP9xnDo86CmrIvPVmKazLNsfpDkHgIYcxawKAbQxM0NVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=znRf0g81FtN84o5QGnz7fTOfZYDbCCFhpT4iiNBNypw=;
 b=PkI3SNKWr5XX8UGEcgd+NA2dBFRA/f6EajxodRrGpn3dhOg1vIIa9iN4BHbak5BkCOd6jWaXQJpQSv0Qo2QmZBiorLurU0mVfvEOiLgO9DuFGaFIjy3iwGxaeCvSwBIdi5brmsZIfAchsiy7fvNikwQCKcNy8hrfiHbq19sMsB4DTQ5++rwDi1teSDVyU4h9IV3EVB0npx3IWkyEf0ALu7C0Wd6FLqcmaINbhE8lGRGPhZJVOe7KPdM7j288FoLsQcT+f7C5tlLwI4rnmExBKI4E8AbjLDIVcpf3N04YZ0CYh6q/dNNEGn+Fy5Ff7OfB/yOgJiJpskam3UvySfavnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA2PR04MB10129.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 22:34:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 22:34:20 +0000
Date: Mon, 14 Dec 2026 17:34:13 -0500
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
Subject: Re: [PATCH v3 3/3] dmaengine: drop the DMA_PREP_CMD flag from the
 generic API
Message-ID: <ayBu5ZjAlr6aKKlp@lizhi-Precision-Tower-5810>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
 <20261211-qcom-bam-dma-immediate-v3-3-16e37f15a672@mainlining.org>
Content-Disposition: inline
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-3-16e37f15a672@mainlining.org>
X-ClientProxiedBy: CPH0EPF000005F3.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::62c) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA2PR04MB10129:EE_
X-MS-PublicTrafficType: Email
client-request-id: 68f64db6-988b-4c18-8fa4-b01e6ce3b601
request-id: b27eec6b-a54d-4848-d3d4-08df5a3264ec
X-MS-Office365-Filtering-Correlation-Id: b27eec6b-a54d-4848-d3d4-08df5a3264ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|7416014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261021135927099003|261102123227099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: L9zBNC748quN7yP1N1diaNXASURdJkRCdx309F1mHJ8zjLcAbLi9jzadUTckGzWEPea8DB/xgv7c8BXVRW6UHExeWFKF51a6QQ1BvMlEJtHNu3FR20hrvJ4CPqekHin20TADdR/0zjmTXbbHwP1FghIvDlsRwJUPfZe6YCGqHBnwSYEbO6pJQKaMl20zWPKJNcYAkpfyyHxt5bZ03KXynelerLRc5DqnUtvruFeCT3vgDLTtiNBfuS1fCv5GgycW2h586QCdk9OiW+DjBf0oDtfP76AVTJoq8W/evGiozRulVHEZWRgHnzZfhQTjRTDRVz7i6/BJRbLolUnr37ZNeZOu+PqlzmI25eq5BmGBE283+o6SL2ymdG8N+V6Km9ybhDuXBujYddPq9OCfespE56nH/K8xL+n79iR19PpV7ChYtjDnCgovT+QAKu9/qDWEfi1ZCqhG4gIYcDxIEOGjxKdT1yxeygSJKM9M7HW4Es3XGhgMRltW6HyHZFcLeBqmWEQpm0dJ6eBHPDUFTGDg6FGSEVq8lN+nHejyJ4muvRd/gk+gwJwsA9bQJ9z1xvd5Iv0UB6r502bMswD9d7yRBhiHUIWhGm3qEOuOzCVEHgEd2VYP3/g1/mOqaasM/4AxbjmCAplxLFKWE6R6IJAsREjzvfJiFgbBdi8/gv2s1T4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021135927099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qchFqpHNhND/Sp7NYDlPKZph5P1T/X2Di87JS9AGHalA+yoxQT1bRjatXfu8?=
 =?us-ascii?Q?v/7KQRIkIDYoZYTihDDE20ilSDVsf1ynjEbyuZMGD9QpVLQxML3BnWZZUE15?=
 =?us-ascii?Q?PYJfdaZTFsGPCBY+2SbCuIW/U7om7cMXXyWgTgL4tdMArxI/JJxVqlj4gnHl?=
 =?us-ascii?Q?NJddJsk7N5qj9LNtT6PHUx1ev0iJ9p4TX7RKYRGWHbY4Mvl3oYqKWKFtlm9O?=
 =?us-ascii?Q?3OXBlDjqN9BuwJlw2GREEgtDSDYkAzQpJEFVlD0DE1+suT8vO5abNzdcC4iB?=
 =?us-ascii?Q?YdIEiwC9pNgV4tljBXObf5Je9qBB+Brc4pDnGnLOfOG8v9dTMtE4NeP8ED1M?=
 =?us-ascii?Q?4EPI554C+TZUgsFyNrCeX/sHzlJX2O8P061+EKQ+Ugy6WrdQyK9IPm6eM840?=
 =?us-ascii?Q?HhfWXjedyrvnF6JUrqAcosR2WAjtCZwrnr4Vi+LHCocSMqyicgQJHJyMDptK?=
 =?us-ascii?Q?N+SRKZhEvF5RH5wlaP27ox/qGvHxzQW0Hb6L7QFDEhLeP2V3Gf3fp9JULgTC?=
 =?us-ascii?Q?lyiiLiQGOUamMVF2tLc2BfWiHtpOZl/ZLHKVKzoH5n5CqnC8fPUcKKbJvhS0?=
 =?us-ascii?Q?QuNE69RR4sDgtEdcBwmnpSMwUrD2aAPn+HM2XJ3eWHVBJqkXLEkE67bORUoF?=
 =?us-ascii?Q?hX4+2eaEclOMQs/gVzW5K+XvF+6BFXpQ3deguS2/OF2SJHVrYcF2mqOKQHyq?=
 =?us-ascii?Q?I4gfGPc9krZlT0JtjBzcU/8/5C5E13yD32iSGbyhGDzddFF62gLehUKh8AGC?=
 =?us-ascii?Q?OnsUIkWUcx0dh9/V32/jWJZoE/TRsD9Inym1zTGsaiMb5CkrczAptm0qPR31?=
 =?us-ascii?Q?ZbH+9c4YjESwGo+ayI1m9PFoF4pStPD5Ku3P1eeCeTSpXdPIp9pcH3rJFlWt?=
 =?us-ascii?Q?dqrx3p6HQyDAMJeAUPnhb9i+l87Kyxk1w/PizyxfFnBKQoNEXLWMXDKkq/fg?=
 =?us-ascii?Q?lROCJjvqWutrrc9ox3B77+Bo3S0heZF7mQHqSGw/O/j1zNuTtRVzSx4TxZsi?=
 =?us-ascii?Q?goRhROw1zkTrV204dF7XdMu0Ozq9cvI1SGccdgdjdir0uJ4TdCv4snTwfTHp?=
 =?us-ascii?Q?/EhBEPSxh6+9cWIGuWaF12ii6eY+GAsU7aHofSC32hxCZ69Jos1DtTuwx/y2?=
 =?us-ascii?Q?p5qyqFNvkiUsfv8SgOpBNo6GOSDaAfPNJex59kANNM62mt32PS6KIyEya2+L?=
 =?us-ascii?Q?QRMp/t7N2+hIK3jh2fwt3jjo5xzFQwLpzMqiuSxb/h7oBZGSElbIhlVJxt67?=
 =?us-ascii?Q?G+ZHKvGQCaUC2J+1hfSznIxHpW/p2MJsjos+sSbwGz8uw/iajljCrc4kaESR?=
 =?us-ascii?Q?h8CTn3OYEUqf43Q63twBAPgMTH6cZS8Ur/skqYMrAmD0kJx2xq7mknBwrxu/?=
 =?us-ascii?Q?f4I7oHt2IuzZoqQ+qJhLCRwtSSHwhsBUvuvO5PXiI+7LW/RMh+BjyCon3Oub?=
 =?us-ascii?Q?SWRqv5hTFrzDHAEXet25Tse/1U4rLPCG7v+9ko6iamcnEDtn0eHnifEo/6XQ?=
 =?us-ascii?Q?OhU1JgQf76BMnE/If6ZqDpC/fLRe3lBqwTt8K+TjbUYayl60mkWamYayTfMp?=
 =?us-ascii?Q?f3nIH/IDMfTP1y2fjsV+yz1Tk+I9Hp3hDxbOmbWhVyGhzIWR1m/qcQilUp0P?=
 =?us-ascii?Q?K+yz0oXzylF6vweziTcqa/ylnCkVXI7scRM9cE5LS9JVQUonshpOh3y2BLcS?=
 =?us-ascii?Q?MvnWKVOD3gRt99hOYEsMOgqSjSvxbCocWmgXW2zzNwy+tCkNqjnH7j2CBXmk?=
 =?us-ascii?Q?P76PpfN/fGyonPSSV7mlBwgPcgZDd86vZqujD+JFQpx8lkknFU0S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b27eec6b-a54d-4848-d3d4-08df5a3264ec
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:34:19.9988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HcsDNOsxp5Vx4CWHB2renN+vcEtIVG/5snyddk+KaoGT+dvk+AE3SN7xXfF7VRVaFnGEkR8ElgLX5Q1e6q4lM+Qae3pOQOFuo3ROXf/gNJpBKizrcNMoWQy5f+k0NNl9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10129
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_143425_617762_3FAB36A7 
X-CRM114-Status: GOOD (  23.95  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:13:08AM +0300, Nickolay Goppen wrote:
> DMA_PREP_CMD told a DMA controller driver that the data passed to the
> DMA API is command data, requiring a controller-specific descriptor
> format.  Its only user was the qpic NAND driver talking to bam_dma,
> which now uses the driver-private BAM_DMA_PREP_CMD flag anchored at
> DMA_PREP_VENDOR.  No driver uses the generic flag anymore, so drop it
> from enum dma_ctrl_flags together with its documentation.
>
> No functional change.
>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  Documentation/driver-api/dmaengine/provider.rst | 10 ----------
>  drivers/dma/qcom/bam_dma.c                      |  2 +-
>  include/linux/dmaengine.h                       |  4 ----
>  3 files changed, 1 insertion(+), 15 deletions(-)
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
> index 470a6c1e555f..7e2cd8261588 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -713,7 +713,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>  		unsigned int curr_offset = 0;
>
>  		do {
> -			if (flags & (DMA_PREP_CMD | BAM_DMA_PREP_CMD))
> +			if (flags & BAM_DMA_PREP_CMD)
>  				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
>
>  			desc->addr = cpu_to_le32(sg_dma_address(sg) +
> diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> index 74166a8bb289..de499758cecc 100644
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
> @@ -214,7 +211,6 @@ enum dma_ctrl_flags {
>  	DMA_PREP_CONTINUE = (1 << 4),
>  	DMA_PREP_FENCE = (1 << 5),
>  	DMA_CTRL_REUSE = (1 << 6),
> -	DMA_PREP_CMD = (1 << 7),
>  	DMA_PREP_REPEAT = (1 << 8),
>  	DMA_PREP_LOAD_EOT = (1 << 9),
>
>
> --
> 2.56.1
>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
