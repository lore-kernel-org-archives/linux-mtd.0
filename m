Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71242606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X7xBfOiD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pRVoTIr3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jp1P4vBU3ws//x2ea4d2SJu5CBghxyhmO2RuMdCN93w=; b=X7xBfOiD1QikWpAyU1/c3LY3PF
	Pz4h89I104fxmwAebKbVYLnySpI4GqTPko3vn5BoTsnpGEU92TMnckyEpIF/PnSusW5zSQk8Tr2zx
	Y4NzCEmEcueSSZDyqHKJhuRqN0sRYfk/7ZtSAHdmOuxjN8xW3gg5Rdcmc4o5ieEEsZd97Krs03Y0I
	tHQIKKOy7hydtkZANOMhss6ehR4qKeSPGz3QQf9uJ9Is8tN4J4zamGJg5VD1hobFAVqdDrDf4xQu5
	9W52KjStKxay8YssgFlIpV43EzyNm0iJhiew8Y2LmTgkxEoSaJobGE0FXKCj8NEwLkO2/jjuwG8qt
	xJkhuu1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbLz-0000000EYOi-0Q69;
	Thu, 10 Dec 2026 10:26:23 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbLv-0000000EYO5-37p0
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:26:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5BF98C08CB7;
	Thu, 10 Dec 2026 10:26:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DF2F6604ED;
	Thu, 10 Dec 2026 10:26:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23DE911ED21C7;
	Thu, 10 Dec 2026 11:26:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898377; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=DDzjpOZ0sLsJdRZtCoOTTLBx8DljOztg3UEVDCdpHTs=;
	b=pRVoTIr30+fwfwID5/mYotn0o55Nlj1vVV4OWXatLpmDSuRCdPq0n33/jz0OMUEwLO1q1k
	72/sm5QFodMljDhe74/cceeKzUc5m7AOFjcy9PKX5X351BuoF6oedmxlIX6DMhLw9rmDNx
	nCWpx64gIdmOKxP/8F6G5tl/eZXY1R0qIxeQQzOCyGJr3OuDxC7+ezlAkzyFq1ZJtRKrO0
	u6n1gogDQz63u8Yr8wvsk30S7VjyhV/2wGKQjWllSFhGOKULmd7rH/qtzpPUHOYY0u+umy
	HQ5jN2UDwpC74J44vAvBPxYif5syuXJR6W0PcJvW4xK0cpxBSCHw1op9KSW4cA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 02:44:47 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 11:26:13 +0100
Message-ID: <878q1x1lfe.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022619_930416_18F27FB9 
X-CRM114-Status: GOOD (  21.13  )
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

