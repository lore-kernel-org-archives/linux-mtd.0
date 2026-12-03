Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987EA606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 03:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=31X7ejSS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ073pbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jj/2LGqn6OyZt8k3QN7+c05QKGO68Fw9VrmRvZR81pE=; b=31X7ejSS1ExePOAVCDQuqtDtF4
	d5ntyrzXKg2WVn0juh4QEQ93Q8L7oqti0lUdgx0LG+gH++EctZR7lM+S3cAySPM3fv8dCS9MtCH3P
	4EDhL3Hn9d9PHbhjRS324PADwEzaPGflGGV18tTfU/v2yXg5JVMcbpeAYPrjpwna8ebybDbh41udL
	BsQoyaPIX1r71DStU8CemCeEfYzawzxkYC/FjFWud9ENMjCy/62eCeAfJcgJZ/Ua+DT6qHWK7XWrh
	waJwW4D+C3ghumHuFHQuyvVprXS2U7OxfCFmeCCN7j0zSXzgvua5AqyOAX1MOY41GnhSfFarv6em9
	/Pl/nrsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxKR-0000000DLY4-1HDb;
	Thu, 03 Dec 2026 03:17:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxKQ-0000000DLWR-0SL7
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 03:17:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A7FD61FAA;
	Thu,  3 Dec 2026 03:17:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D43AA1F00896;
	Thu,  3 Dec 2026 03:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267869;
	bh=Cj6XgEzg57rzKaCYJvbVy/Rp3GxBx5JVg3UBrbny9qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQ073pbizt0+F9DndALFXZYCUcZRB5JOA51ixEOuPmby+z9CReHOwSq01wd/ly2Pf
	 wGJEEe6kjJoFiM5j5mSl3U7GYCaexkgST8DdzcjscYoyqjd5NWTBKGY3p5iu5ra/qF
	 Bkd9AvnwExbeYapovutQ1WnXlVFr5wvI6DOhATpTlTcHdEXRY0L52CvqX2LLF34o65
	 PuhEYa189LknCrla+zwA9J3FFcACbzc8ZRP8YCQ838NPWIipbXfGySAjLHvI1Tt4wC
	 t9lOsfdlmUHo2X/m4rBIvyS/Jp12z4/QgSrgq7N7jCo0cIT0l3bIlQso4dwOWi9P7S
	 dtOX2G0egeiig==
Message-ID: <sashiko-outbox-247085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 13/13] mm: Use PAGE_SIZE_MIN/MAX where a
 compile-time constant is required
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Dan
 Williams" <djbw@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>, "Ira
 Weiny" <iweiny@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Harry
 Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris
 Li" <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat
 Pham" <nphamcs@gmail.com>, "Youngjun Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Muchun Song" <muchun.song@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Uladzislau Rezki" <urezki@gmail.com>, linux-mtd@lists.infradead.org, nvdimm@lists.linux.dev, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261202031647.1690622-14-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
 <20261202031647.1690622-14-ericcurtin17@gmail.com>
