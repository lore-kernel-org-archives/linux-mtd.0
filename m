Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F13606A31A
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=im64ITc6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJBx8KGd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jZ9Yd9QkQT6rULIZvDriylBjP+R3ejgVL8oPEMT1z2I=; b=im64ITc6XyZ9WD4HLzyqEBYpa1
	doDc8UbqrnjIQa8mL8DyOsguI/CNu32S2oJLTxex8Sbp3BNTXJphjYzbcHJo1U/vWuWut05++zYMU
	rewKEHc7dA4E6d1VSvsfKlsgDjEXOFl4nMfLOCoGY4vNQhQ9hgUgHiP7Xyzth2iVFYp5wsZNNFHi6
	JsWRn18lLFmfJ4x5n6SHT6hs8i0lA15fP2+ER1TDyny0xrrq/q4Wp1v/QPnv6+SanwKbFk396Jt/A
	UlRldFkyzmX68m2P0Q083VSv4qNncpCbS4GJ+WYp7ZQPsEEo8VtMc/hrbRGpGqSwPW4FVW/iVEQhR
	R/x6IM4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzMJ-00000000dzm-3K9G;
	Fri, 11 Dec 2026 12:04:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzMH-00000000dzR-2lln
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:04:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2B3D60A8A;
	Fri, 11 Dec 2026 12:04:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4903B1F0092B;
	Fri, 11 Dec 2026 12:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990656;
	bh=2EDcBxv1YsZwZEClprt08OcatTs/fpApq4HrMQU8CCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJBx8KGdy+xNo7vv1YpYukMsaSRizJwTRuhYv9433Es3kE76aacBDOgAaII2dvurz
	 wyrkYw8m40PEZkgk/HnDy6OiNFeI54sxF1wIE2OFz5R6ZgRjMUrCFRlFDcFgBcBWrY
	 2/UJ21wrsC5HxMzRChDa6/2gx9RLgpku2/8aDzN/6R601CVTS6iZzk2qk0pxdc5aeX
	 HxDXjybuLgwZv9GeU5Hbvc/RBjTX+i7xPte7d0Y11ajd0iV12rNh7LGEjLUWEti1xh
	 KFTrzKxmLFStIVzz/UmuRfjD9TpbTSzyhc+3oVF1DdaVB60pmv02STidoE2jIpp9iu
	 S8kNsI1bPCu0w==
Message-ID: <sashiko-outbox-263333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] jffs2: check the data CRC of a node in RAM, not
 through point()
