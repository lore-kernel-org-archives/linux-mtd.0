Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BDC606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QojUP0ol;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=082R1N0E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e712aH8zpbHwrSvJzKzEo2MYG+ko4NrAzUTyHtBu9v4=; b=QojUP0ol1YweTLuTJxPS6mBRyJ
	MMaUiFzQ+s9mS1R93/mIRJZgIIrMp4mZsSt7UWMWMCLS0FoXQavGzPIsIB/IlWSeynYQNwaVMqEs4
	BORzWWeEb2w3xkJq4cz2BeAeMkbVcxPeW9d/CCI6+AdnzIix0VxmrEfOTSTpTrtY7QqTnQntgIdc1
	ggfDL+cKPa5hlKKcDbmMHF4ai/xTx6RxX2oZ7TnXp2/mJgiP6X1fiqswwAy/ggHw1zvhK6NiC8aKj
	5U/9cGG0Jfo56yHzkLZsQIJIZ60i3TGw+eqsrQxQFogRU3uT15JaBtdqp7lP166qvTGwbu9TvDynI
	Gf4Ghwrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXziC-00000004MGI-1UqL;
	Mon, 30 Nov 2026 11:38:24 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzi7-00000004MEI-2bfc
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:38:22 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=IQNezm1oS9lE3z8zIqjH85S7/tEgAfFBrVBY511RgvA=;
	b=082R1N0EM/YayrEm1Vp+DH6FfI86qAaoejkLRtDBHWhYd0YuIndGcekcnStgcgc4LHaNtvh1p
	uO1Dmz+4+fpgwRuFzka0iRPz68qffsUo48atz+zFxqyhQecSwxRP1opdQVl5HvUx1CPUMESYGn1
	xh88jz7MeDDkBKPz6cjaMu8=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jdMSR6swgz1T4Fn;
	Mon, 30 Nov 2026 19:37:11 +0800 (CST)
Received: from whupemo200011.china.huawei.com (unknown [7.152.185.179])
	by mail.maildlp.com (Postfix) with ESMTPS id F14A840577;
	Mon, 30 Nov 2026 19:38:08 +0800 (CST)
Received: from [10.174.177.171] (10.174.177.171) by
 whupemo200011.china.huawei.com (7.152.185.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 19:38:08 +0800
Message-ID: <3f96eca8-031a-4bb4-92e8-2b63284c87f3@huawei.com>
Date: Mon, 30 Nov 2026 19:38:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mtd-utils] ubifs-utils: only link with -rdynamic if the
 linker supports it
To: Yegor Yefremov <yegorslists@googlemail.com>,
	<linux-mtd@lists.infradead.org>
