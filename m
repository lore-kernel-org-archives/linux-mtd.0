Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A30606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNp/iKhA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cXiCk6en
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fkuq8yY6unvOamz5HayGn28OeqoBmP7QMYwATUe9wpM=; b=eNp/iKhAQK/a0ec6QSvhZWxRVP
	tWPEdWQZLf6F/mkXXZetfBNp9KkkXnzDN9iUhxYAnE8+6zEbDT2PeOJ8+ILhQljAIVJgGwJBGef3A
	5iayDkf9Ws5lBdFlRgrwO7g82Kiw6pCxCBku8mNuraF9OMnpbRo72nf2e+ZF3XpFwZ+/yKNObYtEc
	T+/dJiTykTNJUS4Xkx/t5KTox9OOxXIBiNCEWmXIGmkWKbA4/vpGys6krqDbdjGx6zMhQbMKTxvtH
	hxaqnCnRZji7W858c6lnd8yWUpnpJsCnMt8yLm8tRATgmfOLjKtwbnELLsWC0q6ejNFbx3cGsZkNi
	pmE3gAlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlha-0000000DDJK-1wGr;
	Wed, 16 Dec 2026 09:53:38 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhX-0000000DDIJ-1QcO
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:36 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B6B864E419E0
	for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 09:53:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8492160887;
	Wed, 16 Dec 2026 09:53:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F387C103C1C5C;
	Wed, 16 Dec 2026 10:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797414811; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3gerrhQ/TNZ4e3qok5tvtt4a9ZEUP6o/wtYA2W+g9PI=;
	b=cXiCk6enukBdpTyL9Lze2KrZ4JuSy7JB/LRk7Ih1rs5yDCXf8DG9v6I3qYQmdMIDZ5h/r3
	7Gni4ogEQfSLyuYHQd40z1B4uZpn6T+HP/hur6ka8/wtErYUgDl/tuNAXS1TwuR0uq8a4w
	dq9iWIYcYEpk5ubtgqTaE4NkZUhz1hZIgf+EHaLiyNLYMLzoxsNRv+p8Jc/WonWA1xLhkg
	6EmbHaMy9FDmJ4bm3zRu9iXxUlIz8JWOX6SSJ+f3xVACR3Sq0SPcZ1Ato4tZ5b9E1QzDlS
	K1rzTyKb341BwmeiO+LQ3yONfPV0dcQDUSdKJ4/9Aybinb6yA5zatey2lBubRg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-bot@kernel.org,  Richard Weinberger <richard@nod.at>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Jacky Huang <ychuang3@nuvoton.com>,
  Shan-Chun Hung <schung@nuvoton.com>,  Hui-Ping Chen
 <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
