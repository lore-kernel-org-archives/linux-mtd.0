Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C808606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 16:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UT9x4eRy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GCL51sX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bolrz5RaFwWrEcOaSDvkD/x0GI2QqFaN7Y9tAL9rxpk=; b=UT9x4eRyhb9bLX50v97Jes0MXt
	vAQcjxWODYwMfwA3V+HLs7K7qIhmFLAqYxP+5EN3Kj6i5ueg100FLXDr+SNoE8FIP7FSQuUMVILEl
	Pwcnv84PPeZoZuKN9ygm4GBQPWKyHn2cKwdnYwirFTQP5AetZMWkAIrcZky8ApzsBIhFLB5H3wThd
	kfRq7STKr83rcCQHftWN8qRl+MbuK/iss3V98JBEF/E4kLHMKJfsPBIVKcL/SK1oBqAjGwb1aqfbg
	wZFDruOClW7dMrDngXvCV4ynsWlHO1HVJxL83Q4yF/t9KE1IzEslPg0ca8h7Pb1dkKbq+JZHJFcKL
	peHZk9Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVaa-0000000BCDC-1zRp;
	Tue, 15 Dec 2026 16:41:23 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVaQ-0000000BCCA-2SEs
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 16:41:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6A04CC07284;
	Tue, 15 Dec 2026 16:41:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A3DC960080;
	Tue, 15 Dec 2026 16:41:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE334103C1470;
	Tue, 15 Dec 2026 17:40:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797352860; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wmWFUWhruXF/Bhq2pre41CK0wf8OLRdiCIjgUxdLM3E=;
	b=GCL51sX/UW31vgZcSbKEqWLJpU7dcPalvurEva/B4d53aOvekxzwO/IjFn/e3o7OYQpfzL
	0g+qC28AY0elueV14maoa7tGRUJ41y5IbpLPHnXjnzLWwUnxGeevWvApn3ZN1rHGzSWNwh
	nLWn3SWl2r6jtVlZxNEiwXb5Z0OWZpZIRVyVu9q+kKLJxGzyaa8InaMKjNmt2g0YRbtRQK
	skfU53Sfbl6jdfH+9pbPcvfaOn8UlgERNW4n05bNd+3al24l/Dv9LKIHKqJlFTP4kPXp4V
	MMQLKWWzbLLuQtndfMbXBb85ft1kjFzs/k+9CuHXe4g2Z2UrJAPi36Rfil6alA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Lee Jones" <lee@kernel.org>,  "Richard Weinberger" <richard@nod.at>,
  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Jacky Huang"
 <ychuang3@nuvoton.com>,  "Shan-Chun Hung" <schung@nuvoton.com>,  "Hui-Ping
 Chen" <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
In-Reply-To: <sashiko-outbox-261033@kernel.org> (sashiko-bot@kernel.org's
	message of "Thu, 10 Dec 2026 12:27:48 +0000")
References: <20261210120417.2190495-1-lee@kernel.org>
	<20261210120417.2190495-11-lee@kernel.org>
	<sashiko-outbox-261033@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 15 Dec 2026 17:40:55 +0100
