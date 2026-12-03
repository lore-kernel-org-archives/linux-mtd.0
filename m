Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2161D606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 16:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YwQaCnkv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=kNr7rgne;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=YC1rAMSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gnQT8n8UAioQAbqARlyepqx1uvPHZme9SMEMSjx2dBc=; b=YwQaCnkvZBb99dvyMYbqET7w/N
	59eCL/oco+epBuwPxoVAKi1Igtj2ZdJmvuwCVSzVKw2d+a30ITVe07vVAPPspooa0X7ZjX1I8H/Nh
	r4/7yXrilZ9pM6HojH931up3tvpIKUfxjPaQrXizZgGvOq8knc/Pr5rTK+3fhZoxogdxY5NQCYrUC
	yxMP3Qs4zWP5y9eP0R7qBVVVM5hhc9GDZtFR0zmtJ9o/ZUIczJcVHbWUaxDLXKPC6qSxO5ySuOCkH
	hZWY5yckEQR5hllwEt2jj6M5wMl3l8Ev4dFud73taCmtIE/WBIS/GR+4Wfec95lpUdkFXskhWeXJ5
	FVWekQLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9oj-0000000FJ2c-2LYn;
	Thu, 03 Dec 2026 16:37:57 +0000
Received: from mx0b-00128a01.pphosted.com ([148.163.139.77])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9of-0000000FJ0h-2M5A
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 16:37:56 +0000
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fn7QG4109604;
	Thu, 3 Dec 2026 11:37:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=WVbIJNCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=; b=kNr7rgn
	e5jZWl2Ow3lpXqDJlT27v0/NPg7LQG6XsQDrTaMcYT3OVq4ads/gy27dtPQ1mDAg
	s8Zj8d/J9XmA4m8tZbdCXcu15sBhVlJiCQgofQgsMKQM49Hz0EEEF5ZotUQQ31np
	twMWdyxku6v8RtWwVhZR0edwHh8vpn5CzZW4vZIlbIbJU0TPZ1YYk8Xy79csyR/m
	+IhlkgqGZMTy9DUVv+JzrBT5nFSYZ9lmvDtMni4a5AYYSIuf+tvfIidRqYaV6m0u
	xjCi3HZ3ntFVjNkiijMrYQi2/8FIA9PJmr6shJ3BNoV84zy6H0I2oSxNTkzBWTeD
	IEFG96W8f/UZmMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=WVbIJ
	NCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=; b=YC1rAMSFpSpWvkb4HiDx5
	gC63MbuyNoZF3kvXVtXfFBnx8YthGB6rX6niDktggMmlshZ/b95IhWS2HnH/tXXs
	ToWSzSEdFHbslG6fMFBieiKR4qWxUNldmtFJfPrqsXp0SgsO9hlwfr4voVTyvQH+
	NkE3ny8YGTl1pQHqMbf107ef96uLqsKjybKPlYIlBs0b4mdZhvXzQ+puGTae48jA
	lOaoENxTZRNNndjKRGeyrVfCzsP+o1UC7e8+qHHWjSLVMjQV6WCOplasbhVBxvdH
	qeGnU2W6CsMn0wFZV2U7Z93/vQsnwnW2D0H4UFJfv5E24LL1AmEseoh2z59iWCRT
	w==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010038.outbound.protection.outlook.com [52.101.61.38])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jb4jd25t5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:37:35 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usgCIBc1wyiSMuJg0+U0yks9zSicwp1mJJji5dO6O5Ji/rrSHAOjryYtDq9M7Roc5/e10umycstK9IU9l5uG1uTjue2zvXV8kthhwIQGUnEo2ubJ//BlKphnj0M+lc5oBhn5AQg7I5P/Ky0irRXdmDFsuiQaGszk/jDJ1oRJAxxOPvBJwUsWYZlA32krRJsTKTEHylUiuJ/d8Wg3s4CyWgFSJmpfwggCxvbi3meEg61qGPxZxV81OgKqjwiAN7B3+FwO4lqjYsbBScI5CcdvGKnD5fRLSn4FEgFBYHzCPRzragImYDLJ3WQ0w0AzgaOVCZDOP/fWqCGQBPIJ99llUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WVbIJNCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=;
 b=dain1fLCaeHvfVG11QOPhzM5Qpdnei3g+irz70td2m5XGAd/FyIu3UdGU0lWL+kWG/WF6r72MyuGpsT6cK5eSPKIx85R7lxOZ+jARIjDR5ypGC6jC4s7YXgmOvOcs7x6/95sGBeLIHQnqNRO2mhq50GPm68H/8LrZ1bCUG3ntcbz1MYbspauVDXMsrNkaxDWrpI110gsA5c3/Nz52zwE2jyRl/hs9H63/tB+a2f2jeCo2E+DvEUej4NSKkEVS0Cdn6bWfAFYDnBEZ5tkF5F+mW0uyhgcwRDegyzT+O7n2wZamG7SFWyPKf1l8aOYGDQfsxR76VbZ7RbZMSYunU+9/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB4992.namprd03.prod.outlook.com (2603:10b6:208:1aa::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 3 Dec
 2026 16:37:30 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:37:30 +0000
Date: Thu, 3 Dec 2026 16:37:26 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Takahiro Kuwano <takahiro.kuwano@infineon.com>,
        Miquel Raynal <miquel.raynal@bootlin.com>,
        Richard Weinberger <richard@nod.at>,
        Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
        gregory.clement@bootlin.com, maxime.chevallier@bootlin.com,
        thomas.richard@bootlin.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] mtd: spi-nor: Ignore octal PP bits on < JESD216F
