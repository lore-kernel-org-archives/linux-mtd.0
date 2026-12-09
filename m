Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D17F606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeMAk4h6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0nn5gMc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PUq5wWzD+bocsqCuv5PhdNYXyXZAP/VnYOHnJxswYFg=; b=EeMAk4h6RzdJBaUHaUvx2x812+
	4bnAAXN30ImXDv0V4pp6NafHBghRqbCZq8/m8PnfXOuJE8P+lCJXRJTUGtXPQYn4gDKHqn8Sug61D
	ogN2PWi4ZN6C/J+5VGJYichRnOrhb6Gcl7QmPAaEncu3pO8dkQDfFczCdtqytRI18nwFffsmBbFAT
	ldQfMG1Fr2SC9Lza+L5cKqBqB69b06NymKKubk2cH5to+9TABOk0jiF5KHCg/Zw6lcl+4SSSL/++I
	qhM3x4K2X6Yhns3IdXcK2wMVmooqc88kzznZ/M/kdlDEAxRSoFeBKvWE5C/H3b9csedWxJuoY9cWL
	BAHoe++g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEfS-0000000BWUB-1E8O;
	Wed, 09 Dec 2026 10:12:58 +0000
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEe9-0000000BWPP-3h06
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:12:54 +0000
Received: by mail-vs1-xe33.google.com with SMTP id ada2fe7eead31-7cc603a168fso199246137.3
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 02:11:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796811096; cv=none;
        d=google.com; s=arc-20260327;
        b=ZJPpxS8nzTq1A6myYngpkPneZnM69gnl+7gVwXnBrHhN2l2pXvHyIjKN9g5UH6858a
         PY6yc4yJujKl0mh/0IoVXNbjw5zGQU+VJ/RqXeB7CzcxsqXsTVa/nIBxtBbQDzUE9oYC
         firA4gejmJwbESm/7bbona9H+hRVjZ5bdiH5dMs4GklyflBdQaH7B+ewjcJ+CqiD/kGG
         53L5HG6cP8vDnaEcwrf52m2KKOmdsmDeuyjIorkAQ/hlnyqAyAS1e3GxBS3nTZnfwsIm
         ++1c+gdUcnBVXN25AoL5TCVrvrAuPGsip2IErKpSjkL0ksBFjb4Ic6YwRlm0/47Z+NB3
         RXqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
        fh=QmA0Qla3S0GXvJ/O/5dBjQRSnK3RWvUzcB6rEszbIrs=;
        b=K/oTs4mPnuXOy6cX5Eu/mz0H2o6TwhuoIl0UHGqQe6trEv0gBVk/tRwsbd+ll/6BGG
         SIrW6TmsEgLoJljMFbb6nOUMsfBck81qu9mbIpRX/lM974cKmB2gH8D8HG65oZgrwhpD
         jVGatUokVi8EhiWqvlvzytzAm4OUKmkQuC0XJ2prv4njkahAqviT6ne+NJnqKOKYTmm+
         31T+uTjJCFFn9Dhf67PIqHrPIdoXwuZH7eO155L1uIclZRaRCJ0YS2rl3z3FTiofJI5i
         PWWFjCbmjnfPUCeTOzHeoDOK7S728fa3vu4KUu+fBuNNsk1LMN2njw5y1tAwio6qo0No
         vQcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811096; x=1797415896; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
        b=L0nn5gMcK/RHVOIYRNARQ/exhTuDvHdcFiBS83nmXumvSNkWgssu8aGOqrVSKCmeuA
         W9Z5BAFNtjHgavPmTdA9MPJ7x7KCZtr2Om19mbRMYcvmlRg82ze6jm0u02QFWx17mjbC
         KQLal+OvmFh6J8HWqo2kNF6xeOw8SXqJgQaOU5VEsbY/HLKmKZ1j55aLWg0u0llydGD0
         qVkbjGVinGCIoiz9NKrFKv+6nFJk+gOcf0OI0OJK5K0fEl66NwhnkBhzWZRecF/IFn0K
         XsHj/pi5vulHiiqGwgULxJ6KYKdmVDUDZXqB7lsLRQ6YGTi9WCobtCZ6QBuYYynqgJUh
         H7yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811096; x=1797415896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+LmAfS8KZEsWFmUX8fiIKc082T76yqpN46TjU9az9E=;
        b=FW/BFrKAbbYPqW1cqliMRjzcb68SXSgrt8TxToWtgNu9dZHYRnoEDy8FY3U8qvRzHU
         SXLUPKNoh6t5qgm3WyZ+hfY707tzb1fFv9g0iHPcp9UE0BqgRQSBYtPCgTLM9blx12im
         rv11HgJO/0+RAlEzMSV+Ea/Gk0xAV6l9Ois1MtA+s38GpH7EoN+Q/fnQn5XpPcYLBHYA
         e+t0CM/LFlFM+2Wh+y0dnVMOYYi1Bv/5BpFB0ieRKFJ+fX902Iokc0+y43cJA5DotlYn
         nS0cfmqPJ1CABs+xx745ZgyKef/5zVddT3EZJArvVuAKSVpidCxBAx0Tu1l/ZprXjR38
         a4Fg==
