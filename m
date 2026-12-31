Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86F5606A31F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MMUqYiw7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyLtXQvJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AWWaBXkcXXUyXe8F2XtjKbFR2DfWO9DoP0BlF7ggPWk=; b=MMUqYiw7E8NjtFVZWfe0HZ54SL
	orcEjL3Fgo7QVd5FCXpYVI3xDaf+CbfIZEqIchP9rUU4mViq7DKwk9WUuq1QJ3NYl2Ne7EngurIf1
	Pgk0lIMBj5TYP4jiVZrkrKCZ7sEvJlDKYQxvmcOnncqt6+gVxgMTr/o8j/PceEe7RYUsiQTXoUpp0
	2WORuJOmGqwlRlezjkI7T6e0zFWxkOSQdkswjlDzG6bIFo8Z0J1OhcL6jmhCqw5xHBSOCUZ4hV+mg
	LFJ3a/Wa6k+Txzi3KnM1oFuGKDDyBOBpYvQtkBxLdyR+rw2vT0wqgm8gixLeazM1LD4OWXfArEyiL
	2Q2T8ZZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7vi-00000006skD-0WbC;
	Thu, 31 Dec 2026 04:38:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7vg-00000006sk5-1sxN
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:38:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDFA543EB2;
	Thu, 31 Dec 2026 04:38:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F276B1F000DA;
	Thu, 31 Dec 2026 04:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798691899;
	bh=azMlMWmJ+Sio+b3aIahVazMIQGZMuX3Y6WzsWRGC0Kw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SyLtXQvJiLG3Cdbd5ztuq5jZj1lWxKJIe4/ZTSHlxqKPKxOK9ZtueNRVG1Sj+b93D
	 cphMFzhINtUK6b3wfc6+L6MtY7iEgZ9mlAt/4eVetfjsBahKy2GMLLNYpBG2g4CBWh
	 XUR9VxfbYLY0h1VHIaMY9Pic6Sga9FwuR06yx8ztG6mO+qPLdMFWcO4WPDOKs2zlaV
	 OIhHOPguYux06CMrHyw/PMfJkH/sHuUd4iFC6onIw/p5LVNKcmxJYDeWpXMzooUY5p
	 yn3Ixy7itMji+2Qlf93uKhVLvyr1wgfaXb7o/QOILgo9/gTw70/De4+oIA+cX3n3Qz
	 e+pJSCYiD7e+g==
