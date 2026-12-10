Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07369606A325
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XIiJs1CW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bhkKlfqD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Mhc+0ywe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EsCc1CvbbxoTMD7OlNtEcHJSvnhyEAibAcSfL/dLNfs=; b=XIiJs1CWmc1vA/0VElEtY8rlPb
	V5CP1Cm+LyBK/ws5AKqQCZp6Vhp53LiGp5a5ipRoS+nQyRALP80uwriHQHJiHtL+ZtzuLIgPnuN7A
	bkFEVkckPBehzpzlXGHG4z0ohS1WxTks2pdb3tpLJQsYmTVsc9m1YZ7JyPM9BD+h4fyvU8XPSAjxI
	jFEmQ+XcZklC47HYoJoE+bJx7z1ucp4o8fIuif7tXr6f56wRiv4ru5rjel/0SnSBGaL7/5jM/sppF
	OZV7/gXDwO0AKPwMGbvzRZTssIjd520mYuH5LNwogOdIzb5udE/PunpQlkrZ1KjgPgW2dQsCuR5ct
	cieczV0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbhS-0000000EcTP-2JYO;
	Thu, 10 Dec 2026 10:48:34 +0000
Received: from mx0b-00128a01.pphosted.com ([148.163.139.77])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbhP-0000000EcSQ-2pL0
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:48:33 +0000
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8Xa433560423;
	Thu, 10 Dec 2026 05:48:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Mm0TRWZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=; b=bhkKlfq
	DQqjm9//Ar3TeW3ztjduMKuvxaUPxggQ5JMIDStO8i+MoWy+qeRIuGePJsdt9TJB
	Ll0S4ykjsWglNrM9IDTcbMnWFwb19UIS42Pmi0XSsd8Q1ULnNluuWsl9Mepgd+TF
	oRAa0kwv//SkmopY4TFffEGrEbrs5LZlVt5atZGmggn5J5Wg80d4tfjyFQtQfQTo
	y+B5FUAmOqzqJlNNGFwZlL+lowILvrXABhB6//Vic4SuXOIgHqc5b/AUWpPa41eR
	Xx6p6ajjqgMsRo50qMo5s28z/KLiIQbDg+o2TFfA2+cnfq4Bwkv57mYan5cHCn16
	TfV64XjvXrl1GUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Mm0TR
	WZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=; b=Mhc+0ywe8g99jN15G9yRm
	1tjPAGS0zEJODlVSZQrYBEs1fH73qOqciEFy0U0Ge0/sd+WIbvgOP47v5QgmfgJd
	5rkwh4mdKRbrPBkswbJ2Edt7IDhmhCVDL6ygiBi0NP0112ayPeZntkofhLb5H0id
	aQmdHtX0h4DK5btOOh+9SsAxFflgeCcEPqrNLEfOC+qOf6BRAQMM4gC/UWHc9vBM
	f2BsB/EPI8unQCThuUSusGr85SEy1qe6U02OOwN6ypwQ338P32p3BxHD1jEGPib+
	UK9kyxZKeZuMxfxvAxN2SmOXGD/RhE1jRbH0A9R6sCTxIBjfdq7+4WorAtV9jBiE
	w==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011040.outbound.protection.outlook.com [52.101.52.40])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jf3kp63wf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:48:12 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O41UI9m6iXKpHwf54cZfwFcJMCAVKy6XcSnYw+V72RHENBQFH1no9CjIrtPaiNvdZUkDtrd5mhV0unclwnecY3u8IwaR12ZumdDOvCmD/zbF2YncLWuh1KbA1Ofw4NkThGxGgXLE7LoqfUoaRMP/7iab10deWL0aF3Xb3VfqrGgcVeU8gaAvqCA8Dux+md0x26h9RKs71xuXnRYwZTG1iIBB9OAp0f/olmAKsuj4mwCmIV/Xo8P52dZxcXlx/LqNX5Jrr3opdZpeFyUFvwyrBab0uMCRjz49kJ2tcmC+7YJAx+NsQE+/bUVTaE+eHSFO9lxNM+j5URvRlJ5NuNOUAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mm0TRWZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=;
 b=liRTCx+ZLycGkenVW3Orj7oQHchmk/pXhIeouxmQbMdWyn6ZyTsE2mdFf+gWnhunit8zDNBVeN9Er5I3GB57chfhs9zEQaqFB81K8BzYQJxnXF6sb93297KMh8Ep9+TnR3nuzY8Fy1nnBDFk3e50FBttp6bVap9OJj8ibkRg6odgbcQcQmxqsGS09/Ek0WM3I5mM5/CH5A+0fyU0OBb4r5MFpLfVroYn/d2t0qJiDW5yXyWGpEph+5pEzearKNMv0JOsq3NgUXKsOhp42WjYZ1Hk6MW8sKIMNCCVmu4MJv9mxhCZD16lzxbGcJyGbb/8NJZ7RHcbXzQbybqv3HqBbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA2PR03MB5914.namprd03.prod.outlook.com (2603:10b6:806:113::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:48:08 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:48:08 +0000
Date: Thu, 10 Dec 2026 10:47:54 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Takahiro Kuwano <takahiro.kuwano@infineon.com>,
        Miquel Raynal <miquel.raynal@bootlin.com>,
        Richard Weinberger <richard@nod.at>,
        Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
        gregory.clement@bootlin.com, maxime.chevallier@bootlin.com,
        thomas.richard@bootlin.com, Cheng Ming Lin <linchengming884@gmail.com>,
        stable@vger.kernel.org
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
Message-ID: <20261210104754.e6245bdeb88fc721@analog.com>
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
X-ClientProxiedBy: MR1P264CA0043.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::10) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA2PR03MB5914:EE_
X-MS-Office365-Filtering-Correlation-Id: 502577a9-bdf6-4e61-9e3a-08df56ab13de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|11063799006|56012099006|18002099003|3023799007|22082099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|10067099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: jbcaUP+Z8Mn7ouuYGrD6uB5alSKKiLlJFkGN8VBrvaKHIpIvd6XydVpE78WI6z45SZPvHPmJTxiu6piFumnY2/FxxUqWKYrdA9TPo0HPu/thH4q4B8oBDTUNiPn+g/uqkggzP4oWlFSywoW6GZZi2MqXvDxLWz70qBsIoZ7HPREBW4eFbnzT3uPLdNjFii50pcbVzHO52E78c98priKQo2ZU97f9VAOAK1zbhRasMOlB2CdP98u6FZNXvCIKX0ySe9EvZeeg8fQoPzRkH577a9ryQCnqPQjwB69AHDBR1DFzhZ0qMYsRzQsgOX/VxmLIuWP6/7dckmsg1p9Z2A8R7oCtHBhlt9n+1WB8OpBSG1hj7icxaVdea97bF9GzmKoCEfBxHpRZ67JJpnqbtYeQYKGIhD41wNcG4QvyL2YJMX2JwJnUNvqS7tNgKoY5iFFcL/p75/s+q3rSDfR7xOFnWCk42wsjZet2uKv7j5q1yXBWZJmJWmL5T4wyH/H6MSRyOChGoXXpmdC6TyO62y0XcMVGWsk5AI3h2WC0LdsIVp4cWWeafnf8tlR+ij+8tdZf2UouTG5vmRpGq20OtlnGB/va6rN+t/qpiTMeMM1RG1Wce9CmBqvdqAFkE6OATjwQ4ZQmfd45n2i29Xniv2LRtrLYTWfWrbB7LaljFCefKEg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(3023799007)(22082099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmxJZENPYTZENmNQbjRraDhBL2xjbUVJUWlSU3hDT0I1TmhJcEJONUJQZVc4?=
 =?utf-8?B?ODQ1WEoxODFvdVNnS2lJRFFTODRNRDJXQ0NrNU9zUVgrakVjc0daemVhSVVZ?=
 =?utf-8?B?U0wwMG1MTFNxN04rbHlRY1BHazYvaVMvTU9OZmR5dzFRQ3diVzZPbVNpUFN4?=
 =?utf-8?B?UlhvQ3lhMkhKR2c1VlA2N2krUUdMK1FwcWpxVzZRSHYwL1UyV0NXNStKRmF3?=
 =?utf-8?B?dGwvRW1UMU4rYjhRdE5jeG1tVkQvbDR4RTh1ZWVoV25Ick1HcmVpTW1iNlpo?=
 =?utf-8?B?bGhleG9VN3RnTnJ1SnNpMmdjOG9UeUpPdXlZaEVyYitHYjBPWFhMNUd6aGJ6?=
 =?utf-8?B?cTFXSFY1VEs4MExROEF4d1orRFBiZHdXVVpWaWNIWnZBV25ySVNhd2paQ3Y2?=
 =?utf-8?B?Z0N2cGZPeEFad1VnL1BTQXpiendNQWUyVmdqdUhRQU83aXcwcEI5WW91eVBG?=
 =?utf-8?B?eGJUQ3N4MWdJR0g3RTFWTkwzZVJMcElWZGg0aG9tYUt6NTFFdmtLeU1uaHV1?=
 =?utf-8?B?T2cycTN4WXNkUFNzYmZqV0JXQmRXTVFzYk1CVnRETnVoRC9xVGpFMEZadVhU?=
 =?utf-8?B?RWRVanNMbjB4Z0ZGNWJBZ2FrZUVQVkFmeU54WjRHOGZxK2I1ckMyeUhISnJ2?=
 =?utf-8?B?MVplVEoxVjR0RUZ3S2ZscDNMd3ZDZ0RWSThaVVNPaGtldUdEdHg2NThLNGdo?=
 =?utf-8?B?TGt3cjlHVWtZWWJVZVczU0tZWHhrb0FkUTBaWXpiNTJpc2I3UjJNQ3A0TmFC?=
 =?utf-8?B?WjhEVkxIajFvYmpmSXVnV29FUVV1dlJCZmorekRhWmtINTJ0WmU2blhNRUtF?=
 =?utf-8?B?bm1hcXYrYlliV3ZUZ1Q5WlQxL3NERjV5NVZMd1pyV2RzSUxPYnVqbmQ5UnQ0?=
 =?utf-8?B?eGxKSHZTUElWeVVKTmxpYWVlVmlIM08vYm1lNVJtakN6a0F6MForV2N0YWZX?=
 =?utf-8?B?KzFMekRweW1CQnVWT1NoNEpIOUNLQlRBb2xzUTNRUHhuRHlDa1N4Tnkwc1ZG?=
 =?utf-8?B?QVFIU3hKd1M4V0RHcG00NStyU2J0TlJ1MmxZcXNjZEVsZUNvRm9tenk2ejU4?=
 =?utf-8?B?WG5LLzlSWk00STl6ODBVREZGZzNaNy9DTmFmTzR4K3czQm5Wd2xaVlVRcUNm?=
 =?utf-8?B?NGNXNHc0MlNpQWhha2FIS2dJWVZHSHd5QmxMd2piOGRpVDdHS1QvT2xJOFhk?=
 =?utf-8?B?eXBVcGp1dE9ONGUzSTU0cnNUQUV3WHRzNnI3bDVMZjI3V2VCSEk5TjNoQ2VQ?=
 =?utf-8?B?TDM4MkU2UEhWTWU4WmpjUDR4YzB4SUdsY0dFdlVKdHBEVnlVWVZoNHNFdkQw?=
 =?utf-8?B?RUt6TkhVeUhwSVJJenBtVHBXa3dwOE8vSGlPVlZDS1JvWlRNMDRjd0pIVkdi?=
 =?utf-8?B?em51dUNtTytsSmVEcFBLUWxEbmprTVRrNnl4bnJqbmhYRDhRcHg2RG1yempj?=
 =?utf-8?B?UE1OY1hsYTRyRUNFTkFZQ2x4VnNrMDQ0cHVDVFNJdVZXS0ljMXN1cW9vVExH?=
 =?utf-8?B?Q2wxMUw1dzVlZVZlWVdTVmxtSlNPamZUVGFmaGNtZzEzUUU3ZG0vQzlMWlZV?=
 =?utf-8?B?VWRyaEVGMy9iT1BIOU5nOHZiKytRWGNWMGp1dEtXQ0l2ZEZCYXcyU3QydTY3?=
 =?utf-8?B?bHNxSG5Jd2NYZ1Z3QWtnc3o2MDVTb1UyaVY3eUlQejUvNGxsdXQzbjRtSm16?=
 =?utf-8?B?a1FaOXBxTlBlZ1Z5OWo4bDJHcFV5RHpHcnMrTEViVXBXVm16VFhmbDZYZU5F?=
 =?utf-8?B?djdDa3VBMjhyWGN0SGxnQVQ3aUMwQjJtWUtSM3RzUzh2aFVkZHFFYjRmZy9X?=
 =?utf-8?B?b3c4VEQvZlVqeXYvSGo1a1VBcVF1WkdvOUI2dWwxNnBlZTNpNVlvZWNEWENW?=
 =?utf-8?B?YldwQ2xwYzluemliQzNCQVhsdEw4eEduaENvQ01ubGNYeHFoVitiWm8xMHdI?=
 =?utf-8?B?SzUvM0dWMUpQZUVmOE56V2k1SWhsTjBKRU1IRys4UEl4emdUdFlLM21kWHRN?=
 =?utf-8?B?U3NMcU9iSWFBZmVRRjhIRllwbS8zN1hsL01FKzVGRDlySXpudUpJSnV2MzRo?=
 =?utf-8?B?aVhEK0d0SXEyS3d1WkJBVnhra0R3cjQxdG04b1dNM0hYSTU1WkZTMEJISk1s?=
 =?utf-8?B?YnVTd1NCVGNFUVhGbFB4RUJLZHJLRzJOYjlSMElGS3VEVUxaeXNnaDI0U1Zv?=
 =?utf-8?B?VG11bGlzNkVXb3cwYVBsRzRFOFRFU0piK25WV2twdnFKWm91b01qc3NibE5z?=
 =?utf-8?B?S0ZoNXJ2Vm5mMkFYd1lzbWIvU2NEMzhIR1d4SHorYUhUVGVzYkxHK0M2NEpx?=
 =?utf-8?B?RC84K3lvUjJHeGYrTWY0bUc1YjQ2NlVHTDg3QkkwWXhNbW92aXViZz09?=
X-Exchange-RoutingPolicyChecked: YsGMYgKsbSKfIWDyxCguFL3Wz9VuXoUnrYCqPeIwWwOq9+JQ9Ukc2A0EXor7jYUrXwsEiBJmegpW6LrirHyn+8TT09g8Ks637uDB47qtCsGbIAw/4SZexWfVj3CUm7VQbRgYnbrWX9ofpIAswVmulH+sQ0avqMXEmQQlvSFxE/HiaKCfxPdM/KaqkzCy3/0i0mkT//PKPAl4gzEqRd6u65YYL8gMzmSdm0LXeVf4sGgNYwWxw9zkTtsk5p51WVF1pkYmK0Ceu3gOVm07226YqGC8SHTPhF2W55mJtmOinUrX+YEg7tj6eAqyBYgYZW/gj+MFwkCu+VX2TzX59qeV/Q==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 502577a9-bdf6-4e61-9e3a-08df56ab13de
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:48:08.5970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ttK06QrrhulnkxxR9parwlNlpJ1rldHrkI1rtpzIecqAhbPAYXPNUwT5PFgsZMJ4CeejY2m8ly7kPJpZBlswhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5914
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1a836c cx=c_pps
 a=u7dnV0yUwpVRNDUrCOcuvQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=VwQbUJbxAAAA:8 a=P-IC7800AAAA:8 a=gAnH3GRIAAAA:8 a=EDTkbybkvP5e5gDVhCoA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX19CWsI36wADg
 jgFhOh5b/hy/Zo0fhOJyC3TGxDBCWOY0XjqcejruUK4nZy/LBWneV/radDdSESVjCdD741ynzkj
 R+AAZhGJnKdfxT0nTOL/LMUBrI0eRXCcj2gGaeUZCVRj2lqqR/W+
X-Proofpoint-GUID: 1hwRTdgRcn5xp6V5uczegF_TlnbpQwxX
X-Proofpoint-ORIG-GUID: 1hwRTdgRcn5xp6V5uczegF_TlnbpQwxX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX6Q7YWVxy0PqU
 F0VP07xJRRWtD+LI2qHhZT+ROM03pLCnZ6k9c6xCdzqsZUgz/4QzaV3o95ARYRF3lFkbbV5yTTz
 AuS5puNvrpoLx9StFJKG8dLeqcOGoutx9fHY65E6s2JptBbiEWSguVl3eHqL39qOYU47iEJHf5E
 7LD5+i7/+n+9SyxvHRY4LeQmaUeRnWq46lODVQ8qdKi5ZfDigXNvIpUX9VbKJ8kruJO/654dykD
 o4aqFZtHYkKGNwCcKBTWmgWAbl8yStlc5+An7R73HOxXOEXZIFW5FOPb9Vc040NgHcDEvlJJeH7
 NvEea4m/Kca3XDwpRt+fFdcst+IaR5ZPg1lUkrSti83Ydp44HxIZXRuOTqV7USlmLivHcIZM+J4
 7QbLExUSVKObxZKB7wCtjFqDDa9qz+Xq1s3A6QN6TvNIZevJaDqzBg2UWhR7UjbFsnYLhj1iXrX
 ysKX1+BtY/wZuLpzdcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_024832_040047_242C1593 
X-CRM114-Status: GOOD (  20.62  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAxMCBEZWMgMjAyNiAxMToyMjo1MCArMDEwMCwgUGF1bCBDZXJjdWVpbCB3cm90ZToK
PiBPY3RhbCBwYWdlIHByb2dyYW0gc3VwcG9ydCB3YXMgYWRkZWQgaW4gSkVTRDIxNkMuIEJlZm9y
ZSB0aGF0LCB0aGUgYml0cwo+IHdlcmUgbWFya2VkIGFzIHJlc2VydmVkLiBTb21lIGNoaXBzIGxp
a2UgdGhlIFdpbmJvbmQgVzI1UTI1NkpXIGhhdmUgc29tZQo+IG9mIHRoZXNlIGJpdHMgc2V0LCB3
aGljaCBjYXVzZWQgb2N0YWwgUFAgc3VwcG9ydCB0byBiZSBpbmNvcnJlY3RseQo+IGRldGVjdGVk
Lgo+Cj4gRml4ZXM6IDY4ZDcxMTVkNzdhOCAoIm10ZDogc3BpLW5vcjogc2ZkcDogZ2V0IHRoZSAx
LTEtOCBhbmQgMS04LTggcGFnZSBwcm9ncmFtcyBmcm9tIDRCQUlUIikKPiBDYzogc3RhYmxlQHZn
ZXIua2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IFBhdWwgQ2VyY3VlaWwgPHBhdWwuY2VyY3Vl
aWxAYm9vdGxpbi5jb20+Cj4gLS0tCgpSZXZpZXdlZC1ieTogTnVubyBTw6EgPG51bm8uc2FAYW5h
bG9nLmNvbT4KCj4KPiBDaGFuZ2Vsb2c6Cj4KPiB2MzoKPiAtIFRoZSBvY3RhbCBQUCBiaXRzIGFw
cGVhcmVkIGluIEpFU0QyMTZDIGFuZCBub3QgSkVTRDIxNkYuCj4KPiB2MjoKPiAtIFNraXAgdGhl
c2UgYml0cyB3aGVuIHBhcnNpbmcgdGhlIDRCQUlULgo+IC0gQ2hlY2sgdGhlIHRvcC1sZXZlbCBT
RkRQIGhlYWRlciB2ZXJzaW9uIHJhdGhlciB0aGFuIHRoZSBCRlBUIGhlYWRlcgo+IC0gQWRkZWQg
Rml4ZXM6IHRhZwo+IC0tLQo+ICBkcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYyB8IDggKysrKysr
KysKPiAgZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmggfCAxICsKPiAgMiBmaWxlcyBjaGFuZ2Vk
LCA5IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3Nm
ZHAuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivc2ZkcC5jCj4gaW5kZXggNGQ3NzM1NGVlMWIyLi4z
OWIwYzUzMGFkNGMgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmMKPiAr
KysgYi9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYwo+IEBAIC0xMTAzLDYgKzExMDMsNyBAQCBz
dGF0aWMgaW50IHNwaV9ub3JfcGFyc2VfNGJhaXQoc3RydWN0IHNwaV9ub3IgKm5vciwKPiAgCXN0
cnVjdCBzcGlfbm9yX3BwX2NvbW1hbmQgKnBhcmFtc19wcCA9IHBhcmFtcy0+cGFnZV9wcm9ncmFt
czsKPiAgCXN0cnVjdCBzcGlfbm9yX2VyYXNlX21hcCAqbWFwID0gJnBhcmFtcy0+ZXJhc2VfbWFw
Owo+ICAJc3RydWN0IHNwaV9ub3JfZXJhc2VfdHlwZSAqZXJhc2VfdHlwZSA9IG1hcC0+ZXJhc2Vf
dHlwZTsKPiArCXN0cnVjdCBzZmRwX2hlYWRlciAqc2ZkcF9oZWFkZXIgPSBzcGlfbm9yX3NmZHBf
Z2V0X2hlYWRlcihub3IpOwo+ICAJdTMyICpkd29yZHM7Cj4gIAlzaXplX3QgbGVuOwo+ICAJdTMy
IGFkZHIsIGRpc2NhcmRfaHdjYXBzLCByZWFkX2h3Y2FwcywgcHBfaHdjYXBzLCBlcmFzZV9tYXNr
Owo+IEBAIC0xMTU2LDcgKzExNTcsMTQgQEAgc3RhdGljIGludCBzcGlfbm9yX3BhcnNlXzRiYWl0
KHN0cnVjdCBzcGlfbm9yICpub3IsCj4gIAkJICogU0ZEUCB0YWJsZSB0aGF0IGluZGljYXRlcyBz
dXBwb3J0IGZvciBQYWdlIFByb2dyYW0gQ29tbWFuZHMuCj4gIAkJICogQnlwYXNzIHRoZSBwYXJh
bXMtPmh3Y2Fwcy5tYXNrIGFuZCBjb25zaWRlciA0QkFJVCB0aGUgYmlnZ2VzdAo+ICAJCSAqIGF1
dGhvcml0eSBmb3Igc3BlY2lmeWluZyBQYWdlIFByb2dyYW0gc3VwcG9ydC4KPiArCQkgKgo+ICsJ
CSAqIFRoZSBvY3RhbCBwYWdlIHByb2dyYW0gYml0cyBhcmUgcmVzZXJ2ZWQgYmVmb3JlIEpFU0Qy
MTZDLAo+ICsJCSAqIHNvIHNraXAgdGhlbSBlbnRpcmVseS4KPiAgCQkgKi8KPiArCQlpZiAoKHBy
b2dyYW0tPmh3Y2FwcyAmIChTTk9SX0hXQ0FQU19QUF8xXzFfOCB8IFNOT1JfSFdDQVBTX1BQXzFf
OF84KSkgJiYKPiArCQkgICAgc2ZkcF9oZWFkZXItPm1pbm9yIDwgU0ZEUF9KRVNEMjE2Q19NSU5P
UikKPiArCQkJY29udGludWU7Cj4gKwo+ICAJCWRpc2NhcmRfaHdjYXBzIHw9IHByb2dyYW0tPmh3
Y2FwczsKPiAgCQlpZiAoZHdvcmRzW1NGRFBfRFdPUkQoMSldICYgcHJvZ3JhbS0+c3VwcG9ydGVk
X2JpdCkKPiAgCQkJcHBfaHdjYXBzIHw9IHByb2dyYW0tPmh3Y2FwczsKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmggYi9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuaAo+
IGluZGV4IDFlNDllZDU0OGE3ZS4uYTZmMzVkODBhNGEyIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMv
bXRkL3NwaS1ub3Ivc2ZkcC5oCj4gKysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmgKPiBA
QCAtMTIsNiArMTIsNyBAQAo+ICAjZGVmaW5lIFNGRFBfSkVTRDIxNl9NSU5PUgkwCj4gICNkZWZp
bmUgU0ZEUF9KRVNEMjE2QV9NSU5PUgk1Cj4gICNkZWZpbmUgU0ZEUF9KRVNEMjE2Ql9NSU5PUgk2
Cj4gKyNkZWZpbmUgU0ZEUF9KRVNEMjE2Q19NSU5PUgk3Cj4gICNkZWZpbmUgU0ZEUF9KRVNEMjE2
Rl9NSU5PUgkxMAo+ICAKPiAgLyogU0ZEUCBEV09SRFMgYXJlIGluZGV4ZWQgZnJvbSAxIGJ1dCBD
IGFycmF5cyBhcmUgaW5kZXhlZCBmcm9tIDAuICovCj4gLS0gCj4gMi40Ny4zCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
