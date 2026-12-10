Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52356606A323
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JGEfL7Aa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxnSXKwe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MRbGojB9S7idE4b8df6N1SobCZ7sOrj4nphUsPrefPc=; b=JGEfL7AaGHMP0HXo+Aar0Q8IO0
	DoialNv8In/CwR8aWyMhPkqt3acQUnXNAjxVTlfC4zgRE8t8YvPohArifl//ZwHx5RMIHqWVtiL8Y
	wALH/0+b5ACuPdyj1Ekhae2fSyod1WaDniuWZ5VyFWcZ8Ed3KjbTsnAFnUY9kHn8+0+VDCJlmQjC8
	08q2UfzTzZFo/+BaIsx80tF5BLKJ8AQtPug802A/Jf0SsxtP53wZOGPzcswMgEjrRo8R/vOK5DB0w
	2ESMzQpC43scP5evS6vcqOB+cYPJAKxs8Pv74a/GCF5LWLhgHeNLIZnksSnxwI6zgIpbsxMniZGEu
	ZMsThpdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbboA-0000000EdHc-33ca;
	Thu, 10 Dec 2026 10:55:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbo9-0000000EdHR-1opK
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:55:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98EF5626DE;
	Thu, 10 Dec 2026 10:55:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FA21F00A10;
	Thu, 10 Dec 2026 10:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900128;
	bh=791cKU5rFr97VnmAzptTsSnMLQz7/QE1t49rPm4qj8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxnSXKwegF/+8cdO8qP4ZrWH0g35oaYR1SCqjNXMAUGnR6A1AxqouMIekRGR76yvW
	 fkXkTUZhcFrOU8LnFv+GSot9BhWqDLb8dIFxhbh+WpdaT1045/GQ9K4NEoIIkOhFau
	 A2dJ08gJPiHFMDITP5G2qMwzIy7Wa/Je7/wgkbHrHG3b/uF9HxL3FWBLVst/rjuDbW
	 jA/UavsjahRtjsB+LBqcKfTIVQFKDvM1pGp+Yz6pJa1D84uN9VFQ2BPbXdWw3HrXVT
	 pCHAZ7u+wPefflBNbeM0xeA6cKtXq3g2+1O274d+EO53Knc/lbrkD0g0f1J/aBOMbX
	 E6vPZPEeWd9DA==
Message-ID: <sashiko-outbox-260855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] nvmem: disconnect cells before removing their
 layout
To: "James Hilliard" <james.hilliard1@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Mathieu
 Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Michael Walle" <mwalle@kernel.org>,
 =?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, "Michael Walle" <michael@walle.cc>, "Linus
 Walleij" <linusw@kernel.org>, "Khouloud Touil" <ktouil@baylibre.com>, "Bartosz
 Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Paul
 Cercueil" <paul@crapouillou.net>, linux-mtd@lists.infradead.org, stable+noautosel@kernel.org
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-6-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
 <20261210-submit-nvmem-provider-lifetime-v1-v5-6-6cf034d74f35@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:55:27 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbnZtZW06IG9mX252bWVt
