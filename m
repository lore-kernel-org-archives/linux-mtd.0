Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EE5606A338
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 22:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vge6ApRH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=kitO5Px+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pLvglmteK5SUu+XJO6tTpJIDV8bx8fYr6BQad/q3hSo=; b=Vge6ApRH8kz8Si/jmp3oFJD2ji
	sT8Xbz1zQDTabhl27Dz6ACXGcDGCR4QgmdM9tGKFlEqKO+8qTk0aiEnKPgvMw0SuygWm6xYMewKVZ
	O7bXqvkQvUrkGGijRFgUQnEjyHNMAf4q/jqv0lD1UtMdW4SdUqroYxbsg9cIXBS942pj0s26BScrA
	+YaXQRNIhVGhdQTthURMxHuWXaTImlAU0EeeUjRL6FBvp5GjYruGb078qGboV5PU13rxra36A0b4N
	WKAAJQEOZo9bBkpAviSDgY60R+bhbEFKtXV85BQHu1vzunOpxJ6RAN33WOvc4nAzwL1m611D6akAH
	09gBmItA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWbA-00000009aB9-3R05;
	Tue, 01 Dec 2026 22:45:20 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWb8-00000009aAP-1L5E
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 22:45:19 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso114157375e9.0
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 14:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796165116; x=1796769916; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
        b=kitO5Px+D+nyzfptANmubFOwQMuLDW8JCyI61lKxEUQRuo+/sGmgTyj272VC0C/XMV
         vzrleM8YTIms2zWgAL8kpi2Wo7Vh20HFey9tkjzVVl1JH7/qTKTpK50ZphvI/gc0vGK1
         iRh/K9IsbCbY/e1LcQNwDY7Fp7TlP6wH7H7LoLEe97/YJvW8eTJDT75NvJnDrVlAyz3z
         YulC/m5ewQ93avgFpt5f9J6NzqU8BLZp7VpM1MKjD6EK6/KPabGgRNb8THyh8wU40f4H
         wkq4qkSILeG0CQC9v9FWWCfPZjXwaQQoI/fxq2ZoUQWDX1A2nQGPRkwZbUeENpCp1kR5
         zgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165116; x=1796769916;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZvP5btlcHZCTMkidjnltUANqRWVA9IZT+VfFpzajBs=;
        b=WhzEMUv+I/7MBpUif8RcDy+xarPAL8OpkKiyObG++yVaw7rI2V0V8WMj0Jd8h2VDcz
         W5fZtu1g/Y36gpr+vG2cfYJHycajbUzAXoeHSjUPzs0/8ypDJNNSECphBFz2I2re3anb
         qzDiuDlLUUHTtsgmAYIxys8+p8k0lHMiEnrFrxc37UXzEMxYUaecfYdZpHdqvQiaxaw8
         oNqoMy1TS0/MMc9KmEpeI+yRuJdcZfu/QbGezCYOCyxwcSrzb3ZpDPV7oc/VmUAC4TuS
         ovQcgMqCxFU6oZSSAQZddZNiK0i8rUrzm09YHOn5EiRJvlRbeMAwXXjzUFcisfFGNStT
         f80w==
X-Gm-Message-State: APuU4Z8JhqRczZkVxffrsB88zpZVpnZ9empzE2b7YVgtGd9yueY0mulx
	9GCG+rixSu+OL4wjt1SZWBsL/JG8TwSRmAN1MAnnVdDpVqpV/K79NOZVjRrNR5bmGC0=
