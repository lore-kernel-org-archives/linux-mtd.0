Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B00606A31A
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kpc0IQ3l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpkGETgU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D/fibt4XgW4ulNKVYBdlmTzVGLGZFePzuUG054rvCz8=; b=Kpc0IQ3lPmPQyPTKF8F52ZyQe3
	5Tk6GsBsNCO8k2ud8A9d5In4hsZ6wdjPR32rhLHG3Xnm4TKfpFiTYv7BlqtfbysBpoyUeukchMVLh
	4JIG+JnAwAJRYS6nby5nConOF3uN9bM1CTi536TQkAOha+clQMSp4zVTLBdLBKTJHb4y5gPH+Iw5w
	yht3RNTRVmJLQP5M4UosaC5a59/5bVv/IpNHDSsYpUIr/bIadbHqZ55BVsVAdFfB+PHRVqX0DzTtU
	5HxaoS+gfgdL63BU4NO0oB0wn1yqVUrU77jDZPZRr1WoaLLyszqG6X1SwFbdc/Dq9y9QzzM3OHltL
	eybMomdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYITF-00000006vgT-0Tgb;
	Tue, 01 Dec 2026 07:40:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYITD-00000006vg3-0fAj
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 07:40:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E402A42471;
	Tue,  1 Dec 2026 07:40:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58431F00899;
	Tue,  1 Dec 2026 07:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110810;
	bh=BmTn1llSVUndYeCguZNsvV4F/HtIPfb7Hpp5PMAb1Ec=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DpkGETgUtoRL0dMZRyv8/98Q40ulm5Ewgyn8UVJx5W6ShCYQoVBeG31n4NKRhjf/c
	 4ieL3ih28QJr8fvyZJzJOBl0eKLRsOdYLaSMMJGNqFUtfGfI90a38DjIIh//v60Gqs
	 GNbaHB+7eHYvxLFFViKfW1sexmF2ZURKY2euzSXuL3jkTroxsB+ucDQOwkUT+fiavl
	 IjSGXKZcppoMYa2HhTXd3dAbDr63VipmJz0sLqYe7S8WYdf41z9imuaeAlbJwKRxuz
	 waH0nMQuUJT90eMHAIrttsvstogIqzZM17XuRPkIpaIjQyFs/s12wgtbUQ/j3nPi68
	 pdFzwzDU82PRQ==
Message-ID: <sashiko-outbox-242788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 5/8] nvmem: layouts: add Microchip/SST SFDP EUI
 layout driver
To: "Manikandan Muralidharan" <manikandan.m@microchip.com>, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, srini@kernel.org, nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev, linux@armlinux.org.uk, richardcochran@gmail.com, arnd@arndb.de, linusw@kernel.org, aaro.koskinen@iki.fi, enelsonmoore@gmail.com, pengpeng@iscas.ac.cn, mathieu.dubois-briand@bootlin.com, gregkh@linuxfoundation.org, michael@walle.cc, linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <784cd836a85d777f6e43653cda6524411cf78963.1796023049.git.manikandan.m@microchip.com>
References: <cover.1796023049.git.manikandan.m@microchip.com>
 <784cd836a85d777f6e43653cda6524411cf78963.1796023049.git.manikandan.m@microchip.com>
