Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEE8606A683
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oy18cTNH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVIQQETi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y4PJYNsOJDXVK5TJVXZwg7QNbUG64gDcJLQ5XnSOyXY=; b=Oy18cTNHDk0cqyQC2ziv3/c0WZ
	I/UFv3Lx+TP/JGbpokAnozI40XdHEdKtKx6unVdCJBowr3sDt+aB7lXYvdVdWsoe9VTXo5lFfyU+p
	2a0Xt2LLYg5AB1iM90N/3RuHLfI/D0O3E507XRQNqAcLJ60xRtAwD3J8+ZKQBKxACwPL+NGoip8F1
	s5HStxzjIf6DBDhc0SiWeEz+d+uh+TYHWYxKyWGENjym948cFZDQHLXrP6M/AJHzR1BKv7X6Y+xQj
	b/Ar9ckS+JZ85+PcWVyHYQhZO6uzRjPBYxzrYLdPxQCwLXx1WIYFqiZrybaV8BoahVzg2Giz1STGY
	9gSEepNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsZZ-00000002AnP-2TAh;
	Sat, 02 Jan 2027 06:26:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsZX-00000002AnJ-3JIl
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:26:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BF1940A9F;
	Sat,  2 Jan 2027 06:26:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05491F000C4;
	Sat,  2 Jan 2027 06:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871195;
	bh=hbDxV6Ma3yXMcF7E7hozUE22pBuILr2py8dX6nyJr+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVIQQETiEWjiOdqWbUD2zgubqGgdnnLkl6EU/7HDFyOINOAwxNm7lYc6TyK+LfEMC
	 Z6vW6RnDp7hs27zeGZB9QKReE94G7tJRpYXpORZXNyTlnjcW4SvoASlzxXykqT8uOQ
	 PIGPTdgofiX1KIFXW9iRBqoDD21lT++iLVLMauc/9zecnyW0HVF1ggMRV41SYn5qlT
	 AaJeUoAOD7lW2jhYfAf8yrslXqymZltFl5MzL8MH7wMGO8WrR6bLCkckmB8bVtEus0
	 8glkIdUAMCk+S5bOkO6m5zr+S7N9ysrWHQ5arIabBbAyjN30cwHiCXlz1MGYUpx/J3
	 99sp34bVHWyRA==
Message-ID: <sashiko-outbox-295210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] ubifs: don't un-map old orphan LEBs
To: "Chung-Wei Lan" <zwwe1f@gmail.com>, "Richard Weinberger" <richard@nod.at>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Artem Bityutskiy" <dedekind1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20270102061205.4041-6-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
 <20270102061205.4041-6-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 06:26:34 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdWJpZnM6IGRiZ19zY2FuX29y