Date: Thu, 03 Dec 2026 03:17:46 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
NCBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtbTogYnVpbGQgZmFpbHVy
ZSBkdWUgdG8gdW5kZWZpbmVkIFBBR0VfU0laRV9NSU4vTUFYIGFuZCBnbG9iYWwKICB2YXIgbWFj
cm9zCi0gW01lZGl1bV0gbnZkaW1tOiBORF9NSU5fTkFNRVNQQUNFX1NJWkUgcmVtYWlucyBhbiBl
bnVtIGNvbnN0YW50IGluCiAgaW5jbHVkZS9saW51eC9uZGN0bC5oCi0gW01lZGl1bV0gbW06IHVu
Y29udmVydGVkIFBBR0VfU0laRSBwcmVwcm9jZXNzb3IgY2hlY2tzIGluIHN0cnVjdAogIHBhZ2Vf
ZnJhZ19jYWNoZQotIFtNZWRpdW1dIG1tOiBzaG1lbTogdW5jb252ZXJ0ZWQgZmlsZS1zY29wZSBz
dHJfZHVwW1BBR0VfU0laRV0gaW4KICBzZXR1cF90aHBfc2htZW0oKQotLQoKY29tbWl0IDFjYWM0
NjUwZjc1MWU2YzU0MWM2MmRhNGI4MDBhMDcwNDFhYWRkMDIKQXV0aG9yOiBSeWFuIFJvYmVydHMg
PHJ5YW4ucm9iZXJ0c0Bhcm0uY29tPgoKbW06IFVzZSBQQUdFX1NJWkVfTUlOL01BWCB3aGVyZSBh
IGNvbXBpbGUtdGltZSBjb25zdGFudCBpcyByZXF1aXJlZAoKVGhpcyBjb21taXQgcmVwbGFjZXMg
Y29tcGlsZS10aW1lIHVzZXMgb2YgUEFHRV9TSVpFIGFuZCBQQUdFX1NISUZUIGluIHRoZQptbSBz
dWJzeXN0ZW0gd2l0aCBQQUdFX1NJWkVfTUlOL01BWCwgUEFHRV9TSElGVF9NSU4vTUFYLCBhbmQg
cnVudGltZQpwYWdlLXNpemUgZ2xvYmFsIHZhcmlhYmxlIGhlbHBlcnMgdG8gc3VwcG9ydCBib290
LXRpbWUgcGFnZSBzaXplCnNlbGVjdGlvbi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbnZkaW1t
L25hbWVzcGFjZV9kZXZzLmMgYi9kcml2ZXJzL252ZGltbS9uYW1lc3BhY2VfZGV2cy5jCj4gaW5k
ZXggM2FhMGE5MDI2ZWZhOC4uMTBkNWNlMzFlYjRmMSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL252
ZGltbS9uYW1lc3BhY2VfZGV2cy5jCj4gKysrIGIvZHJpdmVycy9udmRpbW0vbmFtZXNwYWNlX2Rl
dnMuYwo+IEBAIC0xNDc4LDggKzE0NzgsOCBAQCBzdHJ1Y3QgbmRfbmFtZXNwYWNlX2NvbW1vbiAq
bnZkaW1tX25hbWVzcGFjZV9jb21tb25fcHJvYmUoc3RydWN0IGRldmljZSAqZGV2KQo+ICAKPiAg
CXNpemUgPSBudmRpbW1fbmFtZXNwYWNlX2NhcGFjaXR5KG5kbnMpOwo+ICAJaWYgKHNpemUgPCBO
RF9NSU5fTkFNRVNQQUNFX1NJWkUpIHsKPiAtCQlkZXZfZGJnKCZuZG5zLT5kZXYsICIlcGEsIHRv
byBzbWFsbCBtdXN0IGJlIGF0IGxlYXN0ICUjeFxuIiwKPiAtCQkJCSZzaXplLCBORF9NSU5fTkFN
RVNQQUNFX1NJWkUpOwo+ICsJCWRldl9kYmcoJm5kbnMtPmRldiwgIiVwYSwgdG9vIHNtYWxsIG11
c3QgYmUgYXQgbGVhc3QgJSNseFxuIiwKPiArCQkJCSZzaXplLCAodW5zaWduZWQgbG9uZylORF9N
SU5fTkFNRVNQQUNFX1NJWkUpOwo+ICAJCXJldHVybiBFUlJfUFRSKC1FTk9ERVYpOwo+ICAJfQoK
W1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBORF9NSU5fTkFNRVNQQUNFX1NJWkUgaW4gaW5jbHVk
ZS9saW51eC9uZGN0bC5oIGFsc28gYmUgY29udmVydGVkCmZyb20gYW4gZW51bSBjb25zdGFudCB0
byBhIG1hY3JvPwoKaW5jbHVkZS9saW51eC9uZGN0bC5oIHN0aWxsIGRlZmluZXM6CgogIGVudW0g
ewogICAgICAgICAgTkRfTUlOX05BTUVTUEFDRV9TSVpFID0gUEFHRV9TSVpFLAogIH07CgpCZWNh
dXNlIEMgcmVxdWlyZXMgZW51bWVyYXRvciB2YWx1ZXMgdG8gYmUgaW50ZWdlciBjb25zdGFudCBl
eHByZXNzaW9ucywKY29tcGlsaW5nIGluY2x1ZGUvbGludXgvbmRjdGwuaCB3aWxsIGZhaWwgd2hl
biBQQUdFX1NJWkUgaXMgbm90IGEKY29tcGlsZS10aW1lIGNvbnN0YW50LgoKWyAuLi4gXQoKPiBk
aWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC9tbV90eXBlc190YXNrLmggYi9pbmNsdWRlL2xpbnV4
L21tX3R5cGVzX3Rhc2suaAo+IGluZGV4IDExYmYzMTlkNzhlY2IuLjM3ZmExNzllOGFlMTggMTAw
NjQ0Cj4gLS0tIGEvaW5jbHVkZS9saW51eC9tbV90eXBlc190YXNrLmgKPiArKysgYi9pbmNsdWRl
L2xpbnV4L21tX3R5cGVzX3Rhc2suaAo+IEBAIC0zNSw3ICszNSw3IEBAIHN0cnVjdCBwYWdlOwo+
ICAKPiAgc3RydWN0IHBhZ2VfZnJhZyB7Cj4gIAlzdHJ1Y3QgcGFnZSAqcGFnZTsKPiAtI2lmIChC
SVRTX1BFUl9MT05HID4gMzIpIHx8IChQQUdFX1NJWkUgPj0gNjU1MzYpCj4gKyNpZiAoQklUU19Q
RVJfTE9ORyA+IDMyKSB8fCAoUEFHRV9TSVpFX01BWCA+PSA2NTUzNikKPiAgCV9fdTMyIG9mZnNl
dDsKPiAgCV9fdTMyIHNpemU7Cj4gICNlbHNlCgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBzdHJ1
Y3QgcGFnZV9mcmFnX2NhY2hlIGp1c3QgYmVsb3cgdGhpcyBpbiBpbmNsdWRlL2xpbnV4L21tX3R5
cGVzX3Rhc2suaAooYWxvbmcgd2l0aCBpbmNsdWRlL2xpbnV4L3BhZ2VfZnJhZ19jYWNoZS5oIGFu
ZCBtbS9wYWdlX2ZyYWdfY2FjaGUuYykKYWxzbyBuZWVkIGNvbnZlcnNpb24gdG8gUEFHRV9TSVpF
X01BWD8KCmluY2x1ZGUvbGludXgvbW1fdHlwZXNfdGFzay5oIGRlZmluZXM6CgogICNkZWZpbmUg
UEFHRV9GUkFHX0NBQ0hFX01BWF9TSVpFCV9fQUxJR05fTUFTSygzMjc2OCwgflBBR0VfTUFTSykK
ICAjZGVmaW5lIFBBR0VfRlJBR19DQUNIRV9NQVhfT1JERVIJZ2V0X29yZGVyKFBBR0VfRlJBR19D
QUNIRV9NQVhfU0laRSkKICBzdHJ1Y3QgcGFnZV9mcmFnX2NhY2hlIHsKICAuLi4KICAjaWYgKFBB
R0VfU0laRSA8IFBBR0VfRlJBR19DQUNIRV9NQVhfU0laRSkgJiYgKEJJVFNfUEVSX0xPTkcgPD0g
MzIpCgpCZWNhdXNlIChQQUdFX1NJWkUgPCBQQUdFX0ZSQUdfQ0FDSEVfTUFYX1NJWkUpIGlzIGV2
YWx1YXRlZCBmaXJzdCBieSB0aGUKcHJlcHJvY2Vzc29yIG9uIGFsbCBhcmNoaXRlY3R1cmVzLCBu
b24tY29uc3RhbnQgUEFHRV9TSVpFIGFuZCBQQUdFX01BU0sKd2lsbCBicmVhayBwcmVwcm9jZXNz
aW5nIG9mIGluY2x1ZGUvbGludXgvbW1fdHlwZXNfdGFzay5oLAppbmNsdWRlL2xpbnV4L3BhZ2Vf
ZnJhZ19jYWNoZS5oLCBhbmQgdGhlIEJVSUxEX0JVR19PTigpIGNoZWNrcyBpbgptbS9wYWdlX2Zy
YWdfY2FjaGUuYzplbmNvZGVkX3BhZ2VfY3JlYXRlKCkuCgpbIC4uLiBdCgo+IGRpZmYgLS1naXQg
YS9pbmNsdWRlL2xpbnV4L3NsYWIuaCBiL2luY2x1ZGUvbGludXgvc2xhYi5oCj4gaW5kZXggY2Rh
MTI2ZGVmNjdhZi4uODA3OGViM2ViMGY1ZCAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2xpbnV4L3Ns
YWIuaAo+ICsrKyBiL2luY2x1ZGUvbGludXgvc2xhYi5oCj4gQEAgLTY1Myw3ICs2NTMsNyBAQCBz
dGF0aWMgaW5saW5lIHVuc2lnbmVkIGludCBhcmNoX3NsYWJfbWluYWxpZ24odm9pZCkKPiAgICov
Cj4gICNkZWZpbmUgX19hc3N1bWVfa21hbGxvY19hbGlnbm1lbnQgX19hc3N1bWVfYWxpZ25lZChB
UkNIX0tNQUxMT0NfTUlOQUxJR04pCj4gICNkZWZpbmUgX19hc3N1bWVfc2xhYl9hbGlnbm1lbnQg
X19hc3N1bWVfYWxpZ25lZChBUkNIX1NMQUJfTUlOQUxJR04pCj4gLSNkZWZpbmUgX19hc3N1bWVf
cGFnZV9hbGlnbm1lbnQgX19hc3N1bWVfYWxpZ25lZChQQUdFX1NJWkUpCj4gKyNkZWZpbmUgX19h
c3N1bWVfcGFnZV9hbGlnbm1lbnQgX19hc3N1bWVfYWxpZ25lZChQQUdFX1NJWkVfTUlOKQo+ICAK
PiAgLyoKPiAgICogS21hbGxvYyBhcnJheSByZWxhdGVkIGRlZmluaXRpb25zCj4gQEAgLTY2NCw2
ICs2NjQsOCBAQCBzdGF0aWMgaW5saW5lIHVuc2lnbmVkIGludCBhcmNoX3NsYWJfbWluYWxpZ24o
dm9pZCkKPiAgICogKFBBR0VfU0laRSoyKS4gIExhcmdlciByZXF1ZXN0cyBhcmUgcGFzc2VkIHRv
IHRoZSBwYWdlIGFsbG9jYXRvci4KPiAgICovCj4gICNkZWZpbmUgS01BTExPQ19TSElGVF9ISUdI
CShQQUdFX1NISUZUICsgMSkKPiArI2RlZmluZSBLTUFMTE9DX1NISUZUX0hJR0hfTUlOCShQQUdF
X1NISUZUX01JTiArIDEpCj4gKyNkZWZpbmUgS01BTExPQ19TSElGVF9ISUdIX01BWAkoUEFHRV9T
SElGVF9NQVggKyAxKQoKW1NldmVyaXR5OiBIaWdoXQpBcmUgdGhlIHByZXJlcXVpc2l0ZSBkZWZp
bml0aW9ucyBmb3IgUEFHRV9TSVpFX01JTiwgUEFHRV9TSVpFX01BWCwKUEFHRV9TSElGVF9NSU4s
IFBBR0VfU0hJRlRfTUFYLCBhbmQgREVGSU5FX0dMT0JBTF9QQUdFX1NJWkVfVkFSKigpIG1pc3Np
bmcKZnJvbSB0aGlzIHRyZWU/CgpOb25lIG9mIHRob3NlIG1hY3JvcyBhcmUgZGVmaW5lZCBpbiB0
aGUgcmVwb3NpdG9yeSwgc28gdGhlIGJ1aWxkIGZhaWxzCmFjcm9zcyBpbmNsdWRlL2xpbnV4L3Ns
YWIuaCwgaW5jbHVkZS9saW51eC9tbS5oLCBpbmNsdWRlL2xpbnV4L21tem9uZS5oLAppbmNsdWRl
L2xpbnV4L3N3YXBvcHMuaCwgaW5jbHVkZS9saW51eC9sZWFmb3BzLmgsIG1tL21lbWNvbnRyb2wu
YywKbW0vbWVtb3J5LmMsIG1tL21tYXAuYywgbW0vcGFnZS13cml0ZWJhY2suYywgbW0vc2x1Yi5j
LCBhbmQgbW0vc3BhcnNlLmguCkluIHByZXByb2Nlc3NvciBjb25kaXRpb25hbHMgc3VjaCBhcyBp
bmNsdWRlL2xpbnV4L21tX3R5cGVzX3Rhc2suaCBhbmQKbW0vbWVtY29udHJvbC5jLCB1bmRlZmlu
ZWQgUEFHRV9TSVpFX01BWCBhbmQgUEFHRV9TSElGVF9NQVggYWxzbyBldmFsdWF0ZQp0byAwIChv
ciBmYWlsIHVuZGVyIC1XZXJyb3I9dW5kZWYpLgoKPiBkaWZmIC0tZ2l0IGEvbW0vaHVnZV9tZW1v
cnkuYyBiL21tL2h1Z2VfbWVtb3J5LmMKPiBpbmRleCBkMDY1YjI2YTk0ZGZhLi41ZDYwYzE1YWY1
MWY0IDEwMDY0NAo+IC0tLSBhL21tL2h1Z2VfbWVtb3J5LmMKPiArKysgYi9tbS9odWdlX21lbW9y
eS5jCj4gQEAgLTExNjksNyArMTE2OSw3IEBAIHN0YXRpYyBpbnQgX19pbml0IHNldHVwX3RyYW5z
cGFyZW50X2h1Z2VwYWdlKGNoYXIgKnN0cikKPiAgfQo+ICBfX3NldHVwKCJ0cmFuc3BhcmVudF9o
dWdlcGFnZT0iLCBzZXR1cF90cmFuc3BhcmVudF9odWdlcGFnZSk7Cj4gIAo+IC1zdGF0aWMgY2hh
ciBzdHJfZHVwW1BBR0VfU0laRV0gX19pbml0ZGF0YTsKPiArc3RhdGljIGNoYXIgc3RyX2R1cFtT
Wl80S10gX19pbml0ZGF0YTsKPiAgc3RhdGljIGludCBfX2luaXQgc2V0dXBfdGhwX2Fub24oY2hh
ciAqc3RyKQo+ICB7Cj4gIAljaGFyICp0b2tlbiwgKnJhbmdlLCAqcG9saWN5LCAqc3VidG9rZW47
Cj4gQEAgLTExNzgsNyArMTE3OCw3IEBAIHN0YXRpYyBpbnQgX19pbml0IHNldHVwX3RocF9hbm9u
KGNoYXIgKnN0cikKPiAgCWludCBzdGFydCwgZW5kLCBucjsKPiAgCWNoYXIgKnA7Cj4gIAo+IC0J
aWYgKCFzdHIgfHwgc3RybGVuKHN0cikgKyAxID4gUEFHRV9TSVpFKQo+ICsJaWYgKCFzdHIgfHwg
c3RybGVuKHN0cikgKyAxID4gU1pfNEspCj4gIAkJZ290byBlcnI7Cj4gIAlzdHJzY3B5KHN0cl9k
dXAsIHN0cik7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHRoZSBpZGVudGljYWwgZmlsZS1z
Y29wZSBzdHJfZHVwW1BBR0VfU0laRV0gYnVmZmVyIGluCm1tL3NobWVtLmM6c2V0dXBfdGhwX3No
bWVtKCkgYWxzbyBiZSBjb252ZXJ0ZWQgdG8gU1pfNEsgc28gbW0vc2htZW0uYyBkb2VzCm5vdCBm
YWlsIHRvIGNvbXBpbGUgd2l0aCBhIHZhcmlhYmxlLWxlbmd0aCBhcnJheSBhdCBmaWxlIHNjb3Bl
IHdoZW4KUEFHRV9TSVpFIGlzIG5vbi1jb25zdGFudD8KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDIwMzE2NDcuMTY5MDYyMi0x
LWVyaWNjdXJ0aW4xN0BnbWFpbC5jb20/cGFydD0xMwoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxp
bmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LW10ZC8K
