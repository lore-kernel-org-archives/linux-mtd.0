Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD3B606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 07:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KGLzsI3L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e8U5/6Kb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YxkCFQ21PvKJlotXY05EGWa12TKkaws6NZnesE+DPRk=; b=KGLzsI3LwgNHpFsb7ElNju8lqJ
	UTfP35fiVHlDFcUABY9+Mikyo3IHuBiIWDLIyuWFWo45Kub2UUB3AgDOIBIh4dABqJ0BlgcY8tYD7
	VxqpSHp7/rT9rFVOG7J7coYZRXz5ohqCHwcj1YVxxYQCmkalIPgj4B6wjrFkqkCIu6OGInbpXM2WT
	4rJueE/sPY+583MFh474tlo6IqQfvZeXZqx1LpxrOm+JNrPqeWXe8UR/8pXL3dHKfyyfxt9lf29ex
	ixeZWobLsdtdHzrMimpli6cVCq8fsYrl0lqyHqAG5S1ff9OTX9m7E1eTcCn6Yff3s3L+iB6oTWMSr
	tjmgUtOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1h8-0000000Dmrz-0Qx7;
	Thu, 03 Dec 2026 07:57:34 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1h4-0000000DmrX-23Q6
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 07:57:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284650; x=1827820650;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3yX8uBhTWlbZKFL8QjM6qGD7/8G9vlH4U5WmU2uOCO0=;
  b=e8U5/6KbTrRuep6JzDx9Hf62j5k0pjdMo/Xh6lUXBqiCti2lN6A5dy56
   HN5uXk6yCa9nzZFAQKNK07gmNwDv9ip6m0rhpcr37NYGezEETe+ndSH+7
   9LiKPrNz+2GMqnfhC/d3alAo5SHnsW4OrLTi6n+YTlbjR44pBW3wg4z1e
   PpY0w0Dj5fbtzUE7Tndy6vKGi8iGfWvzpXyQk4mVpMxw/PGvLDt+Ehntl
   uo8B3RVZbAZJJ4fwT1gZum7B78V9/gpO57/zvyIiasIrPBkPpwXauWbL/
   xUSVVeoUQxmTIPtUMCmhgK/4k41+iJxjGVyTg5NUW3EVPJ4WkvEbScKIk
   Q==;
