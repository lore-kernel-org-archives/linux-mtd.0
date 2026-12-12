Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2107606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 13:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i7t5WoUg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuCzkVNC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7P23BlWxZXJHJKCEawpzcPrd7+dhO6PDJsY3SPRqhcs=; b=i7t5WoUg6NdC5N3DmcutiJJVn3
	RgLMaA5mSZ50O2hXLnrAWw/RMtLXmMbLZnxaB4iyO9dQdnMA0Z9B+jbpQYHHWw7/MIPQue7zxfroQ
	u00rHLtFwfx8Df2KAhYG9IrfikxZKZiaNzgal/bMS8e1chq47qGtmdVMGEYPsaSkZiU7ss+rWji+/
	X0N2sxkWJmsIm8hMGC2xKhX8WCh+qMp4wyo1f3B9ltWZZIMxAIoaVg9djpnsAKNKAnY4p1wQYdWkB
	Q2EBKODFSvsaLlcqLwzNcgiwxUjUxGg2aOrkwpC6uMkXNLw4ZJsbpdkzm2TyI/MuhUnkXw87SQnhf
	k4G1VS8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNIE-000000037fW-2TLW;
	Sat, 12 Dec 2026 13:37:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNID-000000037fL-3upR
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 13:37:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F650437E3;
	Sat, 12 Dec 2026 13:37:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FFE1F01562;
	Sat, 12 Dec 2026 13:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082661;
	bh=WMlZzj9JvnZnt0xy8hp/vYSSNyPX4R2QtWs+Dn6TlTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CuCzkVNClgNWPnEcYHedCxfQNZ3y4Uvbqq1OBH8cDn420e5pZjgy3519iOlXzpGxc
	 DvZ0iIGJvz4wUWOyibanLZHXddb7scStDxzK7Y9KCiSzmAR060HyT++CaUQ49zDLQM
	 vaSzGz06UjXgJ5lYOjAJuMIja9jyvjNWBDnM7hSmmsaVB2OYTbtdNIM5giNfjC2P9l
	 WKXMLC4jdEeHA+yLVL/QPCF1g7AtWbB/xgRLCaZQq3G62NbLuyLpKl+Hcjqplv9eNH
	 oc004c+tbbbomjJS97UrKkQVkarYgqZRUgW9f75w7N3U/UPxXGuvS18hYosAbpFck/
	 YVx+bU2Bg5lTQ==
Message-ID: <sashiko-outbox-265597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: meson: free the IRQ before disabling the
 clocks
