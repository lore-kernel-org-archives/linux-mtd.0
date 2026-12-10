Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E82606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 00:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ap513bAG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/XHuuKd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JYq3bAVIaTm267zSSZxWtuxst6DUYxhXMLXpsaugJ00=; b=Ap513bAGMgFYQhbRJp21/Tmy6p
	6jNFnsIrMBZaFkXaS8YZKw0rj6ae4csQFkqOJtuG/o1KPxJyXcuq6WK8xJ2nNSLaBTdEAvGqOa4xj
	a4gRgvsydUElxjRrHUhuH5KWeYGune/R2jWxYLhpt7sPpCz9OKnWFW9IP+K8zQM2pqPyNs0imwD5u
	MMVee1qJ15ALHc3QTzFCi6TraD04Uc8oCRLt3NHgstksFKLb0yBJUCzPJMVkKK2bdCBANIRHO6XHg
	x/c8YM0KihcgqlFQ0jJl40uVK9zr356ufytfJKIHKbTjmHQqDRyO1zk5cBMVJKQN/bued5G5R0WsR
	AvogZdyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSHs-0000000DZkv-0wtL;
	Thu, 10 Dec 2026 00:45:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSHr-0000000DZkn-1viF
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 00:45:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9A9B43338;
	Thu, 10 Dec 2026 00:45:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D431F0092B;
	Thu, 10 Dec 2026 00:45:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863530;
	bh=LN9wAvekPYR6fGG5VTODAqW64FKG9Dp4tL+Sny188Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E/XHuuKd4Ufugcj0XDP5FWDIOcRVGiBzDg9Q8K4QYjIiQu+nZ70aaJ3Qqeb6VThFZ
	 H1VY/GPv+SbBPpKj/8vpdHoDW3Yg4lo+PPwpOlxq9MRGAV/ESCSEpu9Oftp6Dbt7kX
	 wuraDDHDjC13ERnHvfZ5X2UurrFuNfn9u/QKt255KZy0R5hNSI9HcULk9eLux3lSEK
	 kmCkFUUk+80wcekfBMsp7rLw8IwsXMx2AV1gljh7QjWZIHHT/ems/IkqGYXiaDrn9a
	 PSjmRxHgtE62pQ+2NIqMDvLDl5AeghvXW29B901OkdoLDYB8dZkrRY6ZzeoJwxJtBo
	 +kkb35cECUVVg==
Message-ID: <sashiko-outbox-259946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/5] mtd: concat: pass each member only the spare
 bytes of its own pages
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>,
 =?utf-8?b?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>, "David Woodhouse" <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
 <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:45:29 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBjb25jYXRfbGlt
