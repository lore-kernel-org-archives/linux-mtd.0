Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1F3606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 20 Dec 2026 09:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7GhI0ah;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYJSVz8M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FpuC23TMaCsEfGPyNZRJk+bd0YkD/qjeILgstY4034k=; b=d7GhI0ahcS1AbfGNPYwtVWWoSf
	Vydb7PiG6bmnVqL6hi25WdWoLYJA/N0i3NP2E9GHeUNs03+Br0bYqpqpEacJlMCisSaW86khMNuwb
	gOM2aSgeNXgOqrIQVU8utk+ITnC7vx3agbrOcKbEQza6a1TtA5/8/hUqjcu7pHb8QUbjlvyiI94LA
	RDT1GOJiSZxpZK/7aQQafU3qDx9DgziphXvBrX9bLDKKkc9rHt13pncLHJohU04yO0wOcYYyB6T9K
	YM6Gkh6NDGekP93MN4w/6Rq8TIPy/SJTmPi6bluzis/DqR+C1aEhk4//lOY0m51LcBqDZ5hg8NIxI
	7uxcbh3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDRe-00000005xG4-17C8;
	Sun, 20 Dec 2026 09:43:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDRc-00000005xFX-00Mh
	for linux-mtd@lists.infradead.org;
	Sun, 20 Dec 2026 09:43:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEF0F600E6;
	Sun, 20 Dec 2026 09:43:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688B31F000D9;
	Sun, 20 Dec 2026 09:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797759786;
	bh=EB/B/YD0O+cVQgafwPNkMMgof6Adp8naf+VWrq+UpwQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GYJSVz8MXw+cIwg/1lvktCbpMi8ADo+eQZItCXPtzinsDNDy7dUTs+Ydkpg2X7djp
	 DzPxh6CZMdVJ4TESu39xVScxYA5IbdBQHD81ZaI7JIg6DeNHnZlQrbOPXtLJz3cWNa
	 DXMuD2kKtvclKXP9b1MVKo/c3ZJ6ueFD8yfHLDfYL7IWQ0MJ4Swq5FRnhAXfaivDIL
	 yjcTL1o3oEhclx/wcY2MWIJxaggZEo7h3tyBgMGr5Wd8+FbkgmY1s9ZwFRTClUqstk
	 SwBsaDfP9uYqDkznGF2/Sq4BtCwz0xIOS2vMkDdr8/QQ0rnBXV+sgyfUHIpTYlGeY6
	 t96BUp9TA5fQA==
Message-ID: <sashiko-outbox-280231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: toshiba: use NAND_COMMON_TIMING_NS() for
 BENAND ECC status
