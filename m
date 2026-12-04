Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ACA606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p408mHPI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6EDIdnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4+xFotAHM+eojvjg3FrMo0s0wfZxnXOiswszW45DZlg=; b=p408mHPIWQtZw7bMfIbhj27D1r
	o4uhc/lfz1XGwzHIGFP8gWReiKD5PcSuXaqm1kaE//QU4bchjUbe7Edc4EmeLTwUK8I9JKX+9n+Ee
	NjCBJLZkghIlkHqrFg3YydwPsLizWqXnFZB8pNt1PXuKHu4Rz0UYCyN9TGTZVJHlHC3fPTgKXvkQ2
	o3JTj1P/PKWHsiX1ulj9BzmBn/LADqOwaFIvjk0isMI1O8u6OaSJlborZzMUzsYKi5zoz7/Xu+hYC
	Mp5q4AwVEwbd0CGNoFMjSIiMrkQH7N6e6G+YUJLXawO1gL1M5fxmF9Ze+cI+FBjUY81zDSG5jywqj
	eV5YaFWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcaB-00000001jvg-0f0Y;
	Fri, 04 Dec 2026 23:20:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcZz-00000001jvP-0TMT
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:20:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4586A60E90;
	Fri,  4 Dec 2026 23:20:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E531F0093B;
	Fri,  4 Dec 2026 23:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426438;
	bh=I40EqnQwEIU3e7O62BBhvHRrR37NhgPhC4iC1J+NspY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6EDIdnS/9GnfdV+kv+OpfXrI+bWbKyG6BljJ1O8rMJhQjKjtmBEwmTl3gfmS9zeB
	 fZt5Y+aEdezHNyavlBdkPUI9M92F2cbiBEhkP2z3C6PNrTyY87GbmwXAmj3NnmDDp4
	 HOv34DCLHIBoIx5pMYt65u29I+GVcDfWG5QAHUWmDsFW/C0aJWRu1RkCOVPuAySP8v
	 Wa5OZHWDso/WAqbF03aDh8usMarZ4T6dWYA7YOyFesFnA8MrfrxwcvM3uIHj9blxB5
	 pc92mYYQt+an6sgJBEpV0XGtAXzQImPjGylpmenZHcHdtWO3FB/fnlmzFEeJHS5udT
	 2vh4QArLfauPg==
Message-ID: <sashiko-outbox-250797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] mtdchar: keep OOB chunks aligned with their data
 pages
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>,
 =?utf-8?b?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-3-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
 <20261204-submit-mtdchar-page-chunking-v1-v3-3-2f36958a6e8d@gmail.com>
Date: Fri, 04 Dec 2026 23:20:37 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkY2hhcjogbXRkY2hh
cl9yZWFkX2lvY3RsKCkgbXV0YXRlcyByZXEuc3RhcnQgcmV0dXJuZWQgdG8KICB1c2Vyc3BhY2UK
LS0KCmNvbW1pdCBjZTlkZTJjYWYxYmVhNTg0ZDYxMmM4NjE4NGYxMmQ2ZWVkYjg5YTE3CkF1dGhv
cjogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+CgptdGRjaGFyOiBr
ZWVwIE9PQiBjaHVua3MgYWxpZ25lZCB3aXRoIHRoZWlyIGRhdGEgcGFnZXMKClRoaXMgY29tbWl0
IGFkdmFuY2VzIHRoZSBmbGFzaCBvZmZzZXQgaW4gT09CLW9ubHkgTUVNUkVBRCBhbmQgTUVNV1JJ
VEUKcmVxdWVzdHMgYnkgdGhlIG51bWJlciBvZiBwYWdlcyB0cmFuc2ZlcnJlZCwgcm91bmRzIGlu
dGVybWVkaWF0ZSBPT0IKY2h1bmtzIGRvd24gdG8gd2hvbGUgcGFnZXMsIGFuZCBjYXBzIGRhdGEg
Y2h1bmtzIHdoZW4gT09CIGlzIHRoZQpsaW1pdGluZyBidWZmZXIuCgo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL210ZC9tdGRjaGFyLmMgYi9kcml2ZXJzL210ZC9tdGRjaGFyLmMKPiBpbmRleCAyNWM1
OWNjN2YwOTc0Li40NTRlYzNlYzBjOTgyIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL210ZGNo
YXIuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL210ZGNoYXIuYwoKWyAuLi4gXQoKPiBAQCAtNzg5LDcg
KzgyNiwxMSBAQCBtdGRjaGFyX3JlYWRfaW9jdGwoc3RydWN0IG10ZF9pbmZvICptdGQsIHN0cnVj
dCBtdGRfcmVhZF9yZXEgX191c2VyICphcmdwKQo+ICAJCQlicmVhazsKPiAgCQl9Cj4gIAo+IC0J
CXJlcS5zdGFydCArPSBvcHMucmV0bGVuOwo+ICsJCWlmICh1c3JfZGF0YSkKPiArCQkJcmVxLnN0
YXJ0ICs9IG9wcy5yZXRsZW47Cj4gKwkJZWxzZQo+ICsJCQlyZXEuc3RhcnQgKz0gKHU2NCkob3Bz
Lm9vYnJldGxlbiAvIG10ZF9vb2JhdmFpbChtdGQsICZvcHMpKSAqCj4gKwkJCQkgICAgIG10ZC0+
d3JpdGVzaXplOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgdXBkYXRpbmcgcmVxLnN0YXJ0IGRp
cmVjdGx5IGhlcmUgY2hhbmdlIHRoZSBNRU1SRUFEIFVBUEkgZm9yCk9PQi1vbmx5IGNhbGxzPwoK
VW5saWtlIG10ZGNoYXJfd3JpdGVfaW9jdGwoKSwgbXRkY2hhcl9yZWFkX2lvY3RsKCkgY29waWVz
IHJlcSBiYWNrIHRvCnVzZXJzcGFjZSBiZWZvcmUgcmV0dXJuaW5nLiAgUHJldmlvdXNseSwgT09C
LW9ubHkgcmVhZHMgaGFkCm9wcy5yZXRsZW4gPT0gMCBhbmQgbGVmdCByZXEuc3RhcnQgdW5jaGFu
Z2VkOyBub3cgYW55IE9PQi1vbmx5IHJlYWQgb2YKYXQgbGVhc3Qgb25lIHBhZ2Ugb2YgT09CIG92
ZXJ3cml0ZXMgcmVxLnN0YXJ0IGluIHVzZXJzcGFjZS4KCkNhbGxlcnMgdGhhdCByZXVzZSBzdHJ1
Y3QgbXRkX3JlYWRfcmVxIGFjcm9zcyBjYWxscyAoc3VjaCBhcyByZWFkaW5nIE9PQgphbmQgdGhl
biBkYXRhIGZyb20gdGhlIHNhbWUgb2Zmc2V0KSB3aWxsIHNlZSBhbiBhbHRlcmVkIG9mZnNldCwg
YW5kCnBhcnRpYWwtcGFnZSBPT0IgcmVhZHMgYWR2YW5jZSByZXEuc3RhcnQgaW5jb25zaXN0ZW50
bHkuICBUcmFja2luZyB0aGUKY3Vyc29yIGluIGEgbG9jYWwgdmFyaWFibGUgd291bGQga2VlcCBy
ZXEuc3RhcnQgdW5jaGFuZ2VkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNC1zdWJtaXQtbXRkY2hhci1wYWdlLWNodW5raW5n
LXYxLXYzLTAtMmYzNjk1OGE2ZThkQGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
