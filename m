Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA09606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 10:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MSQDBMtt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N5+UmxO1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P8BRDsZ5R+rCfGFtA1E7A4hZnuOwtDNXg95Twh6PP0o=; b=MSQDBMtt7YESdomZkSVR3Hw88i
	dWMDI+111y8MItz5Wg5eSQae68PQqfAFMwTabAgKOI7yHnoNuSpj/U15EiaDNas3eh5S1gyz5B3V7
	kKz0gHpJXal7uoz6vW2zysANLOgYx27GG7hDoaToU/SWsrtDoGN2xuMXKvQDx6m5ejNn3hA8Aigxe
	OTJxM1Qwmt8i+ek4tMsByQbd17G1qdKDMMa3r7lxJc7gccZoICbSqpwgOwuZ6NwJ5V6F/DyXF8T0i
	lGJyxfipuSUDts5hSHEZg2O+qEzt+cL8DKMcFWRUMok4kvHmjuXP7BTdMcWLQWp6jR8c8XhXIi28v
	FjvPiydg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8pU-0000000GQwo-19j5;
	Thu, 17 Dec 2026 10:35:20 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8pR-0000000GQw9-1yh7
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 10:35:19 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D60A0C072A0;
	Thu, 17 Dec 2026 10:35:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48059604ED;
	Thu, 17 Dec 2026 10:35:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B68EB103C1F6A;
	Thu, 17 Dec 2026 11:35:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797503709; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mCTUnlV75DUj4HN5cp0cMn3lckqvqnPR+wRLPUvIlZI=;
	b=N5+UmxO1ebmsY93OK2JLem3ahj60od/1GLVJ7Oi6U2qp2ljldN4HDK3Dp6sFySxDUAOCV9
	98Z5RhOxSDN9PZTZHb2BDb/K0ls2uKzW9hO8FjrOuat3SdOf/FRYSiSh5/iutAU7MbD7iY
	1TDubeHijsSOml1IOucgCbQckqtyqzekbjQ2O1Z54/KnlLs2cZlxTJITMO9NA4k/T7vdBO
	Wp2S0mMRBVIOI6UkBljshGQ316JI1CBic8NaqvYZCT+iuVbhex99jyVoRjiCF9DCFeeUDT
	3S6asn3SW8pWyBcP+hWg6Q+5cDLDKbvQTUqPjQV3jxrReRHbCGvnceTXlKUbWA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Niravkumar L Rabara"
 <niravkumarlaxmidas.rabara@altera.com>,  "Piotr Sroka"
 <piotrs@cadence.com>,  "Jacky Huang" <ychuang3@nuvoton.com>,  "Shan-Chun
 Hung" <schung@nuvoton.com>,  "Hui-Ping Chen" <hpchen0nvt@gmail.com>,
  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Lee Jones" <lee@kernel.org>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v5 3/5] mtd: rawnand: cadence: Size the bounce buffer
 correctly
In-Reply-To: <sashiko-outbox-272728@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 16 Dec 2026 10:17:31 +0000")
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
	<20261216-perso-upstreaming-rawnand-fixes-v5-3-bf3743f7ce32@bootlin.com>
	<sashiko-outbox-272728@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 11:35:03 +0100
