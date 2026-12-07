Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46312606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1kB6Ai4I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZhvSOLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zyzGEFVRH2zqvz3gcU+yKSTdhb+koG0oQWj8X8WxPyE=; b=1kB6Ai4IKdAnfuz1W0794mNz6/
	Z8/HDeol/tHZDFeda0wW1ljW7uz3h/Isvcj1yCLDd2h/2xvUbdOYRCcJtPWNhipEIUpsFsleP5dXf
	1ORN7TeMEGAeB9V5xO54+PzqFjlut59MpNS73H0YFg0gBeQHNOqEkB9OAMoLpz3kR3Yp+7VC6f0AU
	0RZYCyhyIuCOBDms+DM5DcY8WAhVSqGKsVUu7R9HubGr/X39DoZVNlt6d3oWOcN5nzo8YSLHHvXiE
	7T5q1ze1Vk4BX0qg9+NnJKTQhK3kSbgP9MS48ABo8RPyd1mHBRICqU5oJ92QYIvj5wDSRIodC/x/S
	B0RKu5hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6O-00000004vMK-35kk;
	Mon, 07 Dec 2026 08:29:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU6N-00000004vM9-2pTC
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:29:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42E6443C34;
	Mon,  7 Dec 2026 08:29:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B001F0093B;
	Mon,  7 Dec 2026 08:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632178;
	bh=VAxscxz1LhZFp0RjYPS1Hfe5P0NI7uUgoY7Cv2alF2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZhvSOLE3+dC7rTr7q8/NXVgk7sOKBdVBue0w8A3MtnBxn/ObWdNiCsriloeBMmKh
	 kEU+KkL3JC9bG/UMmNYtDGVmcHKnJDF6qfi9u/hbvlh5EIXabvRpBN3EbXiURXNVrt
	 q1nkfzIVxa4OBTvGWcCGIPX7UC7Hr80T2W6byM0Fk//AFMJpMAdTfGmzdz7wMPkhmh
	 v2UmN/mS0fKhkQQUQtDd5MbFwPigYMpbaRlmp/SxZRx2hMs+62fIS5XqrojYcpTGdS
	 X0JRua5zCLSC7v5aMe8QPOAYOP0MqEpl3Viwm0/HHk0xzfu7ht25a1upJYjv95lIOh
	 RzYJdwOANv+Lw==
Message-ID: <sashiko-outbox-253566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: cfi_cmdset_0002: cast away __iomem in
 cfi_amdstd_point()
To: "Orgad Shaneh" <orgads@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org, lkp@intel.com
In-Reply-To: <20261207081122.1626801-1-orgads@gmail.com>
References: <20261205041615.AeQIjiTP-lkp@intel.com>
 <20261207081122.1626801-1-orgads@gmail.com>