Message-ID: <axGaKdTMDqdsz3o5@nsa>
References: <20261203154644.144198-1-paul.cercueil@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261203154644.144198-1-paul.cercueil@bootlin.com>
X-ClientProxiedBy: MA3P292CA0031.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB4992:EE_
X-MS-Office365-Filtering-Correlation-Id: 76702930-9ad2-4037-e27e-08df515bb973
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|7416014|56012099006|10067099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: qlYIxefZZqhTBq8FM+mK/McqGaw5RZh+mLwtPrXZLbsdongl6uwGK960B4q7XjsIETd1jgVUkmXix635v5LjtJjfGQg4Xx23MNUMYK0hNodHLhS6OEn1asU56LaDEwDTl2PH8IuVkvtgSjbgROqBlWJdSmFr6hwIg4Y8ILMhGFOGlRj3xsPK36Iof1Salaovnqri2V5CkHTTaCYf6x6IetvVupv1Zu3bSrZj9/J7n5Ke2fR6qaLEmDxY4Z7CFGMppdPRk+IdFMByC0AEI/yhVhDgXetCNCc+5guEjk3VENf0BYO4vn+7xOCjIHjJXpcBDiZPaNJpVfi13JNTrsO5FeC09iBNVlWqJTOODXP7+pFXx42ztYxkWT7xzsSGed3A39K6ykOrZdAb94J1aS35bGbaxqOm+qxpsw87jUPQR6gkej3WyeqByYN9pnb4JAqsK7G0TbAuPtszoF+Hh99Lp9bpQQhJXM6Db+Fy5QaWM+DDeTTGydVrHTNpHJofAqXSgtmuRwOIWHrnRA+C9eelDtGZ37PCGRG3btTI9o5WD9gpYXrjQ3j1P++7VwsSrYdBL6Y8ZV5QiMtbH+FMmxypVCfjcv7Hn4jrLouEaaBEsOzEUlL/LNc2UARlJ6Y1U/fJEEfVAE4BZTlm2R6S456bjeSGrS42/CAP459+nDOkjFU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(7416014)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VHozRmM4eEJxR3dMZDk1UlpwRFExZ1lhMnpHdmRVb0daZUhvSlRGRHIrS3Ra?=
 =?utf-8?B?clI2UlQ0L1JQMHBwV3NXcTNUa0tsclRXYVBBdDVnRlFUSE5YUVc4WFNKUkRR?=
 =?utf-8?B?QjNSQ1B4anIvbjRGUHRrM1VqL1BJb05wNjVrZzdBWXF4OTFtK0VlWjRhQUUx?=
 =?utf-8?B?ZVYrc0dwd2Rsbk90ckZYSzl6bm0vWVBQNXUrd0NDaUxkaHQ0LzlXRHZCUzBn?=
 =?utf-8?B?ZXliR0JqT3RlcGppbXBMM2dkZjhqaVdNSFc2aFEwcEJBUDB4akVaak96YlFm?=
 =?utf-8?B?Sk1VRVNvWnBraVQzdk1QQW1kbHN2YW9iNnlnZklxdnNySjNuSEV3TTdzRlFt?=
 =?utf-8?B?bTdnMlViVjhRb1VJL2lIbFVneUJNc0VBNjNSamU1ckN4NEdJSVd1QTRIeEta?=
 =?utf-8?B?UExqdERMTjVtbmZmRG95QndnT0E5ZmpKYTNJK1NCYXRaakhyc2R5Q2lFMFYr?=
 =?utf-8?B?bzBXZFVYR2oxSzB2TjA3VmtsM24vMjArWUg1OVdWeVg3UCtKcG5hMm5GTllM?=
 =?utf-8?B?NGhLREs5WnhER0FjeDE1SnA2WFNPKzZlaU5BNis4MmhoS1ZIbU5xQUJYREtR?=
 =?utf-8?B?cmFVVDBET2VIRnJDWjNVQzVlV0FBYXVyQk5INVdWeGNPY0M4ckhhRnl4blpa?=
 =?utf-8?B?UHBKVVR5N1BoYW9PWWlyVmZtWkVDRlNhU3JSdlQ3NWFhWTNvN1p4Z2MzSU92?=
 =?utf-8?B?VEFMR1ArbUNsbHMwaERCSkw5ZU00TkJ4WXhGamFXTjZHanV5WFVJWHZoejY1?=
 =?utf-8?B?UXdtRUUwTndQTlBaRWIybDdwY0hxOVIveUxUUTJzZTRLMVoycm84WlhEN0Jo?=
 =?utf-8?B?ajlHdzlTK2FaeHJmWmJEeHdTa3Y2bnptM21VZTNTQkxFMkIrOGJxZlRRQUR2?=
 =?utf-8?B?dE5jN0hDMkNuVWV3bHdYUERpWkw5WmZ3K3ZnUkY4Yko4ejd6V0M2RWRVVlNm?=
 =?utf-8?B?Z1IzRmlHbTlaNW9yMDBoY0EzM1pFdThmMit2a2toejYrU1lrVEZ1TERteTNC?=
 =?utf-8?B?T1QwekEySGxZWWFxRDFla0FRdHYwZ2tOTjBtWnl5M0QwNVA4Qis3SGN2Rk55?=
 =?utf-8?B?c0U4TmVPQVkrK0ZjbFAvM1ZWZC9sYVdvQjFlZmRQSzJDSmRKY05CNlk3Nk53?=
 =?utf-8?B?cTVoK1c4N2hPKzMyT3hEUzd0OVpwMit2eVQyMWlUUzFTWHdQVitlOHYwdm1v?=
 =?utf-8?B?UFJ1N0hYK3lVZ0dVL21GUmhiQmNhMC9sSDhRYWRSdDZvNnZtUHd6NHppSUk1?=
 =?utf-8?B?dWdpVEtnQmRpYUtBYk5MYlNJZUxhTmxwbWJXZEg4Vmc2RjV5TTYrQmhBQk03?=
 =?utf-8?B?SGhNU052ZDJxNlhtaXRVRVdXaFhxR0s5dHU2U2Z5Qk9XVFd0QWo2MlpOSXIy?=
 =?utf-8?B?eTlMVDFuMG9IdTBoTW1vMWV6VUxZbGViYVp4OHJBTkIxNDNhWG1UL3BPMUdP?=
 =?utf-8?B?VEw5YlBBWTRPUmVkS3ZVbnNxT05uMkwvRXh3YnJlcEQwdEF1dG94cm5NQlNY?=
 =?utf-8?B?ZkNqdFB1MEVEMSt1Q2Z1eHB1c1prUWp4cTY0eUNHN1Q3VUQ3MWc3OG8yN0F4?=
 =?utf-8?B?V1kwQ3B3SGt1MEhDUytCZ0hZMVI2WTVqeXorNFk2WmE2QnZJczF5bW55T2Yr?=
 =?utf-8?B?cEpod1hrQWF5cFNQZU9JMnA1Y0pvaVNuZnYrT2RJbXltYkp2YittTlNkUGdV?=
 =?utf-8?B?dUtKdlJ0bGF4dk1tZzQ5Qk11VlpMd1RYc1ppWnY4RHhSSWJINmNwU1BkYXQx?=
 =?utf-8?B?dHZRdzFVSC9aMmRhaVZYQWRFL1d1OEhyVkc1S21qejdxb0puVHNWeGMzenl5?=
 =?utf-8?B?R2dpLzAxNGJ2dTY1OTdJdEE3bGdsM3dpRFNpdXVMaFFTUjlYTXhzNUN0QlZW?=
 =?utf-8?B?aUFTTWFtRmNWYVE1UjZpOHUxRTZwUTh6UENMSUpjWCs3UHpaL0diN2YyNVh2?=
 =?utf-8?B?b1pXTlg5L1hzZnc4bmhyUFdGa1dEWTBDM2xoTnpPK2N2V3NUQTh3d3hyZ2w3?=
 =?utf-8?B?QjBzMzk2MFVvb1N3T2pScytnbHp1UW92djVreVgvdkdXOWR1L0Z2VC8xZkNS?=
 =?utf-8?B?WUhzMnBkeWxxT045a01TVlkyaXNUb2l1L1pERzU4UDRTaWM4YkpzdWdLeEV1?=
 =?utf-8?B?N0VSL3BDMWVvNkZRL1c1OU5VZGQ1djVzVE5ielZxcjRLRDJGeStpUFRWYnUw?=
 =?utf-8?B?MlY5Q1FLUFdWeTJzWW1KbFBuMHFxU2lBSTFmaGFrTndJRGpPN1dpdkE1V21z?=
 =?utf-8?B?eGd5YXFKOWdRc0lRMUFJLytKR2JUekVLS3pZd0srWFFsTTR3dWc0V3p4bytW?=
 =?utf-8?B?em5Bd2lVQ0x5NWlNeGI4clBEZHJqbThNaHB0NG1lTmcrR08zaUFJZz09?=
