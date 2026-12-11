Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EE0606A682
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 08:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X9NwBtvb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2EDGmNL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=khn2jdb2lQN+aZrRg+/griJRqBdsLJ4C9e4LdLx+k8Y=; b=X9NwBtvbQrPGVYCwoDVPsqit+M
	DDuecC4cp0rfiga5ZYX3jArbCjDUx5ddKBATO0H1sH/VKNGbyCsogtEaHq4v1ClP+TVNCbEqH/nni
	NU+TSrVeEylpHbCs9THFvA5/XMFjdEA9wYJacytXkW95ViA4JLLju0FJmYGr2ah5AdxrpgnNPONQY
	PrwpKfE/3uDw4frbttOCGC5k7SYSsHYqMI9VXkdzO7X6mXkjw+q01UFaWJQ/48kLMR/1TS4ElqwXi
	Y0gly/QeQA93PUOuja0fpbg+9WTcsor7dHg6mg9o9tuVbo7OW/zNY0BUAkZXbY7RmNa8XOtkV1W/M
	rjZKCAcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwLY-000000006tQ-3Mcd;
	Fri, 11 Dec 2026 08:51:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwLW-000000006tB-3kKK
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 08:51:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EF8740E50;
	Fri, 11 Dec 2026 08:51:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222E41F0092B;
	Fri, 11 Dec 2026 08:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979078;
	bh=QEekaAAlgjdyVSeJr20jARESVS138YQ7lw78qPw2uf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C2EDGmNLOx8ymd9wqtACa024fw85H9y+LDbguf7a3Z2uJsaHwOY8/G9mfaYk14zeD
	 9NPrwJKt7WtbTzXYmlZNJxdS/Om8Aw7NdzxH04KVo08i/Acjm8yloagBwatGnKXsph
	 WivEBDB48Pc0+pesUudCPRO91Hk9UCxOdpKCOdXo5ogXPKPbC26QRFxCZ8oD8iPSJX
	 G9L18/PyBZvuRbdumps3TDx1d5SWQVZmmvdR4UhyAIbeox/VwVQ4f6iGaY/pSdQN0v
	 I0XgECbTFnhMvQX+Dnr3giF6l/kA4Ghey8FNS3u4nsCV95jydMjYDg3G4+7ay0Zy9y
	 hQfZAJB/nxlDA==
