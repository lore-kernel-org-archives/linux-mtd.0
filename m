Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726D5606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FD7DEGz6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTlltyL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W5Vqlykd5348IwrkF+3s3PDTQQCW4Y9q3MinWtM07A8=; b=FD7DEGz6a1YqdLPYQw8jxU3faj
	TZk5LSO43iMkc7w1Rs2ddFEFxpnjrpZA0WtegOcfFWtHiy2r+1cp+x1QYnVax9fnRE5LdO+qzjeC4
	+cTtkOo81DGfuuRWPdcRSq1C5goIgv+7ZN0+b25sgyvVMzqGv1mQPa1naD69u6TQorNEgAb1KXYNX
	l3lkwFCrzJdIK2bRiuPsxeZeb9f85+dWklnDvN68YdtJIXMRAP9x7RSs76iPfGEV6hiVsnhYd1zQw
	LqdmmTZ8p45uRt1EfgxSqXHhDzKGs0a2T3MFU7G4/30oDMScIfYAmWCi3E73cl0X2p4Sexkow3nlJ
	4d8w7BpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdFW-0000000EzJj-3VoO;
	Thu, 10 Dec 2026 12:27:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdFV-0000000EzJR-3IAu
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:27:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 893144392A;
	Thu, 10 Dec 2026 12:27:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F39A1F00A06;
	Thu, 10 Dec 2026 12:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905669;
	bh=fuQvC+oRE5CK24XEAdJ7jzmTILcT/e7ni0sfIXz3x94=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aTlltyL+72zCkHMnMlu5XKk+jm2ZFpSnv1h0cwHynVscIYKEGzTkWwvLzqflsR5WA
	 zxbpOmXpbUtlYEYY+BsLF/9HLj6uOu9sNs+8LmKNcROkIUX0u3HFDXQkUDgLlwptXb
	 MO4fwkBtPuYZvygM02bIJEBj+L0eK6ip31AhrkBOU3e7cebGYvzTBQCnAcoR9xqBbH
	 GOnd5gvwA7IHBM8vmdv5JZ6r8v4Z6Yb5xHKcHo6gYWcIVtDWPGpCsFK+2abhRRw4/D
	 GkjwgjKDvwUllmX7V/17Qx3+zSKTOUqDUsd8PYBourb8SsZuhDuhcr12rCaBY3yy6a
	 LFPsNIADicmag==
Message-ID: <sashiko-outbox-261033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
To: "Lee Jones" <lee@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Jacky
 Huang" <ychuang3@nuvoton.com>, "Shan-Chun Hung" <schung@nuvoton.com>, "Hui-Ping
 Chen" <hpchen0nvt@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261210120417.2190495-11-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
 <20261210120417.2190495-11-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:27:48 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiByYXduYW5kOiBu
