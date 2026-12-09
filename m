Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59DE606A681
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 13:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mGR7o8kw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hl6UE92X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BSmcWx0xvDbBuoSLPSe7XK+7pKg678CSPhiAe3sH6gI=; b=mGR7o8kwX2FnF7gkYMdWOzSSeW
	09RqaR2PQFn8mMnABdrFC2oDkeINWuLBgDF3r/fOM6BwfZnsUL+VTNF5LQ9osdx/Bh1d6WRnWVCV1
	YFSXxL99zYzhGZQH/HziClVlC9JPtHMch/nlGb/7ZyhpduX720XRvyngCGJaQLZiXjb+cCZSk/Br3
	9MoRTXF3P20k4JDjfU1o02c0c7AheotNzC26GtWZ04Q5LNVwUaqpzmbNSH/n+jq/sI+JspBF9AonC
	iUJQT5t+Z8q52UtaCVjWYHQ3OXgUNSayFuiybTBcn0+yDWE5R8wSZoqRNswcqUya7R/w5pCEZK/St
	2X6dYQBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI3I-0000000CBBb-1zEG;
	Wed, 09 Dec 2026 13:49:48 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI3G-0000000CBAR-2KoC
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 13:49:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AF2C31A19E0
	for <linux-mtd@lists.infradead.org>; Wed,  9 Dec 2026 13:49:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7D6EE601DE;
	Wed,  9 Dec 2026 13:49:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3396C11ED173A;
	Wed, 09 Dec 2026 14:49:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824178; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SsjnTscKXUO8RpIzPh9Sd1XwBRaUjMCOU5Y/JfyBUXo=;
	b=Hl6UE92XzrZ8ALcMvHZU+WCqAC2uJQHeQVddg4Bs18dEJVgTzWLJod25rJC0t3WzVU6Nrx
	bZ8dfUTHD4WfjSfe7H5hLA0WhaAVNB/RUcH88UChGcGgt+gR9LTXl5bDfr7Bx4NhBOr74v
	6t1stLAkJlCfjIv1QrK/XFhc0ZkPf4ICTkrSP70vS6evL6mX8IxYZHvR/NY5dccHZJlEoM
	kc1ntJXg3z7LGZ7my9uQe/cQYTIWaLfmYnaD5ao6tRb45iLYjHqYr2zx5bGJvEqk2/j7RO
	HBISXFRXi3UIUR60HeFyFXu+BnCIgVPLglZorRLh21VJ7ZVoZCVxh6Sab7AfCA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Alan Borzeszkowski"
 <alan.borzeszkowski@linux.intel.com>,  sashiko-reviews@lists.linux.dev,
  "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
In-Reply-To: <sashiko-outbox-249668@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 04 Dec 2026 11:23:59 +0000")
References: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
	<sashiko-outbox-249668@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 14:49:34 +0100
