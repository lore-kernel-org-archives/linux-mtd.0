Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E40606A31D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 01:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwTcuAdZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5wnkgsA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ab58mbmCCbow1WnG9A/twwmuJEnqXRH2/fqdXFA4fmE=; b=zwTcuAdZP9Zornu32t5Pl2EGoQ
	mjDlLehQ3kXqyN++dwYmoZhwaNzNPgFGfF/3/fafrbU33QfehgJkZZ04rgrMaOUypdzINzx4t66Ad
	7GOGkyMxMTqxls1cPT0sNN531U3pcExqyXgcKuEWkqETsLO913kia7c3AFkfgLOn2302YnEgJAvKc
	+pWEX5HiIbbnAlWQ/qhgf79D2qyq0MXXh21F7ZWzISemFnJH/DrkCKcBCCS81tYLQRWmIOXMkHbPD
	Ra36CPqovo+1wgB6JdMKnyQ2N4NcmeZykHc8W/b3frmiUBaSpWgs/8IGwqoy69osLww+SK1JIKZC/
	FJXCQNYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMk6-00000000x5u-3a05;
	Fri, 18 Dec 2026 01:26:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMk5-00000000x5l-3rRB
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 01:26:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C76842246;
	Fri, 18 Dec 2026 01:26:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1601F000D9;
	Fri, 18 Dec 2026 01:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557201;
	bh=Dx/Xih/RDSPe95RstKfyXb8tlFAba14NFNIzxnFAJW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n5wnkgsAt88MLP6nmrLLCpMdVDEnmMAETAi2nRyETt88LGwHc1l1RZBL+OsYmU7v2
	 AnSZlZLHeCCNjY/XKOpjC2kvYvbJYufL6Dqr1qidxhJPCDk5kHvRQHDISyv/xlAqQD
	 ZxmOg8XZEt32sXdo37UU9+anVr7GWzRH2r7aoG/MkSO/IouU32LpUVMoXDiFLeOdiQ
	 5pnkhayvb+hfA+Ag3KVOIdD4mMVeD+IY5NPus0GLqLB4hc4EtHEtNhB12eojpqD0lY
	 Vrm4SkTofEzQaK1SwMSPk6yDfIOKQNc7e9VvQdxtVZfZ8U/KzqZEqFurMLGMu0+dGq
	 UHj5FWe7DEgQQ==
Message-ID: <sashiko-outbox-276517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] jffs2: don't BUG() in jffs2_wbuf_recover() for
 an inode being created
To: "Sasha Levin" <sashal@kernel.org>, "David Woodhouse" <dwmw2@infradead.org>, "Richard
 Weinberger" <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261218011011.1668102-2-sashal@kernel.org>
References: <20261218011011.1668102-1-sashal@kernel.org>
 <20261218011011.1668102-2-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:26:40 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gamZmczI6IHdidWZfc2Vt