X-Gm-Gg: AZFdTZdlTDaXmUnPizJoQrrdHGaI1mSZjIehdxG37fkrAnsUmxc9PzYZM591+/IfmDw
	bpXH6iH/8buWOIX+Ies6i7KzV1iOa2DfsMYRxk5ltM7EMAiamOtMofqHDaHhz6L33SLKnUw8WgJ
	T1bhtm7vNXJ4lS38nwHXeCX5Yiv4+SGWo07CPBJZ9OYiCGDdGxQD2ilccZEbFp7A54l0IpETr32
	Uizme3fyVihEVI0eujxCRc9w7ov6YFxLeMRocKPTdGaeYZrDz2uhvZ+zBu0HZJPdKymHRILmdSn
	2QHijS4kPpZMErKAmcjVIrTE1lJ4KYwd/14u0fjUohPIRa7Jxayf4LH/ImxkZvZbXYXxLiAUL3B
	bz5SIxVo/RAdxBtPtCQirkTriFx0Kbklzlvnq35OzrSkuPgxR0EpeTILgkDfKGPgUJGVVms8+y/
	0r0zNI53ub63G9PSlIm0cSQDS+HOSMjk7IRwTaEXe0clljw11IqYdQdfDThr1XHniv5IdJZLwrf
	/7FfiwxnQhs6EI3QEZ8hAuQYrN4TkLyMt1VXZjpXx3DitKpXZJzaWNv2JXfjO+glHojzpoESuk3
	IFZ0P3XTza5LPzvz/9okTKqduY2+Dgzzze13n1b0mYFW1zqAUNCzU4SZeAsvsolxpeD73w==
X-Received: by 2002:a05:600c:64c8:b0:4bb:6848:d433 with SMTP id 5b1f17b1804b1-4bb8881d141mr725564475e9.26.1796165113221;
        Tue, 01 Dec 2026 14:45:13 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm1014413825e9.5.2026.12.01.14.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:45:13 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>,
 syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
 Tristan Madani <tristmd@gmail.com>
Subject: Re: [PATCH 2/3] jffs2: clean up xattr refs in jffs2_del_ino_cache instead of
 BUG_ON
Date: Tue, 01 Dec 2026 23:45:00 +0100
Message-ID: <5hmscKuSR3ughce1aoesBg@sigma-star.at>
In-Reply-To: <20260501110246.50647-2-tristmd@gmail.com>
References: <20260501110246.50647-1-tristmd@gmail.com>
 <20260501110246.50647-2-tristmd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_144518_374086_13BA5A58 
