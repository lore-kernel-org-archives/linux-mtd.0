Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBCD606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 15:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rW8xBGqA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QonuoKwC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KivvRLL0eIAO18+zWKptfNVHaK2DH8N4Txydup9HL6c=; b=rW8xBGqAfzus1gmc3bt47jWi2z
	9JiI+P9HWd9gWLEEKFjUFJq5hYpAsu5rdFOvKkMszDgz3ir2FH4HTOavwrHZT0AQXLz/XUP7nGrFc
	jKL46ZMwbAGL2Zw+oRDOuAvsLnLNWZmteYHpNPHWAHhksjurHh83rmoawSFFpogdmxyerX+hThkJF
	U3qEoUT0TGhQG/AbI2mbbx8q+TO3kGyw/EkOA6uKu+4Txm5/25oGgXg1BQD6B6+E41gelURhO4K9A
	EGKbxImeVj5nSHIS6FUWQ80Ud/mLZ1XcQZ3wYJzv+aF+Lmx8dC7hSjuDd1Fn4k/0fW/gs1LSKRc1k
	3mDbpsGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNxR-0000000DhMK-2DyW;
	Wed, 23 Dec 2026 15:08:49 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNxN-0000000DhLt-0Jde
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 15:08:46 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7D8BC4E41A4A
	for <linux-mtd@lists.infradead.org>; Wed, 23 Dec 2026 15:08:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 528C66088F;
	Wed, 23 Dec 2026 15:08:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 623E3103C1210;
	Wed, 23 Dec 2026 16:08:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798038515; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Hpvj48+4sl0T5CiHpNfTty8uMd33VeLDWqmAaNUl2Hc=;
	b=QonuoKwCmsmmFCWxUm78HTQCy5OxZz/W3yReXwBddB8OBlp9eoMVPECu75YJpJ1bvlUqCs
	MpZUS+r6QFtE9MPr9z1DgNnJouCYBsM42LO77iffoWO3Q0PN4txVHDYiJKedlXEPnggNKq
	qayleqMAGfampStq450aRVk3lBtZf4pheU6xo+0+G9gioar62fWHwidVkqwLqiMBxHZug4
	9Cg0WPsF8C3Lbic32xullZcQBd6+0peGLCuHTyM/RNsoCxCvwl+koP/nSL20KxubejwW6p
	p8Y/3iivmEwhc5TWP2apsF1ZnDhXuxgCwxU3vIplO7N8JHtcry+t1vUrsCXoDw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <shao.mingyin@zte.com.cn>
Cc: <richard@nod.at>,  <vigneshr@ti.com>,  <linux-mtd@lists.infradead.org>,
  <linux-kernel@vger.kernel.org>,  <aambrozewicz@nvidia.com>
Subject: Re: [PATCH 0/3] mtd: fix data corruption in pstore, mtdswap, and
 rawnand
