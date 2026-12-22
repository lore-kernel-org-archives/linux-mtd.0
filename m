Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241EE606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 20:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xpAsDgi9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCtY+3LF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ErKLFT7blMxkb2cMSbKO4qrNvt/Ig3cKgZaDmkrAtQ0=; b=xpAsDgi9bw1ADD+dFyEc4w1vw2
	Ml4P8PuhQsi0cYlBC3BywBnXVWYEgYmVXKCbPrp6FRTKHjNe9mMlQXCfSQjlyg1CPEj8zqPNSb3h2
	nMMIx8zIv4EWxm4jQ+9G8YKMTMd2MTokv4COpU382ETRnFKdCCu416qPMI7CS2CXUo7qE70WxulPi
	njpthpaWKvcrMXh2yn7ZDZxWL+6gFqWA+hnPNrZlnn4TvMHolmZC16WqU1Czm1ETmP9seThRFi+rb
	KbgLIksxkTp5e8VlJCr0r21voYQ8B5WhBwFQTJSPa2HfOk/u51nhZJILvZKxnPXgh4zO9sECwNHey
	Shx8BUUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6he-0000000BWfU-3oOU;
	Tue, 22 Dec 2026 20:43:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6he-0000000BWer-0IUI
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 20:43:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE64842D92;
	Tue, 22 Dec 2026 20:43:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9361F000DA;
	Tue, 22 Dec 2026 20:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972201;
	bh=6JsbaTm0e/3vEgzwobhTf9SJbMV/JcDI/TnKXMhZIHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCtY+3LF6k9juCYr3RNJTRVK5TN7WF3pqulMeaRElFG5X1+m1qSV6KXPDKlYsjb5/
	 v6OU4caIsUO9dXBhlPVSWBbd8J6MSBJFz8z0bjqL96y13k6pShAdB8+aMl3yChfu9i
	 g+rVDZk9GxDFpPlzHJGUV8d+pkdzViYMPQgWIVRuHtfpN1azFylBR/enVvbTiHQ0F+
	 z2HKr1+wegQxVT86yBJDdevnfRazL2Twe+jMUPpny/pgcQMq1hpH32g1+gV53290e8
	 TpPo0MH0dRuhzNBxUvEmLvVdosg8RbHsMhyn5gM3hSXSyggYaWliU7NepF/TzshnKp
	 xzAHQ1rfl3ICg==
