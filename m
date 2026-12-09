Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E26606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 05:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdxOLU06;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0DfeeAg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KQx00Dz3kobyJpnDjidIphjM15iPHAi8wUnax5i8GYg=; b=jdxOLU06W/0jTaczk0uTbrwypx
	ot+F6wFDmS0ADjYN04oVUWCW9GUx8lT/IqrtpPHprVIgSm7/siSYSjWQ5EUcCT8IHJKbx93ccatJE
	xfLwG/e/DR8JGktpIWEE2euDfJuAbvrWlZ5gnDqvrJSBw7YIuQy+meWdkrVH7H40LxCdCvEY6d+h3
	KK+0zLoI7bkkYIKf+5VofeIHekL7UqMVbDmFqETWH0M5KF/Xa2Wk/uqYPweyk2bv60VIgIS47SToa
	eC4qxz/XHvfBkZ1dEKm2x/JtC+vMcdveI0MXxK6+nUdQ7CEpBIAqwtvnJKdzNuLA2KRtSoOHsvbBE
	y+S9SzCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9ru-0000000ArLM-1wl2;
	Wed, 09 Dec 2026 05:05:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9rq-0000000ArKw-0mXK
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 05:05:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 767264387F;
	Wed,  9 Dec 2026 05:05:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E62D1F0092B;
	Wed,  9 Dec 2026 05:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792725;
	bh=MaKVIRgZ/ZbrslcIGCtJo1wBuc1WfpksxVt+X9YjlHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C0DfeeAgClXhQVXan8ex2CNP+07BqBdD3y7sSDE3t13197NR5hm+J1BwfXxtiuRPc
	 SY9r8kjVgrkwZeX07hIphcxGTH+QQTc5wGqp7uupnfPbpfEKZeBYwupYsevYrBtnqK
	 9HjOMmPhZuTrmUb5SYNSSGs42g8UfN5k3o0moxcj25VQ/VmRCkpWB/ULKAPuXFQot6
	 zW0uKzOSiENzoXzWpie1IkCKeKmCUpUFC7K4jMD3dr+UaiOFFHJIlP4rcRfWldyJF5
	 6p1oDBoB6CZhTXU6InfXBpswJmGV/IzU4HyIRWRGg+eAAtrx2veaOsY6eHpnzTUbUn
	 vRD3lyG9rDFzA==
Message-ID: <sashiko-outbox-258057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration
 with removal
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Amit Kumar Mahapatra" <amit.kumar-mahapatra@amd.com>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Yuqiang
 Sun" <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
 <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 05:05:24 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBCTEtQRyByZXR1
