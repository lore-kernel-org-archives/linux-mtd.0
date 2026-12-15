Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01D2606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 03:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/KF5wYd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PmKfoVqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dgRzciclOKs5h/2fq044lnlVDPs0xMsiMQWzlm/z+3s=; b=D/KF5wYdwhnI2CpnRiWuVxCdvX
	c3jU6mBT/7jPl0N1dalcyMGfa55jU3Cqa/TrNTChN+2gX2zddg2AHYkJTqllkkYryHRTqQXM9z8Fk
	Ett1HLStRzT+iHif7x6NAI2PRb3KjlmofRJKTH/lMvD52LxsukWC5f67pedfByUfcH/ZXhq4nLxaL
	7tLMaw5poMb/aULlgDdaWMDFPeP902OY7VFovSdNRokfOwjcldksPN2STt2kUtpvho57ciLxbb4Mc
	X5H8ha6KwqBuQiyR5U0gyGigXxuLcDmMrJi6T5/bngXur8rvnyTcFGZW+/T2Y+nSxfxWbX3pRA63f
	9xZswXbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJMI-00000009Xsc-1mRr;
	Tue, 15 Dec 2026 03:37:46 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJME-00000009Xre-0Vpu
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 03:37:45 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=v4mVqQIiArSqW2CpApobtIP3/zwxaEPubGN1dFQ61b4=;
	b=PmKfoVqLwlALACQFLeBKmIWqZ0c+QSdtcpjQUOFtJBVFk110JtrGFzvaZnCtWJqUBVbyJitKM
	2VtAlmHFE4ip34X4VI4RoGGUssa5TW/dvu0EUG9bGEQtfIcsqiwDSbC3DtjNCylpg/NklBB1vST
	UZqocFtRi7vU5FDmhr7YWJA=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpN486r9BznTVr;
	Tue, 15 Dec 2026 11:35:52 +0800 (CST)