Date: Mon, 07 Dec 2026 08:29:35 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBjZmlfYW1kc3Rk
X3BvaW50KCkgZm9yY2VzIF9faW9tZW0gY2FzdCBvbnRvIG5vbi1ub3JtYWwKICBtYXAtPnZpcnQK
LS0KCmNvbW1pdCAzMzA4Zjg5NGZhZjQ4ZjA1ZDQ4OTYwMTkzNDUzMDU1MWJmM2FiMzJkCkF1dGhv
cjogT3JnYWQgU2hhbmVoIDxvcmdhZHNAZ21haWwuY29tPgoKbXRkOiBjZmlfY21kc2V0XzAwMDI6
IGNhc3QgYXdheSBfX2lvbWVtIGluIGNmaV9hbWRzdGRfcG9pbnQoKQoKVGhpcyBjb21taXQgYWRk
cyBhICh2b2lkIF9fZm9yY2UgKikgY2FzdCB3aGVuIGFzc2lnbmluZyBtYXAtPnZpcnQgdG8KKnZp
cnQgaW4gY2ZpX2FtZHN0ZF9wb2ludCgpIHRvIHNpbGVuY2UgYSBzcGFyc2UgYWRkcmVzcy1zcGFj
ZSB3YXJuaW5nLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvY2hpcHMvY2ZpX2NtZHNldF8w
MDAyLmMgYi9kcml2ZXJzL210ZC9jaGlwcy9jZmlfY21kc2V0XzAwMDIuYwo+IGluZGV4IDViNWE3
ODExZTQ1N2EuLjhmMzlmYWZhZmZkZGUgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvY2hpcHMv
Y2ZpX2NtZHNldF8wMDAyLmMKPiArKysgYi9kcml2ZXJzL210ZC9jaGlwcy9jZmlfY21kc2V0XzAw
MDIuYwo+IEBAIC0xMjg3LDcgKzEyODcsNyBAQCBzdGF0aWMgaW50IGNmaV9hbWRzdGRfcG9pbnQo
c3RydWN0IG10ZF9pbmZvICptdGQsIGxvZmZfdCBmcm9tLCBzaXplX3QgbGVuLAo+ICAJY2hpcG51
bSA9IChmcm9tID4+IGNmaS0+Y2hpcHNoaWZ0KTsKPiAgCW9mcyA9IGZyb20gLSAoY2hpcG51bSA8
PCBjZmktPmNoaXBzaGlmdCk7Cj4gIAo+IC0JKnZpcnQgPSBtYXAtPnZpcnQgKyBjZmktPmNoaXBz
W2NoaXBudW1dLnN0YXJ0ICsgb2ZzOwo+ICsJKnZpcnQgPSAodm9pZCBfX2ZvcmNlICopbWFwLT52
aXJ0ICsgY2ZpLT5jaGlwc1tjaGlwbnVtXS5zdGFydCArIG9mczsKPiAgCWlmIChwaHlzKQo+ICAJ
CSpwaHlzID0gbWFwLT5waHlzICsgY2ZpLT5jaGlwc1tjaGlwbnVtXS5zdGFydCArIG9mczsKCltT
ZXZlcml0eTogTWVkaXVtXQpJcyBjYXN0aW5nIG1hcC0+dmlydCB0byB2b2lkICogd2l0aCBfX2Zv
cmNlIGhpZGluZyBhIHJlYWwgX19pb21lbSBidWcKaGVyZT8KCm1hcF9pc19saW5lYXIobWFwKSAm
JiBtYXBfaXNfc2ltcGxlKG1hcCkgZG9lcyBub3QgZ3VhcmFudGVlIHRoYXQKbWFwLT52aXJ0IGNh
biBiZSByZWFkIGFzIG5vcm1hbCBtZW1vcnkuICBTaW1wbGUgbWFwIGFjY2Vzc29ycyBzdGlsbCB1
c2UKbWVtY3B5X2Zyb21pbygpIG9uIG1hcC0+dmlydCBhbmQgb25seSB1c2UgcGxhaW4gbWVtY3B5
KCkgd2hlbgptYXAtPmNhY2hlZCBpcyBzZXQuCgpPbiBhcm02NCwgcGh5c21hcF9mbGFzaF9wcm9i
ZSgpIG1hcHMgY2ZpLWZsYXNoIGRldmljZXMgdmlhIGlvcmVtYXAoKSBhcwpQUk9UX0RFVklDRV9u
R25SRSB3aGlsZSBzdGlsbCBzYXRpc2Z5aW5nIGJvdGggY2hlY2tzLiAgV2hlbiBhIGNhbGxlcgpz
dWNoIGFzIGpmZnMyX3NjYW5fZGlyZW50X25vZGUoKSBydW5zIHN0YW5kYXJkIG1lbWNweSgpIG9u
IHRoZSBwb2ludGVyCmZyb20gbXRkX3BvaW50KCksIHVuYWxpZ25lZCBsb2FkcyB0cmlnZ2VyIGEg
a2VybmVsIGFsaWdubWVudCBmYXVsdC4KClNpbWlsYXJseSwgb24gc3BhcmM2NCwgdWZsYXNoX2Rl
dmluaXQoKSBzZXRzIG1hcC52aXJ0IHdpdGggb2ZfaW9yZW1hcCgpLAp3aGljaCByZXR1cm5zIGEg
cmF3IHBoeXNpY2FsIGFkZHJlc3MgdGhhdCBmYXVsdHMgaWYgZGVyZWZlcmVuY2VkIGFzIGEKcGxh
aW4gcG9pbnRlci4KCkNvdWxkIGZpeHVwX3VzZV9wb2ludCgpIGluc3RlYWQgcmVzdHJpY3QgcG9p
bnQoKSB0byBtYXBwaW5ncyBzYWZlIGZvcgpkaXJlY3QgbWVtb3J5IGFjY2Vzcywgc3VjaCBhcyBt
YXAtPmNhY2hlZCwgbGlrZSBjb21taXQgMzExNjc3MmNjMzAzCigibXRkOiBwaHJhbTogVXNlIEkv
TyBtZW1vcnkgYWNjZXNzb3JzIHdoZW4gaW4gdW5jYWNoZWQgbWFwcGluZ3MiKSBkaWQKZm9yIHBo
cmFtPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIwNzA4MTEyMi4xNjI2ODAxLTEtb3JnYWRzQGdtYWlsLmNvbT9wYXJ0PTEKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
