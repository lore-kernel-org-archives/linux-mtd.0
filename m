Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F69F606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 07:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RQ5TP+r4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Y8kyoolV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UqZVfigV687RpFlMM2EJfQOSUE3iiBZ/wiRgftOSldk=; b=RQ5TP+r4SWrflXqne5r41by3SF
	WjfKXR00ZhBrIkoER4mxlSMIHPDpwqtpU0Gyh1BtnJzoy7qgZ6jSkSHYGwZLAifpwojyKwCz2bF+p
	MfxErCX7o+r2cl+Wcy8GhDNybuxysKrNyFqZYb/+ZdSYTLUfXvcHA3dFT6OJIAfuoqenHy6vRzUV+
	hNT10NqBWk9lbZJnJ0gi3y3x+uckGwCOCgDxnkoNSYi3wgC8WlOzTkk24gAFlr/gpu8jLnLX+/aHK
	/dMYKbBWmv2l/N90a/iRYHqVgX792FFu30UfbRWM1/ym+IKOE0XJqYvd/41Hijz3BALvyt5QIemiA
	xFJ+duWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1aS-0000000DmO7-3sgF;
	Thu, 03 Dec 2026 07:50:40 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1aN-0000000DmMX-1eKV
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 07:50:39 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso272413f8f.2
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 23:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796284227; x=1796889027; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7zoB5zKHl0G1+fXb19VqJf2rt81z70aQwf0p4PYUdY=;
        b=Y8kyoolVKwW3JpniG08EmdyLwj3Shi0F0Qgbr7PIECcFqfRuRiyZOJiBtwbmzzBTwa
         ZHQLrF4yzfPyHRBYtZBJMqTvVfAdTaU289WlNvEuKe1B+JAEIiTNYJAi6WdSpqVfVT5q
         WFdG4DR0RzAFHaC7si9TsIUHgUocWGasQcyiA3M5fQPX2a068l2kj2zb7ZSJEgafOXgx
         prrGIoh7xcI9CM4y6p/akyP/aY7ewbvXXQESLdbSLSvfIssQECePPeLdRgX/JFFiMaWh
         h/gJ3aJK4qokm/D8rxn7IYqDUo9uR16R3XxDQhlTBGYaRDfsGBO0lW+ukMp25RnJJxEs
         q8vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284227; x=1796889027;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7zoB5zKHl0G1+fXb19VqJf2rt81z70aQwf0p4PYUdY=;
        b=bGdGWiL3IxF2z3NdaWlKYhEU/BpG7FTG/Jf/qzLMgToiVzeTDtPy0gpMf9CVTm4sNI
         pDVq5fvaKQ/Egn0q4gjMAadt0tVbs37ukwir/gNQ5fjKAamg+p00OHmsR83aytvNph85
         JHBFJLHejiCuka6SBNtqDSNGl6UeeWPvEETjziiyV8pUhZwStdd9uxesdxSmwoOlFmQj
         uXQmBcahclp1YgXRlmaRpVs17mGy3c/E1G+4MgrAxpXq+LfZn8zXw7XPxDMUPRT+mEzn
         LM6UYAdISSrBdYj7bGmVEqqJU9DOZDpStmzkyDICoIf+MgfqrDw/GstavdI3puWXERml
         6IIw==
X-Forwarded-Encrypted: i=1; AL+hErGkIJCmwB4l4GxR2KZIuD4DPSPJXTe6IZyLU8uQkX1aHESYc9wwJxA0VuIx+FK01hnm9F2lUPSuNag=@lists.infradead.org
X-Gm-Message-State: APuU4Z8Y9rqJyHYpN6XsBygPpMgxp270BkidamJvDr0VuG3QB/BKsFOn
	hNalamAZZkEnyBxl/HKzlm66PkyEtYP5N3CMCeieNTe5s0EeZq9wGyt5Cx52GIF8/AI=
X-Gm-Gg: AZFdTZd4ze8lFkYLLawlKt6tV6t8DE57oiiUxnM7phLb9r7NYmGQoPRirkMqfkeIACz
	FEB6SM3zUHHycLUyea1NCMP+Ir00y+ScoLbDcX9vHTnkhFfolNqL/5wWUn6Jz3V/UvD4VoUQMpY
	JJ68AiAQldEZqj8oYXZfVPzyIYzkLUYePWRWWS8z4q7pcY9SS8uNqaizaHIICGOXKQBsXHRjixz
	Bh2jX54epwTzPPwmD+EKckF748cwV2nQgpULvXwhECRKmJReidQb59OWG+FmxsSoNFu+QwjGlxr
	n6ZSUyekEcOM9OQx3jZvk0J2MXbOtZmP070UdE26fe4rVDCN+XLln/eyjv1rp4r2j06R7EhUlXV
	8T46Gre4oHuyqk4pQFAFyZZdmK2zq2TrdJIS7QTcQUqjNnSvhGlOu9VRKweHf0mllD4mQsxxSgh
	Jyhsk6TVGcLMK4TaNbPe7qUwdLGnNTVkasw6bI4pXxoagroV1R+hQa6W98uWCWPrR1joyAZECP+
	gzylVJXrvhywK1EcPsT5cZ/CWvZDsNIT2BY0eJFTm/yRuIsntJ7lvj1yTnAjrHZwn0S1EX/pTuc
	XQhufl1isogrBNFGLRGxi509lIO8Bw==
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr69563441f8f.55.1796284227388;
        Wed, 02 Dec 2026 23:50:27 -0800 (PST)
Received: from somecomputer ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm82465081f8f.28.2026.12.02.23.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:50:27 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com,
 alexander.usyskin@intel.com
