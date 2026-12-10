Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8CA606A6AD
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ixp3pkb3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtxss/sv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pkYLwEsZs4C+NMgDoNAQNwjAOYq8e9MAPezzsIQoDDM=; b=ixp3pkb33TD6tDuZWVdBc1tS4f
	OlkLQxz4SYM4AYxQZziqQ+IRcxH70mrBYi6EI08MfNtLTArqpEGBv33GmtMknCQvGnpedJTX9cCQ2
	1sWxxoHQQ5NfcTRp35a0b1cV3LJ/GCLi024QPN4MQJQ0zecIU6+uSQpN/I95u6jBhp1gybyqDHw82
	QQYpmlsQiS/yQrKbUk6Sljmg3LO3HCLHZIOAD+0mnGJh40TZ/WVjTiYbv/l+IjjMwQwmpB1rNHtUY
	1hdKOa3MJ4gzKjQqCsj5RLrOE4dgXehIn6X3Yz7NzgNCzken5ZCJJBxEj8HAuP3kW2370QiZxgHax
	hHBtAPmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZdT-0000000EA7R-38ZS;
	Thu, 10 Dec 2026 08:36:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZdR-0000000EA5j-2t8c
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:36:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 586B540E31;
	Thu, 10 Dec 2026 08:36:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85B41F00A1C;
	Thu, 10 Dec 2026 08:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891777;
	bh=c7Q01cx79k4u/kvpNRCc7dN4IgXn0Smix39XL43LOkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jtxss/sv9oB1tlvTgUMRAQFcqKVo7ltasx2I1gFpM7OLmASOjtjJV8IDRp7SEyruL
	 VXxHa/rXfzT/5InSvzpOQEaAeMUD17HzfCpX/g5sdYMH+hsAZZxSN3/dZowxBeLGiy
	 1MqqV9PpBwXy6xx9ikwaNZXrVEcfihbThr3UVg0U/LLFLaP3Z5hiHRSaE5HznPkKb+
	 Xu77lwzE+pwBCjqbukWo9sKPSSYUW4/jwLLZtEpuOqpnh5awg+s14pPxiLUPmq9hLX
	 jeyBqm6zzl3bJxfJKFkTSadq9Ysu3IlbfTBrCHbjUO7tzBRlgc58jQzQszY9PKg64d
	 uPEbHX31RmYgQ==
Message-ID: <sashiko-outbox-260541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] mtd: spi-nor: gigadevice: Add support for
 gd55lf01gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axpbQpU7CxnfOs4N@gigadevice>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
 <axpbQpU7CxnfOs4N@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:36:16 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBn
