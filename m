Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90239606A330
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 09:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ON7GMzEC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0rC465b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cZIAX+sOQ6PyER9ArUzOlZ2o5bN5YGg4MSIi2pe8xR4=; b=ON7GMzECzcQi5rc2b54cqxjBgs
	xw0YKNzNlwLxMtUbYqRxR8VmRbxaKpYfNgzWk048AHa6QiQehrzl1iGaGSJ4V/RIRRZ9n1LBtt+Mt
	wBKO4H097bysfPK0379eENlCH2pBYzpHyNTbE5fx91lPvnmmI9zkH/KplWccqXrAqIFRjzuLDUxkA
	ajARnxoSwVWBjgyK9ltmzz4jhxvOZsJ5bYnj7qG7In5nQyFlFIQya/BZ0vmRvQhEd7fWy/0quXrJt
	U1b4st9Loy+6JOlmqUpjKp25cY8SlrwywRX9Lv9CmApefFb5G9oyxm+zcSrULoK8cTeuzN1GY4CTu
	8f0B/tPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbai2-0000000EQ2v-3jyD;
	Thu, 10 Dec 2026 09:45:06 +0000
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbahv-0000000EQ0k-0Zoc
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 09:45:05 +0000
Received: by mail-vk1-xa2b.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so286757e0c.3
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 01:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895898; cv=none;
        d=google.com; s=arc-20260327;
        b=TdkQDXTNJKToULktfvve0ryE4hpyBAS6/sMP9f2qRbCgbN+qDFBQ93TVt42R3u0xJJ
         9C5Ku67aeN5vVP5KDufCFkIE7sbwZdTMH1wG7pgza0B8Q46vs8lYiefRaEN7WtQaOA1U
         W8JH5yD4GX//2yohuRvhVxwB3pOwHjsvd1rdWka3ljd5QTSH9BR/5CEh1tJG/Ek12HQk
         f732TseMrsH1Dq4epZBxG/5+6rVmtHlwlgBfQxLTWXxRjpePDsaU+R4CPIXXfUa53khd
         v0Dk2XE13DrC4RqyDvAMwjTgfw66ZMKwD+ekqq2WoTS0gHYAV6uRCEbuSPN4WbxbqwP1
         Ro8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        fh=0taD/pcPJCLU2haCbJvokIt0DVWX8ITvf9U8ZvLnYhQ=;
        b=B6+nSigVsfH/4qxOFA3QH+70ogBP+DJs1KlMnUZI5mK1n8mNA3c3l4zEaO2aQ2Gi/f
         mEgzNyXtFj92atUcEHRt066w3YKhaFpq6YckRTKZt9wlTG56ibdYdQzW+k8ObG8mIW4T
         xstpG4quWDXVmBVs+tyFhABxmIvUFYONZqQ6tdJzKqRpnnpWF0ZXowbx+FqOJqdR+gyz
         TFew5HdKR0mi2NgzahuIEbzmUGz0IyAAScbRlDVcE7NBGivulddkCxdpIYy2Is8dV/5x
         ext9gtDz6I3uKR/w9Jz0Fhe7RMXmhZOKDHbfKKZPMjsKt9m0cPCEigte5zE4yz1dYNK7
         ozRA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895898; x=1797500698; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        b=q0rC465bMgaeJV7uQQV+G+sAtA+xppe+9gpT+ohGaQJq+4O7n0X7bpuU59n5/rf4II
         ptbYs9GOP4G7Ebe3MZem2LnmZDr8Cx38J0u6Uy8e0fWaLJh3HeD58Zt2VfMlVJ+0EWFh
         xpb+3IBetRyAPsJhjVg8JQcS/s5z0ZRdsqQb8EEM/OxrT3ZPvZreoa1JWnQ/DWEhV84o
         wlYm6Tx097VXKeLvAM2bXjVSNe15mLPP0IQsSxqTKb+GjROL3K6tNMXbA4at00eT25S/
         obsLkkDIP4q/BhL9LKm6XR/bXrcdIBa07CAjcbHwpPtTMkV04d1I8XqyrCsrFf8MstTg
         +XXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895898; x=1797500698;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OG10miulgTv2OIJo0rINR2aCxzUEsyyEKzFJfGXH4aw=;
        b=Ce9j7vh4TMoTz/W/C4bT5pzVb1fhCxev63z2seqc3eVWg1mTNqGcchNtoV2TRswl1k
         jaZ3h27Z5NPWGF1HYJIDM/+xLy9MPyk2eZY0Zvzo3W5u3wncYgQfsW20kt9T2OAJjBd9
         viVy+px4FgS2yNDsLoIyxtUVfzcjhaD63Ru5MnM5vtmJ5YCN+baZDcx3ibr0vWypAeki
         3Ls/xpAC9jEV5IV3KGRjWEkG3OMCKlh7HU0QvP1nonkjsG/HsKjcw1ArLxJImzlCZCbn
         K5NLH1nyXg5yNx0qmiJoEUCfQXUQHTeBt9BbaPYaGjhV+oM1EXYVIzOCBpzdHZm+Xrpe
         yWQQ==
