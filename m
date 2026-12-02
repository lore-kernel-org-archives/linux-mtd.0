Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520E4606A323
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 15:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yxpEA4mM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=pQ6snXDg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=p2PHuvO8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HPBuuOfeu5k4kch62Q0a8lDqvT+AMy6wH3XCfa01Euk=; b=yxpEA4mMVf6HL40wB7QF1wKcV7
	l+8/ZP9ZqOQWrtVrYu9RUsW2ln5DXqPycB54W+454CzdBNzxJTVKg4mOwL1hKp49oJkyzqjiZrAKD
	FYd2osurH0pRPhd8mMFlVcfXXqMzywuDdihu4X8g88NZe3ks+tB0HWLvF7Fga2uDAHnQmL/JnmeQ8
	TMV1JMMUrmzxf95fzKDPqKPDitvYxy6lZvKURrVhVyv9RuT8K8ZYHjhIptSmNtLBjKXgKGvsGjUYR
	E7yZ2UfWcPKIfSY9EyNhwht4BwA3yIiiqkK3/sfeBc1leVAlTUHxWp7p0qxDOv22gaSAHCoqW4osK
	Bccxtc7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm7c-0000000Bvhp-2Gmu;
	Wed, 02 Dec 2026 15:19:52 +0000
Received: from mx0a-00128a01.pphosted.com ([148.163.135.77] helo=mx0b-00128a01.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm7a-0000000BvhV-1hGf
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 15:19:51 +0000
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERIde2714680;
	Wed, 2 Dec 2026 10:19:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=+XI4ICdN32PEIr5FQoyJZHklUGKkTD0U8to4RYnWTws=; b=pQ6snXD
	gXKcs7qtlX5QAsiI+hlsetFJcUD3wyNSTaQfCK6Qs+1dxqP/0TeFWfKaUaaccc7k
	rSi1yltE+jmMIKquv3RSb1ycuGXTwGdhuUtCUxPAONjH6++v0rBDu4y96BgWvtd5
	cc0sKgE9p1Qd2FisK6i5274BCw0bkcrlk3vfqOM2YSjkccbzaSsDqxYWB45aEnuQ
	JForpeh7YiGbrM1tXCBlDZlmiV5NWcQS6XoIEEKmd34PpJDfa2+n7iDf422E49cX
	epOulow8BGqL4ixthSqMHd2BSbfGGDa4Oe28wisi0DNW5HKWCzSMwJiS7wInM+yc
	YipqxgIdkYbt59g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=+XI4I
	CdN32PEIr5FQoyJZHklUGKkTD0U8to4RYnWTws=; b=p2PHuvO8Hwdb7ZeJfIUm1
	0CPpyeMeGHS53Qti4zt8/gdPaqvlfVufVBAHgtYL+b+NM5eEEmyNjvyPTMILaohC
	Ix+YSF3Ldd100rYmLrpZPfEglfmcigKVCy+RKdVx/yULc/xM2S8laR+QBcRVE7Ox
	14tCy+XnHuuNEIcz5bMq1w71XBY3Obq3izst1kXQMjC0lLJ8nBaY3YOqnzC/X0m2
	YwgkIPt0mIAidqE4jrbnza5NH0ADwHLRzpSB9m2AmzrCo4uvcabQJbBbuRfhxVwa
	cTwYt4LVsJ9tp9HdXXUFbyWh/j62/2qflTszpQ9wKVP/0fMV/PiW/sNSZMrxm7kL
	w==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxq2j5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:19:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K0O3hNS0uz/nwKhV5KH06VEUiK/qVxbzIn1NgixbdYzG9MZ9XdGrN2GJNiKNkAt30f3kNE/og0ixvGyN9pHhVr8vv8R9qd5YRHkQKun7ILUzwRYG/jYHfoJNrAEVgRYVx4ShdK8rK2zPZPILKO4fmEVVnhto2HdreBdtMfU8oKx84nZ8TyuRgKAU0Yxvb1LxTdE53aUs0gwboWMxTd6hZN5gE9JVp1HZfzOD1ktH1T9Qk4ckSMAWDCv0W0kgDzDJ2wN90AiVkNMqfk6+CY8svYTwpSpTMGskyOWjouTrddD0aVMyAITtFxtHyoB6ck/MnZzVuuWbyb3Tix+FBEFmVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+XI4ICdN32PEIr5FQoyJZHklUGKkTD0U8to4RYnWTws=;
 b=ikFbgRHcJqiq3X2dP1PrSMlnoWOfiaqyA9TRsnv4WZ8aIWINQbDul7kjnMLQN0AoE8IZJr5DkYX5aE16KbUtshLBz5ACt8rf7+IYpH87i1BQLE8da6xOPaZynz6DMvidkpVFpwb52MSzEeRE6s96q7x4K6v1KKAswMfV6PWNkSREvgyUY5pwHZwMysui0UC60C2jgaE/ZVRAmdjsN6DwLLu5WndWNTPlNd95xqGS0cZv5KPqx+eaUG3dz6Ytg8x37H5fpqLdlkBHPsb+Md7oqp4y79sDH3LRYImmwN41edsv2NgNPd86yOl8QmKUFSAebByPrPUwL++WqTQOkIYkHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ0PR03MB6438.namprd03.prod.outlook.com (2603:10b6:a03:396::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:19:33 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:19:33 +0000
Date: Wed, 2 Dec 2026 15:19:22 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Takahiro Kuwano <takahiro.kuwano@infineon.com>,
        Miquel Raynal <miquel.raynal@bootlin.com>,
        Richard Weinberger <richard@nod.at>,
        Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] mtd: spi-nor: winbond: Drop octal PP support for
 W25Q256JW
Message-ID: <axA1_pllIYVQb1Rs@nsa>
References: <20261202145124.483873-1-paul.cercueil@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261202145124.483873-1-paul.cercueil@bootlin.com>
X-ClientProxiedBy: ZR2P278CA0064.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:52::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ0PR03MB6438:EE_
X-MS-Office365-Filtering-Correlation-Id: c4ca44e7-2800-4963-2aa5-08df5087ab31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|56012099006|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Y/UCkxJwZCLz77PQnrGgroFuefo2bZH9VvO/wJ7QHovwDLsjheZG0UFNvKXo959db03zapgVTcJNoFQNNBvjF3YNvKkZ25OJG5aoH7zlhbiNx5wiNJe75cCSAKcm/maMVjrStDiF/7rvl2IdmzXm/Wu0qMT7ivhuaUupC5NSTqBmOJVmp1/qkzqqG/XixKYzSLqrfIXfKzYlrXmy++/E0PiQShd0//+m27a5+nZb/5HeM+yoOCu32G+tnDvRtFPxqtCI8VLJYL6R83vtfdIxpr3XQICKc/lb9dYbzoPamn0gmyMItq9vPSIWuNnYUyILN4JQeKlJ/zPUkJRAbwfjWz4sJ0p2rmD+/6cfNJix3k+R/E3Wn+nCYfVDABUaCVJIc8IRJBgehl17ldzVNyimOAXOm1YIgHhDuz3hyqmGnmqfF/8p9IzxP8K8iNx3ATWcX8vLROT5TOVx/8XJYfg0SjonTSgsovImrJs59PD0ww3upJ7DF2cTQKfI6o55RbdncagVHDLPThVVf7l/LGkx62pytmPbHFQNhcor2iw/T+XCIFCyYLv0jpvqjfssrl8ELYM4FCdJjPruCzBrHDqRZtoYXlr8Er+8/iR4e3rIaIKc12TX7qKRAfmKUErDFzbn941LuVcoBM7pPUu8TxvE/ksEmwkYmwRKed2kdfFKDlM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmowR1VMSlVLYTYvU2J4SmVhK3FBN2J0RnpwZGM5UFBkdW95ZFBYZ0hOZjdR?=
 =?utf-8?B?VStsT1ZGaGU0YlFrdkcwd21zS1RZcFowZGZMNFpTSFd1bzdvdWN6cDVwajZ1?=
 =?utf-8?B?cEFkaVlOZUFrY3JCWEFqRHpKUzFaL3cvcDdSYmdBYjdmaU5ZYmcyUFJGQlE0?=
 =?utf-8?B?Z25NeGtobGc3WVo0RDJCQ1pFaEU5dEZ2V3BDaE5RdGw5Yk5EQVFJcDRJNDNX?=
 =?utf-8?B?VER5UzdIZFlSb3lzdVBhK2xGM3FRM01jN2xiYkpkMXg1SEQzMUl3VFJ0V0hG?=
 =?utf-8?B?bGlzN1hFUldNOUh6VXNKb0RHWjJHcWdLemJnVEJhRWRWNGpxSUpoREsvbHdE?=
 =?utf-8?B?TDhtZkR3ZGs1YlNTVktmejd6WnNjdGJxQ2ZobmhQQUdLUlo2ZXpmeWZkYVJ0?=
 =?utf-8?B?R2svTTdSb2xBL2Y2dUFyZXZTclZETHZWNUNjMXdCWW9xbCtkNzZJdlJvMDRM?=
 =?utf-8?B?OE9vRlhhK1Q3ZnR5UDk2VVBxYW5OQmdPVW96NEtZWDVlb0ZXUWNmTWF1NTlS?=
 =?utf-8?B?TGZsQXZYZXdiZGtEcHRXTjcxeEQ3M3JzcnB0V05kOW44MXNIMkprSkFUM0lT?=
 =?utf-8?B?L202K2tzWGIwSm1jcHdkdXREMFRmdUJLUUl2aitDa05FM2FFd3NFR01hejRN?=
 =?utf-8?B?bGRwenZNOTl6UktuU2R2U3I3RjBhRWVhcmJ2MHhTcmpWdHJkSGF5Y3o0SC96?=
 =?utf-8?B?YmlwSVVVNHZwTXJ6N1hSbExySCtLOEdYbThFTGtPTjVRS1Y2UXFKVktIK3gr?=
 =?utf-8?B?dTM0T0JaaDk0M2h0VWc4R1FrSGZidytJL3VZdkNlUzN6NVpUUEs4R24yV3ox?=
 =?utf-8?B?WWNScHYvV25NUEFPRWFUYUd3TnV4WU5FVVBEdUk5TmNzWDdjRG83cGkzOVkv?=
 =?utf-8?B?ZnhpR2FuOHpnZ0FKNTJ2TWt2ZlZTSVdaUXpUKzhJbWU3ZkhabVRkTWY1MS8x?=
 =?utf-8?B?QU8zZEtKWkdYMHZUZlpsWGwvc2d6eFVEZi8rNElaZ2VkUFpuRlBhQTh4bVhl?=
 =?utf-8?B?cUc2d2lhZUpEbDdyd0JFYTBISHBOdjdxZGtJYkVZdlhKMk1ST1QvMVVab3Nl?=
 =?utf-8?B?eENCQ0E3NnpmTVhDcHdDUEs4SDVKU081K3FlamNEdWJTMW1FZjVsSUFXM3k1?=
 =?utf-8?B?N2w3UjQzeEJTRERXZXI0dFRlTCtjeHk1NU1pOEJuTSthNlJ5aUF6N2JDMzJw?=
 =?utf-8?B?Tm4vaVlGM2dhRGY3QlQvbklUcmtqZkp3ZE84ZHVVWktoVW96U2dRY2xWVWVX?=
 =?utf-8?B?RHBXK1k3M3F0Q0FvMGNydGhGZmVTOGUvVmZncTBZZUNpZnpjdW5KdytBenFJ?=
 =?utf-8?B?dU83UTRhU0R2S25MeE9lcFNlZC9DRzhRbXpCaVpZeWpEb25XNmZTbllxRm5N?=
 =?utf-8?B?bzJhRC9hZTM1cGdpOE1tTUtqUURKNEt5QTJYcVdxekl1TWFzVStYNmRBNXZL?=
 =?utf-8?B?aG9uQ21ScUtlbG54UGp5US92VVBCdEVXbWNpTlRlNERGeFR4Yi9WNW04V0lp?=
 =?utf-8?B?QkRlRVRTMmZtSVdOTTZOUUJoTDlVZjNod040dTN0eEhSVkErempVRGZiVkZV?=
 =?utf-8?B?MHlmcUFyODNzYmxjRXJ2NVRMWlZXTWs2bERrZkNmRW1xK2xQbmFHL1lLQUVG?=
 =?utf-8?B?SURQb0xkbUNndlZYZVZLUVQ0NVV1TWVQc3J1dGxvQVQ1VmJ6NHduRGpYd3Fy?=
 =?utf-8?B?ZVZLU3JQNWdMZ3g0M3lxMmw3YWlHdVJmQzY0MERTdjN3akh0ejI4eGM3dnpF?=
 =?utf-8?B?VUNVYTcwWXF1dnorN2JESVNiTVlGZ1RTM2tWZU9NU1Fzc2F1eEk5WjYzeFJt?=
 =?utf-8?B?Q2lNbUt6RUNpR1VLbjBHbHNnYmRDd2tRWjgwb0xYV0tPNEVCbnZqdnVFRGtW?=
 =?utf-8?B?NzlyZW55aGpNcmprV1hzeE5ad1krcGtOMkRGdkFDREltQ1BUbC9tVXpQUWZw?=
 =?utf-8?B?WlExRmF2RXB2UzBYSDVDakcwdHYxeHE5RldIMzhaT0lJVytUenIxZW1yTVd1?=
 =?utf-8?B?MWdmc21ZQ0Q4SWNySG5mS0VuVlNEY2hmdFpVRkNGalZaeGJia0M2c0xUdE5O?=
 =?utf-8?B?a2hBVWplQnVwOXRzaGVNc2dNdmlLc1B1K0hxWkFKak5CK2xBYjhldzA3Y3dN?=
 =?utf-8?B?ZDVMQi9neGdMVUFISUYrWnBKWkwwK3JUZFBlN1JtQXN4NVhCbUM1Z1VINE9i?=
 =?utf-8?B?WkFnaHdBQUpqUjNQRjZuNFV6em16TFAwOERCZWhLeXRrVE04R0VrS1lRcTRW?=
 =?utf-8?B?alFBTjlScjhsYmI2Wnc3M0VnektzSWk0d3RDayt4L0JuR0xXK0oycjU3azRE?=
 =?utf-8?B?ajZIeWhyWUNEalRYQi9FOGJ6a2thRklkWGV6cWVTWnU4d2V4dGF0Zz09?=
X-Exchange-RoutingPolicyChecked: oHs2I2rq9ZTDRAnFGO86U30bNIAg6ZhXAz8O97FKj4moK4evnuvj3QkYz9bzEo1fnOaJZ1tb1yYNe+Dv9H056Nm8dqltXSxRqcstcYRIenHBtG1DVmurZOeL4PR4mlK9d0IrzPe/UCKL4UL0pRIH94GjJrlTUrufsUlu5SJFSXUzYitqI6hC627iO6bKC7ggikVLmx3H030hXbLiZvxugfGf2aZI9Tkh7MJlFvSxxW1jiryJOhXDSIW6J4ROV/1Qwcuwc/Lc4ds/5Lcz+KKbbhL2/5VndmcztOlUFxfp9AkkrQHsHmjbgmojZHPlaLWA4MGvEvfvkSG8Oar37S60mA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4ca44e7-2800-4963-2aa5-08df5087ab31
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:19:33.4103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3q5JjVTPSvKtb3ugCcUr3DS7o+V0YGE3FnshKn886Ygc/gXxdAJGD55Y7qe1YXRxjNM6DO7rj2T/qJMe2wKFWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6438
X-Proofpoint-ORIG-GUID: 1R1cMVHqbp_1j7lk15SIYf4YxtcaEGP8
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b103709 cx=c_pps
 a=8SVoR3TXwnQnu/Z+5+8XkA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=JfrnYn6hAAAA:8 a=P-IC7800AAAA:8 a=gAnH3GRIAAAA:8 a=zuefeJPW0hfRnFtJPrsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1CNFftbPRP8L7MoqJWF3:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX2QhxSijgpYEO
 9JXShUy9+HEAwhlCt7OL26+5JrlHGGFhHhnOUh9MekyTK90AU6+S25zd9mEmt5Hx2vcUl7PnBd6
 zy07rqK69diLj4frfV3d+gTvOahXFLSuiWAz+TnDAwN3djLrNdbD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX4VP/gSq19VHf
 NI8VgYlbSSefO5ZBcpRcQLeLCKZ9KlEdx8lWE29L3tLQZ+5gSXWUenLnmc/oSDVbBxDUzrk/p1r
 sgG9/YTTBMd5knMpkSadQw/XXqz4Kld8kKtYmOcQedkVgrgOO6I1qMeUCQtm5Bm9NKpYhrCADVD
 gnTCJwb/slI29iIIeUX34XBa9Uy3iodWFGuS3J7AbHixIrIR8EqS8mz3u3H+gLmVR9QVP84nwSk
 ooP4pVwzhiKgJlVlx2JBFHjX2uJZ+TgTrks4sESwC29llokR6U3ZisfYYjSttPOVLa+XVA1tuN0
 VzNhsR5jNxDVv0qtFKlwVzp6LvMDuaBhtIwxF2Rh8Nsl6NUdZwfjjRbKsBefHHZnlYcxfzysAB7
 Kmxyec8zPoGWkNKLbinQdOyaTMsgcPPfoaULTWYBw7lpVhg5I/muQ+pabAcUfku8DyoGvTV4CbK
 tqs22vyR16CK80cG6ZQ==
X-Proofpoint-GUID: 1R1cMVHqbp_1j7lk15SIYf4YxtcaEGP8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1011 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071950_573720_E1625FD2 
X-CRM114-Status: GOOD (  22.09  )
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

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDM6NTE6MjRQTSArMDEwMCwgUGF1bCBDZXJjdWVpbCB3
cm90ZToKPiBUaGUgVzI1UTI1NkpXIHJlcG9ydHMgc3VwcG9ydCBmb3Igb2N0YWwgcGFnZSBwcm9n
cmFtIGluIGl0cyBTRkRQIGJ1dAo+IGRvZXMgbm90IGFjdHVhbGx5IHN1cHBvcnQgaXQsIGFjY29y
ZGluZyB0byBteSBvd24gdGVzdHMgYXMgd2VsbCBhcyB0aGUKPiBkYXRhc2hlZXQuCj4gCj4gRml4
ZXM6IDY4ZDcxMTVkNzdhOCAoIm10ZDogc3BpLW5vcjogc2ZkcDogZ2V0IHRoZSAxLTEtOCBhbmQg
MS04LTggcGFnZSBwcm9ncmFtcyBmcm9tIDRCQUlUIikKPiBTaWduZWQtb2ZmLWJ5OiBQYXVsIENl
cmN1ZWlsIDxwYXVsLmNlcmN1ZWlsQGJvb3RsaW4uY29tPgo+IC0tLQoKTEdUTSwKCkFja2VkLWJ5
OiBOdW5vIFPDoSA8bnVuby5zYUBhbmFsb2cuY29tPgoKPiAgZHJpdmVycy9tdGQvc3BpLW5vci93
aW5ib25kLmMgfCAxNSArKysrKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDE1IGluc2Vy
dGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvc3BpLW5vci93aW5ib25kLmMg
Yi9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYwo+IGluZGV4IDUxZjZiY2QzZjhlNS4uNWNh
ODg3NDllYWFhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4g
KysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci93aW5ib25kLmMKPiBAQCAtMTQ3LDYgKzE0NywyMCBA
QCBzdGF0aWMgY29uc3Qgc3RydWN0IHNwaV9ub3JfZml4dXBzIHcyNXEyNTZfZml4dXBzID0gewo+
ICAJLnBvc3RfYmZwdCA9IHcyNXEyNTZfcG9zdF9iZnB0X2ZpeHVwcywKPiAgfTsKPiAgCj4gK3N0
YXRpYyBpbnQgdzI1cTI1Nmp3X3Bvc3Rfc2ZkcF9maXh1cHMoc3RydWN0IHNwaV9ub3IgKm5vcikK
PiArewo+ICsJc3RydWN0IHNwaV9ub3JfZmxhc2hfcGFyYW1ldGVyICpwID0gbm9yLT5wYXJhbXM7
Cj4gKwo+ICsJLyogVzI1UTI1NkpXIGFkdmVydGlzZXMgb2N0YWwgcGFnZSBwcm9ncmFtIGJ1dCBk
b2Vzbid0IGFjdHVhbGx5IHN1cHBvcnQgaXQgKi8KPiArCXAtPmh3Y2Fwcy5tYXNrICY9IH5TTk9S
X0hXQ0FQU19QUF9PQ1RBTDsKPiArCj4gKwlyZXR1cm4gMDsKPiArfQo+ICsKPiArc3RhdGljIGNv
bnN0IHN0cnVjdCBzcGlfbm9yX2ZpeHVwcyB3MjVxMjU2andfZml4dXBzID0gewo+ICsJLnBvc3Rf
c2ZkcCA9IHcyNXEyNTZqd19wb3N0X3NmZHBfZml4dXBzLAo+ICt9Owo+ICsKPiAgLyoqCj4gICAq
IHdpbmJvbmRfbm9yX3NlbGVjdF9kaWUoKSAtIFNldCBhY3RpdmUgZGllLgo+ICAgKiBAbm9yOglw
b2ludGVyIHRvICdzdHJ1Y3Qgc3BpX25vcicuCj4gQEAgLTY2Nyw2ICs2ODEsNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IHNwaV9ub3JfZml4dXAgd2luYm9uZF9maXh1cHNbXSA9IHsKPiAgCXsgLmZp
eHVwcyA9ICZ3aW5ib25kX25vcl9maXh1cHMgfSwKPiAgCXsgLmlkID0gU05PUl9JRCgweGVmLCAw
eDQwLCAweDE4KSwgLmZpeHVwcyA9ICZ3MjVxMTI4X2ZpeHVwcyB9LAo+ICAJeyAuaWQgPSBTTk9S
X0lEKDB4ZWYsIDB4NDAsIDB4MTkpLCAuZml4dXBzID0gJncyNXEyNTZfZml4dXBzIH0sCj4gKwl7
IC5pZCA9IFNOT1JfSUQoMHhlZiwgMHg2MCwgMHgxOSksIC5maXh1cHMgPSAmdzI1cTI1Nmp3X2Zp
eHVwcyB9LAo+ICAJeyAuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4NDApLCAubWF0Y2ggPSB3aW5ib25k
X3J2X21hdGNoLAo+ICAJICAuZml4dXBzID0gJndpbmJvbmRfbm9yX3BhcnRuYW1lX2ZpeHVwcyB9
LAo+ICAJeyAuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4NDAsIDB4MjEpLCAubWF0Y2ggPSB3aW5ib25k
X2p2X21hdGNoLAo+IC0tIAo+IDIuNDcuMwo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IExpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdAo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtbXRkLwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
