Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4DB606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OENGRVFP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmmhKqjR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/ZPaM/mlNjD5sGGpEOtNg+3RQlOpovBrrZRogT2N3hY=; b=OENGRVFPHB1kK0wqlUxVNnjhWR
	SWLJSZbwixPZGRQ/hekGLxRN5y9ZMFx8fJ79JM8gOd/S0GNEBwFobYYBq0gNxa5rkgyOcz31Ue42K
	+OCFy1NtAeftIi3Ba6h28Z9J+3cWteXM6cwXt8TQujV+gEoB2LvZSyq/QVG2UsZanDoORMJiJXnWQ
	6dU1/EKRuMxyWNOUhuopAHJUkWI033/aMSbV1UBV1hUD3dUfeVw9KOAWiDeaPDq46EXidHCF57A7o
	qTEXHxQt9xdCZhc0JFT4+C2vI9P/s4PkM/sWtkakd4v0UsywqvETl/aEWeDByX3nwUhGAHj6Bv5vd
	QCauN2nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU2S-00000004uPI-2zRk;
	Mon, 07 Dec 2026 08:25:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU2Q-00000004uOB-3IJq
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:25:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3230943D98;
	Mon,  7 Dec 2026 08:25:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17C11F00936;
	Mon,  7 Dec 2026 08:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631934;
	bh=xCm4Fy2VkZaMkFag8eGy2mkviewYG5GX5Nj7rU8UxOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmmhKqjROnlCN7JMBaBw8X+ye1Riv9goI1am8+2HZ0kXWDPSSAIbOhK2Fn0Dsj/0F
	 D5hoa3EAHAL1aKbTUUGLMTrcH9ZgombJXGroDGp0mHYzFstEiemJks52RQGpnU8Hai
	 E97/WaRfYW+xLOo3rBTWUr+203bgBsZD0IUlZ1oGmEzHiUkKFY11uiU4IMlGF5WdHi
	 u7xIdanlKG8WQFb53kY/RHPe3J2+ncqabWIbdoFThbn8yeFW40zv6X+J+BGWqTqqq2
	 X4IZgUyiyYHQHI3DgaMF/0gSCLOBEiOuxbvB1LNDfyFWXf6lOApSX5bR5efB4w8XWp
	 60d/6pUSB8ELw==
Message-ID: <sashiko-outbox-253560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261207-b4-cs7542-nand-v10-2-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
 <20261207-b4-cs7542-nand-v10-2-cf1eeb051708@gmail.com>
