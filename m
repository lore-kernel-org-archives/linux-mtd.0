Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF6C606A68D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 20:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VU+Urpx3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0lVqF+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tiMDZDFdh9KHCRQtlkrCNdWRQkQqHh74VTznS9pKhXs=; b=VU+Urpx3+aj6X0X3R2vcZl0Uk6
	6rcz76Z8A5M9ePqxJcl1911936UYghsXa12vrI3ghLmKetj5Kcdul9U3sMtYqsV5psZcPx+ShOnLI
	eX90I1Mz0o3drZbB4kjeqYOOOzIBycydulkbxbiUANgK4S4DBWs04aUdI7MSSjMPnqAWDJ/bVcFfD
	XXu4ywwEfO4OBD0kU6nyJPWMg34CFtO0Jukw6+/2AR53yimcAVuTQn4HDkMW1owUxSy1eQIhK9p1n
	d+pbE6M6534jYtcONVICIspqPjCczidZc88g0VCB8fRYxEIyyA/7DdrugXhQw7heyVZ67dnEh/VMs
	R6qYJPmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQc-00000007F7g-0EqL;
	Mon, 07 Dec 2026 20:35:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQZ-00000007F7Q-3qtk
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 20:35:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AECA45325;
	Mon,  7 Dec 2026 20:35:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095B71F00A20;
	Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675715;
	bh=t5YMYmCMsT/neSNkTBpmSFmUM7VpyScGPXEBfc/P+nI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N0lVqF+xrahssr4uGuWAQbmrk6kWi7OXMwVHI5Pu45QPuk5k+WzLy+fyfM9mNlVzQ
	 iP1MpwYMhSenbWaS3I2MgFdMAqdVP3vKPB3X/wGKR+Xu87jX1nJWDmmhrX8ZISIv28
	 UqN2e7X/hJ609s8tcO+AajV/njFe4DV0jjKRtPsOcFvUp32D12LPM2gwNS/r7SjPh/
	 1HOQZpVJSK4wPBAb7p90PK2eiHoK9U4DzumIc6+n1J+5UrfB/hdBGl4t0R7NOkHvH7
	 iXl0h/wQ8YrkkFveNOc62lz/gtCtx5GaJYZy5evO/votw6u1Sj8QbeqqU0bLT+Pl9T
	 514peHC+GYlKg==
Message-ID: <sashiko-outbox-255033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
 <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
Date: Mon, 07 Dec 2026 20:35:14 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IG10ZDog
Tm9uLXN0YW5kYXJkIGZsYXNoLWNvbnRyb2xsZXIgbm9kZW5hbWUgcGF0dGVybgogIGNvbnN0cmFp
bnQKLS0KCmNvbW1pdCA1ZTljZmI2ZGMwNTFmNTE2NjBmYjNlYjhlODJmNjM0OWQ1ZWY2NmMzCkF1
dGhvcjogRmlsIER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+CgpkdC1iaW5kaW5nczog
bXRkOiBEZXNjcmliZSB0aGUgQ29ydGluYSBDUzc1NDIgZmxhc2ggY29udHJvbGxlcgoKVGhpcyBj
b21taXQgYWRkcyBhIERldmljZXRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBDb3J0aW5hIFN5
c3RlbXMKQ1M3NTQyIGZsYXNoIGNvbnRyb2xsZXIsIGNvdmVyaW5nIGl0cyByZWdpc3RlcnMsIGJh
bmtlZCBkYXRhIGFwZXJ0dXJlLApjbG9jaywgaW50ZXJydXB0LCByZXNldCwgYW5kIE5BTkQgY29u
dHJvbGxlciBjaGlsZCBub2RlLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL210ZC9jb3J0aW5hLGNzNzU0Mi1mbGFzaC55YW1sIGIvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL210ZC9jb3J0aW5hLGNzNzU0Mi1mbGFzaC55YW1sCj4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi42MDE1YjVhMjZiMzUzCj4g
LS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9t
dGQvY29ydGluYSxjczc1NDItZmxhc2gueWFtbAo+IEBAIC0wLDAgKzEsMTE0IEBACgpbIC4uLiBd
Cgo+ICtwcm9wZXJ0aWVzOgo+ICsgICRub2RlbmFtZToKPiArICAgIHBhdHRlcm46ICJeZmxhc2gt
Y29udHJvbGxlckBbMC05YS1mXSskIgoKW1NldmVyaXR5OiBMb3ddClNob3VsZCAkbm9kZW5hbWUg
dXNlIHRoZSBzdGFuZGFyZCBtZW1vcnktY29udHJvbGxlciBnZW5lcmljIG5vZGUgbmFtZQppbnN0
ZWFkIG9mIGZsYXNoLWNvbnRyb2xsZXI/CgpObyBvdGhlciBiaW5kaW5nIGluIHRoZSB0cmVlIHVz
ZXMgZmxhc2gtY29udHJvbGxlci4gIEV4aXN0aW5nCm11bHRpLWludGVyZmFjZSBmbGFzaCBjb250
cm9sbGVycyBzdWNoIGFzIGZzbCxpZmMueWFtbCB1c2UKbWVtb3J5LWNvbnRyb2xsZXJAPGFkZHI+
IHBlciB0aGUgRGV2aWNldHJlZSBTcGVjaWZpY2F0aW9uIGdlbmVyaWMgbm9kZQpuYW1lcy4gIENv
bnN0cmFpbmluZyAkbm9kZW5hbWUgdG8gXmZsYXNoLWNvbnRyb2xsZXJAWzAtOWEtZl0rJCByZWpl
Y3RzCkRUUyBub2RlcyB1c2luZyB0aGUgc3RhbmRhcmQgbmFtZSwgYW5kIHRoZSBleGFtcGxlIG5v
ZGUgd291bGQgbmVlZCB0bwptYXRjaCBhcyB3ZWxsLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNy1iNC1jczc1NDItbmFuZC12
MTEtMC03NTg2NjZmNzMyY2FAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
