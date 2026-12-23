Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4191606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 12:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pn6cU2Jh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Vl+eywsw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3UoNIMJdJ1Eo7kqtFSw52G+5w7nddGaNaHlBogCVKuY=; b=Pn6cU2Jhut/Bo1y6oe2+juJtm9
	HIpHnBCO2y8iRvZIrFxOGqR+uGED7VjnjAyiQnkUGioHgAcYiT5rnn1Tg85lZvi0blJ/cZUd8zXPs
	hGPjq4utvjTuSNbVBuyGytZDBv4IYHojqPeMcTR44p0AYQ4uJv4ocdP1lzBQYGsDUTwNk2xHC/uHQ
	I5zyEW5u/zd06Dw5Ff3awmi4SCBBT841I6zAcEhmcUiWutO8UV93m87PCUSpU4fntQ8+Ek8jVNNGi
	tS7GNjjGFn1BNWzniWZpwmTRfJOxpr8Brwc7LZBR9E0diqwLfO7+jWkwvbS3ovCCJYeq4zNOqoj63
	6x9Md3dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL9x-0000000D6lL-05K4;
	Wed, 23 Dec 2026 12:09:33 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL9s-0000000D6jL-1cyX
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 12:09:31 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=On3BupAjbAbbBGdm6yrV0IAcq5ouY7/1ROqyiACr9Fw=;
	b=Vl+eywsw7O5J1ymr2J/yEiy6hvPJxOjkUsVWr1HWXqaTjH8QGuOpqelQ/DZIiZPuSzdnJNF9F
	o7NCKlQAIfe1N4ZJBgtBMAS0z7M2IjyG0V+XIjbgZkvl8XUxubQiDn9LrMrwSa19Oo+9Prok1Ro
	zSo2k8HC21x+OMBgOY5esqw=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvW2X21cFzcZy9;
	Wed, 23 Dec 2026 20:07:16 +0800 (CST)
