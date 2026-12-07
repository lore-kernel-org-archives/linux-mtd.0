Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D79606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 02:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ikibv5/M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bx2X4Cl2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilaaVz69h2whJ1NQa+tzWHnoFyVdF8PevHbQY9UKwZM=; b=Ikibv5/M3sTKmxWog15iPUX/eU
	NEJ3ZnoJ4TtJdvWHnQ4S2l4bSodMZFyEYGvK48+n6sNzHF0NRzR/NXbA8Jz5QpT/9avUJvnk6r0Jz
	uv9NjixSWQ/MHiGfu7z/rXpfeEfxBfk7Rw93wNqAf9fJwyyRPUaR5n9X/bUaQt+TEurPvgcRm3puy
	MwtC2yLJ5AkCu1X47OpTk8UdZM2WmE5bbILjLiijFkokKQXFtkmFirFMhMYQJE3LFlWWVnnTRdFSu
	J/gftarNazh8VFuI9Qio+Jh25r27njQ4EuSetS4ILVHazpBn2ARaFphwefe/ROWfKOeUtrvqKAe/E
	wUcrBaBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOpl-00000004TPk-2iyI;
	Mon, 07 Dec 2026 02:52:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOpi-00000004TPY-2sav
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 02:52:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2439960236;
	Mon,  7 Dec 2026 02:52:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5EB1F00936;
	Mon,  7 Dec 2026 02:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611925;
	bh=SjP8Wc7Hu765XEpkj21qRLG0R7PbXbgRQV3WCzbUTlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bx2X4Cl24KBZ1dtiM0AZOJiamLWR1Npg2qSc8ZoKAkweYDybsP9M+FURd46kHOmx+
	 OYtA5kcnCvhPgc3Ti8L/2Ub+bO0i8tteTEUUnHGeMGPNR79l6VOse0EsAsI7gYtaKn
	 Xw72cXg6H06Xi+t3OU3aelDx7tn0hBlcN2wDZrIO/si8BxhTERZ8izaXxeA7BnMx08
	 PLSwjjSYd7fb6ZplAo4TJVN4p/Ddr6HHh/J++RoCpXojRaa2jS5MzcqbZqRoBG3sog
	 vLLkim011Wf1oQXEQknDkAo18oyUUeuZceL5IoY+QoRXQEyEAL65uEET98TG4Dr25y
	 4Jzpe2M6znGXg==
Message-ID: <sashiko-outbox-253141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] mtd: mtdchar: use mtd_alloc_buf() for the
 read/write bounce buffers
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261207023801.1784434-4-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
 <20261207023801.1784434-4-leeonion.muyu@gmail.com>
