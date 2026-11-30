Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50455606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ML8L15PU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWT/N2wn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8dCLmOS7SPwH3SOzGu5YKAN9LAhbUKiVStbpIUHiUUU=; b=ML8L15PUGR8e6oHLvvPDYkvyGZ
	eY3MYN8R2Py4ofFRD6OSWXJD4wAOC5ezeTpBDYh6jcvyxwCB3Fb5zWv6/FnpJtG3M0daZGrhxj0cH
	RLlbeKRk+wIIEizWalmz2Hn4eFdrf6ASyXfaaz20FRPQoa+NGp2tGJJ5kFgDZvdB7jzEPaPD5XEZO
	mSm63e95LKEldrlf4WrtMi8q3tjxVsHJUWy9vFeS5geuZuK8cQ6RC1ZXpNGwvDDqMW15L1iPqIN/T
	PQeK1bZ7JLKra0P45PCnkovRR/l5ltmBPxIhioRaQbuMCo3SsaY9Uv472+dZD+ih7HzIfTqbY0Rj/
	KQFBBWsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzF2-00000004H3l-3Dcf;
	Mon, 30 Nov 2026 11:08:16 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzF0-00000004H32-322G
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:08:16 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6bab10844b5so12991540a12.1
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 03:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036893; cv=none;
        d=google.com; s=arc-20260327;
        b=pmwf+mK4x1dQhQoeNr68JU97NcGWoPJFyJ5SGyzzvyOpqs7a+SIvLrxwk76PVXWbLP
         LnVFB1xBgY9s5WF//B8K/hRoX1DIZPL25UxN6l/9Rudww5YaAIdkpHz9iPusBq12pNcw
         y9CoBJw6Q4uNIHSQeAOORvnzWaGl33TVnNmXLNDt4quYfBls7IVcob/1MLIdYczLuOc6
         /Z4vLmEIbdoo8swds9i5Ml7rUObIsPqOoVi1UWKeNlp5HDr9qj0d+vXg/bEMePl5A/8X
         nHg/rUPiKAFl+18X69dsGhiI4KJ2pGLDAWvaXkr3hq47nbBrTvdMLSm+YOOMOtXCdLWg
         Y6oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        fh=cd9QR6M7yYiIB8/P3Heeq9yaRFO+B5EwOxMQ9hbz678=;
        b=UjLFI4aDo46TP4Z2R7gJKNx6Vy7JxEdfFRGgG2f7g5+JO2zAQO/4hh7XrjzWrZvx24
         1O4ET+fmlBLwo23WkaQVHtisgItpD3g8UyH4I/xdvy5V7MBPwhyr8EWZhqK24HE0PvZw
         HsVf8d/QvhgNf4OdWCJ1FfcZT1I8fPQE5TEKeTVynif+VX+EmH24FArv4bTv1qxLaIYc
         aSSHAz5woaGf83yiVxqHRPa/GCSq8b15O4xt57Q2NJkJzFskFp21aQEiZ9opIuy4/olP
         uu3vPescf32yF3zfFediI2KfGe3YYwfRJE6LxKIrqzArprsPr3yWCGuLyR9K49CTK1kc
         09LA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036893; x=1796641693; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        b=tWT/N2wnjMbouxxKjuejRc/Mw6fnCRktSxVIGZqfed0aowD9jg4h9JCdyCUYDZuN3k
         +k2H9wKAR5z0dI5vQgoTzYGmL2Zi9y/1Y+ruZuDyuBkZd09Dy2OyZaL4xI3n70nIY70W
         ey60a6Oili+QXn+zaoP4Tfcn/F4xF7R6Dsalf+lXb5kV+Wx8FHRbQFhXNmEvzGhQTQNC
         n6tFTBcMWtK10Yr4tpxfgvVZl1nPBseNA1ziX6dsD8NepAu2/wSiHBYzEMf1an3UT9Rj
         S8KzcSe0+v7o6REWDoD8OwEiLpifVn/d9bN7X5Oc373HmnhSqiuSciwdduzRusxn9uN6
         nMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036893; x=1796641693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        b=uknqfwIf0vMMgoQPA6cx5Vm2rsF+XQ6V+cPFBfIVlpAjx6TJhxzioxgzLoUHhUgv27
         JDn4pbxwFgRqAT3MpszigQ9lhz5jpxKW6PN9nzkmYNJ8iuOsni/oXxFuWzXqfpCmICFV
         DcyoBicU8pRbKojlhAdejeX1rgMAmDzOZHuFOu+49HPHZ5+oE59gL8n7k6kJi1mZPbit
         c4VNFR57ILeDTE+V2bCSAXXy9/eNdSTF22eQSrlWUg9S3Oy/d2hZ9w2Q4D0JrCtGDGwb
         PVuePGENUCtU5R4VfgtxpYlU6K6p9xXLiYVbHCG+Jh9szuPnUn5sAFRNVTf2jrwNh7kU
         uDxg==
X-Gm-Message-State: APuU4Z+DmJBE2ZsF+eAcmUFCZc+yH3pVGIUE1Yb6+UwPp6ncnkUrGjWw
	B+uZbXSHxOv9UD5JgTD2KcaoXQcgdUHhc5g7bVCoMUrBMthS+xQpoxIxl34BPGTkVl9qXulKZa0
	v5RFjch3g8gJ/ZKXiaARUC3f2zFf+Huw=