dXZvdG9uOiBHRlBfS0VSTkVMIHVuZGVyIGNvbnRyb2xsZXIgbG9jawogIGludmVydHMgZnNfcmVj
bGFpbQotLQoKY29tbWl0IGZmZTQ4Mzg4ZTkzYjVhNjExNTAyY2EwMGU0MzQ3NDFiNzNiYTBlMTIK
QXV0aG9yOiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKbXRkOiByYXduYW5kOiBudXZvdG9u
OiBHcm93IGNvbnRyb2xsZXIgc3VicGFnZSBidWZmZXIgZm9yIGxhcmdlciBjaGlwcwoKVGhpcyBj
b21taXQgcmVwbGFjZXMgdGhlIHVuY29uZGl0aW9uYWwgcGVyLWNoaXAgZGV2bV9remFsbG9jKCkg
b2YKbmFuZC0+YnVmZmVyIGluIG1hMzVfbmFuZF9od2VjY19pbml0KCkgd2l0aCBhIHNpemUtdHJh
Y2tlZApkZXZtX2tyZWFsbG9jKCkgdW5kZXIgbmFuZC0+Y29udHJvbGxlci5sb2NrIHNvIHRoZSBz
aGFyZWQgYnVmZmVyIG9ubHkKZ3Jvd3Mgd2hlbiBhIGxhcmdlci1wYWdlIGNoaXAgaXMgYXR0YWNo
ZWQuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1u
YW5kLWNvbnRyb2xsZXIuYyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L251dm90b24tbWEzNWQxLW5h
bmQtY29udHJvbGxlci5jCj4gaW5kZXggMWEzNmIyMjdkZGViMi4uYjExODMzNjM4ZTlkMSAxMDA2
NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1uYW5kLWNvbnRy
b2xsZXIuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L251dm90b24tbWEzNWQxLW5hbmQt
Y29udHJvbGxlci5jCgpbIC4uLiBdCgo+IEBAIC0yMzgsOSArMjM5LDE5IEBAIHN0YXRpYyBpbnQg
bWEzNV9uYW5kX2h3ZWNjX2luaXQoc3RydWN0IG5hbmRfY2hpcCAqY2hpcCwgc3RydWN0IG1hMzVf
bmFuZF9pbmZvICpuCj4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSBtdGQtPmRldi5wYXJlbnQ7Cj4g
IAl1MzIgcmVnOwo+ICAKPiAtCW5hbmQtPmJ1ZmZlciA9IGRldm1fa3phbGxvYyhkZXYsIG10ZC0+
d3JpdGVzaXplLCBHRlBfS0VSTkVMKTsKPiAtCWlmICghbmFuZC0+YnVmZmVyKQo+IC0JCXJldHVy
biAtRU5PTUVNOwo+ICsJbXV0ZXhfbG9jaygmbmFuZC0+Y29udHJvbGxlci5sb2NrKTsKPiArCWlm
IChtdGQtPndyaXRlc2l6ZSA+IG5hbmQtPmJ1ZmZlcl9zaXplKSB7Cj4gKwkJdTggKmJ1ZjsKPiAr
Cj4gKwkJYnVmID0gZGV2bV9rcmVhbGxvYyhkZXYsIG5hbmQtPmJ1ZmZlciwgbXRkLT53cml0ZXNp
emUsIEdGUF9LRVJORUwpOwo+ICsJCWlmICghYnVmKSB7Cj4gKwkJCW11dGV4X3VubG9jaygmbmFu
ZC0+Y29udHJvbGxlci5sb2NrKTsKPiArCQkJcmV0dXJuIC1FTk9NRU07Cj4gKwkJfQo+ICsJCW5h
bmQtPmJ1ZmZlciA9IGJ1ZjsKPiArCQluYW5kLT5idWZmZXJfc2l6ZSA9IG10ZC0+d3JpdGVzaXpl
Owo+ICsJfQo+ICsJbXV0ZXhfdW5sb2NrKCZuYW5kLT5jb250cm9sbGVyLmxvY2spOwoKW1NldmVy
aXR5OiBNZWRpdW1dCkNhbiBjYWxsaW5nIGRldm1fa3JlYWxsb2MoKSB3aXRoIEdGUF9LRVJORUwg
d2hpbGUgaG9sZGluZwpuYW5kLT5jb250cm9sbGVyLmxvY2sgaW52ZXJ0IGxvY2tpbmcgb3JkZXIg
d2l0aCBmc19yZWNsYWltPwoKV2hlbiBzd2FwIGlzIGVuYWJsZWQgb24gYW4gbXRkc3dhcCBkZXZp
Y2UgYmFja2VkIGJ5IHRoaXMgY29udHJvbGxlciwKcmVjbGFpbSBzeW5jaHJvbm91c2x5IHdyaXRl
cyBvdXQgcGFnZXMgdGhyb3VnaCBtdGRfcXVldWVfcnEoKSwgd2hpY2gKdGFrZXMgY2hpcC0+Y29u
dHJvbGxlci0+bG9jayBpbiBuYW5kX2dldF9kZXZpY2UoKToKCkNQVTAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIENQVTEKLS0tLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
LS0tLQpsb2NrKCZuYW5kLT5jb250cm9sbGVyLmxvY2spCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIGxvY2soZnNfcmVjbGFpbSkKbG9jayhmc19yZWNsYWltKQogICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBsb2NrKCZuYW5kLT5jb250cm9sbGVyLmxvY2spCgog
KioqIERFQURMT0NLICoqKgoKQ1BVMDogbWEzNV9uYW5kX2h3ZWNjX2luaXQoKSAtPiBkZXZtX2ty
ZWFsbG9jKC4uLiwgR0ZQX0tFUk5FTCkKQ1BVMTogcGFnZW91dCgpIC0+IHN3YXBfd3JpdGVvdXQo
KSAtPiAuLi4gLT4gbXRkX3F1ZXVlX3JxKCkgLT4KICAgICAgbXRkc3dhcF93cml0ZV9ibG9jaygp
IC0+IG10ZF93cml0ZSgpIC0+IG5hbmRfZ2V0X2RldmljZSgpCgpUaGlzIHRyaWdnZXJzIGEgbG9j
a2RlcCBjaXJjdWxhciBkZXBlbmRlbmN5IHdhcm5pbmcsIGFuZCBjYW4gZGVhZGxvY2sgaWYKcmVj
bGFpbSB3cml0ZXMgdG8gYW4gYWxyZWFkeS1yZWdpc3RlcmVkIHNpYmxpbmcgY2hpcCB3aGlsZSBh
bm90aGVyIGNoaXAKaXMgYmVpbmcgcHJvYmVkIHVuZGVyIG1lbW9yeSBwcmVzc3VyZS4KClVzaW5n
IEdGUF9OT0lPIGZvciBkZXZtX2tyZWFsbG9jKCkgYXZvaWRzIGVudGVyaW5nIHJlY2xhaW0gSS9P
IHVuZGVyCm5hbmQtPmNvbnRyb2xsZXIubG9jay4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAxMjA0MTcuMjE5MDQ5NS0xLWxl
ZUBrZXJuZWwub3JnP3BhcnQ9MTAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
