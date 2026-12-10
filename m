Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B6F606A329
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 11:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BP1kNpPa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N6W/lxfm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O5V8mce22hoGsHbRQ1qGWqupNzTfbia/9Gp4TPB7L+o=; b=BP1kNpPawK824SBtIZbUZg599L
	GfuPNeStbN3Iluqi9v1iaH2gBWxoasdl+ychbgBD658j3sBYobMpdgPJ1TFoFGjVMsglksVMiUJ6P
	0JWFVxDJ/23L/pXugwfh+y91IS5Gg2hxcWUgnCfQligxV2y3KywUzbaANmbDJgSj3IlZtgsGEfkns
	jXRnIN5M3btnRNWPBPjHGJqZ8NEWDpCrDvxOskxwgyH0rsoQYUU2UQf++OqqP+IYkgmqdeVxb7sdt
	la2ZhqK1nBZ85YpiYvqlIakO7LA8k+TBVyRGrW0pBWIBuwNRg8/Tkm7+D0UeDNEIkOnyJ7L6Cm9Cm
	+rbX6i4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcXt-0000000EpKq-1ic6;
	Thu, 10 Dec 2026 11:42:45 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcXr-0000000EpKP-0w23
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 11:42:44 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 78085C08CBA;
	Thu, 10 Dec 2026 11:42:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C219C604ED;
	Thu, 10 Dec 2026 11:42:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E992911ED07F6;
	Thu, 10 Dec 2026 12:42:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902959; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qVPSXIc1itZpEB76ZbRQBvQ0rmV6lx9blaSDW/h5XRk=;
	b=N6W/lxfmRS6v2Bsoyqsr+EPWJnSFDNEk3FOTHV5OQ2XIKCzITZWKuL2LdtdIAxPMGCeI4R
	l0uDZLJrpArQ9W5rNJI1EUsEd/DVpH+YjK1Kxvbed5DJlC0P/Z9emdTGNcZklMxmTnniZY
	GOGYWb8UHFnCkw2gaPRD/cQdE6Mc+HwkpXR/7oPnzkpmytGytwVhblIFeC2QcdMrSEQ2vD
	XmvqnsbAYCLjUTijs0U+Rk3/vPdFu4AXuJ7c6N+OX2pJolvoRfX7n1n2YV1c19IRznxBPM
	zOr4UKrEtGCFqaB3YvzQrqRq4sRlKzDYpk3kpUD+n8pjc1MluUGUP/SpQ4GDVw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 03:51:33 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	<878q1x1lfe.fsf@bootlin.com>
	<CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 12:42:34 +0100
