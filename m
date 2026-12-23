Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D54606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 08:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3LFX60MA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4k6hslr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gfFOodRfBuILVlL9uX26kG8Oxedb0nd7xZ8lnl7l3XQ=; b=3LFX60MA61tde5MQ5e6jxEXTxr
	Yr7kQwDnCtqKo7oDLQkP785/hUFlp1YCo5TjotQhFDkm0vecWnIOqsV3ZJDHhLkWUPfzyb7HKiVli
	9QsQ9cRCxugfMGjrB4zKJF5+0B7MR2FZf1b7QWlyFDAJSqQE6PSqBvM0zZsYqrXFtJECnLwGC+1fX
	1Mdj525Vxaf5ksmf38Iy7tX6g0cH068nW/noUWTSbIfFSESSmxA0V0xEDPDfreAmB9fIvemNs0wEy
	jAs9xa8Sc51Nc4cd9XwkeA56qIlhPYg9QzQp8Fk5rb0WTMmhsnsiJ+1ZhcAiolg+x6xQbbE2/fmTN
	zVttLWwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHXp-0000000CmkV-1oL7;
	Wed, 23 Dec 2026 08:17:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHXo-0000000CmkO-1B4K
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 08:17:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D243601EE;
	Wed, 23 Dec 2026 08:17:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5591F000D9;
	Wed, 23 Dec 2026 08:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013875;
	bh=cZy7NnDPbO0sOa8/jq9n8FaKz/omj1cXvO7n/iAFOkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B4k6hslrlTtNCLgFLprCxtmg5zUBBWTIYBrPnWAmovvn2QOIfN9USYY/122DjrqRz
	 jC9Mvic19n8uMlgckJg6YuOWX0qB0FP245jGpXyAx6J38Sj3KNsPZ/aZyNmDg45GiZ
	 GHmTrYnn4TjVp2ZLqofifpUMnAWT1T/oiBAvquCDC4/1XuY3KqdJH9aERE5r8q4r7s
	 S+AxMcU6/efw5XHfwGh7h72bVyUUCG+xpPMbBU1l1ObPGZulYvgQCAN5MbsBwCSLfm
	 upGS1lAe/L+fgU3Z219HxG8DLzT446rFMRHOqHn/pEJ/g6jUK3ZdGwRJ+2ljtmusKw
	 b5x6gRSwGhZ+g==
Message-ID: <sashiko-outbox-285788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: ubi: fix improper error handle in ubi_wl_put_peb
To: "Ryder Wang" <rydercoding@hotmail.com>, "Richard Weinberger" <richard@nod.at>, "Zhihao
 Cheng" <chengzhihao1@huawei.com>