To: "Xinyu Wang" <xywang2018@pku.edu.cn>, "Liang Yang" <liang.yang@amlogic.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
Cc: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <2a853fc9.412dd.1a26a7041f6.Coremail.xywang2018@pku.edu.cn>
References: <2a853fc9.412dd.1a26a7041f6.Coremail.xywang2018@pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:37:40 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogcmF3bmFuZDog
bWVzb246IHVuY2hlY2tlZCBwbGF0Zm9ybV9nZXRfaXJxKCkgaW4KICBtZXNvbl9uZmNfcmVtb3Zl
KCkKLSBbTG93XSBtdGQ6IHJhd25hbmQ6IG1lc29uOiB3cm9uZyBGaXhlcyB0cmFpbGVyIGNpdGlu
ZyByZW5hbWUgY29tbWl0CiAgOWFiNTJkOTgwMGIwCi0tCgpjb21taXQgZDQ2NTU5MGM4MWQzOGQ3
MTcxYjZlZmVkMDFjODNiZjA4Y2UwZmM2YQpBdXRob3I6IFhpbnl1IFdhbmcgPHh5d2FuZzIwMThA
cGt1LmVkdS5jbj4KCj4gbXRkOiByYXduYW5kOiBtZXNvbjogZnJlZSB0aGUgSVJRIGJlZm9yZSBk
aXNhYmxpbmcgdGhlIGNsb2Nrcwo+Cj4gbWVzb25fbmZjX3JlbW92ZSgpIGNhbGxzIG1lc29uX25m
Y19kaXNhYmxlX2NsaygpIHdoaWxlIHRoZSBpbnRlcnJ1cHQgcmVxdWVzdGVkCj4gYnkgZGV2bV9y
ZXF1ZXN0X2lycSgpIGluIG1lc29uX25mY19wcm9iZSgpIGlzIHN0aWxsIGluc3RhbGxlZC4gIFRo
ZSBkZXZyZXMKPiBhY3Rpb24gcnVucyBvbmx5IGFmdGVyIHJlbW92ZSgpIHJldHVybnM7IGFuIGlu
dGVycnVwdCBpbiB0aGF0IHdpbmRvdyBlbnRlcnMKPiBtZXNvbl9uZmNfaXJxKCkgYW5kIHJlYWRz
IE5GQ19SRUdfQ0ZHIHdpdGggdGhlIGNsb2NrcyBnYXRlZC4KPgo+IE9uIGEgcmVhbCBTb0MgdGhl
IGdhdGVkIGJsb2NrIGFib3J0cyB0aGUgYWNjZXNzLiAgSW4gdGhlIHRlc3QgZW52aXJvbm1lbnQg
dGhlCj4gY2xvY2sgZ2F0ZSBpcyBtb2RlbGxlZCBieSBtYWtpbmcgdGhlIGRyaXZlcidzIGlvcmVt
YXAoKWVkIHJlZ2lzdGVyIHdpbmRvdwo+IG5vbi1wcmVzZW50IHdoaWxlIHRoZSBjbG9jayBpcyBk
aXNhYmxlZDsgdGhlIGFjY2VzcyB0aGVuIGZhdWx0cyBpbiB0aGUgZHJpdmVyOgo+Cj4gICBCVUc6
IHVuYWJsZSB0byBoYW5kbGUgcGFnZSBmYXVsdCBmb3IgYWRkcmVzczogZmZmZmM5MDAwMDFhNjAw
NAo+ICAgI1BGOiBzdXBlcnZpc29yIHJlYWQgYWNjZXNzIGluIGtlcm5lbCBtb2RlCj4gICAjUEY6
IGVycm9yX2NvZGUoMHgwMDAwKSAtIG5vdC1wcmVzZW50IHBhZ2UKPiAgIE9vcHM6IE9vcHM6IDAw
MDAgWyMxXSBTTVAgS0FTQU4gTk9QVEkKPiAgIFdvcmtxdWV1ZTogZXZlbnRzIGRvX25wIFtnYXRl
X3N0dWJdCj4gICBSSVA6IDAwMTA6bWVzb25fbmZjX2lycSsweDMyLzB4YzAgW21lc29uX25hbmRd
Cj4gICBDYWxsIFRyYWNlOgo+ICAgIDxJUlE+Cj4gICAgX19oYW5kbGVfaXJxX2V2ZW50X3BlcmNw
dSsweDEzMy8weDU3MAo+ICAgIGhhbmRsZV9pcnFfZXZlbnQrMHhhNC8weDFiMAo+ICAgIGhhbmRs
ZV9zaW1wbGVfaXJxKzB4MWM2LzB4MjQwCj4gICAgPyBfX3BmeF92aXJxX2ZuKzB4MTAvMHgxMCBb
Z2F0ZV9zdHViXQo+ICAgIGhhbmRsZV9pcnFfZGVzYysweDlkLzB4ZDAKPiAgICB2aXJxX2ZuKzB4
MWUvMHg1MCBbZ2F0ZV9zdHViXQo+Cj4gRnJlZSB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgY2xv
Y2sgaXMgZGlzYWJsZWQsIHNvIHRoZSBoYW5kbGVyIGNhbm5vdCBydW4gb25jZQo+IHRoZSByZWdp
c3RlciB3aW5kb3cgaXMgZ2F0ZWQuCj4KPiBGaXhlczogOWFiNTJkOTgwMGIwICgibXRkOiByYXdu
YW5kOiBtZXNvbjogRml4IHR5cG8gaW4gZnVuY3Rpb24gbmFtZSIpCj4gQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcKPiBSZXBvcnRlZC1ieTogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3Uu
ZWR1LmNuPgo+IFNpZ25lZC1vZmYtYnk6IFhpbnl1IFdhbmcgPHh5d2FuZzIwMThAcGt1LmVkdS5j
bj4KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIEZpeGVzIHRhZyBwb2ludCB0byA4ZmFlODU2
YzUzNTAgKCJtdGQ6IHJhd25hbmQ6IG1lc29uOiBhZGQKc3VwcG9ydCBmb3IgQW1sb2dpYyBOQU5E
IGZsYXNoIGNvbnRyb2xsZXIiKSBpbnN0ZWFkPwoKQ29tbWl0IDlhYjUyZDk4MDBiMCAoIm10ZDog
cmF3bmFuZDogbWVzb246IEZpeCB0eXBvIGluIGZ1bmN0aW9uIG5hbWUiKSBvbmx5CnJlbmFtZWQg
bWVzb25fbmZjX25hbmRfY2hpcF9jbGVhbnVwKCksIHdoZXJlYXMgdGhlIElSUSBhbmQgY2xvY2sg
dGVhcmRvd24Kb3JkZXJpbmcgZGF0ZXMgYmFjayB0byB0aGUgaW5pdGlhbCBkcml2ZXIgY29tbWl0
LiAgV2l0aCBDYzogc3RhYmxlLCBjaXRpbmcKdGhlIHJlbmFtZSBjb21taXQgY2F1c2VzIG9sZGVy
IGFmZmVjdGVkIHN0YWJsZSBrZXJuZWxzIHRvIG1pc3MgdGhpcyBmaXguCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9tZXNvbl9uYW5kLmMgYi9kcml2ZXJzL210ZC9uYW5kL3Jh
dy9tZXNvbl9uYW5kLmMKPiBpbmRleCBiMmE5ZDQwNDMwMTlkLi5mMTIwOTNiOWQyZGJlIDEwMDY0
NAo+IC0tLSBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L21lc29uX25hbmQuYwo+ICsrKyBiL2RyaXZl
cnMvbXRkL25hbmQvcmF3L21lc29uX25hbmQuYwo+IEBAIC0xNjE1LDYgKzE2MTUsNyBAQCBzdGF0
aWMgdm9pZCBtZXNvbl9uZmNfcmVtb3ZlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4g
IAo+ICAJbWVzb25fbmZjX25hbmRfY2hpcHNfY2xlYW51cChuZmMpOwo+ICAKPiArCWRldm1fZnJl
ZV9pcnEoJnBkZXYtPmRldiwgcGxhdGZvcm1fZ2V0X2lycShwZGV2LCAwKSwgbmZjKTsKPiAgCW1l
c29uX25mY19kaXNhYmxlX2NsayhuZmMpOwo+ICB9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KV2hhdCBo
YXBwZW5zIGlmIHBsYXRmb3JtX2dldF9pcnEoKSBmYWlscyBkdXJpbmcgcmVtb3ZhbD8KCnBsYXRm
b3JtX2dldF9pcnEoKSByZXR1cm5zIGEgc2lnbmVkIGludCBhbmQgY2FuIGZhaWwgb24gT0YtcHJv
YmVkIGRldmljZXMKZHVyaW5nIHRlYXJkb3duIChmb3IgZXhhbXBsZSwgaWYgdGhlIHBhcmVudCBJ
UlEgZG9tYWluIGlzIGFscmVhZHkgZ29uZSksIGluCmFkZGl0aW9uIHRvIGNhbGxpbmcgdGhlIHBy
b2JlLW9ubHkgaGVscGVyIGRldl9lcnJfcHJvYmUoKS4KClBhc3NpbmcgdGhhdCBuZWdhdGl2ZSB2
YWx1ZSBkaXJlY3RseSB0byBkZXZtX2ZyZWVfaXJxKCkgY29udmVydHMgaXQgdG8gYQpsYXJnZSB1
bnNpZ25lZCBpbnQuICBUaGF0IGZhaWxzIGRldm1faXJxX21hdGNoKCksIHRyaWdnZXJzCldBUk5f
T04oZGV2cmVzX3JlbGVhc2UoLi4uKSksIGFuZCBsZWF2ZXMgbWVzb25fbmZjX2lycSgpIGluc3Rh
bGxlZCBhY3Jvc3MKbWVzb25fbmZjX2Rpc2FibGVfY2xrKCkuCgpTdG9yaW5nIHRoZSBJUlEgYWxy
ZWFkeSByZXRyaWV2ZWQgaW4gbWVzb25fbmZjX3Byb2JlKCkgaW4gc3RydWN0IG1lc29uX25mYwph
dm9pZHMgY2FsbGluZyBwbGF0Zm9ybV9nZXRfaXJxKCkgaW4gbWVzb25fbmZjX3JlbW92ZSgpLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
YTg1M2ZjOS40MTJkZC4xYTI2YTcwNDFmNi5Db3JlbWFpbC54eXdhbmcyMDE4QHBrdS5lZHUuY24/
cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