IHRvIGYtPnNlbSBsb2NrIGludmVyc2lvbiBvbiBmYWlsZWQgSV9DUkVBVElORwogIGV2aWN0aW9u
Ci0tCgpjb21taXQgZDZlNTIzZWZkOWM5Mjk0MWU0YzhjMzk0MDNjYzk5YjI4NmE3ZmJhYQpBdXRo
b3I6IFNhc2hhIExldmluIDxzYXNoYWxAa2VybmVsLm9yZz4KCmpmZnMyOiBkb24ndCBCVUcoKSBp
biBqZmZzMl93YnVmX3JlY292ZXIoKSBmb3IgYW4gaW5vZGUgYmVpbmcgY3JlYXRlZAoKVGhpcyBj
b21taXQgYWRkcyBqZmZzMl93YnVmX2ZldGNoX2lub2RlKCkgdG8gbG9vayB1cCBJX0NSRUFUSU5H
IGlub2RlcyB2aWEKZmluZF9pbm9kZV9ub3dhaXQoKSBkdXJpbmcgd3JpdGUtYnVmZmVyIHJlY292
ZXJ5IGluc3RlYWQgb2YgZmFpbGluZyBpbgpqZmZzMl9nY19mZXRjaF9pbm9kZSgpLiAgSXQgYWxz
byBtb3ZlcyB0aGUgZi0+bWV0YWRhdGEgYXNzaWdubWVudCBpbgpqZmZzMl9zeW1saW5rKCkgYWhl
YWQgb2YgdGhlIHRhcmdldCBrbWVtZHVwKCkuCgo+IGRpZmYgLS1naXQgYS9mcy9qZmZzMi93YnVm
LmMgYi9mcy9qZmZzMi93YnVmLmMKPiBpbmRleCBhYWQ0ZDQ2OTk1Y2JiLi4xNTBhNDczZDYxMmNh
IDEwMDY0NAo+IC0tLSBhL2ZzL2pmZnMyL3didWYuYwo+ICsrKyBiL2ZzL2pmZnMyL3didWYuYwo+
IEBAIC0yMjYsNiArMjI2LDM4IEBAIHN0YXRpYyBzdHJ1Y3QgamZmczJfcmF3X25vZGVfcmVmICoq
amZmczJfaW5jb3JlX3JlcGxhY2VfcmF3KHN0cnVjdCBqZmZzMl9zYl9pbmZvCj4gIAlyZXR1cm4g
TlVMTDsKPiAgfQo+ICAKPiArc3RhdGljIGludCBqZmZzMl9tYXRjaF9jcmVhdGluZyhzdHJ1Y3Qg
aW5vZGUgKmlub2RlLCB1NjQgaW5vLCB2b2lkICpkYXRhKQo+ICt7Cj4gKwlpZiAoaW5vZGUtPmlf
aW5vICE9IGlubykKPiArCQlyZXR1cm4gMDsKPiArCj4gKwlndWFyZChzcGlubG9jaykoJmlub2Rl
LT5pX2xvY2spOwo+ICsJaWYgKChpbm9kZV9zdGF0ZV9yZWFkKGlub2RlKSAmIChJX0NSRUFUSU5H
IHwgSV9GUkVFSU5HIHwgSV9XSUxMX0ZSRUUpKSAhPQo+ICsJICAgIElfQ1JFQVRJTkcpCj4gKwkJ
cmV0dXJuIDA7Cj4gKwlfX2lnZXQoaW5vZGUpOwo+ICsJcmV0dXJuIDE7Cj4gK30KCltTZXZlcml0
eTogTWVkaXVtXQpDYW4gdGFraW5nIGEgcmVmZXJlbmNlIG9uIGFuIElfQ1JFQVRJTkcgaW5vZGUg
aGVyZSBjYXVzZSBqZmZzMl93YnVmX3JlY292ZXIoKQp0byBpbnZlcnQgYy0+d2J1Zl9zZW0gYW5k
IGYtPnNlbSBvbiBldmljdGlvbj8KCklmIHRoZSBjcmVhdGluZyB0YXNrIGZhaWxzIGFmdGVyIHJl
bGVhc2luZyBjLT5hbGxvY19zZW0gKGZvciBleGFtcGxlIGluCmpmZnMyX2luaXRfc2VjdXJpdHko
KSkgYW5kIGNhbGxzIGlnZXRfZmFpbGVkKCksIG1ha2VfYmFkX2lub2RlKCkgdW5oYXNoZXMgdGhl
Cmlub2RlIGFuZCB0aGUgY3JlYXRvcidzIGlwdXQoKSBvbmx5IGRyb3BzIGlfY291bnQgZnJvbSAy
IHRvIDEuICBUaGUgZmluYWwKaXB1dCgpIHRoZW4gcnVucyBzeW5jaHJvbm91c2x5IGluc2lkZSBq
ZmZzMl93YnVmX3JlY292ZXIoKToKCkNQVTAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
Q1BVMQpqZmZzMl93YnVmX3JlY292ZXIoKQogIC8qIGhvbGRzIGFsbG9jX3NlbSwgd2J1Zl9zZW0g
Ki8KICBqZmZzMl93YnVmX2ZldGNoX2lub2RlKCkKICAgIF9faWdldChpbm9kZSkgIC8qIGlfY291
bnQgMiAqLwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGpmZnMyX2NyZWF0ZSgp
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAvKiBmYWlscyBhZnRlciByZWxl
YXNpbmcgYWxsb2Nfc2VtICovCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBp
Z2V0X2ZhaWxlZChpbm9kZSkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
bWFrZV9iYWRfaW5vZGUoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBp
cHV0KCkgIC8qIGlfY291bnQgMSAqLwogIGpmZnMyX2djX3JlbGVhc2VfaW5vZGUoKQogICAgaXB1
dChpbm9kZSkgIC8qIGlfY291bnQgMCAqLwogICAgICBqZmZzMl9kb19jbGVhcl9pbm9kZSgpCiAg
ICAgICAgbXV0ZXhfbG9jaygmZi0+c2VtKSAgPC0tIHdidWZfc2VtIC0+IGYtPnNlbSBpbnZlcnNp
b24KCmpmZnMyX3didWZfcmVjb3ZlcigpIHJ1bnMgd2l0aCBjLT53YnVmX3NlbSBoZWxkIGZvciB3
cml0ZSwgYW5kIG9uIHdyaXRlIHBhdGhzCnN1Y2ggYXMgamZmczJfd3JpdGVfZG5vZGUoKSBvciBq
ZmZzMl93cml0ZV9kaXJlbnQoKSBhbm90aGVyIGlub2RlJ3MgZi0+c2VtIGlzCmFsc28gaGVsZC4g
IEFjcXVpcmluZyB0aGUgZXZpY3RlZCBpbm9kZSdzIGYtPnNlbSB2aW9sYXRlcyB0aGUgZi0+c2Vt
IC0+CmMtPndidWZfc2VtIGxvY2sgb3JkZXIgZG9jdW1lbnRlZCBpbiBmcy9qZmZzMi9SRUFETUUu
TG9ja2luZyBhbmQgbmVzdHMgdHdvCmYtPnNlbSBtdXRleGVzIG9mIHRoZSBzYW1lIGxvY2tkZXAg
Y2xhc3MsIHRyaWdnZXJpbmcgbG9ja2RlcCB3YXJuaW5ncy4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgwMTEwMTEuMTY2ODEw
Mi0xLXNhc2hhbEBrZXJuZWwub3JnP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