Message-ID: <sashiko-outbox-262919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: omap_elm: initialize completion before
 requesting IRQ
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, linux-mtd@lists.infradead.org
Cc: "Vignesh Raghavendra" <vigneshr@ti.com>
In-Reply-To: <20261211084043.434604-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211084043.434604-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:51:17 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogb21hcF9lbG06IHN0
YWxlIGVsbV9jb21wbGV0aW9uIGZyb20gcHJvYmUgSVJRIHNraXBzIGRlY29kZQogIHdhaXQKLS0K
CmNvbW1pdCBkZWY1OGRmZWUxOGMwZDljMDQ4YTRlMTYyNTEwMzBkYWZmNjgwMDYwCkF1dGhvcjog
WXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuPgoKbXRkOiByYXduYW5kOiBvbWFw
X2VsbTogaW5pdGlhbGl6ZSBjb21wbGV0aW9uIGJlZm9yZSByZXF1ZXN0aW5nIElSUQoKVGhpcyBj
b21taXQgbW92ZXMgaW5pdF9jb21wbGV0aW9uKCZpbmZvLT5lbG1fY29tcGxldGlvbikgYWhlYWQg
b2YKZGV2bV9yZXF1ZXN0X2lycSgpIGluIGVsbV9wcm9iZSgpIHNvIGEgbGF0Y2hlZCBpbnRlcnJ1
cHQgY2Fubm90IGludm9rZQpjb21wbGV0ZSgpIG9uIGFuIHVuaW5pdGlhbGl6ZWQgY29tcGxldGlv
bi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L29tYXBfZWxtLmMgYi9kcml2
ZXJzL210ZC9uYW5kL3Jhdy9vbWFwX2VsbS5jCj4gaW5kZXggNjczNmRhYzI2YjJkMi4uYjE5MjVj
MmMxMTI0MiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9vbWFwX2VsbS5jCj4g
KysrIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvb21hcF9lbG0uYwo+IEBAIC0zOTksNiArMzk5LDcg
QEAgc3RhdGljIGludCBlbG1fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAg
CWlmIChJU19FUlIoaW5mby0+ZWxtX2Jhc2UpKQo+ICAJCXJldHVybiBQVFJfRVJSKGluZm8tPmVs
bV9iYXNlKTsKPiAgCj4gKwlpbml0X2NvbXBsZXRpb24oJmluZm8tPmVsbV9jb21wbGV0aW9uKTsK
PiAgCXJldCA9IGRldm1fcmVxdWVzdF9pcnEoJnBkZXYtPmRldiwgaXJxLCBlbG1faXNyLCAwLAo+
ICAJCQkgICAgICAgcGRldi0+bmFtZSwgaW5mbyk7Cj4gIAlpZiAocmV0KSB7Cj4gQEAgLTQxNSw3
ICs0MTYsNiBAQCBzdGF0aWMgaW50IGVsbV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpw
ZGV2KQo+ICAJCXJldHVybiByZXQ7Cj4gIAl9Cj4gIAo+IC0JaW5pdF9jb21wbGV0aW9uKCZpbmZv
LT5lbG1fY29tcGxldGlvbik7Cj4gIAlJTklUX0xJU1RfSEVBRCgmaW5mby0+bGlzdCk7Cj4gIAls
aXN0X2FkZCgmaW5mby0+bGlzdCwgJmVsbV9kZXZpY2VzKTsKPiAgCXBsYXRmb3JtX3NldF9kcnZk
YXRhKHBkZXYsIGluZm8pOwoKW1NldmVyaXR5OiBIaWdoXQpDYW4gYSBsYXRjaGVkIHByb2JlLXRp
bWUgaW50ZXJydXB0IGxlYXZlIGluZm8tPmVsbV9jb21wbGV0aW9uIGFscmVhZHkKY29tcGxldGVk
IHdoZW4gZWxtX3Byb2JlKCkgcmV0dXJucz8KCklmIGEgYm9vdGxvYWRlciBsZWF2ZXMgSU5UUl9T
VEFUVVNfUEFHRV9WQUxJRCBsYXRjaGVkLCBlbG1faXNyKCkgY2FsbHMKY29tcGxldGUoJmluZm8t
PmVsbV9jb21wbGV0aW9uKSBkdXJpbmcgcHJvYmUsIHNldHRpbmcgZG9uZSB0byAxLgplbG1fZGVj
b2RlX2JjaF9lcnJvcl9wYWdlKCkgbmV2ZXIgY2FsbHMgcmVpbml0X2NvbXBsZXRpb24oKSwgc28g
dGhlIGZpcnN0CndhaXRfZm9yX2NvbXBsZXRpb24oKSByZXR1cm5zIGltbWVkaWF0ZWx5IGJlZm9y
ZSBkZWNvZGluZyBmaW5pc2hlcy4KCmVsbV9lcnJvcl9jb3JyZWN0aW9uKCkgdGhlbiByZWFkcyB1
bmZpbmlzaGVkIEVMTSByZWdpc3RlcnMsIGNhdXNpbmcgZmFsc2UKdW5jb3JyZWN0YWJsZSBlcnJv
cnMgb3IgbWlzLWNvcnJlY3RlZCBkYXRhIGluIG9tYXBfZWxtX2NvcnJlY3RfZGF0YSgpLgpJZiB0
aGUgcmVhbCBpbnRlcnJ1cHQgYXJyaXZlcyBiZWZvcmUgRUxNX0lSUUVOQUJMRSBpcyBjbGVhcmVk
LCBkb25lIGlzCmluY3JlbWVudGVkIGFnYWluIGFuZCBsYXRlciBkZWNvZGVzIHJlbWFpbiBvZmYg
Ynkgb25lLgoKRW5hYmxpbmcgcnVudGltZSBQTSwgbWFza2luZyBFTE1fSVJRRU5BQkxFLCBhbmQg
Y2xlYXJpbmcgRUxNX0lSUVNUQVRVUwpiZWZvcmUgZGV2bV9yZXF1ZXN0X2lycSgpLCBwbHVzIGNh
bGxpbmcgcmVpbml0X2NvbXBsZXRpb24oKSBpbgplbG1fZGVjb2RlX2JjaF9lcnJvcl9wYWdlKCkg
YmVmb3JlIHN0YXJ0aW5nIHByb2Nlc3NpbmcsIHdvdWxkIHByZXZlbnQKdGhpcy4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTEw
ODQwNDMuNDM0NjA0LTEteXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuP3BhcnQ9MQoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