X-Forwarded-Encrypted: i=1; AL+hErGN2x9NTSR+C1XTLNnBZ3AzTwB76BEvby8BJbBthpoLonXhJw0OvRgm/DJeTMJ7R2LnDUspp/D1wfk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGNeJ0aKAijSbCunyzy6BMONb+Ll5ptSC1/bwoh3R7Z7T2lV2kn
	h72GCXEKqiu+pzXKyN96SsnQ1Rf1ZBr8ZHPiOWzduUcPMkN2cHC+UKLPBbPHPtsjJnwyVxlRh7y
	bEu5J7BrQ6HAg++ffSwR4HTxbR3OIBZY=
X-Gm-Gg: AZFdTZctdHMcpuDfDMd28j68/uBoyDdEprK3sidcVQ2+wUF0auKtOXn3lzkXa0ujcob
	yi/NWUf7fVXon2cGIZSqMeaRM4B19BfUEYDP72xBJiJySYuwO2Mi0E9/pd9RdXm5wsFfsKHNT0j
	fi+V4iGDhXCqRJnzcFn1/rnNwy8iu1RI28cyDgEUnoibH9nSId89FtjhqvDO/qaeQwwFZqdpWVH
	G3X/T8quT6/L0lXm8VGC02plKGhODM5oo+YBut3GEavSL560+Ihg9GCV0/q3F+LWZdypKNm9Eg4
	QEAZDJQOu4tImRKdUPcnnKCV3a3dGTrvRIZJ/dvjP9fqVlqrSydPwx3qH/jM41rCGwSn9JhRCtZ
	CmjLqQcJHecJM5sQZybCNRydABLBP8IAM2LcASKc3ylqLqq/rSbsZPqXtXoU4W4G3rM6/64f3Bs
	SE4gtN3Qjy79SDCGzgqb3Dajw/4WqzAsDM/ba0hZMzRRxhFh5TWrOpxkc40TT0v5pJnRS5spmWA
	TkClMvrXIGP63j3rIQmoCTdR7KZcJzpz5n6WpotK/ZAuBI15mBE
X-Received: by 2002:a05:6122:46aa:b0:5f0:46f8:57eb with SMTP id
 71dfb90a1353d-5f053018eacmr2951847e0c.0.1796895897797; Thu, 10 Dec 2026
 01:44:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com> <875wx24tc9.fsf@bootlin.com>
