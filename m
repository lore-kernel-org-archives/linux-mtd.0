Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FD6606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 08:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1M/+TZ9C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiXmRTIY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D0rrScEE5cZzWc+A02ywxPtnb+nnlpPjp1L0Zo4Zymw=; b=1M/+TZ9C7AK9MD/1u4Z/rKHEwV
	M68EzvtrUL5F1v6kma6AQLnvcX0rMaFH2adUcxA2qkgDxa+4Ed/ytByJe6AZ9CU0cfzdItj1vRcHT
	G01ccVPzdN5Li1boCEoQBRrHNeV7HlRJjzvZer9BCH5a5Pyr9+GuytnzFryZ5KQiGfosYBR0N2hvS
	DVsnGnnh5ZrHKqwiXDWaaXWgViCtP+ak6ygayzRBntJStyhjb7uHKIQkpFlaSUhv0HLRQDAkp0tD7
	6l7L55+kHzANYuQEC7kN3sbbV9GVi2edMhoO3cVy9zHVaoNi4cPb27qIa4UYBWAyi/+LD1dw0cFtO
	X8vRuyKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSDY-00000003a2P-3fJ4;
	Tue, 29 Dec 2026 08:06:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSDX-00000003a2J-3rSH
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 08:05:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D5BE40552;
	Tue, 29 Dec 2026 08:05:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2F11F000DB;
	Tue, 29 Dec 2026 08:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531559;
	bh=RIj3T9qFpuvJfnwF0DCtgwnzWPwDnyG21fqM2Wssvrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiXmRTIYSwNzNrNakM2IMIvq2n6YM4Clwp43LoT3LBYnccTjJuj7uCwVGK1SSIX//
	 bWEjvp+4S5XaaQ6n8K4JGYYktr8xlwcvYkK4jS8r/KZj3jTXv0fUp7his6BYkKB5Qd
	 GSMvRhnPZPx5YqoTzW8Dt39OssThk6vWjPT6oFSEvkp26GKhAAsdyt59W3zJJiF5qU
	 voB5sIxeLQdWLq8+YeTBvEGSdFcoqI6gatH8fy/PdMTolngONo1K83SKDCiXM+xmCZ
	 DP8fNdeT38SGeKI9pIN2gU9e8osPGqwXaLsBYCdgpKqEifCDZMDqS4A+Qj7PS7w2LQ
	 K/DjmvpX9rbjg==
Message-ID: <sashiko-outbox-291271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mtd: spi-nor: Reset flash device on resume
To: "Srikanth Boyapally" <srikanth.boyapally@amd.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, michal.simek@amd.com, git@amd.com, "Sai
 Krishna Potthuri" <sai.krishna.potthuri@amd.com>
