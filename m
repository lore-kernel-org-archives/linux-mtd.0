Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B55606A333
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 10:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YKAAXMED;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U++Em+gZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cg15PezVv8q9BhThekbcyhIg0bBPj+lyba0i2nLKnp0=; b=YKAAXMEDKBTJgynBn22zFHCnaT
	dI0gnWKZLGmptEzHuI6//wQGiLtcwAjRc90frY+B0RX8ebI1pRm/ro0gFzbMq/f4YSFZQTcCSjQjO
	BmSFRBslmaTuJlLR6fSQwIjhiNaxJPH+82gGSP+FYlchT5hDXp1L2m90XKL/a6419OK99Evn3TNSj
	SGzhQllyob/p1/yC8/xK40STU07yaMuyBiW1jpa4SppBNPRUn/z8m76zQsaOunjeLdLs2Nt9IKPef
	VM7BGUAU4pKgJ8iYLOshuMiNXXRBuwLITiXjOacY7libE3qpKDzCKp/JYf7MOxdVrIpgaUQ2/srbp
	NEZuZSrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQh0-000000000AP-2K5W;
	Fri, 04 Dec 2026 10:39:06 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQgu-0000000009P-0Fio
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 10:39:02 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5EBB04E41885;
	Fri,  4 Dec 2026 10:38:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 338D1603C4;
	Fri,  4 Dec 2026 10:38:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF87C11EA1821;
	Fri, 04 Dec 2026 11:38:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796380735; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fXBV59PnQmqRx9df/GpSeN6f+XQ63upta15GI7KHzyo=;
	b=U++Em+gZf96/WoUusMnWaW+tQkl3cmiqcsXe5wnOqDfU6XawVBheL7ps58ZmHLteTfli/l
	5hKf4gQOybBAPJLtg20KYopK7J2vg5xfviI7xDWItFMuSzRmT9dOMXeWUCnu1vegStlxGB
	a+gDOy/CXii3HWiiQFxG15Ibs80IH0szC8fFPaKfaL6OdA5oJTIguzD4uqS/M9AqVl3Slq
	MU1mjOhBjl20eKtyhGtf+0r9BEBZ/XqFb/7gjIHhKe/ulW9AaXfFNbcrowhalVLpRt8L7w
	GOB+sVgLanhG4P9bNj0Zgos1FPvROjz8J3I24gfPVa1rpHGIX9zN+tEou1lJ1g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mtd: mtdpart: fix overflow check for partition offset
 and size
In-Reply-To: <20261203235309.56663-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Fri, 4 Dec 2026 07:53:09 +0800")
References: <87se0ek7jo.fsf@bootlin.com>
	<20261203235309.56663-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 11:38:50 +0100
