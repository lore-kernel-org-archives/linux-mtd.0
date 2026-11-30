Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226A3606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 08:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhy0K0BI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSFbFuAQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MCdZ3TkmilBBJNv+At9crdsoX1uJPTMCPWPlu2svfcU=; b=dhy0K0BI5Wwp2L0viEk1FZVRJP
	fJkK/orxwbZJLtxNzCw7lkvIuuGBuC9d7VHc1+yFaFUGAyieGKzzIgAdpCyv2u52FhgMLE3eWpIsv
	8rAeoBZQdCGRPc834D/qzH+HP3TnSFMi391Q2h9+7xVZY32EWDltRvKTRwS1O2drMb6NKXSiAYGQV
	UU0aXfoXrpDh987Y4DrIhpWYLaqln9bs9nlqJt/DKXCN7kwozPLnQNZi0D16mYT1OglmURhy9hFLL
	LDckRCE4E4uzq7Hs4EpcLtL/0cfNMd9kPMBMJBZiy4KCjb1rF5qdaUUHrkT0wtrk/mvLWzWxLTYdN
	dLQ9KeqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwPj-00000003h4b-2V1h;
	Mon, 30 Nov 2026 08:07:07 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwPf-00000003h3u-3Kcc
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 08:07:05 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3afc9b44e9eso10192711fa.3
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 00:07:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796026021; cv=none;
        d=google.com; s=arc-20260327;
        b=RzOzIJlssss0J1x0/YwEL6Wt/oWy4kFqd+T2OJ4jub5LyTj8THhLePsHfnboPvE+Pm
         n0v4TIPFPj+2DNsjiWFdEHGOfRllDFlNMDMatJDiK3TgN+TDpY0leZtMerrXHP9ytA1e
         tN1d+lZjGcJyb4+HPnNHbadZjoU1nRxTHNlj575lsBlrQjF/L3BakAPnNzD+5FDECPgk
         FjlsVeuff35M6Eu/3hb9lZ28MYnyshB1B9A+dknCucd6RZCKtPqJSmyr05gBftvS5kAF
         qbg2tZMzks7XBrcJRk16WtMND89mrhzFIYwhGFCnF79MP3Mot7BfeWLh8jIJcheTwJ3M
         2ecg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        fh=VOOEL18cUAdDTrTK+/1frlhEn7Vmi+LTEiy4hJRStOo=;
        b=kCNEEppp9Sur3GEIE84eQExAiX3LXvSWoQjA60kdkHEk8rDbPgNqUOUVmVEqJ2Gxq3
         UG1LifilyRwg6i6UHajFTVUxTovJ+CuufzMOa09gG4f6Fks5JENetiOUJE6LnlGHiVvG
         eLkygvwVy0LttIJ8T3Dh7wYNhPMzvBQSpvWRkZU9Hgtf7jVIfN5u0fmo4Lw9r3lcDi9s
         76oPpOrM9bVWWZ9b6QjKSlyIqfNSniAb2JQjpXvQXIlrGendMz1fYlB4r73QXf+XuZJJ
         7pAeS+McjN+QzBaj9MzkAnZ3MqoA/zYe00begHq3hACJlqotIuJPXO039USzZBgzZ5k7
         ftgQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026021; x=1796630821; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        b=dSFbFuAQ6O1cT22aRO2na9uiWQOG1U/Aul5/uSnizliaz0O85gfi5QHJkf0eC96oAc
         MX5Tfy7N3ekKNMgWujUCpq9Rf+2sLskO+OSMIBniqxtCGZIrX6PnmOiwsCqQ2aEKcNLs
         cBhHT67ZIgDjdlDetNBigW9NS9HZsh35kvz9dVsRwEAmEychgOOvbo95lgi9VMzzj8nR
         VPHXYvY2EOhlLP+ezixoSICqhuMi9hvmdBcdfaTdcKPYOsLKcj5P+Q5u4OB2Tj4p934W
         WxnROv4SgTZ4XNJylTAkh9XK5m909KHxnpmqjJ73xoMkD73D6mLaecioDA8292qFk0rw
         euMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026021; x=1796630821;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        b=LPyIk5dF7e7qDH/l+4aksbS664N5S9/R0Kd5bE0vVBzw/gIaFolSWusx7F/6KciZAJ
         f1wiqnKog5XyCmkzA4av8Pixwc1hAOPM/EsReXsVebXhGEb02pay9SyxZ0vHA7+RVG6z
         nUGMhUt/co4M1HlaUQH2QiyxngLBdtOPr0DCnXIICyCT9ep+mPY2Vj0r7cQ3wgR95Tvx
         817PyWih6FE02ntChdl5Sx8M7Fn2/6qkw+F2cXysycJYuRx6JEYI0qcGoveUgjK0yhri
         8oKZYpNC/CeHTvu7cWfbyoAh7H7l279GwDK+3O9n2SWoZmcKzzElzCcvqA3uxedglWKL
         6nIw==
