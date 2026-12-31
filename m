Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03079606A31F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 20:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VvNKuXRM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVcKBYBo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L8KJNbr+qlhXP/JHCEt6W0j2VeNk0K0nhaylEoBNkO8=; b=VvNKuXRMixL93Rv/puXczEKZV8
	7PV120/y12/mFtMLQ0z/ZZVaeAZ+a+PewXZVsHnD4e4jlYrLLq8SwDH0ozwGPjAmtO8JTjhpV2pYK
	8PTuXnrOWMxVg9miXixDySxTIae/LucqS7KQAFTosFeAs7ExzvPGHb21kzykQUFgC/CI3VE2yGoVE
	9F01Ng98HxD59bCK4JE/de0aVqC3NhsZfsb/FB2vGXZVXUIGoNI2ae5PBETuwkm4g3dNhxqf8yciz
	K32Qz7UcWs/u2clYhAh1AHLnp9mF3/vaHzA61kRh7Vpf3apvrsKD105XjXwB+0UWQu7LxCruMe2XD
	Buzf/CZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMwp-00000000WDC-0eZk;
	Thu, 31 Dec 2026 20:40:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMwn-00000000WD3-2QuZ
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 20:40:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFEA4402D0;
	Thu, 31 Dec 2026 20:40:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B8C1F000C4;
	Thu, 31 Dec 2026 20:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749628;
	bh=Zo2EVgvoNfw/uvz1DmLCAKGSgQlITsGE7wQnn3W9g0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JVcKBYBoKaeUS49IpTbjy0Bo2deLWu49U8CkD3tP071cdvwpNvGNojlea8ILiyXhM
	 XnZAHNh/X6FyFpquCB57j88fTq9BfOgju4U03VUTqrxrRNz7GYfYH/L6GiSI1t4ogN
	 RX4CwHN0yFEZqmZU3w2NHua1oAyAbTw7U4Js+jPXbAJsGakNDseN23SO3W71m0Lmjx
	 VHufoVkd8btTK7G03t2olLLUJIVyte8A28FgIUPqrc3oneCL1BJd1mq6ztDqKm+3uA
	 ic9ap5ed8ElXG2yWjPW+NWQ4J467mNIWTjztomlYFVOv83fMQMWcZpJ0+X6yxLIoPp
	 yEP1w4SLEPAWA==
Message-ID: <sashiko-outbox-294250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jffs2: cancel wbuf delayed work on unmount
To: "Yuansheng Yang" <0xbeac@gmail.com>, "David Woodhouse" <dwmw2@infradead.org>, "Richard
 Weinberger" <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261231203008.3227053-1-0xbeac@gmail.com>