X-Exchange-RoutingPolicyChecked: JL3KmMeJnsH+bNXYCGPL32nqWmJucqYjuwsVFRDnsYvE2D/E/A63O2h9tzZA2Sm4w4nCg0vBgCgUGHQ9J7AKht3VzrClhnbEemlD6Z1nqjO5Y5lJ6GTbbei1gDhX4YIdvpnCkSDzgwYB3EZw31mwqZ84w9oed2RMG2LYk0UjT0+Or+Li2wVRJ0H74fbCnuBXfKB921NelAZvUbr7tRu/KyeaTGcmxclzyb9lV4h4yh4kzpbUZsT2Ry3x9XLW2LcNY4nKJ8UfrtxaLqMyzkzVVoIVhS6I/JSjd0ACxXofdDBSdBwL1+2ODwjBdFHljoxsX/S9a2zR2Raugz3ccGRyPA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76702930-9ad2-4037-e27e-08df515bb973
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:37:30.6976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fayPAfIeebtnGEa2cZUpoRKR11QzYpkj6QgyrzZ07KEWL/s+bxuudueDwNyZN8SiVxZSJk9+5kuZ4kuhldAFuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB4992
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX7mdRnAQTsPr7
 UFyd6xuK60Vhk/m+gq91OQ+sf5+MC/R+u6TFN2/QYk5KnMuNeFOj9u4swvv72kSFBsAoY8D7mTD
 AMPyGKUMp+ezNyiRPKnFQ41t185uTL6lOcljAXVx4oM/ZL6diK8N