In-Reply-To: <20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn> (shao
	mingyin's message of "Wed, 23 Dec 2026 16:10:04 +0800 (CST)")
References: <20261223161004657gyVckPsdFLDs0A5D6h7wo@zte.com.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 23 Dec 2026 16:08:30 +0100
Message-ID: <87qzf8591t.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_070845_281655_E32C002C 
X-CRM114-Status: GOOD (  15.65  )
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjMvMTIvMjAyNiBhdCAxNjoxMDowNCArMDgsIDxzaGFvLm1pbmd5aW5AenRlLmNvbS5jbj4g
d3JvdGU6Cgo+IEhpIE1pcXVlbCwKPgo+PiBBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQo+
Pgo+PiBbMS8zXSBtdGQ6IG10ZHBzdG9yZTogcHJlc2VydmUgcmV0YWluZWQgcmVjb3JkcyB3aGVu
IGZsdXNoaW5nIHJlbW92YWxzCj4+ICAgICAgIChubyBjb21taXQgaW5mbykKPj4gWzIvM10gbXRk
OiBtdGRzd2FwOiBhY2NvdW50IGZvciB0aGUgc3dhcCBoZWFkZXIgcGFnZSB3aGVuIGRpc2NhcmRp
bmcKPj4gICAgICAgKG5vIGNvbW1pdCBpbmZvKQo+PiBbMy8zXSBtdGQ6IHJhd25hbmQ6IHByb3Bh
Z2F0ZSByYXcgcGFnZSByZWFkIGZhaWx1cmVzIGluIG5hbmRfcmVhZF9wYWdlX3N3ZWNjKCkKPj4g
ICAgICAgY29tbWl0OiBkNzU5YzMyYWQ3ODk5ZmU2NmM5YTM3MWU3OGVkMTUwYWUzMTg0ZjNhCj4K
PiBUaGUgbm90aWNlIG9ubHkgZ2l2ZXMgYSBjb21taXQgZm9yIDMvMywgYW5kIGFzIGZhciBhcyBJ
IGNhbiB0ZWxsCj4gbXRkL25leHQgY3VycmVudGx5IGNvbnRhaW5zIG9ubHkgdGhhdCBvbmUuCgpZ
ZXMsIGJlY2F1c2UgaXQgd2FzIHJlYWR5IGFuZCBzdGFuZGFsb25lLgoKPj4gWzEvM10gbXRkOiBt
dGRwc3RvcmU6IHByZXNlcnZlIHJldGFpbmVkIHJlY29yZHMgd2hlbiBmbHVzaGluZyByZW1vdmFs
cwo+PiAgICAgICAobm8gY29tbWl0IGluZm8pCj4KPiBJJ20gbm90IGdvaW5nIHRvIHNlbmQgYSB2
MiBmb3IgdGhpcyBvbmUuIEFkcmlhbiBBbWJyb3pld2ljeidzIGRyYWZ0Cj4gY292ZXJzIHRoZSBz
YW1lIGRldGFjaCBmbHVzaCB3cml0ZWJhY2ssIGFtb25nIG90aGVyIHpvbmUtcmV1c2UgaXNzdWVz
LAo+IGFuZCBoZSBwbGFucyBhIHByb3BlciBzZXJpZXMgaW4gSmFudWFyeS4gQSBzZWNvbmQgZml4
IGZvciB0aGUgc2FtZQo+IGh1bmsgd291bGQgb25seSBnZXQgaW4gdGhlIHdheSwgc28gSSdsbCBs
ZWF2ZSB0aGF0IG9uZSB0byBoaW0sCj4gaW5jbHVkaW5nIHRoZSBub24tZGl2aXNpYmxlIHJlY29y
ZC1zaXplIGNhc2UuIFBsZWFzZSB0cmVhdCAxLzMgYXMKPiBkcm9wcGVkIGZyb20gbXkgc2lkZTsg
aWYgaXQgaXMgYWxyZWFkeSBxdWV1ZWQgc29tZXdoZXJlLCBsZXQgbWUga25vdwo+IGFuZCBJJ2xs
IG1ha2Ugc3VyZSBub3QgdG8gZHVwbGljYXRlIGl0LgoKT2suCgo+Cj4+IFsyLzNdIG10ZDogbXRk
c3dhcDogYWNjb3VudCBmb3IgdGhlIHN3YXAgaGVhZGVyIHBhZ2Ugd2hlbiBkaXNjYXJkaW5nCj4+
ICAgICAgIChubyBjb21taXQgaW5mbykKPgo+IFRoaXMgb25lIGlzIGluZGVwZW5kZW50IG9mIEFk
cmlhbidzIHdvcmsgYW5kIHN0aWxsIHVuZml4ZWQgaW4gbXRkL25leHQKPiBhcyBmYXIgYXMgSSBj
YW4gc2VlLiBDb3VsZCB5b3UgdGFrZSBhIGxvb2sgYXQgaXQ/IEl0IHN0aWxsIGFwcGxpZXMKPiBj
bGVhbmx5IHRvIG10ZC9uZXh0IDcxNDQ3N2Y2MTE5ZCBhbmQgdG8gbmV4dC0yMDI2MTIyMS4gSWYg
aXQgaXMKPiBlYXNpZXIsIEkgY2FuIHJlc2VuZCBpdCBhbG9uZSBhcyBhIHNpbmdsZSBwYXRjaC4K
CkkgZG9uJ3QgcmVtZW1iZXIgd2h5IEkgZGlzY2FyZGVkIGl0LiBQbGVhc2UgcmVzZW5kIGluZGVl
ZCBpZiB5b3UKY29uc2lkZXIgdGhhdCB0aGVyZSB3YXMgbm8gY29tbWVudCB0byBhZGRyZXNzIG9u
IGl0LgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
