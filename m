Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A554606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AzA1FLeW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgBqUcW4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9xbq35as6nhm3YXDmDNCvdkwsOBKEsbU3e7wfDetojY=; b=AzA1FLeWKFFzhOlq9RIQPNUIqa
	7G/8o+Y5nkdCriB8dZkTZ1s7JzsS+DRghyk7vqI+F0GDtRInkzxSDRRNxFlzf2+tib/sBiVIEkT7R
	fRgxuNrNtgtNmWTQREgOO9W071+9iZ0PlF0DYxGGFpvYKdr6DsBpK+xBoC16wkLROqGM+8inzJH4e
	tQzN6vWYQYojjcoP0kdG0EsA88brFDCY4GfZFsd7418lLnAxehLVxBH9LqvDW9cKcBG70u72hhGlr
	encPCQVuNZLqxqyOqXJEsbnENH1iDSsJAVpZ7Z0G3CPfy27nu2zB7ddcoWbITtIZPDos/Mzom64aE
	vBGM6pwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsgH-00000002BDy-15IA;
	Sat, 02 Jan 2027 06:33:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsgF-00000002BDs-2pVu
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:33:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29AAB43CBE;
	Sat,  2 Jan 2027 06:33:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB401F000C4;
	Sat,  2 Jan 2027 06:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871611;
	bh=R7tJCEt+GxTyRRljleRGfBr+MO1lURYFuVB4t1aWrNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lgBqUcW4lIuU80YFS0laTPy+OJWTOzoFczUG342FAHH2Bys7DviSdkUNTSUB8KJvF
	 AKv6SGly9HBs1EbXiorYKHkvrTtIcqwHwyvkyXSNfOSY4jxeSg6aEYcvls08+n7qlM
	 5fjkbX0F9YC7lGdujZ40a4fetoPdKmYjehRknXcV4rOeB/AUsXZQdzVeA4kf9fh5mO
	 UwbT8XfB+8UDxhzJZcu7VeBxSaq5MvhqSKJeX09ETAQqIw99AT6bDNXLNAdUsq2bip
	 bNxdLoOY94oSs6loThfHIjKdJCiH9KbwIIfwBuSIL+4JhPvDnx9YL94YNkDHAc0mQ4
	 ZaB4xm51MGxFQ==
Message-ID: <sashiko-outbox-295219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] ubifs: replay: accept ECC errors behind a dangling
 branch
To: "Chung-Wei Lan" <zwwe1f@gmail.com>, "Richard Weinberger" <richard@nod.at>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Artem Bityutskiy" <dedekind1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20270102061205.4041-10-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
 <20270102061205.4041-10-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 06:33:30 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHViaWZzOiB1Ymlmc190
