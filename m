Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F0A606A33A
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 09:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jQEbiO2R;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=mr92ZiV3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CO0JbjWz4OH4fXPxslO8HzZv5AeAc8yJeCfy1+YhwnE=; b=jQEbiO2R81zzm3Ngq/CdXuKfgX
	ZNx5y22HBGAnUN0mWU1dL2eT6KAwpdVdjWvTeyx/wFMtRR2z+UEY7jvcPMzQuJOfBOu0qWpGbEoTb
	bpHpTg9IPn02J3xspXSax4E4TLSC1sgbaFsBdeAt+Bwr4rkPx7YZgEGBuqlHchGNwAMltPZoW/qtk
	eb5V/ocMKKK681UMWkmaEMlOxg9VWAjkA7zbN/ICrTOLlC7ApN8+kocVH4UwlHL6wryTMEZz4D5nY
	wsoGIw8J1K6l1BEnnOvsNza3Oi9RUgXebgA3JkJXfQLsep6AURodcFkOmwPurnLsEDD+Z/UrGPDDf
	oj0US32w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxon-00000003x3U-38wK;
	Mon, 30 Nov 2026 09:37:05 +0000
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxoj-00000003x2z-3hXS
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 09:37:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dGTOSYmO1+g+AV6D7DXuW0HFwThc1OWH9MsPtRJVrwgc2XZzSPZBQBLPpIveZOLxwqUlKjE68gyHI6NT4/MCJizpPqHYCnaoUcz5f1YlsslmJYHs2z2vhOAgPe5M/e2pBFkaGZq+bYBKESiqaMBIA1tbK63/gxsHc68G6lN9mhL5pEZGo9lEY1ON1B7/wtpBjR7Y3PP4Xf98LnN00LUUDyTZw33KPFl5utRP0fNg8A+8uVDG0C2DpK5CYNONwbwVoJ4BYtZddD5cttOgNsgaomZiCSopw6uZ9XZZog0W8aGWShLCjzzrD8qVhM3INZGRThduejyxWN9zXhtBc3uDCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i+Yu2aI4BmQJXXPhKPHk55P4LsQ7b7sEnR5QhDaS2ww=;
 b=v42a5U1MhfGVSpFZy/xvJazIVeGk4uN1dbSIhgbilccQVkIR/Y6uVZK1F3XG2PVGAbIxEzPv5ZI9QoyzhGLWXhDJA7DEypq93UZ0MZm3AyJ1ClzedegkgS6B1DykkiR/8pjxHgIximsk9g3yfG3adc+9RkAY65bDjuxE3ilSa7GuExd69V7iCTex1qQUbHMaJJxMDH1RVDN1n0iB0xs1ABFOo1vV71dzPXg/6rP1l/IUhdO0482O084ssqF67dwGv/Fc76TegxBII06P6NrPtbsLOp+oZAH/b9zsuITPirG9boB+Vr8GAbGLmQIy58dOSWH2d1s3uxRNH6kJnQIU4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i+Yu2aI4BmQJXXPhKPHk55P4LsQ7b7sEnR5QhDaS2ww=;
 b=mr92ZiV36agu0//P7RiinhdW8YEaZWWtnmX31mcVEQiyZ57in981OWB9+h6ekz2CX8DmXasULsFzZbV0TzD09BGz29ny1ugjRIhHPy1WF8HTF+J4DmD3stB39fygGdxsYLQhlSwtNHbiQZltudWb6JNIXlzNcv6NOHRx8b1rBdAHL+q2cD0uHaBzlEaGd6X0MHxgn8I7e4/F5mD2C3RzzhBcskAkoORbJZXgvIKUfVOyh3bw7GejFPltS6tswvmsNXE244pGpcldQt+pVZKJj+boFW6bf0W3W/kcyf5ZA8cmvpAaIwxwNhDNr82nWmUpgxHwUh3ppicsSlgFtco39w==
