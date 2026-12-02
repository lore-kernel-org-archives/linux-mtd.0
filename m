Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165D9606A327
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 14:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aGfTmqJv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRNKPd6f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z6t+FzzU4zlMEimJGgaQXDnIF/sBtqwFZEgSmcy9xT0=; b=aGfTmqJvNaATYN92o2uSUh8hJG
	1Yf9BvPxtrBPPHnz4kjSL95qPA7Hpghdw9+L5mCwdj76IbWJypiyEcGv/sWsfZSHVFwav9ickiRRa
	xmXU/Ifjpr/uxqGG8NFVnRuFjDT5ytXwPECTUQ11+54aoqIvpKT54pPO+lETkNyTBKSvhuv2ySEGr
	mXpjcwMIKHDIKvE4po/PM/pDznh8emsFook5+/QklKKPVhqJ/IZyAfrJrzUvh20BHqQTgiLUZTdcg
	Rvhutbk/A0ttmA6czlkZzzhhQx41IWZOjMPFe9+qjklhkot6+1f7kZu19bJR7T+zh4AN/o9/xMAXy
	6VfLkplw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlLF-0000000Bkub-0vxJ;
	Wed, 02 Dec 2026 14:29:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlLD-0000000BkuV-3K5z
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 14:29:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E66861E02;
	Wed,  2 Dec 2026 14:29:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90EFF1F00897;
	Wed,  2 Dec 2026 14:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221790;
	bh=RXFmoMDCAJNcnBlvi/xlqbMqK2QjGoToBq6Ket7lXZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NRNKPd6fxk+jmTaVY6MSqpryHa+Qzct4boIDQdaP+2ON0ua5LjJjs95boXBxxj/u8
	 H3jnBWNSTS2AtG5Y7MjC6iF9MvHQHlF316r3aft87y+XL9Xs7YqUGnMCTXmTQIml+J
	 CXnDIZdkXB5MbgH5NspdwbllI58ZnNrRACyA9JpL8DfszvMPWewsGN+KA/+Sbu080e
	 oREzqpISki85UWaCmFT0ysMrFh2DBTkklDQhTdLcfFJPywWUs0xscs/E9GSNuUv98q
	 KWlfZTuugFmysQrZo/KL+SaMXT/Fmlr9SGCBNP10xIndy3yNvvEQzFfq7E4N6lCmS7
	 iumwE7npXDMkw==
Message-ID: <sashiko-outbox-245962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] jffs2: return -EIO when a decompressor reports
 failure
To: "Karthikeyan KS" <karthiproffesional@gmail.com>, "Richard Weinberger" <richard@nod.at>, "David
 Woodhouse" <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261202142144.6358-1-karthiproffesional@gmail.com>