cm5zIC1FTk9ERVYgYWZ0ZXIgYWRkX210ZF9kZXZpY2UoKSBwdWJsaXNoZXMKICAvZGV2L210ZFgK
LS0KCmNvbW1pdCAxODc4ZmRiNTY5MzdlZWZkMDU3MGIxZWM4ZDgyZGY1OGIwMTIzNjZiCkF1dGhv
cjogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+CgptdGQ6IHNlcmlh
bGl6ZSBkeW5hbWljIHBhcnRpdGlvbiByZWdpc3RyYXRpb24gd2l0aCByZW1vdmFsCgpUaGlzIGNv
bW1pdCBhZGRzIGEgcGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCBmbGFnIHRvIHN0cnVjdCBtdGRf
bWFzdGVyLApwcm90ZWN0ZWQgYnkgY2hyZGV2X2xvY2ssIHNvIEJMS1BHIGlvY3RscyBhcmUgb25s
eSBhY2NlcHRlZCBiZXR3ZWVuIHRoZSBlbmQKb2YgbXRkX2RldmljZV9wYXJzZV9yZWdpc3Rlcigp
IGFuZCB0aGUgc3RhcnQgb2YgbXRkX2RldmljZV91bnJlZ2lzdGVyKCkuCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL210ZC9tdGRjb3JlLmMgYi9kcml2ZXJzL210ZC9tdGRjb3JlLmMKPiBpbmRleCBi
MTcwYzMxNDRjYThmLi4zMDMzZTE5YWUzNWE4IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL210
ZGNvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL210ZGNvcmUuYwo+IEBAIC0xMTgwLDYgKzExODAs
MTAgQEAgaW50IG10ZF9kZXZpY2VfcGFyc2VfcmVnaXN0ZXIoc3RydWN0IG10ZF9pbmZvICptdGQs
IGNvbnN0IGNoYXIgKiBjb25zdCAqdHlwZXMsCj4gIAkJcmVnaXN0ZXJfcmVib290X25vdGlmaWVy
KCZtdGQtPnJlYm9vdF9ub3RpZmllcik7Cj4gIAl9Cj4gIAo+ICsJbXV0ZXhfbG9jaygmbXRkLT5t
YXN0ZXIuY2hyZGV2X2xvY2spOwo+ICsJbXRkLT5tYXN0ZXIucGFydGl0aW9uX3VwZGF0ZXNfYWxs
b3dlZCA9IHRydWU7Cj4gKwltdXRleF91bmxvY2soJm10ZC0+bWFzdGVyLmNocmRldl9sb2NrKTsK
PiArCj4gIG91dDoKPiAgCWlmIChyZXQpIHsKPiAgCQludm1lbV91bnJlZ2lzdGVyKG10ZC0+b3Rw
X3VzZXJfbnZtZW0pOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBzZXR0aW5nIHBhcnRpdGlvbl91
cGRhdGVzX2FsbG93ZWQgYXQgdGhlIGVuZCBvZgptdGRfZGV2aWNlX3BhcnNlX3JlZ2lzdGVyKCkg
Y2F1c2UgZWFybHkgQkxLUEcgaW9jdGxzIHRvIGZhaWwgd2l0aCAtRU5PREVWCmFmdGVyIC9kZXYv
bXRkWCBpcyBhbHJlYWR5IHB1Ymxpc2hlZD8KCmFkZF9tdGRfZGV2aWNlKCkgY2FsbHMgZGV2aWNl
X3JlZ2lzdGVyKCZtdGQtPmRldiksIGNyZWF0aW5nIC9kZXYvbXRkWCBhbmQKZW1pdHRpbmcgS09C
Sl9BREQgYmVmb3JlIG10ZF9kZXZpY2VfcGFyc2VfcmVnaXN0ZXIoKSBmaW5pc2hlcy4gIFdpdGgK
Q09ORklHX01URF9QQVJUSVRJT05FRF9NQVNURVIsIHRoaXMgd2luZG93IHNwYW5zIHBhcnNlX210
ZF9wYXJ0aXRpb25zKCkKKGZsYXNoIEkvTyBhbmQgbW9kdWxlIGxvYWRpbmcpLCBhbmQgZXZlbiB3
aXRob3V0IGl0IHRoZSBtYXN0ZXIgaXMgcHVibGlzaGVkCmJlZm9yZSBtdGRfdmlydF9jb25jYXRf
Y3JlYXRlX2pvaW4oKSBhbmQgcmVnaXN0ZXJfcmVib290X25vdGlmaWVyKCkuCgpDUFUwICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBDUFUxICh1ZGV2IC8gbXRkcGFydCkKbXRkX2Rldmlj
ZV9wYXJzZV9yZWdpc3RlcigpCiAgYWRkX210ZF9kZXZpY2UobXRkKQogICAgZGV2aWNlX3JlZ2lz
dGVyKCZtdGQtPmRldikKICBwYXJzZV9tdGRfcGFydGl0aW9ucyguLi4pCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIG9wZW4oIi9kZXYvbXRkWCIpCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGlvY3RsKGZkLCBCTEtQRywgLi4uKQogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIG10ZGNoYXJfYmxrcGdfaW9jdGwoKQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FTk9ERVYgIDwtLSBzcHVyaW91cyBm
YWlsdXJlCiAgcGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCA9IHRydWUKClRvb2xzIHN1Y2ggYXMg
bXRkcGFydCBpbnZva2VkIGZyb20gdWRldiBydWxlcyBkbyBub3QgcmV0cnkgLUVOT0RFViwgc28K
ZHluYW1pYyBwYXJ0aXRpb24gc2V0dXAgb24gYm9vdCBvciBob3RwbHVnIGNhbiBmYWlsIGV2ZW4g
dGhvdWdoIGRldmljZQpyZWdpc3RyYXRpb24gc3VjY2VlZHMuICBIb2xkaW5nIGNocmRldl9sb2Nr
IGFjcm9zcyByZWdpc3RyYXRpb24gdW50aWwKcGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCBpcyBz
ZXQgd291bGQgbGV0IGVhcmx5IEJMS1BHIGNhbGxlcnMgd2FpdCBmb3IKcmVnaXN0cmF0aW9uIHRv
IGNvbXBsZXRlIGluc3RlYWQgb2YgZmFpbGluZy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDgtc3VibWl0LW10ZC1wYXJ0aXRp
b24tcHVibGljYXRpb24tdjEtdjQtMC03NWM3MTFjMGE3NDZAZ21haWwuY29tP3BhcnQ9MQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