X-Proofpoint-GUID: R2Ji_WLcf-x3b9ehljtqdp54DBLb-AUb
X-Authority-Analysis: v=2.4 cv=Ws2+otfv c=1 sm=1 tr=0 ts=6b119acf cx=c_pps
 a=uwUl5xS/OuIXHPkYzYKLCw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=VwQbUJbxAAAA:8 a=P-IC7800AAAA:8 a=gAnH3GRIAAAA:8 a=MPCeo1LyuqJcQsAYN-AA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: R2Ji_WLcf-x3b9ehljtqdp54DBLb-AUb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXzeIhdd6VJqtq
 8iiRMRbvtQH7BpNqKODhMsiUQzn1nNXaxCkC2HxTZsQ7Ly0s2oRh1ij/omVHyf0raSd33upf+EC
 32Tl5meL9f0aRi8ONe5jU9FEznVpwerZfCvXPkgdNwsQZ4n9iImHICDd2zppTPoCjvBKzNzicDb
 HjNj3+uW82C8dzTeS48BpT51FoP27riwQD3ojik7u3m2mzgYHMgSulSuCwtAc8D3NjV3HV0nH0d
 y9MwMfg/18Z9w7i/SKnymQhq4HEMM2oEdLZqCbaotNFeMR1Rl4weZC/lHZ5xmz6ItDl6y02dsBS
 ULBPPaPW5ZVX52H81hTcC1sq2Aww9LbZqfKh2SfGbBNMI5j0XwCO8S4zr57P3mCiqI4mLf26Z9T
 Y9qp7F4bqwMFKTA9jAo6GIcTkZCGcnBzwA7C8+gctVvuQOvkKbWxXLNIJm0PUS+Quo92fbu1iy7
 A19A6+m7QzKhuG3wD3g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 spamscore=0 adultscore=0 malwarescore=0
 clxscore=1011 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_083754_699379_4DF7AFB8 
