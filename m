Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7B4606A31F
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 04:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fLSMEKyZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JoID2UbC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i2t5P8LCi6IwAqAZIB2vAhbCUIAlomwQvPjBoR2Hq5Y=; b=fLSMEKyZ7t0vf1pndhORCpBrLa
	np7DUzG1jGlQyV4VLRG1hjsaNNRJBTYQLTsnoDxQUWhx7AJDsJA5y1cxHZ6sGTBtYtDMXfHRB8ufB
	4XfGno95WaF1wDZgq17VLdTtjpWLSMt/IRUf79cV7+ziDW3gSAAI1rRNRH09cOKHF8+we1qNLR05Y
	KRDQCxa8x14Vi86wd3gRBIIAtbZk9eOPkJutEQdbcFJEzAvMDOidAKbxdyM7dde7UWGOoMhUtSmoI
	PhNq2d7vtLq+0KhTX/i4IFp0tKnXTop8ce9HKO1s9qwuU7O6kwl3/JFz034mLybMF70N2hq2C1w5C
	WTaecACA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2do-00000001aJc-3hTR;
	Mon, 28 Dec 2026 04:47:24 +0000
Received: from canpmsgout07.his.huawei.com ([113.46.200.222])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2dk-00000001aJB-437m
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 04:47:24 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kQbTpgqDE0bqRJXwADJhUAABvOh5P+MVil7oC0NgEDk=;
	b=JoID2UbC5A6ewacXqNX5/7pt0dQc3W1lL30z1m88eGLr0GJ+VjeJA8oVQxYc0tKFMpyJxcfot
	DoDfq4xun6DgaTcdTmtsZPCVV/cxhhRx5DCEpK3RktP0csTFE66Qvhltv+oDgDvigz9xxVYGf1z
	hYQWMKF5b2tn0Ms2Q4ZinXM=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jyP0N6d6MzLlSW;
	Mon, 28 Dec 2026 12:45:24 +0800 (CST)
Received: from dggpemr200001.china.huawei.com (unknown [7.185.36.96])
	by mail.maildlp.com (Postfix) with ESMTPS id 1D86240586;
	Mon, 28 Dec 2026 12:47:11 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200001.china.huawei.com (7.185.36.96) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 12:47:10 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 12:47:09 +0800