X-Forwarded-Encrypted: i=1; AL+hErFg7f9DaAWBc5ttWBWMBSjaER+YCO7YW9a0dY/GXWvf8hgs4P7K5vJkUp3f21ue/pDsFYhv+eC4Rf0=@lists.infradead.org
X-Gm-Message-State: APuU4Z/anke1br98++FoVpqs26Hd43w6pn891tR0G2yKkIf9e27ZO1gx
	d3FlPCWfRP1/wX7Oouldk1SpGc/ltdbxaNtqQWtYoci4PEwY75TNGV45UAS2Qcn/PKt5ophhxlV
	joMoqUD5nZY2YX2JC5/Xh5vpggs/AQ8c=
X-Gm-Gg: AZFdTZfU0tv4sLEDdbmBQUjkImudQr3g1dVt8adGJr83WMun1Go0YWZJM2GMzn66/Ow
	rT54hvMaC/NZIvrbY3SVDZElHHqjzOZ6JJRZLkMFcq47ECRansUIR+zG0wbYENcP0wAtIIAAz/i
	hBEcSEPBRD8pxMlkqGOojklerimJbP6iHZ37nXjCQyb5TU0C8nVxtkx4SQep6yeiLekLt84GnLP
	hx/6UndRjpO1aScv2v9p0eq7ejF/lqSLmcUXveaD64Lv3GKg/9ed6tBQ4SV9Qlz9osV6pxiz5vm
	g/rjSN+MO+3NiSFFaIkZN7V8GM5N6R3i7n61ZCTF80ZYShK96LbxxM/2Xu4Mn0VAJUtkWQEXhSM
	s3IY8q7SZ/N9co/AvXT2NzmEScuYbFOEiaGeHyWcB35hChVx7abrN+awE3tDnkvH8YjiedkBJ6n
	pQ9/K6h65EsqR73oKMg/Alew==
X-Received: by 2002:a05:6512:1394:b0:5bf:d004:a84d with SMTP id
 2adb3069b0e04-5c1bc6d11ebmr8624987e87.5.1796026021216; Mon, 30 Nov 2026
 00:07:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130045157.642174-1-congnt264@gmail.com>
In-Reply-To: <20261130045157.642174-1-congnt264@gmail.com>
From: Keguang Zhang <keguang.zhang@gmail.com>
Date: Mon, 30 Nov 2026 16:06:24 +0800
X-Gm-Features: Aa3M54q6uNsDTMrUGBOr7XQjW1ne1FNaR-9DutDAahW78aNIB1_oYaNK6sIzJa4
Message-ID: <CAJhJPsWBCqi8e_gBrHDGmNN7uusr20z2=C6TGaFPfwDgmq_8XA@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: loongson: unmap the DMA resource on probe
 error and remove
