Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CC2606A322
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 06:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yefmHwVt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awKsDJcx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EXcPG68KeSsDnzu58eC1z626XydPHZilnzwrptmS8i4=; b=yefmHwVtSMZPIDISOhUZMibG9W
	4EKjYQvkspW/Rzz5cfHAKbgnivs3TCa1MFrva6ec3H9oB60G45AEFhVHUudoZuKycjsQEecnN5QXb
	oRxFbgCLNGoIwHQWU2syVLqVXa+3PQqPRpi3dJtl8GH54Gkcyx21Y3zQb4VUA93yogx5nsAFaeUiO
	z2ok7tLhhqA57y2RAOynanAhzBF1xQAI/j34P76Oi2V5j+U6umE5U2URxpAcSkoxM3LvngradpPfJ
	KGbt3POQOdEmw4FkHRk6Ke7howgkT2YvL9od1+hWtESbQjTnH5U05N3mgoDiAc3MMCdgZjN6Rd05v
	P3SDK7jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZirV-000000023Kz-0ag4;
	Sat, 05 Dec 2026 06:03:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZirT-000000023Kp-12mD
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 06:03:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 53A46601F0;
	Sat,  5 Dec 2026 06:03:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC36F1F00936;
	Sat,  5 Dec 2026 06:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796450586;
	bh=R/rmy+Wc/CUGc+EoJLvvEvybxLcRtJK28Srq0112/Us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=awKsDJcxN2VQrKC4F0BaxoZm9wacTGPIQSfV74b722alEZBlEd1pYj0Td7qVFUhNK
	 iJlUWbxc2bw5R272vxRfqLK3KNiPPFiW84oBQD7LtAVXzt62HZOBWpBBfQ3LG5FMCB
	 fPJ7/E5ND+cSHR3MISK1K7D/jyAhM/JD85bUE1fxouLWTYCTCJmDpRj+5ytRRvL1Ac
	 Kg/PPilHUFxzuA1b7B1scO0he9A9dOw6uN/cs9WkJEtZryLMf4BhtsJSX/OR4xk8ZV
	 1Z96Jx14fhoH3ODqgTq622S8iHitbuw/YZXD3XS4f+CXnNnGBMLHabAe1BXRtdannh
	 drIKRXl4IJdqg==
Message-ID: <sashiko-outbox-251125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] mtd: docg3: invalidate staged OOB on page write and
 block erase
To: "James Hilliard" <james.hilliard1@gmail.com>, "Robert Jarzmik" <robert.jarzmik@free.fr>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Ivan Djelic" <ivan.djelic@parrot.com>, "David
 Woodhouse" <David.Woodhouse@intel.com>, "Mike Dunn" <mikedunn@newsguy.com>, "Brian
 Norris" <computersforpeace@gmail.com>, "Artem Bityutskiy" <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-2-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
 <20261204-submit-docg3-oob-fixes-v1-v1-2-ea0bf6c535ca@gmail.com>
