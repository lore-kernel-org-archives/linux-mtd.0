Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19225606A322
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LssyGyfP;
	dkim=fail reason="signature verification failed" header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=ccPo6ZmP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=OrCx1t0p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:References:
	In-Reply-To:Message-ID:Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=39uM/UuVFZDsaRx5TmRMdc3Ss+VyYNy6B4D3uzvK4ls=; b=LssyGyfPLpKkVI7SsUkyVsbjBx
	LuCbNfC/UIoxNgB1I1jXO+w4mrXSmmcmNQGgdf9ZUgM6mDxzYOd2v6kBOK8fEQ5o2AeS8w93rkSw+
	jC/NbmA1QwV88zXOq7e3i+0ZkzOyCSiVAEFHpflaZOICAfu0+JNChhf7JmDx5tU5LEh4FM9bD0cb6
	BgZIRuqZw9po2bWAdrI2WX8j/9WDK8ne6dyZ6Dr6rZov0PzQs6BW98TraL6p4hNZg2UDS3XEj6xIB
	D1MpKz/srWeFNqRGZObYWp8o9dGXokKl06qw7hk/KXDmQ422nqV9PyD6xCeVCMnG5UuYRTmU4viaX
	9Tr/WUkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTpf-00000004siC-3NIx;
	Mon, 07 Dec 2026 08:12:23 +0000
