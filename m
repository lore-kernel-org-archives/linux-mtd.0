Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99136606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BC8r9Y+I;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=inIFOuJc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jx6fUOV8sSpRwjbNwL6AU7COkB2BvMdPcjTwVdo+COU=; b=BC8r9Y+IG3C6hZVMqkfNFI1kUQ
	9Wp0EShJfzbxjn/63eq3hR1bCE89F83XAIs3QY7ZOCK5Pgt239pf3KBp7OAuh3WcHLNl+SW9LXw09
	H3Ii6pPUNT32i+EPleCUiOwmbX8ugK7FyxjB82iqdoBdvbHJGnZ4lKd6GnMOyV2z2kFvkzWbBjUmJ
	xq1jJixv7J2L8JVxYKG4uNa2QnxHqJt4jdTuDkrKqX5UfAkpDSCZQIqYNAwwFKEHR/cNdYawAagVP
	Ox5M557AcQwlumlVHGftWXr+Xi8SWv21Z3RB1mUC099PU2E2BBPN927Ca+1l5qO2Re6NV4pRgevN5
	hiDMaA4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzUW-00000004JzE-0QB0;
	Mon, 30 Nov 2026 11:24:16 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzUT-00000004Jy1-3Xdm
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:24:15 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=A8Q3OQKJpcFQgsVgoADm2o+0BEUwvMCoMAjYA555K5s=;
	b=inIFOuJcZnm35k6/rYP3b3BANkQPhkKVbFn00uQFKvKfFYrIjHCEppXSCwzlAVt3EcrgTBxYZ
	KjpKFwfaPojEthM2FQhyRK5OM7uDEiWCEFcFrahalhdjE1eZ5pYUBbgaEYeki45Z+3luJX5qjdk
	3EQ2/cSpz0XZw+hb+6nC5XI=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jdM8t0pxgz1K98D;
	Mon, 30 Nov 2026 19:23:42 +0800 (CST)
Received: from whupemo200011.china.huawei.com (unknown [7.152.185.179])
	by mail.maildlp.com (Postfix) with ESMTPS id 3758640586;
	Mon, 30 Nov 2026 19:24:03 +0800 (CST)
Received: from [10.174.177.171] (10.174.177.171) by
 whupemo200011.china.huawei.com (7.152.185.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 19:24:02 +0800
Message-ID: <dbb81da0-071e-4689-887f-0ed6acae9512@huawei.com>
Date: Mon, 30 Nov 2026 19:24:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mtd-utils] ubifs-utils: don't rely on __LONG_WIDTH__
To: Yegor Yefremov <yegorslists@googlemail.com>,
	<linux-mtd@lists.infradead.org>
CC: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
References: <20261130111122.2359177-1-yegorslists@googlemail.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261130111122.2359177-1-yegorslists@googlemail.com>
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemo200011.china.huawei.com (7.152.185.179)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032414_052664_ED1A072B 
X-CRM114-Status: GOOD (  13.50  )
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

CgrlnKggMjAyNi8xMS8zMCAxOToxMSwgWWVnb3IgWWVmcmVtb3Yg5YaZ6YGTOgo+IF9fTE9OR19X
SURUSF9fIGlzIG9ubHkgcHJlZGVmaW5lZCBzaW5jZSBHQ0MgNywgc28gd2l0aCBvbGRlciBjb21w
aWxlcnMKPiB0aGUgYnVpbGQgb2YgbWtmcy51YmlmcyBhbmQgZnNjay51YmlmcyBmYWlsczoKPiAK
PiAgICB1Ymlmcy11dGlscy9jb21tb24vYml0b3BzLmg6MTA6MjU6IGVycm9yOiAnX19MT05HX1dJ
RFRIX18nIHVuZGVjbGFyZWQgKGZpcnN0IHVzZSBpbiB0aGlzIGZ1bmN0aW9uKQo+IAo+IFdvcnNl
LCBpbiAiI2lmIEJJVFNfUEVSX0xPTkcgPT0gNjQiIHRoZSB1bmRlZmluZWQgbWFjcm8gc2lsZW50
bHkKPiBldmFsdWF0ZXMgdG8gMCwgc28gX19mZnMoKSBpZ25vcmVzIHRoZSB1cHBlciAzMiBiaXRz
IG9uIDY0LWJpdCB0YXJnZXRzLgo+IAo+IFVzZSBfX1NJWkVPRl9MT05HX18gaW5zdGVhZCwgd2hp
Y2ggR0NDIGhhcyBoYWQgc2luY2UgNC4zIGFuZCB3aGljaCBjbGFuZwo+IHN1cHBvcnRzIGFzIHdl
bGwuCj4gCj4gRml4ZXM6IDEyYjcwNjAyMzQ2OCAoInViaWZzLXV0aWxzOiBBZGQgYml0IG9wZXJh
dGlvbnMgaW1wbGVtZW50YXRpb25zIikKPiBBc3Npc3RlZC1ieTogQ2xhdWRlOmNsYXVkZS1vcHVz
LTUtNQo+IFNpZ25lZC1vZmYtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0c0Bnb29nbGVt
YWlsLmNvbT4KPiAtLS0KPiAgIHViaWZzLXV0aWxzL2NvbW1vbi9iaXRvcHMuaCB8IDIgKy0KPiAg
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKUmV2aWV3ZWQt
Ynk6IFpoaWhhbyBDaGVuZyA8Y2hlbmd6aGloYW8xQGh1YXdlaS5jb20+Cj4gCj4gZGlmZiAtLWdp
dCBhL3ViaWZzLXV0aWxzL2NvbW1vbi9iaXRvcHMuaCBiL3ViaWZzLXV0aWxzL2NvbW1vbi9iaXRv
cHMuaAo+IGluZGV4IDNhMmQzZjguLjI0M2IzNjEgMTAwNjQ0Cj4gLS0tIGEvdWJpZnMtdXRpbHMv
Y29tbW9uL2JpdG9wcy5oCj4gKysrIGIvdWJpZnMtdXRpbHMvY29tbW9uL2JpdG9wcy5oCj4gQEAg
LTcsNyArNyw3IEBACj4gICAKPiAgICNpbmNsdWRlIDxzdGRib29sLmg+Cj4gICAKPiAtI2RlZmlu
ZSBCSVRTX1BFUl9MT05HCQkJX19MT05HX1dJRFRIX18KPiArI2RlZmluZSBCSVRTX1BFUl9MT05H
CQkJKF9fU0laRU9GX0xPTkdfXyAqIDgpCj4gICAjZGVmaW5lIERJVl9ST1VORF9VUChuLCBkKQkJ
KCgobikgKyAoZCkgLSAxKSAvIChkKSkKPiAgICNkZWZpbmUgQklUU19UT19MT05HUyhucikJCURJ
Vl9ST1VORF9VUChuciwgQklUU19QRVJfTE9ORykKPiAgIAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