X-Gm-Gg: AZFdTZdrjDzfBe7j+4RXS+LjPylhpzG08msOTPRyEfPwGo6ht/b06X510nH271huMiC
	CuLVI4kW1gGRu0+eBrXRPOpTowDNd+1NM3iAc++ALT7T4S8V2StR3++IDYfAU8GVxUHuwtgt69H
	AS1KTAOuklG1DNdKsq1qDqgNP2V0wI5Hx0FYOsZvPCi99Y8RZ+nB1P6i678gMxy4T+sgTvBjgDy
	LEIRtM6Nh6qrp3HbTlAihOQ3ahL+sez6sPtX7AqnZUZfrmopXIOAJZk2e2OJAamWRJcCyd5NOwd
	5WOdrxOxh8DzLlYpbffDcobQPGjUGDTawGEa1UU4tAUlsMoFljsWdw4Ps+bO8nnQKNLtr0rNVaV
	UqUfF+ecJRP91cr7U04TgMeAiwG9hQQSVBIbKzlCQ5pfGhxUJJ4m4ibep4+VQ5CP3TfUdM5CcX2
	tu4laFa+FgX6DOoLM=
X-Received: by 2002:a05:6402:c4cf:10b0:6bb:3e87:10ab with SMTP id
 4fb4d7f45d1cf-6bb3e8714e9mr8311219a12.4.1796036892520; Mon, 30 Nov 2026
 03:08:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130082634.2750846-1-rw@kernel.org> <20261130082634.2750846-11-rw@kernel.org>
In-Reply-To: <20261130082634.2750846-11-rw@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 12:08:00 +0100
X-Gm-Features: Aa3M54rZto2gnoqRGysrmWI8XauZtSGfQlI8C92AqnOwB7EmAzCtN_2SbvxOpZU
Message-ID: <CAOQ4uxjOuypACMNOtaq0BxHxdDexq3ANrG1teSP9qZHTTCZdBw@mail.gmail.com>
Subject: Re: [PATCH 10/10] MAINTAINERS: Add entry for MUSE
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev, 
	netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, 
	edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, 
	miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, 
	upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030814_777196_69AFDCE9 
X-CRM114-Status: GOOD (  15.43  )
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgOToyN+KAr0FNIFJpY2hhcmQgV2VpbmJlcmdlciAoc2ln
bWEgc3RhciBnbWJoKQo8cndAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBGcm9tOiBSaWNoYXJkIFdl
aW5iZXJnZXIgPHJpY2hhcmRAbm9kLmF0Pgo+Cj4gTVVTRSBpcyBhbiBNVEQgZHJpdmVyIHdoaWNo
IHNpdHMgb24gdG9wIG9mIHRoZSBGVVNFIHRyYW5zcG9ydC4gTWFrZQo+IHN1cmUgdGhhdCBib3Ro
IGxpbnV4LW10ZEAgYW5kIGxpbnV4LWZzZGV2ZWxAIGFyZSBDQydlZCBvbiBwYXRjaGVzIHN1Y2gK
PiB0aGF0IE1URCBhbmQgRlVTRSByZWxhdGVkIGFzcGVjdHMgb2YgY2hhbmdlcyBjYW4gYmUgcmV2
aWV3ZWQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBSaWNoYXJkIFdlaW5iZXJnZXIgPHJpY2hhcmRAbm9k
LmF0Pgo+IC0tLQo+ICBNQUlOVEFJTkVSUyB8IDcgKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvTUFJTlRBSU5FUlMgYi9NQUlOVEFJTkVS
Uwo+IGluZGV4IDY2MjZlMDI2ZGVlYS4uMWJiOGM3ZTkwZjk5IDEwMDY0NAo+IC0tLSBhL01BSU5U
QUlORVJTCj4gKysrIGIvTUFJTlRBSU5FUlMKPiBAQCAtMTkxODYsNiArMTkxODYsMTMgQEAgTDog
ICAgIGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmcKPiAgUzogICAgIE1haW50YWluZWQKPiAgRjog
ICAgIGRyaXZlcnMvdXNiL211c2IvCj4KPiArTVVTRTogTVREIElOIFVTRVJTUEFDRSBEUklWRVIK
PiArTTogICAgIFJpY2hhcmQgV2VpbmJlcmdlciA8cmljaGFyZEBub2QuYXQ+Cj4gK0w6ICAgICBs
aW51eC1tdGRAbGlzdHMuaW5mcmFkZWFkLm9yZwo+ICtMOiAgICAgbGludXgtZnNkZXZlbEB2Z2Vy
Lmtlcm5lbC5vcmcKPiArUzogICAgIE1haW50YWluZWQKPiArRjogICAgIGRyaXZlcnMvbXRkL211
c2UuYwo+ICsKClBsZWFzZSBjb25zaWRlciBmb2xsb3dpbmcgdGhlIHN1Yi1zdWItc3lzdGVtIGVu
dHJ5IHBhdHRlcm4KCkZVU0UgRklMRVNZU1RFTSBbTVVTRV0KClRoYW5rcywKQW1pci4KCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBN
VEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