References: <20261202142144.6358-1-karthiproffesional@gmail.com>
Date: Wed, 02 Dec 2026 14:29:50 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gamZmczI6IGpmZnMyX2Rl
Y29tcHJlc3MoKSBsZWFrcyAtMSAoLUVQRVJNKSBmcm9tCiAgamZmczJfbHpvX2RlY29tcHJlc3Mo
KQpJdCBhbHNvIG5vdGljZWQgMSByZWxhdGVkIHByZS1leGlzdGluZyBpc3N1ZSB0aGlzIHBhdGNo
IGRvZXMgbm90CmludHJvZHVjZToKLSBbQ3JpdGljYWxdIGpmZnMyOiBpZ25vcmVkIHpsaWJfaW5m
bGF0ZSgpIGZhaWx1cmUgaW4KICBqZmZzMl96bGliX2RlY29tcHJlc3MoKSBbMV0KLS0KCmNvbW1p
dCBjYTI5Y2E3M2VjMjA3NmQ0YjFmNTU1Zjg2ZTUyODI2YjNhMTBmOTI1CkF1dGhvcjogS2FydGhp
a2V5YW4gS1MgPGthcnRoaXByb2ZmZXNpb25hbEBnbWFpbC5jb20+CgpqZmZzMjogcmV0dXJuIC1F
SU8gd2hlbiBhIGRlY29tcHJlc3NvciByZXBvcnRzIGZhaWx1cmUKClRoaXMgY29tbWl0IGNvbnZl
cnRzIHBvc2l0aXZlIHJldHVybiB2YWx1ZXMgZnJvbSBKRkZTMiBkZWNvbXByZXNzb3JzIGludG8K
LUVJTyBpbiBqZmZzMl9kZWNvbXByZXNzKCkgc28gY2FsbGVycyByZWNlaXZlIGEgbmVnYXRpdmUg
ZXJybm8gb24KZGVjb21wcmVzc2lvbiBmYWlsdXJlLgoKPiBkaWZmIC0tZ2l0IGEvZnMvamZmczIv
Y29tcHIuYyBiL2ZzL2pmZnMyL2NvbXByLmMKPiBpbmRleCA3NjRmMTlkZWMzZjBmLi5kYTMxN2Vk
M2NjZGJjIDEwMDY0NAo+IC0tLSBhL2ZzL2pmZnMyL2NvbXByLmMKPiArKysgYi9mcy9qZmZzMi9j
b21wci5jCj4gQEAgLTI4OCw2ICsyODgsOCBAQCBpbnQgamZmczJfZGVjb21wcmVzcyhzdHJ1Y3Qg
amZmczJfc2JfaW5mbyAqYywgc3RydWN0IGpmZnMyX2lub2RlX2luZm8gKmYsCj4gIAkJCQl9Cj4g
IAkJCQl0aGlzLT51c2Vjb3VudC0tOwo+ICAJCQkJc3Bpbl91bmxvY2soJmpmZnMyX2NvbXByZXNz
b3JfbGlzdF9sb2NrKTsKPiArCQkJCWlmIChyZXQgPiAwKQo+ICsJCQkJCXJldCA9IC1FSU87Cj4g
IAkJCQlyZXR1cm4gcmV0OwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB0aGlzIGNvbnZlcnQg
YWxsIG5vbi16ZXJvIHJldCB2YWx1ZXMgdG8gLUVJTyBpbnN0ZWFkIG9mIG9ubHkKcmV0ID4gMD8K
CmpmZnMyX2x6b19kZWNvbXByZXNzKCkgcmV0dXJucyBhIGxpdGVyYWwgLTEgb24gZGVjb21wcmVz
c2lvbiBmYWlsdXJlIHJhdGhlcgp0aGFuIGEgbmVnYXRpdmUgZXJybm86Cgpmcy9qZmZzMi9jb21w
cl9sem8uYzpqZmZzMl9sem9fZGVjb21wcmVzcygpIHsKCXJldCA9IGx6bzF4X2RlY29tcHJlc3Nf
c2FmZShkYXRhX2luLCBzcmNsZW4sIGNwYWdlX291dCwgJmRsKTsKCglpZiAocmV0ICE9IExaT19F
X09LIHx8IGRsICE9IGRlc3RsZW4pCgkJcmV0dXJuIC0xOwoKCXJldHVybiAwOwp9CgpMZWF2aW5n
IG5lZ2F0aXZlIHZhbHVlcyB1bmNoYW5nZWQgY2F1c2VzIGEgY29ycnVwdGVkIExaTyBub2RlIHRv
IHByb3BhZ2F0ZQotMSAoLUVQRVJNKSB0aHJvdWdoIGpmZnMyX3JlYWRfZG5vZGUoKSB0byB0aGUg
cGFnZSBjYWNoZSBhbmQgdXNlcnNwYWNlCmluc3RlYWQgb2YgLUVJTy4gIE5vbmUgb2YgdGhlIHJl
Z2lzdGVyZWQgSkZGUzIgZGVjb21wcmVzc29ycyByZXR1cm4gYQptZWFuaW5nZnVsIGVycm5vIGNv
ZGUuCgpbU2V2ZXJpdHk6IENyaXRpY2FsXQpUaGlzIHByb2JsZW0gd2Fzbid0IGludHJvZHVjZWQg
YnkgdGhpcyBwYXRjaCwgYnV0IGpmZnMyX3psaWJfZGVjb21wcmVzcygpCmlnbm9yZXMgemxpYl9p
bmZsYXRlKCkgZXJyb3JzIFsxXSBhbmQgcmV0dXJucyAwIHRvIGpmZnMyX2RlY29tcHJlc3MoKToK
CmZzL2pmZnMyL2NvbXByX3psaWIuYzpqZmZzMl96bGliX2RlY29tcHJlc3MoKSB7CgkuLi4KCXdo
aWxlKChyZXQgPSB6bGliX2luZmxhdGUoJmluZl9zdHJtLCBaX0ZJTklTSCkpID09IFpfT0spCgkJ
OwoJaWYgKHJldCAhPSBaX1NUUkVBTV9FTkQpIHsKCQlwcl9ub3RpY2UoImluZmxhdGUgcmV0dXJu
ZWQgJWRcbiIsIHJldCk7Cgl9Cgl6bGliX2luZmxhdGVFbmQoJmluZl9zdHJtKTsKCW11dGV4X3Vu
bG9jaygmaW5mbGF0ZV9tdXRleCk7CglyZXR1cm4gMDsKfQoKV2hlbiBhIHpsaWIgbm9kZSBwYXNz
ZXMgemxpYl9pbmZsYXRlSW5pdDIoKSBidXQgZmFpbHMgZHVyaW5nCnpsaWJfaW5mbGF0ZSgpLCBq
ZmZzMl9kZWNvbXByZXNzKCkgcmVwb3J0cyBzdWNjZXNzIHRvIGpmZnMyX3JlYWRfZG5vZGUoKSwK
ZXhwb3NpbmcgdW5pbml0aWFsaXplZCBwYWdlIGNhY2hlIG9yIGhlYXAgbWVtb3J5IGFzIHZhbGlk
IGZpbGUgZGF0YSBhbmQKd3JpdGluZyBpdCBiYWNrIHRvIGZsYXNoIGR1cmluZyBnYXJiYWdlIGNv
bGxlY3Rpb24uCgpbMV0gaHR0cHM6Ly9zYXNoaWtvLmRldi8jL2J1Zy9saW51eC00MGQ5NzIwNi0y
NGQxLTQzNTMtODE0Yy1kYTMzMjIzMzRiNDYKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDIxNDIxNDQuNjM1OC0xLWthcnRoaXBy
b2ZmZXNpb25hbEBnbWFpbC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBs
aXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRk
Lwo=