To: Cong Nguyen <congnt264@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_000703_899603_BD49A012 
X-CRM114-Status: GOOD (  19.08  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMTI6NTLigK9QTSBDb25nIE5ndXllbiA8Y29uZ250MjY0
QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBsb29uZ3Nvbl9uYW5kX3Byb2JlKCkgbWFwcyB0aGUgIm5h
bmQtZG1hIiByZXNvdXJjZSB3aXRoCj4gZG1hX21hcF9yZXNvdXJjZSgpLCBidXQgbm90aGluZyBl
dmVyIHVubWFwcyBpdC4gQm90aCB0aGUgcHJvYmUgZXJyb3IKPiBwYXRoIGFuZCBsb29uZ3Nvbl9u
YW5kX3JlbW92ZSgpIGdvIHRocm91Z2gKPiBsb29uZ3Nvbl9uYW5kX2NvbnRyb2xsZXJfY2xlYW51
cCgpLCB3aGljaCBvbmx5IHJlbGVhc2VzIHRoZSBETUEKPiBjaGFubmVsLgo+Cj4gS2VlcCB0aGUg
bWFwcGVkIHNpemUgaW4gdGhlIGhvc3Qgc3RydWN0dXJlIGFuZCB1bm1hcCBpbgo+IGxvb25nc29u
X25hbmRfY29udHJvbGxlcl9jbGVhbnVwKCkuCj4KPiBGaXhlczogZDJkMTBlZGUwNGIxICgibXRk
OiByYXduYW5kOiBBZGQgTG9vbmdzb24tMSBOQU5EIENvbnRyb2xsZXIgRHJpdmVyIikKPiBTaWdu
ZWQtb2ZmLWJ5OiBDb25nIE5ndXllbiA8Y29uZ250MjY0QGdtYWlsLmNvbT4KPiAtLS0KPiAgZHJp
dmVycy9tdGQvbmFuZC9yYXcvbG9vbmdzb24tbmFuZC1jb250cm9sbGVyLmMgfCA1ICsrKysrCj4g
IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L210ZC9uYW5kL3Jhdy9sb29uZ3Nvbi1uYW5kLWNvbnRyb2xsZXIuYyBiL2RyaXZlcnMvbXRkL25h
bmQvcmF3L2xvb25nc29uLW5hbmQtY29udHJvbGxlci5jCj4gaW5kZXggMzIwZDAwOWViZjhjLi43
NGEzYmQzODRlMmYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvbG9vbmdzb24t
bmFuZC1jb250cm9sbGVyLmMKPiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9sb29uZ3Nvbi1u
YW5kLWNvbnRyb2xsZXIuYwo+IEBAIC0xMjUsNiArMTI1LDcgQEAgc3RydWN0IGxvb25nc29uX25h
bmRfaG9zdCB7Cj4gICAgICAgICBzdHJ1Y3QgcmVnbWFwICpyZWdtYXA7Cj4gICAgICAgICAvKiBE
TUEgRW5naW5lIHN0dWZmICovCj4gICAgICAgICBkbWFfYWRkcl90IGRtYV9iYXNlOwo+ICsgICAg
ICAgc2l6ZV90IGRtYV9zaXplOwo+ICAgICAgICAgc3RydWN0IGRtYV9jaGFuICpkbWFfY2hhbjsK
PiAgICAgICAgIGRtYV9jb29raWVfdCBkbWFfY29va2llOwo+ICAgICAgICAgc3RydWN0IGNvbXBs
ZXRpb24gZG1hX2NvbXBsZXRlOwo+IEBAIC03NjYsNiArNzY3LDkgQEAgc3RhdGljIHZvaWQgbG9v
bmdzb25fbmFuZF9jb250cm9sbGVyX2NsZWFudXAoc3RydWN0IGxvb25nc29uX25hbmRfaG9zdCAq
aG9zdCkKPiAgewo+ICAgICAgICAgaWYgKGhvc3QtPmRtYV9jaGFuKQo+ICAgICAgICAgICAgICAg
ICBkbWFfcmVsZWFzZV9jaGFubmVsKGhvc3QtPmRtYV9jaGFuKTsKPiArCj4gKyAgICAgICBkbWFf
dW5tYXBfcmVzb3VyY2UoaG9zdC0+ZGV2LCBob3N0LT5kbWFfYmFzZSwgaG9zdC0+ZG1hX3NpemUs
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgRE1BX0JJRElSRUNUSU9OQUwsIDApOwo+ICB9
Cj4KPiAgc3RhdGljIGludCBsczJrMTAwMF9uYW5kX2FwYmRtYV9jb25maWcoc3RydWN0IGRldmlj
ZSAqZGV2KQo+IEBAIC05MDcsNiArOTExLDcgQEAgc3RhdGljIGludCBsb29uZ3Nvbl9uYW5kX3By
b2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gICAgICAgICBpZiAoZG1hX21hcHBp
bmdfZXJyb3IoZGV2LCBob3N0LT5kbWFfYmFzZSkpCj4gICAgICAgICAgICAgICAgIHJldHVybiAt
RU5YSU87Cj4KPiArICAgICAgIGhvc3QtPmRtYV9zaXplID0gcmVzb3VyY2Vfc2l6ZShyZXMpOwo+
ICAgICAgICAgaG9zdC0+ZGV2ID0gZGV2Owo+ICAgICAgICAgaG9zdC0+ZGF0YSA9IGRhdGE7Cj4g
ICAgICAgICBob3N0LT5jb250cm9sbGVyLm9wcyA9ICZsb29uZ3Nvbl9uYW5kX2NvbnRyb2xsZXJf
b3BzOwo+IC0tCj4gMi4yNS4xCj4KClJldmlld2VkLWJ5OiBLZWd1YW5nIFpoYW5nIDxrZWd1YW5n
LnpoYW5nQGdtYWlsLmNvbT4KCi0tIApCZXN0IHJlZ2FyZHMsCgpLZWd1YW5nIFpoYW5nCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgg
TVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