Message-ID: <87v759gwjp.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_023900_261425_30C00625 
X-CRM114-Status: GOOD (  24.12  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDQvMTIvMjAyNiBhdCAwNzo1MzowOSArMDgsIEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Bl
bmcuY29tPiB3cm90ZToKCj4gSGkgTWlxdWVsLAo+Cj4gVGhhbmtzIGZvciB0aGUgcmV2aWV3Lgo+
Cj4gVGhlIG1vcmUgY29udmluY2luZyBwcm9ibGVtIGluIHRoaXMgY2hlY2sgaXMgZnVuY3Rpb25h
bCBhbmQKPiBpbmRlcGVuZGVudCBvZiB0aGUgb3ZlcmZsb3csIHNvIEkgc2hvdWxkIGhhdmUgbGVk
IHdpdGggaXQuCj4KPiBDb21taXQgOWUzMzA3YTE2OTUzICgibXRkOiBBZGQgc3VwcG9ydCBmb3Ig
ZW11bGF0ZWQgU0xDIG1vZGUgb24gTUxDCj4gTkFORHMiKSBjb252ZXJ0ZWQgdGhlIG9mZnNldCBj
aGVjaywgdGhlIE1URFBBUlRfU0laX0ZVTEwgY2FzZSwgdGhlCj4gTVREUEFSVF9PRlNfUkVUQUlO
IGNhc2UgYW5kIHRoZSB0cnVuY2F0aW9uIGl0c2VsZiB0byBwYXJlbnRfc2l6ZSwgYnV0Cj4gbGVm
dCB0aGlzIGNvbmRpdGlvbiBjb21wYXJpbmcgYWdhaW5zdCBwYXJlbnQtPnNpemUuICBGb3IgYSBw
YXJlbnQgd2l0aAo+IE1URF9TTENfT05fTUxDX0VNVUxBVElPTiBzZXQsIGFkZF9tdGRfZGV2aWNl
KCkgc2NhbGVzIHBhcmVudC0+c2l6ZQo+IGRvd24gd2hpbGUgcGFyZW50LT5wYXJ0LnNpemUga2Vl
cHMgdGhlIHVuc2NhbGVkIHNpemUgKHRoZSBkaXN0aW5jdGlvbgo+IGlzIGRvY3VtZW50ZWQgaW4g
c3RydWN0IG10ZF9wYXJ0KS4gIFRoZSBjaGVjayB0aGVuIGNvbXBhcmVzIHRoZQo+IGNoaWxkJ3Mg
dW5zY2FsZWQgc2l6ZSBhZ2FpbnN0IHRoZSBwYXJlbnQncyBzY2FsZWQgc2l6ZSwgc28gaXQgY2Fu
Cj4gZmlyZSBmb3IgYSBzdWItcGFydGl0aW9uIHRoYXQgZml0czsgYW5kIHNpbmNlIHRoZSB0cnVu
Y2F0aW9uIGFzc2lnbnMKPiBwYXJlbnRfc2l6ZSAtIG9mZnNldCwgYSBzaXplIHNtYWxsZXIgdGhh
biB0aGUgcmVtYWluaW5nIHNwYWNlIGlzCj4gaW5jcmVhc2VkIHRvIGl0Lgo+Cj4gSSByZXByb2R1
Y2VkIHRoaXMgb24gdjcuNC1yYzUgd2l0aCBhIGRlYnVnLW9ubHkgaGFybmVzczogYSBmYWtlIE1M
Qwo+IG1hc3RlciB3aXRoIGEgMjU2IEtpQiBlcmFzZWJsb2NrIGFuZCB0d28gcGFpcmluZyBncm91
cHMuICBBbGwgc2l6ZXMKPiBiZWxvdyBhcmUgZXJhc2VibG9jay1hbGlnbmVkLgo+Cj4gICBwYXJl
bnQ6IHBhcnQuc2l6ZSA9IDB4MTAwMDAwLCBzY2FsZWQgbXRkLT5zaXplID0gMHg4MDAwMAo+ICAg
Y2hpbGQ6ICBvZmZzZXQgPSAwLCBzaXplID0gMHhjMDAwMCAoZml0cyB0aGUgdW5zY2FsZWQgZXh0
ZW50OyBhZnRlcgo+ICAgICAgICAgICBzY2FsaW5nIGl0IGlzIGFsc28gd2l0aGluIHRoZSBwYXJl
bnQncyB2aXNpYmxlIHNpemUpCj4KPiAgIGJhc2VsaW5lOiAgbXRkOiBwYXJ0aXRpb24gImVtdS1j
aGlsZCIgZXh0ZW5kcyBiZXlvbmQgdGhlIGVuZCBvZgo+ICAgICAgICAgICAgICBkZXZpY2UgImVt
dS1wYXJlbnQiIC0tIHNpemUgdHJ1bmNhdGVkIHRvIDB4MTAwMDAwCj4gICAgICAgICAgICAgIChw
YXJ0LnNpemUgMHhjMDAwMCAtPiAweDEwMDAwMCwgaW5jcmVhc2VkLCBub3QgdHJ1bmNhdGVkKQo+
ICAgcGF0Y2hlZDogICBubyB0cnVuY2F0aW9uLCAweGMwMDAwIGtlcHQKPgo+IFNvIHRoZSBtaXNj
b21wYXJpc29uIGlzIGEgY29uc2VxdWVuY2Ugb2YgbWl4aW5nIHRoZSBzY2FsZWQgYW5kCj4gdW5z
Y2FsZWQgc2l6ZSBkb21haW5zLCByZWFjaGFibGUgd2l0aCBvcmRpbmFyeSBzbGMtbW9kZSBwYXJ0
aXRpb24KPiB0YWJsZXMsIG5vdCB3aXRoIGV4dHJlbWUgdmFsdWVzLgo+Cj4gVGhlIG9yaWdpbmFs
IG92ZXJmbG93IGNhc2UgaXMgcmVwcm9kdWNpYmxlIHRvbywgYWRtaXR0ZWRseSBmcm9tIGEKPiBj
b3JydXB0ZWQgZGVzY3JpcHRpb24gcmF0aGVyIHRoYW4gYSB0eXBpY2FsIG9uZTogb24gYSAxMiBN
aUIgcGFyZW50LAo+IGEgY2hpbGQgYXQgb2Zmc2V0IDB4MTAwIHdpdGggc2l6ZSAweGZmZmZmZmZm
ZmZmZmZmODAgd3JhcHMgdGhlIHN1bQo+IHRvIDB4ODAsIGJ5cGFzc2VzIHRoZSBjbGFtcCwgYW5k
IGlzIHJlZ2lzdGVyZWQgd2l0aCB0aGF0IHNpemUKPiAoL3Byb2MvbXRkIHNob3dzIGZmZmZmZmZm
ZmZmZmZmODApOyB0aGUgcGF0Y2hlZCBjaGVjayB0cnVuY2F0ZXMgaXQgdG8KPiB0aGUgcmVtYWlu
aW5nIDB4YmZmZjAwLgoKVGhhdCBpcyBub3QgYSBjYXNlIHdlIG5lZWQgdG8gcHJvdGVjdCBhZ2Fp
bnN0LiBEVCBhbmQgY21kbGluZSBpcyByZXB1dGVkCmNvcnJlY3QuIEdhcmJhZ2UgaW4sIGdhcmJh
Z2Ugb3V0LgoKPiBDb21wYXJpbmcgYWdhaW5zdCBwYXJlbnRfc2l6ZSAtIG9mZnNldCBrZWVwcyB0
aGUgY2hlY2sgaW4gdGhlIGRvbWFpbgo+IHRoZSByZXN0IG9mIGFsbG9jYXRlX3BhcnRpdGlvbigp
IGFkb3B0ZWQgaW4gOWUzMzA3YTE2OTUzLCBhbmQgYm91bmRzCj4gdGhlIG92ZXJmbG93IG9uIHRv
cC4gIElmIHlvdSBhZ3JlZSB0aGUgU0xDIGNhc2UgaXMgd29ydGggZml4aW5nLCBJCj4gY2FuIHJl
c3BpbiB3aXRoIHRoZSBjb21taXQgbWVzc2FnZSBmb2N1c2VkIG9uIGl0IGFuZCB0aGUgRml4ZXMg
dGFnCj4gcG9pbnRpbmcgYXQgOWUzMzA3YTE2OTUzLgoKWW91IGNhbiB1cGRhdGUgdGhlIGNvbW1p
dCBsb2csIGFzIEkgc2FpZCwgdGhlIGZpeCBpcyBub3QgaW52YXNpdmUgc28KdGhhdCdzIGZpbmUs
IGJ1dCBJJ20gc3RpbGwgbm90IGNvbnZpbmNlZCBpdCBjYW4gYmUgdXNlZnVsIGluCnJlYWxpdHku
IFBsZWFzZSBsb3dlciB0aGUgZHJhbWF0aWNhbCB0b25lIG9mIHlvdXIgY29tbWl0IGxvZyB0byBt
ZW50aW9uCnRoYXQgdGhpcyBpcyBwdXJlIGluLWRlcHRoIHByb3RlY3Rpb24uCgpUaGFua3MsCk1p
cXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
