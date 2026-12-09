Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79214606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 05:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PbyRtBVk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4emyfIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EYI3dF+pD8dmfrQyE2/EAMX2zI93rUYsNcd2GGOwjJ0=; b=PbyRtBVk5sEvEJOnrD0pTyFXHP
	EV26+w+4ij5M98xjKqsWD1oEmGZj/Nze3eauRT0ksnE59g8JQm/Ipm85N4AEyVrBDjceTzNTvGo8q
	LD902EryBGXTfBsdldYiOIrj1id2Jj1B7CxIl8MrXTzx+Fs5ofvhnsEqEZIx6oH/J6Y4lQhK31Trx
	XvxKtU3VLG8hWdwuuPKWiIUg1VZM4tIqI5ie+E9RPdUkexLKb6kghcn4HENyleMHhoeGArX7/g3qy
	RV/watF7ba7ZTA8tVNde/uGqTn3xDYLFGuvqpOtDllUvGM0W8/DxULGKQKi1kquwAsvrjO0ID9qpG
	AupxvzQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAMs-0000000AtZo-0MS8;
	Wed, 09 Dec 2026 05:37:30 +0000
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAMn-0000000AtZP-2fNp
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 05:37:28 +0000
Received: by mail-vs1-xe30.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so129010137.1
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 21:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796794644; cv=none;
        d=google.com; s=arc-20260327;
        b=pPCs1EAaNwm42H2toAM6hEESpm/uYhEeltCkiHYQdG5kBziMXXAMS6lp5GNSBajXl3
         ipeZE6/wOmFON9L5Xp9P7jO235i2W/PoEXABiyOHGtlCcta79Q3geeorQMAlJOpu1W56
         pqDSgTi10stzh/mAg2yAY4A9WNJ3lUQ8ZvDZEsOHH7quA1SwF7sF+ZKmHLtdV9xDqvRp
         zlORmy1MmA4BhHPjhvaNuerbaWS5oDNveDeMn1KfSZVTmfPET5St+1119u0CF/LifeO7
         MUNpuss1lHYkrMUWBZlTT5NU0O0imWgjfDwJ3Cki0LvRV0QK3hPDJLnefgX1c/g8vAbU
         3E3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
        fh=q3Gx8OHX5rp0anfMDALtCe4QO6kfYvcc6tk0U1lHt6c=;
        b=syZusMSNb8JlEdCrutv1+wdrh+FDMYuXb8IgmFl5XCnF1PZgikazHLmHujHrwWZ8jR
         DyDQNIfxEBn3gALLINf5q05gQ+otjOHqWb4aioQJSlU2g9xVoAOjAH7iB4rPCp4o1nMZ
         ERS5z+Z95EXwZwFMQSH69gms/Vp88h9Q/PY7KIYojjAiJa9O9z2s7QpykTVSHxDxEnoc
         k7arCkB92/ySc2Orpg18B/jbhkiqCjWU23PUH5uCekxB5KGgSNMDkWCydFufZLW5lvPM
         hlUN+5x8AIFTvi2D5NfBccKrAG9JbBRGR29eapfMNtL8ybVw817rmjPD1H6f0Pvhb8Ij
         fJvA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794644; x=1797399444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
        b=y4emyfImwdJQVImEXAIr2cDXBvWJa+fb06i7XN7yBploCQA4F2So4kDLQTCZTU+r/5
         P1xIrDRR5HWo+iUOAehB+SWWDw6seUWU9GhN3TtjK39A1fdmQ2UI4RhiKxGRJBmPLgC8
         iq6FsiB61g7KeZIo+ZrxT6qbuUE9nLf1lo69LhbGMeVulvXW/iL+xya+Ve/CW3JxzGJS
         w3VzMWaylwA/Q2rqX2TUjgwpUoaNYeS6iNPmn+DC+QAuzySxqKQPfk0rL0r1aN9elI/P
         yGlWQBAHbACoXs3eeTqOHEjAGr806O0ikcQED2EwCny/eoj1rl/ldYEX+aaMMFstZuT/
         s+aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794644; x=1797399444;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfQ9JQQy38vTcf9k0axOHUakF4u7x5ROmg9dPGEwja8=;
        b=kTQ/zHiWZklpuS28GH6n7FGfd/auE9pvlJCm1LlftUMbjnJopGeU8YnZDcCqisQu8C
         ZcD2drB3U1V8+gj9mBqie6iUwMRR0Hbw/L3Dinwz5B+J1I4+lX0vDoVTwQGSVcOoxpym
         ITMC/hTH1lGtNmB1+QKt7WAL6rKDzcNg/2j7zOG3kCgZifINwcXXKaw+/RMEkHMqY7pP
         hbfp0iOC7txMJf2q68GZJZiw/l5KOWephh/DEIoo/LUcLWufkv+5JQsrnD+7g26YWLCm
         skEBkzGkTWbPc0fqGlgAx4P2KBFLHaEu3MwDSmn4FpXxl54nOFE4et/sYd6P9VGWQlXt
         L+AQ==
