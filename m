Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CE8606A32F
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZLKpb3IT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MOT7juuz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/tMiOqQ5877wciJc9GGNH2PwAdu8izFAU8k8/WXg0tU=; b=ZLKpb3ITcRrObUWbAr9IpnRphN
	cCTusT9LWK70+Sv8FHi0sQyiWgLoQmaJTuwTa7mPDP/hm6tmg/Q5mbF2DijnD5Cyl3I+eOhwUc6+T
	MZ0lXdltOpsj/cUalEGooFIdsL5kyzURZpl/QxtGEKf1CxENnRLye7fpzYttL7DkIDbpqzjYzIPoW
	vNhDfDv6iphe2DEiNB4d0XdxdidqYx7IOx4kyIVzBnUU6c9nBcaJVBJfgc71wdtzTKuRTr3vmgTkN
	ibgooBnuZ/lDok32wjQrJt1qjNFDG8UR7iujRZzKDjWuaDQ3CpgTYKnb/fO9IVYcUOn8WCFnlYIgQ
	ri4uwAXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Mu-0000000GVwz-3Xxb;
	Thu, 17 Dec 2026 11:09:52 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Mh-0000000GVvH-2QDn
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:09:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E54081A1AF4
	for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 11:09:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF5BC604ED;
	Thu, 17 Dec 2026 11:09:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B649C103C1DBC;
	Thu, 17 Dec 2026 12:09:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505772; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7Qs4b4BdlG3BtWVyl+pcFsb0UDWG37QqNfOvFE20yoo=;
	b=MOT7juuzsSRPnMq0XK/0TuQNqdBmzoZBmbsmiwAu2hsq35PVwKp+vOq/tZ/Pfcl6NQC8e+
	XBJ+6GvUBuzAMX2FLIP4tHx2lEA+5KRvtizIYfy5+GwrzhIgIAg7Swjib4LVSjjbziBeRt
	68EQlx1Q/UEC8paICk9IBwb+8pFbaqkiFUKXCvWupkUCPLCqmuhnDTIiQv8LjFzIhkO2a9
	XzlqLI09vGFtxeFz/GXdIIrYnv+hG6iEEdVIOkm65Mmz3BRJJkOtU7ED/LJTsSKDzmTCgD
	uPc1Hi/AUK/4Y++4xnGYd0GCIqegde+N94xYwIaJc5o6R37t51EHGaTIrbNe5A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 WeiXiong Liao <gmpy.liaowx@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
References: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
Subject: Re: [PATCH 0/3] mtd: mtdpstore: Fix attaching to and detaching
 from MTD devices
Message-Id: <179750576843.91323.530538958852734752.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:09:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_030939_774474_C1DC9E7A 
X-CRM114-Status: UNSURE (   9.96  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAxMSBEZWMgMjAyNiAwMDozNjoyMCArMDEwMCwgQWRyaWFuIEFtYnJvemV3aWN6IHdy
b3RlOgo+IFdoaWxlIGEgZGV2aWNlIGlzIGF0dGFjaGVkLCBhIHNlY29uZCBkZXZpY2UgdGhhdCBt
YXRjaGVzCj4gcHN0b3JlX2Jsay5ibGtkZXYsIHN1Y2ggYXMgYSBzZWNvbmQgcGFydGl0aW9uIG9m
IHRoZSBzYW1lIG5hbWUsIHRha2VzCj4gdGhlIGluZGV4IG1hdGNoZWQgb24gcmVtb3ZhbCBhbmQg
Y2FuIHJlcGxhY2UgdGhlIGF0dGFjaGVkIGRldmljZSdzIG1hcHMKPiBiZWZvcmUgcHN0b3JlL2Js
ayByZWZ1c2VzIGl0LiBSZW1vdmluZyB0aGUgc2Vjb25kIGRldmljZSBmaXJzdCBkZXRhY2hlcwo+
IHBzdG9yZSBmcm9tIHRoZSBmaXJzdDsgcmVtb3ZpbmcgdGhlIGZpcnN0IGRldmljZSBmaXJzdCBs
ZWF2ZXMgcHN0b3JlIG9uCj4gdGhlIGZyZWVkIGRldmljZS4gUGF0Y2ggMSBpZ25vcmVzIHN1Y2gg
YSBkZXZpY2UuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEKClsxLzNd
IG10ZDogbXRkcHN0b3JlOiBJZ25vcmUgb3RoZXIgbWF0Y2hpbmcgTVREIGRldmljZXMgd2hpbGUg
b25lIGlzIGF0dGFjaGVkCiAgICAgIGNvbW1pdDogMjJiN2RkMzRlOWViOGU1OTFmNjIwZTA0MTEw
OGFiOWU0M2M2YzMwNApbMi8zXSBtdGQ6IG10ZHBzdG9yZTogRG8gbm90IGRldGFjaCBmcm9tIGFu
IE1URCBkZXZpY2UgdGhhdCB3YXMgbmV2ZXIgYXR0YWNoZWQKICAgICAgY29tbWl0OiAwZGNiYzRk
N2Q1NTFkYTAyZmI3OGZiMGE0OTk4Njc5NWNhY2JlMGY0ClszLzNdIG10ZDogbXRkcHN0b3JlOiBT
ZXQgdGhlIE1URCBkZXZpY2UgYmVmb3JlIHJlZ2lzdGVyaW5nIHdpdGggcHN0b3JlL2JsawogICAg
ICBjb21taXQ6IDE4N2Q0ZWU2NmNmMjFjZmU5ZTE3MDY5NTFlNGU5MjBlMTc2MzUxOGMKClBhdGNo
ZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFy
dCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhl
bikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBs
aXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRk
Lwo=
