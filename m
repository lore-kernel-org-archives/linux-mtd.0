Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F1D606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 00:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+FXFJuG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=HevOcKUi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=Esv9vXte
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J9XUoMANAIIW2S+3ZdL63nMXjifVo+jkSsNyM2oD2z8=; b=m+FXFJuGe+XeI10JCjRIYbQy08
	VbOdYde3fvqL0Z7MOI8PlNAuTki8/LLKV4czeJucmOkGyicHvzeRiNYIPpVATOy3tl9ttauPNsqRU
	EpCr245AnuovcZ4WNg9hhdCrGwYRAn9uIVU63Kh/Y18ib3jCqAd7hBzlDudDaXNSxdPhcVFACU0Kp
	bvfk+0gvP7d3cdLKmQXJ+ikwd/f8IdOLEcGDser48lRHCsobyuRJfA6UQNpf1kaJkvScrYMTQ2tCn
	R/e0zZatIDfwNuoceKv5M6Y9i0N0qMhQ/4zebgeVNac2SQCT3J9RYzWhE4LC0fe/gp+XuYUI1gPJn
	VDuSxMnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMAW-00000000tEA-2caf;
	Fri, 18 Dec 2026 00:49:56 +0000
Received: from smtp11.infineon.com ([2a00:18f0:1e00:4::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMAT-00000000tDL-1T0J
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 00:49:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797554993; x=1829090993;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=EoxmevXcmSHdR/N4mHu3k9iBCr7jZFeZrYlVeYFSrqw=;
  b=HevOcKUiNb44EUUZBzooMLMoy3D4ec1MREBviyNQ6UrlarMnj4wlUqqi
   ROQM0ELDR8mq/2RS6hBVckZcsQDNPVFuvRUQoIvFQrujE/1KF29ioxnip
   hOZTnY5NTQ9f1hAv2K/hWD7uQmx2gy36rQjdelrdZrt4ofA09SVju9xay
   s=;
X-CSE-ConnectionGUID: WbLQbKlNRKS0bIqPiAW7sg==
X-CSE-MsgGUID: C+AflDN/QL29sACDRH0Ezg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="175478267"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="175478267"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE805.infineon.com) ([172.23.29.31])
  by smtp11.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:49:49 +0100
Received: from MUCSE828.infineon.com (172.23.29.21) by MUCSE805.infineon.com
 (172.23.29.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 01:49:49 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE828.infineon.com
 (172.23.29.21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 01:49:48 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 01:49:48 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.101) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:49:48 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNAdrew5iDsNdjOV3wUKmQ30yKQxctOXDRHcJkfe/tqo72PZnPKlQJGJk3JzbFHeVdQuE5FahN+fz4PVvM7FCrknCx8FnHfCR3Lmj7Rjl5ifyMe/RiN/zzm5RqAeTDhZEy/eAFSTPHxUdmhuHnQQFWaw+6V0fkFrlhPThBM6n8TYWkDe913iEXPpnbBTQPkB/GdOdLjUYwoPDFqp7wX9aM7eT9smybCrysZRoa8ZvS+iMI2QJiqrMEe+WpSl5ex/Sk+vubNkqpQqr1K2xFrHW+k7To5FVOb2COFzjLiVYI7KyLL15JLEs6pwT0hs5sT4sfCOsp9bdly4CylrYH+umA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EoxmevXcmSHdR/N4mHu3k9iBCr7jZFeZrYlVeYFSrqw=;
 b=dCEZS3dqssTto7bTneA1/c/m+VzhkX38tco/ns05dOcMQkPgJtFDVRynvp5iePw71xtr3L016we/QK6qBbnaALlmd93sVuscmtAsRfyPnQb+S3ygRATslup7+dvFm4nKVGrZ/4bpW0kw/DP1BeNAuam7qx0GdWzFglrG5GK8/C4nZYxvf1eVqAbnjtQKP00AdbhKwFaowkId5RVBXWFWVdDScK/5xTmLhj5c52+x71+1VcjvTCI8KaWZajUkKdaAk36nWrDX/2a3AYKxqJumwNtNAs3eVv474mRV5aVClz1V6uWt9lsw0tCp8J6XcCX9ZfPe7Kxw0bqL4T7v6n5cnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EoxmevXcmSHdR/N4mHu3k9iBCr7jZFeZrYlVeYFSrqw=;
 b=Esv9vXte5h2QR9Ark+AIH1nybwTcmtrDxCE5b6C6nxWc7gruzqCa8Nl1ENo/IqWHRfD+3UOIbOEoCVyvnG2ZVYSzIe1hdkh2gT8ZHcUpSjZWTBKt4eKkRXcaKW2v3vMQIxV1yHKQkNcbAPCAQPG6AjBIQI1B+Z9xedy9KWaa8Sg=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AS8PR03MB6885.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 00:49:41 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:49:41 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>
CC: <pratyush@kernel.org>, <mwalle@kernel.org>, <tudor.ambarus@linaro.org>,
	<miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2
 Gb parts
Thread-Topic: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of
 2 Gb parts
Thread-Index: AQHdiQfKFr9ToDgb3UiIxOqc0ogiRbde8tfggAIg7ICAAOv0wA==
Date: Fri, 18 Dec 2026 00:49:41 +0000
Message-ID: <MA9PR03MB672438B463563963D28567F1B1935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
 <20261211003619.178630-2-ericyunlinchiang@gmail.com>
 <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
 <20261217103937.767283-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261217103937.767283-1-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AS8PR03MB6885:EE_
x-ms-publictraffictype: Email
client-request-id: 94b1dbeb-69f9-41aa-a20c-d8f763be67f4
request-id: 0ce28774-1da6-4755-3b4d-08df5ca0cd1d
x-ms-office365-filtering-correlation-id: 0ce28774-1da6-4755-3b4d-08df5ca0cd1d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|38070700021|18002099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|11063799006|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info: i9XHT99Thbo/EpFoegj9wPBlsifkFFbbA13nFawh1hbTP5Tbc1HY7kM5SkGSNP/GthiAcZfnPmckD0HdfgYd+PClAIWJ3LBLmxAlCkVnz6pjGJKGZLLtAjkiGh/yc6EHVsTzW+JicOJoRA+3c8+9TPbE+bMhcl+it9ElBacRDunIJJ1onZlCgbqDDQfRBVmhFUENq+qEMBHJp8VNz8xXQ9/QkjtLY48iwGobizXdoczlTtxHsm42u43B9ft1WWVNscKUz6pJ/qGffcOlmD9D9iahRvR7Rr9CIkMhkmQ97gIWTXHRJDjGAR/1q+6iJyfyMwzD5yvIliHrlm3/RZ8rtlU4YzcJyH2ghAeV8cgxGEgHdWieRqem9QxG/uTYnM3tWFqGlgC2neJF+8oxQ2nFTYqqJp1pPlhw3vBoLx0w61QkkyGziA/7mQpx/vGEZvFr76UeA/K1/pHuCufhoFD/3j6vk5wYwubdf7HAI97dkNCuGmPj+cucwR6EMmP2GngOzKdFBmn3PN8BvP7+JQUlJ8KZtW34j0BzIWWUu5TykSQa/SSeXxL0Wblbb+c7tAQ/vJrYte4g6TRCZFT6xiGQ5cI83JfW6ex1jNT72NoAXU/7cgI7Cm+aV5tmA4Ja19owZZOLRxWfsjGJGYYKslg9aSvdbZ0VKU/cyy9KA/Dr7/8j8fKlHkivOpmpX/4O2jDFpvx82kEFxAKkcHxHJ9HnseGf4tsZ5KzHnR7chRm3+0g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(38070700021)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?8EPwkwVjsTV+81yteEhXOUAcjAHAOelVMqSSVyU/v1ZYbB9r5WCINg5xVZFF?=
 =?us-ascii?Q?vBFvQkC0hX583w2jE4FOU9rL4PSmsbQLcQCmqu9HCs/KMOjBkex2WMVJcSmV?=
 =?us-ascii?Q?Jl6tugr+GgdC4UX4m+jneRtW0opKSN1vfCPu3pxhPYwz3rIYcRkG9IdO4qum?=
 =?us-ascii?Q?/M/YH3RfS4x7WLsaCwgsEwtDlicT9HYgKRu1ERZx5W7AoJoyAD8NZ80+p0gz?=
 =?us-ascii?Q?ULdPV2FgGEtFOR8RYIKYLI8koYKI/LOoiGRNQ9crZHmwMS+F2BP6vjVzTLft?=
 =?us-ascii?Q?dqtc/EsQnVfAB5MewxwJv8mtt1KYu7GgiRUieJNwOALL8wVmW5U0QDO5wf+0?=
 =?us-ascii?Q?qg8OsTXgLbK9ENjTcSvTUq3nJZdlJppdZLs/C4ClxtaWSVuGkislPTceLTCb?=
 =?us-ascii?Q?t79711QpqJFxI8cuSDLXn+fRqsw5yggZ/LPgNurMQrHzPHq4bLJ2GLxoXrGe?=
 =?us-ascii?Q?79BaaseQajEaBdtkVu7gIAMQ3xo1deFqFnkPxvN5MonaBf5G1hI9qpYBW1QX?=
 =?us-ascii?Q?i4SS9g2EVUi6qpo99igbl7tMZMYpRVDNT4AfE56pa3GmJvdsohNNktYrCQME?=
 =?us-ascii?Q?Ne+/rdTPDcFH2oysitq5AgOpw2qCWdfmd3SXGslgymS5PNY0Li7K9LBig+SM?=
 =?us-ascii?Q?ksfciaokILngRvq7BS1AgeZ5Mylf94945QD+JNeh7Akbl6Vn/Uh5Mq9CcvWF?=
 =?us-ascii?Q?Uc/WKDjYAb4SEsjqafLHLdDkG2EYUbpS3ShMSb83f72E4d/GdYtV8DPwJQkO?=
 =?us-ascii?Q?A0b7ajsbgIc6K3FUYZVZ+4oBYsy8QKo1h4A5bdoHa503lFc1apSNMWnSGiiT?=
 =?us-ascii?Q?XxHSKhoeg7F5GyQ1u+7FzgulVISCw7qxvgP1FQggChdHZRC2IRWf67XdeL+P?=
 =?us-ascii?Q?qlmJPnBCj7YRuI7l4FwlBAVHkfxTM92rTHNkiFXk62hm6Fs9L2b7VCbYeVq2?=
 =?us-ascii?Q?aAzcqN+GfqkjsAnNR+55I6h1QYkEAyaiUlZpB8yPZQbSKvZwt/B48x0z0w3i?=
 =?us-ascii?Q?oo6zK5jHb6WPeDhzoUWKnvAioW94gmOh1iZdcpANaRufziFmNcTJjnJxPgTm?=
 =?us-ascii?Q?9bBk4MH54tHsYbMPYC1IALSCOs0F3wR714uBDyDEhtA41l6QknIoxGaNI93x?=
 =?us-ascii?Q?xm4oO9rvO8QQ3/EdDfmFa+xKBFmph4fAOtBH3DUceeWPTs6cMaEbiNEMIwJi?=
 =?us-ascii?Q?G8SKwGM0znZM0eBUIXk/vAvwr1G7YjKsq0zRmmbKkrugvcMLbJ4suwLmYh44?=
 =?us-ascii?Q?hnvbJ+2cj5sKB4vdHtrntswsUPYe7DEyAHGjfyMV/dukZtIYyWuX//EkGntE?=
 =?us-ascii?Q?bT66Yq8F1iHvd7xggwaSzhRTJvEzuE+zwrJGDqmGvd33bzP/sdizz+wjpSQl?=
 =?us-ascii?Q?DGJMkOy6n0m0hzRmtKCx/EY0pXxD8s/4y3WNTmRUkOpDHHfs9UeTEVP2NdqR?=
 =?us-ascii?Q?uzLS+Lmbo+nlEMUrft3LQKNOpSTHueCefQMSocvjF7oJ4mrM2i2iLZKiqR+6?=
 =?us-ascii?Q?H08RexFaKOLlH/1ysg3vGHdV2pBChnUFVd62e6BcnmLRKVqsRFxNBMfbTS8e?=
 =?us-ascii?Q?UEa6y//68737qlXEnSF5uYn0pYC66fiTC4fhSB8E0r+L4m67D+nxbyuHd7qs?=
 =?us-ascii?Q?g+4zwDpuD1SpCbecVu8UXJetj4XIeTQJ7TPTfW+jC7Fq/dyJg5CG04dgLGLr?=
 =?us-ascii?Q?8+QaxkrXEmuEhXzJbubLT2R0N8TkAeOa5IoVFQ4icy7SV7Qv5eZPSRmnWiTF?=
 =?us-ascii?Q?0x2vYD5iFVV5Kfe/lN7vjfy2DEjXM3E=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XIA6U4ahd5FqZgKoouGLQktT49Et+vaGQwkZtuxWqoN8eqp9NnXP1MNCR9I7GBR4aJCkWbEGqCXduIv2hSSIsJgNrreIyWdMFDRcRiSsKFDQtEc8RqRx3z7LrfyzO8UYeUPlVep2AOtTBTFU6DpzrXrKGF59wkTbDOypcvVOveWpyR2vq+VapViZhVmIlWNmxsvITJZfBmnWMfuULTM0sPWm8NsCstftD1w8k1EhIaUdvA4BQ1JlnamghipPjX1pWq7R6VI7alEMSx+ndkFtZZYO5O2QwBNKFla+CZuoxpV1+gZIgYwefQbgZthzk7NHuaxAc+5RlzyY2J1OaqHnFw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ce28774-1da6-4755-3b4d-08df5ca0cd1d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:49:41.5580
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ho65bvMQxyn80spNYknDxYPGiaGIAcGpeLRcoz5MWh5C38Zo+bByluymDP8Kql18b682s3tWqjnjBjaLg/EkEHegrUizzO0JJcZHN7B6LfI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB6885
X-OriginatorOrg: infineon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_164953_732848_6D541957 
X-CRM114-Status: UNSURE (   8.73  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric,

> On Wed, Dec 16, 2026 at 02:25:21AM +0000, Takahiro Kuwano wrote:
> > In s25hx_t and S28hx_t families, 2Gb parts are dual-die stacks.
> > If SFDP reports fewer than two dice, it should also be overridden with
> > n_dice = 2, although we are not aware of any such devices.
> 
> Agreed. With only the SCCR map, vreg_offset has one entry, so raising
> n_dice also needs an offset for the second die.
> 
We don't have any 2Gb parts with only the SCCR map. So, we don't need
to think about such case and patching.

Thanks,
Takahiro


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