aXRfb3BzKCkgYW5kIGNvbmNhdF97cmVhZCx3cml0ZX1fb29iKCkgaWdub3JlCiAgZGV2b3BzLm9v
Ym9mZnMKLS0KCmNvbW1pdCAwNTA5ZjlhMTU0MDZhZTdkNmQzOGNhZGU0NzQwZGE1NmMwMmIzN2I0
CkF1dGhvcjogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+CgptdGQ6
IGNvbmNhdDogcGFzcyBlYWNoIG1lbWJlciBvbmx5IHRoZSBzcGFyZSBieXRlcyBvZiBpdHMgb3du
IHBhZ2VzCgpUaGlzIGNvbW1pdCBhZGRzIGNvbmNhdF9saW1pdF9vcHMoKSB0byBjbGFtcCBlYWNo
IHN1YmRldmljZSdzIE9PQiB0cmFuc2ZlcgpsZW5ndGggdG8gaXRzIHJlbWFpbmluZyBzcGFyZSBh
cmVhIGluIGNvbmNhdF9yZWFkX29vYigpIGFuZApjb25jYXRfd3JpdGVfb29iKCksIGFuZCBmaXhl
cyBjb25jYXRfcmVhZF9vb2IoKSB0byBhZHZhbmNlIGRldm9wcy5vb2JidWYgYnkKZGV2b3BzLm9v
YnJldGxlbi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZGNvbmNhdC5jIGIvZHJpdmVy
cy9tdGQvbXRkY29uY2F0LmMKPiBpbmRleCAzNTRjYzcxY2Q3MjJkLi5kNDA5YjM1ODBhNDgxIDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL210ZGNvbmNhdC5jCj4gKysrIGIvZHJpdmVycy9tdGQv
bXRkY29uY2F0LmMKPiBAQCAtMjQ0LDYgKzI0NCwzMSBAQCBjb25jYXRfd3JpdGV2KHN0cnVjdCBt
dGRfaW5mbyAqbXRkLCBjb25zdCBzdHJ1Y3Qga3ZlYyAqdmVjcywKPiAgCXJldHVybiBlcnI7Cj4g
IH0KPiAgCj4gKy8qCj4gKyAqIExpbWl0IEBkZXZvcHMgdG8gdGhlIHBhcnQgb2YgdGhlIHJlcXVl
c3QgdGhhdCBAc3ViZGV2IGhvbGRzIGZyb20gQGZyb20uCj4gKyAqIFNwYXJlIGJ5dGVzIGNvbnRp
bnVlIG9uIHRoZSBuZXh0IG1lbWJlciBvbmx5IHdpdGggdGhlIGRhdGEsIG9yIHdoZW4KPiArICog
dGhlcmUgaXMgbm8gZGF0YS4KPiArICovCj4gK3N0YXRpYyB2b2lkIGNvbmNhdF9saW1pdF9vcHMo
c3RydWN0IG10ZF9pbmZvICpzdWJkZXYsIGxvZmZfdCBmcm9tLAo+ICsJCQkgICAgIHN0cnVjdCBt
dGRfb29iX29wcyAqZGV2b3BzKQo+ICt7Cj4gKwl1MzIgcGFnZXM7Cj4gKwl1NjQgYXZhaWw7Cj4g
Kwo+ICsJLyogVGhlIGRhdGEgZW5kcyBoZXJlOiB0aGUgbWVtYmVyIGhhbmRsZXMgYWxsIHJlbWFp
bmluZyBzcGFyZSBieXRlcyAqLwo+ICsJaWYgKGRldm9wcy0+ZGF0YnVmICYmIGZyb20gKyBkZXZv
cHMtPmxlbiA8PSBzdWJkZXYtPnNpemUpCj4gKwkJcmV0dXJuOwo+ICsKPiArCWRldm9wcy0+bGVu
ID0gbWluX3QodTY0LCBkZXZvcHMtPmxlbiwgc3ViZGV2LT5zaXplIC0gZnJvbSk7Cj4gKwo+ICsJ
cGFnZXMgPSBtdGRfZGl2X2J5X3dzKHN1YmRldi0+c2l6ZSwgc3ViZGV2KSAtCj4gKwkJbXRkX2Rp
dl9ieV93cyhmcm9tLCBzdWJkZXYpOwo+ICsJYXZhaWwgPSBtdWxfdTMyX3UzMihwYWdlcywgbXRk
X29vYmF2YWlsKHN1YmRldiwgZGV2b3BzKSk7Cj4gKwkvKiBBIG1lbWJlciB3aXRoIG5vIHNwYXJl
IGFyZWEgbGVmdCByZWplY3RzIHRoZSByZXF1ZXN0IGl0c2VsZiAqLwo+ICsJaWYgKGF2YWlsKQo+
ICsJCWRldm9wcy0+b29ibGVuID0gbWluX3QodTY0LCBkZXZvcHMtPm9vYmxlbiwgYXZhaWwpOwo+
ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIGNvbmNhdF9saW1pdF9vcHMoKSBzdWJ0cmFj
dCBkZXZvcHMtPm9vYm9mZnMgZnJvbSBhdmFpbCB3aGVuIGNsYW1waW5nCmRldm9wcy0+b29ibGVu
PwoKbXRkX2NoZWNrX29vYl9vcHMoKSBzdWJ0cmFjdHMgb3BzLT5vb2JvZmZzIHdoZW4gY29tcHV0
aW5nIG1heG9vYmxlbiwgc28gYQpjcm9zcy1tZW1iZXIgcmVxdWVzdCB3aXRoIGEgbm9uLXplcm8g
b29ib2ZmcyBjYW4gYmUgY2xhbXBlZCB0byBhdmFpbCBhbmQKc3RpbGwgZmFpbCB3aXRoIC1FSU5W
QUwgb24gdGhlIHN0YXJ0aW5nIHN1YmRldmljZS4KCkFsc28sIHdoZW4gYWR2YW5jaW5nIHRvIHRo
ZSBuZXh0IG1lbWJlciwgY29uY2F0X3JlYWRfb29iKCkgYW5kCmNvbmNhdF93cml0ZV9vb2IoKSBy
ZXNldCBmcm9tL3RvIHRvIDAgd2l0aG91dCBjbGVhcmluZyBkZXZvcHMub29ib2Zmcy4KQmVjYXVz
ZSBvb2JvZmZzIG9ubHkgYXBwbGllcyB0byB0aGUgaW5pdGlhbCBwYWdlIG9mIGEgbXVsdGktcGFn
ZSBPT0IgdHJhbnNmZXIKKGFzIGluIG10ZF9pb19lbXVsYXRlZF9zbGMoKSksIHN1YnNlcXVlbnQg
bWVtYmVycyB3aWxsIHNraXAgdGhlIGZpcnN0IG9vYm9mZnMKYnl0ZXMgb2YgdGhlaXIgcGFnZSAw
IHNwYXJlIGFyZWEsIHNoaWZ0aW5nIHNwYXJlIHJlYWRzIGFuZCB3cml0ZXMgb3IgZmFpbGluZwp3
aXRoIC1FSU5WQUwuCgpDbGFtcGluZyBkZXZvcHMtPm9vYmxlbiB0byBhdmFpbCAtIGRldm9wcy0+
b29ib2ZmcyB3aGVuCmF2YWlsID4gZGV2b3BzLT5vb2JvZmZzIGFuZCByZXNldHRpbmcgZGV2b3Bz
Lm9vYm9mZnMgPSAwIGFsb25nc2lkZQpmcm9tID0gMCAvIHRvID0gMCB3b3VsZCBoYW5kbGUgbm9u
LXplcm8gb29ib2ZmcyBhY3Jvc3MgbWVtYmVycy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDktc3VibWl0LW10ZGNoYXItcGFn
ZS1jaHVua2luZy12MS12Ny0wLThlYTc2OTY3MDVjY0BnbWFpbC5jb20/cGFydD0xCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVRE
IGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtbXRkLwo=