Received: from dggpemr500003.china.huawei.com (unknown [7.185.36.129])
	by mail.maildlp.com (Postfix) with ESMTPS id 6C4FB4057C;
	Tue, 15 Dec 2026 11:37:33 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500003.china.huawei.com (7.185.36.129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 11:37:33 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 11:37:32 +0800
Message-ID: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
Date: Tue, 15 Dec 2026 11:37:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ubifs: stop background thread and timers before freeing
 mount resources
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261214132501.227820-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261214132501.227820-1-zihengw03@163.com>
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_193743_068576_14890CB6 
X-CRM114-Status: GOOD (  21.65  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8xNCAyMToyNSwgWmloZW5nIFdlaSDlhpnpgZM6Cj4gSW4gbW91bnRfdWJp
ZnMoKSwgdGhlIGJhY2tncm91bmQgdGhyZWFkIGMtPmJndCBpcyBzdGFydGVkIGJlZm9yZQo+IHVi
aWZzX3JlYWRfbWFzdGVyKCksIExQVCBzZXR1cCwgam91cm5hbCByZXBsYXksIGFuZCByZWNvdmVy
eS4gT24gYSBmYWlsdXJlCj4gYWZ0ZXIga3RocmVhZF9ydW4oKSwgdGhlIGVycm9yIHBhdGggY3Vy
cmVudGx5IGZyZWVzIG9ycGhhbnMsIGRlc3Ryb3lzIHRoZQo+IGpvdXJuYWwsIGZyZWVzIExQVCBz
dHJ1Y3R1cmVzLCBhbmQgZnJlZXMgYy0+bXN0X25vZGUgYW5kIGMtPnJjdnJkX21zdF9ub2RlCj4g
YmVmb3JlIGNhbGxpbmcga3RocmVhZF9zdG9wKGMtPmJndCksIHdoaWxlIGZyZWVfd2J1ZnMoKSBh
bHNvIGZyZWVzCj4gYy0+amhlYWRzIHdpdGhvdXQgY2FuY2VsaW5nIHdyaXRlLWJ1ZmZlciBocnRp
bWVycy4KPiAKPiBEdXJpbmcgYSByZWFkL3dyaXRlIHJlY292ZXJ5IG1vdW50IChzdWNoIGFzIHVi
aWZzX3JlY292ZXJfc2l6ZSgpKSwKPiBub24tc3luY2hyb25vdXMgam91cm5hbCB3cml0ZXMgY2Fu
IGFybSB3cml0ZS1idWZmZXIgdGltZXJzIHdob3NlIGNhbGxiYWNrCj4gd2FrZXMgYy0+Ymd0LiBT
dG9wcGluZyBjLT5iZ3QgYW5kIGZyZWVpbmcgYy0+amhlYWRzIHdpdGhvdXQgZmlyc3QKPiBjYW5j
ZWxpbmcgdGhvc2UgdGltZXJzIGxlYXZlcyBib3RoIGMtPmJndCBhbmQgd2J1Zl90aW1lcl9jYWxs
YmFja19ub2xvY2soKQo+IGFibGUgdG8gYWNjZXNzIGZyZWVkIG1vdW50IHN0YXRlLgoKSGkgWmlo
ZW5nLApJIHRoaW5rIHRoZSBwcm9ibGVtIGNhbiB0aGVvcmV0aWNhbGx5IGhhcHBlbiBpbiB1Ymlm
cyBhdXRoZW50aWNhdGlvbiAKbW9kZSwgYW5kIHRoZXJlIGlzIG9ubHkgb25lIHBsYWNlICgndWJp
ZnNfcmVjb3Zlcl9zaXplKGMsIGZhbHNlKScpIGNvdWxkIAp0cmlnZ2VyIGF5c25jIGpvdXJuYWwg
d3JpdGUuIEFuZCBJIGhvcGUgeW91IGNhbiBwcm92aWRlIGEgcmVwcm9kdWNlciB0byAKdmVyaWZ5
IGl0LgoKSSB0aGluayBhIGJldHRlciBzb2x1dGlvbiBsb29rcyBsaWtlIHRoZSBlcnJvciBoYW5k
bGluZyBwYXRoIGluIAp1Ymlmc19iZ193YnVmc19zeW5jLCBob3cgZG8geW91IHRoaW5rPwpkaWZm
IC0tZ2l0IGEvZnMvdWJpZnMvc3VwZXIuYyBiL2ZzL3ViaWZzL3N1cGVyLmMKaW5kZXggMzg5NzI3
ODY4MTdlLi43ZjRhNjRhZTgwMGIgMTAwNjQ0Ci0tLSBhL2ZzL3ViaWZzL3N1cGVyLmMKKysrIGIv
ZnMvdWJpZnMvc3VwZXIuYwpAQCAtMTE5OCw3ICsxMTk4LDcgQEAgc3RhdGljIGludCBjaGVja19m
cmVlX3NwYWNlKHN0cnVjdCB1Ymlmc19pbmZvICpjKQogICAqLwogIHN0YXRpYyBpbnQgbW91bnRf
dWJpZnMoc3RydWN0IHViaWZzX2luZm8gKmMpCiAgewotICAgICAgIGludCBlcnI7CisgICAgICAg
aW50IGVyciwgaTsKICAgICAgICAgbG9uZyBsb25nIHgsIHk7CiAgICAgICAgIHNpemVfdCBzejsK
CkBAIC0xNTc4LDYgKzE1NzgsMTMgQEAgc3RhdGljIGludCBtb3VudF91YmlmcyhzdHJ1Y3QgdWJp
ZnNfaW5mbyAqYykKICBvdXRfbWFzdGVyOgogICAgICAgICBrZnJlZShjLT5tc3Rfbm9kZSk7CiAg
ICAgICAgIGtmcmVlKGMtPnJjdnJkX21zdF9ub2RlKTsKKyAgICAgICBmb3IgKGkgPSAwOyBpIDwg
Yy0+amhlYWRfY250OyBpKyspIHsKKyAgICAgICAgICAgICAgIHN0cnVjdCB1Ymlmc193YnVmICp3
YnVmID0gJmMtPmpoZWFkc1tpXS53YnVmOworCisgICAgICAgICAgICAgICBtdXRleF9sb2NrX25l
c3RlZCgmd2J1Zi0+aW9fbXV0ZXgsIHdidWYtPmpoZWFkKTsKKyAgICAgICAgICAgICAgIGNhbmNl
bF93YnVmX3RpbWVyX25vbG9jayh3YnVmKTsKKyAgICAgICAgICAgICAgIG11dGV4X3VubG9jaygm
d2J1Zi0+aW9fbXV0ZXgpOworICAgICAgIH0KICAgICAgICAgaWYgKGMtPmJndCkKICAgICAgICAg
ICAgICAgICBrdGhyZWFkX3N0b3AoYy0+Ymd0KTsKICBvdXRfd2J1ZnM6Cgo+IAo+IEFkZCBhIHVi
aWZzX3N0b3BfYmd0KCkgaGVscGVyIGFib3ZlIG1vdW50X3ViaWZzKCkncyBrZXJuZWwtZG9jIGNv
bW1lbnQKPiB0byBjYW5jZWwgd3JpdGUtYnVmZmVyIHRpbWVycyBhbmQgc3RvcCBjLT5iZ3QsIGlu
dm9rZSBpdCBhdCBvdXRfb3JwaGFucywKPiBvdXRfam91cm5hbCwgb3V0X2xwdCwgYW5kIG91dF9t
YXN0ZXIsIGFuZCBjYW5jZWwgd2J1ZiB0aW1lcnMgaW5zaWRlCj4gZnJlZV93YnVmcygpIGJlZm9y
ZSBmcmVlaW5nIGMtPmpoZWFkcy4KPiAKPiBDb21waWxlLXRlc3RlZCBvbmx5IG9uIHg4Nl82NC4K
PiAKPiBGaXhlczogMWU1MTc2NGEzYzJhICgiVUJJRlM6IGFkZCBuZXcgZmxhc2ggZmlsZSBzeXN0
ZW0iKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogWmloZW5n
IFdlaSA8emloZW5ndzAzQDE2My5jb20+Cj4gLS0tCj4gICBmcy91Ymlmcy9zdXBlci5jIHwgMjEg
KysrKysrKysrKysrKysrKysrKy0tCj4gICAxIGZpbGUgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZnMvdWJpZnMvc3VwZXIuYyBiL2Zz
L3ViaWZzL3N1cGVyLmMKPiBpbmRleCAzODk3Mjc4NjgxN2UuLjdlMTJiMzEwNTk3MSAxMDA2NDQK
PiAtLS0gYS9mcy91Ymlmcy9zdXBlci5jCj4gKysrIGIvZnMvdWJpZnMvc3VwZXIuYwo+IEBAIC04
NzUsNiArODc1LDcgQEAgc3RhdGljIHZvaWQgZnJlZV93YnVmcyhzdHJ1Y3QgdWJpZnNfaW5mbyAq
YykKPiAgIAo+ICAgCWlmIChjLT5qaGVhZHMpIHsKPiAgIAkJZm9yIChpID0gMDsgaSA8IGMtPmpo
ZWFkX2NudDsgaSsrKSB7Cj4gKwkJCWhydGltZXJfY2FuY2VsKCZjLT5qaGVhZHNbaV0ud2J1Zi50
aW1lcik7Cj4gICAJCQlrZnJlZShjLT5qaGVhZHNbaV0ud2J1Zi5idWYpOwo+ICAgCQkJa2ZyZWUo
Yy0+amhlYWRzW2ldLndidWYuaW5vZGVzKTsKPiAgIAkJCWtmcmVlKGMtPmpoZWFkc1tpXS5sb2df
aGFzaCk7Cj4gQEAgLTExODksNiArMTE5MCwyMCBAQCBzdGF0aWMgaW50IGNoZWNrX2ZyZWVfc3Bh
Y2Uoc3RydWN0IHViaWZzX2luZm8gKmMpCj4gICAJcmV0dXJuIDA7Cj4gICB9Cj4gICAKPiArc3Rh
dGljIHZvaWQgdWJpZnNfc3RvcF9iZ3Qoc3RydWN0IHViaWZzX2luZm8gKmMpCj4gK3sKPiArCWlu
dCBpOwo+ICsKPiArCWlmIChjLT5qaGVhZHMpIHsKPiArCQlmb3IgKGkgPSAwOyBpIDwgYy0+amhl
YWRfY250OyBpKyspCj4gKwkJCWhydGltZXJfY2FuY2VsKCZjLT5qaGVhZHNbaV0ud2J1Zi50aW1l
cik7Cj4gKwl9Cj4gKwlpZiAoYy0+Ymd0KSB7Cj4gKwkJa3RocmVhZF9zdG9wKGMtPmJndCk7Cj4g
KwkJYy0+Ymd0ID0gTlVMTDsKPiArCX0KPiArfQo+ICsKPiAgIC8qKgo+ICAgICogbW91bnRfdWJp
ZnMgLSBtb3VudCBVQklGUyBmaWxlLXN5c3RlbS4KPiAgICAqIEBjOiBVQklGUyBmaWxlLXN5c3Rl
bSBkZXNjcmlwdGlvbiBvYmplY3QKPiBAQCAtMTU3MCwxNiArMTU4NSwxOCBAQCBvdXRfaW5mb3M6
Cj4gICAJbGlzdF9kZWwoJmMtPmluZm9zX2xpc3QpOwo+ICAgCXNwaW5fdW5sb2NrKCZ1Ymlmc19p
bmZvc19sb2NrKTsKPiAgIG91dF9vcnBoYW5zOgo+ICsJdWJpZnNfc3RvcF9iZ3QoYyk7Cj4gICAJ
ZnJlZV9vcnBoYW5zKGMpOwo+ICAgb3V0X2pvdXJuYWw6Cj4gKwl1Ymlmc19zdG9wX2JndChjKTsK
PiAgIAlkZXN0cm95X2pvdXJuYWwoYyk7Cj4gICBvdXRfbHB0Ogo+ICsJdWJpZnNfc3RvcF9iZ3Qo
Yyk7Cj4gICAJdWJpZnNfbHB0X2ZyZWUoYywgMCk7Cj4gICBvdXRfbWFzdGVyOgo+ICsJdWJpZnNf
c3RvcF9iZ3QoYyk7Cj4gICAJa2ZyZWUoYy0+bXN0X25vZGUpOwo+ICAgCWtmcmVlKGMtPnJjdnJk
X21zdF9ub2RlKTsKPiAtCWlmIChjLT5iZ3QpCj4gLQkJa3RocmVhZF9zdG9wKGMtPmJndCk7Cj4g
ICBvdXRfd2J1ZnM6Cj4gICAJZnJlZV93YnVmcyhjKTsKPiAgIG91dF9jYnVmOgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQg
ZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1tdGQvCg==