Message-ID: <87o6au36oh.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054946_763514_A5DD4ACB 
X-CRM114-Status: GOOD (  15.72  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFlbCwKCk9uIDA0LzEyLzIwMjYgYXQgMTE6MjM6NTkgR01ULCBzYXNoaWtvLWJvdEBr
ZXJuZWwub3JnIHdyb3RlOgoKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W01lZGl1bV0gbXRkOiBzcGktbm9yOiBzcGlfbm9yX290cF9sb2NrX3NyMigpIGNsb2JiZXJzIFNS
MiB3aGVuCj4gICByZWFkX3NyMiBpcyB1bnNldAo+IC0tCj4KPiBjb21taXQgOTQ1NDA3MTM2NmFh
OWUzNDcwODA4ODdmZTAwYzU0YjE0ZDBlOTJjMwo+IEF1dGhvcjogTWlxdWVsIFJheW5hbCA8bWlx
dWVsLnJheW5hbEBib290bGluLmNvbT4KPgo+IG10ZDogc3BpLW5vcjogUmVwb3J0IG1pc3Npbmcg
U1IyIHN1cHBvcnQgYXMgLUVPUE5PVFNVUFAKPgo+IFRoaXMgY29tbWl0IGNoYW5nZXMgc3BpX25v
cl9yZWFkX3NyMigpIHRvIHJldHVybiAtRU9QTk9UU1VQUCBpbnN0ZWFkIG9mCj4gLUVJTlZBTCB3
aGVuIHBhcmFtcy0+b3Bjb2Rlcy5yZWFkX3NyMiBpcyB1bnNldCwgYWxsb3dpbmcgT1RQIE5WTUVN
Cj4gcmVnaXN0cmF0aW9uIHRvIGlnbm9yZSB1bnN1cHBvcnRlZCBTUjIgcmVhZHMgaW5zdGVhZCBv
ZiBmYWlsaW5nIHByb2JlLgo+Cj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2Nv
cmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4+IGluZGV4IGEwNGQyMmQyZTJlMWMu
LjIzNzRlMWY1ZmFkYjkgMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5j
Cj4+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4+IEBAIC04NDIsNyArODQyLDcg
QEAgaW50IHNwaV9ub3JfcmVhZF9zcjIoc3RydWN0IHNwaV9ub3IgKm5vciwgdTggKnNyMikKPj4g
IAlzdHJ1Y3Qgc3BpX25vcl9mbGFzaF9wYXJhbWV0ZXIgKnBhcmFtcyA9IG5vci0+cGFyYW1zOwo+
PiAgCj4+ICAJaWYgKCFwYXJhbXMtPm9wY29kZXMucmVhZF9zcjIpCj4+IC0JCXJldHVybiAtRUlO
VkFMOwo+PiArCQlyZXR1cm4gLUVPUE5PVFNVUFA7Cj4+ICAKPj4gIAlyZXR1cm4gc3BpX25vcl9y
ZWFkX3NyX2xsKG5vciwgcGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyLCBzcjIsIDEpOwo+PiAgfQo+
Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gRG9lcyBhbGxvd2luZyBwcm9iZSB0byBzdWNjZWVkIHdp
dGggb3Bjb2Rlcy5yZWFkX3NyMiB1bnNldCBleHBvc2UKPiBzcGlfbm9yX290cF9sb2NrX3NyMigp
IHRvIGNsb2JiZXJpbmcgU1IyPwoKWWVzLCB0aGF0J3Mgb24gcHVycG9zZS4KCj4gT24gSW50ZWwg
U1BJIGFuZCBzaW1pbGFyIGNvbnRyb2xsZXJzIHRoYXQgc3VwcG9ydCBXUlNSIHdpdGhvdXQgUkRD
UiwKPiBzcGlfbm9yX3NwaW1lbV9hZGp1c3RfaHdjYXBzKCkgY2xlYXJzIG9wY29kZXMucmVhZF9z
cjIgd2hpbGUgbGVhdmluZwo+IHdyaXRlX3NyMV9hbmRfc3IyIGFuZCB0aGUgTVREIE9UUCBjYWxs
YmFja3MgYWN0aXZlLiAgT25jZSByZWdpc3RlcmVkLAo+IE9UUExPQ0sgcnVucyBzcGlfbm9yX290
cF9sb2NrX3NyMigpIC0+IHNwaV9ub3JfcmVhZF9zcjFfYW5kX3NyMigpOgo+Cj4gZHJpdmVycy9t
dGQvc3BpLW5vci9jb3JlLmM6c3BpX25vcl9yZWFkX3NyMV9hbmRfc3IyKCkgewo+ICAgICAuLi4K
PiAJaWYgKG5vci0+cGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyKQo+IAkJcmV0ID0gc3BpX25vcl9y
ZWFkX3NyMihub3IsICZzclsxXSk7Cj4gCWVsc2UKPiAJCXNyWzFdID0gMDsKPgo+IAlyZXR1cm4g
cmV0Owo+IH0KPgo+IEJlY2F1c2Ugc3JbMV0gaXMgc3ludGhlc2l6ZWQgYXMgMCwgc3BpX25vcl9v
dHBfbG9ja19zcjIoKSB3cml0ZXMKPiBzclsxXSB8PSBsb2NrX2JpdCB2aWEgc3BpX25vcl93cml0
ZV9zcjFfYW5kX3NyMl9hbmRfY2hlY2soKS4gIFRoYXQKCkkgd29uZGVyIGlmIHdlIHNob3VsZCBk
cm9wIHNyMV9hbmRfc3IyIGZvciB0aGVzZT8gSW4gYW55IGNhc2UgdGhhdCdzIGFuCmFub3RoZXIg
cGF0Y2guCgo+IGNsZWFycyBhbGwgb3RoZXIgbm9uLXZvbGF0aWxlIFNSMiBiaXRzIChzdWNoIGFz
IFFFIGFuZCBDTVApLCBza2lwcyBTUjIKClFFIGJpdCBjYW5ub3QgYmUgaW4gU1IyIHdoaWxlIFNS
MiBpcyBub3Qgc2V0LgpDTVAgaXMgb25seSBhIFdpbmJvbmQgY2FwYWJpbGl0eSBmb3Igbm93LiBB
bGwgdGhlaXIgY2hpcHMgaGF2ZSBTUjIKc3VwcG9ydC4gSXQgd291bGQgYmUgYSBiaXQgc2lsbHkg
dG8gdXNlIFNSMiBmb3IgdGhlIFdQIGFuZCBub3QgaGF2ZSBTUjIKc3VwcG9ydCBhY3R1YWxseS4K
ClNvIEkgdGhpbmsgdGhpcyBwYXRjaCBzaG91bGQgZ28gYXMtaXMuCgpDaGVlcnMsCk1pcXXDqGwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
