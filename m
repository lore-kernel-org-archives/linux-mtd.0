Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD89606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VZJfszPg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGQAMxWY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7olP70fp1+13+dFOeyVQB9XtcXja6SUE0RehRiJbpEA=; b=VZJfszPgcWHaueuwzzP+hRm7wK
	AfJau4D/lRxJ+9/dD4UKOvHKMsQ9foA3+dJOMZshSRqBJLhOsKQ9dgYIoGxXu6g6pz9D7zdVjxqeq
	1p/08bN9UKV6GInFs0mUmmkpVKzPqCaV4RagVIgBMw12tHIQFanPZzY2IFVu+NcIYWIdmSALqK5by
	XjSkemMXCitbkQtPD8wdMAsQS4OlVO3fgk/+TPXS3l1bpo2+acb1YaKjwnfAuLA1e3GbAY9WOLTs+
	jUv00sT5mqsdNYlfNzGVzT+7IhR0Uc49Md6/bf+BKQeowTc/xGpZtfgTsSybiWQNGg9T0stqALjHi
	ik5HfB+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcch-00000001k9u-02pJ;
	Fri, 04 Dec 2026 23:23:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZccY-00000001k7b-2LyD
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:23:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0B0544278;
	Fri,  4 Dec 2026 23:23:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE771F00936;
	Fri,  4 Dec 2026 23:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426597;
	bh=kKpDW3K+ECy8MZGdOQ+rilktvK4qFq/VswgcdsjPj3I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZGQAMxWYeEWoy9wnxg6lxJItmhV4k1VIpqMa9d8dCTR8Mjxn50+Dt9Jq5/OSSFjp7
	 fT/0ZTSL5Yt5dVMLil3bm3bqfelHGPAKWuHjaa6BV4t8pozMGqiD0KhB9sVnhOFAwO
	 J9aKVF3IdowpVt6us7bpwumztNUq1Brln7FnHUi0R0f8YGN7ps9v655tdi3yoD80je
	 2zMK1+QbomUFCgb/v31lz9bm0zYgftZq0K6g0EYpqjGDyoBLWiWLprkNS1tH+ZrYGg
	 FL3Jn276whAAevLJlb78g2618s64yUjTpNbwyFW9Q0DTD+k5M0isl7viQJht3pbrCb
	 g/WgkRaxtymRg==
Message-ID: <sashiko-outbox-250800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] mtdchar: finish OOB transfers after the data
 runs out
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>,
 =?utf-8?b?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-4-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
 <20261204-submit-mtdchar-page-chunking-v1-v3-4-2f36958a6e8d@gmail.com>