Message-ID: <sashiko-outbox-284956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/19] spi: parse spi-max-post-config-frequency-hz
 into post_config_max_speed_hz
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-4-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-4-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:43:20 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gc3BpOiBfX3NwaV9zZXR1cCgp
IGFjY2VwdHMgcG9zdC1jb25maWcgc3BlZWQgd2hlbiBtYXhfc3BlZWRfaHoKICBpcyB6ZXJvCi0t
Cgpjb21taXQgZWU2NmRjYmQ1Nzg4MzhiNDk2YjAwMjJjY2VmOTc4YzgzYWY3MzU5OQpBdXRob3I6
IFNhbnRob3NoIEt1bWFyIEsgPHMtazZAdGkuY29tPgoKc3BpOiBwYXJzZSBzcGktbWF4LXBvc3Qt
Y29uZmlnLWZyZXF1ZW5jeS1oeiBpbnRvIHBvc3RfY29uZmlnX21heF9zcGVlZF9oegoKVGhpcyBj
b21taXQgYWRkcyBwb3N0X2NvbmZpZ19tYXhfc3BlZWRfaHogdG8gc3RydWN0IHNwaV9kZXZpY2Us
IHBhcnNlcyBpdApmcm9tIHRoZSBzcGktbWF4LXBvc3QtY29uZmlnLWZyZXF1ZW5jeS1oeiBwcm9w
ZXJ0eSBpbiBfX3NwaV9hZGRfZGV2aWNlKCksCmFuZCBjYXBzIGFuZCB2YWxpZGF0ZXMgaXQgZHVy
aW5nIGluaXRpYWwgX19zcGlfc2V0dXAoKS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvc3BpL3Nw
aS5jIGIvZHJpdmVycy9zcGkvc3BpLmMKPiBpbmRleCAxOThjZDgxNzE1MjM5Li4xNzcwNGJmN2E4
ZWNjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvc3BpL3NwaS5jCj4gKysrIGIvZHJpdmVycy9zcGkv
c3BpLmMKClsgLi4uIF0KCj4gQEAgLTQ0MzIsNiArNDQzNCwyMCBAQCBzdGF0aWMgaW50IF9fc3Bp
X3NldHVwKHN0cnVjdCBzcGlfZGV2aWNlICpzcGksIGJvb2wgaW5pdGlhbF9zZXR1cCkKPiAgCSAg
ICAgc3BpLT5tYXhfc3BlZWRfaHogPiBzcGktPmNvbnRyb2xsZXItPm1heF9zcGVlZF9oeikpCj4g
IAkJc3BpLT5tYXhfc3BlZWRfaHogPSBzcGktPmNvbnRyb2xsZXItPm1heF9zcGVlZF9oejsKPiAg
Cj4gKwlpZiAoaW5pdGlhbF9zZXR1cCAmJiBzcGktPnBvc3RfY29uZmlnX21heF9zcGVlZF9oeikg
ewo+ICsJCXNwaS0+cG9zdF9jb25maWdfbWF4X3NwZWVkX2h6ID0KPiArCQkJbWluX25vdF96ZXJv
KHNwaS0+cG9zdF9jb25maWdfbWF4X3NwZWVkX2h6LAo+ICsJCQkJICAgICBzcGktPmNvbnRyb2xs
ZXItPm1heF9zcGVlZF9oeik7Cj4gKwo+ICsJCS8qIEEgcG9zdC1jb25maWcgcmF0ZSBpcyBvbmx5
IG1lYW5pbmdmdWwgYWJvdmUgdGhlIGJhc2UgcmF0ZSAqLwo+ICsJCWlmIChzcGktPnBvc3RfY29u
ZmlnX21heF9zcGVlZF9oeiA8PSBzcGktPm1heF9zcGVlZF9oeikgewo+ICsJCQlkZXZfd2Fybigm
c3BpLT5kZXYsCj4gKwkJCQkgInNldHVwOiBwb3N0LWNvbmZpZyBzcGVlZCAldSBIeiBub3QgYWJv
dmUgbWF4IHNwZWVkICV1IEh6LCBpZ25vcmluZ1xuIiwKPiArCQkJCSBzcGktPnBvc3RfY29uZmln
X21heF9zcGVlZF9oeiwgc3BpLT5tYXhfc3BlZWRfaHopOwo+ICsJCQlzcGktPnBvc3RfY29uZmln
X21heF9zcGVlZF9oeiA9IDA7Cj4gKwkJfQo+ICsJfQo+ICsKPiAgCW11dGV4X2xvY2soJnNwaS0+
Y29udHJvbGxlci0+aW9fbXV0ZXgpOwo+ICAKPiAgCWlmIChzcGktPmNvbnRyb2xsZXItPnNldHVw
KSB7CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoaXMgbGVhdmUgc3BpLT5wb3N0X2NvbmZpZ19tYXhf
c3BlZWRfaHogc2V0IHdoZW4gbm8gYmFzZQpzcGktPm1heF9zcGVlZF9oeiBpcyBjb25maWd1cmVk
PwoKV2hlbiBzcGktbWF4LWZyZXF1ZW5jeSBpcyBhYnNlbnQgKGxlYXZpbmcgc3BpLT5tYXhfc3Bl
ZWRfaHogPT0gMCkgb24gYQpjb250cm9sbGVyIHRoYXQgbGVhdmVzIGNvbnRyb2xsZXItPm1heF9z
cGVlZF9oeiA9PSAwLCBtaW5fbm90X3plcm8oKQpwcmVzZXJ2ZXMgc3BpLT5wb3N0X2NvbmZpZ19t
YXhfc3BlZWRfaHogYW5kIHRoZSA8PSAwIGNoZWNrIGRvZXMgbm90IGZpcmUuCgpBbHNvLCBiZWNh
dXNlIHRoaXMgcnVucyBiZWZvcmUgc3BpLT5jb250cm9sbGVyLT5zZXR1cCgpLCBjb250cm9sbGVy
cyB0aGF0CnNldCBzcGktPm1heF9zcGVlZF9oeiBpbnNpZGUgLT5zZXR1cCgpIChzdWNoIGFzIG10
a19ub3Jfc2V0dXAoKSkgY2FuIHJhaXNlCnNwaS0+bWF4X3NwZWVkX2h6IGF0IG9yIGFib3ZlIHNw
aS0+cG9zdF9jb25maWdfbWF4X3NwZWVkX2h6LCBsZWF2aW5nIGl0Cm5vbi16ZXJvIGRlc3BpdGUg
bm90IGV4Y2VlZGluZyBtYXhfc3BlZWRfaHouCgpDaGVja2luZyAhc3BpLT5tYXhfc3BlZWRfaHog
aGVyZSwgb3IgdmFsaWRhdGluZyBhZnRlcgpzcGktPmNvbnRyb2xsZXItPnNldHVwKCksIHdvdWxk
IGhhbmRsZSBib3RoIGNhc2VzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMjIwMzEyNi42NDg5MzAtMS1zLWs2QHRpLmNvbT9w
YXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