Date: Tue, 01 Dec 2026 07:40:09 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbnZtZW06IGxheW91dHM6
IG1pc3NpbmcgdGFibGUgbGVuZ3RoIGNoZWNrIGluCiAgc2ZkcF9ldWlfZmluZF92ZW5kb3JfdGFi
bGUoKQotLQoKY29tbWl0IDc3ODIxMDRjNjA3YmY3MjYyY2NiOTQ4MWUzNmM0MjcyMTU3MGFiMjIK
QXV0aG9yOiBNYW5pa2FuZGFuIE11cmFsaWRoYXJhbiA8bWFuaWthbmRhbi5tQG1pY3JvY2hpcC5j
b20+Cgpudm1lbTogbGF5b3V0czogYWRkIE1pY3JvY2hpcC9TU1QgU0ZEUCBFVUkgbGF5b3V0IGRy
aXZlcgoKVGhpcyBjb21taXQgYWRkcyBhbiBOVk1FTSBsYXlvdXQgZHJpdmVyIHRoYXQgbG9jYXRl
cyB0aGUgTWljcm9jaGlwL1NTVAp2ZW5kb3IgU0ZEUCBwYXJhbWV0ZXIgdGFibGUgYXQgcnVudGlt
ZSBhbmQgZXhwb3NlcyBpdHMgZmFjdG9yeS1wcm9ncmFtbWVkCkVVSS00OCBpZGVudGlmaWVyIGFz
IGEgIm1hYy1hZGRyZXNzIiBOVk1FTSBjZWxsLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9udm1l
bS9sYXlvdXRzL3NzdDI2dmYtc2ZkcC1ldWkuYyBiL2RyaXZlcnMvbnZtZW0vbGF5b3V0cy9zc3Qy
NnZmLXNmZHAtZXVpLmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAw
MDAuLmM0ZmRkYTM1YjY0YzEKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZHJpdmVycy9udm1lbS9s
YXlvdXRzL3NzdDI2dmYtc2ZkcC1ldWkuYwo+IEBAIC0wLDAgKzEsMTU4IEBACgpbIC4uLiBdCgo+
ICtzdGF0aWMgaW50IHNmZHBfZXVpX2ZpbmRfdmVuZG9yX3RhYmxlKHN0cnVjdCBudm1lbV9kZXZp
Y2UgKm52bWVtLCB1MzIgKnB0cCkKPiArewo+ICsJc3RydWN0IHNmZHBfcGFyYW1ldGVyX2hlYWRl
ciBwaDsKPiArCXN0cnVjdCBzZmRwX2hlYWRlciBoZHI7Cj4gKwlpbnQgbnBoLCBpLCByZXQ7Cj4g
Kwo+ICsJcmV0ID0gbnZtZW1fZGV2aWNlX3JlYWQobnZtZW0sIDAsIHNpemVvZihoZHIpLCAmaGRy
KTsKPiArCWlmIChyZXQgPCAwKQo+ICsJCXJldHVybiByZXQ7Cj4gKwo+ICsJaWYgKGdldF91bmFs
aWduZWRfbGUzMihoZHIuc2lnbmF0dXJlKSAhPSBTRkRQX1NJR05BVFVSRSkKPiArCQlyZXR1cm4g
LUVJTlZBTDsKPiArCj4gKwlucGggPSBoZHIubnBoICsgMTsKPiArCj4gKwlmb3IgKGkgPSAwOyBp
IDwgbnBoOyBpKyspIHsKPiArCQlyZXQgPSBudm1lbV9kZXZpY2VfcmVhZChudm1lbSwgc2l6ZW9m
KGhkcikgKyBpICogc2l6ZW9mKHBoKSwKPiArCQkJCQlzaXplb2YocGgpLCAmcGgpOwo+ICsJCWlm
IChyZXQgPCAwKQo+ICsJCQlyZXR1cm4gcmV0Owo+ICsKPiArCQlpZiAoU0ZEUF9QQVJBTV9IRUFE
RVJfSUQoJnBoKSAhPSBTRkRQX01DSFBfVkVORE9SX0lEKQo+ICsJCQljb250aW51ZTsKPiArCj4g
KwkJKnB0cCA9IFNGRFBfUEFSQU1fSEVBREVSX1BUUCgmcGgpOwo+ICsJCXJldHVybiAwOwo+ICsJ
fQo+ICsKPiArCXJldHVybiAtRU5PRU5UOwo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxk
IHNmZHBfZXVpX2ZpbmRfdmVuZG9yX3RhYmxlKCkgY2hlY2sgdGhhdCB0aGUgdmVuZG9yIHRhYmxl
IGxlbmd0aAoocGgubGVuZ3RoICogNCkgaXMgYXQgbGVhc3QgU0ZEUF9NQ0hQX0VVSTQ4X09GRlNF
VCArIEVUSF9BTEVOPwoKU3RhbmRhcmQgbm9uLUVVSSBTU1QyNlZGMDY0QiBmbGFzaGVzIGhhdmUg
YSAweDAxYmYgdmVuZG9yIHBhcmFtZXRlciB0YWJsZQp3aXRoIHBoLmxlbmd0aCA9IDB4MTggRFdP
UkRzICgweDYwIGJ5dGVzKSwgYXMgc2VlbiBpbiB0aGUgc3N0MjZ2ZjA2NGIgU0ZEUApkdW1wIGlu
IERvY3VtZW50YXRpb24vZHJpdmVyLWFwaS9tdGQvc3BpLW5vci5yc3QuICBXaXRob3V0IGEgbGVu
Z3RoIGNoZWNrLApzZmRwX2V1aV9hZGRfY2VsbHMoKSByZWFkcyBiYXNlICsgU0ZEUF9NQ0hQX0VV
STQ4X01BUktFUl9PRkZTRVQgKDB4NjApIHBhc3QKdGhlIGVuZCBvZiB0aGUgdGFibGUsIGNhdXNp
bmcgbnZtZW1fZGV2aWNlX3JlYWQoKSB0byBmYWlsIHdpdGggLUVJTlZBTAoob3IgcmVhZCB1bnJl
bGF0ZWQgdHJhaWxpbmcgU0ZEUCBkYXRhIGlmIGFub3RoZXIgdGFibGUgZm9sbG93cykgaW5zdGVh
ZCBvZgpyZXR1cm5pbmcgMCB3aGVuIG5vIEVVSS00OCBpcyBwcmVzZW50LgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC9jb3Zlci4xNzk2MDIz
MDQ5LmdpdC5tYW5pa2FuZGFuLm1AbWljcm9jaGlwLmNvbT9wYXJ0PTUKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vz
c2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1tdGQvCg==