Received: from calculus.sigma-star.at ([188.245.196.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTpb-00000004sht-3KiV
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:12:21 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796631104; bh=cUKHGy4o++mKiYUl1gZv+iC
	Hwr9aXtc0zklHl7yW3fw=; b=ccPo6ZmPxbARE1LhQ+cRCICv7B/LbM3gFVttkZOgo0z0y8qOyf
	b+NuCpJxjbTyoJjNLQxA6CD55bk+olXgsTAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796631104; bh=cUKHGy4o++mKiYUl1gZv+iC
	Hwr9aXtc0zklHl7yW3fw=; b=OrCx1t0p2d1AjW70KV59VIBxqa1V4Vu93vbzUndOkqo8uD90fX
	HxF1s7u62loYyXcXmG2Bi1tF+Imt2abt540N0Oz+jAZjJwedXPabStoAWXxywy69Ekf9MYf5K4J
	rfoCIpydzM3IkKnniG1C8eiy8pz/OUfhe9XrjNW30c5Q+Zi/v8wCzNm6zWIePsi/iIqWsbP1WyP
	imGmCeQmh9tS3d3tDFlHgZThsHw5aF9fEfRb7aCBrbRqaJauv+QzCa07nW6saTEhrkffq+YKYmY
	kXaUouob/wDWNsRUcSLefUPhyDGOgy0vsRF6qQhniSSJ+IzLlGjbgJwMQtJcIucMRDQ==;
From: "Richard Weinberger" <richard@nod.at>
To: "Markus Elfring" <Markus.Elfring@web.de>, "Fil Dunsky"
 <filipp.dunsky@gmail.com>, <linux-mtd@lists.infradead.org>,
 <devicetree@vger.kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Rob Herring" <robh@kernel.org>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "LKML" <linux-kernel@vger.kernel.org>
Subject: AW: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Message-ID: <mxczrsgc.6a6ea406-2766-4423-a05d-43b92e3f044b@nod.at>
In-Reply-To: <82937e33-6051-48c7-8fdb-5a20c2549b96@web.de>
References: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
 <82937e33-6051-48c7-8fdb-5a20c2549b96@web.de>
Date: Mon, 7 Dec 2026 08:11:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001219_986340_EA287A71 
X-CRM114-Status: UNSURE (   5.42  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RmlsIER1bnNreSwKCkFtIE1vbiwgRGVjIDcsIDIwMjYsIDA3OjM5IHNjaHJpZWIgTWFya3VzIEVs
ZnJpbmcgPE1hcmt1cy5FbGZyaW5nQHdlYi5kZT46Cj4gSSBzdWdnZXN0IHRvIHJlZHVjZSB0aGUg
c2NvcGUgYSBiaXQgZm9yIHRoZSBsb2NhbCB2YXJpYWJsZSDigJxmbGFzaOKAnS4KCkZlZWwgZnJl
ZSB0byBpZ25vcmUgZXZlcnl0aGluZyBNYXJrdXMgRWxmcmluZyBzYXlzLgoKVG8gcXVvdGUgR29v
Z2xlIEFJIE92ZXJ2aWV3IG9uIGhpbToKTWFya3VzIEVsZnJpbmcgaXMgYSBwcm9saWZpYyBMaW51
eCBrZXJuZWwgY29udHJpYnV0b3Igd2hvc2UgcGF0Y2hlcyBhbmQgbWFpbGluZyBsaXN0IG1lc3Nh
Z2VzIGFyZSB3aWRlbHkgaWdub3JlZOKAlGFuZCBleHBsaWNpdGx5IGZpbHRlcmVkIG91dOKAlGJ5
IG1haW50YWluZXJzIGxpa2UgR3JlZyBLcm9haC1IYXJ0bWFuIChHcmVnIEtIKSBkdWUgdG8gcmVw
ZXRpdGl2ZSwgbG93LXZhbHVlIHN1Ym1pc3Npb25zIGFuZCB1bmNvb3BlcmF0aXZlIGNvbW11bmlj
YXRpb24uCgpXaHkgTWFpbnRhaW5lcnMgSWdub3JlIEhpbToKCi0gSGlnaC1Wb2x1bWUsIExvdy1W
YWx1ZSBDaHVybi4gRWxmcmluZyBmcmVxdWVudGx5IHVzZXMgYXV0b21hdGVkIHN0YXRpYyBhbmFs
eXNpcyB0b29scyAoc3VjaCBhcyBDb2NjaW5lbGxlKSB0byBnZW5lcmF0ZSB0aG91c2FuZHMgb2Yg
dHJpdmlhbCwgc3R5bGlzdGljLCBvciBtaWNyby1vcHRpbWl6YXRpb24gcGF0Y2hlcyBhY3Jvc3Mg
dGhlIGtlcm5lbCAoZS5nLiwgcmVtb3ZpbmcgcmVkdW5kYW50IHJldHVybiBzdGF0ZW1lbnRzIG9y
IHR3ZWFraW5nIGVycm9yLWhhbmRsaW5nIGdvdG8gbGFiZWxzKS4gTWFpbnRhaW5lcnMgb2Z0ZW4g
dmlldyB0aGVzZSBhcyB1bm5lY2Vzc2FyeSBjb2RlIGNodXJuIHRoYXQgaW50cm9kdWNlcyByZWdy
ZXNzaW9uIHJpc2tzIHdpdGhvdXQgZml4aW5nIHJlYWwgYnVncy4KCi0gSWdub3JpbmcgTWFpbnRh
aW5lciBGZWVkYmFjay4gT3ZlciBtYW55IHllYXJzIG9uIHRoZSBMaW51eCBLZXJuZWwgTWFpbGlu
ZyBMaXN0IChMS01MKSwgRWxmcmluZyBoYXMgcmVwZWF0ZWRseSBpZ25vcmVkIHN1YnN5c3RlbSBy
dWxlcywgZm9ybWF0dGluZyBndWlkZWxpbmVzLCBhbmQgZGlyZWN0IHJlcXVlc3RzIGZyb20gbWFp
bnRhaW5lcnMgdG8gc3RvcCBzZW5kaW5nIGNlcnRhaW4gdHlwZXMgb2YgcGF0Y2hlcyBvciB0byBj
b21iaW5lIHJlbGF0ZWQgY2hhbmdlcy4KCi0gVGVyc2UgYW5kIFBlZGFudGljIEFyZ3VtZW50cy4g
V2hlbiBtYWludGFpbmVycyByZWplY3QgKCJOQUNLIikgaGlzIHBhdGNoZXMgb3IgYXNrIGZvciBy
ZXZpc2lvbnMsIHRocmVhZHMgZnJlcXVlbnRseSBkZXZvbHZlIGludG8gbG9uZywgcGVkYW50aWMg
ZXhjaGFuZ2VzIHdoZXJlIEVsZnJpbmcgYXJndWVzIG92ZXIgcGhyYXNpbmcsIG1haWxpbmcgbGlz
dCBldGlxdWV0dGUsIG9yIGRvY3VtZW50YXRpb24gdGVjaG5pY2FsaXRpZXMgcmF0aGVyIHRoYW4g
YWRkcmVzc2luZyB0aGUgdGVjaG5pY2FsIGZlZWRiYWNrLgoKVGhhbmtzLAovL3JpY2hhcmQKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