In-Reply-To: <875wx24tc9.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:44:47 -0700
X-Gm-Features: Aa3M54pGxRsCvTXtNkhrMJAzLQRNtI5YgELuEqD-kpyZ0V2BHUBvAkqTuYNi8pg
Message-ID: <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014459_204258_725D6530 
X-CRM114-Status: GOOD (  20.99  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCAzOjU04oCvQU0gTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJh
eW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBPbiAwNC8xMi8yMDI2IGF0IDIzOjUzOjMyIC0w
NywgSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgo+Cj4g
PiBBIHNwYXJlLW9ubHkgcmVhZCB0aGF0IGVuZHMgcGFydHdheSB0aHJvdWdoIGl0cyBsYXN0IHBh
Z2UgY2FuIGNvcHkgbW9yZQo+ID4gYnl0ZXMgdGhhbiByZXF1ZXN0ZWQuIFNlcGFyYXRlbHksIE9u
ZU5BTkQgdXNlcyBsb3cgYml0cyBvZiB0aGUgbWFpbgo+ID4gZGF0YSBhZGRyZXNzIHRvIHNlbGVj
dCBzcGFyZSBieXRlcywgc28gYSByZWFkIG9yIHdyaXRlIGNhbiBzdGFydCBhdCB0aGUKPiA+IHdy
b25nIHBvc2l0aW9uIHdpdGhpbiB0aGUgc3BhcmUgYXJlYS4KPiA+Cj4gPiBMaW1pdCB0aGUgbGFz
dCByZWFkIHRvIHRoZSBieXRlcyBzdGlsbCByZXF1ZXN0ZWQuIFRha2UgdGhlIHNwYXJlCj4gPiBv
ZmZzZXQgZnJvbSB0aGUgT09CIHJlcXVlc3QgYW5kIGhhdmUgdGhlIGJhZC1ibG9jayBtYXJrZXIg
d3JpdGVyIHBhc3MKPiA+IGl0cyBvZmZzZXQgdGhlcmUgYXMgd2VsbC4KPiA+Cj4gPiBTaWduZWQt
b2ZmLWJ5OiBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KPiA+Cj4g
PiAtLS0KPiA+IEphbWVzIEhpbGxpYXJkICgyKToKPiA+ICAgICAgIG10ZDogb25lbmFuZDogbGlt
aXQgdGhlIGxhc3Qgc3BhcmUtYXJlYSByZWFkIHRvIHRoZSByZW1haW5pbmcgYnl0ZXMKPiA+ICAg
ICAgIG10ZDogb25lbmFuZDogdGFrZSB0aGUgc3BhcmUtYXJlYSBjb2x1bW4gZnJvbSB0aGUgT09C
IHJlcXVlc3QKPiA+Cj4gPiAgZHJpdmVycy9tdGQvbmFuZC9vbmVuYW5kL29uZW5hbmRfYmFzZS5j
IHwgMTMwICsrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4gPiAgMSBmaWxlIGNoYW5n
ZWQsIDQwIGluc2VydGlvbnMoKyksIDkwIGRlbGV0aW9ucygtKQo+ID4gLS0tCj4gPiBiYXNlLWNv
bW1pdDogNGU1NDU3ZmNiYzE0ZDIxZTdjMDA0YzMxNTllNzhmYzYzODM4MDI5ZQo+ID4gYmFzZS10
cmVlOiBnaXQ6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvbXRkL2xp
bnV4LmdpdCBtdGQvbmV4dAo+ID4gY2hhbmdlLWlkOiAyMDI2MTIwNC1zdWJtaXQtb25lbmFuZC1v
b2ItZml4ZXMtdjEtMTBkYjM0N2NmNGJjCj4KPiBQcmVyZXF1aXNpdGVzIGFyZSBub3QgcmVsZXZh
bnQuIFRoZSBvbmVuYW5kIHBhdGNoIHNldCBzaG91bGQgYmUKPiBpbmRlcGVuZGVudC4gUGxlYXNl
IGJhc2UgYWxsIHlvdXIgc2VyaWVzIG9uIG5hbmQvbmV4dCBvciBtdGQvbmV4dCwgbm90Cj4gb24g
eW91ciBvdGhlciBzZXJpZXMuIE90aGVyd2lzZSB3aGVuIEkgYXBwbHkgdGhlbSBpdCBjcmVhdGVz
IGFuIGFic29sdXRlCj4gbWVzcyBhbmQgYSBsb3Qgb2YgY29uZmxpY3RzLiBPcmRlciBhbmQgcGFj
ZSB0aGUgc3VibWlzc2lvbnMgaWYgbmVlZGVkLgoKSSBiYXNlZCB0aGVzZSB0d28gT25lTkFORCBw
YXRjaGVzIGRpcmVjdGx5IG9uIDRlNTQ1N2ZjYmMxNCwgd2hpY2ggd2FzCnRoZSB0aXAgb2YgbXRk
L25leHQgd2hlbiBJIHBvc3RlZCB0aGVtLiBOZWl0aGVyIHBhdGNoIGRlcGVuZHMgb24gdGhlCm10
ZGNoYXIgc2VyaWVzIG9yIGFueSBvdGhlciBzZXJpZXMuCgpJIHJlY2hlY2tlZCBib3RoIHBhdGNo
ZXMgZnJvbSBsb3JlLiBUaGV5IGFwcGx5IGNsZWFubHksIGluIG9yZGVyLCB0bwpuYW5kL25leHQg
YXQgOTFkNjdlOWNiOTA3IGFuZCB0byBtdGQvbmV4dCBhdCA5MjFhZTdiNzg0ZWQsIHdpdGggbm8K
b3RoZXIgcGF0Y2hlcyBuZWVkZWQgZmlyc3QuCgo+Cj4gVGhhbmtzLAo+IE1pcXXDqGwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBN
VEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
