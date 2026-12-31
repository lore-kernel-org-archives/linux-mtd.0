Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D78606A31F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PfQDteSm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9+/38wT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hnrunhnqp4dqbiGpu6bdG0q3QEthsno95CexJNOoQQE=; b=PfQDteSmWGvYNopRDbBxjcm3mH
	vUIO3E++n6LBk3aXK2XmPSwe8XM5b9tr0m7djC57nS4iGO1ouYoI3RxTogHzee+BPXDMwXHGj0YzO
	AdxIjvkj7wCRkxUM9dRNvib7OE9IwBr6QzZbv9hOPH+Ea3A/1pb6OwGN0t9ve2NOcPWmrreBBtB75
	lIPE/2NTb96aKchIplDJdKEkvhW4yQqHC3IieStzlBKvvIdNHFOBpknThLj9S9N0VVnkQmRx5Wvfc
	KzXjkCFfuRCVuW+35jcoWjgvdvht6QN6HPgr6Gj7oO/eJs4586boLm0U6oyEejHES8UQcJfZbyioE
	M7/nKB0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7zn-00000006squ-2Bab;
	Thu, 31 Dec 2026 04:42:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7zm-00000006sqn-0FG6
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:42:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F64B44284;
	Thu, 31 Dec 2026 04:42:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FD21F000DD;
	Thu, 31 Dec 2026 04:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692153;
	bh=jFwsqzDQEKNQK3fRowTNT+1RBl+zxJ257HoZCdbvk+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9+/38wTnowC6Lp4l/KVG5nqrGea+Jg6tBnSZ1UzJFnmbnbwO1U/4KFlZ3VGE3zZn
	 SOW8qepi8GpUnLfIirsmopt4dG8AtXhdmix/gqPrgP8FL8EOHaJKUFVNlP4UIsAwgL
	 ebzEYKcsJL8LJLFpuK3BcDy0voSIc/Y0933j5Bo8qWjbIs5KgxUu0xBaL85SLI9/oq
	 8gOfdv+CNuutoXUx7tT0Lzp2wEw0cLT9q2rIyRJodHP4WZICdOH8N4PqfnQroWq2ub
	 MS3j5AfPYD8obErYSwHeRyp64Nt+A3cJyhM/ktDSK6ngS0pxm8bwJn4ic7w9DfTcqN
	 7Ry0k3/s9I2sg==
