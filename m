Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2290B606A32F
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 11:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLThS0QB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=X3j6qDtX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dXWh7Q8K61WhiLwlsy3bQpoYsx2+CaweYppjzQigGNc=; b=BLThS0QBI1zmwUsTjmdqVmEkeJ
	bpXbYN3TlXez6Ut2a6lb8f09+l+Oqii3Tof4DTGguv/4NC69LcoBikTYhhsxTaOta4qFch5hkFuCV
	hQBtF8iL2Yppo2QjpAebUGSiH4qmUOforALTjEqx3iBuMmNDp2uGWjftBmgzoozgvU+4o52TbBlAu
	IGGQfQWFEBn3Rje6CaHtTrdKgFT/MMoOl8PS/9JT5Ut3TP/RkDxtGnMW9PSRtD78kzz+gLh+RJcW4
	Ci3MQZAycMlNw0yMPYwHcPJxdFJs656glwYtxLdg++d3lI3mCwf6GNKyAAWkdLTptRdWcEJ9yhN37
	utPRmKwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQnU-0000000AKki-3d8U;
	Tue, 15 Dec 2026 11:34:20 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQnR-0000000AKj0-1h2f
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 11:34:19 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6zMbE03fDwyuGWuyqQIgD93qMjGj9Zhc1x3LDX8t0Tc=;
	b=X3j6qDtXvR/6zmbNqTRMM/XkTjSmITr92OCin1bx/bxbkBKTjvf8sx0Jk5MTkL/wWaIT6DOhv
	hl0tqXSqIJVxNlQGIRGDGE5FSfo1gxYlG9Xh+xflH2YSBOvCNHuTc6B7smw/FjvWWrAvF6I5xG3
	1EQbBO0LyMftkLj1VFvX++M=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jpZfD3mXDz1K97L;
	Tue, 15 Dec 2026 19:32:36 +0800 (CST)
Received: from dggpemr100005.china.huawei.com (unknown [7.185.36.162])
	by mail.maildlp.com (Postfix) with ESMTPS id 4DBE140578;
	Tue, 15 Dec 2026 19:34:08 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100005.china.huawei.com (7.185.36.162) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:34:08 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:34:07 +0800
Message-ID: <d94626be-d3cc-474f-aea2-7431badcb504@huawei.com>
Date: Tue, 15 Dec 2026 19:34:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ubifs: cancel write-buffer timers before stopping
 background thread
To: <sashiko-reviews@lists.linux.dev>, Ziheng Wei <zihengw03@163.com>,
	"Richard Weinberger" <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>