Message-ID: <sashiko-outbox-293582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 03/19] spi: parse spi-max-post-config-frequency-hz
 into post_config_max_speed_hz
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-4-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-4-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 04:38:18 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gc3BpOiBfX3NwaV9zZXR1cCgp
IGNsYW1wcyBwb3N0X2NvbmZpZ19tYXhfc3BlZWRfaHogYmVmb3JlCiAgd2FybmluZyBjaGVjawot
LQoKY29tbWl0IGJiOWMxZmQ3YWUzNzNmZDkxNWQzZTZjNDJmNTA5MTQ0NzYzNGM0YjgKQXV0aG9y
OiBTYW50aG9zaCBLdW1hciBLIDxzLWs2QHRpLmNvbT4KCnNwaTogcGFyc2Ugc3BpLW1heC1wb3N0
LWNvbmZpZy1mcmVxdWVuY3ktaHogaW50byBwb3N0X2NvbmZpZ19tYXhfc3BlZWRfaHoKClRoaXMg
Y29tbWl0IGFkZHMgcG9zdF9jb25maWdfbWF4X3NwZWVkX2h6IHRvIHN0cnVjdCBzcGlfZGV2aWNl
LCByZWFkcyBpdCBmcm9tCnRoZSBzcGktbWF4LXBvc3QtY29uZmlnLWZyZXF1ZW5jeS1oeiBwcm9w
ZXJ0eSBpbiBfX3NwaV9hZGRfZGV2aWNlKCksIGFuZCBjYXBzCmFuZCB2YWxpZGF0ZXMgaXQgZHVy
aW5nIGluaXRpYWwgc2V0dXAgaW4gX19zcGlfc2V0dXAoKS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvc3BpL3NwaS5jIGIvZHJpdmVycy9zcGkvc3BpLmMKPiBpbmRleCAxOThjZDgxNzE1MjM5Li4x
NzliNTFjODBmODNmIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvc3BpL3NwaS5jCj4gKysrIGIvZHJp
dmVycy9zcGkvc3BpLmMKClsgLi4uIF0KCj4gQEAgLTQ0NDQsNiArNDQ0NiwyMSBAQCBzdGF0aWMg
aW50IF9fc3BpX3NldHVwKHN0cnVjdCBzcGlfZGV2aWNlICpzcGksIGJvb2wgaW5pdGlhbF9zZXR1
cCkKPiAgCQl9Cj4gIAl9Cj4gIAo+ICsJaWYgKGluaXRpYWxfc2V0dXAgJiYgc3BpLT5wb3N0X2Nv
bmZpZ19tYXhfc3BlZWRfaHopIHsKPiArCQlzcGktPnBvc3RfY29uZmlnX21heF9zcGVlZF9oeiA9
Cj4gKwkJCW1pbl9ub3RfemVybyhzcGktPnBvc3RfY29uZmlnX21heF9zcGVlZF9oeiwKPiArCQkJ
CSAgICAgc3BpLT5jb250cm9sbGVyLT5tYXhfc3BlZWRfaHopOwo+ICsKPiArCQkvKiBBIHBvc3Qt
Y29uZmlnIHJhdGUgaXMgb25seSBtZWFuaW5nZnVsIGFib3ZlIHRoZSBiYXNlIHJhdGUgKi8KPiAr
CQlpZiAoIXNwaS0+bWF4X3NwZWVkX2h6IHx8Cj4gKwkJICAgIHNwaS0+cG9zdF9jb25maWdfbWF4
X3NwZWVkX2h6IDw9IHNwaS0+bWF4X3NwZWVkX2h6KSB7Cj4gKwkJCWRldl93YXJuKCZzcGktPmRl
diwKPiArCQkJCSAic2V0dXA6IHBvc3QtY29uZmlnIHNwZWVkICV1IEh6IGlnbm9yZWQsIG1heCBz
cGVlZCAldSBIeiBpcyB1bnNldCBvciBub3QgYmVsb3cgaXRcbiIsCj4gKwkJCQkgc3BpLT5wb3N0
X2NvbmZpZ19tYXhfc3BlZWRfaHosIHNwaS0+bWF4X3NwZWVkX2h6KTsKPiArCQkJc3BpLT5wb3N0
X2NvbmZpZ19tYXhfc3BlZWRfaHogPSAwOwo+ICsJCX0KPiArCX0KCltTZXZlcml0eTogTG93XQpD
YW4gY2xhbXBpbmcgc3BpLT5wb3N0X2NvbmZpZ19tYXhfc3BlZWRfaHogYmVmb3JlIHRoZSA8PSBz
cGktPm1heF9zcGVlZF9oegpjaGVjayBlbWl0IGEgbWlzbGVhZGluZyBkZXZfd2FybigpIG9uIHZh
bGlkIGZpcm13YXJlIGNvbmZpZ3VyYXRpb25zPwoKRWFybGllciBpbiBfX3NwaV9zZXR1cCgpLCBz
cGktPm1heF9zcGVlZF9oeiBpcyBzaWxlbnRseSBjbGFtcGVkIHRvCnNwaS0+Y29udHJvbGxlci0+
bWF4X3NwZWVkX2h6LiAgT24gYSA1MCBNSHogY29udHJvbGxlciB3aXRoIGEgdmFsaWQgRFQKc2V0
dGluZyBzcGktbWF4LWZyZXF1ZW5jeSB0byA1MCBNSHogYW5kIHNwaS1tYXgtcG9zdC1jb25maWct
ZnJlcXVlbmN5LWh6CnRvIDE2NiBNSHosIG1pbl9ub3RfemVybygpIG92ZXJ3cml0ZXMgcG9zdF9j
b25maWdfbWF4X3NwZWVkX2h6IHdpdGggNTAgTUh6LgoKVGhlIDw9IHNwaS0+bWF4X3NwZWVkX2h6
IGNoZWNrIHRoZW4gZmlyZXMgZGV2X3dhcm4oKSByZXBvcnRpbmcgdGhlIGNsYW1wZWQKNTAgTUh6
IHZhbHVlIGFzIGlmIHRoZSBmaXJtd2FyZSByYXRlcyB3ZXJlIG1pc29yZGVyZWQuICBDaGVja2lu
ZyB0aGUKdW5jbGFtcGVkIHZhbHVlIGJlZm9yZSB3YXJuaW5nIHdvdWxkIHN0aWxsIHplcm8gcG9z
dF9jb25maWdfbWF4X3NwZWVkX2h6CndoZW4gY2FwcGVkIGJ5IHRoZSBjb250cm9sbGVyLCB3aXRo
b3V0IGEgc3B1cmlvdXMgd2FybmluZy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMzEwNDIzNDQuMjA1MjMyMC0xLXMtazZAdGku
Y29tP3BhcnQ9MwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