In-Reply-To: <20261216091508.GK87716@kernel.org> (Lee Jones's message of "Wed,
	16 Dec 2026 09:15:08 +0000")
References: <20261210120417.2190495-1-lee@kernel.org>
	<20261210120417.2190495-11-lee@kernel.org>
	<sashiko-outbox-261033@kernel.org> <87pkv2fqeg.fsf@bootlin.com>
	<20261216091508.GK87716@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 10:53:26 +0100
Message-ID: <875wwtft61.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015335_517001_07F9B851 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cj4+ID4gICoqKiBERUFETE9DSyAqKioKPj4gPgo+PiA+IENQVTA6IG1hMzVfbmFuZF9od2VjY19p
bml0KCkgLT4gZGV2bV9rcmVhbGxvYyguLi4sIEdGUF9LRVJORUwpCj4+ID4gQ1BVMTogcGFnZW91
dCgpIC0+IHN3YXBfd3JpdGVvdXQoKSAtPiAuLi4gLT4gbXRkX3F1ZXVlX3JxKCkgLT4KPj4gPiAg
ICAgICBtdGRzd2FwX3dyaXRlX2Jsb2NrKCkgLT4gbXRkX3dyaXRlKCkgLT4gbmFuZF9nZXRfZGV2
aWNlKCkKPj4gPgo+PiA+IFRoaXMgdHJpZ2dlcnMgYSBsb2NrZGVwIGNpcmN1bGFyIGRlcGVuZGVu
Y3kgd2FybmluZywgYW5kIGNhbiBkZWFkbG9jayBpZgo+PiA+IHJlY2xhaW0gd3JpdGVzIHRvIGFu
IGFscmVhZHktcmVnaXN0ZXJlZCBzaWJsaW5nIGNoaXAgd2hpbGUgYW5vdGhlciBjaGlwCj4+ID4g
aXMgYmVpbmcgcHJvYmVkIHVuZGVyIG1lbW9yeSBwcmVzc3VyZS4KPj4gPgo+PiA+IFVzaW5nIEdG
UF9OT0lPIGZvciBkZXZtX2tyZWFsbG9jKCkgYXZvaWRzIGVudGVyaW5nIHJlY2xhaW0gSS9PIHVu
ZGVyCj4+ID4gbmFuZC0+Y29udHJvbGxlci5sb2NrLgo+PiAKPj4gVGhpcyBkZWFkbG9jayBjYW4g
b25seSBoYXBwZW4gZHVyaW5nIHByb2JlLCBhZnRlciBmaXJzdCBjaGlwIGhhcwo+PiByZWdpc3Rl
cmVkIGFuZCBiZWZvcmUgc2Vjb25kIGNoaXAgaXMgcmVnaXN0ZXJlZCAodGlnaHQgd2luZG93KSBp
biBjYXNlcwo+PiB3aGVyZSB0aGF0IHNlY29uZCBjaGlwIHdvdWxkIGJlIGJpZ2dlciwgd2l0aCBh
biBtdGRzd2FwIGNvbmZpZ3VyYXRpb24KPj4gYWxyZWFkeSBzZXQgaW4gdGhpcyBzaG9ydCB0aW1l
IGZyYW1lLCB1bmRlciBoZWF2eSBtZW1vcnkgcHJlc3N1cmUuCj4+IAo+PiBTYWlkIG90aGVyd2lz
ZTogbm90IHByYWN0aWNhbGx5IHJlYWNoYWJsZS4KPj4gCj4+IE9uZSBtYXkgd2FudCB0byBjbGVh
ciB0aGF0IGxvY2tkZXAgd2FybmluZyB0aG91Z2gsIGJ1dCBJJ2xsIHRha2UgdGhlCj4+IHBhdGNo
IG5ldmVydGhlbGVzcy4KPgo+IFRoYW5rIHlvdSBNaXF1w6hsLgoKSSBhY3R1YWxseSBmYWNlZCB0
aGUgc2FtZSBpc3N1ZSBpbiBteSBDYWRlbmNlIGZpeGVzIHNlcmllcy4gVGhlIGxvY2tpbmcKYXBw
cm9hY2ggcHJvcG9zZWQgYnkgdGhlIExMTXMgKGluIG15IGNhc2UgYXMgd2VsbCkgaXMgdGhlIHdy
b25nIG9uZS4gVGhlCmdvb2Qgd2F5IHRvIGhhbmRsZSB0aGlzIHNpdHVhdGlvbiBpcyB0byBtaW1p
YyB3aGF0IG90aGVyIGRyaXZlcnMgZG8sCmxpa2UgdGhlIHN1bnhpIGRyaXZlcjogcmVnaXN0ZXIg
YWxsIHRoZSBjaGlwcyBhdCBvbmNlIGFmdGVyIHRoZXkgaGF2ZQphbGwgYmVlbiBzY2FubmVkLiBU
aGlzIHdheSB3ZSBubyBsb25nZXIgaGF2ZSBhbnkgcmFjZSB3aXRoIGNoaXBzCnN0YXJ0aW5nIHRv
IGJlaW5nIHVzZWQgd2hpbGUgY29udHJvbGxlci13aWRlIHJlc3NvdXJjZXMgKHN1Y2ggYXMgdGhp
cwpidWZmZXIpIGFyZSBiZWluZyBtb2RpZmllZC4gTm8gbmVlZCBmb3IgdGhlIGNvbnRyb2xsZXIg
bG9jayBmb3IgdGhhdC4KCklmIHlvdSBkb24ndCBtaW5kLCBJIGltcGxlbWVudGVkIHRoaXMgYXBw
cm9hY2ggYm90aCBmb3IgdGhlIENhZGVuY2UgYW5kCnRoZSBOdXZvdG9uIGRyaXZlcnMgaW4gbXkg
c2VyaWVzLCBzbyBJIHdpbGwgZHJvcCBwYXRjaCAxMC8xMCBmcm9tIHRoaXMKc2VyaWVzIGFuZCBh
cHBseSB0aGUgb3RoZXIgYXBwcm9hY2ggaW5zdGVhZC4gSSBiZWxpZXZlIGl0J3MgYSBiZXR0ZXIK
YXBwcHJvYWNoIHdoaWNoIGFsc28gcHJldmVudHMgdGhlc2UgKHVucmVhY2hhYmxlKSBsb2NrZGVw
IHdhcm5pbmdzLgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBs
aXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRk
Lwo=