To: "Ziheng Wei" <zihengw03@163.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261220093324.183232-1-zihengw03@163.com>
References: <20261220093324.183232-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 09:43:06 +0000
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogcmF3bmFuZDog
bWlzc2luZyBOVi1ERFIgMnggYnl0ZSBoYW5kbGluZyBpbiBCRU5BTkQgRUNDCiAgc3RhdHVzIHJl
YWQKLSBbTG93XSBtdGQ6IHJhd25hbmQ6IEZpeGVzIHRyYWlsZXIgY2l0ZXMgY29tbWl0IHByZWRh
dGluZyBOVi1ERFIKICBzdXBwb3J0Ci0tCgpjb21taXQgMDliMWI3YWJiODc1MThmNjVlZTExNDA2
OTZmYjRmM2QyNTdmMmVhMQpBdXRob3I6IFppaGVuZyBXZWkgPHppaGVuZ3cwM0AxNjMuY29tPgoK
PiBtdGQ6IHJhd25hbmQ6IHRvc2hpYmE6IHVzZSBOQU5EX0NPTU1PTl9USU1JTkdfTlMoKSBmb3Ig
QkVOQU5EIEVDQyBzdGF0dXMKPgo+IHRvc2hpYmFfbmFuZF9iZW5hbmRfcmVhZF9lY2NzdGF0dXNf
b3AoKSBwYXNzZXMKPiBQU0VDX1RPX05TRUMoc2RyLT50QURMX21pbikgd2l0aG91dCBjaGVja2lu
ZyB0aGUgcmV0dXJuIHZhbHVlIG9mCj4gbmFuZF9nZXRfc2RyX3RpbWluZ3MoKS4gVGhhdCBoZWxw
ZXIgcmV0dXJucyBFUlJfUFRSKC1FSU5WQUwpIHdoZW4gdGhlCj4gY29uZmlndXJlZCBpbnRlcmZh
Y2UgaXMgbm90IFNEUi4gQmVjYXVzZSBuYW5kX2Nob29zZV9iZXN0X252ZGRyX3RpbWluZ3MoKQo+
IGFsc28gdHJpZXMgTlYtRERSIG1vZGUgMCBmb3Igbm9uLU9ORkkgZGV2aWNlcyBvbiBjb250cm9s
bGVycyB0aGF0IGFjY2VwdAo+IGl0LCBhIEJFTkFORCBFQ0Mgc3RhdHVzIHJlYWQgb24gYW4gTlYt
RERSIGludGVyZmFjZSBkZXJlZmVyZW5jZXMgYW4KPiBFUlJfUFRSLgo+Cj4gVXNlIE5BTkRfQ09N
TU9OX1RJTUlOR19OUyhjb25mLCB0QURMX21pbikgaW5zdGVhZCwgbWF0Y2hpbmcgbmFuZF9iYXNl
LmMsCj4gc28gYm90aCBTRFIgYW5kIE5WLUREUiBpbnRlcmZhY2UgY29uZmlndXJhdGlvbnMgc3Vw
cGx5IHRBRExfbWluIHNhZmVseQo+IHdpdGhvdXQgZmFsbGluZyBiYWNrIHRvIGEgcmVndWxhciBz
dGF0dXMgcmVhZC4KPgo+IEZpeGVzOiBmY2E4ODkyNWQ3NjkgKCJtdGQ6IHJhd25hbmQ6IHRvc2hp
YmE6IFN1cHBvcnQgcmVhZGluZyB0aGUgbnVtYmVyIG9mIGJpdGZsaXBzIGZvciBCRU5BTkQgKEJ1
aWx0LWluIEVDQyBOQU5EKSIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQt
b2ZmLWJ5OiBaaWhlbmcgV2VpIDx6aWhlbmd3MDNAMTYzLmNvbT4KCltTZXZlcml0eTogTG93XQpT
aG91bGQgdGhlIEZpeGVzOiB0YWcgcG9pbnQgdG8gYTllY2M4YzgxNGU5ICgibXRkOiByYXduYW5k
OiBDaG9vc2UgdGhlCmJlc3QgdGltaW5ncywgTlYtRERSIGluY2x1ZGVkIikgaW5zdGVhZD8KCkF0
IGZjYTg4OTI1ZDc2OSAoIm10ZDogcmF3bmFuZDogdG9zaGliYTogU3VwcG9ydCByZWFkaW5nIHRo
ZSBudW1iZXIgb2YKYml0ZmxpcHMgZm9yIEJFTkFORCAoQnVpbHQtaW4gRUNDIE5BTkQpIiksIG9u
bHkgU0RSIGludGVyZmFjZXMgZXhpc3RlZCwKc28gbmFuZF9nZXRfc2RyX3RpbWluZ3MoKSBjb3Vs
ZCBub3QgZmFpbC4KCldpdGggQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcsIGNpdGluZyBmY2E4
ODkyNWQ3NjkgdGFyZ2V0cyBvbGRlciBzdGFibGUKdHJlZXMgdGhhdCBsYWNrIE5BTkRfQ09NTU9O
X1RJTUlOR19OUygpIGZyb20gZDdhNzczZTg4MTJiICgibXRkOiByYXduYW5kOgpBY2Nlc3MgU0RS
IGFuZCBOVi1ERFIgdGltaW5ncyB0aHJvdWdoIGEgY29tbW9uIG1hY3JvIikuCgo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5kX3Rvc2hpYmEuYyBiL2RyaXZlcnMvbXRkL25h
bmQvcmF3L25hbmRfdG9zaGliYS5jCj4gaW5kZXggMzIwNjJiMjZhMWY2Yy4uMGE0NzAyMThjZWVk
MyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5kX3Rvc2hpYmEuYwo+ICsr
KyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L25hbmRfdG9zaGliYS5jCj4gQEAgLTMyLDExICszMiwx
MSBAQCBzdGF0aWMgaW50IHRvc2hpYmFfbmFuZF9iZW5hbmRfcmVhZF9lY2NzdGF0dXNfb3Aoc3Ry
dWN0IG5hbmRfY2hpcCAqY2hpcCwKPiAgCXU4ICplY2Nfc3RhdHVzID0gYnVmOwo+ICAKPiAgCWlm
IChuYW5kX2hhc19leGVjX29wKGNoaXApKSB7Cj4gLQkJY29uc3Qgc3RydWN0IG5hbmRfc2RyX3Rp
bWluZ3MgKnNkciA9Cj4gLQkJCW5hbmRfZ2V0X3Nkcl90aW1pbmdzKG5hbmRfZ2V0X2ludGVyZmFj
ZV9jb25maWcoY2hpcCkpOwo+ICsJCWNvbnN0IHN0cnVjdCBuYW5kX2ludGVyZmFjZV9jb25maWcg
KmNvbmYgPQo+ICsJCQluYW5kX2dldF9pbnRlcmZhY2VfY29uZmlnKGNoaXApOwo+ICAJCXN0cnVj
dCBuYW5kX29wX2luc3RyIGluc3Ryc1tdID0gewo+ICAJCQlOQU5EX09QX0NNRChUT1NISUJBX05B
TkRfQ01EX0VDQ19TVEFUVVNfUkVBRCwKPiAtCQkJCSAgICBQU0VDX1RPX05TRUMoc2RyLT50QURM
X21pbikpLAo+ICsJCQkJICAgIE5BTkRfQ09NTU9OX1RJTUlOR19OUyhjb25mLCB0QURMX21pbikp
LAo+ICAJCQlOQU5EX09QXzhCSVRfREFUQV9JTihjaGlwLT5lY2Muc3RlcHMsIGVjY19zdGF0dXMs
IDApLAo+ICAJCX07Cj4gIAkJc3RydWN0IG5hbmRfb3BlcmF0aW9uIG9wID0gTkFORF9PUEVSQVRJ
T04oY2hpcC0+Y3VyX2NzLCBpbnN0cnMpOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgTkFORF9P
UF84QklUX0RBVEFfSU4oKSBjb3JydXB0IGVjY19zdGF0dXNbXSB3aGVuIHRoaXMgcnVucyBvbiBh
bgpOVi1ERFIgaW50ZXJmYWNlPwoKSW4gTlYtRERSIG1vZGUsIDgtYml0IHN0YXR1cyByZWFkcyB3
aXRoIGZvcmNlXzhiaXQgcmVjZWl2ZSBldmVyeSBieXRlCnR3aWNlLCBvbmNlIHBlciBjbG9jayBl
ZGdlLiAgSGVscGVycyBpbiBuYW5kX2Jhc2UuYyBzdWNoIGFzCm5hbmRfc3RhdHVzX29wKCkgY2hl
Y2sgbmFuZF9pbnRlcmZhY2VfaXNfbnZkZHIoY29uZiksIHJlYWQgMnggdGhlIGxlbmd0aAppbnRv
IGEgdGVtcG9yYXJ5IGJ1ZmZlciwgYW5kIGNvcHkgZXZlcnkgZXZlbiBieXRlIGJhY2suCgpXaXRo
b3V0IHRoYXQgaGFuZGxpbmcsIGVjY19zdGF0dXNbXSBvbmx5IGNhcHR1cmVzIHRoZSBmaXJzdCBo
YWxmIG9mIHRoZQpzZWN0b3JzIGR1cGxpY2F0ZWQuICB0b3NoaWJhX25hbmRfYmVuYW5kX2VjY3N0
YXR1cygpIHRoZW4gZG91YmxlLWNvdW50cwpiaXRmbGlwcyBmb3IgdGhlIGZpcnN0IGhhbGYgb2Yg
dGhlIHBhZ2UgYW5kIHNpbGVudGx5IG1pc3NlcyBFQ0Mgc3RhdHVzLAppbmNsdWRpbmcgdW5jb3Jy
ZWN0YWJsZSBlcnJvcnMsIGZvciB0aGUgc2Vjb25kIGhhbGYuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIwMDkzMzI0LjE4MzIz
Mi0xLXppaGVuZ3cwM0AxNjMuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
