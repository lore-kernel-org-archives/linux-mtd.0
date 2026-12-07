Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2F0606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x3zv9seD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axeFhykp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FLDq/8ucLWiBZcBGreVuAV0I3hJoeRMLbxmTA5K72ig=; b=x3zv9seDBB1PB7R5dSVRaLPxbS
	6Dsgv4cvYAVTdRzR0a5NbFqI6kYtxq4euOE0svprn3C/if4iglzm7Mvk18QOKf83YoxnCYx2w2BNM
	aoLmxaWWF/2yiHWHEA4rmmxv8p4tCvCOsDea2EUgRkYWrZ2fymWnWB5VunhLa+cLGSA6QbKzQkj0A
	7AZuG2tiBjLsDgIRipSS6GvTzpk8ilcdSq0gLG4CuQSGNhZBn2eCCkIpKkoo4lPcEe8+URB11+yk4
	0in1kyHR4LOMK0AJkYbg3JmRnKRMEBWRECxBAeC1qBX5O24YmYvEtHq+OnY1OiwLE+TrnhrSbSj7l
	cJ/+xNAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahKs-00000007f2C-2ib3;
	Mon, 07 Dec 2026 22:37:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahKr-00000007f1w-1Ylc
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:37:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B62BA6137F;
	Mon,  7 Dec 2026 22:37:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9AA1F00936;
	Mon,  7 Dec 2026 22:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683047;
	bh=EM4CeagoH/MW2DhnewyjCwfL5Bk3Ak6l/29nHLW8gjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axeFhykpyIK9i2hSb829B1+unCxoNEYqxMxDCrZD2LA6afNjpUTsTriHBmwy4hmy7
	 ZWWMAUZNV7FeqU2DWu6viUbhwfEUJ/6sjJY5ET4xCwTovyZRptXjczcsNGtO0G+dqB
	 hfWhitZSsMX4JV2S5TuL9X9tOjGRX7o7ABrovQ5UbZClDdXCiMZdBIaIN2Tko6CSgK
	 fc+KxqO7clTNf8o2JFJ0VPfMw1nNtML/Suk4FLjQDEi4GG+HrzHL3HAmcxDXE43TCr
	 p2bBJl2c5sJaI9eL/ff2hhIyux5Pzv+hU9O8WbpzcH4+VNju0H7+7ejlxGXldbHvvt
	 ojtQCqKsE2tlg==
Message-ID: <sashiko-outbox-255307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] nvmem: distinguish layout cells from provider
 cells
To: "James Hilliard" <james.hilliard1@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Mathieu
 Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Michael Walle" <mwalle@kernel.org>,
 =?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, "Michael Walle" <michael@walle.cc>, "Linus
 Walleij" <linusw@kernel.org>, "Khouloud Touil" <ktouil@baylibre.com>, "Bartosz
 Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Paul
 Cercueil" <paul@crapouillou.net>, linux-mtd@lists.infradead.org
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-4-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
 <20261207-submit-nvmem-provider-lifetime-v1-v4-4-97f75ffaee6d@gmail.com>