bmNfYWRkX25tKCkgY2FuIGxlYXZlIGR1cGxpY2F0ZSBlbnRyaWVzIG9uCiAgY29sbGlkaW5nIGtl
eXMKLSBbTWVkaXVtXSB1YmlmczogdWJpZnNfdG5jX2FkZF9ubSgpIGNhbiBjb3JydXB0IGNvbGxp
ZGluZyBrZXkgb3JkZXIKICBkdXJpbmcgcmVwbGF5Ci0tCgpjb21taXQgOGIwZGI3OWVkN2JhOTA1
YzU4ZGQ0OTZiYzIxZWQzZTIyOGEwOGNmMwpBdXRob3I6IENodW5nLVdlaSBMYW4gPHp3d2UxZkBn
bWFpbC5jb20+Cgp1YmlmczogcmVwbGF5OiBhY2NlcHQgRUNDIGVycm9ycyBiZWhpbmQgYSBkYW5n
bGluZyBicmFuY2gKClRoaXMgY29tbWl0IGlnbm9yZXMgLUVCQURNU0cgaW4gdHJ5X3JlYWRfbm9k
ZSgpIHdoaWxlIHJlcGxheWluZyBhbmQKY2hhbmdlcyB1Ymlmc190bmNfYWRkX25tKCkgdG8gY2Fs
bCB1Ymlmc190bmNfcmVtb3ZlX25tKCkgYmVmb3JlCmluc2VydGluZyBhIHJlcGxheWVkIGVudHJ5
IGluc3RlYWQgb2YgcmVtb3ZpbmcgYSBkYW5nbGluZyBicmFuY2gKYWZ0ZXJ3YXJkcy4KCj4gZGlm
ZiAtLWdpdCBhL2ZzL3ViaWZzL3RuYy5jIGIvZnMvdWJpZnMvdG5jLmMKPiBpbmRleCAxMzgwZGI1
YzY2MzljLi5hYjFmNDg5ZjNmZjY1IDEwMDY0NAo+IC0tLSBhL2ZzL3ViaWZzL3RuYy5jCj4gKysr
IGIvZnMvdWJpZnMvdG5jLmMKClsgLi4uIF0KCj4gQEAgLTI0NjAsNiArMjQ2NSwxOSBAQCBpbnQg
dWJpZnNfdG5jX2FkZF9ubShzdHJ1Y3QgdWJpZnNfaW5mbyAqYywgY29uc3QgdW5pb24gdWJpZnNf
a2V5ICprZXksCj4gIAlpbnQgZm91bmQsIG4sIGVyciA9IDA7Cj4gIAlzdHJ1Y3QgdWJpZnNfem5v
ZGUgKnpub2RlOwo+ICAKPiArCWlmIChjLT5yZXBsYXlpbmcpIHsKPiArCQkvKgo+ICsJCSAqIFJl
bW92ZSB0aGUgb2xkIGVudHJ5IGZpcnN0LiBJdCBtYXkgYmUgYSBkYW5nbGluZyBicmFuY2gsIGFu
ZAo+ICsJCSAqIGlmIGl0cyBMRUIgaXMgbm90IGNvbXBsZXRlbHkgZXJhc2VkLCBvbmUgcmVhZCBt
YXkgZmluZCB0aGUKPiArCQkgKiBub2RlIGFuZCB0aGUgbmV4dCBvbmUgbWF5IG5vdC4gJ3ViaWZz
X3RuY19yZW1vdmVfbm0oKScgcmVhZHMKPiArCQkgKiBpdCBvbmx5IG9uY2UsIGFuZCByZW1vdmVz
IHRoZSBlbnRyeSBpbiBib3RoIGNhc2VzLiBXaXRoIHR3bwo+ICsJCSAqIHJlYWRzIHRoaXMgbmFt
ZSBjb3VsZCBiZSB0aGVyZSB0d2ljZSBpbiB0aGUgZW5kLgo+ICsJCSAqLwo+ICsJCWVyciA9IHVi
aWZzX3RuY19yZW1vdmVfbm0oYywga2V5LCBubSk7Cj4gKwkJaWYgKGVycikKPiArCQkJcmV0dXJu
IGVycjsKPiArCX0KPiArCj4gIAltdXRleF9sb2NrKCZjLT50bmNfbXV0ZXgpOwo+ICAJZGJnX3Ru
Y2soa2V5LCAiTEVCICVkOiVkLCBrZXkgIiwgbG51bSwgb2Zmcyk7Cj4gIAlmb3VuZCA9IGxvb2t1
cF9sZXZlbDBfZGlydHkoYywga2V5LCAmem5vZGUsICZuKTsKCltTZXZlcml0eTogTWVkaXVtXQpD
YW4gY2FsbGluZyB1Ymlmc190bmNfcmVtb3ZlX25tKCkgb25jZSBzdGlsbCBsZWF2ZSBkdXBsaWNh
dGUgZW50cmllcyB3aGVuCmNvbGxpZGluZyBrZXlzIGhhdmUgbW9yZSB0aGFuIG9uZSBkYW5nbGlu
ZyBicmFuY2g/Cgp1Ymlmc190bmNfcmVtb3ZlX25tKCkgZGVsZXRlcyBhdCBtb3N0IG9uZSBicmFu
Y2ggcGVyIGNhbGwsIGFuZApmYWxsaWJsZV9yZXNvbHZlX2NvbGxpc2lvbigpIG92ZXJ3cml0ZXMg
KG9fem5vZGUsIG9fbikgd2hlbmV2ZXIgaXRzIGxlZnQKb3IgcmlnaHQgc2NhbiBlbmNvdW50ZXJz
IGFub3RoZXIgTk9UX09OX01FRElBIGJyYW5jaC4KCklmIGEga2V5IGhhcyB0d28gZGFuZ2xpbmcg
YnJhbmNoZXMsIG9sZCBmb28gKGluIGEgcGFydGlhbGx5IGVyYXNlZCBMRUIpCmFuZCBvbGQgYmFy
LCB1Ymlmc190bmNfcmVtb3ZlX25tKCkgZm9yIGZvbyBjYW4gb3ZlcndyaXRlIChvX3pub2RlLCBv
X24pCndpdGggb2xkIGJhciBhbmQgZGVsZXRlIGl0IGluc3RlYWQuICBmYWxsaWJsZV9yZXNvbHZl
X2NvbGxpc2lvbiguLi4sIDEpCnRoZW4gcmVhZHMgb2xkIGZvbyBhZ2FpbiBhbmQgaW5zZXJ0cyBu
ZXcgZm9vIGFsb25nc2lkZSBpdCBpZiB0aGF0IGZhaWxzLgoKSWYgYSBsYXRlciByZWFkIG9mIG9s
ZCBmb28gc3VjY2VlZHMgKGZvciBleGFtcGxlIHdoZW4gcmVwbGF5aW5nIGJhciksCmJvdGggZW50
cmllcyBuYW1lZCBmb28gcmVtYWluIGluIHRoZSBUTkMsIGNhdXNpbmcgYW4gaW5maW5pdGUgcmVh
ZGRpcigpCmxvb3AgYW5kIGRiZ19jaGVja190bmMoKSBmYWlsdXJlLgoKW1NldmVyaXR5OiBNZWRp
dW1dCkNhbiByZW1vdmluZyBhbiBleGlzdGluZyB2YWxpZCBlbnRyeSBiZWZvcmUgcmVpbnNlcnRp
bmcgaXQgY29ycnVwdCB0aGUKYWxwaGFiZXRpY2FsIHNvcnQgb3JkZXIgb2YgaGFzaC1jb2xsaWRp
bmcgZW50cmllcyBkdXJpbmcgcmVwbGF5PwoKUHJldmlvdXNseSwgdWJpZnNfdG5jX2FkZF9ubSgp
IHVwZGF0ZWQgYSBtYXRjaGluZyB2YWxpZCBlbnRyeSBpbiBwbGFjZS4KTm93IHViaWZzX3RuY19y
ZW1vdmVfbm0oKSBkZWxldGVzIGl0IG9uIE5BTUVfTUFUQ0hFUyB3aXRob3V0IHJlbW92aW5nIGFu
eQpjb2xsaWRpbmcgZGFuZ2xpbmcgYnJhbmNoLCBhbmQgdGhlIHJlaW5zZXJ0aW9uIGdvZXMgdGhy
b3VnaApmYWxsaWJsZV9yZXNvbHZlX2NvbGxpc2lvbiguLi4sIDEpLgoKV2l0aCBjb2xsaWRpbmcg
ZW50cmllcyBbdmFsaWQgZm9vLCBkYW5nbGluZyBxdXgsIHZhbGlkIHp6el0gd2hlcmUKZm9vIDwg
bW1tIDwgcXV4IDwgenp6LCByZXBsYXlpbmcgYW4gdXBkYXRlIHRvIGZvbyBsZWF2ZXMgW2Rhbmds
aW5nIHF1eCwKdmFsaWQgenp6XS4gIElmIGxvb2t1cF9sZXZlbDBfZGlydHkoKSBsYW5kcyBvbiBx
dXgsIHRoZSByaWdodCBzY2FuIHJlc2V0cwoqbiB0byBxdXggYW5kIHN0b3BzIGF0IHp6eiwgc28g
dG5jX2luc2VydCgpIHBsYWNlcyBuZXcgZm9vIGFmdGVyIHF1eC4KCklmIGVudHJ5IG1tbSBpcyBy
ZXBsYXllZCB3aGlsZSBxdXgncyB1bnN0YWJsZSBjZWxscyByZWFkIGJhY2sgdmFsaWRseSBhcwpx
dXgsIG1tbSBpcyBpbnNlcnRlZCBiZWZvcmUgcXV4OyBvbmNlIHF1eCBpcyByZW1vdmVkLCB0aGUg
VE5DIGlzIGxlZnQKd2l0aCBbbW1tLCBuZXcgZm9vLCB2YWxpZCB6enpdLiAgQWZ0ZXIgcmVwbGF5
LCByZXNvbHZlX2NvbGxpc2lvbigpIHJlbGllcwpvbiBzb3J0ZWQgb3JkZXIgYW5kIGNhbiBmYWls
IHRvIGZpbmQgZm9vIG9yIG1tbSAoLUVOT0VOVCksIGFuZApkYmdfY2hlY2tfdG5jKCkgZmFpbHMg
d2l0aCAtRUlOVkFMLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI3MDEwMjA2MTIwNS40MDQxLTEtend3ZTFmQGdtYWlsLmNvbT9wYXJ0
PTkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