aWdhZGV2aWNlOiBnZDU1bGYwMWdmIGxhY2tzIHJlYWRfc3IyIGZpeHVwIGFuZAogIFNQSV9OT1Jf
SEFTX0NNUAotLQoKY29tbWl0IDhmNjhkZjI1M2QxN2FiMTM0NWRlNDU3OGZlNTQ3M2E1ZDE5ODBh
ZTEKQXV0aG9yOiBUZW5nIFd1IDxnaWdhZGV2aWNlMjAyNUBnbWFpbC5jb20+CgptdGQ6IHNwaS1u
b3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1bGYwMWdmCgpUaGlzIGNvbW1pdCBh
ZGRzIGEgZmxhc2hfaW5mbyBlbnRyeSBmb3IgdGhlIEdpZ2FEZXZpY2UgR0Q1NUxGMDFHRiBmbGFz
aAp0byBlbmFibGUgc29mdHdhcmUgd3JpdGUgcHJvdGVjdGlvbiB1c2luZyA0LWJpdCBCUCBhbmQg
VEIgYXQgU1IxIGJpdCA2LgoKTGluazogaHR0cHM6Ly9naXRodWIuY29tL1dULTg4Ni9EQVRBU0hF
RVQKCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jIGIvZHJp
dmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBpbmRleCA3YTc3NWJiMmYzNWFlLi40ODhh
MTY4MmQxMzUwIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5j
Cj4gKysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBAQCAtMTIxLDYgKzEy
MSwxMCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGZsYXNoX2luZm8gZ2lnYWRldmljZV9ub3JfcGFy
dHNbXSA9IHsKPiAgCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NjAsIDB4MWMpLCAvKiBnZDU1bGIw
MmdmICovCj4gIAkJLmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfNEJJVF9CUCB8
Cj4gIAkJCSBTUElfTk9SX0hBU19UQiB8IFNQSV9OT1JfVEJfU1JfQklUNiwKPiArCX0sIHsKPiAr
CQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NjMsIDB4MWIpLCAvKiBnZDU1bGYwMWdmICovCj4gKwkJ
LmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfNEJJVF9CUCB8Cj4gKwkJCSBTUElf
Tk9SX0hBU19UQiB8IFNQSV9OT1JfVEJfU1JfQklUNiwKPiAgCX0sCj4gIH07CgpbU2V2ZXJpdHk6
IE1lZGl1bV0KQ2FuIGVuYWJsaW5nIFNQSV9OT1JfSEFTX0xPQ0sgaGVyZSBjbG9iYmVyIG5vbi12
b2xhdGlsZSBTUjIgYml0cyBhbmQKbWlzaGFuZGxlIENNUD0xIHByb3RlY3Rpb24gd2hlbiBwYXJh
bXMtPm9wY29kZXMucmVhZF9zcjIgaXMgMD8KCkluIHRoZSBTRkRQIGR1bXAsIEJGUFQgRFdPUkQg
MTUgc2V0cyBRRVI9MDAxYgooQkZQVF9EV09SRDE1X1FFUl9TUjJfQklUMV9OT18xQl9XUikuICBz
cGlfbm9yX3BhcnNlX2JmcHQoKSBjbGVhcnMKcGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyIGFuZCB3
cml0ZV9zcjEgd2hpbGUgbGVhdmluZyAyLWJ5dGUgV1JTUiAoMHgwMSkKZW5hYmxlZCwgYXMgc2hv
d24gaW4gdGhlIGRlYnVnZnMgcGFyYW1zIGR1bXAuCgpXaXRob3V0IHJlYWRfc3IyLCBzcGlfbm9y
X3JlYWRfc3IyX2NhcmVmdWwoKSBzeW50aGVzaXplcyBTUjIgYXMgMHgwMiBpbgo0LWJpdCBtb2Rl
IG9yIDB4MDAgaW4gMS1iaXQvMi1iaXQgbW9kZS4gIEV2ZXJ5IGxvY2sgb3IgdW5sb2NrIHRoZW4g
d3JpdGVzCnRoYXQgdmFsdWUgdmlhIDItYnl0ZSBXUlNSIHdpdGhvdXQgcmVhZGJhY2sgdmVyaWZp
Y2F0aW9uLCBjbGVhcmluZwpub24tdm9sYXRpbGUgUUUgaW4gMS1iaXQvMi1iaXQgbW9kZSBhbmQg
b3RoZXIgU1IyIGJpdHMgKENNUCwgU1JQMSkuCgpCZWNhdXNlIHJlYWRfc3IyIGlzIDAgYW5kIFNQ
SV9OT1JfSEFTX0NNUCBpcyBvbWl0dGVkLApzcGlfbm9yX2dldF9zcl9jbXBfbWFzaygpIHJldHVy
bnMgMCBhbmQgaWdub3JlcyBwcmUtZXhpc3RpbmcgQ01QPTEKcHJvdGVjdGlvbiBpbiAxLWJpdC8y
LWJpdCBtb2RlOyBmdWxsLWNoaXAgcHJvdGVjdGlvbiAoQlA9MCwgQ01QPTEpIGlzCnJlcG9ydGVk
IGFzIHVubG9ja2VkIGFuZCBza2lwcGVkIGJ5IHNwaV9ub3Jfc3JfdW5sb2NrKCkuCgpMZWF2aW5n
IHJlYWRfc3IyIHVuc2V0IGFsc28gbWFrZXMgc3BpX25vcl9nZW5lcmljX3F1YWRfZW5hYmxlKCkg
c2VlCnNyWzFdID09IDAgYW5kIGlzc3VlIGEgbm9uLXZvbGF0aWxlIDItYnl0ZSBXUlNSIG9uIGV2
ZXJ5IHByb2JlIGFuZApyZXN1bWUgaW4gUXVhZCBtb2RlLgoKSWYgR0Q1NUxGMDFHRiBzdXBwb3J0
cyAweDM1IFJEQ1IgYW5kIGhhcyBDTVAgYXQgU1IyIGJpdCA2LCByZXN0b3JpbmcKcGFyYW1zLT5v
cGNvZGVzLnJlYWRfc3IyID0gU1BJTk9SX09QX1JEQ1IgaW4gYSBsYXRlX2luaXQgZml4dXAgKHNp
bWlsYXIKdG8gd2luYm9uZF9ub3JfbGF0ZV9pbml0KCkpIGFuZCBzZXR0aW5nIFNQSV9OT1JfSEFT
X0NNUCB3b3VsZCBmaXggYm90aAppc3N1ZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzNmOTBhZDAxNGQ3ZjQyNGU4Yzc4N2JjYmFmM2Fh
ODI1QGdtYWlsLmNvbT9wYXJ0PTkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