X-Forwarded-Encrypted: i=1; AL+hErFzceAFvFocv1blDcarHBeEIUlrMh9oZEsqi1mm76HYs4h0rP76v9iIQHwv8UM/xy3mL9lAIePMvak=@lists.infradead.org
X-Gm-Message-State: AB4q+uEZWiTQtCFaWY4J5S7YOvc66Dzp8nCQkp0LGukeZrV8aQz87KPL
	PZTIRSTuh+jrKiqWeLXElpyViACaR1UF3SssCAHDfe9sUlOFEdWDgUnsypvQElGwkv0dEgW9VKC
	UIouemzKwduzpfZAxX8pMGK9BZiEPDWU=
X-Gm-Gg: AZFdTZece7dx4qVGawPpFb0UrjDBNfWfUP6c7BWuo5QUsrKFlm2rYfHa+pJdpKzJYez
	VlbiSbm9xBUGrqfIHSwj/fStfHHlD1MEIrUxFmO54E+OKFAihXEm7AgnNRv5kEOmAkydbolZeJW
	8qcvUB2enXpLRXYDUy6z468knKaKBmzVtgALDot2epNVDDVYuCbe7Uq23bDEZv4ao4SSecZP+5G
	PQEFhT9pvyh4v0jzC1iEuWI5zvzjlJv+ZW2hY1UY5AgiChWZBvMx8K1i6qrc6j0kY0PBGGuyDyE
	8SDXTRsfoKpBDpHE1dFB+rLjtPYKF901chpk/nTu5gMSz6xrdN5GEklmFzK2GXIGf7/FxdLrRWh
	PBSn/GNY2/kAv3GEOmnKqNVXMuj6+V+nVPJA3aO912+6d4l+zCdZGJEVp5+EVAeSdpMmD+rk28S
	UwvQOQAz5VvkYJEz95E/qjUyoxibyh7sbxzFOZSAsdAFODQ0etWldvb3pSQKvO6VsgXKeMP0pWr
	ReWLQ6o+eZo+Yr7/NG6i1iHnWCOI+Y=
X-Received: by 2002:a05:6102:4410:b0:7a6:85d6:8ae0 with SMTP id
 ada2fe7eead31-7db48ae0087mr627970137.1.1796794644172; Tue, 08 Dec 2026
 21:37:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
 <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com> <sashiko-outbox-258057@kernel.org>
In-Reply-To: <sashiko-outbox-258057@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 22:37:12 -0700
X-Gm-Features: Aa3M54rh3CchlkWBQN2gqr_aL2Db4P89WtthkYebWVwS8cGpdo2xAo5yzTG27lA
Message-ID: <CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration with removal
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Yuqiang Sun <izaiahsun@gmail.com>, 
	linux-mtd@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_213725_689507_DDDE9856 
