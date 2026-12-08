Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AA5606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 11:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1kj/AdL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DYTG3bx1jMIeQjwpWTQ+EVh103krvyVAqRkk5JBgXvs=; b=U1kj/AdLd9eSD0V9+ZzAhbfCur
	Nb8vgSAehmlHCM6HPuiZDtz1DMLd/Z0GNCho4EencpsrzJjNMM9GdjPyJW7MocMV/hreBLP0P1ytj
	eCMAPyzBF+QtjeTgOXIfm0sgH0zqMQASuq3U5I42JdRAb6lUsfEGkoyusPk3tEG9pD2ZufR40n1FN
	aDiwgcNZpDFIO1GL0LCh34kOJnFwQkQFPtlkcr5SgxMF/ZXwBqx9KyBRTfVbOQ7hNMr/QA3Fw7Zna
	/eD00xsFGQXlH5b2/ISGitacdV6XXfURJhuySD+yiFgNToSnEPig0VbWIUad2B3m4fApGrhYw2U3+
	ACOcX6bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatYf-00000008sIZ-2dh7;
	Tue, 08 Dec 2026 11:40:33 +0000
Received: from aposti.net ([185.119.170.32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatYY-00000008sHl-2lxZ
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 11:40:32 +0000
Message-ID: <27551aa48fc3118921d91a1ca00cf552f1b521c6.camel@crapouillou.net>
Subject: Re: [PATCH 02/10] mtd: rawnand: ingenic: Return corrected bitflip
 count in jz4725b_correct()
From: Paul Cercueil <paul@crapouillou.net>
To: Lee Jones <lee@kernel.org>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger
 <richard@nod.at>, Vignesh Raghavendra	 <vigneshr@ti.com>,
 linux-mips@vger.kernel.org, linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 12:40:20 +0100
In-Reply-To: <20261207133948.3527519-3-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
	 <20261207133948.3527519-3-lee@kernel.org>
Autocrypt: addr=paul@crapouillou.net; prefer-encrypt=mutual;
 keydata=mQENBF0KhcEBCADkfmrzdTOp/gFOMQX0QwKE2WgeCJiHPWkpEuPH81/HB2dpjPZNW03ZM
 LQfECbbaEkdbN4YnPfXgcc1uBe5mwOAPV1MBlaZcEt4M67iYQwSNrP7maPS3IaQJ18ES8JJ5Uf5Uz
 FZaUawgH+oipYGW+v31cX6L3k+dGsPRM0Pyo0sQt52fsopNPZ9iag0iY7dGNuKenaEqkYNjwEgTtN
 z8dt6s3hMpHIKZFL3OhAGi88wF/21isv0zkF4J0wlf9gYUTEEY3Eulx80PTVqGIcHZzfavlWIdzhe
 +rxHTDGVwseR2Y1WjgFGQ2F+vXetAB8NEeygXee+i9nY5qt9c07m8mzjABEBAAG0JFBhdWwgQ2VyY
 3VlaWwgPHBhdWxAY3JhcG91aWxsb3UubmV0PokBTgQTAQoAOBYhBNdHYd8OeCBwpMuVxnPua9InSr
 1BBQJdCoXBAhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEHPua9InSr1BgvIH/0kLyrI3V0f
 33a6D3BJwc1grbygPVYGuC5l5eMnAI+rDmLR19E2yvibRpgUc87NmPEQPpbbtAZt8On/2WZoE5OIP
 dlId/AHNpdgAtGXo0ZX4LGeVPjxjdkbrKVHxbcdcnY+zzaFglpbVSvp76pxqgVg8PgxkAAeeJV+ET
 4t0823Gz2HzCL/6JZhvKAEtHVulOWoBh368SYdolp1TSfORWmHzvQiCCCA+j0cMkYVGzIQzEQhX7U
 rf9N/nhU5/SGLFEi9DcBfXoGzhyQyLXflhJtKm3XGB1K/pPulbKaPcKAl6rIDWPuFpHkSbmZ9r4KF
 lBwgAhlGy6nqP7O3u7q23hRU=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_034031_651887_EB61B34D 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTGVlLAoKTGUgbHVuZGkgMDcgZMOpY2VtYnJlIDIwMjYgw6AgMTM6MzggKzAwMDAsIExlZSBK
b25lcyBhIMOpY3JpdMKgOgo+IEFmdGVyIGNvcnJlY3RpbmcgYml0ZmxpcHMgaW4gano0NzI1Yl9j
b3JyZWN0KCksIHJldCBzdGlsbCBob2xkcyB0aGUgMAo+IHJldHVybmVkIGJ5IGp6NDcyNWJfYmNo
X3dhaXRfY29tcGxldGUoKSwgc28gdGhlIGZ1bmN0aW9uIGFsd2F5cwo+IHJldHVybnMKPiAwIGlu
c3RlYWQgb2YgdGhlIG51bWJlciBvZiBjb3JyZWN0ZWQgYml0ZmxpcHMuwqAgVGhpcyBwcmV2ZW50
cyB0aGUgTVRECj4gY29yZSBhbmQgVUJJIGZyb20gdHJhY2tpbmcgY29ycmVjdGVkIGJpdGZsaXBz
IGFuZCBzY3J1YmJpbmcgZGVncmFkaW5nCj4gYmxvY2tzLgo+IAo+IEFzc2lnbiByZXQgPSBlcnJv
cnMgYWZ0ZXIgY29tcGxldGluZyB0aGUgY29ycmVjdGlvbiBsb29wLCBtYXRjaGluZwo+IGp6NDc4
MF9jb3JyZWN0KCkuCj4gCj4gRml4ZXM6IDNlNmFjMmFkOTBiMyAoIm10ZDogcmF3bmFuZDogaW5n
ZW5pYzogQWRkIHN1cHBvcnQgZm9yIHRoZQo+IEpaNDcyNUIiKQo+IENsb3NlczoKPiBodHRwczov
L3Nhc2hpa28uZGV2LyMvYnVnL2xpbnV4LTVkYzI4MDhmLWZkZTgtNDljNi1iYjlkLWM0YTU2NjFl
YzExZQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogTGVlIEpv
bmVzIDxsZWVAa2VybmVsLm9yZz4KClJldmlld2VkLWJ5OiBQYXVsIENlcmN1ZWlsIDxwYXVsQGNy
YXBvdWlsbG91Lm5ldD4KCkNoZWVycywKLVBhdWwKCj4gLS0tCj4gwqBkcml2ZXJzL210ZC9uYW5k
L3Jhdy9pbmdlbmljL2p6NDcyNWJfYmNoLmMgfCAyICsrCj4gwqAxIGZpbGUgY2hhbmdlZCwgMiBp
bnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2luZ2Vu
aWMvano0NzI1Yl9iY2guYwo+IGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvaW5nZW5pYy9qejQ3MjVi
X2JjaC5jCj4gaW5kZXggN2UwZTRjOWM0M2IwLi5kOGExMzA1NDI2ZTIgMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9tdGQvbmFuZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5jCj4gKysrIGIvZHJpdmVy
cy9tdGQvbmFuZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5jCj4gQEAgLTI2Niw2ICsyNjYsOCBA
QCBzdGF0aWMgaW50IGp6NDcyNWJfY29ycmVjdChzdHJ1Y3QgaW5nZW5pY19lY2MKPiAqYmNoLAo+
IMKgCQlidWZbKGJpdCA+PiAzKV0gXj0gQklUKGJpdCAmIDB4Nyk7Cj4gwqAJfQo+IMKgCj4gKwly
ZXQgPSBlcnJvcnM7Cj4gKwo+IMKgb3V0Ogo+IMKgCWp6NDcyNWJfYmNoX2Rpc2FibGUoYmNoKTsK
PiDCoAltdXRleF91bmxvY2soJmJjaC0+bG9jayk7CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGlu
ZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
bXRkLwo=
