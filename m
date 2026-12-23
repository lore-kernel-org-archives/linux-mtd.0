Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA62606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 08:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gDYPQ52u;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Vd/IEDVM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tqyi2Vl28+PNPU9kYII9tYdW03KO27j9lIS8XXQJ3OQ=; b=gDYPQ52uPl/hyou18Q3Qwa75DP
	I3yRAXxaq8pyqle4vwjcwG6lVReKwYGi8W7YiGe2A9WmOz3Sl7Y9ryArQXSX4vHaRuf+eH8LwWWkW
	fr+hxbpgPhDdnftD2zc1BQGvAVufavPlywqCYOuH9bW31qF//Q7/6RYNcRvWkkWXGGUW8d7iiJ8OO
	Rea75JljOmFqaHvZqMMwTbUPIehMd9n77GHTmuuL4MTcohPhgc8t6nGL1ZGgO2TvVPhdwNyPxTQE7
	xDkKQqhvgmR8gD6czd84o+BpnNCKioGPaDLC8mmVehcSbDStCP9zRDwE5N3huWV5sJNRsRBaSA4+f
	agAPLcIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHJi-0000000Cldv-0RvE;
	Wed, 23 Dec 2026 08:03:22 +0000
Received: from mail-australiaeastazolkn190100000.outbound.protection.outlook.com ([2a01:111:f403:d40d::] helo=SY8PR01CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHJf-0000000CldN-1Npi
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 08:03:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tE7wWruXDdTryPSMt2N4koOUw8I75yF1cBoYI2H8WFfTzorJ8SF6C7oRH6obq+eo5qKE8suXVzDIE342/0b54cBnFHojWs0sBPEwUaZOTaXr+0hMzBJW+4Oam8LVQyBL5PRlLTGS0+e0em/PDih1OTz875iPQvcNdrbrDdMiok5RslUn0wJ9UMje/sK/MdK+CwI0KJskmPI3rd48m6CMRG5N5cLTzFH5NZVSLbToCpNIXpxJVEbx6xAAc9dNjzgkHzdSAL7anS3C1vMLiailGmY0Q6R+jTurtk29MMfEQN7gdD1rkIX8VWRATn7oC06GFXGLp088g1qek/Hz2TqjDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9mzxnaMCuYLdCbM28Zdee7X27t4pmeZ08vA8bNumMvQ=;
 b=Ni7PJP0C9FsL1t2Mr9Z1wQsx3W9lzfw96Lvr5gdCW/hE/51tsC1qjGHmimoZSQ0Jz088AiQkdu7EwAo9T6pJNXkkHeuusOQEQaSa3atpfP8lzsdF4TPcxPr+xMxotyHejp/+AbwP8v87JrPBZASSt3ovLKhp59GP6vIOcAb1g+72xBe6IT7qtUQk88IT6q5d8KC+icwNBH/9HEL2xcT5C4PH0DsG1e0nEwzKaYWCMkgRn5Ln4Iv9DwM1NN0ncD1bLqr4krXLww/3c3G9DGlqDcn8+6+V52wyzzpobBXYL6Fb4/zOCDHn8L6RdwfcqlJUjf/Q7Gov5DCGz1sQOAvYSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mzxnaMCuYLdCbM28Zdee7X27t4pmeZ08vA8bNumMvQ=;
 b=Vd/IEDVMPWRGdLyE0ljfbGyajNp6UJVqSomQGcUKplEm04H0KqVjNMB+EfVxqRe7X4L/Z2qwhTdPQA8+HK2TvcVT6sejlp2URmMsS9imqBfXgGMwQNPa3vXMJflmH+Edx0R1rjfsTl1o9x2IXcgNgNvr6ofOKPMIh74QM7DrAC09jXmVVRRNuLPDJugYR22nDS2ZUAqyH0YWx9JpUiXChGrDZGMpO8086gR4FFPNp2Qdgi5i7hvcj8p5RBYagxfVjMPGKqsYqhepntEGS9L/SjeB9uRDlz3oE5DP9Exa/vGKPVMTujLFUkOlpHZpYUevQXpo4EHxX5x2XH2sw1BqYg==
Received: from SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:c3::11) by
 SY7P282MB6231.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:331::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Wed, 23 Dec 2026 08:03:08 +0000