Cc: linux-mtd <linux-mtd@lists.infradead.org>
In-Reply-To: <SY4P282MB1611224C24081AFC9CFE7BB0BF27A@SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM>
References: <SY4P282MB1611224C24081AFC9CFE7BB0BF27A@SY4P282MB1611.AUSP282.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:17:54 +0000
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IHViaTogbWlzc2lu
ZyB2YWxpZCBTaWduZWQtb2ZmLWJ5IHRyYWlsZXIgZHVlIHRvCiAgaW5kZW50YXRpb24KLSBbTG93
XSBtdGQ6IHViaTogbWlzc2luZyBGaXhlcyB0cmFpbGVyIGZvciB1Ymlfd2xfcHV0X3BlYigpIGJ1
ZyBmaXgKLSBbTG93XSBtdGQ6IHViaTogcmVkdW5kYW50IHNjaGVkdWxlX2VyYXNlKCkgcmV0cnkg
aW4gdWJpX3dsX3B1dF9wZWIoKQotLQoKY29tbWl0IDVjNTdhYThjMjhhYTNhYTFiNTAzMGJlMjlj
ZjhjNDY2Njk3Mjc5MDEKQXV0aG9yOiBSeWRlciBXYW5nIDxyeWRlcmNvZGluZ0Bob3RtYWlsLmNv
bT4KCj4gbXRkOiB1Ymk6IGZpeCBpbXByb3BlciBlcnJvciBoYW5kbGUgaW4gdWJpX3dsX3B1dF9w
ZWIKPgo+ICAgICBJbiB0aGUgZnVuY3Rpb24gdWJpX3dsX3B1dF9wZWIoKSwgaWYgc2NoZWR1bGVf
ZXJhc2UoKSByZXR1cm5zIGVycm9yLAo+ICAgICB0aGlzIG5vZGUgd2lsbCBiZSBpbnNlcnRlZCBp
bnRvIHViaS0+dXNlZCB0cmVlLgo+Cj4gICAgIFRoaXMgZXJyb3IgaGFuZGxlIGlzIG5vdCBwcm9w
ZXIuIFRoZSBvcmlnaW5hbCBzb3VyY2VzIG9mIHRoaXMgbm9kZSBjYW4KPiAgICAgYmUgZGlmZmVy
ZW50LCBzbyBpdCdzIGluY29ycmVjdCB0byBtb3ZlIGl0IHRvIHViaS0+dXNlZCB0cmVlCj4gICAg
IGFyYml0cmFyaWx5LiBBZGRpdGlvbmFsbHksIHRoZSBvbmx5IHBvc3NpYmxlIGVycm9yIG9mIHNj
aGVkdWxlX2VyYXNlKCkgaXMKPiAgICAgZXhoYXVzdGVkIG1lbW9yeSwgdGhlIGVycm9yIGNhbiBt
b3N0bHkgYmUgdGVtcG9yYXJ5LCBzbyB0aGUgcmV0cnlpbmcKPiAgICAgb2YgZXJhc2luZyBvcGVy
YXRpb24gaXMgbmVjZXNzYXJ5Lgo+Cj4gICAgIFRoYXQncyB0byBzYXksIHdlIGNhbiBpbXByb3Zl
IHRoaXMgZXJyb3IgaGFuZGxlLCBqdXN0IGxpa2UKPiAgICAgX19lcmFzZV93b3JrZXIoKSB3aGlj
aCBoYXMgYSBwZXJmZWN0IGVycm9yIGhhbmRsZSBmb3IgdGhlIHNhbWUgY2FzZS4KPgo+ICAgICBT
aWduZWQtb2ZmLWJ5OiByeWRlcmNvZGluZyA8cnlkZXJjb2RpbmdAaG90bWFpbC5jb20+CgpbU2V2
ZXJpdHk6IEhpZ2hdClRoZSBlbnRpcmUgY29tbWl0IG1lc3NhZ2UgYm9keSBpcyBpbmRlbnRlZCBi
eSBmb3VyIHNwYWNlcywgaW5jbHVkaW5nIHRoZQpTaWduZWQtb2ZmLWJ5IGxpbmUsIHNvIGdpdCB0
cmFpbGVyIHBhcnNlcnMgZG8gbm90IHJlY29nbml6ZSBpdC4gIEl0IGFsc28KdXNlcyAicnlkZXJj
b2RpbmciIGluc3RlYWQgb2YgbWF0Y2hpbmcgdGhlIEF1dGhvciBoZWFkZXIuICBTaG91bGQgdGhl
CmxlYWRpbmcgaW5kZW50YXRpb24gYmUgcmVtb3ZlZCBhbmQgdGhlIHRyYWlsZXIgdXBkYXRlZCB0
bzoKCiAgU2lnbmVkLW9mZi1ieTogUnlkZXIgV2FuZyA8cnlkZXJjb2RpbmdAaG90bWFpbC5jb20+
CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBsb29rcyBsaWtlIGEgYnVnIGZpeCBmb3IgdGhlIHNjaGVk
dWxlX2VyYXNlKCkgZXJyb3IgcGF0aCBpbgp1Ymlfd2xfcHV0X3BlYigpLiAgU2hvdWxkIHRoaXMg
aW5jbHVkZToKCiAgRml4ZXM6IDgwMWMxMzVjZTczZCAoIlVCSTogVW5zb3J0ZWQgQmxvY2sgSW1h
Z2VzIikKCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3ViaS93bC5jIGIvZHJpdmVycy9tdGQv
dWJpL3dsLmMKPiBpbmRleCA1YTBkYjkyOGE5MGVhLi41MjZhMWJmNTg1NTExIDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvbXRkL3ViaS93bC5jCj4gKysrIGIvZHJpdmVycy9tdGQvdWJpL3dsLmMKPiBA
QCAtMTMzMCwxMCArMTMzMCwyOSBAQCBpbnQgdWJpX3dsX3B1dF9wZWIoc3RydWN0IHViaV9kZXZp
Y2UgKnViaSwgaW50IHZvbF9pZCwgaW50IGxudW0sCj4gIAlzcGluX3VubG9jaygmdWJpLT53bF9s
b2NrKTsKPiAgCj4gIAllcnIgPSBzY2hlZHVsZV9lcmFzZSh1YmksIGUsIHZvbF9pZCwgbG51bSwg
dG9ydHVyZSwgZmFsc2UpOwo+IC0JaWYgKGVycikgewo+IC0JCXNwaW5fbG9jaygmdWJpLT53bF9s
b2NrKTsKPiAtCQl3bF90cmVlX2FkZChlLCAmdWJpLT51c2VkKTsKPiAtCQlzcGluX3VubG9jaygm
dWJpLT53bF9sb2NrKTsKPiArCWlmIChlcnIgIT0gMCkgewo+ICsJCS8qCj4gKwkJICogTWVtb3J5
IGFsbG9jYXRpb24gZmFpbGVkLiBUaGUgZW50cnkgaXMgbm90IGluIGFueSB0cmVlCj4gKwkJICog
cmlnaHQgbm93IGFuZCB0aGUgY2FsbGVyIGhhcyBhbHJlYWR5IHVubWFwcGVkIHRoZSBMRUIsCj4g
KwkJICogc28gdGhpcyBQRUIgbXVzdCBiZSBlcmFzZWQgZXZlbnR1YWxseS4gUmV0cnkgb25jZSBi
ZWZvcmUKPiArCQkgKiBnaXZpbmcgdXAuIElmIHRoZSByZXRyeSBmYWlscyBhcyB3ZWxsLCBkZXN0
cm95IHRoZSBXTAo+ICsJCSAqIGVudHJ5IGFuZCBzd2l0Y2ggdG8gUi9PIG1vZGUsIGxpa2UgJ19f
ZXJhc2Vfd29ya2VyKCknCj4gKwkJICogZG9lcywgaW5zdGVhZCBvZiBzaWxlbnRseSByZS1hdHRh
Y2hpbmcgdGhlIGVudHJ5IHRvIHRoZQo+ICsJCSAqIEB1YmktPnVzZWQgdHJlZSB3aGljaCB3b3Vs
ZCBsb3NlIGl0cyBvcmlnaW5hbCBzdGF0ZQo+ICsJCSAqIChlLmcuIGVycm9uZW91cyBvciBzY3J1
YmJpbmcgc3RhdHVzLCB0b3J0dXJlIGZsYWcpLgo+ICsJCSAqLwo+ICsJCWRiZ193bCgic2NoZWR1
bGluZyBlcmFzdXJlIG9mIFBFQiAlZCBmYWlsZWQsIHJldHJ5aW5nIiwgcG51bSk7Cj4gKwkJZXJy
ID0gc2NoZWR1bGVfZXJhc2UodWJpLCBlLCB2b2xfaWQsIGxudW0sIHRvcnR1cmUsIGZhbHNlKTsK
PiArCQlpZiAoZXJyKSB7CgpbU2V2ZXJpdHk6IExvd10KSXMgdGhlIGltbWVkaWF0ZSByZXRyeSBv
ZiBzY2hlZHVsZV9lcmFzZSgpIHVzZWZ1bCBoZXJlPwoKVGhlIG9ubHkgZmFpbHVyZSBpbiBzY2hl
ZHVsZV9lcmFzZSgpIGlzIGttYWxsb2Nfb2JqKHN0cnVjdCB1Ymlfd29yaywKR0ZQX05PRlMpLiAg
Rm9yIHNtYWxsIEdGUF9OT0ZTIGFsbG9jYXRpb25zIHRoZSBhbGxvY2F0b3IgYWxyZWFkeQpyZWNs
YWltcyBhbmQgcmV0cmllcyBpbnRlcm5hbGx5LCBzbyBhbiBpbW1lZGlhdGUgYmFjay10by1iYWNr
IHJldHJ5CndpbGwgbm90IHJlY292ZXIgZnJvbSBhIHRyYW5zaWVudCBtZW1vcnkgc2hvcnRhZ2Uu
CgpUaGUgY29tbWl0IG1lc3NhZ2UgYW5kIGNvbW1lbnQgYWxzbyBzYXkgdGhpcyBtYXRjaGVzIF9f
ZXJhc2Vfd29ya2VyKCksCndoaWNoIGluc3RlYWQgZGVzdHJveXMgdGhlIGVudHJ5IGFuZCBzd2l0
Y2hlcyB0byByZWFkLW9ubHkgbW9kZSBvbiB0aGUKZmlyc3Qgc2NoZWR1bGVfZXJhc2UoKSBmYWls
dXJlLiAgRHJvcHBpbmcgdGhlIHJldHJ5IHdvdWxkIHNpbXBsaWZ5IHRoaXMKcGF0aCBhbmQgbWF0
Y2ggX19lcmFzZV93b3JrZXIoKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvU1k0UDI4Mk1CMTYxMTIyNEMyNDA4MUFGQzlDRkU3QkIwQkYy
N0FAU1k0UDI4Mk1CMTYxMS5BVVNQMjgyLlBST0QuT1VUTE9PSy5DT00/cGFydD0xCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVRE
IGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtbXRkLwo=