X2NlbGxfZ2V0KCkgcmV0dXJucyAtRU5PRU5UIHJhY2luZwogIG52bWVtX2Rlc3Ryb3lfbGF5b3V0
KCkKLS0KCmNvbW1pdCA3ODRjMTk4YjNhZjlhNTYwOTIxY2RmOWViNGRiYTQ3MzZlMzg4NjY1CkF1
dGhvcjogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+Cgpudm1lbTog
ZGlzY29ubmVjdCBjZWxscyBiZWZvcmUgcmVtb3ZpbmcgdGhlaXIgbGF5b3V0CgpUaGlzIGNvbW1p
dCBkaXNjb25uZWN0cyBhbmQgcmVtb3ZlcyBhIGxheW91dCdzIGNlbGxzIHdoZW4gdGhlIGxheW91
dCBpcwp1bnJlZ2lzdGVyZWQgb3IgZmFpbHMgdG8gcmVnaXN0ZXIsIHJlbW92ZXMgbGF5b3V0IG1v
ZHVsZSByZWZjb3VudGluZyBmcm9tCmNlbGwgbG9va3VwIGFuZCByZWxlYXNlLCBhbmQgcHVibGlz
aGVzIHByb3ZpZGVyIGNlbGwgc3lzZnMgZmlsZXMgYmVmb3JlCmJpbmRpbmcgdGhlIGxheW91dC4K
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbnZtZW0vY29yZS5jIGIvZHJpdmVycy9udm1lbS9jb3Jl
LmMKPiBpbmRleCA2MDZlZmUxYWM1MWUwLi4zMjRmZDAxYmVlYzViIDEwMDY0NAo+IC0tLSBhL2Ry
aXZlcnMvbnZtZW0vY29yZS5jCj4gKysrIGIvZHJpdmVycy9udm1lbS9jb3JlLmMKClsgLi4uIF0K
Cj4gQEAgLTE1OTgsMjUgKzE2MjYsMTYgQEAgc3RydWN0IG52bWVtX2NlbGwgKm9mX252bWVtX2Nl
bGxfZ2V0KHN0cnVjdCBkZXZpY2Vfbm9kZSAqbnAsIGNvbnN0IGNoYXIgKmlkKQo+ICAJCXJldHVy
biBFUlJfQ0FTVChudm1lbSk7Cj4gIAl9Cj4gIAo+IC0JcmV0ID0gbnZtZW1fbGF5b3V0X21vZHVs
ZV9nZXRfb3B0aW9uYWwobnZtZW0pOwo+IC0JaWYgKHJldCkgewo+IC0JCW9mX25vZGVfcHV0KGNl
bGxfbnApOwo+IC0JCW52bWVtX2RldmljZV9wdXQobnZtZW0pOwo+IC0JCXJldHVybiBFUlJfUFRS
KHJldCk7Cj4gLQl9Cj4gLQo+ICAJY2VsbF9lbnRyeSA9IG52bWVtX2ZpbmRfY2VsbF9lbnRyeV9i
eV9ub2RlKG52bWVtLCBjZWxsX25wKTsKPiAgCW9mX25vZGVfcHV0KGNlbGxfbnApOwo+ICAJaWYg
KCFjZWxsX2VudHJ5KSB7Cj4gLQkJbnZtZW1fbGF5b3V0X21vZHVsZV9wdXQobnZtZW0pOwo+IC0J
CXJldCA9IG52bWVtLT5sYXlvdXQgPyAtRVBST0JFX0RFRkVSIDogLUVOT0VOVDsKPiArCQlyZXQg
PSBSRUFEX09OQ0UobnZtZW0tPmxheW91dCkgPyAtRVBST0JFX0RFRkVSIDogLUVOT0VOVDsKPiAg
CQludm1lbV9kZXZpY2VfcHV0KG52bWVtKTsKPiAgCQlyZXR1cm4gRVJSX1BUUihyZXQpOwo+ICAJ
fQoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBvZl9udm1lbV9jZWxsX2dldCgpIHJldHVybiAtRU5P
RU5UIGluc3RlYWQgb2YgLUVQUk9CRV9ERUZFUiB3aGVuIHJhY2luZwp3aXRoIG52bWVtX3VucmVn
aXN0ZXIoKT8KCkNQVTAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBDUFUxCm9mX252bWVt
X2NlbGxfZ2V0KCkKICBudm1lbV9kZXZpY2VfbWF0Y2goKQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgbnZtZW1fdW5yZWdpc3RlcigpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIG52bWVtX2Rpc2Nvbm5lY3QoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIG52bWVtLT5vcHMgPSBOVUxMCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIG52bWVtX2Rlc3Ryb3lfbGF5b3V0KCkKICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBkZXZpY2VfdW5yZWdpc3RlcigpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBudm1lbV9sYXlvdXRfdW5yZWdpc3RlcigpCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIC8qIHVubGlua3MgbGF5b3V0IGNlbGxzICovCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbnZtZW0tPmxheW91dCA9IE5VTEwKICBu
dm1lbV9maW5kX2NlbGxfZW50cnlfYnlfbm9kZSgpCiAgICAvKiByZXR1cm5zIE5VTEwgKi8KICBS
RUFEX09OQ0UobnZtZW0tPmxheW91dCkKICAgIC8qIE5VTEwgLT4gLUVOT0VOVCAqLyAgICAgICAg
IDwtLSBwZXJtYW5lbnQgcHJvYmUgZmFpbHVyZQoKV2l0aCBudm1lbV9sYXlvdXRfdW5yZWdpc3Rl
cigpIG5vdyB1bmxpbmtpbmcgdGhlIGxheW91dCdzIGNlbGxzIGFuZApudm1lbV9kZXN0cm95X2xh
eW91dCgpIGNsZWFyaW5nIG52bWVtLT5sYXlvdXQsIGEgY29uc3VtZXIgcmFjaW5nIHByb3ZpZGVy
CnJlbW92YWwgZ2V0cyAtRU5PRU5UIGFuZCBmYWlscyBwcm9iZSBwZXJtYW5lbnRseSBpbnN0ZWFk
IG9mIGRlZmVycmluZyBmb3IKYSByZXByb2JlLgoKQ2hlY2tpbmcgIXJjdV9hY2Nlc3NfcG9pbnRl
cihudm1lbS0+b3BzKSBhbG9uZ3NpZGUgUkVBRF9PTkNFKG52bWVtLT5sYXlvdXQpCndoZW4gIWNl
bGxfZW50cnkgd291bGQgY29uc2lzdGVudGx5IHJldHVybiAtRVBST0JFX0RFRkVSIGZvciBhIGRl
cGFydGluZwpwcm92aWRlci4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAtc3VibWl0LW52bWVtLXByb3ZpZGVyLWxpZmV0aW1l
LXYxLXY1LTAtNmNmMDM0ZDc0ZjM1QGdtYWlsLmNvbT9wYXJ0PTYKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