Received: from DS6PR11MB523643.namprd11.prod.outlook.com (2603:10b6:8:468::12)
 by IA0PR11MB8353.namprd11.prod.outlook.com (2603:10b6:208:489::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:36:53 +0000
Received: from DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954]) by DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:36:53 +0000
From: <Manikandan.M@microchip.com>
To: <sashiko-reviews@lists.linux.dev>, <pratyush@kernel.org>,
	<mwalle@kernel.org>, <takahiro.kuwano@infineon.com>,
	<miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
	<srini@kernel.org>, <linux-mtd@lists.infradead.org>
CC: <saravanak@kernel.org>
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: drop fw_devlink suppliers below a
 flash that failed to probe
Thread-Topic: [PATCH v2 1/2] mtd: spi-nor: drop fw_devlink suppliers below a
 flash that failed to probe
Thread-Index: AQHdgJ7NwZ0f4oYK30WBqAfu/G5CU7dGRUKAgAAWKQA=
Date: Mon, 30 Nov 2026 09:36:53 +0000
Message-ID: <e97552a1-448c-41cb-931a-5dbe8f34bd57@microchip.com>
References: <cover.1796023057.git.manikandan.m@microchip.com>
 <fc941df52e1674420774cc6f10859c55ef56d1cc.1796023057.git.manikandan.m@microchip.com>
 <sashiko-outbox-240681@kernel.org>
