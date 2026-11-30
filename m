Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20878606A32C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 09:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bt8qbv9Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mCurjkJE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DpBNEwfY/ZiXJB6it7WhH/+kwg8ZLIN3pSxaHa3WeVg=; b=bt8qbv9YEEpMBd2arRssIfGe4c
	namgJMMXqkrded/zvkIOza69MwgrvYonGav7tHX+oskcKx+Mrgk8hmtJPL8MDO6fTJ9hdCKOxP1uo
	EAzbj3ZTyL7UKV3Ls73BqSQUKWhxd6VmH2PxOa+vHsG1xeGOFC1gkzbiwwPxbA1nPjBjYASLo0XFn
	OdEicb0FOem7BG3cdHK/UYyC0/692l5shLjFbtyZrymENtkFsaFk7DtF/JYQIsTVa+y3ze/cVJxZ1
	+BFhmYeM4/UuMYFz2g0CiXZMgSvwLp7lI3i5vWkXTRuZfZ4s15klBo2qclIDC860uHuGWcQ6IQvgt
	C0DBQpPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxND-00000003tn3-3EJC;
	Mon, 30 Nov 2026 09:08:35 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxN9-00000003tlV-4C8W
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 09:08:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3E9864E41763;
	Mon, 30 Nov 2026 09:08:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0B5B36007C;
	Mon, 30 Nov 2026 09:08:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 24A8A11EA0D69;
	Mon, 30 Nov 2026 10:08:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796029705; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=11ash5/WRLSy0/9O5a/kSF9F1RYKbG07Pcze10hweoo=;
	b=mCurjkJEuLrv4aRkwWVJXNRnwXI7hcoVCgbKL4APAhhFbpMn2fuXvYWyurf9NUCw/j0M7S
	Li+r5H+mmadkejrDs8iPu1hxSB8xYfHjnFACaADWUiP9vZuSDD6dGibyxVEFIU+y+MSebn
	58SYDNr/TxGldC9u+Wg+PL9VfR+A7V7He40+R++qoZZ1HFUA7vdY0EhW3sCAnlQXIlfMGJ
	IpR3xHBkrhJygmny2RuoseAE62PuQ1NDWwWeFa7gy1ME01jUDm8orSCe5ebjpp2SzzpmZn
	w9zg7LxV5oHSBf74M77Cptwn8JZLrb9/OXPZw/hV0OQGQSWnF+XLShyjFqQv8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Orgad Shaneh <orgads@gmail.com>,  richard@nod.at,  vigneshr@ti.com,
  tsbogend@alpha.franken.de,  linux-mtd@lists.infradead.org,
  linux-mips@vger.kernel.org,  linux-kernel@vger.kernel.org,
  kaloz@kernel.org,  ulli.kroll@googlemail.com,  john@phrozen.org,
  nico@fluxnic.net,  dwmw2@infradead.org,  corbet@lwn.net,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mtd: point() for cfi_cmdset_0002, on simple maps
 only