Date: Fri, 04 Dec 2026 23:23:17 +0000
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZGNoYXI6IG1pc3Np
bmcgdXBmcm9udCBPT0IgYm91bmRzIGNoZWNrIGNhdXNlcyBwYXJ0aWFsCiAgZmxhc2ggSS9PCi0g
W01lZGl1bV0gbXRkY2hhcjogcGVyLXBhZ2UgT09CIHdyaXRlIGNsYW1wIHNpbGVudGx5IGRyb3Bz
IE9PQiBwYWdlcyBvbgogIGRvY2czCi0gW0xvd10gbXRkY2hhcjogbXRkY2hhcl9yZWFkX2lvY3Rs
KCkgcmV0dXJucyBwYWdlLXJvdW5kZWQgcmVxLnN0YXJ0IHRvCiAgdXNlcgotLQoKY29tbWl0IGYx
Njg1NjY5NWNiYTJkNGExYjUzMjc5NjQyN2MzNjk3ODlkYmY4ZGUKQXV0aG9yOiBKYW1lcyBIaWxs
aWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KCm10ZGNoYXI6IGZpbmlzaCBPT0IgdHJh
bnNmZXJzIGFmdGVyIHRoZSBkYXRhIHJ1bnMgb3V0CgpUaGlzIGNvbW1pdCBrZWVwcyB0aGUgTUVN
V1JJVEUgYW5kIE1FTVJFQUQgaW9jdGwgbG9vcHMgcnVubmluZyB1bnRpbApib3RoIGRhdGEgYW5k
IE9PQiB0cmFuc2ZlcnMgY29tcGxldGUsIGNsYW1waW5nIE9PQi1vbmx5IHdyaXRlcyB0byBvbmUK
cGFnZSBhbmQgYWR2YW5jaW5nIHJlcS5zdGFydCBwYXN0IHBhZ2VzIHRvdWNoZWQgYnkgZWl0aGVy
IHN0cmVhbS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZGNoYXIuYyBiL2RyaXZlcnMv
bXRkL210ZGNoYXIuYwo+IGluZGV4IDQ1NGVjM2VjMGM5ODIuLjU3NWZlYTRhNjIzMDAgMTAwNjQ0
Cj4gLS0tIGEvZHJpdmVycy9tdGQvbXRkY2hhci5jCj4gKysrIGIvZHJpdmVycy9tdGQvbXRkY2hh
ci5jCgpbIC4uLiBdCgo+IEBAIC02ODQsNiArNjk4LDEwIEBAIG10ZGNoYXJfd3JpdGVfaW9jdGwo
c3RydWN0IG10ZF9pbmZvICptdGQsIHN0cnVjdCBtdGRfd3JpdGVfcmVxIF9fdXNlciAqYXJncCkK
PiAgCQlpZiAocmV0KQo+ICAJCQlicmVhazsKPiAgCj4gKwkJLyogUmF3IE5BTkQgYWNjZXB0cyBv
bmx5IG9uZSBwYWdlIHBlciBPT0Itb25seSB3cml0ZS4gKi8KPiArCQlpZiAoIW9wcy5sZW4pCj4g
KwkJCW9wcy5vb2JsZW4gPSBtaW5fdChzaXplX3QsIG9wcy5vb2JsZW4sIG10ZF9vb2JhdmFpbCht
dGQsICZvcHMpKTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gY2xhbXBpbmcgb3BzLm9vYmxlbiBo
ZXJlIGNhdXNlIG91dC1vZi1ib3VuZHMgTUVNV1JJVEUgcmVxdWVzdHMgdG8KcGFydGlhbGx5IHBy
b2dyYW0gZmxhc2ggYmVmb3JlIGZhaWxpbmcgd2l0aCAtRUlOVkFMPwoKbXRkY2hhcl93cml0ZV9p
b2N0bCgpIG9ubHkgdmFsaWRhdGVzIHJlcS5zdGFydCArIHJlcS5sZW4gYWdhaW5zdAptdGQtPnNp
emUgdXBmcm9udC4gIFByZXZpb3VzbHksIGEgc2luZ2xlLWNodW5rIE9PQi1vbmx5IHdyaXRlIHdo
b3NlCnJlcS5vb2JsZW4gZXhjZWVkZWQgdGhlIHJlbWFpbmluZyBkZXZpY2UgT09CIGNhcGFjaXR5
IHdhcyByZWplY3RlZAppbW1lZGlhdGVseSBieSBtdGRfY2hlY2tfb29iX29wcygpLiAgV2l0aCB0
aGUgcGVyLXBhZ2UgY2xhbXAsIGVhY2gKaXRlcmF0aW9uIHBhc3NlcyBtdGRfY2hlY2tfb29iX29w
cygpIGFuZCBpcnJldmVyc2libHkgcHJvZ3JhbXMgZmxhc2gKcGFnZXMgdXAgdG8gbXRkLT5zaXpl
IGJlZm9yZSBmaW5hbGx5IHJldHVybmluZyAtRUlOVkFMLgoKVGhlIHNhbWUgcmVncmVzc2lvbiBv
Y2N1cnMgaW4gbXRkY2hhcl9yZWFkX2lvY3RsKCkgbm93IHRoYXQKYWRqdXN0X29vYl9sZW5ndGgo
KSBpcyBjYWxsZWQgdW5jb25kaXRpb25hbGx5OiBhIHNpbmdsZS1jaHVuayBjb21iaW5lZApyZWFk
IHdpdGggYW4gb3V0LW9mLWJvdW5kcyByZXEub29ibGVuIG5vdyByZWFkcyB2YWxpZCBwYWdlcywg
b3ZlcndyaXRlcwp1c2VyIGJ1ZmZlcnMsIGFuZCB1cGRhdGVzIHJlcS5lY2Nfc3RhdHMgYW5kIHJl
dHVybmVkIGxlbmd0aHMgYmVmb3JlCmZhaWxpbmcgb24gdGhlIG5leHQgaXRlcmF0aW9uLiAgVmFs
aWRhdGluZyB0b3RhbCByZXEub29ibGVuIGFnYWluc3QgdGhlCnJlbWFpbmluZyBPT0IgY2FwYWNp
dHkgdXBmcm9udCAobWF0Y2hpbmcgbXRkX2NoZWNrX29vYl9vcHMoKSkgd291bGQKcHJlc2VydmUg
YXRvbWljIC1FSU5WQUwgcmVqZWN0aW9uIGZvciBib3RoIGlvY3Rscy4KCltTZXZlcml0eTogTWVk
aXVtXQpEb2VzIHNwbGl0dGluZyBtdWx0aS1wYWdlIE9PQi1vbmx5IHdyaXRlcyBpbnRvIHBlci1w
YWdlIGNhbGxzIHNpbGVudGx5CmRyb3AgT09CIHBhZ2VzIG9uIGRvY2czPwoKSW4gZHJpdmVycy9t
dGQvZGV2aWNlcy9kb2NnMy5jLCBkb2Nfd3JpdGVfb29iKCkgZGVsZWdhdGVzIE9PQi1vbmx5Cndy
aXRlcyB0byBkb2NfYmFja3VwX29vYigpLCB3aGljaCByZXF1aXJlcyBvb2JsZW4gPT0gRE9DX0xB
WU9VVF9PT0JfU0laRQphbmQgc3RhZ2VzIGEgc2luZ2xlIHBhZ2UgaW50byBkb2NnMy0+b29iX3dy
aXRlX2J1ZiBmb3IgYSBsYXRlciBkYXRhCndyaXRlIGluc3RlYWQgb2YgcHJvZ3JhbW1pbmcgZmxh
c2guICBQcmV2aW91c2x5LCBhIG11bHRpLXBhZ2UgT09CLW9ubHkKTUVNV1JJVEUgZmFpbGVkIHdp
dGggLUVJTlZBTDsgbm93LCBpbiBNVERfT1BTX1BMQUNFX09PQiBvciBNVERfT1BTX1JBVwptb2Rl
LCBlYWNoIGl0ZXJhdGlvbiBwYXNzZXMgb25lIHBhZ2UsIG92ZXJ3cml0aW5nIGRvY2czLT5vb2Jf
d3JpdGVfYnVmCmFuZCByZXR1cm5pbmcgMCB3aGlsZSBkaXNjYXJkaW5nIGFsbCBlYXJsaWVyIE9P
QiBwYWdlcy4KClsgLi4uIF0KCj4gQEAgLTgyNiwxMSArODM5LDcgQEAgbXRkY2hhcl9yZWFkX2lv
Y3RsKHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzdHJ1Y3QgbXRkX3JlYWRfcmVxIF9fdXNlciAqYXJn
cCkKPiAgCQkJYnJlYWs7Cj4gIAkJfQo+ICAKPiAtCQlpZiAodXNyX2RhdGEpCj4gLQkJCXJlcS5z
dGFydCArPSBvcHMucmV0bGVuOwo+IC0JCWVsc2UKPiAtCQkJcmVxLnN0YXJ0ICs9ICh1NjQpKG9w
cy5vb2JyZXRsZW4gLyBtdGRfb29iYXZhaWwobXRkLCAmb3BzKSkgKgo+IC0JCQkJICAgICBtdGQt
PndyaXRlc2l6ZTsKPiArCQlyZXEuc3RhcnQgPSBtdGRjaGFyX25leHRfb2Zmc2V0KG10ZCwgcmVx
LnN0YXJ0LCAmb3BzKTsKCltTZXZlcml0eTogTG93XQpTaG91bGQgbXRkY2hhcl9yZWFkX2lvY3Rs
KCkgYXZvaWQgcmV0dXJuaW5nIGEgcGFnZS1yb3VuZGVkIHJlcS5zdGFydCB0bwp1c2Vyc3BhY2U/
CgpCZWNhdXNlIHJlcSBpcyBjb3BpZWQgYmFjayB0byB1c2Vyc3BhY2UgYXQgdGhlIGVuZCBvZgpt
dGRjaGFyX3JlYWRfaW9jdGwoKSwgdXBkYXRpbmcgcmVxLnN0YXJ0IGluIHBsYWNlIHZpYQptdGRj
aGFyX25leHRfb2Zmc2V0KCkgbm93IHJldHVybnMgdGhlIG5leHQgcGFnZSBib3VuZGFyeSBvbiBw
YXJ0aWFsLXBhZ2UKY29tYmluZWQgcmVhZHMgaW5zdGVhZCBvZiBzdGFydCArIHJldGxlbi4gIFRy
YWNraW5nIHRoZSBsb29wIG9mZnNldCBpbiBhCmxvY2FsIHZhcmlhYmxlIHdvdWxkIGF2b2lkIGxl
YWtpbmcgdGhpcyBpbnRlcm5hbCBwYWdlLXJvdW5kaW5nIGludG8gdGhlCnJldHVybmVkIHN0cnVj
dHVyZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0
Y2hzZXQvMjAyNjEyMDQtc3VibWl0LW10ZGNoYXItcGFnZS1jaHVua2luZy12MS12My0wLTJmMzY5
NThhNmU4ZEBnbWFpbC5jb20/cGFydD00CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