Message-ID: <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
Date: Mon, 28 Dec 2026 12:47:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>, Vignesh Raghavendra
	<vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261227144504.2042860-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261227144504.2042860-1-zihengw03@163.com>
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_204721_859883_D44F0A75 
X-CRM114-Status: GOOD (  19.84  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8yNyAyMjo0NSwgWmloZW5nIFdlaSDlhpnpgZM6Cj4gdm9sX2NkZXZfcmVh
ZCgpIHRyZWF0cyBvbmx5ICpvZmZwID09IHZvbC0+dXNlZF9ieXRlcyBhcyBFT0YsIGFuZAo+IHZv
bF9jZGV2X2RpcmVjdF93cml0ZSgpIGRvZXMgbm90IGNoZWNrICpvZmZwID49IHZvbC0+dXNlZF9i
eXRlcyBhdCBhbGwuCj4gdm9sX2NkZXZfbGxzZWVrKCkgdXNlcyBmaXhlZF9zaXplX2xsc2Vlaygp
LCBidXQgcHJlYWQ2NCgpL3B3cml0ZTY0KCkKPiBjYW4gcGFzcyAqb2ZmcCA+IHZvbC0+dXNlZF9i
eXRlcy4gVGhlIGZvbGxvd2luZyBjbGFtcCB0aGVuIHVuZGVyZmxvd3MKPiBjb3VudCBiZWNhdXNl
IGNvdW50IGlzIHNpemVfdDoKPiAKPiAJaWYgKCpvZmZwICsgY291bnQgPiB2b2wtPnVzZWRfYnl0
ZXMpCj4gCQljb3VudCA9IHZvbC0+dXNlZF9ieXRlcyAtICpvZmZwOwpIaSBaaWhlbmcsCkhvdyBk
b2VzIHRoZSB1bmRlcmZsb3cgaGFwcGVuIGlmICcqb2ZmcCA+PSB2b2wtPnVzZWRfYnl0ZXMnIGhh
cyBiZWVuIApjaGVja2VkIHBhc3M/Cgo+IAo+IFRoZSBvdmVyc2l6ZWQgcmVhZCBvciB3cml0ZSB3
YWxrcyBwYXN0IHRoZSB2b2x1bWUsIGFuZAo+IHViaV9lYmFfcmVhZF9sZWIoKS91YmlfZWJhX3dy
aXRlX2xlYigpIGluZGV4Cj4gdm9sLT5lYmFfdGJsLT5lbnRyaWVzW2xudW1dIHdpdGggYW4gb3V0
LW9mLXJhbmdlIGxudW0uCj4gCj4gVHJlYXQgKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVzIGFzIEVP
RiAocmV0dXJuaW5nIDApIGluIHZvbF9jZGV2X3JlYWQoKS4KPiBJbiB2b2xfY2Rldl9kaXJlY3Rf
d3JpdGUoKSwgcmV0dXJuIDAgZm9yIGNvdW50ID09IDAgYW5kIC1FTk9TUEMgZm9yCj4gbm9uLXpl
cm8gd3JpdGVzIHdoZW4gKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVzLCBtYXRjaGluZyBtdGRjaGFy
X3dyaXRlKCkKPiBhbmQgYmxrZGV2X3dyaXRlX2l0ZXIoKS4gQ2xhbXAgd2l0aCBjb3VudCA+IHZv
bC0+dXNlZF9ieXRlcyAtICpvZmZwIHNvCj4gdGhlIHN1YnRyYWN0aW9uIGNhbm5vdCB1bmRlcmZs
b3cuCj4gCj4gRm91bmQgYnkgTExNLWFzc2lzdGVkIHN0YXRpYyBhbmFseXNpcy4KPiBDb21waWxl
LXRlc3RlZCB3aXRoIFc9MSBvbiB4ODZfNjQgYW5kIHRlc3RlZCBpbiBRRU1VIHdpdGggS0FTQU4g
YW5kCj4gbG9ja2RlcCB1c2luZyBuYW5kc2ltIGFuZCBVQklfVk9MX1BST1BfRElSRUNUX1dSSVRF
OyBub3QgdGVzdGVkIG9uIHJlYWwKPiBoYXJkd2FyZS4KPiAKPiBGaXhlczogODAxYzEzNWNlNzNk
ICgiVUJJOiBVbnNvcnRlZCBCbG9jayBJbWFnZXMiKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwu
b3JnCj4gU2lnbmVkLW9mZi1ieTogWmloZW5nIFdlaSA8emloZW5ndzAzQDE2My5jb20+Cj4gLS0t
Cj4gdjEgLT4gdjI6Cj4gLSBJbiB2b2xfY2Rldl9kaXJlY3Rfd3JpdGUoKSwgcmV0dXJuIC1FTk9T
UEMgKGluc3RlYWQgb2YgMCkgZm9yCj4gICAgbm9uLXplcm8gd3JpdGVzIGF0IG9yIHBhc3Qgdm9s
LT51c2VkX2J5dGVzLCB3aGlsZSBrZWVwaW5nIHJldHVybiAwCj4gICAgZm9yIGNvdW50ID09IDAg
KHJlcG9ydGVkIGJ5IFNhc2hpa28gQUkgcmV2aWV3KS4KPiAtIHYxOiBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9yLzIwMjYxMjI3MDk1MTIwLjE5MjU0MzQtMS16aWhlbmd3MDNAMTYzLmNvbQo+IAo+
ICAgZHJpdmVycy9tdGQvdWJpL2NkZXYuYyB8IDkgKysrKysrKy0tCj4gICAxIGZpbGUgY2hhbmdl
ZCwgNyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL210ZC91YmkvY2Rldi5jIGIvZHJpdmVycy9tdGQvdWJpL2NkZXYuYwo+IGluZGV4IDhkZDAw
NWVmMzc2Yi4uMGJlMzA4ZTZkOGRmIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3ViaS9jZGV2
LmMKPiArKysgYi9kcml2ZXJzL210ZC91YmkvY2Rldi5jCj4gQEAgLTE4OSwxMyArMTg5LDEzIEBA
IHN0YXRpYyBzc2l6ZV90IHZvbF9jZGV2X3JlYWQoc3RydWN0IGZpbGUgKmZpbGUsIF9fdXNlciBj
aGFyICpidWYsIHNpemVfdCBjb3VudCwKPiAgIAkJdWJpX2Vycih2b2wtPnViaSwgImRhbWFnZWQg
dm9sdW1lLCB1cGRhdGUgbWFya2VyIGlzIHNldCIpOwo+ICAgCQlyZXR1cm4gLUVCQURGOwo+ICAg
CX0KPiAtCWlmICgqb2ZmcCA9PSB2b2wtPnVzZWRfYnl0ZXMgfHwgY291bnQgPT0gMCkKPiArCWlm
ICgqb2ZmcCA+PSB2b2wtPnVzZWRfYnl0ZXMgfHwgY291bnQgPT0gMCkKPiAgIAkJcmV0dXJuIDA7
Cj4gICAKPiAgIAlpZiAodm9sLT5jb3JydXB0ZWQpCj4gICAJCWRiZ19nZW4oInJlYWQgZnJvbSBj
b3JydXB0ZWQgdm9sdW1lICVkIiwgdm9sLT52b2xfaWQpOwo+ICAgCj4gLQlpZiAoKm9mZnAgKyBj
b3VudCA+IHZvbC0+dXNlZF9ieXRlcykKPiArCWlmIChjb3VudCA+IHZvbC0+dXNlZF9ieXRlcyAt
ICpvZmZwKQo+ICAgCQljb3VudF9zYXZlID0gY291bnQgPSB2b2wtPnVzZWRfYnl0ZXMgLSAqb2Zm
cDsKPiAgIAo+ICAgCXRidWZfc2l6ZSA9IHZvbC0+dXNhYmxlX2xlYl9zaXplOwo+IEBAIC0yNjQs
MTMgKzI2NCwxOCBAQCBzdGF0aWMgc3NpemVfdCB2b2xfY2Rldl9kaXJlY3Rfd3JpdGUoc3RydWN0
IGZpbGUgKmZpbGUsIGNvbnN0IGNoYXIgX191c2VyICpidWYsCj4gICAJaWYgKHZvbC0+dm9sX3R5
cGUgPT0gVUJJX1NUQVRJQ19WT0xVTUUpCj4gICAJCXJldHVybiAtRVJPRlM7Cj4gICAKPiArCWlm
IChjb3VudCA9PSAwKQo+ICsJCXJldHVybiAwOwo+ICsJaWYgKCpvZmZwID49IHZvbC0+dXNlZF9i
eXRlcykKPiArCQlyZXR1cm4gLUVOT1NQQzsKPiArCj4gICAJbG51bSA9IGRpdl91NjRfcmVtKCpv
ZmZwLCB2b2wtPnVzYWJsZV9sZWJfc2l6ZSwgJm9mZik7Cj4gICAJaWYgKG9mZiAmICh1YmktPm1p
bl9pb19zaXplIC0gMSkpIHsKPiAgIAkJdWJpX2Vycih1YmksICJ1bmFsaWduZWQgcG9zaXRpb24i
KTsKPiAgIAkJcmV0dXJuIC1FSU5WQUw7Cj4gICAJfQo+ICAgCj4gLQlpZiAoKm9mZnAgKyBjb3Vu
dCA+IHZvbC0+dXNlZF9ieXRlcykKPiArCWlmIChjb3VudCA+IHZvbC0+dXNlZF9ieXRlcyAtICpv
ZmZwKQo+ICAgCQljb3VudF9zYXZlID0gY291bnQgPSB2b2wtPnVzZWRfYnl0ZXMgLSAqb2ZmcDsK
PiAgIAo+ICAgCS8qIFdlIGNhbiB3cml0ZSBvbmx5IGluIGZyYWN0aW9ucyBvZiB0aGUgbWluaW11
bSBJL08gdW5pdCAqLwo+IGJhc2UtY29tbWl0OiBhZWJiNzI3NDQ3NjQwMzA0MGQ1ODJjNjE0Nzhk
ZjhmNGE3YmY5Y2QzCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
