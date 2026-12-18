Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79AA606A333
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GilhaE7a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px93QVwu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ppUrjtwneNSNq6hVLH5rM5VoWgMIYteFdE37bSi1kxk=; b=GilhaE7aAloAxlHJksyZJoGzSk
	k2C3J0grREY994N2IrcMpi6fEyRpDiah8N240suxC2QFiwu77Q9jY2D4tUFLll1YjUDY7CgUVKFhH
	LXhHKiYEfMt7w0OFO5pCPggg8m04QrbWGuVx5j8TJfKCOhRz43soVrvfyzKVZYQ73qXEVqs5lMXcL
	VLaPH9Ktd2uAH27f92Vlw5FoXlfKeJLPgU7GqbQ5Y4rXq+o9a8P289tbM2wyEmm54qafxq3YzMBn6
	DxIrapOpHkIsHAxhAuk9LyfWg5x2FmqYDQQNu3lYNKSRCvXpANIFKO6f0INJFvC09up1gfRBJ5TeB
	V5Hs24HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV7u-000000021kp-2AHY;
	Fri, 18 Dec 2026 10:23:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV7s-000000021kI-1fCO
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:23:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F75643231;
	Fri, 18 Dec 2026 10:23:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050FB1F000D9;
	Fri, 18 Dec 2026 10:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589427;
	bh=vwQKIEdg0EHE5A5qd7S2b+mopbYhu/fhyFtzIBSNAkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Px93QVwu925Ii5ANbvGWB9gsM6AylvhgpzxhDTAQpTB7bb4C9JGH26cxvdcEM3U/R
	 8N/YIwSV/dBV2Adq9l0Hf9PYFp4z0xWXJ5e065HZxUXVmaPZoYZhd3DMxIMv5YAcpe
	 hsza/jlWslZH5xkSnfegnR03UVDtz0xIIuMi/t+anIztGF/AQvzBvAlJg69cR/f96B
	 pzQjCrVy2yox6sKxDdth6jmL+hNkhLMJwSMpIVUWuQCCoWds+HG/J+cs1aQX9ryRSa
	 C+1ZA4EeildsL/HpI3DQJVWOslwukrQmimU/Yy6gI5Ip04Uy07yatPZ+JifGx/j5qG
	 PnXAF9oImPmng==
Message-ID: <sashiko-outbox-277300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] mtd: spi-nor: sfdp: keep the multi-chip dice
 when the SCCR map comes later
To: "Eric Yun Lin Chiang" <ericyunlinchiang@gmail.com>, pratyush@kernel.org, mwalle@kernel.org
Cc: richard@nod.at, linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com, vigneshr@ti.com, tudor.ambarus@linaro.org, Takahiro.Kuwano@infineon.com
In-Reply-To: <20261218-b4-spinor-dice-v3-v3-1-4d2893a62235@gmail.com>
References: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
 <20261218-b4-spinor-dice-v3-v3-1-4d2893a62235@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:23:46 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGktbm9yOiBGaXhl