X-CRM114-Status: GOOD (  19.90  )
X-Spam-Score: -2.8 (--)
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

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDQ6NDY6NDRQTSArMDEwMCwgUGF1bCBDZXJjdWVpbCB3
cm90ZToKPiBPY3RhbCBwYWdlIHByb2dyYW0gc3VwcG9ydCB3YXMgYWRkZWQgaW4gSkVTRDIxNkYu
IEJlZm9yZSB0aGF0LCB0aGUgYml0cwo+IHdlcmUgbWFya2VkIGFzIHJlc2VydmVkLiBTb21lIGNo
aXBzIGxpa2UgdGhlIFdpbmJvbmQgVzI1UTI1NkpXIGhhdmUgc29tZQo+IG9mIHRoZXNlIGJpdHMg
c2V0LCB3aGljaCBjYXVzZWQgb2N0YWwgUFAgc3VwcG9ydCB0byBiZSBpbmNvcnJlY3RseQo+IGRl
dGVjdGVkLgo+IAo+IEZpeGVzOiA2OGQ3MTE1ZDc3YTggKCJtdGQ6IHNwaS1ub3I6IHNmZHA6IGdl
dCB0aGUgMS0xLTggYW5kIDEtOC04IHBhZ2UgcHJvZ3JhbXMgZnJvbSA0QkFJVCIpCj4gQ2M6IHN0
YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBQYXVsIENlcmN1ZWlsIDxwYXVs
LmNlcmN1ZWlsQGJvb3RsaW4uY29tPgo+IC0tLQo+IAo+IENoYW5nZWxvZzoKPiAKPiB2MjoKPiAt
IFNraXAgdGhlc2UgYml0cyB3aGVuIHBhcnNpbmcgdGhlIDRCQUlULgo+IC0gQ2hlY2sgdGhlIHRv
cC1sZXZlbCBTRkRQIGhlYWRlciB2ZXJzaW9uIHJhdGhlciB0aGFuIHRoZSBCRlBUIGhlYWRlcgo+
IC0gQWRkZWQgRml4ZXM6IHRhZwo+IC0tLQoKTEdUTSwKCkFja2VkLWJ5OiBOdW5vIFPDoSA8bnVu
by5zYUBhbmFsb2cuY29tPgoKPiAgZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmMgfCA4ICsrKysr
KysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmMgYi9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYwo+
IGluZGV4IDRkNzczNTRlZTFiMi4uZjg2ZGFlODAxOWZjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMv
bXRkL3NwaS1ub3Ivc2ZkcC5jCj4gKysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmMKPiBA
QCAtMTEwMyw2ICsxMTAzLDcgQEAgc3RhdGljIGludCBzcGlfbm9yX3BhcnNlXzRiYWl0KHN0cnVj
dCBzcGlfbm9yICpub3IsCj4gIAlzdHJ1Y3Qgc3BpX25vcl9wcF9jb21tYW5kICpwYXJhbXNfcHAg
PSBwYXJhbXMtPnBhZ2VfcHJvZ3JhbXM7Cj4gIAlzdHJ1Y3Qgc3BpX25vcl9lcmFzZV9tYXAgKm1h
cCA9ICZwYXJhbXMtPmVyYXNlX21hcDsKPiAgCXN0cnVjdCBzcGlfbm9yX2VyYXNlX3R5cGUgKmVy
YXNlX3R5cGUgPSBtYXAtPmVyYXNlX3R5cGU7Cj4gKwlzdHJ1Y3Qgc2ZkcF9oZWFkZXIgKnNmZHBf
aGVhZGVyID0gc3BpX25vcl9zZmRwX2dldF9oZWFkZXIobm9yKTsKPiAgCXUzMiAqZHdvcmRzOwo+
ICAJc2l6ZV90IGxlbjsKPiAgCXUzMiBhZGRyLCBkaXNjYXJkX2h3Y2FwcywgcmVhZF9od2NhcHMs
IHBwX2h3Y2FwcywgZXJhc2VfbWFzazsKPiBAQCAtMTE1Niw3ICsxMTU3LDE0IEBAIHN0YXRpYyBp
bnQgc3BpX25vcl9wYXJzZV80YmFpdChzdHJ1Y3Qgc3BpX25vciAqbm9yLAo+ICAJCSAqIFNGRFAg
dGFibGUgdGhhdCBpbmRpY2F0ZXMgc3VwcG9ydCBmb3IgUGFnZSBQcm9ncmFtIENvbW1hbmRzLgo+
ICAJCSAqIEJ5cGFzcyB0aGUgcGFyYW1zLT5od2NhcHMubWFzayBhbmQgY29uc2lkZXIgNEJBSVQg
dGhlIGJpZ2dlc3QKPiAgCQkgKiBhdXRob3JpdHkgZm9yIHNwZWNpZnlpbmcgUGFnZSBQcm9ncmFt
IHN1cHBvcnQuCj4gKwkJICoKPiArCQkgKiBUaGUgb2N0YWwgcGFnZSBwcm9ncmFtIGJpdHMgYXJl
IHJlc2VydmVkIGJlZm9yZSBKRVNEMjE2RiwKPiArCQkgKiBzbyBza2lwIHRoZW0gZW50aXJlbHku
Cj4gIAkJICovCj4gKwkJaWYgKChwcm9ncmFtLT5od2NhcHMgJiAoU05PUl9IV0NBUFNfUFBfMV8x
XzggfCBTTk9SX0hXQ0FQU19QUF8xXzhfOCkpICYmCj4gKwkJICAgIHNmZHBfaGVhZGVyLT5taW5v
ciA8IFNGRFBfSkVTRDIxNkZfTUlOT1IpCj4gKwkJCWNvbnRpbnVlOwo+ICsKPiAgCQlkaXNjYXJk
X2h3Y2FwcyB8PSBwcm9ncmFtLT5od2NhcHM7Cj4gIAkJaWYgKGR3b3Jkc1tTRkRQX0RXT1JEKDEp
XSAmIHByb2dyYW0tPnN1cHBvcnRlZF9iaXQpCj4gIAkJCXBwX2h3Y2FwcyB8PSBwcm9ncmFtLT5o
d2NhcHM7Cj4gLS0gCj4gMi40Ny4zCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