Message-ID: <87o6atz7it.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_034243_410898_4C43FDC7 
X-CRM114-Status: GOOD (  24.69  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTAvMTIvMjAyNiBhdCAwMzo1MTozMyAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMzoyNuKA
r0FNIE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+IHdyb3RlOgo+Pgo+
PiBPbiAxMC8xMi8yMDI2IGF0IDAyOjQ0OjQ3IC0wNywgSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhp
bGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgo+Pgo+PiA+IE9uIFdlZCwgRGVjIDksIDIwMjYgYXQg
Mzo1NOKAr0FNIE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+IHdyb3Rl
Ogo+PiA+Pgo+PiA+PiBPbiAwNC8xMi8yMDI2IGF0IDIzOjUzOjMyIC0wNywgSmFtZXMgSGlsbGlh
cmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgo+PiA+Pgo+PiA+PiA+IEEgc3Bh
cmUtb25seSByZWFkIHRoYXQgZW5kcyBwYXJ0d2F5IHRocm91Z2ggaXRzIGxhc3QgcGFnZSBjYW4g
Y29weSBtb3JlCj4+ID4+ID4gYnl0ZXMgdGhhbiByZXF1ZXN0ZWQuIFNlcGFyYXRlbHksIE9uZU5B
TkQgdXNlcyBsb3cgYml0cyBvZiB0aGUgbWFpbgo+PiA+PiA+IGRhdGEgYWRkcmVzcyB0byBzZWxl
Y3Qgc3BhcmUgYnl0ZXMsIHNvIGEgcmVhZCBvciB3cml0ZSBjYW4gc3RhcnQgYXQgdGhlCj4+ID4+
ID4gd3JvbmcgcG9zaXRpb24gd2l0aGluIHRoZSBzcGFyZSBhcmVhLgo+PiA+PiA+Cj4+ID4+ID4g
TGltaXQgdGhlIGxhc3QgcmVhZCB0byB0aGUgYnl0ZXMgc3RpbGwgcmVxdWVzdGVkLiBUYWtlIHRo
ZSBzcGFyZQo+PiA+PiA+IG9mZnNldCBmcm9tIHRoZSBPT0IgcmVxdWVzdCBhbmQgaGF2ZSB0aGUg
YmFkLWJsb2NrIG1hcmtlciB3cml0ZXIgcGFzcwo+PiA+PiA+IGl0cyBvZmZzZXQgdGhlcmUgYXMg
d2VsbC4KPj4gPj4gPgo+PiA+PiA+IFNpZ25lZC1vZmYtYnk6IEphbWVzIEhpbGxpYXJkIDxqYW1l
cy5oaWxsaWFyZDFAZ21haWwuY29tPgo+PiA+PiA+Cj4+ID4+ID4gLS0tCj4+ID4+ID4gSmFtZXMg
SGlsbGlhcmQgKDIpOgo+PiA+PiA+ICAgICAgIG10ZDogb25lbmFuZDogbGltaXQgdGhlIGxhc3Qg
c3BhcmUtYXJlYSByZWFkIHRvIHRoZSByZW1haW5pbmcgYnl0ZXMKPj4gPj4gPiAgICAgICBtdGQ6
IG9uZW5hbmQ6IHRha2UgdGhlIHNwYXJlLWFyZWEgY29sdW1uIGZyb20gdGhlIE9PQiByZXF1ZXN0
Cj4+ID4+ID4KPj4gPj4gPiAgZHJpdmVycy9tdGQvbmFuZC9vbmVuYW5kL29uZW5hbmRfYmFzZS5j
IHwgMTMwICsrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4+ID4+ID4gIDEgZmlsZSBj
aGFuZ2VkLCA0MCBpbnNlcnRpb25zKCspLCA5MCBkZWxldGlvbnMoLSkKPj4gPj4gPiAtLS0KPj4g
Pj4gPiBiYXNlLWNvbW1pdDogNGU1NDU3ZmNiYzE0ZDIxZTdjMDA0YzMxNTllNzhmYzYzODM4MDI5
ZQo+PiA+PiA+IGJhc2UtdHJlZTogZ2l0Oi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9r
ZXJuZWwvZ2l0L210ZC9saW51eC5naXQgbXRkL25leHQKPj4gPj4gPiBjaGFuZ2UtaWQ6IDIwMjYx
MjA0LXN1Ym1pdC1vbmVuYW5kLW9vYi1maXhlcy12MS0xMGRiMzQ3Y2Y0YmMKPj4gPj4KPj4gPj4g
UHJlcmVxdWlzaXRlcyBhcmUgbm90IHJlbGV2YW50LiBUaGUgb25lbmFuZCBwYXRjaCBzZXQgc2hv
dWxkIGJlCj4+ID4+IGluZGVwZW5kZW50LiBQbGVhc2UgYmFzZSBhbGwgeW91ciBzZXJpZXMgb24g
bmFuZC9uZXh0IG9yIG10ZC9uZXh0LCBub3QKPj4gPj4gb24geW91ciBvdGhlciBzZXJpZXMuIE90
aGVyd2lzZSB3aGVuIEkgYXBwbHkgdGhlbSBpdCBjcmVhdGVzIGFuIGFic29sdXRlCj4+ID4+IG1l
c3MgYW5kIGEgbG90IG9mIGNvbmZsaWN0cy4gT3JkZXIgYW5kIHBhY2UgdGhlIHN1Ym1pc3Npb25z
IGlmIG5lZWRlZC4KPj4gPgo+PiA+IEkgYmFzZWQgdGhlc2UgdHdvIE9uZU5BTkQgcGF0Y2hlcyBk
aXJlY3RseSBvbiA0ZTU0NTdmY2JjMTQsIHdoaWNoIHdhcwo+PiA+IHRoZSB0aXAgb2YgbXRkL25l
eHQgd2hlbiBJIHBvc3RlZCB0aGVtLiBOZWl0aGVyIHBhdGNoIGRlcGVuZHMgb24gdGhlCj4+ID4g
bXRkY2hhciBzZXJpZXMgb3IgYW55IG90aGVyIHNlcmllcy4KPj4gPgo+PiA+IEkgcmVjaGVja2Vk
IGJvdGggcGF0Y2hlcyBmcm9tIGxvcmUuIFRoZXkgYXBwbHkgY2xlYW5seSwgaW4gb3JkZXIsIHRv
Cj4+ID4gbmFuZC9uZXh0IGF0IDkxZDY3ZTljYjkwNyBhbmQgdG8gbXRkL25leHQgYXQgOTIxYWU3
Yjc4NGVkLCB3aXRoIG5vCj4+ID4gb3RoZXIgcGF0Y2hlcyBuZWVkZWQgZmlyc3QuCj4+Cj4+IEkg
ZG9uJ3Qga25vdywgdGhleSBwdWxsZWQgbWFueSBvZiB5b3Ugb3RoZXIgcGF0Y2hlcy4gVGhlIGRl
cGVuZGVuY2llcwo+PiBuZWVkIGZpeGluZy4gWW91IGNhbiBtYXliZSByZXRyeSBzaW5jZSBJIHVw
ZGF0ZWQgdGhlIHRpcC4gWW91IHByb2JhYmx5Cj4+IGRvbid0IG5lZWQgZGVwcyBhdCBhbGwgaW4g
dGhpcyBjYXNlIGFjdHVhbGx5Lgo+Cj4gSSdtIGNvbmZ1c2VkLCBub25lIG9mIHRoZSBtZXRhZGF0
YSBzcGVjaWZpZXMgYW55IHByZXJlcXVpc2l0ZXMgaW4KPiB0aGlzIHNlcmllcyBhdCBhbGwuIEkg
ZG91YmxlIGNoZWNrZWQgdGhpcyBhcHBsaWVzLCB0aGUgbWV0YWRhdGEgZm9ybWF0Cj4gaXMgc2xp
Z2h0bHkgZGlmZmVyZW50IGhlcmUgc2luY2UgSSdtIHVzaW5nIGEgcHJlLXJlbGVhc2UgYjQgYnV0
IG5vbmUKPiBvZiB3aGF0IGlzIHNwZWNpZmllZCBoZXJlIGlzIGEgZGVwZW5kZW5jeSBhbmQgc2hv
dWxkIHdvcmsgZmluZSBpbgo+IG9sZGVyIGI0IHZlcnNpb25zLgo+Cj4gV2hlbiBzcGVjaWZ5aW5n
IGEgZGVwZW5kZW5jeSBpbiBiNCB5b3Ugd291bGQgc2VlIHRhZ3MgbGlrZSB0aGVzZToKPiBwcmVy
ZXF1aXNpdGUtY2hhbmdlLWlkCj4gcHJlcmVxdWlzaXRlLW1lc3NhZ2UtaWQKPiBwcmVyZXF1aXNp
dGUtcGF0Y2gtaWQKCkkgdXNlIDAuMTQuMy4gTm8gaWRlYSB3aHkgaXQgcHVsbGVkIHRob3NlIG90
aGVyIHBhdGNoZXMuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