T24gMTAvMTIvMjAyNiBhdCAwMjo0NDo0NyAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gT24gV2VkLCBEZWMgOSwgMjAyNiBhdCAzOjU04oCv
QU0gTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4+Cj4+
IE9uIDA0LzEyLzIwMjYgYXQgMjM6NTM6MzIgLTA3LCBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGls
bGlhcmQxQGdtYWlsLmNvbT4gd3JvdGU6Cj4+Cj4+ID4gQSBzcGFyZS1vbmx5IHJlYWQgdGhhdCBl
bmRzIHBhcnR3YXkgdGhyb3VnaCBpdHMgbGFzdCBwYWdlIGNhbiBjb3B5IG1vcmUKPj4gPiBieXRl
cyB0aGFuIHJlcXVlc3RlZC4gU2VwYXJhdGVseSwgT25lTkFORCB1c2VzIGxvdyBiaXRzIG9mIHRo
ZSBtYWluCj4+ID4gZGF0YSBhZGRyZXNzIHRvIHNlbGVjdCBzcGFyZSBieXRlcywgc28gYSByZWFk
IG9yIHdyaXRlIGNhbiBzdGFydCBhdCB0aGUKPj4gPiB3cm9uZyBwb3NpdGlvbiB3aXRoaW4gdGhl
IHNwYXJlIGFyZWEuCj4+ID4KPj4gPiBMaW1pdCB0aGUgbGFzdCByZWFkIHRvIHRoZSBieXRlcyBz
dGlsbCByZXF1ZXN0ZWQuIFRha2UgdGhlIHNwYXJlCj4+ID4gb2Zmc2V0IGZyb20gdGhlIE9PQiBy
ZXF1ZXN0IGFuZCBoYXZlIHRoZSBiYWQtYmxvY2sgbWFya2VyIHdyaXRlciBwYXNzCj4+ID4gaXRz
IG9mZnNldCB0aGVyZSBhcyB3ZWxsLgo+PiA+Cj4+ID4gU2lnbmVkLW9mZi1ieTogSmFtZXMgSGls
bGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+Cj4+ID4KPj4gPiAtLS0KPj4gPiBKYW1l
cyBIaWxsaWFyZCAoMik6Cj4+ID4gICAgICAgbXRkOiBvbmVuYW5kOiBsaW1pdCB0aGUgbGFzdCBz
cGFyZS1hcmVhIHJlYWQgdG8gdGhlIHJlbWFpbmluZyBieXRlcwo+PiA+ICAgICAgIG10ZDogb25l
bmFuZDogdGFrZSB0aGUgc3BhcmUtYXJlYSBjb2x1bW4gZnJvbSB0aGUgT09CIHJlcXVlc3QKPj4g
Pgo+PiA+ICBkcml2ZXJzL210ZC9uYW5kL29uZW5hbmQvb25lbmFuZF9iYXNlLmMgfCAxMzAgKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPj4gPiAgMSBmaWxlIGNoYW5nZWQsIDQwIGlu
c2VydGlvbnMoKyksIDkwIGRlbGV0aW9ucygtKQo+PiA+IC0tLQo+PiA+IGJhc2UtY29tbWl0OiA0
ZTU0NTdmY2JjMTRkMjFlN2MwMDRjMzE1OWU3OGZjNjM4MzgwMjllCj4+ID4gYmFzZS10cmVlOiBn
aXQ6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvbXRkL2xpbnV4Lmdp
dCBtdGQvbmV4dAo+PiA+IGNoYW5nZS1pZDogMjAyNjEyMDQtc3VibWl0LW9uZW5hbmQtb29iLWZp
eGVzLXYxLTEwZGIzNDdjZjRiYwo+Pgo+PiBQcmVyZXF1aXNpdGVzIGFyZSBub3QgcmVsZXZhbnQu
IFRoZSBvbmVuYW5kIHBhdGNoIHNldCBzaG91bGQgYmUKPj4gaW5kZXBlbmRlbnQuIFBsZWFzZSBi
YXNlIGFsbCB5b3VyIHNlcmllcyBvbiBuYW5kL25leHQgb3IgbXRkL25leHQsIG5vdAo+PiBvbiB5
b3VyIG90aGVyIHNlcmllcy4gT3RoZXJ3aXNlIHdoZW4gSSBhcHBseSB0aGVtIGl0IGNyZWF0ZXMg
YW4gYWJzb2x1dGUKPj4gbWVzcyBhbmQgYSBsb3Qgb2YgY29uZmxpY3RzLiBPcmRlciBhbmQgcGFj
ZSB0aGUgc3VibWlzc2lvbnMgaWYgbmVlZGVkLgo+Cj4gSSBiYXNlZCB0aGVzZSB0d28gT25lTkFO
RCBwYXRjaGVzIGRpcmVjdGx5IG9uIDRlNTQ1N2ZjYmMxNCwgd2hpY2ggd2FzCj4gdGhlIHRpcCBv
ZiBtdGQvbmV4dCB3aGVuIEkgcG9zdGVkIHRoZW0uIE5laXRoZXIgcGF0Y2ggZGVwZW5kcyBvbiB0
aGUKPiBtdGRjaGFyIHNlcmllcyBvciBhbnkgb3RoZXIgc2VyaWVzLgo+Cj4gSSByZWNoZWNrZWQg
Ym90aCBwYXRjaGVzIGZyb20gbG9yZS4gVGhleSBhcHBseSBjbGVhbmx5LCBpbiBvcmRlciwgdG8K
PiBuYW5kL25leHQgYXQgOTFkNjdlOWNiOTA3IGFuZCB0byBtdGQvbmV4dCBhdCA5MjFhZTdiNzg0
ZWQsIHdpdGggbm8KPiBvdGhlciBwYXRjaGVzIG5lZWRlZCBmaXJzdC4KCkkgZG9uJ3Qga25vdywg
dGhleSBwdWxsZWQgbWFueSBvZiB5b3Ugb3RoZXIgcGF0Y2hlcy4gVGhlIGRlcGVuZGVuY2llcwpu
ZWVkIGZpeGluZy4gWW91IGNhbiBtYXliZSByZXRyeSBzaW5jZSBJIHVwZGF0ZWQgdGhlIHRpcC4g
WW91IHByb2JhYmx5CmRvbid0IG5lZWQgZGVwcyBhdCBhbGwgaW4gdGhpcyBjYXNlIGFjdHVhbGx5
LgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