Message-ID: <sashiko-outbox-293585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 12/19] spi: cadence-quadspi: enable PHY for direct
 reads
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-13-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-13-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 04:42:31 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gc3BpOiBjYWRlbmNlLXF1
YWRzcGk6IFBIWSBkaXJlY3QgcmVhZHMgb21pdCBLMyBVRE1BIDY0IEtpQgogIGFuZCBidWYgYWxp
Z25tZW50Ci0tCgpjb21taXQgNTNkODgxZGMzNWFjMGYzYmY2YWQ1OGJmOTFhMzVmYzBkMTM0Njhl
MApBdXRob3I6IFNhbnRob3NoIEt1bWFyIEsgPHMtazZAdGkuY29tPgoKc3BpOiBjYWRlbmNlLXF1
YWRzcGk6IGVuYWJsZSBQSFkgZm9yIGRpcmVjdCByZWFkcwoKVGhpcyBjb21taXQgYWRkcyBQSFkt
YXNzaXN0ZWQgZGlyZWN0LW1vZGUgRE1BIHJlYWRzIHRvIHRoZSBDYWRlbmNlIFFTUEkKZHJpdmVy
LCB0b2dnbGluZyBQSFkgcmVhZCBjb25maWd1cmF0aW9uIGFyb3VuZCBlbGlnaWJsZSB0cmFuc2Zl
cnMgYW5kCmZhbGxpbmcgYmFjayB0byB0aGUgYmFzZSBjbG9jayByYXRlIHdoZW4gUEhZIGNhbm5v
dCBiZSB1c2VkLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9zcGkvc3BpLWNhZGVuY2UtcXVhZHNw
aS5jIGIvZHJpdmVycy9zcGkvc3BpLWNhZGVuY2UtcXVhZHNwaS5jCj4gaW5kZXggOWEzMjM4NGZm
ZDg4OC4uNzg3MjI0ZDFlZTg4YiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3NwaS9zcGktY2FkZW5j
ZS1xdWFkc3BpLmMKPiArKysgYi9kcml2ZXJzL3NwaS9zcGktY2FkZW5jZS1xdWFkc3BpLmMKClsg
Li4uIF0KCj4gQEAgLTE1OTgsMTQgKzE3MjAsNDcgQEAgc3RhdGljIGludCBjcXNwaV9kaXJlY3Rf
cmVhZF9kbWEoc3RydWN0IGNxc3BpX2ZsYXNoX3BkYXRhICpmX3BkYXRhLCB1X2NoYXIgKmJ1ZiwK
PiAgCXJldHVybiByZXQ7Cj4gIH0KPiAgCj4gK3N0YXRpYyBib29sIGNxc3BpX3VzZV9kaXJlY3Rf
cmVhZChjb25zdCBzdHJ1Y3QgY3FzcGlfc3QgKmNxc3BpLCBsb2ZmX3QgZnJvbSwKPiArCQkJCSAg
c2l6ZV90IGxlbikKPiArewo+ICsJcmV0dXJuIChjcXNwaS0+dXNlX2RpcmVjdF9tb2RlICYmICgo
ZnJvbSArIGxlbikgPD0gY3FzcGktPmFoYl9zaXplKSkgfHwKPiArCSAgICAgICAoY3FzcGktPmRk
YXRhICYmIGNxc3BpLT5kZGF0YS0+cXVpcmtzICYgQ1FTUElfTk9fSU5ESVJFQ1RfTU9ERSk7Cj4g
K30KPiArCj4gKy8qIFBIWSByZWFkcyBuZWVkIGEgZGlyZWN0LW1vZGUgRE1BIHRyYW5zZmVyIHdp
dGggMTYtYnl0ZSBhbGlnbmVkIGJvdW5kcyAqLwo+ICtzdGF0aWMgYm9vbCBjcXNwaV9waHlfcmVh
ZF9wb3NzaWJsZShjb25zdCBzdHJ1Y3QgY3FzcGlfc3QgKmNxc3BpLCBsb2ZmX3QgZnJvbSwKPiAr
CQkJCSAgICBzaXplX3QgbGVuKQo+ICt7Cj4gKwlyZXR1cm4gY3FzcGlfdXNlX2RpcmVjdF9yZWFk
KGNxc3BpLCBmcm9tLCBsZW4pICYmIGNxc3BpLT5yeF9jaGFuICYmCj4gKwkgICAgICAgbGVuID49
IENRU1BJX1BIWV9NSU5fRElSRUNUX1JFQURfTEVOICYmCj4gKwkgICAgICAgSVNfQUxJR05FRChm
cm9tLCAxNikgJiYgSVNfQUxJR05FRChmcm9tICsgbGVuLCAxNik7Cj4gK30KCltTZXZlcml0eTog
TWVkaXVtXQpDYW4gYSBQSFkgZGlyZWN0IHJlYWQgb2YgNjQgS2lCIG9yIG1vcmUsIG9yIGludG8g
YW4gdW5hbGlnbmVkIGRlc3RpbmF0aW9uCmJ1ZmZlciwgYnJlYWsgdGhlIDE2LWJ5dGUgYWxpZ25t
ZW50IGFuZCAzMi1ieXRlIG1pbmltdW0tbGVuZ3RoIGNvbnN0cmFpbnRzCm9uY2UgSzMgVURNQSBz
cGxpdHMgdGhlIHRyYW5zZmVyPwoKY3FzcGlfbWVtX29wcyBoYXMgbm8gYWRqdXN0X29wX3NpemUg
b3IgZGlybWFwX3JlYWQsIHNvIG10ZGNoYXJfcmVhZCgpIC0+CnNwaV9ub3JfcmVhZCgpIHBhc3Nl
cyBsZW4gPj0gU1pfNjRLIGRpcmVjdGx5IHRvIGRtYWVuZ2luZV9wcmVwX2RtYV9tZW1jcHkoKS4K
dWRtYV9wcmVwX2RtYV9tZW1jcHkoKSB0aGVuIGNhbGxzIHVkbWFfZ2V0X3RyX2NvdW50ZXJzKGxl
biwgX19mZnMoc3JjIHwgZGVzdCksCi4uLiksIHdoaWNoIGNsYW1wcyBhbGlnbm1lbnQgdG8gYXQg
bW9zdCA4IGJ5dGVzIChvciAxIGJ5dGUgaWYgYnVmIGlzIG9kZCk6Cgpkcml2ZXJzL2RtYS90aS9r
My11ZG1hLmM6dWRtYV9nZXRfdHJfY291bnRlcnMoKSB7CgkuLi4KCWlmIChhbGlnbl90byA+IDMp
CgkJYWxpZ25fdG8gPSAzOwoKcmVhbGlnbjoKCSp0cjBfY250MCA9IFNaXzY0SyAtIEJJVChhbGln
bl90byk7CgkuLi4KCSp0cjBfY250MSA9IGxlbiAvICp0cjBfY250MDsKCSp0cjFfY250MCA9IGxl
biAlICp0cjBfY250MDsKfQoKQSA2NCBLaUIgYWxpZ25lZCByZWFkIGJlY29tZXMgYSA2NTUyOC1i
eXRlIFRSIGVuZGluZyBhdCBzcmMgKyAweGZmZjggYW5kIGFuCjgtYnl0ZSB0cmFpbGluZyBUUiAo
b3IgNjU1MzUgYnl0ZXMgcGx1cyBhIDEtYnl0ZSBvZGQtb2Zmc2V0IFRSIHdoZW4gYnVmIGlzCm9k
ZC1hbGlnbmVkKS4gIE9uIERNQV9UWVBFX1VETUEgU29DcyB1c2luZyB0aSxhbTY1NC1vc3BpIChz
dWNoIGFzIEFNNjU0IGFuZApKNzIxRSksIHVkbWFfcHJlcF9kbWFfbWVtY3B5KCkgYWxzbyBzZXRz
IENQUEk1X1RSX0NTRl9FT0xfSUNOVDAgb24gYm90aCBUUnMuCgpUaG9zZSBUUnMgdmlvbGF0ZSB0
aGUgMTYtYnl0ZSBhbGlnbm1lbnQgYW5kIENRU1BJX1BIWV9NSU5fRElSRUNUX1JFQURfTEVOCnJl
cXVpcmVtZW50cyBmb3IgT1NQSSBQSFkgZGlyZWN0IHJlYWRzLCByaXNraW5nIGNvcnJ1cHRlZCBm
bGFzaCByZWFkcyBvciBidXMKc3RhbGxzLiAgU2hvdWxkIFBIWSBkaXJlY3QgcmVhZHMgYmUgY2Fw
cGVkIG9yIHNwbGl0IGludG8gMTYtYnl0ZSBhbGlnbmVkCmNodW5rcyBiZWxvdyBTWl82NEsgd2l0
aCBkZXN0aW5hdGlvbiBidWZmZXIgYWxpZ25tZW50IGNoZWNrZWQ/CgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjMxMDQyMzQ0LjIw
NTIzMjAtMS1zLWs2QHRpLmNvbT9wYXJ0PTEyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBs
aXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRk
Lwo=
