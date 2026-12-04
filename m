Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEAA606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wfHtegR7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xgi8hOlR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VOOmxIV/ZUKAYoCkIOXLS01kgWUVYmivTTlLuDphhrA=; b=wfHtegR7E7GjizHYl7B/w5+5LX
	liy/uRqzpKKRXdjhfMWaAJGGIdu10tGZ1A3+uyBRZbGLOsmKFNe3S/eWguCz5qXHxbmRzngsjfBtJ
	IKB14ThjuBHcooax0DIUSbpE4addBCS9pSmybTsunRW5q58TAB3+JxdjnZqwF+PuUMXPX6SlMweq7
	IoiefRTjtfi5SgZgvV+aTxT+rkqzSHNZ7m2zRnhHZkhQ2aJ1trh2CsHHGopB5s2QdXRodW3+MyX1L
	INxxRhZUncX0MseDiQVnMnU4mCB/JCDV1O4P2K3rkFg7CebtE/gCJFFx3Nqs5dENa3R9XRZlFBzV5
	nPnpaw1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbA0-00000001aaI-1mcV;
	Fri, 04 Dec 2026 21:49:44 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb9p-00000001aYC-2QkG
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:49:42 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 41A1FC026DD;
	Fri,  4 Dec 2026 21:49:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 33EE4603C4;
	Fri,  4 Dec 2026 21:49:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2EDD611EA17C9;
	Fri, 04 Dec 2026 22:49:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420966; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=zDphm5weQT538LaKn7QQhOaJaf0EDtGmpNJUgU0+jIg=;
	b=Xgi8hOlRfro55Vorb31/ebrAOvk8xHExg7r6v/6egmn6HrMWkqynSx7S3H9gDyBdCxTFQV
	sBa7N9JP5Jw7ajbU9nOXBPzsZx2+dhwCKkVIFuGnZ0BQWqffjRr8iDOOARGrX2ucDlOER7
	LYlNPm38+aPmtOmHNAoY7RdF7THUd6+jrUvj3dwc8k1zAshAOdstpJ+cO5m9oNYWJ683tI
	mtSestDA9tPakEOvttkuqLWAacI31nRpxrUXBeSCY9gnyN8x6gC7ax6ypL+v5B/HgjdXdy
	lK+GlK707mUrqXWCjcXtZvcURs0T9DPXkaE1LVBIS686+IuSjqeXdLbQcoo3Mg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra
 <vigneshr@ti.com>, Michael Walle <michael@walle.cc>, Pratyush Yadav
 <pratyush@kernel.org>, Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 linux-mtd@lists.infradead.org, Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [GIT PULL] mtd: Fixes for 7.4-rc6
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 22:49:21 +0100
Message-ID: <87pkvg4sym.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_134941_656494_494F482A 
X-CRM114-Status: UNSURE (   8.24  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpUaGlzIGlzIGEgZml4ZXMgTVREIFBSIGZvciA3LjQtcmM2LgoKVGhhbmtzLApNaXF1
w6hsCgpUaGUgZm9sbG93aW5nIGNoYW5nZXMgc2luY2UgY29tbWl0IDc0NzVlYThiNTg2MTZiMzNj
MDRhZmI5NzZjZjBmYmFhZDlkZDYzZmI6CgogIExpbnV4IDcuNC1yYzIgKDIwMjYtMTEtMDggMTY6
MjI6MjAgLTA4MDApCgphcmUgYXZhaWxhYmxlIGluIHRoZSBHaXQgcmVwb3NpdG9yeSBhdDoKCiAg
Z2l0Oi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L210ZC9saW51eC5n
aXQgdGFncy9tdGQvZml4ZXMtZm9yLTcuNC1yYzYKCmZvciB5b3UgdG8gZmV0Y2ggY2hhbmdlcyB1
cCB0byAxNGI2ODMwMzM1ZWI2ZDcwZGVjN2EyMzUwOTRkNjZjMjJkMzhlYjA3OgoKICBtdGQ6IHNw
aW5hbmQ6IHNldCByZXF1ZXN0IHR5cGUgZXhwbGljaXRseSBpbiBzcGluYW5kX3tpcyxtYXJrfWJh
ZCgpIGZ1bmN0aW9ucyAoMjAyNi0xMS0yMCAxNjowNjo1NyArMDEwMCkKCi0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KU2luY2Ug
d2UgcmVjZWl2ZSBtb3N0bHkgImZpeGVzIiB0aGVzZSBkYXlzLCBvbmx5IGEgZmV3IGltcG9ydGFu
dCBwYXRjaGVzCmhhdmUgYmVlbiBzZWxlY3RlZCBmb3IgdGhpcyBmaXhlcyBQUi4gQW1vbmcgdGhl
bSwgdHdvIHNwaW5hbmQgY29yZQpmaXhlcywgb25lIGFyb3VuZCB0aGUgdXNlIG9mIHRoZSBpcy9t
YXJrIGJhZCBmdW5jdGlvbnMsIGFuZCB0aGUgb3RoZXIgb24KY29udGludW91cyByZWFkcy4gT24g
Q0ZJLCBhIHJlY2VudCBjaGFuZ2UgbGVhZCB0byBhIHJlZ3Jlc3Npb24gd2hpY2ggaXMKYWxzbyBu
b3cgZml4ZWQuIFNhbWUgZm9yIFNQSS1OT1IsIGEgcmV3b3JrIGJyb2tlIG9jdGFsIGNoaXBzIGJ5
IG5vdAp0YWtpbmcgdGhlbSBpbnRvIGFjY291bnQuIEZpbmFsbHksIGEgcGFnZSBjYWxjdWxhdGlv
biBpcyBmaXhlZCBvbgpzYW1zdW5nIGNoaXBzIGFuZCB0aGVpciBjb3JyZWN0IGdlb21ldHJ5IGlz
IG5vdyByZXBvcnRlZC4KCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KRnJpZWRlciBTY2hyZW1wZiAoMSk6CiAgICAgIG10ZDog
c3BpbmFuZDogRG8gbm90IHJlLWVuYWJsZSBjb250aW51b3VzIHJlYWRzIHZldG9lZCBkdXJpbmcg
dmFyaWFudCBzZWxlY3Rpb24KCkdhYm9yIEp1aG9zICgxKToKICAgICAgbXRkOiBzcGluYW5kOiBz
ZXQgcmVxdWVzdCB0eXBlIGV4cGxpY2l0bHkgaW4gc3BpbmFuZF97aXMsbWFya31iYWQoKSBmdW5j
dGlvbnMKCkhhaWJvIENoZW4gKDEpOgogICAgICBtdGQ6IHNwaS1ub3I6IGNsZWFyIHRoZSBkZWZh
dWx0IHJlYWRfc3IyIG9wY29kZSBmb3IgT2N0YWwgRFRSIGZsYXNoZXMKCk9yZ2FkIFNoYW5laCAo
MSk6CiAgICAgIG10ZDogY2ZpX2NtZHNldF8wMDAyOiBhbHNvIGNsYW1wIHRoZSB3cml0ZSBidWZm
ZXIgb2YgYW4geDE2IHBhcnQgc3RyYXBwZWQgdG8geDgKClNodWFpIExpdSAoMSk6CiAgICAgIG10
ZDogcmF3bmFuZDogc2Ftc3VuZzogZml4IHBhZ2VzX3Blcl9lcmFzZWJsb2NrIGNhbGN1bGF0aW9u
CgogZHJpdmVycy9tdGQvY2hpcHMvY2ZpX2NtZHNldF8wMDAyLmMgfCAxMyArKysrKysrLS0tLS0t
CiBkcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5kX3NhbXN1bmcuYyB8ICA2ICsrKy0tLQogZHJpdmVy
cy9tdGQvbmFuZC9zcGkvY29yZS5jICAgICAgICAgfCAyNSArKysrKysrKysrKysrKystLS0tLS0t
LS0tCiBkcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYyAgICAgICAgICB8ICA2ICsrKysrKwogZHJp
dmVycy9tdGQvc3BpLW5vci9taWNyb24tc3QuYyAgICAgfCAxMCArKysrKysrKysrCiBkcml2ZXJz
L210ZC9zcGktbm9yL3NmZHAuYyAgICAgICAgICB8IDExICsrKysrKysrKysrCiBpbmNsdWRlL2xp
bnV4L210ZC9zcGluYW5kLmggICAgICAgICB8ICA0ICsrKysKIDcgZmlsZXMgY2hhbmdlZCwgNTYg
aW5zZXJ0aW9ucygrKSwgMTkgZGVsZXRpb25zKC0pCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGlu
ZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
bXRkLwo=