Cc: horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, edumazet@google.com,
 davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com,
 david.oberhollenzer@sigma-star.at, upstream+linux@sigma-star.at,
 Richard Weinberger <richard@nod.at>, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
Date: Thu, 03 Dec 2026 08:50:25 +0100
Message-ID: <JYKaXV3rQCOjCwABKp40ow@sigma-star.at>
In-Reply-To: <sashiko-outbox-240772@kernel.org>
References: <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-10-rw@kernel.org> <sashiko-outbox-240772@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_235035_965242_3411BE09 
X-CRM114-Status: GOOD (  11.63  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W0FkZGluZyBNaXF1ZWwgYW5kIEFsZXhhbmRlcl0KCk9uIE1vbnRhZywgMzAuIE5vdmVtYmVyIDIw
MjYgMTA6MTQgc2FzaGlrby1ib3QgdmlhIHVwc3RyZWFtIHdyb3RlOgo+IFtTZXZlcml0eTogTWVk
aXVtXQo+IENhbiBtb2R1bGUgdW5sb2FkIHJhY2Ugd2l0aCBtdXNlX210ZF9wdXRfZGV2aWNlKCkg
d2hlbiB0aGUgbGFzdCBNVEQgdXNlcgo+IGV4aXRzIGFmdGVyIC9kZXYvbXVzZSBoYXMgYWxyZWFk
eSBiZWVuIGNsb3NlZD8KPiAKPiBXaGVuIC9kZXYvbXVzZSBpcyBjbG9zZWQgd2hpbGUgbWMtPm10
ZF91c2VycyA+IDAsIG11c2VfY3RybF9yZWxlYXNlKCkgc2V0cwo+IG1jLT53YW50X2V4aXQgPSB0
cnVlIHdpdGhvdXQgcXVldWluZyBtdGRfZXhpdF93b3JrLCBhbmQgX19mcHV0KCkgZHJvcHMgdGhl
Cj4gZmlsZSdzIHJlZmVyZW5jZSBvbiBUSElTX01PRFVMRS4gIFdoZW4gdGhlIGxhc3QgTVREIHVz
ZXIgbGF0ZXIgY2xvc2VzIHRoZQo+IE1URCBkZXZpY2UsIF9fcHV0X210ZF9kZXZpY2UoKSBkcm9w
cyB0aGUgZmluYWwgbW9kdWxlIHJlZmVyZW5jZSBiZWZvcmUKPiBjYWxsaW5nIG1hc3Rlci0+X3B1
dF9kZXZpY2UoKToKPiAKPiBkcml2ZXJzL210ZC9tdGRjb3JlLmM6X19wdXRfbXRkX2RldmljZSgp
IHsKPiAgICAgLi4uCj4gCW1vZHVsZV9wdXQobWFzdGVyLT5vd25lcik7Cj4gCj4gCS8qIG11c3Qg
YmUgdGhlIGxhc3QgYXMgbWFzdGVyIGNhbiBiZSBmcmVlZCBpbiB0aGUgX3B1dF9kZXZpY2UgKi8K
PiAJaWYgKG1hc3Rlci0+X3B1dF9kZXZpY2UpCj4gCQltYXN0ZXItPl9wdXRfZGV2aWNlKG1hc3Rl
cik7Cj4gfQo+IAo+IFRoYXQgYWxsb3dzIGEgY29uY3VycmVudCBtb2R1bGUgdW5sb2FkIHRvIGRl
c3Ryb3kgbXVzZV93cSBhbmQgdW5tYXAgdGhlCj4gbW9kdWxlIGJlZm9yZSBtdXNlX210ZF9wdXRf
ZGV2aWNlKCkgcXVldWVzIG10ZF9leGl0X3dvcms6Cj4gCj4gQ1BVMCAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIENQVTEKPiBfX3B1dF9tdGRfZGV2aWNlKCkKPiAgIG1vZHVsZV9wdXQobWFz
dGVyLT5vd25lcikKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZGVsZXRlX21v
ZHVsZSgpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbXVzZV9leGl0KCkK
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRlc3Ryb3lfd29ya3F1ZXVl
KG11c2Vfd3EpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByY3VfYmFy
cmllcigpCj4gICBtdXNlX210ZF9wdXRfZGV2aWNlKCkKPiAgICAgbXVzZV9yZW1vdmVfbXRkX2Fz
eW5jKG1jKQo+ICAgICAgIHF1ZXVlX3dvcmsobXVzZV93cSwgLi4uKSAgPC0tIHVzZS1hZnRlci1m
cmVlCgpJIHdvbmRlcmVkIHdoeSB0aGlzIGNhbiBoYXBwZW4sIHRoZW4gSSBmb3VuZCB0aGF0IG10
ZGNvcmUgY2FsbHMgbW9kdWxlX3B1dCgpCmJlZm9yZSAtPl9wdXRfZGV2aWNlKCkuClRoaXMgd2Fz
IGludHJvZHVjZWQgYnkgY29tbWl0IDc5YzRhNTYyNTAyMSAoIm10ZDogY2FsbCBleHRlcm5hbCBf
Z2V0IGFuZCBfcHV0IGluIHJpZ2h0IG9yZGVyIikuCgpIb3cgY2FuIHRoaXMgYmUgY29ycmVjdD8K
ClRoYW5rcywKLy9yaWNoYXJkCgotLSAK4oCL4oCL4oCL4oCL4oCLc2lnbWEgc3RhciBnbWJoIHwg
RWR1YXJkLUJvZGVtLUdhc3NlIDYsIDYwMjAgSW5uc2JydWNrLCBBVVQgVUlEL1ZBVCBOcjoKQVRV
IDY2OTY0MTE4IHwgRk46IDM3NDI4N3kKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlz
dApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