X-CSE-ConnectionGUID: k/1pLzD9SUyUG1lRcxLyrg==
X-CSE-MsgGUID: 34MYANZtQj2b50DYQMBUPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5140025"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5140025"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:57:29 -0800
X-CSE-ConnectionGUID: SxZlDp2rQvWhjb1DCpWRYA==
X-CSE-MsgGUID: /g9a2aahR2+T+9bVsu+T8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13550348"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:57:29 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:57:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:57:28 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.66) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:57:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bNiWJOWwVjVfCx3BgrXKxZ2g2Xkn7nNb5PJ5qa6/WuWcU0/eRs1EU2TXmsK+cMCnLz7KpQXusSMDGKOyfySYXy9n/5CjVsUBJlR6XAQrMsIAWtn8kfIfR0MNQC0bmX4AXCDh/HGUCC2tjWDaZvycCmQUWW7AZP+MeAU+gAM5DMhK8HY5Zn3Rsxkw5GxxrsxncGiX8f28WCYV4GL550ocHGGd1ZcpXlPmPr7mtoYjVRWY1m4vDrpcJLcuubliRBMtYtyOJuIXsyn0+HEGkl2UeZhw2pMDnGhclXm6IjqvV6R5O1QM+B96Gox+Fh0jh8UTDWIJ8QUBcPGUMK3jVhyvcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3yX8uBhTWlbZKFL8QjM6qGD7/8G9vlH4U5WmU2uOCO0=;
 b=VRXAE91+bkFbAUwVI2ddLNnUDhsMkIuiqLgAjF6iiKeJNd1P2EjWNUv6ZFlPYSkEOM39+YtXUirzrl0wVL/koqBOXL6DUVZpoAb0YDUz6RHdqn5BcDFzAACHB4m/HRXoqogD1Cq1WEIs3bDtX8d9oIvgbP3wTn0a+21Wcsc2idn2NQJwjzyU2ZZUgwxY5W7hWO8qc5pNXqcfo06UwiJJKXkZdc9ChWf3vmV/jg/jh/51ieXUYcG+Q1hfuZMnAlOpHb1WLDZTlcrtRLA37U0aW14gyX9qPpieY1DRi7oS9mt1duTzSv2C3q0/XrbiNieBsvJBuCGj1MON/exdT8j/JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f16) by CY8PR11MB7846.namprd11.prod.outlook.com
 (2603:10b6:930:79::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 07:57:20 +0000
Received: from DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
 ([fe80::68f2:2249:d31c:a109]) by DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
 ([fe80::68f2:2249:d31c:a109%8]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 07:57:20 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Richard Weinberger <richard@sigma-star.at>, "Richard Weinberger (sigma
 star gmbh)" <rw@kernel.org>, "linux-mtd@lists.infradead.org"
	<linux-mtd@lists.infradead.org>, "miquel.raynal@bootlin.com"
	<miquel.raynal@bootlin.com>, "NG, TZE YEE  (Altera Corp)"
	<tze.yee.ng@altera.com>
CC: "horms@kernel.org" <horms@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@google.com" <edumazet@google.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "miklos@szeredi.hu" <miklos@szeredi.hu>,
	"vigneshr@ti.com" <vigneshr@ti.com>, "david.oberhollenzer@sigma-star.at"
	<david.oberhollenzer@sigma-star.at>, "upstream+linux@sigma-star.at"
	<upstream+linux@sigma-star.at>, Richard Weinberger <richard@nod.at>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: RE: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
Thread-Topic: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
Thread-Index: AQHdgvsKkjTKLhMAhEqGXTlgoKdoibdK8UOw
Date: Thu, 3 Dec 2026 07:57:20 +0000
Message-ID: <DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
References: <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-10-rw@kernel.org> <sashiko-outbox-240772@kernel.org>
 <JYKaXV3rQCOjCwABKp40ow@sigma-star.at>
In-Reply-To: <JYKaXV3rQCOjCwABKp40ow@sigma-star.at>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF2B3CC4BE4:EE_|CY8PR11MB7846:EE_
x-ms-office365-filtering-correlation-id: 231d5b82-1049-4ad8-6680-08df51130e9e
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261021123027099003|261022075727099003|4143699003|11063799006;
x-microsoft-antispam-message-info: Ia9jwu+Dj/cC2ekC5dR8CrCdWRtcLVD3SDAuujeWZcAhpEQmmLDR7Rjv1Jp1YioPKXdJMBQpuTdmgZITUFPBMtUsurzTygQ6lQIM2bQiTkWeOPY+Yhl50OWO5xjyTvI9pAaT32niAxtx1iw8GPzxJ3zXMAC2pCVO7XNOji90uhK6iIAUemyxzeEwEJ82axO7+pCXeXIBWezu5UBzhJ9zBsD7NZoe+asWImonajGYpgeBtdsojZPQdoGflxSwciR2AiSO0QhPdZzy93xD7kZXM5pzCQGUNqE844Z3OIFuELVktVewb+q02VOr/PvQx5L9SLkD99rofTMdNcSlJczKx8P2HOUXMTlZCPRafNLtvhRwRqU78RPTlCDMECdKyTALZiUJPU5MMUcxj8QDjzc59GpPD2HpwpD9nQq+fxS+pAnu7Z/27enoD0My3rbuZJiunHTniPs/EM8KIb1OSzTZpd2ABBJysRZTxL4tpgOzJGhI0HyWxjrQ9Bf/UkoeBKIufyTFL4HpIxoIN6UiR27eA4mUnKFUfJvQ64BcwHWskcW3EiG5n4DAA+vaKQ0XiI+gk+V6SG2qpvXlxzPgUeLyiw6jkZmq4gCC5QPKB+zvgHtKxsBVed8LzEa6X/LTZzlY7vSyjxjOYAx2kP8F6JlkJq8C1s85OQErk0RzZmNQncjZW1io3oDufkcYSdkCuMFk
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF2B3CC4BE4.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MFMxdGlhRVJxTUN0MUdzdTF4Z3B2aHdXK0ZwTzkwanpRSVZuNEVEMnI1WElr?=
 =?utf-8?B?SzJzVnc5ZUhPQUVsUEtjeUl3bHBCeEZTczB6NXJHdVN0ZWVnQnBIeGR4RVpQ?=
 =?utf-8?B?dGFYTVVtUXF4NTlyYWRpN2FvUHBIa3RycHllU0tCa0YxSDFHMEtkeHkrM3pT?=
 =?utf-8?B?SHdyRDRQcEVUWUx2YTlXcEhzV1ZOL01aUzBEVHR6TlBWSU9idlluUUdtMnpV?=
 =?utf-8?B?d1M5Yy9uMTQ3UTdGZ3p6dTBld3VOOGdpdFhPT3VraXpURkpnbjAyaHRackhR?=
 =?utf-8?B?eE9JSlNNRW5YTVlWL2N5UlJMSzFFdlIwcmU1SzBVVmw3VHF0VDBKTFNFR28w?=
 =?utf-8?B?czh0SDRuYzMxL2hJRlZvdG5jTlFLNzFLVkF4ckhZaVZ1WmZOdi9BWEtXYXBo?=
 =?utf-8?B?eFB3VERaMi90dzZ5Y1NZSjEwcks1cmkwTzUxUkV2bGpsOUdEcUpMVEZlMWNO?=
 =?utf-8?B?bUF6SGFHTGZCcmpvd0MyNEgvdnZvZjFYZWVyVHNSZXkycFA4WGI1R3VDaHFs?=
 =?utf-8?B?M242N0lGekppNDFmczZhYlZHNXBKMG5WWGtiZ1VDbVo3cXZMTDc5S0RtdDI4?=
 =?utf-8?B?SkdFcGIyRUw1N0U4dGNEZ2VEaHphZFhIaGExUVhadS90U3Z1MmJQVXZwSHY4?=
 =?utf-8?B?aFFWZVpYYW5NNDhqZXJnbW1RRzYzMFhtckJDUTRsMXRBczlaWXgrL3o2bDkz?=
 =?utf-8?B?VXRIQTBzcC9UaE05aTA2WlZXa3V0cU5md2RBUWh0TUQrdUI1T2ltRXR0L1hP?=
 =?utf-8?B?TnVyVEFvT3lYUDhwMmZrd1pLVUZoY1ViZmsycWhib2FJVGZ6WGZKamx1UmQ1?=
 =?utf-8?B?SlZwWWdHbjlYakdWYm1lblZESUQwSkRWRW8yR2ZoUk9YRUZSSXhaZER4bmJ1?=
 =?utf-8?B?OTlFbnRJRm5Vb0tkay9LdGRPcTJZT0lqYUFvQUtlR3pkL3FLMm5DNkhINkpX?=
 =?utf-8?B?RTFWTzNMdWJXdEF5VHFiS255cUhkYVovVkZCT0w0elltMXNTRzJ5QmYrSkJP?=
 =?utf-8?B?NHpXazNOd2FMS1p4Q09wSnpmd2w2NVFoWnZiZWRrbElqbTJFUXNVLzJ1SGJY?=
 =?utf-8?B?ZUxoMEw2N1c5WlY0MGFNU1VhVmFtSlFzU25aMEtpcjVKTHBjeE9WSVNidGcx?=
 =?utf-8?B?L3BmZDR0emNpd1VFanI2bC9PRWowdTF3MkZEdlRoRUswV2lCYTFRN29TNjRn?=
 =?utf-8?B?Y01YTlluNlR3Wmo1Yks4K0w1dEI0bVR0YUQ5bGwzb0tiRWNtTnpXeGFMbERH?=
 =?utf-8?B?VWJEZWFlRkorZnJsd1F0VzJveXRSalF1dkZuVVhBUWJhSDBiR2ZDaXgwdGM1?=
 =?utf-8?B?blVrSlBrVWJubXRyR2k0OTE0ZTQ1SXNYYmxOY1hCdkxNaHlmYkdJTTNUS0pu?=
 =?utf-8?B?a21FL2o2WkF6Y1Y5Nm90d0E5U2w1SHRCWVlnbmxGYWduekt1NXoxWkJoRUh1?=
 =?utf-8?B?SU1XYzlKTXFzdnZBMjlsQnc4UmYrLzJMY0xiUG1od0ZjMjFENW5ZWVJHT3h6?=
 =?utf-8?B?ekxQMWhDY2h2SmhLQm9ROHBXVjhzWkhZeDlldWlETi96VWJvWmdJS0N4aG1J?=
 =?utf-8?B?U2M2VHFhZVJsU2ZscFN1ZFVCSjIwUEFRU25SbnNnYmJCVmtSZU8yeERTK2Fw?=
 =?utf-8?B?NVhGejY3N0wrZ1QwSkdUcjVIaFFQUmpER1kzRS9hM0ZVLzhxSzFZYi9EMmc1?=
 =?utf-8?B?cmFDQU5DZis0WGNzZmZGL1NQWUdoUUd0Q0pyWVBTaEs4VG1QdWlvNjNZV1gy?=
 =?utf-8?B?aWlEMVRleVVIWHNqbGFzYmRGamRERlY1TjF1dGRlNmF6bTFiQWdRRitSZVc2?=
 =?utf-8?B?SU5RdmVCS2xQb3JYb1E1M0FlRXc1Vkg1MDlmbVZtODVIQTZXcmJoODFVME1k?=
 =?utf-8?B?U1pkejNNUUVhbHAwR21XNmFyL2NZT245djU5ZVorWnoweFp0WTFoNXZLeDln?=
 =?utf-8?B?Z3htdGhKWkpORlRuYU82ckhRc09TUms1RUFCUzlvcUVyK2IzUk4xUC92R25x?=
 =?utf-8?B?eHR3MkR0TkMrT2YvZHhVU0ZzZ2IrZ3Rwa3NYYlBXLzJINTErTHc4em1VTXFH?=
 =?utf-8?B?VCt3RFNCbG9OQzNjRUhQdW1lVVc1VUdmL3FmeG5VTXh6bDQ4N3hFcTBCQWJZ?=
 =?utf-8?B?TEEvQ010T3dYZnZQcTNZTG9iQUFPVWpYWGZqYnVNV0VsVDJ6TnpIVlZwOTJj?=
 =?utf-8?B?cFFhNGRla0dFWjRKN1E2WHZhUkltOGFZL1ZkZ2ZQeTdsc0RHOUZVMjJMY1JS?=
 =?utf-8?B?SE1jUWIrK3hETTN3YTBkTEkrNTBqbitwQ000aEJCb0RReXZidDYxcEQrSEZZ?=
 =?utf-8?B?a29qZkszTVRIOGRUMllVQjZTU0tBWURqTG0yQTFHcmZDTkF4TG5nQT09?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FZAIj/dz5DJsysxJUFtzX5JtZ0hYALpwmoPntMCILqJn1b4szJqmh9Dsk8GSAtgWOTqnCAI9TEXQmQLdpSljGBXuFB+Br4VbBlqux9jIulaJVDZKjrfldYcdxUd5O2VnI4F5YGDD7icYekzY0a+of5xLOhSTsi+6a+MfOexebXpEC1RlmC824SO5DOxNd4q1cuwrbBme8Wn/coCqPrQfGH9iBcIdBG8pMKiC+xJEUHC+YolZEzEtMDd/BOOQnK27tMTbr+G22CfH/FvUkUs0o0Dmlm/BM5FhXIjXK5TGXWo2oigijQtg2wY3q78HBXZ9eQDPpwbGccIOzGRopg9e3Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 231d5b82-1049-4ad8-6680-08df51130e9e
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:57:20.1086
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c6cThWUE/7urmxNuXnhdMsAnbBn/pQh7HCIJyNIa12DTqK7KOfEJ5FgHvMZA1sXPjNqBoyMM3JvSQaq6Ms5K0vGVMi6XliLVCilZuLAFTV8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7846
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_235730_552660_62D848E1 
X-CRM114-Status: GOOD (  18.26  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIDA5LzEwXSBtdGQ6IEltcGxlbWVudCBNVVNFIC0gTVREIGlu
IHVzZXJzcGFjZQ0KPiANCj4gW0FkZGluZyBNaXF1ZWwgYW5kIEFsZXhhbmRlcl0NCj4gDQo+IE9u
IE1vbnRhZywgMzAuIE5vdmVtYmVyIDIwMjYgMTA6MTQgc2FzaGlrby1ib3QgdmlhIHVwc3RyZWFt
IHdyb3RlOg0KPiA+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiA+IENhbiBtb2R1bGUgdW5sb2FkIHJh
Y2Ugd2l0aCBtdXNlX210ZF9wdXRfZGV2aWNlKCkgd2hlbiB0aGUgbGFzdCBNVEQNCj4gdXNlcg0K
PiA+IGV4aXRzIGFmdGVyIC9kZXYvbXVzZSBoYXMgYWxyZWFkeSBiZWVuIGNsb3NlZD8NCj4gPg0K
PiA+IFdoZW4gL2Rldi9tdXNlIGlzIGNsb3NlZCB3aGlsZSBtYy0+bXRkX3VzZXJzID4gMCwgbXVz
ZV9jdHJsX3JlbGVhc2UoKQ0KPiBzZXRzDQo+ID4gbWMtPndhbnRfZXhpdCA9IHRydWUgd2l0aG91
dCBxdWV1aW5nIG10ZF9leGl0X3dvcmssIGFuZCBfX2ZwdXQoKSBkcm9wcw0KPiB0aGUNCj4gPiBm
aWxlJ3MgcmVmZXJlbmNlIG9uIFRISVNfTU9EVUxFLiAgV2hlbiB0aGUgbGFzdCBNVEQgdXNlciBs
YXRlciBjbG9zZXMgdGhlDQo+ID4gTVREIGRldmljZSwgX19wdXRfbXRkX2RldmljZSgpIGRyb3Bz
IHRoZSBmaW5hbCBtb2R1bGUgcmVmZXJlbmNlIGJlZm9yZQ0KPiA+IGNhbGxpbmcgbWFzdGVyLT5f
cHV0X2RldmljZSgpOg0KPiA+DQo+ID4gZHJpdmVycy9tdGQvbXRkY29yZS5jOl9fcHV0X210ZF9k
ZXZpY2UoKSB7DQo+ID4gICAgIC4uLg0KPiA+IAltb2R1bGVfcHV0KG1hc3Rlci0+b3duZXIpOw0K
PiA+DQo+ID4gCS8qIG11c3QgYmUgdGhlIGxhc3QgYXMgbWFzdGVyIGNhbiBiZSBmcmVlZCBpbiB0
aGUgX3B1dF9kZXZpY2UgKi8NCj4gPiAJaWYgKG1hc3Rlci0+X3B1dF9kZXZpY2UpDQo+ID4gCQlt
YXN0ZXItPl9wdXRfZGV2aWNlKG1hc3Rlcik7DQo+ID4gfQ0KPiA+DQo+ID4gVGhhdCBhbGxvd3Mg
YSBjb25jdXJyZW50IG1vZHVsZSB1bmxvYWQgdG8gZGVzdHJveSBtdXNlX3dxIGFuZCB1bm1hcA0K
PiB0aGUNCj4gPiBtb2R1bGUgYmVmb3JlIG11c2VfbXRkX3B1dF9kZXZpY2UoKSBxdWV1ZXMgbXRk
X2V4aXRfd29yazoNCj4gPg0KPiA+IENQVTAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBD
UFUxDQo+ID4gX19wdXRfbXRkX2RldmljZSgpDQo+ID4gICBtb2R1bGVfcHV0KG1hc3Rlci0+b3du
ZXIpDQo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRlbGV0ZV9tb2R1bGUo
KQ0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG11c2VfZXhpdCgpDQo+
ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkZXN0cm95X3dvcmtxdWV1
ZShtdXNlX3dxKQ0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmN1
X2JhcnJpZXIoKQ0KPiA+ICAgbXVzZV9tdGRfcHV0X2RldmljZSgpDQo+ID4gICAgIG11c2VfcmVt
b3ZlX210ZF9hc3luYyhtYykNCj4gPiAgICAgICBxdWV1ZV93b3JrKG11c2Vfd3EsIC4uLikgIDwt
LSB1c2UtYWZ0ZXItZnJlZQ0KPiANCj4gSSB3b25kZXJlZCB3aHkgdGhpcyBjYW4gaGFwcGVuLCB0
aGVuIEkgZm91bmQgdGhhdCBtdGRjb3JlIGNhbGxzDQo+IG1vZHVsZV9wdXQoKQ0KPiBiZWZvcmUg
LT5fcHV0X2RldmljZSgpLg0KPiBUaGlzIHdhcyBpbnRyb2R1Y2VkIGJ5IGNvbW1pdCA3OWM0YTU2
MjUwMjEgKCJtdGQ6IGNhbGwgZXh0ZXJuYWwgX2dldCBhbmQNCj4gX3B1dCBpbiByaWdodCBvcmRl
ciIpLg0KPiANCj4gSG93IGNhbiB0aGlzIGJlIGNvcnJlY3Q/DQo+IA0KDQpJIHN1cHBvc2UgdGhh
dCB3YXMgb3ZlcnNpZ2h0IGluIG15IHBhdGNoIC0gSSd2ZSBtaXNzZWQgdGhhdCBtb2R1bGVfcHV0
KCkuDQoNClRoZXJlIGlzIGEgcGF0Y2ggZnJvbSBUemUgWWVlIE5nIHRoYXQgZml4ZXMgdGhpczoN
CiJbUEFUQ0ggdjMgMS8yXSBtdGQ6IGNvcmU6IGRyb3AgdGhlIG1vZHVsZSByZWZlcmVuY2UgYWZ0
ZXIgLT5fcHV0X2RldmljZSgpIg0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMDIy
MDM1MzUyLjUyMTI5LTItdHplLnllZS5uZ0BhbHRlcmEuY29tLw0KDQotIC0gDQpUaGFua3MsDQpT
YXNoYQ0KDQoNCj4gVGhhbmtzLA0KPiAvL3JpY2hhcmQNCj4gDQo+IC0tDQo+IOKAi+KAi+KAi+KA
i+KAi3NpZ21hIHN0YXIgZ21iaCB8IEVkdWFyZC1Cb2RlbS1HYXNzZSA2LCA2MDIwIElubnNicnVj
aywgQVVUIFVJRC9WQVQgTnI6DQo+IEFUVSA2Njk2NDExOCB8IEZOOiAzNzQyODd5DQo+IA0KDQpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