Date: Mon, 07 Dec 2026 22:37:26 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbnZtZW06IHVudXNlZCBleHBv
cnQgYW5kIHN0dWIgbGVmdCBmb3IgbnZtZW1fYWRkX2NlbGxzX2Zyb21fZHQoKQotLQoKY29tbWl0
IGI0YjYwM2Y1OGMxN2U5MjhkODQzMzEzYWI1Zjc3MWEyMjQ3YTExZTkKQXV0aG9yOiBKYW1lcyBI
aWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KCm52bWVtOiBkaXN0aW5ndWlzaCBs
YXlvdXQgY2VsbHMgZnJvbSBwcm92aWRlciBjZWxscwoKVGhpcyBjb21taXQgcmVjb3JkcyB0aGUg
b3duaW5nIGxheW91dCBvbiBlYWNoIE5WTUVNIGNlbGwgZW50cnksIGFkZHMKbGF5b3V0LXNwZWNp
ZmljIGNlbGwgcmVnaXN0cmF0aW9uIGhlbHBlcnMsIGFuZCBjb252ZXJ0cyBhbGwgbGF5b3V0IGRy
aXZlcnMgdG8KdXNlIHRoZW0uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL252bWVtL2NvcmUuYyBi
L2RyaXZlcnMvbnZtZW0vY29yZS5jCj4gaW5kZXggMGYzNTc5NWU3YjRjMC4uOTdjZTViM2Y4MWMy
YSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL252bWVtL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbnZt
ZW0vY29yZS5jCgpbIC4uLiBdCgo+IEBAIC05MTMsOCArOTM5LDE5IEBAIGludCBudm1lbV9hZGRf
Y2VsbHNfZnJvbV9kdChzdHJ1Y3QgbnZtZW1fZGV2aWNlICpudm1lbSwgc3RydWN0IGRldmljZV9u
b2RlICpucCkKPiAgCj4gIAlyZXR1cm4gMDsKPiAgfQo+ICsKPiAraW50IG52bWVtX2FkZF9jZWxs
c19mcm9tX2R0KHN0cnVjdCBudm1lbV9kZXZpY2UgKm52bWVtLCBzdHJ1Y3QgZGV2aWNlX25vZGUg
Km5wKQo+ICt7Cj4gKwlyZXR1cm4gX19udm1lbV9hZGRfY2VsbHNfZnJvbV9kdChudm1lbSwgbnAs
IE5VTEwpOwo+ICt9Cj4gIEVYUE9SVF9TWU1CT0xfR1BMKG52bWVtX2FkZF9jZWxsc19mcm9tX2R0
KTsKPiAgCj4gK2ludCBudm1lbV9sYXlvdXRfYWRkX2NlbGxzX2Zyb21fZHQoc3RydWN0IG52bWVt
X2xheW91dCAqbGF5b3V0LCBzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wKQo+ICt7Cj4gKwlyZXR1cm4g
X19udm1lbV9hZGRfY2VsbHNfZnJvbV9kdChsYXlvdXQtPm52bWVtLCBucCwgbGF5b3V0KTsKPiAr
fQo+ICtFWFBPUlRfU1lNQk9MX0dQTChudm1lbV9sYXlvdXRfYWRkX2NlbGxzX2Zyb21fZHQpOwo+
ICsKPiAgc3RhdGljIGludCBudm1lbV9hZGRfY2VsbHNfZnJvbV9sZWdhY3lfb2Yoc3RydWN0IG52
bWVtX2RldmljZSAqbnZtZW0pCj4gIHsKPiAgCXJldHVybiBudm1lbV9hZGRfY2VsbHNfZnJvbV9k
dChudm1lbSwgbnZtZW0tPmRldi5vZl9ub2RlKTsKCltTZXZlcml0eTogTG93XQpEb2VzIG52bWVt
X2FkZF9jZWxsc19mcm9tX2R0KCkgc3RpbGwgbmVlZCB0byBiZSBleHBvcnRlZCBub3cgdGhhdApm
aXhlZC1sYXlvdXQuYyB1c2VzIG52bWVtX2xheW91dF9hZGRfY2VsbHNfZnJvbV9kdCgpPwoKbnZt
ZW1fYWRkX2NlbGxzX2Zyb21fbGVnYWN5X29mKCkgaW4gZHJpdmVycy9udm1lbS9jb3JlLmMgaXMg
bm93IHRoZSBvbmx5CnJlbWFpbmluZyBjYWxsZXIuICBJdCBjb3VsZCBjYWxsIF9fbnZtZW1fYWRk
X2NlbGxzX2Zyb21fZHQoKSBkaXJlY3RseSwKYWxsb3dpbmcgdGhlIG52bWVtX2FkZF9jZWxsc19m
cm9tX2R0KCkgd3JhcHBlciwgaXRzIEVYUE9SVF9TWU1CT0xfR1BMKCksIGl0cwpwcm90b3R5cGUg
aW4gZHJpdmVycy9udm1lbS9pbnRlcm5hbHMuaCwgYW5kIGl0cyB1bnVzZWQgQ09ORklHX05WTUVN
PW4gc3R1YiBpbgppbmNsdWRlL2xpbnV4L252bWVtLXByb3ZpZGVyLmggdG8gYmUgZHJvcHBlZC4K
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMDctc3VibWl0LW52bWVtLXByb3ZpZGVyLWxpZmV0aW1lLXYxLXY0LTAtOTdmNzVmZmFl
ZTZkQGdtYWlsLmNvbT9wYXJ0PTQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