cyB0cmFpbGVyIGNpdGVzIHdyb25nIGNvbW1pdCBmb3IKICBzcGlfbm9yX3BhcnNlX3NjY3IoKQot
LQoKY29tbWl0IDYxZjZkMTA2N2RhOTRmZDVhNzliZWRlNGU5ODI4Zjc4NjQ2MzVmMmQKQXV0aG9y
OiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5nQGdtYWlsLmNvbT4KCj4gbXRk
OiBzcGktbm9yOiBzZmRwOiBrZWVwIHRoZSBtdWx0aS1jaGlwIGRpY2Ugd2hlbiB0aGUgU0NDUiBt
YXAgY29tZXMgbGF0ZXIKPgo+IHNwaV9ub3JfcGFyc2Vfc2Njcl9tYygpIHJlc2l6ZXMgcGFyYW1z
LT52cmVnX29mZnNldCB0byBvbmUgZW50cnkgcGVyIGRpZQo+IGFuZCBmaWxscyBlbnRyaWVzIDEg
dG8gbl9kaWNlIC0gMS4gRW50cnkgMCwgdGhlIGRpZSAwIG9mZnNldCwgY29tZXMgZnJvbQo+IHNw
aV9ub3JfcGFyc2Vfc2NjcigpLiBUaGUgcGFyYW1ldGVyIGhlYWRlcnMgY2FuIGNvbWUgaW4gYW55
IG9yZGVyLiBXaGVuCj4gdGhlIG11bHRpLWNoaXAgbWFwIGlzIGxpc3RlZCBiZWZvcmUgdGhlIFND
Q1IgbWFwLCBzcGlfbm9yX3BhcnNlX3NjY3IoKQo+IGxhdGVyIHJlc2V0cyBuX2RpY2UgdG8gMSBh
bmQgdGhlIG9mZnNldHMgb2YgdGhlIG90aGVyIGRpY2UgYXJlIGxvc3QuCj4KPiBTZXQgbl9kaWNl
IHRvIDEgaW4gc3BpX25vcl9wYXJzZV9zY2NyKCkgb25seSB3aGVuIGl0IGFsbG9jYXRlcwo+IHZy
ZWdfb2Zmc2V0LCBzbyB0aGUgZGljZSBvZiBhIG11bHRpLWNoaXAgbWFwIHBhcnNlZCBlYXJsaWVy
IGFyZSBrZXB0Lgo+Cj4gQSBtdWx0aS1jaGlwIG1hcCB3aXRob3V0IGEgdXNhYmxlIFNDQ1IgbWFw
IGlzIGxlZnQgYXMgaXM6IFRha2FoaXJvIG5vdGVkCj4gdGhhdCB0aGUgU3BhbnNpb24gcGFydHMg
dGhhdCByZWx5IG9uIHZyZWdfb2Zmc2V0IGhhdmUgYSB1c2FibGUgU0NDUiBtYXAuCj4KPiBGb3Vu
ZCBhbmQgdGVzdGVkIHdpdGggYW4gQUkgY29kaW5nIGFzc2lzdGFudCAoQ2xhdWRlKTsgdGhlIGZp
eAo+IChzZXR0aW5nIG5fZGljZSBvbmx5IHdoZW4gdnJlZ19vZmZzZXQgaXMgYWxsb2NhdGVkKSB3
YXMgc3VnZ2VzdGVkIGJ5Cj4gVGFrYWhpcm8gS3V3YW5vLiBSZXZpZXdlZCBhbmQgc3VibWl0dGVk
IGJ5IHRoZSBhdXRob3IuCj4KPiBGaXhlczogN2FiOGI4MTA3NTdhICgibXRkOiBzcGktbm9yOiBz
ZmRwOiBBZGQgc3VwcG9ydCBmb3IgU0NDUiBtYXAgZm9yIG11bHRpLWNoaXAgZGV2aWNlIikKPiBT
dWdnZXN0ZWQtYnk6IFRha2FoaXJvIEt1d2FubyA8VGFrYWhpcm8uS3V3YW5vQGluZmluZW9uLmNv
bT4KPiBTaWduZWQtb2ZmLWJ5OiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5n
QGdtYWlsLmNvbT4KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIEZpeGVzIHRhZyBwb2ludCB0
byA3MDZmZDAwZGEwMzEgKCJtdGQ6IHNwaS1ub3I6IEV4dHJhY3QKdm9sYXRpbGUgcmVnaXN0ZXIg
b2Zmc2V0IGZyb20gU0NDUiBtYXAiKSBpbnN0ZWFkPwoKN2FiOGI4MTA3NTdhICgibXRkOiBzcGkt
bm9yOiBzZmRwOiBBZGQgc3VwcG9ydCBmb3IgU0NDUiBtYXAgZm9yCm11bHRpLWNoaXAgZGV2aWNl
Iikgb25seSBhZGRlZCBzcGlfbm9yX3BhcnNlX3NjY3JfbWMoKSB3aXRob3V0IHRvdWNoaW5nCnNw
aV9ub3JfcGFyc2Vfc2NjcigpLiAgVGhlIHVuY29uZGl0aW9uYWwgcGFyYW1zLT5uX2RpY2UgPSAx
IGFzc2lnbm1lbnQKb3V0c2lkZSB0aGUgaWYgKCFwYXJhbXMtPnZyZWdfb2Zmc2V0KSBibG9jayB3
YXMgaW50cm9kdWNlZCBpbiB0aGUgcGFyZW50CmNvbW1pdDoKCiAgRml4ZXM6IDcwNmZkMDBkYTAz
MSAoIm10ZDogc3BpLW5vcjogRXh0cmFjdCB2b2xhdGlsZSByZWdpc3RlciBvZmZzZXQgZnJvbSBT
Q0NSIG1hcCIpCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMjE4LWI0LXNwaW5vci1kaWNlLXYzLXYzLTAtNGQyODkzYTYyMjM1QGdt
YWlsLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