Message-ID: <87pkv2fqeg.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_084111_188540_519B6432 
X-CRM114-Status: GOOD (  17.83  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTAvMTIvMjAyNiBhdCAxMjoyNzo0OCBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVtXSBtdGQ6
IHJhd25hbmQ6IG51dm90b246IEdGUF9LRVJORUwgdW5kZXIgY29udHJvbGxlciBsb2NrCj4gICBp
bnZlcnRzIGZzX3JlY2xhaW0KPiAtLQo+Cj4gY29tbWl0IGZmZTQ4Mzg4ZTkzYjVhNjExNTAyY2Ew
MGU0MzQ3NDFiNzNiYTBlMTIKPiBBdXRob3I6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+Cj4K
PiBtdGQ6IHJhd25hbmQ6IG51dm90b246IEdyb3cgY29udHJvbGxlciBzdWJwYWdlIGJ1ZmZlciBm
b3IgbGFyZ2VyIGNoaXBzCj4KPiBUaGlzIGNvbW1pdCByZXBsYWNlcyB0aGUgdW5jb25kaXRpb25h
bCBwZXItY2hpcCBkZXZtX2t6YWxsb2MoKSBvZgo+IG5hbmQtPmJ1ZmZlciBpbiBtYTM1X25hbmRf
aHdlY2NfaW5pdCgpIHdpdGggYSBzaXplLXRyYWNrZWQKPiBkZXZtX2tyZWFsbG9jKCkgdW5kZXIg
bmFuZC0+Y29udHJvbGxlci5sb2NrIHNvIHRoZSBzaGFyZWQgYnVmZmVyIG9ubHkKPiBncm93cyB3
aGVuIGEgbGFyZ2VyLXBhZ2UgY2hpcCBpcyBhdHRhY2hlZC4KPgo+PiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9tdGQvbmFuZC9yYXcvbnV2b3Rvbi1tYTM1ZDEtbmFuZC1jb250cm9sbGVyLmMgYi9kcml2
ZXJzL210ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1uYW5kLWNvbnRyb2xsZXIuYwo+PiBpbmRl
eCAxYTM2YjIyN2RkZWIyLi5iMTE4MzM2MzhlOWQxIDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJzL210
ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1uYW5kLWNvbnRyb2xsZXIuYwo+PiArKysgYi9kcml2
ZXJzL210ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1uYW5kLWNvbnRyb2xsZXIuYwo+Cj4gWyAu
Li4gXQo+Cj4+IEBAIC0yMzgsOSArMjM5LDE5IEBAIHN0YXRpYyBpbnQgbWEzNV9uYW5kX2h3ZWNj
X2luaXQoc3RydWN0IG5hbmRfY2hpcCAqY2hpcCwgc3RydWN0IG1hMzVfbmFuZF9pbmZvICpuCj4+
ICAJc3RydWN0IGRldmljZSAqZGV2ID0gbXRkLT5kZXYucGFyZW50Owo+PiAgCXUzMiByZWc7Cj4+
ICAKPj4gLQluYW5kLT5idWZmZXIgPSBkZXZtX2t6YWxsb2MoZGV2LCBtdGQtPndyaXRlc2l6ZSwg
R0ZQX0tFUk5FTCk7Cj4+IC0JaWYgKCFuYW5kLT5idWZmZXIpCj4+IC0JCXJldHVybiAtRU5PTUVN
Owo+PiArCW11dGV4X2xvY2soJm5hbmQtPmNvbnRyb2xsZXIubG9jayk7Cj4+ICsJaWYgKG10ZC0+
d3JpdGVzaXplID4gbmFuZC0+YnVmZmVyX3NpemUpIHsKPj4gKwkJdTggKmJ1ZjsKPj4gKwo+PiAr
CQlidWYgPSBkZXZtX2tyZWFsbG9jKGRldiwgbmFuZC0+YnVmZmVyLCBtdGQtPndyaXRlc2l6ZSwg
R0ZQX0tFUk5FTCk7Cj4+ICsJCWlmICghYnVmKSB7Cj4+ICsJCQltdXRleF91bmxvY2soJm5hbmQt
PmNvbnRyb2xsZXIubG9jayk7Cj4+ICsJCQlyZXR1cm4gLUVOT01FTTsKPj4gKwkJfQo+PiArCQlu
YW5kLT5idWZmZXIgPSBidWY7Cj4+ICsJCW5hbmQtPmJ1ZmZlcl9zaXplID0gbXRkLT53cml0ZXNp
emU7Cj4+ICsJfQo+PiArCW11dGV4X3VubG9jaygmbmFuZC0+Y29udHJvbGxlci5sb2NrKTsKPgo+
IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiBjYWxsaW5nIGRldm1fa3JlYWxsb2MoKSB3aXRoIEdG
UF9LRVJORUwgd2hpbGUgaG9sZGluZwo+IG5hbmQtPmNvbnRyb2xsZXIubG9jayBpbnZlcnQgbG9j
a2luZyBvcmRlciB3aXRoIGZzX3JlY2xhaW0/Cj4KPiBXaGVuIHN3YXAgaXMgZW5hYmxlZCBvbiBh
biBtdGRzd2FwIGRldmljZSBiYWNrZWQgYnkgdGhpcyBjb250cm9sbGVyLAo+IHJlY2xhaW0gc3lu
Y2hyb25vdXNseSB3cml0ZXMgb3V0IHBhZ2VzIHRocm91Z2ggbXRkX3F1ZXVlX3JxKCksIHdoaWNo
Cj4gdGFrZXMgY2hpcC0+Y29udHJvbGxlci0+bG9jayBpbiBuYW5kX2dldF9kZXZpY2UoKToKPgo+
IENQVTAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIENQVTEKPiAtLS0tICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAtLS0tCj4gbG9jaygmbmFuZC0+Y29udHJvbGxlci5sb2Nr
KQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGxvY2soZnNfcmVjbGFpbSkK
PiBsb2NrKGZzX3JlY2xhaW0pCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
bG9jaygmbmFuZC0+Y29udHJvbGxlci5sb2NrKQo+Cj4gICoqKiBERUFETE9DSyAqKioKPgo+IENQ
VTA6IG1hMzVfbmFuZF9od2VjY19pbml0KCkgLT4gZGV2bV9rcmVhbGxvYyguLi4sIEdGUF9LRVJO
RUwpCj4gQ1BVMTogcGFnZW91dCgpIC0+IHN3YXBfd3JpdGVvdXQoKSAtPiAuLi4gLT4gbXRkX3F1
ZXVlX3JxKCkgLT4KPiAgICAgICBtdGRzd2FwX3dyaXRlX2Jsb2NrKCkgLT4gbXRkX3dyaXRlKCkg
LT4gbmFuZF9nZXRfZGV2aWNlKCkKPgo+IFRoaXMgdHJpZ2dlcnMgYSBsb2NrZGVwIGNpcmN1bGFy
IGRlcGVuZGVuY3kgd2FybmluZywgYW5kIGNhbiBkZWFkbG9jayBpZgo+IHJlY2xhaW0gd3JpdGVz
IHRvIGFuIGFscmVhZHktcmVnaXN0ZXJlZCBzaWJsaW5nIGNoaXAgd2hpbGUgYW5vdGhlciBjaGlw
Cj4gaXMgYmVpbmcgcHJvYmVkIHVuZGVyIG1lbW9yeSBwcmVzc3VyZS4KPgo+IFVzaW5nIEdGUF9O
T0lPIGZvciBkZXZtX2tyZWFsbG9jKCkgYXZvaWRzIGVudGVyaW5nIHJlY2xhaW0gSS9PIHVuZGVy
Cj4gbmFuZC0+Y29udHJvbGxlci5sb2NrLgoKVGhpcyBkZWFkbG9jayBjYW4gb25seSBoYXBwZW4g
ZHVyaW5nIHByb2JlLCBhZnRlciBmaXJzdCBjaGlwIGhhcwpyZWdpc3RlcmVkIGFuZCBiZWZvcmUg
c2Vjb25kIGNoaXAgaXMgcmVnaXN0ZXJlZCAodGlnaHQgd2luZG93KSBpbiBjYXNlcwp3aGVyZSB0
aGF0IHNlY29uZCBjaGlwIHdvdWxkIGJlIGJpZ2dlciwgd2l0aCBhbiBtdGRzd2FwIGNvbmZpZ3Vy
YXRpb24KYWxyZWFkeSBzZXQgaW4gdGhpcyBzaG9ydCB0aW1lIGZyYW1lLCB1bmRlciBoZWF2eSBt
ZW1vcnkgcHJlc3N1cmUuCgpTYWlkIG90aGVyd2lzZTogbm90IHByYWN0aWNhbGx5IHJlYWNoYWJs
ZS4KCk9uZSBtYXkgd2FudCB0byBjbGVhciB0aGF0IGxvY2tkZXAgd2FybmluZyB0aG91Z2gsIGJ1
dCBJJ2xsIHRha2UgdGhlCnBhdGNoIG5ldmVydGhlbGVzcy4KClRoYW5rcywKTWlxdcOobAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