X-Forwarded-Encrypted: i=1; AL+hErFx3IBC69JXBkS9S2sA6E5+IIcG4GwsFg8pvVkerguMvJTxGhmbjeotezh3jg3xRtCGOt5zJRBZheY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEzO648vHfz49M00AHTjl+o86Kvv6H9TOeEdTCCH6pqHNHOCRXv
	H4NunNUJAaZXwQlnKEVoWA540TKeBDd9+hmp2IXQGMKeMsajftq79zPKswZEgRzX5Q1Lu0ikEu0
	+UJtj86Jh3oNtQjJduddjrUue15rXgX4=
X-Gm-Gg: AZFdTZfEAm/c4UqS+ZBep2LT5Oi3aoW0WfaCqbNa7tc0RvE5di1UL+3kDc5sbcJcr6e
	BUycBxh6JYXr9uw03mUZF85Xr+gfviYQwofvScaF7L6W9I8e41WnQf8fg4WAWbiLbTxQ0PKPPNX
	YXMLt2mM1bBLCe9vLqu4ExbnCFh3BOWU53g8tzlRNnRYzFSOOO4c6+DWwiXw8d2OB2U9LHWSAWp
	ApcLK15GjjXcua7jRhHIlRCEYLj4hg3nANZbB+wM680oeI9tnu+ZIkzP3+8T7eJelSNytxShS4u
	lyZTU+Q3F5Jc5xtDICxX0Gfp3lbGtKjjeEEKU+4PUsIqo7ql1TapbzqbKPgesGZdb1KyPF6xsEV
	zgXwHIFDaJv/YuTSnLcRFmSmrgBW9qhiAzaxJXdCqdxV59L8GQwx8ByhdYTlJ2ekUq7pKEeTP0T
	4kKYlk2lk0E0+WVHbjdHRPY6D0PSgwTDzGMCLu0IUuoxnuzH4wh8P6Ky5AmP5BKr04XbDVVCz1k
	W0IPxdEKlz4WTpm9t/Jukyf4sxgCQplxkayqaFxZJwIo9aFNJlH
X-Received: by 2002:a05:6102:4414:b0:7c1:6de4:9f67 with SMTP id
 ada2fe7eead31-7db48ae30e5mr717416137.2.1796811096215; Wed, 09 Dec 2026
 02:11:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
 <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
 <sashiko-outbox-258057@kernel.org> <CADvTj4p6zk2XegJk7EdpfDzsgD7+dW8gc2EN7FQMwhWsJ8WF8g@mail.gmail.com>
 <87pkva4vvy.fsf@bootlin.com>
In-Reply-To: <87pkva4vvy.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 9 Dec 2026 03:11:25 -0700
X-Gm-Features: Aa3M54oNE1xs_KRPneVIQRMfJYp0P2jeqI4sw3Jq8b6ndQ0YfOXu1PbwK1bt7jk
Message-ID: <CADvTj4oi23AdneXwANTsxHYhGem+nRQqDPgQ-4bLv12KXgtvuQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] mtd: serialize dynamic partition registration with removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Yuqiang Sun <izaiahsun@gmail.com>, 
	linux-mtd@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_021252_866940_2508DF16 