In-Reply-To: <CAD++jLm9jg80-W+OFZwEwzG289mS+s-_MbVy+DqBFDqCwWbibg@mail.gmail.com>
	(Linus Walleij's message of "Mon, 30 Nov 2026 01:09:46 +0100")
References: <20261117214141.3826637-1-orgads@gmail.com>
	<CAD++jLm9jg80-W+OFZwEwzG289mS+s-_MbVy+DqBFDqCwWbibg@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 30 Nov 2026 10:08:20 +0100
Message-ID: <87mrqq3cvv.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_010832_178798_BC13895A 
X-CRM114-Status: GOOD (  11.09  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMzAvMTEvMjAyNiBhdCAwMTowOTo0NiArMDEsIExpbnVzIFdhbGxlaWogPGxpbnVzd0BrZXJu
ZWwub3JnPiB3cm90ZToKCj4gT24gVHVlLCBOb3YgMTcsIDIwMjYgYXQgMTA6NDHigK9QTSBPcmdh
ZCBTaGFuZWggPG9yZ2Fkc0BnbWFpbC5jb20+IHdyb3RlOgo+Cj4+IGpmZnMyIHNjYW5zIGEgZmxh
c2ggaW4gcGxhY2UgdGhyb3VnaCBtdGRfcG9pbnQoKSB3aGVuIHRoZSBjaGlwIGRyaXZlcgo+PiBv
ZmZlcnMgaXQsIGFuZCBjb3BpZXMgZXZlcnkgdXNlZCBlcmFzZWJsb2NrIG90aGVyd2lzZS4gY2Zp
X2NtZHNldF8wMDAyCj4+IGhhcyBubyBwb2ludCgpLCBzbyBhbiBPY3Rlb24gQ042NjM1IGJvYXJk
IHdpdGggYSAxMDAgTUIgamZmczIKPj4gcGFydGl0aW9uIG9uIGFuIDgtYml0IE0yOUVXIHNwZW5k
cyAxNS0zMCBzIG1vdW50aW5nIGl0IGF0IGV2ZXJ5IGJvb3QuCj4+Cj4+IDEvNCBsZXRzIHBvaW50
KCkgdGhyb3VnaCBvbmx5IGZvciBtYXBzIHJlYWQgdGhyb3VnaCB0aGUgc2ltcGxlCj4+IGFjY2Vz
c29yczsgY2ZpX2NtZHNldF8wMDAxLCBscGRkciwgbWFwX3JhbSBhbmQgbWFwX3JvbSBwb2ludCB0
b2RheSBhdAo+PiBtYXBzIHdob3NlIG93biBhY2Nlc3NvcnMgc3dhcCBieXRlcywgc3dpdGNoIHBp
bnMgb3IgbG9jayB0aGUgYnVzLgo+PiAyLzQgYWRkcyBwb2ludCgpIHRvIGNmaV9jbWRzZXRfMDAw
MiBiZWhpbmQgdGhhdCBnYXRlLgo+PiAzLzQgZ2l2ZXMgZWFjaCBPY3Rlb24gZmxhc2ggZGV2aWNl
IGl0cyBvd24gbWFwLgo+PiA0LzQgbGV0cyB0aGF0IG1hcCB1c2UgdGhlIHNpbXBsZSBhY2Nlc3Nv
cnMgd2hlbiBubyBlTU1DIHNoYXJlcyB0aGUKPj4gYm9vdCBidXMuIDMvNCBhbmQgNC80IGJ1aWxk
IGFsb25lLCBidXQgNC80IG9ubHkgcGF5cyBvZmYgd2l0aCAxLzQgYW5kCj4+IDIvNCwgc28gdGFr
aW5nIGFsbCBmb3VyIHRocm91Z2ggbXRkIHdpdGggYW4gYWNrIGZyb20gVGhvbWFzIHNlZW1zCj4+
IHNpbXBsZXN0Lgo+Cj4gSSBndWVzcyBJIHNob3VsZCB0ZXN0IHRoaXMgb24gdGhlIGl4cDR4eCBi
dXQgZG9uJ3QgaGF2ZSB0aW1lIHJpZ2h0Cj4gbm93LCB0aGUgcGF0Y2hlcyBzZWVtIHNvdW5kIHNv
Ogo+IEFja2VkLWJ5OiBMaW51cyBXYWxsZWlqIDxsaW51c3dAa2VybmVsLm9yZz4KCkdyZWF0LCB0
aGFua3MgZm9yIHRoZSBmZWVkYmFjay4gSSdsbCB3YWl0IGEgYml0IGZvciBWaWduZXNoIHRvIGdp
dmUgaGlzCmZlZWRiYWNrIGFzIHdlbGwsIGJ1dCBvdGhlcndpc2UgSSdsbCBldmVudHVhbGx5IHRh
a2UgaXQgdGhlbi4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