References: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
 <20261215080850.363967-1-zihengw03@163.com>
 <sashiko-outbox-270190@kernel.org>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <sashiko-outbox-270190@kernel.org>
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_033418_231383_9A5FA930 
X-CRM114-Status: GOOD (  14.49  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8xNSAxNjoyMCwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyDlhpnpgZM6Cj4g
VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKPiBpc3N1ZSB0byBjb25zaWRlcjoKPiAtIFtMb3ddIHViaWZzOiByZWR1bmRh
bnQgb3Blbi1jb2RlZCBocnRpbWVyX2NhbmNlbCgpIGxvb3AgaW4KPiAgICB1Ymlmc19wdXRfc3Vw
ZXIoKQo+IC0tCj4gCj4gY29tbWl0IDc1YTgwNmM2YmEyODY4MmFjZjczMDZjOWMyMjc0MjFmOWI2
NWI5ODgKPiBBdXRob3I6IFppaGVuZyBXZWkgPHppaGVuZ3cwM0AxNjMuY29tPgo+IAo+IHViaWZz
OiBjYW5jZWwgd3JpdGUtYnVmZmVyIHRpbWVycyBiZWZvcmUgc3RvcHBpbmcgYmFja2dyb3VuZCB0
aHJlYWQKPiAKPiBUaGlzIGNvbW1pdCBleHRyYWN0cyB1Ymlmc19jYW5jZWxfd2J1Zl90aW1lcnMo
KSBhbmQgY2FsbHMgaXQgYmVmb3JlCj4gc3RvcHBpbmcgdGhlIGJhY2tncm91bmQgdGhyZWFkIGlu
IG1vdW50X3ViaWZzKCksIHViaWZzX3Vtb3VudCgpLCBhbmQKPiB1Ymlmc19yZW1vdW50X3J3KCkg
c28gYXJtZWQgd3JpdGUtYnVmZmVyIHRpbWVycyBhcmUgY2FuY2VsZWQgYmVmb3JlCj4gdGVhcmlu
ZyBkb3duIG1vdW50IHN0YXRlLgo+IAo+PiBkaWZmIC0tZ2l0IGEvZnMvdWJpZnMvc3VwZXIuYyBi
L2ZzL3ViaWZzL3N1cGVyLmMKPj4gaW5kZXggZDBjOWEwOTk4OGJjNy4uYjZlNjJiY2FlZjZhMiAx
MDA2NDQKPj4gLS0tIGEvZnMvdWJpZnMvc3VwZXIuYwo+PiArKysgYi9mcy91Ymlmcy9zdXBlci5j
Cj4gCj4gWyAuLi4gXQo+IAo+PiBAQCAtMTY2OSw2ICsxNjc0LDcgQEAgc3RhdGljIHZvaWQgdWJp
ZnNfdW1vdW50KHN0cnVjdCB1Ymlmc19pbmZvICpjKQo+PiAgIAlsaXN0X2RlbCgmYy0+aW5mb3Nf
bGlzdCk7Cj4+ICAgCXNwaW5fdW5sb2NrKCZ1Ymlmc19pbmZvc19sb2NrKTsKPj4gICAKPj4gKwl1
Ymlmc19jYW5jZWxfd2J1Zl90aW1lcnMoYyk7Cj4+ICAgCWlmIChjLT5iZ3QpCj4+ICAgCQlrdGhy
ZWFkX3N0b3AoYy0+Ymd0KTsKPiAKPiBbU2V2ZXJpdHk6IExvd10KPiBDYW4gdGhlIG9wZW4tY29k
ZWQgaHJ0aW1lcl9jYW5jZWwoKSBsb29wIGluIHViaWZzX3B1dF9zdXBlcigpIGJlIHJlbW92ZWQK
PiBub3cgdGhhdCB1Ymlmc191bW91bnQoKSBjYWxscyB1Ymlmc19jYW5jZWxfd2J1Zl90aW1lcnMo
Yyk/Cj4gCgpJIHRoaW5rIHNhc2hpa28gaXMgcmlnaHQuCj4gZnMvdWJpZnMvc3VwZXIuYzp1Ymlm
c19wdXRfc3VwZXIoKSB7Cj4gCS4uLgo+IAkJfSBlbHNlIHsKPiAJCQlmb3IgKGkgPSAwOyBpIDwg
Yy0+amhlYWRfY250OyBpKyspCj4gCQkJCS8qIE1ha2Ugc3VyZSB3cml0ZS1idWZmZXIgdGltZXJz
IGFyZSBjYW5jZWxlZCAqLwo+IAkJCQlocnRpbWVyX2NhbmNlbCgmYy0+amhlYWRzW2ldLndidWYu
dGltZXIpOwo+IAkJfQo+IAl9Cj4gCj4gCXViaWZzX3Vtb3VudChjKTsKPiAJLi4uCj4gfQo+IAo+
IEluIHViaWZzX3B1dF9zdXBlcigpLCB0aGF0IGxvb3AgcnVucyBhZnRlciBrdGhyZWFkX3N0b3Ao
Yy0+Ymd0KSBhbmQKPiBieXBhc3NlcyB3YnVmLT5pb19tdXRleCBhbmQgY2FuY2VsX3didWZfdGlt
ZXJfbm9sb2NrKCksIHJpZ2h0IGJlZm9yZQo+IHViaWZzX3Vtb3VudChjKSBjYW5jZWxzIHRoZSB0
aW1lcnMgYWdhaW4uCj4gCj4gQ2FsbGluZyB1Ymlmc19jYW5jZWxfd2J1Zl90aW1lcnMoYykgYmVm
b3JlIGt0aHJlYWRfc3RvcChjLT5iZ3QpIGluCj4gdWJpZnNfcHV0X3N1cGVyKCkgYW5kIGRyb3Bw
aW5nIHRoZSByZWR1bmRhbnQgZWxzZSBicmFuY2ggd291bGQgcmVtb3ZlIHRoZQo+IGR1cGxpY2F0
aW9uIGFuZCBrZWVwIHRoZSB0aW1lci1iZWZvcmUtYmd0IHRlYXJkb3duIG9yZGVyIGNvbnNpc3Rl
bnQuCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
