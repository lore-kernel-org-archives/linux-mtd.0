Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C0C606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z9O944D/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kb7Cm+J7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4DQlznDS3PD4yOm1a/eFt0IR6FkYsLg7ualsnuOYUX4=; b=Z9O944D/keSGEzSSZErEb24ew0
	5jENe0C1KNrDYIMaa51ryLm+eh/YEY6351JAZ5iBhtyLTvDoILycaI+3OCtra1o3MScA/AFKlBchl
	Ve1LXu+Y6ZmX9dGRWpPltuakPZmFj8iKE0CJBThBdBMVW8pf5VvjV5Qs3giJ38lzI1np2+dIqXoxq
	cEBbdjMlsAI6cJA7aZTbn4jFt8R3GNfLDjJa1VqKknhzDJAVSHx1zlBUgJzEUj2ImPXyqnh1Ktqes
	5nRq8mslkMNWo+6IAzZq1ZfS3wQ/gayKg1Fgrewf8dYrepcxrhijsWyj/JiA9F1EA5jwfxVbsG6s3
	dTIKoFTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahEr-00000007eDP-1cQ0;
	Mon, 07 Dec 2026 22:31:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahEl-00000007eCa-2Mn1
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:31:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BDBF4387D;
	Mon,  7 Dec 2026 22:31:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0831F00A04;
	Mon,  7 Dec 2026 22:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682670;
	bh=o2/PGlanz8vImvEfSB7CwfhTcmrP8ejS69oJQH/p5T4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kb7Cm+J7qgYY4DpvaAGDlL6qTE+RLXx5qb0iQoYTzB+Fg0Xk+E5yulhSXpO83b4nw
	 aZQFYfF+D293kZFg1xzwWkL4bPQ7WQmwm6giC/4ML6WZuescA+5W8eBPSCTMTukKyy
	 RSL0H36ciH0wihHm4fwuR1R4gNahwzzTyo394sMfto1LJ2Z5r9ZU/dqY/UC0sF1lp6
	 rNXqY00wE6vNw0ikaiaMr3Q1ObB/QZAgJ319pfNGtd/XjrRhBWlaphUqPJ5Gq/EP4h
	 t3VsN9ESlMfF+sxde9wB6C13wrCAk8/PAIoVQQl8n0W5l2UaVpcPC05Yqz/yDEhWZi
	 r+jnDgQgm/FBw==
Message-ID: <sashiko-outbox-255292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] nvmem: reference cell entries independently of
 their provider list
To: "James Hilliard" <james.hilliard1@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Mathieu
 Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Michael Walle" <mwalle@kernel.org>,
 =?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, "Michael Walle" <michael@walle.cc>, "Linus
 Walleij" <linusw@kernel.org>, "Khouloud Touil" <ktouil@baylibre.com>, "Bartosz
 Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Paul
 Cercueil" <paul@crapouillou.net>, linux-mtd@lists.infradead.org
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-3-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
 <20261207-submit-nvmem-provider-lifetime-v1-v4-3-97f75ffaee6d@gmail.com>
Date: Mon, 07 Dec 2026 22:31:09 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbnZtZW06IHJlbW92ZSB1bnVz
ZWQgZm9yd2FyZCBkZWNsYXJhdGlvbiBvZgogIG52bWVtX2NlbGxfZW50cnlfcHV0KCkKLS0KCmNv
bW1pdCA5NzE1ZTU2MGNiNGMwNmFiMDI3MDUwMGJmNGE2NGFiNDc1NGUxMDNhCkF1dGhvcjogSmFt
ZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+Cgpudm1lbTogcmVmZXJlbmNl
IGNlbGwgZW50cmllcyBpbmRlcGVuZGVudGx5IG9mIHRoZWlyIHByb3ZpZGVyIGxpc3QKClRoaXMg
Y29tbWl0IGFkZHMga3JlZiByZWZlcmVuY2UgY291bnRpbmcgdG8gc3RydWN0IG52bWVtX2NlbGxf
ZW50cnkgc28KY29uc3VtZXIgY2VsbCBoYW5kbGVzIGhvbGQgdGhlaXIgb3duIHJlZmVyZW5jZSBp
bmRlcGVuZGVudGx5IG9mIHRoZQpwcm92aWRlcidzIGNlbGwgbGlzdC4KCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbnZtZW0vY29yZS5jIGIvZHJpdmVycy9udm1lbS9jb3JlLmMKPiBpbmRleCBmYTAw
YTAzZjY1MzQwLi4wZjM1Nzk1ZTdiNGMwIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbnZtZW0vY29y
ZS5jCj4gKysrIGIvZHJpdmVycy9udm1lbS9jb3JlLmMKClsgLi4uIF0KCj4gQEAgLTU2LDYgKzU3
LDggQEAgc3RhdGljIExJU1RfSEVBRChudm1lbV9sb29rdXBfbGlzdCk7Cj4gIAo+ICBTUkNVX05P
VElGSUVSX0hFQURfU1RBVElDKG52bWVtX25vdGlmaWVyKTsKPiAgCj4gK3N0YXRpYyB2b2lkIG52
bWVtX2NlbGxfZW50cnlfcHV0KHN0cnVjdCBudm1lbV9jZWxsX2VudHJ5ICpjZWxsKTsKPiArCj4g
IHN0YXRpYyBpbnQgbnZtZW1fYWNjZXNzX2NodW5rKHN0cnVjdCBudm1lbV9kZXZpY2UgKm52bWVt
LAo+ICAJCQkgICAgICBjb25zdCBzdHJ1Y3QgbnZtZW1fb3BlcmF0aW9ucyAqb3BzLAo+ICAJCQkg
ICAgICB1bnNpZ25lZCBpbnQgb2Zmc2V0LCB2b2lkICp2YWwsIHNpemVfdCBieXRlcywgYm9vbCB3
cml0ZSkKCltTZXZlcml0eTogTG93XQpJcyB0aGlzIGZvcndhcmQgZGVjbGFyYXRpb24gb2YgbnZt
ZW1fY2VsbF9lbnRyeV9wdXQoKSBuZWVkZWQ/ICBBbGwgY2FsbGVycwphcHBlYXIgYWZ0ZXIgaXRz
IGRlZmluaXRpb24gaW4gZHJpdmVycy9udm1lbS9jb3JlLmMsIHNvIGl0IGNhbiBiZSBkcm9wcGVk
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIwNy1zdWJtaXQtbnZtZW0tcHJvdmlkZXItbGlmZXRpbWUtdjEtdjQtMC05N2Y3NWZm
YWVlNmRAZ21haWwuY29tP3BhcnQ9MwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