Date: Mon, 07 Dec 2026 08:25:33 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBt
dGQ6IGNzNzU0Mi1uYW5kIGNsYWltcyBzaGFyZWQgbXVsdGktaW50ZXJmYWNlCiAgZmxhc2ggY29u
dHJvbGxlcgotIFtMb3ddIGR0LWJpbmRpbmdzOiBtdGQ6IGNvcnRpbmEsY3M3NTQyLW5hbmQgb21p
dHMgaGFyZHdhcmUgRE1BCiAgcHJvcGVydGllcwotLQoKY29tbWl0IDEzOTQ1ODA2NWYyYjFmMzRh
ODA3ZDg3MTI5NWUwZTBkMDg5YThhODYKQXV0aG9yOiBGaWwgRHVuc2t5IDxmaWxpcHAuZHVuc2t5
QGdtYWlsLmNvbT4KCmR0LWJpbmRpbmdzOiBtdGQ6IEFkZCBDb3J0aW5hIENTNzU0MiBOQU5EIGNv
bnRyb2xsZXIKClRoaXMgY29tbWl0IGFkZHMgYSBEZXZpY2V0cmVlIGJpbmRpbmcgc2NoZW1hIGZv
ciB0aGUgQ29ydGluYSBTeXN0ZW1zCkNTNzU0MiBmbGFzaCBjb250cm9sbGVyIGNvbmZpZ3VyZWQg
aW4gTkFORCBtb2RlLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL210ZC9jb3J0aW5hLGNzNzU0Mi1uYW5kLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvbXRkL2NvcnRpbmEsY3M3NTQyLW5hbmQueWFtbAo+IG5ldyBmaWxlIG1v
ZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uNTUyNTIxYzM2NjQ0MAo+IC0tLSAvZGV2
L251bGwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbXRkL2NvcnRp
bmEsY3M3NTQyLW5hbmQueWFtbAo+IEBAIC0wLDAgKzEsOTAgQEAKClsgLi4uIF0KCj4gK2Rlc2Ny
aXB0aW9uOgo+ICsgIFRoZSBDUzc1NDIgZmxhc2ggY29udHJvbGxlciBvbiB0aGUgQVhJIHBlcmlw
aGVyYWwgYnVzIGNhbiBiZSBjb25maWd1cmVkCj4gKyAgZm9yIE5BTkQsIHBhcmFsbGVsIE5PUiBv
ciBzZXJpYWwgZmxhc2guIFRoaXMgYmluZGluZyBkZXNjcmliZXMgdGhlIGJsb2NrCj4gKyAgY29u
ZmlndXJlZCBmb3IgTkFORC4gSW4gdGhpcyBtb2RlIGl0IGhhcyB0d28gY2hpcCBzZWxlY3RzIGFu
ZCBzdXBwb3J0cwo+ICsgIDgtYml0IGFuZCAxNi1iaXQgZGV2aWNlcywgcHJvZ3JhbW1lZCBJL08s
IGhhcmR3YXJlIEhhbW1pbmcgRUNDIHdpdGgKPiArICAyNTYtYnl0ZSBvciA1MTItYnl0ZSBzdGVw
cywgYW5kIGhhcmR3YXJlIEJDSCBFQ0MuIFRoZSBjb250cm9sbGVyIHJlZ2lzdGVycwo+ICsgIHNl
bGVjdCB0aGUgYmFuayBleHBvc2VkIGluIHRoZSBkYXRhIGFwZXJ0dXJlLiBUaGUgZmxhc2ggY29u
dHJvbGxlciBhbHNvCj4gKyAgaGFzIGFjY2VzcyB0byB0aGUgc2hhcmVkIFNTUCBETUEgZW5naW5l
LgoKW1NldmVyaXR5OiBMb3ddCkFzIHJlcG9ydGVkIGJ5IE1pcXVlbCBSYXluYWwgb24gdjIgWzFd
LCBzaG91bGQgdGhpcyBiaW5kaW5nIGFsc28gZGVzY3JpYmUKdGhlIGhhcmR3YXJlIGNvbm5lY3Rp
b24gdG8gdGhlIHNoYXJlZCBTU1AgRE1BIGVuZ2luZSwgZm9yIGV4YW1wbGUgd2l0aApvcHRpb25h
bCBkbWFzIGFuZCBkbWEtbmFtZXMgcHJvcGVydGllcz8KCkJlY2F1c2UgdW5ldmFsdWF0ZWRQcm9w
ZXJ0aWVzOiBmYWxzZSBpcyBzZXQgYmVsb3csIGFueSBkZXZpY2UgdHJlZSB0aGF0CmRlc2NyaWJl
cyB0aGUgRE1BIGNvbm5lY3Rpb24gd2lsbCBmYWlsIGR0YnNfY2hlY2suICBCaW5kaW5ncyBzaG91
bGQKZGVzY3JpYmUgYWxsIHdpcmVkIGhhcmR3YXJlIHJlc291cmNlcyBldmVuIGlmIGEgZHJpdmVy
IG9ubHkgdXNlcyBwcm9ncmFtbWVkCkkvTywgb3IgZXhwbGFpbiB3aHkgbm8gRFQgcHJvcGVydHkg
aXMgbmVlZGVkIGZvciB0aGUgU1NQIERNQSBlbmdpbmUuCgo+ICsKPiArYWxsT2Y6Cj4gKyAgLSAk
cmVmOiBuYW5kLWNvbnRyb2xsZXIueWFtbCMKPiArCj4gK3Byb3BlcnRpZXM6Cj4gKyAgY29tcGF0
aWJsZToKPiArICAgIGNvbnN0OiBjb3J0aW5hLGNzNzU0Mi1uYW5kCj4gKwo+ICsgIHJlZzoKPiAr
ICAgIGl0ZW1zOgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBGbGFzaCBjb250cm9sbGVyIHJlZ2lz
dGVycwo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBCYW5rZWQgTkFORCBkYXRhIGFwZXJ0dXJlCgpb
IC4uLiBdCgo+ICsgIGludGVycnVwdHM6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsgICAgZGVzY3Jp
cHRpb246IEZsYXNoIGNvbnRyb2xsZXIgaW50ZXJydXB0Cj4gKwo+ICsgIHJlc2V0czoKPiArICAg
IG1heEl0ZW1zOiAxCj4gKyAgICBkZXNjcmlwdGlvbjogUmVzZXQgc2hhcmVkIGJ5IHRoZSBOQU5E
LCBwYXJhbGxlbCBOT1IgYW5kIHNlcmlhbCBmbGFzaAo+ICsgICAgICBpbnRlcmZhY2VzIGluIHRo
ZSBmbGFzaCBjb250cm9sbGVyCj4gKwo+ICtwYXR0ZXJuUHJvcGVydGllczoKPiArICAiXm5hbmRA
WzItOWEtZl0kIjogZmFsc2UKPiArICAiXm5hbmRAWzAxXSQiOgo+ICsgICAgdHlwZTogb2JqZWN0
Cj4gKyAgICAkcmVmOiByYXctbmFuZC1jaGlwLnlhbWwjCj4gKyAgICBwcm9wZXJ0aWVzOgo+ICsg
ICAgICByZWc6Cj4gKyAgICAgICAgbWluaW11bTogMAo+ICsgICAgICAgIG1heGltdW06IDEKPiAr
ICAgIHVuZXZhbHVhdGVkUHJvcGVydGllczogZmFsc2UKClsgLi4uIF0KCj4gK3VuZXZhbHVhdGVk
UHJvcGVydGllczogZmFsc2UKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgdGhpcyBiaW5kaW5n
IG1vZGVsIHRoZSBzaGFyZWQgbXVsdGktaW50ZXJmYWNlIGZsYXNoIGNvbnRyb2xsZXIgYXQgYQpw
YXJlbnQgb3IgY29udHJvbGxlci1nZW5lcmljIG5vZGUgcmF0aGVyIHRoYW4gY2xhaW1pbmcgdGhl
IGVudGlyZSByZWdpc3RlcgpibG9jayBleGNsdXNpdmVseSB1bmRlciBjb3J0aW5hLGNzNzU0Mi1u
YW5kPwoKVGhlIGRlc2NyaXB0aW9uIGFuZCByZXNldHMgcHJvcGVydHkgbm90ZSB0aGF0IE5BTkQs
IHBhcmFsbGVsIE5PUiBhbmQgc2VyaWFsCmZsYXNoIHNoYXJlIHRoZSBjb250cm9sbGVyIGFuZCBp
dHMgcmVzZXQsIHlldCB0aGlzIE5BTkQtb25seSBzY2hlbWEgY2xhaW1zCnRoZSBmdWxsIHJlZ2lz
dGVyIGJsb2NrIGFuZCBpbnRlcnJ1cHQgd2hpbGUgbGltaXRpbmcgY2hpbGRyZW4gdG8gbmFuZEAw
IGFuZApuYW5kQDEgd2l0aCB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlLgoKT24gYSBib2Fy
ZCB1c2luZyBOQU5EIGFsb25nc2lkZSBwYXJhbGxlbCBOT1Igb3Igc2VyaWFsIGZsYXNoLCBhIHNp
YmxpbmcKbm9kZSBjYW5ub3QgY2xhaW0gdGhlIHNhbWUgTU1JTyB3aW5kb3cgd2l0aG91dCByZXNv
dXJjZSBjb25mbGljdHMsIGZvcmNpbmcKYSBiaW5kaW5nIGhpZXJhcmNoeSByZXBsYWNlbWVudCBs
YXRlciAoYXMgd2l0aCBzdCxzdG0zMi1mbWMyLWViaS55YW1sIGFuZApzdCxzdG0zMi1mbWMyLW5h
bmQueWFtbCkuCgpJZiBoYXJkd2FyZSBzdHJhcHBpbmcgc3RyaWN0bHkgbGltaXRzIGEgYm9hcmQg
dG8gb25lIGZsYXNoIGludGVyZmFjZSBhdCBhCnRpbWUsIHRoZSBiaW5kaW5nIHNob3VsZCBzdGF0
ZSB0aGF0IGNvbnN0cmFpbnQgYW5kIGV4cGxhaW4gd2h5IHJlc2V0cyBpcwpkZXNjcmliZWQgYXMg
c2hhcmVkIGFjcm9zcyBhbGwgdGhyZWUgaW50ZXJmYWNlcy4KClsxXSBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9yLzg3cGt2cnlpaWkuZnNmQGJvb3RsaW4uY29tCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA3LWI0LWNzNzU0Mi1u
YW5kLXYxMC0wLWNmMWVlYjA1MTcwOEBnbWFpbC5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Np
b24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtbXRkLwo=