X-CRM114-Status: GOOD (  22.46  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAxMDowNeKAr1BNIDxzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
PiB3cm90ZToKPgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkg
cmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVt
XSBtdGQ6IEJMS1BHIHJldHVybnMgLUVOT0RFViBhZnRlciBhZGRfbXRkX2RldmljZSgpIHB1Ymxp
c2hlcwo+ICAgL2Rldi9tdGRYCj4gLS0KPgo+IGNvbW1pdCAxODc4ZmRiNTY5MzdlZWZkMDU3MGIx
ZWM4ZDgyZGY1OGIwMTIzNjZiCj4gQXV0aG9yOiBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlh
cmQxQGdtYWlsLmNvbT4KPgo+IG10ZDogc2VyaWFsaXplIGR5bmFtaWMgcGFydGl0aW9uIHJlZ2lz
dHJhdGlvbiB3aXRoIHJlbW92YWwKPgo+IFRoaXMgY29tbWl0IGFkZHMgYSBwYXJ0aXRpb25fdXBk
YXRlc19hbGxvd2VkIGZsYWcgdG8gc3RydWN0IG10ZF9tYXN0ZXIsCj4gcHJvdGVjdGVkIGJ5IGNo
cmRldl9sb2NrLCBzbyBCTEtQRyBpb2N0bHMgYXJlIG9ubHkgYWNjZXB0ZWQgYmV0d2VlbiB0aGUg
ZW5kCj4gb2YgbXRkX2RldmljZV9wYXJzZV9yZWdpc3RlcigpIGFuZCB0aGUgc3RhcnQgb2YgbXRk
X2RldmljZV91bnJlZ2lzdGVyKCkuCj4KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9tdGRj
b3JlLmMgYi9kcml2ZXJzL210ZC9tdGRjb3JlLmMKPiA+IGluZGV4IGIxNzBjMzE0NGNhOGYuLjMw
MzNlMTlhZTM1YTggMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL210ZC9tdGRjb3JlLmMKPiA+ICsr
KyBiL2RyaXZlcnMvbXRkL210ZGNvcmUuYwo+ID4gQEAgLTExODAsNiArMTE4MCwxMCBAQCBpbnQg
bXRkX2RldmljZV9wYXJzZV9yZWdpc3RlcihzdHJ1Y3QgbXRkX2luZm8gKm10ZCwgY29uc3QgY2hh
ciAqIGNvbnN0ICp0eXBlcywKPiA+ICAgICAgICAgICAgICAgcmVnaXN0ZXJfcmVib290X25vdGlm
aWVyKCZtdGQtPnJlYm9vdF9ub3RpZmllcik7Cj4gPiAgICAgICB9Cj4gPgo+ID4gKyAgICAgbXV0
ZXhfbG9jaygmbXRkLT5tYXN0ZXIuY2hyZGV2X2xvY2spOwo+ID4gKyAgICAgbXRkLT5tYXN0ZXIu
cGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCA9IHRydWU7Cj4gPiArICAgICBtdXRleF91bmxvY2so
Jm10ZC0+bWFzdGVyLmNocmRldl9sb2NrKTsKPiA+ICsKPiA+ICBvdXQ6Cj4gPiAgICAgICBpZiAo
cmV0KSB7Cj4gPiAgICAgICAgICAgICAgIG52bWVtX3VucmVnaXN0ZXIobXRkLT5vdHBfdXNlcl9u
dm1lbSk7Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBDYW4gc2V0dGluZyBwYXJ0aXRpb25fdXBk
YXRlc19hbGxvd2VkIGF0IHRoZSBlbmQgb2YKPiBtdGRfZGV2aWNlX3BhcnNlX3JlZ2lzdGVyKCkg
Y2F1c2UgZWFybHkgQkxLUEcgaW9jdGxzIHRvIGZhaWwgd2l0aCAtRU5PREVWCj4gYWZ0ZXIgL2Rl
di9tdGRYIGlzIGFscmVhZHkgcHVibGlzaGVkPwoKWWVzLCB0aGF0IGlzIGludGVuZGVkLiBXaXRo
IENPTkZJR19NVERfUEFSVElUSU9ORURfTUFTVEVSLCB0aGUgbWFzdGVyCmlzIHJlZ2lzdGVyZWQg
YmVmb3JlIHBhcnNlX210ZF9wYXJ0aXRpb25zKCkuIElmIHBhcnNpbmcgdGhlbiBmYWlscywgZm9y
CmV4YW1wbGUgd2l0aCAtRVBST0JFX0RFRkVSLCB0aGUgZXJyb3IgcGF0aCByZW1vdmVzIHRoZSBt
YXN0ZXIgd2l0aApkZWxfbXRkX2RldmljZSgpLCB3aGljaCBsZWF2ZXMgaXRzIHBhcnRpdGlvbnMg
aW4gcGxhY2UuIEEgcGFydGl0aW9uCmFkZGVkIHRocm91Z2ggQkxLUEcgaW4gdGhhdCB3aW5kb3cg
d291bGQgc3RheSByZWdpc3RlcmVkIGFmdGVyIHRoZQpkcml2ZXIgZnJlZXMgdGhlIG1hc3Rlci4g
VW50aWwgcmVnaXN0cmF0aW9uIGhhcyBzdWNjZWVkZWQsIEJMS1BHIGNhbm5vdAprbm93IHdoZXRo
ZXIgdGhlIG1hc3RlciB3aWxsIGJlIHJlbW92ZWQsIHNvIHRoZSB1cGRhdGUgaXMgcmVmdXNlZCwg
YXMKaXQgaXMgb25jZSByZW1vdmFsIGhhcyBzdGFydGVkLgoKPiBhZGRfbXRkX2RldmljZSgpIGNh
bGxzIGRldmljZV9yZWdpc3RlcigmbXRkLT5kZXYpLCBjcmVhdGluZyAvZGV2L210ZFggYW5kCj4g
ZW1pdHRpbmcgS09CSl9BREQgYmVmb3JlIG10ZF9kZXZpY2VfcGFyc2VfcmVnaXN0ZXIoKSBmaW5p
c2hlcy4gIFdpdGgKPiBDT05GSUdfTVREX1BBUlRJVElPTkVEX01BU1RFUiwgdGhpcyB3aW5kb3cg
c3BhbnMgcGFyc2VfbXRkX3BhcnRpdGlvbnMoKQo+IChmbGFzaCBJL08gYW5kIG1vZHVsZSBsb2Fk
aW5nKSwgYW5kIGV2ZW4gd2l0aG91dCBpdCB0aGUgbWFzdGVyIGlzIHB1Ymxpc2hlZAo+IGJlZm9y
ZSBtdGRfdmlydF9jb25jYXRfY3JlYXRlX2pvaW4oKSBhbmQgcmVnaXN0ZXJfcmVib290X25vdGlm
aWVyKCkuCj4KPiBDUFUwICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBDUFUxICh1ZGV2
IC8gbXRkcGFydCkKPiBtdGRfZGV2aWNlX3BhcnNlX3JlZ2lzdGVyKCkKPiAgIGFkZF9tdGRfZGV2
aWNlKG10ZCkKPiAgICAgZGV2aWNlX3JlZ2lzdGVyKCZtdGQtPmRldikKPiAgIHBhcnNlX210ZF9w
YXJ0aXRpb25zKC4uLikKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBvcGVu
KCIvZGV2L210ZFgiKQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGlvY3Rs
KGZkLCBCTEtQRywgLi4uKQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
bXRkY2hhcl9ibGtwZ19pb2N0bCgpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHJldHVybiAtRU5PREVWICA8LS0gc3B1cmlvdXMgZmFpbHVyZQo+ICAgcGFydGl0aW9u
X3VwZGF0ZXNfYWxsb3dlZCA9IHRydWUKPgo+IFRvb2xzIHN1Y2ggYXMgbXRkcGFydCBpbnZva2Vk
IGZyb20gdWRldiBydWxlcyBkbyBub3QgcmV0cnkgLUVOT0RFViwgc28KPiBkeW5hbWljIHBhcnRp
dGlvbiBzZXR1cCBvbiBib290IG9yIGhvdHBsdWcgY2FuIGZhaWwgZXZlbiB0aG91Z2ggZGV2aWNl
Cj4gcmVnaXN0cmF0aW9uIHN1Y2NlZWRzLiAgSG9sZGluZyBjaHJkZXZfbG9jayBhY3Jvc3MgcmVn
aXN0cmF0aW9uIHVudGlsCj4gcGFydGl0aW9uX3VwZGF0ZXNfYWxsb3dlZCBpcyBzZXQgd291bGQg
bGV0IGVhcmx5IEJMS1BHIGNhbGxlcnMgd2FpdCBmb3IKPiByZWdpc3RyYXRpb24gdG8gY29tcGxl
dGUgaW5zdGVhZCBvZiBmYWlsaW5nLgoKQnVpbHQtaW4gZHJpdmVycyBub3JtYWxseSBmaW5pc2gg
cmVnaXN0ZXJpbmcgYmVmb3JlIHVzZXJzcGFjZSBzdGFydHMsCnNvIG9ubHkgYSBkZXZpY2UgcmVn
aXN0ZXJlZCBsYXRlciwgd2l0aCBhIGNhbGxlciB0aGF0IHJ1bnMgQkxLUEcgYXMKc29vbiBhcyBp
dCBhcHBlYXJzLCBjYW4gc2VlIHRoaXMuIE5laXRoZXIgbXRkLXV0aWxzIG5vciBzeXN0ZW1kJ3Mg
dWRldgpydWxlcyBydW4gbXRkcGFydCB3aGVuIGEgZGV2aWNlIGFwcGVhcnMuCgpXYWl0aW5nIGlu
c3RlYWQgd291bGQgbWVhbiBob2xkaW5nIGNocmRldl9sb2NrIHRocm91Z2ggcGFydGl0aW9uCnBh
cnNpbmcgYW5kIHRoZSBNVEQgYWRkIG5vdGlmaWVycywgd2hpY2ggY2FuIGF0dGFjaCBVQkkgdG8g
YSBwYXJ0aXRpb24uCkV2ZXJ5IGlvY3RsIG9uIHRoZSBtYXN0ZXIgYW5kIGl0cyBwYXJ0aXRpb25z
IHdvdWxkIHdhaXQgZm9yIHRoYXQsCmluY2x1ZGluZyB0aGUgTUVNR0VUSU5GTyB0aGF0IHVkZXYn
cyBtdGRfcHJvYmUgaXNzdWVzIG9uIGVhY2ggbmV3CmRldmljZS4KCj4KPiAtLQo+IFNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwOC1zdWJt
aXQtbXRkLXBhcnRpdGlvbi1wdWJsaWNhdGlvbi12MS12NC0wLTc1YzcxMWMwYTc0NkBnbWFpbC5j
b20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
