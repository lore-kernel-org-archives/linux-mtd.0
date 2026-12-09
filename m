Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CD5606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oeR4VoZf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X+dcbK6j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Werj24EJMQlNhDEDyv9DRvux8ctHOZDmJ4SuTYFfb6Q=; b=oeR4VoZfFerPFzzHaZ7eDjay8B
	BDS43PcoQ9PYiKjAY+THBQPZlQ1a4mlmquG81adKpKWpHi7kp/StEUr1htEvOiWeTVKQ1xp9bjsFI
	jFA0U64wo1Z4tMSGBb4G+/e8LzOmmr9PGNA8womIsLMPtR7jqUivuoxEOeSzJH+gFneYi1ZWmHTYg
	DjAdvufeO6X6WgNh7oWJ9Iz2GRM0FlbghqEl+p5oV0H4GYgMCTetINGdEACM/LnVcUkDjMFzsU2QC
	L5jf1ZwUb86Rn3dFAzNviAmdcewacZ4w2TlWDj7v1+PA2Fpl38U3mOiwBOt4xWSep5mS/AxhbGEI+
	Di7iKfyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbESp-0000000BTiz-1nyP;
	Wed, 09 Dec 2026 09:59:55 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbESl-0000000BThX-3zfp
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:59:54 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 51E47C08CA3;
	Wed,  9 Dec 2026 10:00:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4409B601DE;
	Wed,  9 Dec 2026 09:59:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 715BC11ED075F;
	Wed, 09 Dec 2026 10:59:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796810388; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2obxpFxq803hhktFTehdO6oHTj+qYsQVWwOQc6qOt5Q=;
	b=X+dcbK6jNdZVXOym1gOPCO0mrn2sOHxbLMOr2yBVvYljI8ajxiXKOt6bZ8Xtlk6E4kBbff
	IJgriw418zVg09WK41KpUO9KrDB728+NUGtGrjAjnzMU5YMxfBtvrrvnsSMwlua0jOOXBy
	gG0dRTIJKrWvgEsA+oXhHNxA0OG/KnI0MMFANwJi9dc5f9fbnOrVOt282Z0ji9Cp3kboMH
	VywcfyVMzTYG9DHMIcon9o+HHRHqQrRkU+uuYD0+ndltD8LeExtfsm201c18UK9fdPmZhT
	Wxp1EH0GTdyCw5w0q7hVkT59Zw2uD++IzVFQbdjhvYCQonZmUPZOYVyF7TcCxg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: sashiko-reviews@lists.linux.dev,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Amit Kumar Mahapatra
 <amit.kumar-mahapatra@amd.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  Yuqiang Sun <izaiahsun@gmail.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration
 with removal