Received: from dggpemr500018.china.huawei.com (unknown [7.185.36.199])
	by mail.maildlp.com (Postfix) with ESMTPS id B0AAF4058C;
	Wed, 23 Dec 2026 20:09:13 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500018.china.huawei.com (7.185.36.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 20:09:13 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 20:09:12 +0800
Message-ID: <6851c0d1-22ef-4132-b3f5-d5ec82dbbe4a@huawei.com>
Date: Wed, 23 Dec 2026 20:09:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: ubi: fix improper error handle in ubi_wl_put_peb
To: <sashiko-reviews@lists.linux.dev>, Ryder Wang <rydercoding@hotmail.com>,
	Richard Weinberger <richard@nod.at>
CC: linux-mtd <linux-mtd@lists.infradead.org>
References: <SY4P282MB1611224C24081AFC9CFE7BB0BF27A@SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM>
 <sashiko-outbox-285788@kernel.org>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <sashiko-outbox-285788@kernel.org>
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_040929_460094_76D18434 
X-CRM114-Status: GOOD (  29.38  )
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8yMyAxNjoxNywgc2FzaGlrby1ib3RAa2VybmVsLm9yZyDlhpnpgZM6Cj4g
VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKPiBpc3N1ZXMgdG8gY29uc2lkZXI6Cj4gLSBbSGlnaF0gbXRkOiB1Ymk6IG1p
c3NpbmcgdmFsaWQgU2lnbmVkLW9mZi1ieSB0cmFpbGVyIGR1ZSB0bwo+ICAgIGluZGVudGF0aW9u
Cj4gLSBbTG93XSBtdGQ6IHViaTogbWlzc2luZyBGaXhlcyB0cmFpbGVyIGZvciB1Ymlfd2xfcHV0
X3BlYigpIGJ1ZyBmaXgKPiAtIFtMb3ddIG10ZDogdWJpOiByZWR1bmRhbnQgc2NoZWR1bGVfZXJh
c2UoKSByZXRyeSBpbiB1Ymlfd2xfcHV0X3BlYigpCj4gLS0KPiAKPiBjb21taXQgNWM1N2FhOGMy
OGFhM2FhMWI1MDMwYmUyOWNmOGM0NjY2OTcyNzkwMQo+IEF1dGhvcjogUnlkZXIgV2FuZyA8cnlk
ZXJjb2RpbmdAaG90bWFpbC5jb20+Cj4gCj4+IG10ZDogdWJpOiBmaXggaW1wcm9wZXIgZXJyb3Ig
aGFuZGxlIGluIHViaV93bF9wdXRfcGViCj4+Cj4+ICAgICAgSW4gdGhlIGZ1bmN0aW9uIHViaV93
bF9wdXRfcGViKCksIGlmIHNjaGVkdWxlX2VyYXNlKCkgcmV0dXJucyBlcnJvciwKPj4gICAgICB0
aGlzIG5vZGUgd2lsbCBiZSBpbnNlcnRlZCBpbnRvIHViaS0+dXNlZCB0cmVlLgo+Pgo+PiAgICAg
IFRoaXMgZXJyb3IgaGFuZGxlIGlzIG5vdCBwcm9wZXIuIFRoZSBvcmlnaW5hbCBzb3VyY2VzIG9m
IHRoaXMgbm9kZSBjYW4KPj4gICAgICBiZSBkaWZmZXJlbnQsIHNvIGl0J3MgaW5jb3JyZWN0IHRv
IG1vdmUgaXQgdG8gdWJpLT51c2VkIHRyZWUKSGkgUnlkZXIsIEluIGFkZGl0aW9uIHRvIFNhc2hp
a28ncyBvcGluaW9uLApJIHRoaW5rIHRoaXMgZXJyb3IgaGFuZGxpbmcgYnJhbmNoIGNhbiBiZSBh
cHByb2FjaGVkIGluIHRoZSBmb2xsb3dpbmcgd2F5czoKICBhLiBMZXQgVUJJIGVudGVyIHJvLW1v
ZGUKICBiLiBSZXRyeSBzY2hlZHVsZV9lcmFzZSBmb3IgbXVsdGlwbGUgdGltZXMKICBjLiBSZXR1
cm4gdGhlIGVudHJ5ICdlJyB0byB0aGUgdXNlZCBsaW5rZWQgbGlzdChDdXJyZW50IGltcGxlbWVu
dGF0aW9uKQoKT3B0aW9uIGEpIGlzIHNvbWV3aGF0IGNydWRlIGJlY2F1c2UgVUJJIGhhcyBub3Qg
cmVhY2hlZCB0aGUgcG9pbnQgb2YgCm1ldGFkYXRhIGluY29uc2lzdGVuY3kgYW5kIGlycmVjb3Zl
cmFiaWxpdHkuCk9wdGlvbiBiKSBjYW5ub3QgZnVuZGFtZW50YWxseSBzb2x2ZSB0aGUgcHJvYmxl
bS4gRm9yIG1lbW9yeSBhbGxvY2F0aW9uIApmYWlsdXJlcywgbm8gbWF0dGVyIGhvdyBtYW55IHRp
bWVzIHRoZSByZXRyeSBpcyBwZXJmb3JtZWQsIGl0IG1heSAKc3VjY2VlZCBvbiB0aGUgTisxIGF0
dGVtcHQuClRoZSBwcm9ibGVtIHdpdGggc29sdXRpb24gYykgaXMgdGhhdCBhZnRlciAnZScgaXMg
cGxhY2VkIGluIHRoZSB1c2VkIApsaXN0LCBVQkkgbWF5IGxvc2UgYW4gYXZhaWxhYmxlIFBFQiBp
biBzb21lIHNjZW5hcmlvcy4gRm9yIGV4YW1wbGUsIGluIAp0cnlfcmVjb3Zlcl9wZWItPnViaV93
bF9wdXRfcGViKHViaSwgdm9sX2lkLCBsbnVtLCBuZXdfcG51bSwgMSksIApuZXdfcG51bSB3aWxs
IGJlIHBlcm1hbmVudGx5IHJldGFpbmVkIGluIHRoZSB1c2VkIGxpc3QsIGFuZCBVQkkgd2lsbCAK
ZXhwZXJpZW5jZSBhIHNwYWNlIGxlYWsuIEluIHNvbWUgc2NlbmFyaW9zLCB0aGlzIG1heSBub3Qg
YmUgYSBwcm9ibGVtLiAKRm9yIGV4YW1wbGUsIAp1Ymlmc19jcmVhdGUtPnViaWZzX2pubF91cGRh
dGUtPm1ha2VfcmVzZXJ2YXRpb24tPnJlc2VydmVfc3BhY2UtPnViaWZzX2ZpbmRfZnJlZV9zcGFj
ZS0+dWJpZnNfbGViX3VubWFwKEVOT01FTSksIAp0aGUgc3lzY2FsbCBmYWlscywgYnV0IGxudW0g
Y2FuIHN0aWxsIGJlIHVzZWQgYnkgdWJpZnMgaW4gdGhlIG5leHQgdGltZSwgCmFuZCB0aGUgZmls
ZSBzeXN0ZW0gY2FuIGNvbnRpbnVlIHRvIHJ1bi4KVGhlcmVmb3JlLCBJIHRoaW5rIHRoYXQgdGhl
IHByb2JsZW0gc2hvdWxkIGJlIGZpeGVkIGJhc2VkIG9uIHNwZWNpZmljIApzY2VuYXJpb3MuCgoK
Pj4gICAgICBhcmJpdHJhcmlseS4gQWRkaXRpb25hbGx5LCB0aGUgb25seSBwb3NzaWJsZSBlcnJv
ciBvZiBzY2hlZHVsZV9lcmFzZSgpIGlzCj4+ICAgICAgZXhoYXVzdGVkIG1lbW9yeSwgdGhlIGVy
cm9yIGNhbiBtb3N0bHkgYmUgdGVtcG9yYXJ5LCBzbyB0aGUgcmV0cnlpbmcKPj4gICAgICBvZiBl
cmFzaW5nIG9wZXJhdGlvbiBpcyBuZWNlc3NhcnkuCj4+Cj4+ICAgICAgVGhhdCdzIHRvIHNheSwg
d2UgY2FuIGltcHJvdmUgdGhpcyBlcnJvciBoYW5kbGUsIGp1c3QgbGlrZQo+PiAgICAgIF9fZXJh
c2Vfd29ya2VyKCkgd2hpY2ggaGFzIGEgcGVyZmVjdCBlcnJvciBoYW5kbGUgZm9yIHRoZSBzYW1l
IGNhc2UuCj4+Cj4+ICAgICAgU2lnbmVkLW9mZi1ieTogcnlkZXJjb2RpbmcgPHJ5ZGVyY29kaW5n
QGhvdG1haWwuY29tPgo+IAo+IFtTZXZlcml0eTogSGlnaF0KPiBUaGUgZW50aXJlIGNvbW1pdCBt
ZXNzYWdlIGJvZHkgaXMgaW5kZW50ZWQgYnkgZm91ciBzcGFjZXMsIGluY2x1ZGluZyB0aGUKPiBT
aWduZWQtb2ZmLWJ5IGxpbmUsIHNvIGdpdCB0cmFpbGVyIHBhcnNlcnMgZG8gbm90IHJlY29nbml6
ZSBpdC4gIEl0IGFsc28KPiB1c2VzICJyeWRlcmNvZGluZyIgaW5zdGVhZCBvZiBtYXRjaGluZyB0
aGUgQXV0aG9yIGhlYWRlci4gIFNob3VsZCB0aGUKPiBsZWFkaW5nIGluZGVudGF0aW9uIGJlIHJl
bW92ZWQgYW5kIHRoZSB0cmFpbGVyIHVwZGF0ZWQgdG86Cj4gCj4gICAgU2lnbmVkLW9mZi1ieTog
UnlkZXIgV2FuZyA8cnlkZXJjb2RpbmdAaG90bWFpbC5jb20+Cj4gCj4gW1NldmVyaXR5OiBMb3dd
Cj4gVGhpcyBsb29rcyBsaWtlIGEgYnVnIGZpeCBmb3IgdGhlIHNjaGVkdWxlX2VyYXNlKCkgZXJy
b3IgcGF0aCBpbgo+IHViaV93bF9wdXRfcGViKCkuICBTaG91bGQgdGhpcyBpbmNsdWRlOgo+IAo+
ICAgIEZpeGVzOiA4MDFjMTM1Y2U3M2QgKCJVQkk6IFVuc29ydGVkIEJsb2NrIEltYWdlcyIpCj4g
Cj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC91Ymkvd2wuYyBiL2RyaXZlcnMvbXRkL3ViaS93
bC5jCj4+IGluZGV4IDVhMGRiOTI4YTkwZWEuLjUyNmExYmY1ODU1MTEgMTAwNjQ0Cj4+IC0tLSBh
L2RyaXZlcnMvbXRkL3ViaS93bC5jCj4+ICsrKyBiL2RyaXZlcnMvbXRkL3ViaS93bC5jCj4+IEBA
IC0xMzMwLDEwICsxMzMwLDI5IEBAIGludCB1Ymlfd2xfcHV0X3BlYihzdHJ1Y3QgdWJpX2Rldmlj
ZSAqdWJpLCBpbnQgdm9sX2lkLCBpbnQgbG51bSwKPj4gICAJc3Bpbl91bmxvY2soJnViaS0+d2xf
bG9jayk7Cj4+ICAgCj4+ICAgCWVyciA9IHNjaGVkdWxlX2VyYXNlKHViaSwgZSwgdm9sX2lkLCBs
bnVtLCB0b3J0dXJlLCBmYWxzZSk7Cj4+IC0JaWYgKGVycikgewo+PiAtCQlzcGluX2xvY2soJnVi
aS0+d2xfbG9jayk7Cj4+IC0JCXdsX3RyZWVfYWRkKGUsICZ1YmktPnVzZWQpOwo+PiAtCQlzcGlu
X3VubG9jaygmdWJpLT53bF9sb2NrKTsKPj4gKwlpZiAoZXJyICE9IDApIHsKPj4gKwkJLyoKPj4g
KwkJICogTWVtb3J5IGFsbG9jYXRpb24gZmFpbGVkLiBUaGUgZW50cnkgaXMgbm90IGluIGFueSB0
cmVlCj4+ICsJCSAqIHJpZ2h0IG5vdyBhbmQgdGhlIGNhbGxlciBoYXMgYWxyZWFkeSB1bm1hcHBl
ZCB0aGUgTEVCLAo+PiArCQkgKiBzbyB0aGlzIFBFQiBtdXN0IGJlIGVyYXNlZCBldmVudHVhbGx5
LiBSZXRyeSBvbmNlIGJlZm9yZQo+PiArCQkgKiBnaXZpbmcgdXAuIElmIHRoZSByZXRyeSBmYWls
cyBhcyB3ZWxsLCBkZXN0cm95IHRoZSBXTAo+PiArCQkgKiBlbnRyeSBhbmQgc3dpdGNoIHRvIFIv
TyBtb2RlLCBsaWtlICdfX2VyYXNlX3dvcmtlcigpJwo+PiArCQkgKiBkb2VzLCBpbnN0ZWFkIG9m
IHNpbGVudGx5IHJlLWF0dGFjaGluZyB0aGUgZW50cnkgdG8gdGhlCj4+ICsJCSAqIEB1YmktPnVz
ZWQgdHJlZSB3aGljaCB3b3VsZCBsb3NlIGl0cyBvcmlnaW5hbCBzdGF0ZQo+PiArCQkgKiAoZS5n
LiBlcnJvbmVvdXMgb3Igc2NydWJiaW5nIHN0YXR1cywgdG9ydHVyZSBmbGFnKS4KPj4gKwkJICov
Cj4+ICsJCWRiZ193bCgic2NoZWR1bGluZyBlcmFzdXJlIG9mIFBFQiAlZCBmYWlsZWQsIHJldHJ5
aW5nIiwgcG51bSk7Cj4+ICsJCWVyciA9IHNjaGVkdWxlX2VyYXNlKHViaSwgZSwgdm9sX2lkLCBs
bnVtLCB0b3J0dXJlLCBmYWxzZSk7Cj4+ICsJCWlmIChlcnIpIHsKPiAKPiBbU2V2ZXJpdHk6IExv
d10KPiBJcyB0aGUgaW1tZWRpYXRlIHJldHJ5IG9mIHNjaGVkdWxlX2VyYXNlKCkgdXNlZnVsIGhl
cmU/Cj4gCj4gVGhlIG9ubHkgZmFpbHVyZSBpbiBzY2hlZHVsZV9lcmFzZSgpIGlzIGttYWxsb2Nf
b2JqKHN0cnVjdCB1Ymlfd29yaywKPiBHRlBfTk9GUykuICBGb3Igc21hbGwgR0ZQX05PRlMgYWxs
b2NhdGlvbnMgdGhlIGFsbG9jYXRvciBhbHJlYWR5Cj4gcmVjbGFpbXMgYW5kIHJldHJpZXMgaW50
ZXJuYWxseSwgc28gYW4gaW1tZWRpYXRlIGJhY2stdG8tYmFjayByZXRyeQo+IHdpbGwgbm90IHJl
Y292ZXIgZnJvbSBhIHRyYW5zaWVudCBtZW1vcnkgc2hvcnRhZ2UuCj4gCj4gVGhlIGNvbW1pdCBt
ZXNzYWdlIGFuZCBjb21tZW50IGFsc28gc2F5IHRoaXMgbWF0Y2hlcyBfX2VyYXNlX3dvcmtlcigp
LAo+IHdoaWNoIGluc3RlYWQgZGVzdHJveXMgdGhlIGVudHJ5IGFuZCBzd2l0Y2hlcyB0byByZWFk
LW9ubHkgbW9kZSBvbiB0aGUKPiBmaXJzdCBzY2hlZHVsZV9lcmFzZSgpIGZhaWx1cmUuICBEcm9w
cGluZyB0aGUgcmV0cnkgd291bGQgc2ltcGxpZnkgdGhpcwo+IHBhdGggYW5kIG1hdGNoIF9fZXJh
c2Vfd29ya2VyKCkuCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