CC: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
References: <20261130095724.2076609-1-yegorslists@googlemail.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261130095724.2076609-1-yegorslists@googlemail.com>
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemo200011.china.huawei.com (7.152.185.179)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_033820_272678_5A8C9F9B 
X-CRM114-Status: GOOD (  13.41  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMS8zMCAxNzo1NywgWWVnb3IgWWVmcmVtb3Yg5YaZ6YGTOgo+IGNvbmZpZ3Vy
ZSB1bmNvbmRpdGlvbmFsbHkgc2V0cyBEVU1QX1NUQUNLX0xEIHRvIC1yZHluYW1pYyB3aGVuIGJ1
aWxkaW5nCj4gdGhlIFVCSUZTIHV0aWxzLiBOb3QgYWxsIHRvb2xjaGFpbnMgc3VwcG9ydCBpdCwg
ZS5nLiB0aGUgb25lcyBmb3Igbm9NTVUKPiB0YXJnZXRzIHByb2R1Y2luZyBGTEFUIGJpbmFyaWVz
LCBzbyB0aGUgYnVpbGQgb2YgbWtmcy51YmlmcyBhbmQKPiBmc2NrLnViaWZzIGZhaWxzIHRoZXJl
Ogo+IAo+ICAgIGFybS1saW51eC1nY2M6IGVycm9yOiB1bnJlY29nbml6ZWQgY29tbWFuZC1saW5l
IG9wdGlvbiAnLXJkeW5hbWljJwo+IAo+IEl0IGFsc28gb3ZlcnJpZGVzIGEgRFVNUF9TVEFDS19M
RCB2YWx1ZSBwYXNzZWQgYnkgdGhlIHVzZXIsIGFsdGhvdWdoIGl0Cj4gaXMgZGVjbGFyZWQgYXMg
YSBwcmVjaW91cyB2YXJpYWJsZS4KPiAKPiBLZWVwIGEgRFVNUF9TVEFDS19MRCB2YWx1ZSBzZXQg
YnkgdGhlIHVzZXIsIGFuZCBvdGhlcndpc2Ugb25seSB1c2UKPiAtcmR5bmFtaWMgaWYgYSB0ZXN0
IHByb2dyYW0gbGlua3Mgd2l0aCBpdC4gV2l0aG91dCBpdCwgZHVtcF9zdGFjaygpCj4gc3RpbGwg
cHJpbnRzIHRoZSBhZGRyZXNzZXMsIGp1c3Qgd2l0aG91dCBzeW1ib2wgbmFtZXMuCj4gCj4gRml4
ZXM6IDI0ZjRkOGFiZDlmYyAoInViaWZzLXV0aWxzOiBBZGQgaW1wbGVtZW50YXRpb25zIGZvciBs
aW51eCBrZXJuZWwgcHJpbnRpbmcgZnVuY3Rpb25zIikKPiBBc3Npc3RlZC1ieTogQ2xhdWRlOmNs
YXVkZS1vcHVzLTUtNQo+IFNpZ25lZC1vZmYtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0
c0Bnb29nbGVtYWlsLmNvbT4KPiAtLS0KPiAgIGNvbmZpZ3VyZS5hYyB8IDEyICsrKysrKysrKysr
LQo+ICAgMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKUmV2
aWV3ZWQtYnk6IFpoaWhhbyBDaGVuZyA8Y2hlbmd6aGloYW8xQGh1YXdlaS5jb20+Cj4gCj4gZGlm
ZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwo+IGluZGV4IDA5ZjIxOTEuLmNh
NzBiOGMgMTAwNjQ0Cj4gLS0tIGEvY29uZmlndXJlLmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4g
QEAgLTE0MCw3ICsxNDAsMTcgQEAgQUNfQVJHX1ZBUihbRFVNUF9TVEFDS19MRF0sIFtsaW5rZXIg
ZmxhZ3MgZm9yIHJkeW5hbWljXSkKPiAgIEFTX0lGKFt0ZXN0ICJ4JHdpdGhfdWJpZnMiID0gInh5
ZXMiXSwgWwo+ICAgCW5lZWRfdXVpZD0ieWVzIgo+ICAgCW5lZWRfZ2V0cmFuZG9tPSJ5ZXMiCj4g
LQlEVU1QX1NUQUNLX0xEPSItcmR5bmFtaWMiCj4gKwlBU19JRihbdGVzdCAieCR7RFVNUF9TVEFD
S19MRCtzZXR9IiAhPSAieHNldCJdLCBbCj4gKwkJQUNfTVNHX0NIRUNLSU5HKFt3aGV0aGVyIHRo
ZSBsaW5rZXIgYWNjZXB0cyAtcmR5bmFtaWNdKQo+ICsJCXNhdmVfTERGTEFHUz0iJExERkxBR1Mi
Cj4gKwkJTERGTEFHUz0iJExERkxBR1MgLXJkeW5hbWljIgo+ICsJCUFDX0xJTktfSUZFTFNFKFtB
Q19MQU5HX1BST0dSQU0oW10sIFtdKV0sCj4gKwkJCVtEVU1QX1NUQUNLX0xEPSItcmR5bmFtaWMi
Cj4gKwkJCSBBQ19NU0dfUkVTVUxUKFt5ZXNdKV0sCj4gKwkJCVtEVU1QX1NUQUNLX0xEPSIiCj4g
KwkJCSBBQ19NU0dfUkVTVUxUKFtub10pXSkKPiArCQlMREZMQUdTPSIkc2F2ZV9MREZMQUdTIgo+
ICsJXSkKPiAgIF0pCj4gICAKPiAgIEFTX0lGKFt0ZXN0ICJ4JHdpdGhfemxpYiIgIT0gInhubyJd
LCBbCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
