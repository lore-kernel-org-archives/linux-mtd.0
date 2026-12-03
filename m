Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A016606A32D
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 06:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CC2UXmnQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=UvdzZQ/c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=hHlSal+m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O9hyHswzKyKCBb4DarVkDT2MOEgFuHwRhCby+uDnVHo=; b=CC2UXmnQYL1IrTo3jx/DR72NxM
	D3JOyU42TSXCdojW7mth1dpkHE5BFn2zpGNaxlmsKztLvF8/gz1qUFQxatJBUkPudH/hQncjOM+0J
	q5kF50otTNbPCzvvnI1Y8JZHCgT3XY2lH57e5sM2PRyjzesHdoYC/xIJkK6UoNWUropBxwa+ywdi5
	5QoFkQu2Pnu40dRhWCKwTFGzqn8AiFDYMG481S3VOjE5p8S/Yamd+6Zp1idjKDvyGHkuMNKa7aS6B
	gSjMT2zxURkeTr4N9L/SeZ/VFToqjCdAoOQq877BsRbLtMMc+DoyRoaC1hAiBIbXE5AuoXVuwmVP8
	DBkvnWag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0Vx-0000000DgB6-37JA;
	Thu, 03 Dec 2026 06:41:57 +0000
Received: from smtp9.infineon.com ([217.10.52.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0Vv-0000000DgAk-09Gq
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 06:41:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1796280115; x=1827816115;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9I1ozDRenxQZ/SIQCZoSLWeOtXlZ2iCnSQnO8U1nvKA=;
  b=UvdzZQ/clbZG1hUcOTvWQjass6br0zTgWqdKh8cbch8yF3cYW+bpp3Qz
   p58lwLJGElzD08Z9ApE0Qpr4B+1QtYDA/fbiJo32s85M0qjsgBF8GB0FH
   XTV/Wli4Ab8EOv/CJO8jBYsLCB/gpkGWW2TGat9c4ccd0U5bImD7HVvTU
   0=;
X-CSE-ConnectionGUID: BY1lks99RGOxeROiLCcIaA==
X-CSE-MsgGUID: mtq/opW0TVexcvP+b1Jyug==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="120668759"
X-IronPort-AV: E=Sophos;i="6.27,248,1787004000"; 
   d="scan'208";a="120668759"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:40:44 +0100
Received: from MUCSE836.infineon.com (172.23.7.108) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 07:40:44 +0100
Received: from MUCSE821.infineon.com (172.23.29.47) by MUCSE836.infineon.com
 (172.23.7.108) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 07:40:44 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE821.infineon.com
 (172.23.29.47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 07:40:44 +0100
Received: from DB6PR07CU003.outbound.protection.outlook.com (40.93.64.88) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:40:43 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ELiyrjum/LCDzYu3GhZPdwO6iJXQwYHoHI0O36ida4J1x14Sm1J7kK9LSoh0xTyHuO6FzR123wNC2U3OCtOZ1qSqIl7II+v6Hk29MD1WzqzCypcmvlxI5YmHRhOgaQxWwrs4JXZ9wzx5wthhPwHLNU+NSmgBSqkoG1xzPRDCu8pGko761+IJGD5QdLkQaMJ3yhDoWxz/tKEhGtgDKCHdxa1XtZklu3u/B1BFsUkMsCoTaSrAx1HOgi2dyEWzJ2CaWMZ6xCtkJb/7/SfWUpJAEq6cU3aQRayqvmKPk0m7jcwQeBIlKMownMbJDK7I8UY6L4+oKNxgnV1JcSIn8IEmZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UeRvZ9OKQuSWugHXxgC7PAjcly911qZvxVY46svwFz4=;
 b=icKKxrkMtzUewaQdVS5MHP2urulOuGYDj8Z/ayfxhgVyawepDV60BAod/5zAAhdtTORxNWk1j7g+DX0SKn/zAqvTG2GVpdqb67JJB5DYC8tmIHLhowOSk1NG3ZcELqySdwrgCJv+ifs4k6saTvMvPvyWcmgLvs+aaypxRHzs3rcLHJb4j4PB0MKCY7i6rzZ2F1ZAj+ueAmTcWjGLBSRYUYHBuwXuoSr2II60yHWhE9gRY6yEVL8O7hcosv5rzDmFimGizO3NbxHV1CkJh/rHtB5m11VLro81MGvVqaJP8hR3s/q/tEWooktu0K6KlGk0xgXuL+38cf97+PuxUR96XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UeRvZ9OKQuSWugHXxgC7PAjcly911qZvxVY46svwFz4=;
 b=hHlSal+mjo4gfyxMF4ijJ4/kSW6ImW3jUYp4fF4D5kjMoykthAomT9e08DzBdsmDEyw1mExNJYkRn2z2wzZ40sPuUjykrgSIaSt/2SToCcIjZkaxV2jraROSpLDyLFPPVE7aw1vrrEbBOBiofFoi09LJ5KAMKW3BGdnQB6pvSfM=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by PA4PR03MB7037.eurprd03.prod.outlook.com
 (2603:10a6:102:ed::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:40:40 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:40:40 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <naresh.solanki.2011@gmail.com>, <pratyush@kernel.org>,
	<mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to s25fl064k
Thread-Topic: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to
 s25fl064k
Thread-Index: AQHdgWPPkt5Ci9KRjEOlqt+N8Fs0hLdK1+Dw
Date: Thu, 3 Dec 2026 06:40:40 +0000
Message-ID: <MA9PR03MB6724385A7275912DAC333B1EB4934B2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
In-Reply-To: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|PA4PR03MB7037:EE_
x-ms-office365-filtering-correlation-id: baeeb999-4c49-42c5-b9ba-08df5108593f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|38070700021|56012099006|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261102123227099003|261022105027099003|10067099003|261026121527099003|261009223027099003|18002099003|11063799006|6133799003;
x-microsoft-antispam-message-info: nO2laVy8KDqSzJkPe4qJZ19Ba16MyV8/YUrw/6llgDFekJZa9n5hwigg3OuPISDLAnmjUjQcMr+I0eCzywxxhVutc056KX+w/qH++RK6sarAXwFBCFhyTYguSc2B4lkmDc+r9SGZNZTtyIpcuxOQwABG1wihHKLGT9KE/tmEXeLZF9wfGOh8lZ0tm4ucVl0EWMwIWnLhqMkgB7yVKIFtbszRp6URBaEb0nAAk3SpINbiNP1voTOOrqYD1+lCcSzfQq3t8Bm8YwKkpqOKm5GP3lkg1+gXXzS88yGvLP+/o+b5zhvSUs/aDMB8G84I1WNTaR4TReuVe/UJCX4wskWBzlgRJ0i/TK646ylxzmanCClLm1zgv+jnJ94BrJGYnzRqXN9JBn5y9C1VqA+a+xkI5lrKh6Xqlr5siwkEvLVoHcaj6qygAZJyokkYuNAMjK7IFJ53lvO4sQmWeP+mJbHu+H183ryuvMzPZ1+ZUh/LT2L3W3eej9MPLnlvQuN9hWTiW9j5WxfBQ80lXlPbYa2m9kSMNRMLLaXgA42z2BYAJn/z42yXiVmujTjb6Nl3GpdS36RLlDdyy9TZ/mhpISAJkxgjLeoV2WVp3lKiu20Oa6d4n2Vs7F2Btfb/d2GieLVArqFMeec0pcSiDV/bmdnWYwYixfhYNwMFOWtkiA4L7MbdleUHdiiEiawaIkG3i55lbRXSQtoauO2io/NhClKur2BZ1/MSwa51Ab4HuDs0IQ4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA9PR03MB672438.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(38070700021)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022105027099003)(10067099003)(261026121527099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rW3wRYNey6EhlRokSpHflk2oTOxN5uj4/wMyK9butkjEyinBsr8W5YDuaE5k?=
 =?us-ascii?Q?veK1tq3pE8aL5Lt736v7bWOikX4/k0MAs5Pvs1lVQz1D+Bmt2Im30Z6M8J34?=
 =?us-ascii?Q?VER02eMPm6IaCISjtHntWmxOFB3yj3oSM1sYE94bUQSYIutVQyrEDZDnpkaU?=
 =?us-ascii?Q?f4rR43rTSDRoQ6ikEyJkQdXViMMd2InEloM+BtRyaiQPPaxsiWYzojpdO7DU?=
 =?us-ascii?Q?64Eqk0ZoXSOd4+jWlPZ3GWp4LGXTDSwkXOY2p9Nc7ap81FJUaMPtijIa33p8?=
 =?us-ascii?Q?FrFgJ8C+QlvVBTu2f1UNOFI9EaL46WvL7PBgbIUUx3WuBlguEN+GJufDA1ES?=
 =?us-ascii?Q?8V0eTwAJCwusm6oyBuRM6CRJdZT+OQw+0hQApPPg5/RRYGZfmjf3oNIwfYvo?=
 =?us-ascii?Q?X2dapUkAYF2GGTCpVyax8cn2338xLm0fVcHYvwOHfI6bdp1mQaKd6NiuJwLh?=
 =?us-ascii?Q?i7MfC5qfb6Y7EwGqjAriVrS5gRBLf/rFmvhxPMgbYuS/e9x1sIvas613jScr?=
 =?us-ascii?Q?eEBkKazubgNb5+g7JsM4hb6WSGMV24vzuixt0HqFr6BUE7x/csFx4OUEl3OR?=
 =?us-ascii?Q?AGkO+M0dbFJmPG3BS7mQxV3/rz3qz1MN6T5oZZoVme40O5GMHdxJ8Nck3uYA?=
 =?us-ascii?Q?x4ICgchwmg9AoUxY8GlSQr4w4BtS/yx5cnUmi1ysH330xkkgKoeWIvayD5sw?=
 =?us-ascii?Q?s9yD2cBFqXPVDBvOwcnzU8RM9ZyRf09M6uNM5o5ascfrhUDVXzCBhHG3w/mP?=
 =?us-ascii?Q?y9geXAO6i0HKFLSWamnxgX/7x4yVmgdiqhthzbO1JF9wZyOAvE1ol6mX/Yh5?=
 =?us-ascii?Q?EYjSuQcWiAGH8TW7MUf334QV2rMGezcCAMfJt4E5pvgRScKJH0vz6tCXcPot?=
 =?us-ascii?Q?x34IVA10sel8k7CnCD5rTC0v/9qAVsDNfSZ075J1ZE+ZFjmb01ESMW6AHGw+?=
 =?us-ascii?Q?qHGapOAu3OCwCPuhwFuQ1X+SzcAYXu6kFQLP+lT1tsZWdCo8niSn+i4wBZ25?=
 =?us-ascii?Q?iqPRGmUEJm1Yf4BwN4Sz+jqrLS8bHmxXsz0+0STlPyuvzPp1eBGMVgPcGWIY?=
 =?us-ascii?Q?i+nUGb+TG7oNNlC7MdBdOweX7wamw/TZDslmW2UuA6ZoIJk9zWwWlbEH3y+v?=
 =?us-ascii?Q?3fzdPopbzmhML7bSVCfl8N0Xc98fuxd5YJLGxfhhI8dzHwF5qgxoxol2118E?=
 =?us-ascii?Q?o9vlNyeuivUt8CQDlAR5d6YlmCVHoJ4VNaSHD7EOZCm28knW8So5CvdAewnY?=
 =?us-ascii?Q?1EKWn/VzJ3lcdE0VyWvFmL01ZACEu5Bscm+G5ytE6rZOeBoryA/pEZq/bAHs?=
 =?us-ascii?Q?/qXVpow2mXtPmigRO7fpT77EUAfvZo6cbiKdX1yf+QTG6XOjQQw6J3wDuR5h?=
 =?us-ascii?Q?YZoVL6j+kJOQbwjL2bl6Ny/TkvVfbd8XbJfIw1H45J0iSZ7D+6PrE2Uxy4WX?=
 =?us-ascii?Q?FQZEsF8WzBNGgCl+Vk5RFiEknPux5N7XQcNRy8c0G7Rpk6QLWOOx0MRvKRnO?=
 =?us-ascii?Q?zN5KCL+HPCDEz5RQYrHelt5ldCzgUELYs+xvpUSCtF/vGet+HHfa3rq73JiD?=
 =?us-ascii?Q?K4Cv6oPy6AAkIOMfIR/0idcAkM8QJoChEMo/vucbloDQ1L6JRhZLGe/L6uXv?=
 =?us-ascii?Q?oHLHbDN2RQGkYKImR8Ce2DcbFJ/nrcC7btLyMgetSi7G5tKLQu8ucSbUz4IX?=
 =?us-ascii?Q?fM3zKRdfIf+yvMsj2LIGbi18nv8DY1IuWrQZXbrMf7lLjqbEZRLLjVVatuA1?=
 =?us-ascii?Q?FSrTy7ykMQ=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FZzbxzs2pbKiHLqi+IX86VdM/tR/qc3CeJyPVlNyLbRYn4uFdHjSeIEFPZEQDa1cd8PLzXjLASXkAGmFk/MPwFQghp/UZaa+ldY3QQtPiZGodEQygUZcSu6RV598GJiu8vPUOBjuvEXV4ttXk6HCm0XAIo6Urut93EtrqOmjfgcLoLe/7AFwbUUTNkgUwTXTXO/Phr4xnhE9S62NMaGDmUa8PbbCbBVHszOOz3+xhsp8g/vuIbva5s1zfWT5XdZRt0whrHBSHcU/nHeljM50Mlq1s0Vag8xcEePr1KN2Q5DL1YHZhxbefIfE4ks9lJ9QueGPhlUQA2ak7mrm3P6qag==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: baeeb999-4c49-42c5-b9ba-08df5108593f
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:40:40.8573
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hfke6SnlU2EPw2ClVggxcwYFc6V5acZ/2ytBawRYZcc//vBAzHgaM+QKhO41dV4lOAJEUNoCL54EZsJT3vjDwHww3PecOXZaFqKayMk00zg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR03MB7037
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_224155_480712_17922C11 
X-CRM114-Status: GOOD (  20.58  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> The s25fl064k entry also matches the Winbond W25Q64, which has the same
> ID. Both protect blocks with the BP0-2 and TB bits of the status
> register. Commit 3b1fba74306b ("mtd: spi-nor: winbond: W25Q64JV-Q/N:
> Fill locking information") set SPI_NOR_HAS_LOCK and SPI_NOR_HAS_TB on
> the winbond w25q64 entry, but that entry is never used for this ID, as
> the spansion table is searched first. Set both flags on the s25fl064k
> entry too.

Why don't we remove the redundant entry?
We need to keep "s25fl064k" name as it is in spi_nor_dev_ids[].

> 
> Without SPI_NOR_HAS_LOCK the block protection is never cleared, so on a
> W25Q64 that ships fully protected, erases and writes silently fail.
> 
> Signed-off-by: Naresh Solanki <naresh.solanki.2011@gmail.com>
> ---
> Tested on a Tenda AC10 V5 router (Siflower SF19A2890, Winbond W25Q64,
> OpenWrt with a 6.18 kernel). The flash ships with BP2-0 = 111: without
> this patch every erase and write to it is silently ignored. With it,
> the protection is cleared at probe (the BP bits are non-volatile, so
> with CONFIG_MTD_SPI_NOR_SWP_DISABLE), and sysupgrade and the JFFS2
> overlay work.
> 
> $ cat /sys/bus/spi/devices/spi0.0/spi-nor/jedec_id
> ef4017
> $ cat /sys/bus/spi/devices/spi0.0/spi-nor/manufacturer
> spansion
> $ cat /sys/bus/spi/devices/spi0.0/spi-nor/partname
> s25fl064k
> $ sha256sum /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
> ad4c59a94e6205cf237f8734d01ca45d67d34ed35404b364595ff420b6259d32
> $ hexdump -Cv /sys/bus/spi/devices/spi0.0/spi-nor/sfdp
> 00000000  53 46 44 50 05 01 00 ff  00 05 01 10 80 00 00 ff  |SFDP............|
> 00000010  ff ff ff ff ff ff ff ff  ff ff ff ff ff ff ff ff  |................|
> *
> 00000080  e5 20 f9 ff ff ff ff 03  44 eb 08 6b 08 3b 42 bb  |. ......D..k.;B.|
> 00000090  fe ff ff ff ff ff 00 00  ff ff 40 eb 0c 20 0f 52  |..........@.. .R|
> 000000a0  10 d8 00 00 36 02 a6 00  82 ea 14 c4 e9 63 76 33  |....6........cv3|
> 000000b0  7a 75 7a 75 f7 a2 d5 5c  19 f7 4d ff e9 30 f8 80  |zuzu...\..M..0..|
> 000000c0
> 
>  drivers/mtd/spi-nor/spansion.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
> index b1b14ed..9712ed3 100644
> --- a/drivers/mtd/spi-nor/spansion.c
> +++ b/drivers/mtd/spi-nor/spansion.c
> @@ -1065,6 +1065,7 @@ static const struct flash_info spansion_nor_parts[] = {
>                 .id = SNOR_ID(0xef, 0x40, 0x17),
>                 .name = "s25fl064k",
>                 .size = SZ_8M,
> +               .flags = SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB,

Do we also need to add HAS_CMP and QUAD_PP?

>                 .no_sfdp_flags = SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ,
>         }
>  };
> --
> 2.53.0

Thanks,
Takahiro


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