Received: from SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM
 ([fe80::c66f:4fa5:e768:4d52]) by SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM
 ([fe80::c66f:4fa5:e768:4d52%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:03:08 +0000
From: Ryder Wang <rydercoding@hotmail.com>
To: Richard Weinberger <richard@nod.at>, Zhihao Cheng
	<chengzhihao1@huawei.com>
CC: linux-mtd <linux-mtd@lists.infradead.org>, Ryder Wang
	<rydercoding@hotmail.com>
Subject: [PATCH] mtd: ubi: fix improper error handle in ubi_wl_put_peb
Thread-Topic: [PATCH] mtd: ubi: fix improper error handle in ubi_wl_put_peb
Thread-Index: AQHdkrJ84z0c87KbPU2otLheJYf7hw==
Date: Wed, 23 Dec 2026 08:03:08 +0000
Message-ID: <SY4P282MB1611224C24081AFC9CFE7BB0BF27A@SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY4P282MB1611:EE_|SY7P282MB6231:EE_
x-ms-office365-filtering-correlation-id: 3a318d03-4133-439d-edb0-08df60cb2e4d
x-ms-exchange-slblob-mailprops: ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u49ZyKeqOX41baYVddJpdTdNOyTrsMPuwixDAS6N0/gEdlbHMZATy0hcYtIOEfSXudCTYvdLOJJztclJRC+kvD52oyDKi/pKl7sWmlfHdcpQtEYHINbruUgSKjk688dg6rlIaYfGdQUD+bpjhZXumIO0DEkyEv3puBpFuzW7/q92TZ2UPbtRvFYHBcc1rDABIfZnmUTJ2wYlqeMnlweghgEtAFF/ligfcxC0LEyB8IVVoGEdy04FArPpcLGWLZCHNG0ewv7mvRH+iWCSjD9EMTw06KLCbYVRFUS5DSR8PRe03kVtwRSy77uP6fWyCO8+/1soTXlNaAkYC5fFmJODoghsQvn09cTgG+akTtAdlqrLNNwLBQTgmCsHb6q+v477L/vUTFjNUnzBL7DCBfkTOh1IwA1h9B5+L3ag49SXYgsPEczZ5JfWBryyq/1cLNwXSz/+iDJdn8mO8O4lCOfDGAgOTgXvMg9fgUOV/z1OaOC4aMt+Uj/keM9kEGIR4FwTRDNNySI5IG9BQRRHabMNgldZ93zOrNxlh0idsYusIBfmgZIgmG3SfN8Wo+LyTrmutURu9rx/sN3bWyCxAcyguZaIZL0V6xZoS3ixuEf0Nk5IEWTyyL2IDiMAbxmnBptX/Pcb8bC2lWRoFeU7ii8I9lyvWLa5haiyyZUmFU8paKf4xPScpO23ZdcuILcLRQliIDABbVeLYa5rg=
x-microsoft-antispam: BCL:0;ARA:14566002|19110799012|41001999006|51005399006|31061999003|8062599012|8060799015|15080799012|24021099003|15030799006|25010399006|440099028|102099032|3412199025|40105399003|1710799026;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?gVLPuESyxt8WhpjosO1YZJ2yxLh8frYw/VWQEVdV096+QiDchVhVu2lEZT?=
 =?iso-8859-1?Q?/LNvn0T7oRwZTYaV4gNWCqqPvd95Ryn2HmgIWdtMyXl+0YRcwAtrjqXjFQ?=
 =?iso-8859-1?Q?+x1g+MCUDq9kw39qc6p3YbtvF2Jl6B2iqvx1rBLeFAs+f20AqkYSLgrK1C?=
 =?iso-8859-1?Q?s2qS7jD4dpiKxJYCj/lGVXXDkttsJLfM4MKTVtJjN011Q1AHf9lgqpgKrK?=
 =?iso-8859-1?Q?5xplNgWtPNxkrcAXHi4unbBE4sr0JiHsnVBdpcvg24pUreIXPRSfAVz+iD?=
 =?iso-8859-1?Q?hiF4RygAck6q+g9lit2uOafs2+1BD+9FYF6Z0wCUdk8AfFf3tf2MoEWqD8?=
 =?iso-8859-1?Q?J3QmnOqxKR2n+mP41N3K+4Zk9e2QAXqFs1S30FoK7GljNnMqejSzvXjiiN?=
 =?iso-8859-1?Q?Swag9K+XBNfTYpjSPvTc1QXax8u5QWnND3pFdKGD7zAxh7bbNf2oW4mSdX?=
 =?iso-8859-1?Q?rVzFwfYz3/HkCBpKKNgkG+pK8UkT4ZagKjaL0K7g0FbnOW/VDagfk+R/4v?=
 =?iso-8859-1?Q?9su/RTiqaOWPUrtdKVhom1IrwBw+Z17SrFZBQULHwA3ct4qNw9IdVQI8p/?=
 =?iso-8859-1?Q?gXl5whBkAUxufgP9FXm+dnykxgkEOIGneTZD0pjLI4PsjBjbcgFOn5nNcT?=
 =?iso-8859-1?Q?0s4+K23Kn+hWTeKQE2nK5tZqw+P0Ux+BaMO+84jLQsX5BuPzla3AjGydai?=
 =?iso-8859-1?Q?SRvCEYNmanCYf4kHRJ2SnJd29w4fSSvLqozUnRSwQIwGiwgUImIz2y9EGF?=
 =?iso-8859-1?Q?5VwU0ssi86qt3sZpGb2njOH57MVTHkgHbSl2AyjFz0PmEnrN1cYnoESURS?=
 =?iso-8859-1?Q?H5AygxMPbFf8+YhZEyodKYvyTT9Vu9qwFqq0TOZinKef8Ce3c4Qm0fji0g?=
 =?iso-8859-1?Q?hFhehgf8sgYtRw/Bhf5bjmju+pw1AYuHLzU/KzBFVbeBtunu6opDZXWPqw?=
 =?iso-8859-1?Q?a7FHIJIzdVSRIqVBoIzYruheGIaKfQWwUUNsHovDOD5a/nKIps/r8SsauU?=
 =?iso-8859-1?Q?+Dbstrpe0/eLVsHuCvehDJWCmyPPy9dMq4SPt7Fxi2TDJpDregpciASFTE?=
 =?iso-8859-1?Q?v19ofCXYvEJ7Rx8FKuB/1sY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?e2nkz+PC205S+5M7AlFdKPNdF4PloIPQdHfBWy6otRefxU6INRZlLNVbTY?=
 =?iso-8859-1?Q?6jGXX8qJCN4JBZp9Fr76yFdpAXZFYgy+roJZJ0T9AWD2xUMobVRJQU6A7u?=
 =?iso-8859-1?Q?R5A79wTPsu2V5hmn/kmOhUAky292ESfO2Ro3g+1rEKuFgxnpqEmaIFEaIV?=
 =?iso-8859-1?Q?sdCza7ewGKUDzGR8cvNoN8nJuBsmNBaV8QDKL4V2iRPUslcoAftkd4nuoL?=
 =?iso-8859-1?Q?bDspc0wCPjMK0XPrIzCWN6Hlndr1DZnBVlvhy+yZ/W+rmwU2IkTmybd+g1?=
 =?iso-8859-1?Q?OOQDzTLwpJST2G/3A5H+5JAgeBlqwf0noIyPRh1Uarb5DvryM/0xoW+woe?=
 =?iso-8859-1?Q?iJfAfJdKyWmxOeYAPnWcTOGlRw/6HmyRgyMsbSEDerXTLhphmAFMscLnBQ?=
 =?iso-8859-1?Q?OEAOChQwZHoxrcj93JrdNFeo5XQJLq98SkIEQlkhaqNp3VFlVqZqPqhhuc?=
 =?iso-8859-1?Q?D57Yk/3LPDRPwiwTF92AZP4SiubHPjcXmS5ZoTFd7olkjyoF7IyC/pDHZD?=
 =?iso-8859-1?Q?KDuQS9Y8ITRGSXwquWeF7SmQ3eCusdfcp+XZgU7MWoWgLGLKDQHpUJRcAV?=
 =?iso-8859-1?Q?v73ebXvvGu5TKVLZwGJIEIGZBLyF6zhtRjWk09pMW9j2zjhOScpEXHUixK?=
 =?iso-8859-1?Q?zWQ5kPkBrGWk7xrpGfUFNhkDvD/kv5LnWzH0Mx8ghS681vo84Sa8u+xzTy?=
 =?iso-8859-1?Q?tZBzYtUfFDs5UhQvMGaVfQs53/1uHJNvtq8wlIDI51VNRvZf7ya/TLZsxa?=
 =?iso-8859-1?Q?gbBTFkU0mGTQSJvMC4sUX+bnWRzSTjSf6npYNSFIGnq73G/cRxi0eH9TJH?=
 =?iso-8859-1?Q?eEVDfmE2kb0AgI3R3Nv113G3qf1+kdulZnt9m9wfC2zVGFPmPemLcOoF8t?=
 =?iso-8859-1?Q?kCKbZ8z4r9RheXg+7ev3e9ujnllKMWMQ/HqFy5zpJs8CEZxBQtrelUa8Cd?=
 =?iso-8859-1?Q?uzQ6iFu3omVBM/44iIBNFsTMPxpx7QhChuSE0f2b0Kt6PJTFy3Poi8RjSL?=
 =?iso-8859-1?Q?8QAZ4HaBzh1Tv+Q4n7dl9HBUaea0cxlXhlAGqGNzWZQt4sTIzASDuEyjym?=
 =?iso-8859-1?Q?ueW7J0rZr6GL/Gj9DwZZwE1F1VNo5HGs10UcnOY3NGtsjqgDf/YvS8l1t3?=
 =?iso-8859-1?Q?Xla2wggH5Ep6EXgXRTzzEAllYej/azcX8p/bFKkT0NFZ8EgBEVcYi6Yahd?=
 =?iso-8859-1?Q?vJ5/ToiJSBMno3UJfSa+SXpXXTbVAYv9KNzFkqkcavbdUm2IGXVarFpZuf?=
 =?iso-8859-1?Q?g3F1OAl+x+qDk6istu8kR9lphjMvh6jQI3lNE+GgNXvjp5cn3qSBvlLiUJ?=
 =?iso-8859-1?Q?UV/Q8p2iRSPxvOl/hGF6S+qRcdRxX70hruI8szFbyk5Muq80+5eF5GRTTQ?=
 =?iso-8859-1?Q?gQQZ2DqiCEGAj+Y7EgF67q7CnXMwyAKdLc2q1QQV19RVHNS47EjutDBmDW?=
 =?iso-8859-1?Q?ZEPnftkSCAA7PrVc?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e00fd.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a318d03-4133-439d-edb0-08df60cb2e4d
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:03:08.1057
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P282MB6231
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_000319_377736_F5D221FA 
X-CRM114-Status: UNSURE (   9.38  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.2 (-)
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_HOTMAIL_RCVD2,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

    In the function ubi_wl_put_peb(), if schedule_erase() returns error,
    this node will be inserted into ubi->used tree.
    
    This error handle is not proper. The original sources of this node can
    be different, so it's incorrect to move it to ubi->used tree
    arbitrarily. Additionally, the only possible error of schedule_erase() is
    exhausted memory, the error can mostly be temporary, so the retrying
    of erasing operation is necessary.
    
    That's to say, we can improve this error handle, just like
    __erase_worker() which has a perfect error handle for the same case.
    
    Signed-off-by: rydercoding <rydercoding@hotmail.com>

diff --git a/drivers/mtd/ubi/wl.c b/drivers/mtd/ubi/wl.c
index 7def041bbe48..7b0956a544cb
--- a/drivers/mtd/ubi/wl.c
+++ b/drivers/mtd/ubi/wl.c
@@ -1290,10 +1290,29 @@ int ubi_wl_put_peb(struct ubi_device *ubi, int vol_id, int lnum,
 	spin_unlock(&ubi->wl_lock);
 
 	err = schedule_erase(ubi, e, vol_id, lnum, torture, false);
-	if (err) {
-		spin_lock(&ubi->wl_lock);
-		wl_tree_add(e, &ubi->used);
-		spin_unlock(&ubi->wl_lock);
+	if (err != 0) {
+		/*
+		 * Memory allocation failed. The entry is not in any tree
+		 * right now and the caller has already unmapped the LEB,
+		 * so this PEB must be erased eventually. Retry once before
+		 * giving up. If the retry fails as well, destroy the WL
+		 * entry and switch to R/O mode, like '__erase_worker()'
+		 * does, instead of silently re-attaching the entry to the
+		 * @ubi->used tree which would lose its original state
+		 * (e.g. erroneous or scrubbing status, torture flag).
+		 */
+		dbg_wl("scheduling erasure of PEB %d failed, retrying", pnum);
+		err = schedule_erase(ubi, e, vol_id, lnum, torture, false);
+		if (err) {
+			ubi_err(ubi, "cannot schedule erasure of PEB %d, error %d",
+				pnum, err);
+			spin_lock(&ubi->wl_lock);
+			wl_entry_destroy(ubi, e);
+			spin_unlock(&ubi->wl_lock);
+			ubi_ro_mode(ubi);
+			up_read(&ubi->fm_protect);
+			return err;
+		}
 	}
 
 	up_read(&ubi->fm_protect);
______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