Message-ID: <87pkv0fb54.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_023518_037690_4299EB09 
X-CRM114-Status: GOOD (  21.53  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTYvMTIvMjAyNiBhdCAxMDoxNzozMSBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIDIgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0gbXRk
OiByYXduYW5kOiBjYWRlbmNlOiB1bnplcm9lZCBrbWFsbG9jKCkva3JlYWxsb2MoKSBib3VuY2UK
PiAgIGJ1ZmZlcgo+IC0gW0xvd10gbXRkOiByYXduYW5kOiBjYWRlbmNlOiB1bmNoZWNrZWQgYm91
bmNlIGJ1ZmZlciBsZW5ndGggaW4KPiAgIGNhZGVuY2VfbmFuZF9yZWFkX2J1ZigpCj4gLS0KPgo+
IGNvbW1pdCBlOGNmYmNmZjk5MmFmZWUzNzJjN2U4ODVhY2I5MGUzZmEyMjY2OGJlCj4gQXV0aG9y
OiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPgo+Cj4gbXRkOiByYXdu
YW5kOiBjYWRlbmNlOiBTaXplIHRoZSBib3VuY2UgYnVmZmVyIGNvcnJlY3RseQo+Cj4gVGhpcyBj
b21taXQgc2hyaW5rcyB0aGUgaW5pdGlhbCBib3VuY2UgYnVmZmVyIGluIGNhZGVuY2VfbmFuZF9p
bml0KCkgZnJvbQo+IDE2a2lCIHRvIDJraUIgKyA2NEIsIHJlc2l6ZXMgaXQgd2l0aCBrcmVhbGxv
YygpIGluIGNhZGVuY2VfbmFuZF9hdHRhY2hfY2hpcCgpCj4gYmVmb3JlIEJCVCBzY2FubmluZywg
YW5kIGRyb3BzIHRoZSBwb3N0LWluaXQga3phbGxvYygpIHJlYWxsb2NhdGlvbi4KPgo+PiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvY2FkZW5jZS1uYW5kLWNvbnRyb2xsZXIuYyBi
L2RyaXZlcnMvbXRkL25hbmQvcmF3L2NhZGVuY2UtbmFuZC1jb250cm9sbGVyLmMKPj4gaW5kZXgg
MzQ2ZDQ3NzVmNmVmNS4uNDljNTAwMTE4ODE5ZSAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9tdGQv
bmFuZC9yYXcvY2FkZW5jZS1uYW5kLWNvbnRyb2xsZXIuYwo+PiArKysgYi9kcml2ZXJzL210ZC9u
YW5kL3Jhdy9jYWRlbmNlLW5hbmQtY29udHJvbGxlci5jCj4KPiBbIC4uLiBdCj4KPj4gQEAgLTMx
MzksNyArMzE0OCwxMiBAQCBzdGF0aWMgaW50IGNhZGVuY2VfbmFuZF9pbml0KHN0cnVjdCBjZG5z
X25hbmRfY3RybCAqY2Ruc19jdHJsKQo+PiAgCWlmICghY2Ruc19jdHJsLT5jZG1hX2Rlc2MpCj4+
ICAJCXJldHVybiAtRU5PTUVNOwo+PiAgCj4+IC0JY2Ruc19jdHJsLT5idWZfc2l6ZSA9IFNaXzE2
SzsKPj4gKwkvKgo+PiArCSAqIEFsbG9jYXRlIGEgc2NyYXRjaCBidWZmZXIgZm9yIHRoZSBpZGVu
dGlmaWNhdGlvbiBwaGFzZSB3aGljaCBhbHJlYWR5Cj4+ICsJICogY292ZXJzIHRoZSB0eXBpY2Fs
IGNhc2Ugb2YgYSAya2lCIHBhZ2VzIGNoaXAuIFRoaXMgYnVmZmVyIGNhbiAob25seSkKPj4gKwkg
KiBncm93IHdoZW4gY2hpcHMgd2l0aCBhIGJpZ2dlciBnZW9tZXRyeSBhcmUgYXR0YWNoZWQuCj4+
ICsJICovCj4+ICsJY2Ruc19jdHJsLT5idWZfc2l6ZSA9IFNaXzJLICsgU1pfNjQ7Cj4+ICAJY2Ru
c19jdHJsLT5idWYgPSBrbWFsbG9jKGNkbnNfY3RybC0+YnVmX3NpemUsIEdGUF9LRVJORUwpOwo+
PiAgCWlmICghY2Ruc19jdHJsLT5idWYpIHsKPj4gIAkJcmV0ID0gLUVOT01FTTsKPgo+IFtTZXZl
cml0eTogTG93XQo+IENhbiBzaHJpbmtpbmcgY2Ruc19jdHJsLT5idWYgaGVyZSB3aWRlbiBhIGhl
YXAgYnVmZmVyIG92ZXJmbG93IGluCj4gY2FkZW5jZV9uYW5kX3JlYWRfYnVmKCk/Cj4KPiBjYWRl
bmNlX25hbmRfb3BfcGFyc2VyIHN0aWxsIGFsbG93cyBEQVRBX0lOIGFuZCBEQVRBX09VVCBzdWIt
b3BlcmF0aW9ucyB1cCB0bwo+IE1BWF9EQVRBX1NJWkUgKDY1NTMyIGJ5dGVzKSwgYW5kIGNhZGVu
Y2VfbmFuZF9yZWFkX2J1ZigpIGFuZAo+IGNhZGVuY2VfbmFuZF93cml0ZV9idWYoKSBuZXZlciBj
aGVjayBzZG1hX3NpemUgb3IgbGVuIGFnYWluc3QKPiBjZG5zX2N0cmwtPmJ1Zl9zaXplIGJlZm9y
ZSBETUFpbmcgaW50byBjZG5zX2N0cmwtPmJ1ZiBhbmQgY2FsbGluZyBtZW1jcHkoKS4KPgo+IER1
cmluZyBuYW5kX3NjYW5faWRlbnQoKSwgYmVmb3JlIGNhZGVuY2VfbmFuZF9hdHRhY2hfY2hpcCgp
IGdyb3dzIHRoZSBidWZmZXIsCj4gbmFuZF9mbGFzaF9kZXRlY3RfZXh0X3BhcmFtX3BhZ2UoKSBy
ZWFkcyBleHRfcGFyYW1fcGFnZV9sZW5ndGggKiAxNiBieXRlcyB2aWEKPiBuYW5kX2NoYW5nZV9y
ZWFkX2NvbHVtbl9vcCgpLiAgSWYgZGlyZWN0IHNsYXZlIERNQSBmYWxscyBiYWNrIHRvCj4gY2Ru
c19jdHJsLT5idWYgZm9yID4gMjExMiBieXRlcyAocHJldmlvdXNseSA+IDE2Mzg0KSwgaXQgb3Zl
cmZsb3dzIHRoZSBidWZmZXIuCj4KPiBDaGVja2luZyBzZG1hX3NpemUgPD0gY2Ruc19jdHJsLT5i
dWZfc2l6ZSBpbiB0aGUgYm91bmNlLWJ1ZmZlciBmYWxsYmFjayBwYXRocwo+IChvciBjYXBwaW5n
IHRoZSBwYXJzZXIncyBtYXggZGF0YSBsZW5ndGgpIHdvdWxkIHByZXZlbnQgdGhpcy4KCk5vLCB0
aGF0J3Mgc3R1cGlkIGFuZCB1c2VsZXNzLiBTYXNoaWtvIGRvZXMgbm90IHVuZGVyc3RhbmQgdGhl
IGNvbmNlcHQKb2YgcGFyYW0gcGFnZSB3aGljaCBpcyBieSBmYXIgbG93ZXIgdGhhbiAya2lCIGlu
IGFueSBkZXZpY2UgdG9kYXkuCgo+IFsgLi4uIF0KPgo+PiBAQCAtMzE5NywxMyArMzIxMSw2IEBA
IHN0YXRpYyBpbnQgY2FkZW5jZV9uYW5kX2luaXQoc3RydWN0IGNkbnNfbmFuZF9jdHJsICpjZG5z
X2N0cmwpCj4+ICAJCWdvdG8gdW5tYXBfZG1hX3Jlc291cmNlOwo+PiAgCX0KPj4gIAo+PiAtCWtm
cmVlKGNkbnNfY3RybC0+YnVmKTsKPj4gLQljZG5zX2N0cmwtPmJ1ZiA9IGt6YWxsb2MoY2Ruc19j
dHJsLT5idWZfc2l6ZSwgR0ZQX0tFUk5FTCk7Cj4+IC0JaWYgKCFjZG5zX2N0cmwtPmJ1Zikgewo+
PiAtCQlyZXQgPSAtRU5PTUVNOwo+PiAtCQlnb3RvIHVubWFwX2RtYV9yZXNvdXJjZTsKPj4gLQl9
Cj4+IC0KPj4gIAlyZXR1cm4gMDsKPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IERvZXMgZHJvcHBp
bmcga3phbGxvYygpIGhlcmUgbGVhdmUgdW5pbml0aWFsaXplZCBzbGFiIG1lbW9yeSBpbgo+IGNk
bnNfY3RybC0+YnVmIHRoYXQgY2FuIGJlIERNQSdkIHRvIE5BTkQgZmxhc2g/Cj4KPiBXaXRoIGtt
YWxsb2MoKSBpbiBjYWRlbmNlX25hbmRfaW5pdCgpIGFuZCBrcmVhbGxvYyguLi4sIEdGUF9LRVJO
RUwpIGluCj4gY2FkZW5jZV9uYW5kX2F0dGFjaF9jaGlwKCksIGNkbnNfY3RybC0+YnVmIGlzIG5v
IGxvbmdlciB6ZXJvLWluaXRpYWxpemVkLgo+IFdoZW4gY2FkZW5jZV9uYW5kX3dyaXRlX3BhZ2Vf
cmF3KCkgaGFzIGJvdGggYnVmIGFuZCBvb2JfcmVxdWlyZWQgc2V0LCBpdAo+IHNraXBzIG1lbXNl
dCgpIGFuZCBETUFzIHRoZSBmdWxsIHdyaXRlc2l6ZSArIG9vYnNpemUgYnVmZmVyIHdpdGggRUND
Cj4gb2ZmLgoKVGhpcyBpcyBhbHNvIHRvdGFsbHkgc3R1cGlkIHNpbmNlIHRoaXMgYnVmZmVyIHdp
bGwgYmUgdXNlZCBvdmVyIGFuZCBvdmVyCmFnYWluLiBFeHBlY3RpbmcgdGhlIGluaXRpYWwgYnVm
ZmVyIHRvIGJlIHplcm9lZCwgaWYgdGhlcmUgd2FzIGEgcHJvYmxlbQp3aXRoIHRoaXMsIHdvdWxk
IG9ubHkgd29yayBhIHNpbmdsZSB0aW1lLiBCdXQgdGhhdCdzIGFueXdheSB0cnVseQp1c2VsZXNz
IHRvIGRvIGJlY2F1c2UgdGhlIHBhZ2UgaGVscGVycyAodXNlcnMgb2YgdGhpcyBidWZmZXIpIGFy
ZQpyZXNwb25zaWJsZSBvZiBvbmx5IHN5bmNpbmcgYnl0ZXMgdGhhdCBoYXZlIGJlZW4gd3JpdHRl
biBpbiB0aGUgYnVmZmVyCmJ5IHRoZSBjb250cm9sbGVyIG9yIHRoZSBFQ0MgZW5naW5lLiBTYXNo
aWtvIGFsc28gbWlzc2VzIHRoZSBwb2ludCB0aGF0CkVDQyBieXRlcyB3aWxsIGJlIHByb2R1Y2Vk
IGFuZCBjb25zdW1lZCBieSB0aGUgRUNDIGVuZ2luZSB0aGF0IGlzCnBpcGVsaW5lZCBvbiB0aGUg
Zmx5LCBzbyBpdCBzb21ldGltZXMgd2FybnMgYWJvdXQgdGhvc2UgdW53cml0dGVuIGJ5dGVzLAp3
aGljaCBhcmUgbm90IHVud3JpdHRlbiBhdCBhbGwuCgo+IEFueSB0cmFpbGluZyB1bnVzZWQgT09C
IGJ5dGVzIGFyZSB0aGVuIHdyaXR0ZW4gdG8gZmxhc2ggYW5kIHRyaWdnZXIgS01TQU4KPiBETUFf
VE9fREVWSUNFIGNoZWNrcy4gIFNpbWlsYXJseSwgY2FkZW5jZV9uYW5kX3dyaXRlX2J1ZigpIGNv
cGllcyBvbmx5IGxlbgo+IGJ5dGVzIGludG8gY2Ruc19jdHJsLT5idWYgYmVmb3JlIHNlbmRpbmcg
c2RtYV9zaXplIGJ5dGVzIHdoZW4gc2RtYV9zaXplID4gbGVuLAo+IGxlYWtpbmcgdW5pbml0aWFs
aXplZCBwYWRkaW5nIG92ZXIgRE1BIG9yIFBJTy4KPgo+IFVzaW5nIGt6YWxsb2MoKSBpbiBjYWRl
bmNlX25hbmRfaW5pdCgpIGFuZCBHRlBfS0VSTkVMIHwgX19HRlBfWkVSTyBpbgo+IGtyZWFsbG9j
KCkgd291bGQgcHJlc2VydmUgdGhlIHByZXZpb3VzIHplcm8taW5pdGlhbGl6YXRpb24uCgpOQUNL
IGZvciBib3RoIGNvbW1lbnRzLiBJIHdpbGwgdGhlcmVmb3JlIGFwcGx5IHRoZXNlIGNoYW5nZXMu
CgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