In-Reply-To: <CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
	(James Hilliard's message of "Tue, 8 Dec 2026 22:37:12 -0700")
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
	<20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
	<sashiko-outbox-258057@kernel.org>
	<CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 10:59:45 +0100
Message-ID: <87pkva4vvy.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_015953_339725_B0674B21 
X-CRM114-Status: GOOD (  22.45  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDgvMTIvMjAyNiBhdCAyMjozNzoxMiAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gT24gVHVlLCBEZWMgOCwgMjAyNiBhdCAxMDowNeKA
r1BNIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPiB3cm90ZToKPj4KPj4gVGhhbmsgeW91IGZvciB5
b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwKPj4g
aXNzdWUgdG8gY29uc2lkZXI6Cj4+IC0gW01lZGl1bV0gbXRkOiBCTEtQRyByZXR1cm5zIC1FTk9E
RVYgYWZ0ZXIgYWRkX210ZF9kZXZpY2UoKSBwdWJsaXNoZXMKPj4gICAvZGV2L210ZFgKPj4gLS0K
Pj4KPj4gY29tbWl0IDE4NzhmZGI1NjkzN2VlZmQwNTcwYjFlYzhkODJkZjU4YjAxMjM2NmIKPj4g
QXV0aG9yOiBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KPj4KPj4g
bXRkOiBzZXJpYWxpemUgZHluYW1pYyBwYXJ0aXRpb24gcmVnaXN0cmF0aW9uIHdpdGggcmVtb3Zh
bAo+Pgo+PiBUaGlzIGNvbW1pdCBhZGRzIGEgcGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCBmbGFn
IHRvIHN0cnVjdCBtdGRfbWFzdGVyLAo+PiBwcm90ZWN0ZWQgYnkgY2hyZGV2X2xvY2ssIHNvIEJM
S1BHIGlvY3RscyBhcmUgb25seSBhY2NlcHRlZCBiZXR3ZWVuIHRoZSBlbmQKPj4gb2YgbXRkX2Rl
dmljZV9wYXJzZV9yZWdpc3RlcigpIGFuZCB0aGUgc3RhcnQgb2YgbXRkX2RldmljZV91bnJlZ2lz
dGVyKCkuCj4+Cj4+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZGNvcmUuYyBiL2RyaXZl
cnMvbXRkL210ZGNvcmUuYwo+PiA+IGluZGV4IGIxNzBjMzE0NGNhOGYuLjMwMzNlMTlhZTM1YTgg
MTAwNjQ0Cj4+ID4gLS0tIGEvZHJpdmVycy9tdGQvbXRkY29yZS5jCj4+ID4gKysrIGIvZHJpdmVy
cy9tdGQvbXRkY29yZS5jCj4+ID4gQEAgLTExODAsNiArMTE4MCwxMCBAQCBpbnQgbXRkX2Rldmlj
ZV9wYXJzZV9yZWdpc3RlcihzdHJ1Y3QgbXRkX2luZm8gKm10ZCwgY29uc3QgY2hhciAqIGNvbnN0
ICp0eXBlcywKPj4gPiAgICAgICAgICAgICAgIHJlZ2lzdGVyX3JlYm9vdF9ub3RpZmllcigmbXRk
LT5yZWJvb3Rfbm90aWZpZXIpOwo+PiA+ICAgICAgIH0KPj4gPgo+PiA+ICsgICAgIG11dGV4X2xv
Y2soJm10ZC0+bWFzdGVyLmNocmRldl9sb2NrKTsKPj4gPiArICAgICBtdGQtPm1hc3Rlci5wYXJ0
aXRpb25fdXBkYXRlc19hbGxvd2VkID0gdHJ1ZTsKPj4gPiArICAgICBtdXRleF91bmxvY2soJm10
ZC0+bWFzdGVyLmNocmRldl9sb2NrKTsKPj4gPiArCj4+ID4gIG91dDoKPj4gPiAgICAgICBpZiAo
cmV0KSB7Cj4+ID4gICAgICAgICAgICAgICBudm1lbV91bnJlZ2lzdGVyKG10ZC0+b3RwX3VzZXJf
bnZtZW0pOwo+Pgo+PiBbU2V2ZXJpdHk6IE1lZGl1bV0KPj4gQ2FuIHNldHRpbmcgcGFydGl0aW9u
X3VwZGF0ZXNfYWxsb3dlZCBhdCB0aGUgZW5kIG9mCj4+IG10ZF9kZXZpY2VfcGFyc2VfcmVnaXN0
ZXIoKSBjYXVzZSBlYXJseSBCTEtQRyBpb2N0bHMgdG8gZmFpbCB3aXRoIC1FTk9ERVYKPj4gYWZ0
ZXIgL2Rldi9tdGRYIGlzIGFscmVhZHkgcHVibGlzaGVkPwo+Cj4gWWVzLCB0aGF0IGlzIGludGVu
ZGVkLiBXaXRoIENPTkZJR19NVERfUEFSVElUSU9ORURfTUFTVEVSLCB0aGUgbWFzdGVyCj4gaXMg
cmVnaXN0ZXJlZCBiZWZvcmUgcGFyc2VfbXRkX3BhcnRpdGlvbnMoKS4gSWYgcGFyc2luZyB0aGVu
IGZhaWxzLCBmb3IKPiBleGFtcGxlIHdpdGggLUVQUk9CRV9ERUZFUiwgdGhlIGVycm9yIHBhdGgg
cmVtb3ZlcyB0aGUgbWFzdGVyIHdpdGgKPiBkZWxfbXRkX2RldmljZSgpLCB3aGljaCBsZWF2ZXMg
aXRzIHBhcnRpdGlvbnMgaW4gcGxhY2UuIEEgcGFydGl0aW9uCj4gYWRkZWQgdGhyb3VnaCBCTEtQ
RyBpbiB0aGF0IHdpbmRvdyB3b3VsZCBzdGF5IHJlZ2lzdGVyZWQgYWZ0ZXIgdGhlCj4gZHJpdmVy
IGZyZWVzIHRoZSBtYXN0ZXIuIFVudGlsIHJlZ2lzdHJhdGlvbiBoYXMgc3VjY2VlZGVkLCBCTEtQ
RyBjYW5ub3QKPiBrbm93IHdoZXRoZXIgdGhlIG1hc3RlciB3aWxsIGJlIHJlbW92ZWQsIHNvIHRo
ZSB1cGRhdGUgaXMgcmVmdXNlZCwgYXMKPiBpdCBpcyBvbmNlIHJlbW92YWwgaGFzIHN0YXJ0ZWQu
Cj4KPj4gYWRkX210ZF9kZXZpY2UoKSBjYWxscyBkZXZpY2VfcmVnaXN0ZXIoJm10ZC0+ZGV2KSwg
Y3JlYXRpbmcgL2Rldi9tdGRYIGFuZAo+PiBlbWl0dGluZyBLT0JKX0FERCBiZWZvcmUgbXRkX2Rl
dmljZV9wYXJzZV9yZWdpc3RlcigpIGZpbmlzaGVzLiAgV2l0aAo+PiBDT05GSUdfTVREX1BBUlRJ
VElPTkVEX01BU1RFUiwgdGhpcyB3aW5kb3cgc3BhbnMgcGFyc2VfbXRkX3BhcnRpdGlvbnMoKQo+
PiAoZmxhc2ggSS9PIGFuZCBtb2R1bGUgbG9hZGluZyksIGFuZCBldmVuIHdpdGhvdXQgaXQgdGhl
IG1hc3RlciBpcyBwdWJsaXNoZWQKPj4gYmVmb3JlIG10ZF92aXJ0X2NvbmNhdF9jcmVhdGVfam9p
bigpIGFuZCByZWdpc3Rlcl9yZWJvb3Rfbm90aWZpZXIoKS4KPj4KPj4gQ1BVMCAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgQ1BVMSAodWRldiAvIG10ZHBhcnQpCj4+IG10ZF9kZXZpY2Vf
cGFyc2VfcmVnaXN0ZXIoKQo+PiAgIGFkZF9tdGRfZGV2aWNlKG10ZCkKPj4gICAgIGRldmljZV9y
ZWdpc3RlcigmbXRkLT5kZXYpCj4+ICAgcGFyc2VfbXRkX3BhcnRpdGlvbnMoLi4uKQo+PiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBvcGVuKCIvZGV2L210ZFgiKQo+PiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpb2N0bChmZCwgQkxLUEcsIC4uLikKPj4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBtdGRjaGFyX2Jsa3BnX2lvY3Rs
KCkKPj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAtRU5P
REVWICA8LS0gc3B1cmlvdXMgZmFpbHVyZQo+PiAgIHBhcnRpdGlvbl91cGRhdGVzX2FsbG93ZWQg
PSB0cnVlCj4+Cj4+IFRvb2xzIHN1Y2ggYXMgbXRkcGFydCBpbnZva2VkIGZyb20gdWRldiBydWxl
cyBkbyBub3QgcmV0cnkgLUVOT0RFViwgc28KPj4gZHluYW1pYyBwYXJ0aXRpb24gc2V0dXAgb24g
Ym9vdCBvciBob3RwbHVnIGNhbiBmYWlsIGV2ZW4gdGhvdWdoIGRldmljZQo+PiByZWdpc3RyYXRp
b24gc3VjY2VlZHMuICBIb2xkaW5nIGNocmRldl9sb2NrIGFjcm9zcyByZWdpc3RyYXRpb24gdW50
aWwKPj4gcGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCBpcyBzZXQgd291bGQgbGV0IGVhcmx5IEJM
S1BHIGNhbGxlcnMgd2FpdCBmb3IKPj4gcmVnaXN0cmF0aW9uIHRvIGNvbXBsZXRlIGluc3RlYWQg
b2YgZmFpbGluZy4KPgo+IEJ1aWx0LWluIGRyaXZlcnMgbm9ybWFsbHkgZmluaXNoIHJlZ2lzdGVy
aW5nIGJlZm9yZSB1c2Vyc3BhY2Ugc3RhcnRzLAo+IHNvIG9ubHkgYSBkZXZpY2UgcmVnaXN0ZXJl
ZCBsYXRlciwgd2l0aCBhIGNhbGxlciB0aGF0IHJ1bnMgQkxLUEcgYXMKPiBzb29uIGFzIGl0IGFw
cGVhcnMsIGNhbiBzZWUgdGhpcy4gTmVpdGhlciBtdGQtdXRpbHMgbm9yIHN5c3RlbWQncyB1ZGV2
Cj4gcnVsZXMgcnVuIG10ZHBhcnQgd2hlbiBhIGRldmljZSBhcHBlYXJzLgo+Cj4gV2FpdGluZyBp
bnN0ZWFkIHdvdWxkIG1lYW4gaG9sZGluZyBjaHJkZXZfbG9jayB0aHJvdWdoIHBhcnRpdGlvbgo+
IHBhcnNpbmcgYW5kIHRoZSBNVEQgYWRkIG5vdGlmaWVycywgd2hpY2ggY2FuIGF0dGFjaCBVQkkg
dG8gYSBwYXJ0aXRpb24uCj4gRXZlcnkgaW9jdGwgb24gdGhlIG1hc3RlciBhbmQgaXRzIHBhcnRp
dGlvbnMgd291bGQgd2FpdCBmb3IgdGhhdCwKPiBpbmNsdWRpbmcgdGhlIE1FTUdFVElORk8gdGhh
dCB1ZGV2J3MgbXRkX3Byb2JlIGlzc3VlcyBvbiBlYWNoIG5ldwo+IGRldmljZS4KCkRvIHdlIGFn
cmVlIHRoYXQgdGhlIHBhdGNoc2V0IGlzIGZpbmUgYXMtaXMsIG9yIGRvIHlvdSBpbnRlbmQgdG8g
c2VuZCBhbgp1cGRhdGU/CgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