X-CRM114-Status: GOOD (  19.62  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJlaXRhZywgMS4gTWFpIDIwMjYgMTM6MDIgVHJpc3RhbiBNYWRhbmkgd3JvdGU6Cj4gRnJv
bTogVHJpc3RhbiBNYWRhbmkgPHRyaXN0YW5AdGFsZW5jZXNlY3VyaXR5LmNvbT4KPiAKPiBqZmZz
Ml9kZWxfaW5vX2NhY2hlKCkgdHJpZ2dlcnMgQlVHX09OKG9sZC0+eHJlZikgd2hlbiBhbiBpbm9k
ZSBjYWNoZQo+IGVudHJ5IHN0aWxsIGhhcyB4YXR0ciByZWZlcmVuY2VzLiAgVGhpcyBjYW4gaGFw
cGVuIGR1cmluZyB1bm1vdW50Ogo+IGdlbmVyaWNfc2h1dGRvd25fc3VwZXIoKSBjYWxscyBldmlj
dF9pbm9kZXMoKSBiZWZvcmUgcHV0X3N1cGVyKCksIGJ1dAo+IGpmZnMyX2V2aWN0X2lub2RlIC0+
IGpmZnMyX2RvX2NsZWFyX2lub2RlIC0+IGpmZnMyX3hhdHRyX2RlbGV0ZV9pbm9kZQo+IG9ubHkg
Y2xlYXJzIHhyZWZzIHdoZW4gcGlub19ubGluayA9PSAwLiAgRm9yIGlub2RlcyB3aXRoIG5saW5r
ID4gMAo+IGF0IHVubW91bnQgdGltZSwgeHJlZnMgc3Vydml2ZSBwYXN0IGV2aWN0aW9uLCBhbmQg
dGhlIHN1YnNlcXVlbnQKPiBqZmZzMl9kZWxfaW5vX2NhY2hlKCkgaGl0cyB0aGUgQlVHX09OLgo+
IAo+IFJlcGxhY2UgdGhlIEJVR19PTiB3aXRoIGEgY2FsbCB0byBqZmZzMl94YXR0cl9mcmVlX2lu
b2RlKCksIHdoaWNoCj4gd2Fsa3MgdGhlIHhyZWYgbGlzdCBhbmQgZnJlZXMgZWFjaCBlbnRyeSB3
aXRob3V0IHdyaXRpbmcgZGVsZXRlIG1hcmtlcnMKPiB0byBmbGFzaC4gIFRoaXMgaXMgYXBwcm9w
cmlhdGUgZHVyaW5nIHVubW91bnQgc2luY2UgdGhlIGZsYXNoIHN0YXRlCj4gd2lsbCBiZSByZWNv
bnN0cnVjdGVkIGJ5IHRoZSBuZXh0IG1vdW50IHNjYW4gYW55d2F5Lgo+IAo+IGpmZnMyX3hhdHRy
X2ZyZWVfaW5vZGUoKSBhbHJlYWR5IGV4aXN0cyBmb3IgdGhpcyBwdXJwb3NlIGFuZCBpcyB1c2Vk
Cj4gYnkgamZmczJfY2xlYXJfeGF0dHJfc3Vic3lzdGVtKCkgaW4gdGhlIHB1dF9zdXBlciBwYXRo
LCBidXQgdGhhdAo+IHJ1bnMgdG9vIGxhdGUgLS0gYWZ0ZXIgamZmczJfZGVsX2lub19jYWNoZSBo
YXMgYWxyZWFkeSBiZWVuIGNhbGxlZAo+IGZyb20gZXZpY3RfaW5vZGUuCj4gCj4gUmVwb3J0ZWQt
Ynk6IHN5emJvdCs0NDY2NDcwNGMxNDk0YWQ1ZjdhMEBzeXprYWxsZXIuYXBwc3BvdG1haWwuY29t
Cj4gQ2xvc2VzOiBodHRwczovL3N5emthbGxlci5hcHBzcG90LmNvbS9idWc/ZXh0aWQ9NDQ2NjQ3
MDRjMTQ5NGFkNWY3YTAKPiBGaXhlczogYWE5OGQ3Y2Y1OWI1ICgiW0pGRlMyXVtYQVRUUl0gWEFU
VFIgc3VwcG9ydCBvbiBKRkZTMiAodmVyc2lvbiA1KSIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5l
bC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBUcmlzdGFuIE1hZGFuaSA8dHJpc3RhbkB0YWxlbmNlc2Vj
dXJpdHkuY29tPgo+IC0tLQo+ICBmcy9qZmZzMi9ub2RlbGlzdC5jIHwgMyArKy0KPiAgMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQg
YS9mcy9qZmZzMi9ub2RlbGlzdC5jIGIvZnMvamZmczIvbm9kZWxpc3QuYwo+IGluZGV4IGI4NmM3
OGQxNzhjNjAuLjlhZjI2OWI3OGIyNDEgMTAwNjQ0Cj4gLS0tIGEvZnMvamZmczIvbm9kZWxpc3Qu
Ywo+ICsrKyBiL2ZzL2pmZnMyL25vZGVsaXN0LmMKPiBAQCAtNDU5LDcgKzQ1OSw4IEBAIHZvaWQg
amZmczJfZGVsX2lub19jYWNoZShzdHJ1Y3QgamZmczJfc2JfaW5mbyAqYywgc3RydWN0IGpmZnMy
X2lub2RlX2NhY2hlICpvbGQpCj4gIAlzdHJ1Y3QgamZmczJfaW5vZGVfY2FjaGUgKipwcmV2Owo+
ICAKPiAgI2lmZGVmIENPTkZJR19KRkZTMl9GU19YQVRUUgo+IC0JQlVHX09OKG9sZC0+eHJlZik7
Cj4gKwlpZiAob2xkLT54cmVmKQo+ICsJCWpmZnMyX3hhdHRyX2ZyZWVfaW5vZGUoYywgb2xkKTsK
CmpmZnMyX2RlbF9pbm9fY2FjaGUoKSBjYW4gZ2V0IGNhbGxlZCB1bmRlciBhIHNwaW5sb2NrLCBi
dXQgamZmczJfeGF0dHJfZnJlZV9pbm9kZSgpIGRvd24ncyBhIHNlbWFwaG9yZS4KClRoYW5rcywK
Ly9yaWNoYXJkCgotLSAK4oCL4oCL4oCL4oCL4oCLc2lnbWEgc3RhciBnbWJoIHwgRWR1YXJkLUJv
ZGVtLUdhc3NlIDYsIDYwMjAgSW5uc2JydWNrLCBBVVQgVUlEL1ZBVCBOcjoKQVRVIDY2OTY0MTE4
IHwgRk46IDM3NDI4N3kKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