To: "Orgad Shaneh" <orgads@gmail.com>, richard@nod.at, miquel.raynal@bootlin.com, dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261211114851.3803152-1-orgads@gmail.com>
References: <20261211114851.3803152-1-orgads@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:04:15 +0000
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gamZmczI6IGNvbW1pdCBtZXNz
YWdlIGNpdGVzIHN0YWxlIEFNRCBOT1IgYmVuY2htYXJrIGFuZAogIGluY29tcGxldGUgTVREIGxp
c3QKLS0KCmNvbW1pdCA1YTY1Nzc2Y2U0Y2ZmMGRjNWNmZTFhMzA4ZjBjNWY5MWVkNjcxNzZkCkF1
dGhvcjogT3JnYWQgU2hhbmVoIDxvcmdhZHNAZ21haWwuY29tPgoKamZmczI6IGNoZWNrIHRoZSBk
YXRhIENSQyBvZiBhIG5vZGUgaW4gUkFNLCBub3QgdGhyb3VnaCBwb2ludCgpCgpUaGlzIGNvbW1p
dCByZW1vdmVzIHRoZSBtdGRfcG9pbnQoKSBwYXRoIGZyb20gY2hlY2tfbm9kZV9kYXRhKCkgc28g
SkZGUzIKYWx3YXlzIGFsbG9jYXRlcyBhIGJ1ZmZlciBhbmQgcmVhZHMgbm9kZSBkYXRhIHZpYSBq
ZmZzMl9mbGFzaF9yZWFkKCkKYmVmb3JlIGNvbXB1dGluZyBjcmMzMigpLgoKPiBUaGUgTVREcyB0
aGF0IGNhbiBiZSBwb2ludGVkIGF0IHRvZGF5IGFyZSBjZmlfY21kc2V0XzAwMDEgKEludGVsIE5P
UiksCj4gbHBkZHIsIG1hcF9yYW0gYW5kIG1hcF9yb20sIGFuZCBpbiBtdGQvbmV4dCBjZmlfY21k
c2V0XzAwMDIgb24gbWFwcwo+IHRoYXQgc2V0IG1hcC0+Y2FjaGVkLgo+Cj4gT24gYW4gT2N0ZW9u
IGJvYXJkIHdpdGggYW4gOC1iaXQgQU1EIE5PUiwgd2l0aCB0aGUgcG9pbnQoKSBzdXBwb3J0Cj4g
b2YgY2ZpX2NtZHNldF8wMDAyIGluIG10ZC9uZXh0LCB0aGUgZmlyc3QgbG9va3VwIG9mIGEgNDYu
NiBNQiBmaWxlCj4gY2hlY2tzIHRoZSBkYXRhIGF0IDIuNzcgTUIvcyB0aHJvdWdoIHBvaW50KCkg
YW5kIGF0IDMuMzcgTUIvcwo+IGZyb20gYSBidWZmZXIgKDE2LjggcyBhZ2FpbnN0IDEzLjggcyks
IHRoZSByYXRlIG9mIGEgcGxhaW4gcmVhZCBvZgo+IHRoZSBwYXJ0aXRpb24uCgpbU2V2ZXJpdHk6
IExvd10KSXMgdGhlIE9jdGVvbiBBTUQgTk9SIGJlbmNobWFyayBzdGlsbCBhY2N1cmF0ZSBmb3Ig
Y2ZpX2NtZHNldF8wMDAyIGluCm10ZC9uZXh0PwoKQ29tbWl0IDYzMGUxZTVjZjNiYSAoIm10ZDog
Y2ZpX2NtZHNldF8wMDAyOiBwb2ludCgpIG9ubHkgdGhyb3VnaAptYXAtPmNhY2hlZCIpIHJlc3Ry
aWN0ZWQgZml4dXBfdXNlX3BvaW50KCkgYW5kIGNmaV9hbWRzdGRfcG9pbnQoKSB0byBtYXBzCndp
dGggbWFwLT5jYWNoZWQuICBOZWl0aGVyIHBoeXNtYXAtY29yZSBub3IgT2N0ZW9uJ3MgZmxhc2hf
c2V0dXAgc2V0cwptYXAtPmNhY2hlZCwgc28gYW4gdW5jYWNoZWQgQU1EIE5PUiBubyBsb25nZXIg
dGFrZXMgdGhlIG10ZF9wb2ludCgpIHBhdGguCgpUaGUgMi43NyBNQi9zIHZzIDMuMzcgTUIvcyBu
dW1iZXJzIGNvbWUgZnJvbSAzZjYzM2Q3ZjRmODggKCJtdGQ6CmNmaV9jbWRzZXRfMDAwMjogaW1w
bGVtZW50IHBvaW50KCkgZm9yIHNpbXBsZSBsaW5lYXIgbWFwcyIpLCBiZWZvcmUKdW5jYWNoZWQg
bWFwLT52aXJ0IHBvaW50aW5nIHdhcyByZW1vdmVkLgoKVGhlIGxpc3Qgb2YgcG9pbnRhYmxlIE1U
RHMgYWxzbyBvbWl0cyBtdGRyYW0sIHBocmFtICh3aGVuIGNhY2hlZCksIHNscmFtLApwbWM1NTEs
IGFuZCB1Y2xpbnV4LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxMTExNDg1MS4zODAzMTUyLTEtb3JnYWRzQGdtYWlsLmNvbT9w
YXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