X-CRM114-Status: GOOD (  29.76  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCAyOjU54oCvQU0gTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJh
eW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBPbiAwOC8xMi8yMDI2IGF0IDIyOjM3OjEyIC0w
NywgSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgo+Cj4g
PiBPbiBUdWUsIERlYyA4LCAyMDI2IGF0IDEwOjA14oCvUE0gPHNhc2hpa28tYm90QGtlcm5lbC5v
cmc+IHdyb3RlOgo+ID4+Cj4gPj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2Fz
aGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwKPiA+PiBpc3N1ZSB0byBjb25zaWRlcjoK
PiA+PiAtIFtNZWRpdW1dIG10ZDogQkxLUEcgcmV0dXJucyAtRU5PREVWIGFmdGVyIGFkZF9tdGRf
ZGV2aWNlKCkgcHVibGlzaGVzCj4gPj4gICAvZGV2L210ZFgKPiA+PiAtLQo+ID4+Cj4gPj4gY29t
bWl0IDE4NzhmZGI1NjkzN2VlZmQwNTcwYjFlYzhkODJkZjU4YjAxMjM2NmIKPiA+PiBBdXRob3I6
IEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPgo+ID4+Cj4gPj4gbXRk
OiBzZXJpYWxpemUgZHluYW1pYyBwYXJ0aXRpb24gcmVnaXN0cmF0aW9uIHdpdGggcmVtb3ZhbAo+
ID4+Cj4gPj4gVGhpcyBjb21taXQgYWRkcyBhIHBhcnRpdGlvbl91cGRhdGVzX2FsbG93ZWQgZmxh
ZyB0byBzdHJ1Y3QgbXRkX21hc3RlciwKPiA+PiBwcm90ZWN0ZWQgYnkgY2hyZGV2X2xvY2ssIHNv
IEJMS1BHIGlvY3RscyBhcmUgb25seSBhY2NlcHRlZCBiZXR3ZWVuIHRoZSBlbmQKPiA+PiBvZiBt
dGRfZGV2aWNlX3BhcnNlX3JlZ2lzdGVyKCkgYW5kIHRoZSBzdGFydCBvZiBtdGRfZGV2aWNlX3Vu
cmVnaXN0ZXIoKS4KPiA+Pgo+ID4+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZGNvcmUu
YyBiL2RyaXZlcnMvbXRkL210ZGNvcmUuYwo+ID4+ID4gaW5kZXggYjE3MGMzMTQ0Y2E4Zi4uMzAz
M2UxOWFlMzVhOCAxMDA2NDQKPiA+PiA+IC0tLSBhL2RyaXZlcnMvbXRkL210ZGNvcmUuYwo+ID4+
ID4gKysrIGIvZHJpdmVycy9tdGQvbXRkY29yZS5jCj4gPj4gPiBAQCAtMTE4MCw2ICsxMTgwLDEw
IEBAIGludCBtdGRfZGV2aWNlX3BhcnNlX3JlZ2lzdGVyKHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBj
b25zdCBjaGFyICogY29uc3QgKnR5cGVzLAo+ID4+ID4gICAgICAgICAgICAgICByZWdpc3Rlcl9y
ZWJvb3Rfbm90aWZpZXIoJm10ZC0+cmVib290X25vdGlmaWVyKTsKPiA+PiA+ICAgICAgIH0KPiA+
PiA+Cj4gPj4gPiArICAgICBtdXRleF9sb2NrKCZtdGQtPm1hc3Rlci5jaHJkZXZfbG9jayk7Cj4g
Pj4gPiArICAgICBtdGQtPm1hc3Rlci5wYXJ0aXRpb25fdXBkYXRlc19hbGxvd2VkID0gdHJ1ZTsK
PiA+PiA+ICsgICAgIG11dGV4X3VubG9jaygmbXRkLT5tYXN0ZXIuY2hyZGV2X2xvY2spOwo+ID4+
ID4gKwo+ID4+ID4gIG91dDoKPiA+PiA+ICAgICAgIGlmIChyZXQpIHsKPiA+PiA+ICAgICAgICAg
ICAgICAgbnZtZW1fdW5yZWdpc3RlcihtdGQtPm90cF91c2VyX252bWVtKTsKPiA+Pgo+ID4+IFtT
ZXZlcml0eTogTWVkaXVtXQo+ID4+IENhbiBzZXR0aW5nIHBhcnRpdGlvbl91cGRhdGVzX2FsbG93
ZWQgYXQgdGhlIGVuZCBvZgo+ID4+IG10ZF9kZXZpY2VfcGFyc2VfcmVnaXN0ZXIoKSBjYXVzZSBl
YXJseSBCTEtQRyBpb2N0bHMgdG8gZmFpbCB3aXRoIC1FTk9ERVYKPiA+PiBhZnRlciAvZGV2L210
ZFggaXMgYWxyZWFkeSBwdWJsaXNoZWQ/Cj4gPgo+ID4gWWVzLCB0aGF0IGlzIGludGVuZGVkLiBX
aXRoIENPTkZJR19NVERfUEFSVElUSU9ORURfTUFTVEVSLCB0aGUgbWFzdGVyCj4gPiBpcyByZWdp
c3RlcmVkIGJlZm9yZSBwYXJzZV9tdGRfcGFydGl0aW9ucygpLiBJZiBwYXJzaW5nIHRoZW4gZmFp
bHMsIGZvcgo+ID4gZXhhbXBsZSB3aXRoIC1FUFJPQkVfREVGRVIsIHRoZSBlcnJvciBwYXRoIHJl
bW92ZXMgdGhlIG1hc3RlciB3aXRoCj4gPiBkZWxfbXRkX2RldmljZSgpLCB3aGljaCBsZWF2ZXMg
aXRzIHBhcnRpdGlvbnMgaW4gcGxhY2UuIEEgcGFydGl0aW9uCj4gPiBhZGRlZCB0aHJvdWdoIEJM
S1BHIGluIHRoYXQgd2luZG93IHdvdWxkIHN0YXkgcmVnaXN0ZXJlZCBhZnRlciB0aGUKPiA+IGRy
aXZlciBmcmVlcyB0aGUgbWFzdGVyLiBVbnRpbCByZWdpc3RyYXRpb24gaGFzIHN1Y2NlZWRlZCwg
QkxLUEcgY2Fubm90Cj4gPiBrbm93IHdoZXRoZXIgdGhlIG1hc3RlciB3aWxsIGJlIHJlbW92ZWQs
IHNvIHRoZSB1cGRhdGUgaXMgcmVmdXNlZCwgYXMKPiA+IGl0IGlzIG9uY2UgcmVtb3ZhbCBoYXMg
c3RhcnRlZC4KPiA+Cj4gPj4gYWRkX210ZF9kZXZpY2UoKSBjYWxscyBkZXZpY2VfcmVnaXN0ZXIo
Jm10ZC0+ZGV2KSwgY3JlYXRpbmcgL2Rldi9tdGRYIGFuZAo+ID4+IGVtaXR0aW5nIEtPQkpfQURE
IGJlZm9yZSBtdGRfZGV2aWNlX3BhcnNlX3JlZ2lzdGVyKCkgZmluaXNoZXMuICBXaXRoCj4gPj4g
Q09ORklHX01URF9QQVJUSVRJT05FRF9NQVNURVIsIHRoaXMgd2luZG93IHNwYW5zIHBhcnNlX210
ZF9wYXJ0aXRpb25zKCkKPiA+PiAoZmxhc2ggSS9PIGFuZCBtb2R1bGUgbG9hZGluZyksIGFuZCBl
dmVuIHdpdGhvdXQgaXQgdGhlIG1hc3RlciBpcyBwdWJsaXNoZWQKPiA+PiBiZWZvcmUgbXRkX3Zp
cnRfY29uY2F0X2NyZWF0ZV9qb2luKCkgYW5kIHJlZ2lzdGVyX3JlYm9vdF9ub3RpZmllcigpLgo+
ID4+Cj4gPj4gQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BVMSAodWRldiAv
IG10ZHBhcnQpCj4gPj4gbXRkX2RldmljZV9wYXJzZV9yZWdpc3RlcigpCj4gPj4gICBhZGRfbXRk
X2RldmljZShtdGQpCj4gPj4gICAgIGRldmljZV9yZWdpc3RlcigmbXRkLT5kZXYpCj4gPj4gICBw
YXJzZV9tdGRfcGFydGl0aW9ucyguLi4pCj4gPj4gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgb3BlbigiL2Rldi9tdGRYIikKPiA+PiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBpb2N0bChmZCwgQkxLUEcsIC4uLikKPiA+PiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIG10ZGNoYXJfYmxrcGdfaW9jdGwoKQo+ID4+ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVOT0RFViAgPC0tIHNwdXJpb3Vz
IGZhaWx1cmUKPiA+PiAgIHBhcnRpdGlvbl91cGRhdGVzX2FsbG93ZWQgPSB0cnVlCj4gPj4KPiA+
PiBUb29scyBzdWNoIGFzIG10ZHBhcnQgaW52b2tlZCBmcm9tIHVkZXYgcnVsZXMgZG8gbm90IHJl
dHJ5IC1FTk9ERVYsIHNvCj4gPj4gZHluYW1pYyBwYXJ0aXRpb24gc2V0dXAgb24gYm9vdCBvciBo
b3RwbHVnIGNhbiBmYWlsIGV2ZW4gdGhvdWdoIGRldmljZQo+ID4+IHJlZ2lzdHJhdGlvbiBzdWNj
ZWVkcy4gIEhvbGRpbmcgY2hyZGV2X2xvY2sgYWNyb3NzIHJlZ2lzdHJhdGlvbiB1bnRpbAo+ID4+
IHBhcnRpdGlvbl91cGRhdGVzX2FsbG93ZWQgaXMgc2V0IHdvdWxkIGxldCBlYXJseSBCTEtQRyBj
YWxsZXJzIHdhaXQgZm9yCj4gPj4gcmVnaXN0cmF0aW9uIHRvIGNvbXBsZXRlIGluc3RlYWQgb2Yg
ZmFpbGluZy4KPiA+Cj4gPiBCdWlsdC1pbiBkcml2ZXJzIG5vcm1hbGx5IGZpbmlzaCByZWdpc3Rl
cmluZyBiZWZvcmUgdXNlcnNwYWNlIHN0YXJ0cywKPiA+IHNvIG9ubHkgYSBkZXZpY2UgcmVnaXN0
ZXJlZCBsYXRlciwgd2l0aCBhIGNhbGxlciB0aGF0IHJ1bnMgQkxLUEcgYXMKPiA+IHNvb24gYXMg
aXQgYXBwZWFycywgY2FuIHNlZSB0aGlzLiBOZWl0aGVyIG10ZC11dGlscyBub3Igc3lzdGVtZCdz
IHVkZXYKPiA+IHJ1bGVzIHJ1biBtdGRwYXJ0IHdoZW4gYSBkZXZpY2UgYXBwZWFycy4KPiA+Cj4g
PiBXYWl0aW5nIGluc3RlYWQgd291bGQgbWVhbiBob2xkaW5nIGNocmRldl9sb2NrIHRocm91Z2gg
cGFydGl0aW9uCj4gPiBwYXJzaW5nIGFuZCB0aGUgTVREIGFkZCBub3RpZmllcnMsIHdoaWNoIGNh
biBhdHRhY2ggVUJJIHRvIGEgcGFydGl0aW9uLgo+ID4gRXZlcnkgaW9jdGwgb24gdGhlIG1hc3Rl
ciBhbmQgaXRzIHBhcnRpdGlvbnMgd291bGQgd2FpdCBmb3IgdGhhdCwKPiA+IGluY2x1ZGluZyB0
aGUgTUVNR0VUSU5GTyB0aGF0IHVkZXYncyBtdGRfcHJvYmUgaXNzdWVzIG9uIGVhY2ggbmV3Cj4g
PiBkZXZpY2UuCj4KPiBEbyB3ZSBhZ3JlZSB0aGF0IHRoZSBwYXRjaHNldCBpcyBmaW5lIGFzLWlz
LCBvciBkbyB5b3UgaW50ZW5kIHRvIHNlbmQgYW4KPiB1cGRhdGU/CgpZZWFoLCBJIHRoaW5rIHRo
aXMgb25lIGlzIGZpbmUgYXMtaXMuCgo+Cj4gVGhhbmtzLAo+IE1pcXXDqGwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlz
Y3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1tdGQvCg==