Date: Sat, 05 Dec 2026 06:03:05 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogZG9jZzM6IGNv
bWJpbmVkIHdyaXRlIGNvbnN1bWVzIHN0YWdlZCBPT0Igb24gdHJhaWxpbmcKICBwYWdlcwotIFtM
b3ddIG10ZDogZG9jZzM6IHN0YWdlZCBPT0Igc3Vydml2ZXMgZmFpbGVkIGVyYXNlIGluIGRvY19l
cmFzZSgpCi0tCgpjb21taXQgMzBlYThlYTY1ZjE4NWZkODdjNTA4ODBjZTRhZTQ2ZmViMmJkOTlm
ZApBdXRob3I6IEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPgoKbXRk
OiBkb2NnMzogaW52YWxpZGF0ZSBzdGFnZWQgT09CIG9uIHBhZ2Ugd3JpdGUgYW5kIGJsb2NrIGVy
YXNlCgpUaGlzIGNvbW1pdCBzdGFydHMgdGhlIHN0YWdlZCBPT0Igc2xvdCBlbXB0eSwgcHJvdGVj
dHMgaXQgd2l0aCB0aGUKY2FzY2FkZSBsb2NrLCBnaXZlcyBleHBsaWNpdCBPT0IgcHJlY2VkZW5j
ZSBpbiBkb2Nfd3JpdGVfb29iKCksIGFuZApjbGVhcnMgdGhlIHNsb3QgYWZ0ZXIgdGhlIG1hdGNo
aW5nIHBhZ2UgaXMgcHJvZ3JhbW1lZCBvciBpdHMgYmxvY2sKcGFpciBpcyBlcmFzZWQuCgo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL210ZC9kZXZpY2VzL2RvY2czLmMgYi9kcml2ZXJzL210ZC9kZXZp
Y2VzL2RvY2czLmMKPiBpbmRleCA5NjE3YjFlYmJhMGY2Li41YjAzYTU5NmUxMDA3IDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvbXRkL2RldmljZXMvZG9jZzMuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL2Rl
dmljZXMvZG9jZzMuYwoKWyAuLi4gXQoKPiBAQCAtMTE5NCwxMyArMTE5NSwyMCBAQCBzdGF0aWMg
aW50IGRvY19lcmFzZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCwgc3RydWN0IGVyYXNlX2luZm8gKmlu
Zm8pCj4gIAlpZiAoaW5mby0+YWRkciArIGluZm8tPmxlbiA+IG10ZC0+c2l6ZSB8fCBwYWdlIHx8
IG9mcykKPiAgCQlyZXR1cm4gLUVJTlZBTDsKPiAgCj4gKwltdXRleF9sb2NrKCZkb2NnMy0+Y2Fz
Y2FkZS0+bG9jayk7Cj4gKwlpZiAoZG9jZzMtPm9vYl93cml0ZV9vZnMgPj0gMCkKPiArCQljYWxj
X2Jsb2NrX3NlY3Rvcihkb2NnMy0+b29iX3dyaXRlX29mcywgJnN0YWdlZF9ibG9jaywgJmJsb2Nr
MSwKPiArCQkJCSAgJnBhZ2UsICZvZnMsIGRvY2czLT5yZWxpYWJsZSk7Cj4gIAljYWxjX2Jsb2Nr
X3NlY3RvcihpbmZvLT5hZGRyLCAmYmxvY2swLCAmYmxvY2sxLCAmcGFnZSwgJm9mcywKPiAgCQkJ
ICBkb2NnMy0+cmVsaWFibGUpOwo+IC0JbXV0ZXhfbG9jaygmZG9jZzMtPmNhc2NhZGUtPmxvY2sp
Owo+ICAJZG9jX3NldF9kZXZpY2VfaWQoZG9jZzMsIGRvY2czLT5kZXZpY2VfaWQpOwo+ICAJZG9j
X3NldF9yZWxpYWJsZV9tb2RlKGRvY2czKTsKPiAtCWZvciAobGVuID0gaW5mby0+bGVuOyAhcmV0
ICYmIGxlbiA+IDA7IGxlbiAtPSBtdGQtPmVyYXNlc2l6ZSkgewo+ICsJZm9yIChsZW4gPSBpbmZv
LT5sZW47IGxlbiA+IDA7IGxlbiAtPSBtdGQtPmVyYXNlc2l6ZSkgewo+ICAJCXJldCA9IGRvY19l
cmFzZV9ibG9jayhkb2NnMywgYmxvY2swLCBibG9jazEpOwo+ICsJCWlmIChyZXQpCj4gKwkJCWJy
ZWFrOwo+ICsJCWlmIChibG9jazAgPT0gc3RhZ2VkX2Jsb2NrKQo+ICsJCQlkb2NnMy0+b29iX3dy
aXRlX29mcyA9IC0xOwo+ICAJCWJsb2NrMCArPSAyOwo+ICAJCWJsb2NrMSArPSAyOwo+ICAJfQoK
W1NldmVyaXR5OiBMb3ddCkNhbiBkb2NnMy0+b29iX3dyaXRlX29mcyBzdGF5IGFybWVkIGFmdGVy
IGRvY19lcmFzZV9ibG9jaygpIGhhcyBhbHJlYWR5Cmlzc3VlZCBhbiBlcmFzZSB0byBzdGFnZWRf
YmxvY2s/Cgpkb2NfZXJhc2VfYmxvY2soKSBzZW5kcyBET0NfQ01EX0VSQVNFQ1lDTEUyIGJlZm9y
ZSB3YWl0aW5nIGZvciBzdGF0dXMsIHNvCmEgdGltZW91dCAoLUVBR0FJTikgb3Igc2luZ2xlLXBs
YW5lIGZhaWx1cmUgKC1FSU8pIGNhbiBzdGlsbCBsZWF2ZSB0aGUKYmxvY2sgZXJhc2VkLiAgQnJl
YWtpbmcgYmVmb3JlIGNsZWFyaW5nIG9vYl93cml0ZV9vZnMgbGV0cyBhIGxhdGVyCmRhdGEtb25s
eSB3cml0ZSB0byB0aGF0IHBhZ2UgY29uc3VtZSBzdGFsZSBwcmUtZXJhc2UgT09CIGJ5dGVzLgoK
WyAuLi4gXQoKPiBAQCAtMTM4NywxNSArMTM5MSwyMyBAQCBzdGF0aWMgaW50IGRvY193cml0ZV9v
b2Ioc3RydWN0IG10ZF9pbmZvICptdGQsIGxvZmZfdCBvZnMsCj4gIAlhdXRvZWNjID0gb3BzLT5t
b2RlICE9IE1URF9PUFNfUkFXOwo+ICAKPiAgCW11dGV4X2xvY2soJmRvY2czLT5jYXNjYWRlLT5s
b2NrKTsKPiAtCXdoaWxlICghcmV0ICYmIGxlbiA+IDApIHsKPiArCXdoaWxlIChsZW4gPiAwKSB7
Cj4gKwkJaW50IHBhZ2VfYXV0b2VjYyA9IGF1dG9lY2M7Cj4gKwo+ICAJCW1lbXNldChvb2IsIDAs
IHNpemVvZihvb2IpKTsKPiAtCQlpZiAob2ZzID09IGRvY2czLT5vb2Jfd3JpdGVfb2ZzKQo+IC0J
CQltZW1jcHkob29iLCBkb2NnMy0+b29iX3dyaXRlX2J1ZiwgRE9DX0xBWU9VVF9PT0JfU0laRSk7
Cj4gLQkJZWxzZSBpZiAob29ibGVuID4gMCAmJiBvcHMtPm1vZGUgPT0gTVREX09QU19BVVRPX09P
QikKPiArCQlpZiAob29ibGVuICYmIG9wcy0+bW9kZSA9PSBNVERfT1BTX0FVVE9fT09CKQo+ICAJ
CQlkb2NfZmlsbF9hdXRvb29iKG9vYiwgb29iYnVmKTsKPiAtCQllbHNlIGlmIChvb2JsZW4gPiAw
KQo+ICsJCWVsc2UgaWYgKG9vYmxlbikKPiAgCQkJbWVtY3B5KG9vYiwgb29iYnVmLCBET0NfTEFZ
T1VUX09PQl9TSVpFKTsKPiAtCQlyZXQgPSBkb2Nfd3JpdGVfcGFnZShkb2NnMywgb2ZzLCBidWYs
IG9vYiwgYXV0b2VjYyk7Cj4gKwkJZWxzZSBpZiAob2ZzID09IGRvY2czLT5vb2Jfd3JpdGVfb2Zz
KSB7Cj4gKwkJCW1lbWNweShvb2IsIGRvY2czLT5vb2Jfd3JpdGVfYnVmLCBzaXplb2Yob29iKSk7
Cj4gKwkJCXBhZ2VfYXV0b2VjYyA9IGRvY2czLT5vb2JfYXV0b2VjYzsKPiArCQl9Cj4gKwkJcmV0
ID0gZG9jX3dyaXRlX3BhZ2UoZG9jZzMsIG9mcywgYnVmLCBvb2IsIHBhZ2VfYXV0b2VjYyk7Cj4g
KwkJaWYgKHJldCkKPiArCQkJYnJlYWs7Cj4gKwkJaWYgKG9mcyA9PSBkb2NnMy0+b29iX3dyaXRl
X29mcykKPiArCQkJZG9jZzMtPm9vYl93cml0ZV9vZnMgPSAtMTsKPiAgCj4gIAkJb2ZzICs9IERP
Q19MQVlPVVRfUEFHRV9TSVpFOwo+ICAJCWxlbiAtPSBET0NfTEFZT1VUX1BBR0VfU0laRTsKCltT
ZXZlcml0eTogTWVkaXVtXQpTaG91bGQgdGhpcyBicmFuY2ggY2hlY2sgIW9wcy0+b29ibGVuIGlu
c3RlYWQgb2YgdGhlIGxvb3AtZGVjcmVtZW50ZWQKb29ibGVuPwoKZG9jX29vYl93cml0ZV92YWxp
ZCgpIGFsbG93cyBjb21iaW5lZCB3cml0ZXMgd2hlcmUgb3BzLT5vb2JsZW4gY292ZXJzCmZld2Vy
IHBhZ2VzIHRoYW4gb3BzLT5sZW4sIGFzIG10ZGNoYXJfd3JpdGVfaW9jdGwoKSBjYW4gc3VibWl0
LiAgT25jZQpvb2JsZW4gcmVhY2hlcyB6ZXJvIG1pZC1sb29wLCBhIHRyYWlsaW5nIHBhZ2UgbWF0
Y2hpbmcgYSBzdGFnZWQKZG9jZzMtPm9vYl93cml0ZV9vZnMgZW50ZXJzIHRoaXMgYnJhbmNoLgoK
VGhhdCB3cml0ZXMgc3RhbGUgc3RhZ2VkIE9PQiBieXRlcyBpbnN0ZWFkIG9mIHplcm9zIGFuZCBv
dmVycmlkZXMKcGFnZV9hdXRvZWNjIHdpdGggZG9jZzMtPm9vYl9hdXRvZWNjLCB3aGljaCBjYW4g
ZGlzYWJsZSBoYXJkd2FyZSBFQ0Mgb24gYW4KRUNDLXByb3RlY3RlZCB3cml0ZS4gIEd1YXJkaW5n
IHRoaXMgYnJhbmNoIHdpdGggIW9wcy0+b29ibGVuIHByZXZlbnRzCnRoYXQgd2hpbGUgc3RpbGwg
Y2xlYXJpbmcgdGhlIHNsb3Qgb25jZSB0aGUgcGFnZSBpcyBwcm9ncmFtbWVkLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNC1z
dWJtaXQtZG9jZzMtb29iLWZpeGVzLXYxLXYxLTAtZWEwYmY2YzUzNWNhQGdtYWlsLmNvbT9wYXJ0
PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