In-Reply-To: <20261229-ospi_reset_v2-v3-2-da68eb241b3d@amd.com>
References: <20261229-ospi_reset_v2-v3-0-da68eb241b3d@amd.com>
 <20261229-ospi_reset_v2-v3-2-da68eb241b3d@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 08:05:58 +0000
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogc3BpLW5vcjogdW5j
b25kaXRpb25hbCA0QiBtb2RlIGVudHJ5IGluIHNwaV9ub3JfcmVzdW1lKCkKLS0KCmNvbW1pdCA1
ZWM1MGFhMTRiOGQ3YWE2NGQ0MDhkZDk1Yjc0ZTk4ZTU1OGM5ZmY5CkF1dGhvcjogU2FpIEtyaXNo
bmEgUG90dGh1cmkgPHNhaS5rcmlzaG5hLnBvdHRodXJpQGFtZC5jb20+CgptdGQ6IHNwaS1ub3I6
IFJlc2V0IGZsYXNoIGRldmljZSBvbiByZXN1bWUKClRoaXMgY29tbWl0IHJlc2V0cyB0aGUgU1BJ
IE5PUiBmbGFzaCBkdXJpbmcgc3BpX25vcl9yZXN1bWUoKSB3aGVuIGEgcmVzZXQKR1BJTyBpcyBw
cmVzZW50LCBhbmQgcmUtZW50ZXJzIDQtYnl0ZSBhZGRyZXNzIG1vZGUgYmVmb3JlIGNhbGxpbmcK
c3BpX25vcl9pbml0KCkgaWYgYWRkcl9tb2RlX25ieXRlcyBpcyA0LgoKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvc3BpLW5vci9jb3JlLmMgYi9kcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYwo+
IGluZGV4IDhiZjAwNGEzOGM1ZTUuLjI5N2I4ZDkxYjk4MzIgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9tdGQvc3BpLW5vci9jb3JlLmMKPiArKysgYi9kcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYwoK
WyAuLi4gXQoKPiBAQCAtMzI1NCw2ICszMjU3LDI2IEBAIHN0YXRpYyB2b2lkIHNwaV9ub3JfcmVz
dW1lKHN0cnVjdCBtdGRfaW5mbyAqbXRkKQo+ICAJc3RydWN0IGRldmljZSAqZGV2ID0gbm9yLT5k
ZXY7Cj4gIAlpbnQgcmV0Owo+ICAKPiArCS8qCj4gKwkgKiBSZXNldCB0aGUgZmxhc2ggdG8gYSBr
bm93biBzdGF0ZSBiZWZvcmUgcmVpbml0aWFsaXppbmcgaXQuIFRoZSByZXNldAo+ICsJICogcmV0
dXJucyB0aGUgZmxhc2ggdG8gaXRzIHBvd2VyLW9uIGFkZHJlc3MgbW9kZSwgd2hpY2ggaXMgMy1i
eXRlCj4gKwkgKiBhZGRyZXNzaW5nIHVubGVzcyBjb25maWd1cmVkIG90aGVyd2lzZSBpbiBub24t
dm9sYXRpbGUgbWVtb3J5Lgo+ICsJICogUmUtZW50ZXIgNC1ieXRlIGFkZHJlc3MgbW9kZSBpZiBp
dCB3YXMgaW4gdXNlLCBzbyB0aGF0IHRoZSBmbGFzaAo+ICsJICogbWF0Y2hlcyB0aGUgY2FjaGVk
IGFkZHJlc3MgbW9kZSB1c2VkIGJ5IHNwaV9ub3JfaW5pdCgpLgo+ICsJICovCj4gKwlpZiAobm9y
LT5yZXNldCkgewo+ICsJCXNwaV9ub3JfaHdfcmVzZXQobm9yKTsKPiArCj4gKwkJaWYgKG5vci0+
cGFyYW1zLT5hZGRyX21vZGVfbmJ5dGVzID09IDQpIHsKPiArCQkJcmV0ID0gc3BpX25vcl9zZXRf
NGJ5dGVfYWRkcl9tb2RlKG5vciwgdHJ1ZSk7Cj4gKwkJCWlmIChyZXQpIHsKPiArCQkJCWRldl9l
cnIoZGV2LCAiZmFpbGVkIHRvIGVudGVyIDQtYnl0ZSBhZGRyZXNzIG1vZGU6ICVkXG4iLAo+ICsJ
CQkJCXJldCk7Cj4gKwkJCQlyZXR1cm47Cj4gKwkJCX0KPiArCQl9Cj4gKwl9CgpbU2V2ZXJpdHk6
IEhpZ2hdCkNhbiBjYWxsaW5nIHNwaV9ub3Jfc2V0XzRieXRlX2FkZHJfbW9kZSgpIHVuY29uZGl0
aW9uYWxseSBoZXJlIHNlbmQgYW4KdW5zdXBwb3J0ZWQgY29tbWFuZCB0byA0LWJ5dGUtb25seSBm
bGFzaGVzIGFuZCBza2lwIHNwaV9ub3JfaW5pdCgpIG9uCnJlc3VtZT8KCnNwaV9ub3JfcGFyc2Vf
YmZwdCgpIHNldHMgYWRkcl9tb2RlX25ieXRlcyA9IDQgZm9yIGZsYXNoZXMgYWR2ZXJ0aXNpbmcK
QkZQVF9EV09SRDFfQUREUkVTU19CWVRFU180X09OTFksIHdoaWxlIHNwaV9ub3JfbGF0ZV9pbml0
X3BhcmFtcygpIGZhbGxzCmJhY2sgdG8gc3BpX25vcl9zZXRfNGJ5dGVfYWRkcl9tb2RlX2Jyd3Ig
KG9yIGEgbWFudWZhY3R1cmVyIGhvb2sgaW5zdGFsbHMKRU40QikuCgpVbmxpa2Ugc3BpX25vcl9p
bml0KCksIHdoaWNoIGd1YXJkcyB0aGlzIGNhbGwgd2l0aCBTTk9SX1BST1RPXzhfOF84X0RUUiBh
bmQKU05PUl9GXzRCX09QQ09ERVMsIHNwaV9ub3JfcmVzdW1lKCkgbm93IGlzc3VlcyB0aGF0IGZh
bGxiYWNrIGNvbW1hbmQgb24KZXZlcnkgcmVzdW1lLiAgQW55IGVycm9yIG90aGVyIHRoYW4gLUVP
UE5PVFNVUFAgcmV0dXJucyBlYXJseSBhbmQgc2tpcHMKc3BpX25vcl9pbml0KCksIGxlYXZpbmcg
T2N0YWwgRFRSLCBRdWFkIEkvTywgYW5kIHdyaXRlIHByb3RlY3Rpb24gdW5zZXQuCgpDeXByZXNz
IGZsYXNoZXMgY29uZmlndXJlZCBpbiBub24tdm9sYXRpbGUgNC1ieXRlIG1vZGUgYWxzbyBzZXQK
YWRkcl9tb2RlX25ieXRlcyA9IDQgaW4gY3lwcmVzc19ub3Jfc2V0X2FkZHJfbW9kZV9uYnl0ZXMo
KSBhbmQgYWxyZWFkeSBib290CmludG8gNC1ieXRlIG1vZGUgYWZ0ZXIgYSBoYXJkd2FyZSByZXNl
dCwgc28gdGhpcyBzZW5kcyBhbiB1bm5lY2Vzc2FyeSBFTjRCCmNvbW1hbmQgYW5kIHRyaWdnZXJz
IFdBUk5fT05DRSBpZiBTTk9SX0ZfQlJPS0VOX1JFU0VUIGlzIHNldC4KCkZvciBzdGF0ZWZ1bCBm
bGFzaGVzIHdpdGhvdXQgU05PUl9GXzRCX09QQ09ERVMgYW5kIG5vdCBpbiA4RC04RC04RCBtb2Rl
LApzcGlfbm9yX2luaXQoKSBhbHJlYWR5IGNhbGxzIHNwaV9ub3Jfc2V0XzRieXRlX2FkZHJfbW9k
ZShub3IsIHRydWUpLCBzbwp0aGlzIGludm9rZXMgaXQgdHdpY2UgcGVyIHJlc3VtZS4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
Mjktb3NwaV9yZXNldF92Mi12My0wLWRhNjhlYjI0MWIzZEBhbWQuY29tP3BhcnQ9MgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