cGhhbnMoKSBzY2FucyBzdGFsZSBvcnBoYW4gTEVCcyBwYXN0CiAgYy0+b2hlYWRfbG51bQotLQoK
Y29tbWl0IDBiYTM4MDhiNWY4NDRiODRmN2I3MzdjNzQxYjc3YzBlZjRmYzE3MGIKQXV0aG9yOiBD
aHVuZy1XZWkgTGFuIDx6d3dlMWZAZ21haWwuY29tPgoKdWJpZnM6IGRvbid0IHVuLW1hcCBvbGQg
b3JwaGFuIExFQnMKClRoaXMgY29tbWl0IHN0b3BzIHVuLW1hcHBpbmcgb2xkIG9ycGhhbiBMRUJz
IGluIGRvX3dyaXRlX29ycGhfbm9kZSgpLAp3cml0ZV9vcnBoX25vZGVzKCksIGFuZCB1Ymlmc19j
bGVhcl9vcnBoYW5zKCksIHJlbHlpbmcgb24KdWJpZnNfd3JpdGVfbm9kZSgpIHRvIGF0b21pY2Fs
bHkgcmVwbGFjZSB0aGUgZmlyc3Qgbm9kZSBvZiBhIExFQiBhbmQgb24Ka2lsbF9vcnBoYW5zKCkg
dG8gaWdub3JlIG91dC1vZi1kYXRlIG9ycGhhbiBub2RlcyBieSBjb21taXQgbnVtYmVyLgoKPiBk
aWZmIC0tZ2l0IGEvZnMvdWJpZnMvb3JwaGFuLmMgYi9mcy91Ymlmcy9vcnBoYW4uYwo+IGluZGV4
IDA0ZTZmYTI2NmYzYWMuLmFjMmY3MGVlMmIxZDIgMTAwNjQ0Cj4gLS0tIGEvZnMvdWJpZnMvb3Jw
aGFuLmMKPiArKysgYi9mcy91Ymlmcy9vcnBoYW4uYwoKWyAuLi4gXQoKPiBAQCAtMzU2LDE2ICsz
NDIsNiBAQCBzdGF0aWMgaW50IHdyaXRlX29ycGhfbm9kZXMoc3RydWN0IHViaWZzX2luZm8gKmMs
IGludCBhdG9taWMpCj4gIAkJaWYgKGVycikKPiAgCQkJcmV0dXJuIGVycjsKPiAgCX0KPiAtCWlm
IChhdG9taWMpIHsKPiAtCQlpbnQgbG51bTsKPiAtCj4gLQkJLyogVW5tYXAgYW55IHVudXNlZCBM
RUJzIGFmdGVyIGNvbnNvbGlkYXRpb24gKi8KPiAtCQlmb3IgKGxudW0gPSBjLT5vaGVhZF9sbnVt
ICsgMTsgbG51bSA8PSBjLT5vcnBoX2xhc3Q7IGxudW0rKykgewo+IC0JCQllcnIgPSB1Ymlmc19s
ZWJfdW5tYXAoYywgbG51bSk7Cj4gLQkJCWlmIChlcnIpCj4gLQkJCQlyZXR1cm4gZXJyOwo+IC0J
CX0KPiAtCX0KPiAgCXJldHVybiAwOwo+ICB9CgpbIC4uLiBdCgo+IEBAIC00OTIsMjUgKzQ2OCwy
MSBAQCBpbnQgdWJpZnNfb3JwaGFuX2VuZF9jb21taXQoc3RydWN0IHViaWZzX2luZm8gKmMpCj4g
IH0KPiAgCj4gIC8qKgo+IC0gKiB1Ymlmc19jbGVhcl9vcnBoYW5zIC0gZXJhc2UgYWxsIExFQnMg
dXNlZCBmb3Igb3JwaGFucy4KPiArICogdWJpZnNfY2xlYXJfb3JwaGFucyAtIGZvcmdldCB0aGUg
b3JwaGFucyB3aGljaCBhcmUgcmVjb3JkZWQgb24gdGhlIG1lZGlhLgo+ICAgKiBAYzogVUJJRlMg
ZmlsZS1zeXN0ZW0gZGVzY3JpcHRpb24gb2JqZWN0Cj4gICAqCj4gICAqIElmIHJlY292ZXJ5IGlz
IG5vdCByZXF1aXJlZCwgdGhlbiB0aGUgb3JwaGFucyBmcm9tIHRoZSBwcmV2aW91cyBzZXNzaW9u
Cj4gLSAqIGFyZSBub3QgbmVlZGVkLiBUaGlzIGZ1bmN0aW9uIGxvY2F0ZXMgdGhlIExFQnMgdXNl
ZCB0byByZWNvcmQKPiAtICogb3JwaGFucywgYW5kIHVuLW1hcHMgdGhlbS4KPiArICogYXJlIG5v
dCBuZWVkZWQuIFRoaXMgZnVuY3Rpb24gbWFrZXMgc3VyZSB0aGF0IG5ldyBvcnBoYW4gbm9kZXMg
cmVwbGFjZSB0aGVtLgo+ICsgKgo+ICsgKiBOb3RlLCB0aGUgTEVCcyBhcmUgbm90IHVuLW1hcHBl
ZC4gSWYgdGhlIHBvd2VyIHdhcyBjdXQgd2hpbGUgVUJJIGVyYXNlcyBvbmUKPiArICogb2YgdGhl
bSwgVUJJIGNvdWxkIG1hcCBpdCBhZ2FpbiwgYnV0IHdpdGggY29ycnVwdGVkIGRhdGEsIGFuZCB0
aGVuCj4gKyAqICdraWxsX29ycGhhbnMoKScgd291bGQgZmFpbC4gVGhlIG9sZCBvcnBoYW4gbm9k
ZXMsIG9uIHRoZSBvdGhlciBoYW5kLCBhcmUKPiArICogaGFybWxlc3M6ICdraWxsX29ycGhhbnMo
KScga25vd3MgdGhhdCB0aGV5IGFyZSBvdXQgb2YgZGF0ZS4KPiAgICovCj4gLWludCB1Ymlmc19j
bGVhcl9vcnBoYW5zKHN0cnVjdCB1Ymlmc19pbmZvICpjKQo+ICt2b2lkIHViaWZzX2NsZWFyX29y
cGhhbnMoc3RydWN0IHViaWZzX2luZm8gKmMpCj4gIHsKPiAtCWludCBsbnVtLCBlcnI7Cj4gLQo+
IC0JZm9yIChsbnVtID0gYy0+b3JwaF9maXJzdDsgbG51bSA8PSBjLT5vcnBoX2xhc3Q7IGxudW0r
Kykgewo+IC0JCWVyciA9IHViaWZzX2xlYl91bm1hcChjLCBsbnVtKTsKPiAtCQlpZiAoZXJyKQo+
IC0JCQlyZXR1cm4gZXJyOwo+IC0JfQo+ICAJYy0+b2hlYWRfbG51bSA9IGMtPm9ycGhfZmlyc3Q7
Cj4gIAljLT5vaGVhZF9vZmZzID0gMDsKPiAtCXJldHVybiAwOwo+ICB9CgpbU2V2ZXJpdHk6IExv
d10KRG9lcyBkYmdfc2Nhbl9vcnBoYW5zKCkgYWxzbyBuZWVkIHRvIHN0b3AgYXQgYy0+b2hlYWRf
bG51bSAob3IgaWdub3JlCm91dC1vZi1kYXRlIGNvbW1pdCBudW1iZXJzKSBub3cgdGhhdCB1bnVz
ZWQgb3JwaGFuIExFQnMgYXJlIG5vIGxvbmdlcgp1bm1hcHBlZD8KCldoZW4gY2hrX29ycGhhbnMg
aXMgZW5hYmxlZCwgdWJpZnNfb3JwaGFuX2VuZF9jb21taXQoKSAtPiBkYmdfY2hlY2tfb3JwaGFu
cygpCi0+IGRiZ19zY2FuX29ycGhhbnMoKSB1bmNvbmRpdGlvbmFsbHkgc2NhbnMgYy0+b3JwaF9m
aXJzdCB0aHJvdWdoCmMtPm9ycGhfbGFzdCB1c2luZyBub24tcmVjb3ZlcmluZyB1Ymlmc19zY2Fu
KCkgYW5kIGFkZHMgZXZlcnkgc2Nhbm5lZCBub2RlCnRvIGNpLT5yb290LgoKSWYgYSBwb3dlciBj
dXQgaW50ZXJydXB0cyBhbiBhcHBlbmQgdG8gYW4gb3JwaGFuIExFQiBwYXN0IGMtPm9ycGhfZmly
c3Qgd2hpbGUKVUJJRlNfTVNUX05PX09SUEhTIGlzIHNldCwga2lsbF9vcnBoYW5zKCkgc2tpcHMg
cmVjb3ZlcnkgYW5kIHRoZSB0b3JuIHdyaXRlCnN0YXlzIG9uIGZsYXNoLiAgT24gdGhlIG5leHQg
Y29tbWl0IHdpdGggb3JwaGFucywgZGJnX3NjYW5fb3JwaGFucygpIHJldHVybnMKLUVVQ0xFQU4g
YW5kIGZvcmNlcyB0aGUgZmlsZXN5c3RlbSByZWFkLW9ubHkuCgpFdmVuIHdpdGhvdXQgYSB0b3Ju
IHdyaXRlLCBkYmdfcmVhZF9vcnBoYW5zKCkgaW5zZXJ0cyBvYnNvbGV0ZSBpbm9kZSBudW1iZXJz
CmZyb20gc3RhbGUgTEVCcyBwYXN0IGMtPm9oZWFkX2xudW0gaW50byBjaS0+cm9vdCwgbWFza2lu
ZyBjb25zb2xpZGF0aW9uIGJ1Z3MKdGhhdCBmYWlsIHRvIHByZXNlcnZlIGFuIGFjdGl2ZSBvcnBo
YW4uCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjcwMTAyMDYxMjA1LjQwNDEtMS16d3dlMWZAZ21haWwuY29tP3BhcnQ9NQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