Date: Mon, 07 Dec 2026 02:52:05 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IG10ZGNoYXI6IHVu
Y2FwcGVkIGJvdW5jZS1idWZmZXIgYWxsb2NhdGlvbiB2aWEKICBtdGRfYWxsb2NfYnVmKCkKLSBb
TWVkaXVtXSBtdGQ6IG10ZGNoYXI6IG10ZF9hbGxvY19idWYoKSBkcm9wcyBjaHVuayBiYWNrb2Zm
IHdpdGgKICBfX0dGUF9OT1JFVFJZCi0tCgpjb21taXQgZDMyNTQ3OWI0ZWRjMGVlNTM1N2M3NGRl
OWVlNmM4ZTRiNjZkNDg3OApBdXRob3I6IFBpbmcgTGkgPGxlZW9uaW9uLm11eXVAZ21haWwuY29t
PgoKbXRkOiBtdGRjaGFyOiB1c2UgbXRkX2FsbG9jX2J1ZigpIGZvciB0aGUgcmVhZC93cml0ZSBi
b3VuY2UgYnVmZmVycwoKVGhpcyBjb21taXQgc3dpdGNoZXMgbXRkY2hhcl9yZWFkKCkgYW5kIG10
ZGNoYXJfd3JpdGUoKSBmcm9tCm10ZF9rbWFsbG9jX3VwX3RvKCkva2ZyZWUoKSB0byBtdGRfYWxs
b2NfYnVmKCkvbXRkX2ZyZWVfYnVmKCkgZm9yIHRoZWlyCmJvdW5jZSBidWZmZXJzLCBhbmQgdXBk
YXRlcyB0aGUgY29tbWVudCBhYm92ZSBtdGRjaGFyX3JlYWQoKS4KCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvbXRkL210ZGNoYXIuYyBiL2RyaXZlcnMvbXRkL210ZGNoYXIuYwo+IGluZGV4IDJiNmU3
MDg2NGJmYmIuLjA0NzU0MGUyNGIwMWMgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvbXRkY2hh
ci5jCj4gKysrIGIvZHJpdmVycy9tdGQvbXRkY2hhci5jCgpbIC4uLiBdCgo+IEBAIC0xNDksNyAr
MTQ5LDcgQEAgc3RhdGljIHNzaXplX3QgbXRkY2hhcl9yZWFkKHN0cnVjdCBmaWxlICpmaWxlLCBj
aGFyIF9fdXNlciAqYnVmLCBzaXplX3QgY291bnQsCj4gIAkJcmV0dXJuIDA7Cj4gIAo+ICAJc2l6
ZSA9IGNvdW50Owo+IC0Ja2J1ZiA9IG10ZF9rbWFsbG9jX3VwX3RvKG10ZCwgJnNpemUpOwo+ICsJ
a2J1ZiA9IG10ZF9hbGxvY19idWYobXRkLCAmc2l6ZSk7Cj4gIAlpZiAoIWtidWYpCj4gIAkJcmV0
dXJuIC1FTk9NRU07CgpbU2V2ZXJpdHk6IEhpZ2hdCkRvZXMgcGFzc2luZyB0aGUgdW5jYXBwZWQg
Y291bnQgdG8gbXRkX2FsbG9jX2J1ZigpIGluIG10ZGNoYXJfcmVhZCgpIGFuZAptdGRjaGFyX3dy
aXRlKCkgY2F1c2UgbGFyZ2UgdHJhbnNmZXJzIHRvIGZhaWwgb3IgcGluIHVuYm91bmRlZCB2bWFs
bG9jCm1lbW9yeT8KCm10ZF9rbWFsbG9jX3VwX3RvKCkgY2xhbXBlZCBzaXplIHRvIEtNQUxMT0Nf
TUFYX1NJWkUgYW5kIHJlbGllZCBvbiB0aGUKZXhpc3Rpbmcgd2hpbGUgKGNvdW50KSBsb29wIHRv
IHN0cmVhbSBsYXJnZXIgcmVxdWVzdHMuICBGb3IgZGV2aWNlcyB3aXRoCm10ZC0+YWxsb3dzX3Zt
YWxsb2NfYnVmcyBvbiBDT05GSUdfTU1VIHN5c3RlbXMsIG10ZF9hbGxvY19idWYoKSBkcm9wcyB0
aGF0CmNhcDoKCmRyaXZlcnMvbXRkL210ZGNvcmUuYzptdGRfYWxsb2NfYnVmKCkgewoJaWYgKCFJ
U19FTkFCTEVEKENPTkZJR19NTVUpIHx8ICFtdGQtPmFsbG93c192bWFsbG9jX2J1ZnMpCgkJcmV0
dXJuIG10ZF9rbWFsbG9jX3VwX3RvKG10ZCwgc2l6ZSk7CgoJcmV0dXJuIGt2bWFsbG9jKCpzaXpl
LCBHRlBfS0VSTkVMIHwgX19HRlBfTk9XQVJOIHwgX19HRlBfTk9SRVRSWSk7Cn0KCkJlY2F1c2Ug
Y291bnQgaXMgb25seSBib3VuZGVkIGJ5IG10ZC0+c2l6ZSAtICpwcG9zIGFuZCBNQVhfUldfQ09V
TlQsIGEKbGFyZ2UgcmVhZCgpIG9yIHdyaXRlKCkgdGhhdCBwcmV2aW91c2x5IHN0cmVhbWVkIGlu
IGNodW5rcyBub3cgZmFpbHMgd2l0aAotRU5PTUVNIG9uY2UgdGhlIHRyYW5zZmVyIGV4Y2VlZHMg
dG90YWxyYW1fcGFnZXMoKSBvciAzMi1iaXQgdm1hbGxvYyBzcGFjZS4KCkVhY2ggc3lzY2FsbCBj
YW4gYWxzbyBwaW4gbmVhcmx5IDIgR2lCIG9mIG5vbi1zd2FwcGFibGUsIG5vbi1tZW1jZy1hY2Nv
dW50ZWQKdm1hbGxvYyBtZW1vcnkgKG5vIF9fR0ZQX0FDQ09VTlQpIGFjcm9zcyBzbG93IE1URCBJ
L08gYW5kIHVzZXIgY29waWVzLCBldmVuCmluIE9UUCBtb2Rlcy4gIEZyZWVpbmcgbXVsdGktdGVu
cy1vZi1NaUIgcGVyLXN5c2NhbGwgYnVmZmVycyB2aWEga3ZmcmVlKCkKYWxzbyBxdWlja2x5IGV4
Y2VlZHMgbGF6eV9tYXhfcGFnZXMoKSBhbmQgdHJpZ2dlcnMgY3Jvc3MtQ1BVIFRMQiBmbHVzaGVz
LgoKU2libGluZyBwYXRocyBtdGRjaGFyX3JlYWRfaW9jdGwoKSBhbmQgbXRkY2hhcl93cml0ZV9p
b2N0bCgpIGNhcCB0aGVpcgprdm1hbGxvYygpIGJvdW5jZSBidWZmZXJzIHRvIG10ZC0+ZXJhc2Vz
aXplOyBlbmZvcmNpbmcgYW4gdXBwZXIgYm91bmQgaGVyZQpvciBpbiBtdGRfYWxsb2NfYnVmKCkg
d291bGQga2VlcCB0aGUgd2hpbGUgKGNvdW50KSBsb29wIGJvdW5kZWQuCgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KQ2FuIG10ZGNoYXJfcmVhZCgpIGFuZCBtdGRjaGFyX3dyaXRlKCkgbm93IGZhaWwgd2l0
aCAtRU5PTUVNIHVuZGVyIG1vZGVyYXRlCm1lbW9yeSBwcmVzc3VyZSBvbiBkZXZpY2VzIHdpdGgg
bXRkLT5hbGxvd3Nfdm1hbGxvY19idWZzPwoKUHJldmlvdXNseSwgbXRkX2ttYWxsb2NfdXBfdG8o
KSBoYWx2ZWQgdGhlIGJ1ZmZlciBzaXplIGRvd24gdG8KbWF4KG10ZC0+d3JpdGVzaXplLCBQQUdF
X1NJWkUpIGFuZCByZXRyaWVkIHdpdGggcGxhaW4gR0ZQX0tFUk5FTC4gIFdpdGgKbXRkX2FsbG9j
X2J1ZigpLCB2bWFsbG9jLWNhcGFibGUgZGV2aWNlcyBnZXQgYSBzaW5nbGUga3ZtYWxsb2MoKSBj
YWxsIHdpdGgKX19HRlBfTk9SRVRSWSBhbmQgbm8gc21hbGxlci1jaHVuayBmYWxsYmFjay4KCklu
IF9fdm1hbGxvY19hcmVhX25vZGUoKSAtPiBtZW1hbGxvY19hcHBseV9nZnBfc2NvcGUoKSwgX19H
RlBfTk9SRVRSWQplbmFibGVzIG1lbWFsbG9jX25vcmVjbGFpbV9zYXZlKCksIHNvIHZtYWxsb2Mg
cGFnZS10YWJsZSBhbGxvY2F0aW9ucyBydW4Kd2l0aG91dCByZWNsYWltIGFuZCBjYW4gZmFpbCB1
bmRlciBtb2RlcmF0ZSBtZW1vcnkgcHJlc3N1cmUuCgpGYWxsaW5nIGJhY2sgdG8gc21hbGxlciBj
aHVua3Mgb3IgbXRkX2ttYWxsb2NfdXBfdG8oKSB3aGVuIGt2bWFsbG9jKCkgZmFpbHMKd291bGQg
a2VlcCBsYXJnZSB0cmFuc2ZlcnMgaW4gdGhlIGNvbW1vbiBjYXNlIHdpdGhvdXQgcmVncmVzc2lu
ZyB1c2Vyc3BhY2UKcmVhZCgpL3dyaXRlKCkgcmVsaWFiaWxpdHkuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA3MDIzODAxLjE3
ODQ0MzQtMS1sZWVvbmlvbi5tdXl1QGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
