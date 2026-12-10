Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447F9606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHjt3boY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNiud4T8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N/iFHoen5WOwTw2EP2ublKt0+UfO+mTOFLUqbfv8yCA=; b=YHjt3boY9TMGdlerPi30aq/sUa
	pWtaMA+fzVvcmsm6WEflACkfFUQ3Jo6prQL7CdFmlbp8xN+GuDJGY5kb+jIGgiIuBnQ4drRheEIQ/
	l8WL1lDYOPlIibMIKMg7aEUoZUdryuDbXOwm5X+YfHO2b0vCbngLSb2t3ld3b/fdAPbK3ZX4AjysN
	KE8PhzafFiMEeHZozKW9cTYE9wEgEocizBdz15IdBXqzx1p1xu2yLhqDEKi/MsWZ3t0HC/xsnUalc
	t5HwNT40CyoyBNkSQ2qE3UwECqNbZL4Sy/hVIc0xGzVJOJQQiaHwo+Z9Lwfg95G+9ZucXyRsERYzy
	FEp+/BRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZUB-0000000E89w-472X;
	Thu, 10 Dec 2026 08:26:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZUA-0000000E89k-2ykn
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:26:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E26D1611B5;
	Thu, 10 Dec 2026 08:26:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4030B1F0092B;
	Thu, 10 Dec 2026 08:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891201;
	bh=w1XkE+9Ibw7TMOfynblxbzG4JEjt5QhZUJHuMCnBbqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QNiud4T8lgf+8nKztiuCnOfS/sVU7bjEGjbe/DtG/gKGx7+wqjcJ4eBzQau3YeSAA
	 DzFcmqx4/7Aa1aTtmbrcTvakUgRAnscB8fh06BgLjAguGta9N1V2K65vF5papziKk8
	 b1pEz+I79mKu7SeQ4z7TgsvRzmH76nSbEeU2vZrdFZ1MJ6T0XxYtKmaYCU+Tz/SSC0
	 2s1fddYFrpF9043J9HuFKIrvS+X3VFGWyaJ3Atun/74rLKL9+K0IebGrrcmb1h+5xd
	 dvDCWWDdJVtuPUim+2rmK89iheWPlp2VtskTXoxxZmWkFvQ4vMPN+wthPDMCMW3EBt
	 WTJXnBRBH/czA==
Message-ID: <sashiko-outbox-260527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] mtd: spi-nor: gigadevice: Add support for
 gd25lb512mf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axpbKkjQQAc0owGf@gigadevice>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
 <axpbKkjQQAc0owGf@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:26:40 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjog
Z2lnYWRldmljZTogbWlzc2luZyByZWFkX3NyMiBmaXh1cCBjbG9iYmVycyBTUjIKICBvbiBTV1Ag
d3JpdGVzCi0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBnaWdhZGV2aWNlOiBnZDI1bGI1MTJtZiBT
V1AgbGFja3MgQ01QIGFuZCBTUjIKICByZWFkIHN1cHBvcnQKLS0KCmNvbW1pdCAwODIwNmE0N2Fi
ZjRkZGEyZjRiMzc1NjM4ZDViMWI0MmQwNTYwMDk0CkF1dGhvcjogVGVuZyBXdSA8Z2lnYWRldmlj
ZTIwMjVAZ21haWwuY29tPgoKbXRkOiBzcGktbm9yOiBnaWdhZGV2aWNlOiBBZGQgc3VwcG9ydCBm
b3IgZ2QyNWxiNTEybWYKClRoaXMgY29tbWl0IGFkZHMgYSBmbGFzaF9pbmZvIGVudHJ5IGZvciB0
aGUgMS44ViBHaWdhRGV2aWNlIEdEMjVMQjUxMk1GCmZsYXNoIHRvIGVuYWJsZSBzb2Z0d2FyZSB3
cml0ZSBwcm90ZWN0aW9uIHdoaWxlIHJlbHlpbmcgb24gU0ZEUCBmb3IgdGhlCnJlbWFpbmluZyBw
YXJhbWV0ZXJzLgoKTGluazogaHR0cHM6Ly9naXRodWIuY29tL1dULTg4Ni9EQVRBU0hFRVQKCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jIGIvZHJpdmVycy9t
dGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBpbmRleCAwNTM3ZjJhY2YxNTdmLi44MjBiMDhhMGQ4
ZmRlIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gKysr
IGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBAQCAtMTA0LDYgKzEwNCwxNSBA
QCBzdGF0aWMgY29uc3Qgc3RydWN0IGZsYXNoX2luZm8gZ2lnYWRldmljZV9ub3JfcGFydHNbXSA9
IHsKPiAgCQkuc2l6ZSA9IFNaXzE2TSwKPiAgCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwg
U1BJX05PUl9IQVNfVEIsCj4gIAkJLm5vX3NmZHBfZmxhZ3MgPSBTRUNUXzRLIHwgU1BJX05PUl9E
VUFMX1JFQUQgfCBTUElfTk9SX1FVQURfUkVBRCwKPiArCX0sIHsKPiArCQkvKgo+ICsJCSAqIEdE
MjVMQjUxMk1GIC8gR0Q1NUxCMDFHRiAvIEdENTVMQjAyR0YgLyBHRDU1TEYwMUdGICgxLjhWKToK
PiArCQkgKiBzYW1lIFNSMSBsYXlvdXQgYXMgdGhlIDMuM1YgcGFydHMgYWJvdmUgKFMyLVM1ID0g
QlAwLUJQMywKPiArCQkgKiBTNi9CUDQgPSBVcHBlci9Mb3dlciBUQiBzZWxlY3RvciB3aGVuIENN
UD0wKS4KPiArCQkgKi8KPiArCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NjAsIDB4MWEpLCAvKiBn
ZDI1bGI1MTJtZiAqLwo+ICsJCS5mbGFncyA9IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SXzRC
SVRfQlAgfAo+ICsJCQkgU1BJX05PUl9IQVNfVEIgfCBTUElfTk9SX1RCX1NSX0JJVDYsCj4gIAl9
LAo+ICB9OwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBTV1Agd3JpdGVzIGNsb2JiZXIgbm9uLXZv
bGF0aWxlIFNSMiBiaXRzIG9uIGdkMjVsYjUxMm1mIHdpdGhvdXQgYQpmaXh1cCByZXN0b3Jpbmcg
cGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyPwoKSW4gdGhlIFNGRFAgZHVtcCwgQkZQVCBEV09SRCAx
NSBoYXMgUUVSPTAwMWIsIHNvIHNwaV9ub3JfcGFyc2VfYmZwdCgpCmNsZWFycyBwYXJhbXMtPm9w
Y29kZXMucmVhZF9zcjIgd2hpbGUga2VlcGluZyAyLWJ5dGUgV1JTUiAoMHgwMSkuCnNwaV9ub3Jf
cmVhZF9zcjJfY2FyZWZ1bCgpIHRoZW4gZmFicmljYXRlcyBTUjIgYXMgMHgwMCBpbiAxLS8yLWJp
dCBtb2RlCihvciAweDAyIGluIHF1YWQgbW9kZSksIGFuZCBTUjIgcmVhZGJhY2sgdmVyaWZpY2F0
aW9uIGlzIHNraXBwZWQuCgpFdmVyeSBsb2NrIG9yIHVubG9jayAoaW5jbHVkaW5nIHNwaV9ub3Jf
dHJ5X3VubG9ja19hbGwoKSkgdGhlbiBvdmVyd3JpdGVzCm5vbi12b2xhdGlsZSBTUjIsIHNpbGVu
dGx5IGNsZWFyaW5nIFFFIGluIDEtLzItYml0IG1vZGUgKHdoaWNoIGNhbiBicmVhawpxdWFkIGJv
b3Rsb2FkZXJzIG9uIHJlc2V0KSBhcyB3ZWxsIGFzIENNUCBhbmQgU1JQMS4KClJlc3RvcmluZyBw
YXJhbXMtPm9wY29kZXMucmVhZF9zcjIgPSBTUElOT1JfT1BfUkRDUiBpbiBhIGxhdGVfaW5pdCBm
aXh1cCwKYXMgd2luYm9uZF9ub3JfbGF0ZV9pbml0KCkgZG9lcywgd291bGQgYWxsb3cgU1dQIHRv
IHJlYWQgYW5kIHByZXNlcnZlIFNSMi4KCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgZ2QyNWxi
NTEybWYgYWxzbyBzZXQgU1BJX05PUl9IQVNfQ01QIHRvIGhhbmRsZSB0aGUgQ29tcGxlbWVudApQ
cm90ZWN0IGJpdCBpbiBTUjI/CgpUaGUgY29tbWVudCBub3RlcyB0aGF0IFM2L0JQNCBzZWxlY3Rz
IFVwcGVyIHZzIExvd2VyIHByb3RlY3Rpb24gd2hlbgpDTVA9MCwgYnV0IG9taXR0aW5nIFNQSV9O
T1JfSEFTX0NNUCAoYWxvbmcgd2l0aCByZWFkX3NyMiBiZWluZyAwKSBtYWtlcwpzcGlfbm9yX2dl
dF9zcl9jbXBfbWFzaygpIHJldHVybiAwLiAgT24gYSAxLS8yLWJpdCBTUEkgaG9zdCB3aGVyZQpz
cGlfbm9yX3F1YWRfZW5hYmxlKCkgZG9lcyBub3QgcnVuLCBwcmUtZXhpc3RpbmcgQ01QPTEgaW4g
U1IyIGlzIGlnbm9yZWQuCgpBcyBhIHJlc3VsdCwgc3BpX25vcl9zcl9pc19sb2NrZWQoKSByZXBv
cnRzIHRoZSBpbnZlcnRlZCBsb2NrIHN0YXRlLCBhbmQKc3BpX25vcl9zcl91bmxvY2soKSByZXR1
cm5zIDAgd2l0aG91dCB3cml0aW5nIFNSIHdoZW4gQ01QPTEgYW5kIEJQPTAKcHJvdGVjdCB0aGUg
d2hvbGUgZmxhc2guCgpJbiBhZGRpdGlvbiwgc3BpX25vcl9zcl9sb2NrKCkgYnlwYXNzZXMgaXRz
IG5vbi11bmxvY2tpbmcgZ3VhcmQgYW5kCmNsZWFycyBDTVA9MCB2aWEgMi1ieXRlIFdSU1IsIHNp
bGVudGx5IHVubG9ja2luZyBwcm90ZWN0ZWQgcmVnaW9ucy4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvM2Y5MGFkMDE0ZDdmNDI0ZThjNzg3
YmNiYWYzYWE4MjVAZ21haWwuY29tP3BhcnQ9NgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