In-Reply-To: <sashiko-outbox-240681@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB523643:EE_|IA0PR11MB8353:EE_
x-ms-office365-filtering-correlation-id: 759823b3-3302-4450-4076-08df4ec5779a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|4143699003|6133799003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|5023799004|11063799006|56012099006|261102123227099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: cHZRf/5ORPsVQbgJ4SH0LfbGcqYWEDlcM9hprs010EAGZG119wDzhvmv1Uu3BKLC2vvomF8rEoiWelAFCgcCjQ14AD2i3Ile2Hi2K1Ehwjprtv0ueMy72vMAeZ2TxDtJLnVdQ5c3O5n4XP0fLKzESC29rD3vc/iff0YrU9FXYv9j2MS5KjDgKNyaYH0QBWMbNASNdJVHXoIkg7M2taIuOg6hlqOfr8mZW9Ii2fWLQH9zdzxoTitY/SdDOh2UzLQF+GXFVTEK/GiEFCz1NnVUcKhfhZEBTOcj5h01ARz6dwuhrUXCecr9cucMUUUlX0sp0j2CHduyepAdCYFJsdEldVZzFxatSGMfbOB5dIqIdL1oTyM29v+ugxSP6V6D3PlD4FurGbYW3mUAQzaoIhubLmJSr9MKy8pNZtBGkfPYBkgnF6TsupqmeMGpoCLasqBwlDN4tWbzOYro9s6V0RZQW8h4qima2y+VXzSAKM4gXtixkIWwuoq0w8xw/yAlbO2SCEDt1QDfQLtbF2hxUkf+IZw1K6dvlEZ2SzzrHYHHqFHd2hINfGQ7xwcsktg9oKid0qu16kvP+sDAB6Iq5jwmmMKjEkqGQxk+MuW5BI0m1dWkP3gLkJ40hNGOnGLxK/072XIZJ9W436yOqbnUzAgyIX0KPKkHvx+b/ZHTS3hj06o=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB523643.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(5023799004)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S2k1aUF5SnNIUittc1YrWWxKRi84YmpYUm5UR1pvLzFyMkUzUkVGTnp1R0lS?=
 =?utf-8?B?Ty9wSUZ3TWsvVDF3VjJXa290elRkSFEvRjFUOExuc3Z5Uk8xQVpQL1hZSXNh?=
 =?utf-8?B?OWxFVnZrU1FrakMvM2JjUHR6cEk1NHcwNnhadEJEUDB4clhTbjVhZ1JER1BY?=
 =?utf-8?B?ekFzaXlaUGZSWW5pdE82a2EzajY0V1RMUm4zdk9QY1NleHo5ZTdXaWpYSUxL?=
 =?utf-8?B?eGdZKzBic2NMczh6VFhuYTFJQ05IWFpNeXdISkxGZnYzcUNBdmozK1M5VkxE?=
 =?utf-8?B?cTMzZ0pjTXpKdlJiNXEwdGc4TVRZRHp0Y1A0TU1GcEhIWEk3aC8rVkpEcXRC?=
 =?utf-8?B?TDVDUXh0eldoWFVwcDh3SFZsWXlsSDdIVUZKdU5udms2ZG93MFJEY2lyWDd6?=
 =?utf-8?B?bThFZFJvMGNUNU5aRmFCWkhQandsaW5oYURVQzllOXJyMkhteHY4dFhickZR?=
 =?utf-8?B?MTBUZmdTc0NsTnNWUDJxTVVmSEVGbWdlQk9ST01wZUhJR21peld4QUtXclZu?=
 =?utf-8?B?UEQzUjZySDJZQk5IREpqQ2dVS0Z2USsyZDROV0RYK1VUNmRaTjRHU3Yvei83?=
 =?utf-8?B?Mml6R0xHaGxPa01CZ1hZNWpSZnJzbWtZcXY4WU1aeHRDM2FZejJuaGp5Z1hj?=
 =?utf-8?B?UWlkeHZnRVdSaDhQbWRuZEZFUHdIdVIxUUZBVUxybTNzSDBpYUhjRmY5OFFZ?=
 =?utf-8?B?QmNnY0tNNEN3SjJkWnNPbXh0ejlhVlJxSEcxNzNobHNyM2sySjVXVTVDZHQ5?=
 =?utf-8?B?ZUNqZUNJK0hUT1hLQWwydlZqWEdBNFd2OHJDSThoeGhlMFFKUkdvZFhOd0E0?=
 =?utf-8?B?cUtJMlcxQ3BYYmhpSnkvWE1FUmFRdklZK1AyVG96SWExVEo0OFpqVmI4Wmpo?=
 =?utf-8?B?QUNiWVl0Q3g5UUZpVU9SSEE0eHhaV0VBZ05zcnhzSFc4NHduRFIwSnpYeFU1?=
 =?utf-8?B?RTlScGRkL1FPc2hMUTBvbm9wM0FjRGluSDIvMDUvcVl0ZzByRFRzWWIrenpn?=
 =?utf-8?B?eDc2ZzRocjVrMkNCN2lweHNLeXZoeThJTTRiUk9ESkV5Zk81dmNVZXNYQXk4?=
 =?utf-8?B?ek9SVWw1TmhwYWZZV3FwUDFOS2t0LzJiUmFSemxrRXpKOWZqWCs5WEJ2bmZo?=
 =?utf-8?B?MzVJRmxINTEwMi9pVEtzTVB5M2o3M2RUWFFLK3o0dVk2eTlFSGV4UzkyTnJ6?=
 =?utf-8?B?Q0U5d3BaYWY0VzJOMGZabGE4SXpoekpnNVZNZ0hyZGtJZ295RVUvVkx2TWJm?=
 =?utf-8?B?WFA0Z0syYUVFbGtLdVNmb3hQRUpiaW0wQjFwemkxb2M5aXNGWHBtYWc4NW5J?=
 =?utf-8?B?V2xROEM5Sjh2MXY4MUtCa0JDMU85VDlFSzZ0Y0ptV0NGcWFxN0I3QzF0VGFs?=
 =?utf-8?B?WWFsQjI0QVZwRXVmd1J0dWtEc0J5THdCUGQrTXMrL3ZBU05YeUZOU2VLaGRR?=
 =?utf-8?B?MWJSSXB0YzJEUnd6cVNJdHNCcEU5L3dGdlk0SkVkRSs1ZHhDWStKVS9Sa1Rq?=
 =?utf-8?B?Q3o1azZrZkx3cVZadUppekF1SklpV1Z2WGFZZlg0RE1xLytEbjhDZ25wamM0?=
 =?utf-8?B?V3ZKNng1WFFtWjdaeVoyN3Z6anZvTG5FREpIc2tOcmkxOEdRcUk5MDZsUytS?=
 =?utf-8?B?TnFSWVpIVGRPajNDZm1MQVlTWDFNQWlWdys5VDQySW5qVzhtTE9Dc1BUWXo1?=
 =?utf-8?B?elYyWGVJTXZoMWZaM29OTjdMRU1mYVE2VlZWTlIvTWhBREJVYnowRTREMk9l?=
 =?utf-8?B?WXBDMTVRTUNwTlpRUDFUcUI0c1VmajhNVlptc1FOUk8yZ2ZwNmh1WkJrN3Np?=
 =?utf-8?B?L3Y4dlhjTFhsUWRZSW1PSGN4MVl5cDVsNkszMklkeDJvM2gvKzkwWVB4ME5C?=
 =?utf-8?B?aVd6NUR3c1lxckhGZUtPa21NRWV6ZDZJWnZPMk9lR0NyODdUbkRkV3ZXakhp?=
 =?utf-8?B?dkk4QWxlNjhKOHVLclEwZEdDTlE3bGlFNjJTUGk4Y09QOC9CeFAxbUVJOVdK?=
 =?utf-8?B?cFNzOFpYZ1duN1dRTDMxOGt4N2pUT1NBTDNOOTRXUkNMc1p2bllhVGZiNWwr?=
 =?utf-8?B?WitzQWNYT25ad1pkRE81Y0xycHJWRXkyQUFnRzRYVFp5bHBWNG1RSVUzUGJ0?=
 =?utf-8?B?enFYOGhrejZyUWMvMjhXejRQUG02OXoyM0FOYkdVaTR2ZXFjOE1KZEVkbHJI?=
 =?utf-8?B?eTloOWdicWF5KyswZ3ZnVTdTZWExSSsvQUYvdlplaVVab0VrVGJhVnBjM0NM?=
 =?utf-8?B?bEpVNnp6K1psMDk0MEhnSEtWLzkxSCtnOWNnS2hpZllDUXRXeGhOZnEyR3B5?=
 =?utf-8?B?NFU2eG5aQmVveWtMb28rRHhKTGdZV2lJSHFqUnFoc3ZtMHBjQ0NxQT09?=