References: <20261231203008.3227053-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:40:28 +0000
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGpmZnMyOiBidWlsZCBm
YWlsdXJlIGluIGpmZnMyX2tpbGxfc2IoKSB3aGVuCiAgSkZGUzJfRlNfV1JJVEVCVUZGRVI9bgot
IFtMb3ddIGpmZnMyOiBGaXhlcyB0YWcgY2l0ZXMgMWRhMTc3ZTRjM2Y0IGluc3RlYWQgb2YgOGJk
YzgxYzUwNjllCi0tCgpjb21taXQgMDM3M2Y1MGIxYzEzMmE0ZDgwMWZhZGVmZWJiZjY5YmEzNzE5
OGIyNQpBdXRob3I6IFl1YW5zaGVuZyBZYW5nIDwweGJlYWNAZ21haWwuY29tPgoKPiBqZmZzMjog
Y2FuY2VsIHdidWYgZGVsYXllZCB3b3JrIG9uIHVubW91bnQKPgo+IGpmZnMyX2tpbGxfc2IoKSBm
cmVlcyB0aGUgamZmczJfc2JfaW5mbyBhZnRlciBwdXRfc3VwZXIoKSwgYnV0IGEgcXVldWVkCj4g
d2J1Zl9kd29yayBpcyBvbmx5IGNhbmNlbGxlZCBieSBqZmZzMl9zeW5jX2ZzKCkuICBBIHJlYWQt
b25seSB1bm1vdW50Cj4gZG9lcyBub3QgY2FsbCBzeW5jX2ZzLCBzbyBhIHdyaXRlLWJ1ZmZlciBk
ZWxheWVkIHdvcmsgcXVldWVkIGp1c3QgYmVmb3JlCj4gdGhlIGZpbGVzeXN0ZW0gYmVjYW1lIHJl
YWQtb25seSByZW1haW5zIGFybWVkIGFmdGVyIHRoZSBzdXBlcmJsb2NrCj4gaW5mb3JtYXRpb24g
aXMgZnJlZWQuICBJdCBsYXRlciBydW5zIGRlbGF5ZWRfd2J1Zl9zeW5jKCkgb24gZnJlZWQKPiBt
ZW1vcnkuCj4KPiBDYW5jZWwgd2J1Zl9kd29yayBpbiBqZmZzMl9raWxsX3NiKCkgYmVmb3JlIGZy
ZWVpbmcgYywgYWZ0ZXIgc3RvcHBpbmcKPiB0aGUgR0MgdGhyZWFkLgo+Cj4gRml4ZXM6IDFkYTE3
N2U0YzNmNCAoIkxpbnV4LTIuNi4xMi1yYzIiKQo+IFNpZ25lZC1vZmYtYnk6IFl1YW5zaGVuZyBZ
YW5nIDwweGJlYWNAZ21haWwuY29tPgoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGUgRml4ZXMg
dGFnIHBvaW50IHRvIDhiZGM4MWM1MDY5ZSAoImpmZnMyOiBnZXQgcmlkIG9mCmpmZnMyX3N5bmNf
c3VwZXIiKSBpbnN0ZWFkPyAgVGhhdCBjb21taXQgaW50cm9kdWNlZCB3YnVmX2R3b3JrIHdpdGhv
dXQKY2FuY2VsbGluZyBpdCBvbiB1bm1vdW50LCB3aGVyZWFzIDFkYTE3N2U0YzNmNCAoIkxpbnV4
LTIuNi4xMi1yYzIiKQpwcmVkYXRlcyB3YnVmX2R3b3JrLgoKPiBkaWZmIC0tZ2l0IGEvZnMvamZm
czIvc3VwZXIuYyBiL2ZzL2pmZnMyL3N1cGVyLmMKPiBpbmRleCA4MTM5NmEwOTJiYTg4Li42M2Ew
MWExOTVjMWUzIDEwMDY0NAo+IC0tLSBhL2ZzL2pmZnMyL3N1cGVyLmMKPiArKysgYi9mcy9qZmZz
Mi9zdXBlci5jCj4gQEAgLTM0Nyw2ICszNDcsOCBAQCBzdGF0aWMgdm9pZCBqZmZzMl9raWxsX3Ni
KHN0cnVjdCBzdXBlcl9ibG9jayAqc2IpCj4gIAlzdHJ1Y3QgamZmczJfc2JfaW5mbyAqYyA9IEpG
RlMyX1NCX0lORk8oc2IpOwo+ICAJaWYgKGMgJiYgIXNiX3Jkb25seShzYikpCj4gIAkJamZmczJf
c3RvcF9nYXJiYWdlX2NvbGxlY3RfdGhyZWFkKGMpOwo+ICsJaWYgKGMgJiYgamZmczJfaXNfd3Jp
dGVidWZmZXJlZChjKSkKPiArCQljYW5jZWxfZGVsYXllZF93b3JrX3N5bmMoJmMtPndidWZfZHdv
cmspOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgdGhpcyBicmVhayB0aGUgYnVpbGQgd2hlbiBD
T05GSUdfSkZGUzJfRlNfV1JJVEVCVUZGRVIgaXMgZGlzYWJsZWQ/Cgp3YnVmX2R3b3JrIGlzIG9u
bHkgZGVmaW5lZCB1bmRlciAjaWZkZWYgQ09ORklHX0pGRlMyX0ZTX1dSSVRFQlVGRkVSLAp3aGls
ZSBqZmZzMl9pc193cml0ZWJ1ZmZlcmVkKGMpIGV4cGFuZHMgdG8gKDApLCBzbyB0aGUgY29tcGls
ZXIgc3RpbGwKcmVqZWN0cyAmYy0+d2J1Zl9kd29yay4gIEd1YXJkaW5nIHRoaXMgYmxvY2sgd2l0
aAojaWZkZWYgQ09ORklHX0pGRlMyX0ZTX1dSSVRFQlVGRkVSLCBhcyBqZmZzMl9zeW5jX2ZzKCkg
ZG9lcywgZml4ZXMgaXQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtv
LmRldi8jL3BhdGNoc2V0LzIwMjYxMjMxMjAzMDA4LjMyMjcwNTMtMS0weGJlYWNAZ21haWwuY29t
P3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