Content-ID: <B4CAA4C41DACB34A8A9EBA025AD4414F@namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB523643.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 759823b3-3302-4450-4076-08df4ec5779a
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 09:36:53.1963
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e7RcVLhWBcLxOAzDigrQcxvGf+f6gaxl6MXQsoxNxT+nvS2cHRpE1jHm5Kl9lq+H4c1BbbwreBnHhFhvaPGO3Xw8M4Rh6yqu9c5oXR2Wbk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8353
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_013702_212932_F9883535 
X-CRM114-Status: GOOD (  28.81  )
X-Spam-Score: -2.1 (--)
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

SGksDQoNCitDYyBTYXJhdmFuYS4NCg0KT24gMTEvMzAvMjYgMTo0NyBQTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToNCj4gRVhURVJOQUwgRU1BSUw6IERvIG5vdCBjbGljayBsaW5rcyBv
ciBvcGVuIGF0dGFjaG1lbnRzIHVubGVzcyB5b3Uga25vdyB0aGUgY29udGVudCBpcyBzYWZlDQo+
IA0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAyIHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0hpZ2hdIG10ZDog
c3BpLW5vcjogbWlzc2luZyBkZWZlcnJlZCBwcm9iZSB0cmlnZ2VyIGluIHNwaV9ub3JfcHJvYmUo
KQ0KPiAgICBlcnJvciBwYXRoDQo+IC0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBpbmNvbXBsZXRl
IHN1cHBsaWVyIHB1cmdpbmcgaW4gc3BpX25vcl9wcm9iZSgpDQo+ICAgIG9uIGVycm9yIHBhdGhz
DQo+IC0tDQo+IA0KPiBjb21taXQgYzYwZTlhYmM2MWI1NGM4OTEwOGIzMDBiYTlmYTE1ZGYzY2I0
YmQ0MQ0KPiBBdXRob3I6IE1hbmlrYW5kYW4gTXVyYWxpZGhhcmFuIDxtYW5pa2FuZGFuLm1AbWlj
cm9jaGlwLmNvbT4NCj4gDQo+IG10ZDogc3BpLW5vcjogZHJvcCBmd19kZXZsaW5rIHN1cHBsaWVy
cyBiZWxvdyBhIGZsYXNoIHRoYXQgZmFpbGVkIHRvIHByb2JlDQo+IA0KPiBUaGlzIGNvbW1pdCBj
YWxscyBmd19kZXZsaW5rX3B1cmdlX2Fic2VudF9zdXBwbGllcnMoKSBvbiBjaGlsZCBmd25vZGVz
IG9mIGENCj4gU1BJIE5PUiBmbGFzaCB3aGVuIHNwaV9ub3Jfc2NhbigpIGZhaWxzIHdpdGggYSBu
b24tZGVmZXJyYWwgZXJyb3Igc28gdGhhdA0KPiBjb25zdW1lcnMgd2FpdGluZyBvbiBjaGlsZCBu
b2RlcyBhcmUgbm90IGJsb2NrZWQgZm9yZXZlciBieSBmd19kZXZsaW5rLg0KPiANCj4+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Iv
Y29yZS5jDQo+PiBpbmRleCA5OTU4NGVlMGVjYjMyLi5jMjY2MWRjMjM5NWJjIDEwMDY0NA0KPj4g
LS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci9jb3JlLmMNCj4+ICsrKyBiL2RyaXZlcnMvbXRkL3Nw
aS1ub3IvY29yZS5jDQo+IFsgLi4uIF0NCj4+IEBAIC0zNjI0LDYgKzM2MjUsMjUgQEAgc3RhdGlj
IGludCBzcGlfbm9yX2NyZWF0ZV93cml0ZV9kaXJtYXAoc3RydWN0IHNwaV9ub3IgKm5vcikNCj4+
ICAgICAgICByZXR1cm4gUFRSX0VSUl9PUl9aRVJPKG5vci0+ZGlybWFwLndkZXNjKTsNCj4+ICAg
fQ0KPj4NCj4+ICsvKioNCj4+ICsgKiBzcGlfbm9yX3B1cmdlX2Fic2VudF9zdXBwbGllcnMoKSAt
IGRyb3AgZndfZGV2bGluayBsaW5rcyBiZWxvdyBhIG1pc3NpbmcNCj4+ICsgKiBmbGFzaA0KPj4g
KyAqIEBkZXY6ICAgICBwb2ludGVyIHRvIHRoZSBmbGFzaCAnc3RydWN0IGRldmljZScNCj4+ICsg
Kg0KPj4gKyAqIFdoZW4gdGhlIGZsYXNoIGNhbm5vdCBiZSBwcm9iZWQgKGUuZy4gaXQgaXMgbm90
IHBvcHVsYXRlZCBvciBub3QNCj4+ICsgKiByZWFjaGFibGUpLCBub3RoaW5nIGRlc2NyaWJlZCBi
ZWxvdyBpdHMgbm9kZSwgc3VjaCBhcyB0aGUgU0ZEUCBOVk1FTQ0KPj4gKyAqIGRldmljZSBvciB0
aGUgcGFydGl0aW9ucywgaXMgZXZlciByZWdpc3RlcmVkLiBNYXJrIHRob3NlIG5vZGVzIGFzIG5l
dmVyDQo+PiArICogYmVjb21pbmcgZGV2aWNlcyBhbmQgZHJvcCB0aGVpciBjb25zdW1lciBsaW5r
cywgc28gdGhhdCBjb25zdW1lcnMgc3VjaCBhcw0KPj4gKyAqIGFuIEV0aGVybmV0IE1BQyB1c2lu
ZyBhbiBOVk1FTSBjZWxsIGFyZSBub3QgZGVmZXJyZWQgZm9yZXZlci4NCj4+ICsgKi8NCj4+ICtz
dGF0aWMgdm9pZCBzcGlfbm9yX3B1cmdlX2Fic2VudF9zdXBwbGllcnMoc3RydWN0IGRldmljZSAq
ZGV2KQ0KPj4gK3sNCj4+ICsgICAgIHN0cnVjdCBmd25vZGVfaGFuZGxlICpjaGlsZDsNCj4+ICsN
Cj4+ICsgICAgIGRldmljZV9mb3JfZWFjaF9jaGlsZF9ub2RlKGRldiwgY2hpbGQpDQo+PiArICAg
ICAgICAgICAgIGZ3X2RldmxpbmtfcHVyZ2VfYWJzZW50X3N1cHBsaWVycyhjaGlsZCk7DQo+PiAr
fQ0KPiANCj4gW1NldmVyaXR5OiBIaWdoXQ0KPiBEb2VzIHB1cmdpbmcgdGhlIGZ3bm9kZSBsaW5r
cyBvbiBhIGZhaWxlZCBwcm9iZSB3YWtlIGNvbnN1bWVycyB0aGF0IGFyZQ0KPiBhbHJlYWR5IG9u
IGRlZmVycmVkX3Byb2JlX3BlbmRpbmdfbGlzdD8NCj4gDQpOb3QgZnJvbSBzcGktbm9yIGl0c2Vs
Zi4gQSBjb25zdW1lciB0aGF0IGRlZmVycmVkIGVhcmxpZXIgaXMgcmV0cmllZCBieSANCnRoZSBk
ZWZlcnJlZCBwcm9iZSB0aW1lb3V0LCBvciBieSB0aGUgY29udHJvbGxlciBiaW5kaW5nIHdoZW4g
dGhlIGZsYXNoIA0KaXMgcHJvYmVkIGZyb20gaXRzIHByb2JlLg0KDQo+IGZ3X2RldmxpbmtfcHVy
Z2VfYWJzZW50X3N1cHBsaWVycygpIGRyb3BzIHRoZSBjb25zdW1lciBmd25vZGUgbGlua3Mgdmlh
DQo+IGZ3bm9kZV9saW5rc19wdXJnZV9jb25zdW1lcnMoKSwgd2hpY2ggZG9lcyBub3QgY2FsbA0K
PiBkcml2ZXJfZGVmZXJyZWRfcHJvYmVfdHJpZ2dlcigpLiAgQmVjYXVzZSBzcGlfbm9yX3Byb2Jl
KCkgdGhlbiByZXR1cm5zIGENCj4gbm9uLXplcm8gZXJyb3IsIHJlYWxseV9wcm9iZSgpIGp1bXBz
IHRvIHByb2JlX2ZhaWxlZCB3aXRob3V0IGNhbGxpbmcNCj4gZHJpdmVyX2JvdW5kKCkgb3IgZHJp
dmVyX2RlZmVycmVkX3Byb2JlX3RyaWdnZXIoKS4NCj4gDQo+IElmIHRoZSBjb25zdW1lciBhbHJl
YWR5IGRlZmVycmVkIGluIGRldmljZV9saW5rc19jaGVja19zdXBwbGllcnMoKSBiZWZvcmUNCj4g
c3BpX25vcl9wcm9iZSgpIHJhbiAoZm9yIGV4YW1wbGUsIHdoZW4gc3BpLW5vciBvciB0aGUgU1BJ
IGNvbnRyb2xsZXIgZHJpdmVyDQo+IGlzIGxvYWRlZCBhcyBhIG1vZHVsZSBhZnRlciB0aGUgZGVm
ZXJyZWQgcHJvYmUgdGltZW91dCwgb3Igd2hlbiB0aGUgZmxhc2ggaXMNCj4gcHJvYmVkIGFmdGVy
IHRoZSBjb25zdW1lciBkdXJpbmcgdGhlIGZpbmFsIGRlZmVycmVkX3Byb2JlX3dvcmtfZnVuYygp
IHBhc3MpLA0KPiBub3RoaW5nIG1vdmVzIHRoZSBjb25zdW1lciBmcm9tIGRlZmVycmVkX3Byb2Jl
X3BlbmRpbmdfbGlzdCB0bw0KPiBkZWZlcnJlZF9wcm9iZV9hY3RpdmVfbGlzdCB1bmxlc3MgYW4g
dW5yZWxhdGVkIGRldmljZSBiaW5kcyBsYXRlci4NCj4gDQo+PiAgIHN0YXRpYyBpbnQgc3BpX25v
cl9wcm9iZShzdHJ1Y3Qgc3BpX21lbSAqc3BpbWVtKQ0KPj4gICB7DQo+PiAgICAgICAgc3RydWN0
IHNwaV9kZXZpY2UgKnNwaSA9IHNwaW1lbS0+c3BpOw0KPj4gQEAgLTM2NzIsOCArMzY5MiwxMiBA
QCBzdGF0aWMgaW50IHNwaV9ub3JfcHJvYmUoc3RydWN0IHNwaV9tZW0gKnNwaW1lbSkNCj4+ICAg
ICAgICAgICAgICAgIGZsYXNoX25hbWUgPSBzcGktPm1vZGFsaWFzOw0KPj4NCj4+ICAgICAgICBy
ZXQgPSBzcGlfbm9yX3NjYW4obm9yLCBmbGFzaF9uYW1lLCAmaHdjYXBzKTsNCj4+IC0gICAgIGlm
IChyZXQpDQo+PiArICAgICBpZiAocmV0KSB7DQo+PiArICAgICAgICAgICAgIC8qIEEgZGVmZXJy
ZWQgcHJvYmUgKGUuZy4gb24gdGhlIHJlc2V0IEdQSU8pIG1heSBzdGlsbCBzdWNjZWVkLiAqLw0K
Pj4gKyAgICAgICAgICAgICBpZiAocmV0ICE9IC1FUFJPQkVfREVGRVIpDQo+PiArICAgICAgICAg
ICAgICAgICAgICAgc3BpX25vcl9wdXJnZV9hYnNlbnRfc3VwcGxpZXJzKGRldik7DQo+PiAgICAg
ICAgICAgICAgICByZXR1cm4gcmV0Ow0KPj4gKyAgICAgfQ0KPiANCj4gW1NldmVyaXR5OiBNZWRp
dW1dDQo+IENhbiBzcGlfbm9yX3B1cmdlX2Fic2VudF9zdXBwbGllcnMoKSBtaXNzIHRoZSBudm1l
bS1sYXlvdXQgY2hpbGQgbm9kZXMgd2hlbg0KPiBzcGlfbm9yX3NjYW4oKSBmYWlscyBhZnRlciBy
ZWdpc3RlcmluZyB0aGUgU0ZEUCBOVk1FTSBkZXZpY2U/DQpUaGlzIHNlcmllcyB0YXJnZXRzIGEg
Zmxhc2ggdGhhdCBpcyBub3QgcG9wdWxhdGVkIG9yIG5vdCByZWFjaGFibGUsIA0Kd2hpY2ggZmFp
bHMgYmVmb3JlIGFueXRoaW5nIGJlbG93IGl0cyBub2RlIGlzIHJlZ2lzdGVyZWQuIEEgZmxhc2gg
dGhhdCANCmlzIGRldGVjdGVkIGJ1dCB0aGVuIGZhaWxzIHNldHVwLCBvciBmYWlscyBsYXRlciBp
biBzcGlfbm9yX3Byb2JlKCksIGlzIA0Kb3V0IG9mIHNjb3BlLg0KDQo+IA0KPiBJbnNpZGUgc3Bp
X25vcl9zY2FuKCksIHNwaV9ub3JfaW5pdF9wYXJhbXMoKSBjYWxscw0KPiBzcGlfbm9yX3JlZ2lz
dGVyX3NmZHBfbnZtZW0oKSBiZWZvcmUgc3BpX25vcl9sYXRlX2luaXRfcGFyYW1zKCksDQo+IHNw
aV9ub3Jfc2V0dXAoKSwgc3BpX25vcl9pbml0KCkgYW5kIHNwaV9ub3Jfc2V0X210ZF9pbmZvKCku
DQo+IHNwaV9ub3JfcmVnaXN0ZXJfc2ZkcF9udm1lbSgpIHVzZXMgZGV2bV9udm1lbV9yZWdpc3Rl
cigpLCB3aGljaCBwb3B1bGF0ZXMNCj4gdGhlIG52bWVtLWxheW91dCBjaGlsZCBkZXZpY2UgYW5k
IHNldHMgZndub2RlLT5kZXYgb24gdGhlIG52bWVtLWxheW91dA0KPiBmd25vZGUgdmlhIG52bWVt
X2xheW91dF9jcmVhdGVfZGV2aWNlKCkuDQo+IA0KPiBJZiBhIGxhdGVyIHN0ZXAgaW4gc3BpX25v
cl9zY2FuKCkgZmFpbHMsIHNwaV9ub3JfcHVyZ2VfYWJzZW50X3N1cHBsaWVycygpDQo+IHJ1bnMg
YmVmb3JlIHJlYWxseV9wcm9iZSgpIGNhbGxzIGRldnJlc19yZWxlYXNlX2FsbCgpLiAgQXQgdGhh
dCBwb2ludA0KPiBmd25vZGUtPmRldiBpcyBzdGlsbCBub24tTlVMTCBvbiB0aGUgbnZtZW0tbGF5
b3V0IGZ3bm9kZSwgc28NCj4gZndfZGV2bGlua19wdXJnZV9hYnNlbnRfc3VwcGxpZXJzKCkgcmV0
dXJucyBlYXJseSBhdCB0aGUgImlmIChmd25vZGUtPmRldikNCj4gcmV0dXJuOyIgY2hlY2sgd2l0
aG91dCBwdXJnaW5nIGNvbnN1bWVyIGxpbmtzIG9uIHRoZSBsYXlvdXQgbm9kZSBvcg0KPiByZWN1
cnNpbmcgaW50byBpdHMgY2hpbGQgY2VsbCBub2RlcyAoc3VjaCBhcyBtYWMtYWRkcmVzcykuDQo+
IA0KPiBBbHNvLCBpZiBzcGlfbm9yX3Byb2JlKCkgZmFpbHMgd2l0aCBhIHBlcm1hbmVudCBlcnJv
ciBvdXRzaWRlDQo+IHNwaV9ub3Jfc2NhbigpIChzdWNoIGFzIGluIGRldm1fcmVndWxhdG9yX2dl
dF9lbmFibGUoKSwgZGlybWFwIGNyZWF0aW9uLCBvcg0KPiBtdGRfZGV2aWNlX3JlZ2lzdGVyKCkp
LCBzcGlfbm9yX3B1cmdlX2Fic2VudF9zdXBwbGllcnMoKSBpcyBub3QgY2FsbGVkIGF0DQo+IGFs
bC4NCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC9jb3Zlci4xNzk2MDIzMDU3LmdpdC5tYW5pa2FuZGFuLm1AbWljcm9jaGlwLmNv
bT9wYXJ0PTENCg0KDQotLSANClRoYW5rcyBhbmQgUmVnYXJkcywNCk1hbmlrYW5kYW4gTS4NCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
