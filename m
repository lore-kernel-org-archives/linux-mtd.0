Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393E8606A31A
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yt2h1v5Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWcT8pS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TJD5979F7kC1+mXYxocuwp3mTukklDxgjXZAajR5Jls=; b=yt2h1v5YCTB1mYZYN6a4jY4fc8
	x4ZTn8v+y+pAN7MgKOAjUhJCeKTAQKv1lPfWjveNBlWh1KbuibyYPHu08idBxrM8/qTwOWjz9XGhw
	BUyh85gdOBXAIKdDht7VjF4zxuzLv7D7/IdBFtWQAsnfR+3P6ysq5WNsQTe9Q2DwGtQevAzQA8JPN
	koQEAjiGzwxCPgQ3ZlmnldE2OHiUpWoRgpauhfFj5lkKULXCgzTtIg6I7venI3WqGZHuTDEoN8yEo
	jkeZGr8YjIWTh5AjXQlcwYfzI5eEmagCyjvi9+eJX77+nMYA7mFPIEAxgdnxx9XbDDjd9lAerbum6
	8L5avPWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYITC-00000006vg1-4ACm;
	Tue, 01 Dec 2026 07:40:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYITB-00000006vfo-3oIP
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 07:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CAE944820;
	Tue,  1 Dec 2026 07:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B03AD1F000C1;
	Tue,  1 Dec 2026 07:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110809;
	bh=OsrMpR2KaDJOsHKhQSqhceBnvF9FM/Qpaf6kRALjUIU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UWcT8pS2T0u4IlEXni4szueNY/hKvg+xLy2UAk5U3hIzrheWcD8bRAepP2ps5M+pc
	 IwaBR56WLYxS/mcs5PtegL8Tl5rRgGls1RyD6CObKKhy50+01nSWvz1BBs8s4kWW1l
	 hnfIZgqE1bMYuHa2hPDIgTFUDV4bGAWybMx/15LfQy+rGL4XQzdvGg8JeSxfxrLOkE
	 y6SNJWauTJ2FNqufRReL66WUMFXealp/woTvBhxn1svsvDzkaQOioCZ6HaYh+swshD
	 70LzoiIedGlP+TUr7qe7eQujp1MOGbdYZC7rH5rmsNEMmZAOpRK5841YJnWCSCzM0s
	 fgqpDfS6qcNbQ==
Message-ID: <sashiko-outbox-242787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 4/8] mtd: spi-nor: sfdp: expose the SFDP as a
 read-only NVMEM device
To: "Manikandan Muralidharan" <manikandan.m@microchip.com>, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, srini@kernel.org, nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev, linux@armlinux.org.uk, richardcochran@gmail.com, arnd@arndb.de, linusw@kernel.org, aaro.koskinen@iki.fi, enelsonmoore@gmail.com, pengpeng@iscas.ac.cn, mathieu.dubois-briand@bootlin.com, gregkh@linuxfoundation.org, michael@walle.cc, linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <e0845e36812abd68ce04e3fb65019ed532040198.1796023049.git.manikandan.m@microchip.com>
References: <cover.1796023049.git.manikandan.m@microchip.com>
 <e0845e36812abd68ce04e3fb65019ed532040198.1796023049.git.manikandan.m@microchip.com>
Date: Tue, 01 Dec 2026 07:40:07 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogc3BpLW5vcjogc2Zk
cDogZmFsbGJhY2sgdG8gZmxhc2ggb2Zfbm9kZSB3aGVuIGplZGVjLHNmZHAKICBub2RlIGlzIGFi
c2VudAotLQoKY29tbWl0IDhhM2ZlMzk0ODlhMjZmZWMwMDM4MDEzZWYxMzhmNTAxNTFjNTAyM2YK
QXV0aG9yOiBNYW5pa2FuZGFuIE11cmFsaWRoYXJhbiA8bWFuaWthbmRhbi5tQG1pY3JvY2hpcC5j
b20+CgptdGQ6IHNwaS1ub3I6IHNmZHA6IGV4cG9zZSB0aGUgU0ZEUCBhcyBhIHJlYWQtb25seSBO
Vk1FTSBkZXZpY2UKClRoaXMgY29tbWl0IGV4cG9zZXMgdGhlIGNhY2hlZCBTRkRQIGRhdGEgb2Yg
YSBTUEkgTk9SIGZsYXNoIGFzIGEgcmVhZC1vbmx5Ck5WTUVNIGRldmljZSByb290ZWQgYXQgdGhl
IGZsYXNoJ3MgImplZGVjLHNmZHAiIGNoaWxkIG5vZGUuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L210ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gaW5kZXgg
YTA0ZDIyZDJlMmUxYy4uOTk1ODRlZTBlY2IzMiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9z
cGktbm9yL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCgpbIC4uLiBd
Cgo+IEBAIC0yODE2LDYgKzI4MTcsNzMgQEAgc3RhdGljIHZvaWQgc3BpX25vcl9pbml0X2ZpeHVw
X2ZsYWdzKHN0cnVjdCBzcGlfbm9yICpub3IpCj4gIAl9Cj4gIH0KPiAgCj4gK3N0YXRpYyBpbnQg
c3BpX25vcl9zZmRwX3JlZ19yZWFkKHZvaWQgKnByaXYsIHVuc2lnbmVkIGludCBvZmZzZXQsCj4g
KwkJCQkgdm9pZCAqdmFsLCBzaXplX3QgYnl0ZXMpCj4gK3sKPiArCXN0cnVjdCBzcGlfbm9yICpu
b3IgPSBwcml2Owo+ICsJc3RydWN0IHNmZHAgKnNmZHAgPSBub3ItPnNmZHA7Cj4gKwlzaXplX3Qg
c2ZkcF9zaXplID0gc2ZkcC0+bnVtX2R3b3JkcyAqIHNpemVvZigqc2ZkcC0+ZHdvcmRzKTsKPiAr
Cj4gKwlpZiAob2Zmc2V0ID49IHNmZHBfc2l6ZSB8fCBieXRlcyA+IHNmZHBfc2l6ZSAtIG9mZnNl
dCkKPiArCQlyZXR1cm4gLUVJTlZBTDsKPiArCj4gKwkvKiBUaGUgY2FjaGVkIFNGRFAgaXMga2Vw
dCBpbiBvbi1mbGFzaCAobGl0dGxlLWVuZGlhbikgYnl0ZSBvcmRlci4gKi8KPiArCW1lbWNweSh2
YWwsICh1OCAqKXNmZHAtPmR3b3JkcyArIG9mZnNldCwgYnl0ZXMpOwo+ICsKPiArCXJldHVybiAw
Owo+ICt9Cj4gKwo+ICsvKioKPiArICogc3BpX25vcl9yZWdpc3Rlcl9zZmRwX252bWVtKCkgLSBl
eHBvc2UgdGhlIFNGRFAgYXMgYSByZWFkLW9ubHkgTlZNRU0gZGV2aWNlCj4gKyAqIEBub3I6CXBv
aW50ZXIgdG8gYSAnc3RydWN0IHNwaV9ub3InCj4gKyAqCj4gKyAqIEV4cG9zZSB0aGUgd2hvbGUg
U0ZEUCwgaW4gb24tZmxhc2ggYnl0ZSBvcmRlciwgYXMgYSByZWFkLW9ubHkgTlZNRU0gZGV2aWNl
Cj4gKyAqIHJvb3RlZCBhdCB0aGUgZmxhc2gncyBTRkRQIGNoaWxkIG5vZGUgKGNvbXBhdGlibGUg
ImplZGVjLHNmZHAiKSwgaWYgYW55Lgo+ICsgKiBUaGlzIGxldHMgZ2VuZXJpYyAoZml4ZWQtbGF5
b3V0KSBvciB2ZW5kb3IgKG52bWVtLWxheW91dCkgY2VsbHMgcmVmZXJlbmNlCj4gKyAqIGFueSBT
RkRQIGRhdGEuCj4gKyAqCj4gKyAqIFJldHVybjogMCBvbiBzdWNjZXNzIG9yIGlmIHRoZXJlIGlz
IG5vdGhpbmcgdG8gZG8sIC1lcnJubyBvdGhlcndpc2UuCj4gKyAqLwo+ICtzdGF0aWMgaW50IHNw
aV9ub3JfcmVnaXN0ZXJfc2ZkcF9udm1lbShzdHJ1Y3Qgc3BpX25vciAqbm9yKQo+ICt7Cj4gKwlz
dHJ1Y3QgZGV2aWNlICpkZXYgPSBub3ItPmRldjsKPiArCXN0cnVjdCBudm1lbV9jb25maWcgY29u
ZmlnID0geyB9Owo+ICsJc3RydWN0IG52bWVtX2RldmljZSAqbnZtZW07Cj4gKwlzdHJ1Y3QgZGV2
aWNlX25vZGUgKm5wOwo+ICsKPiArCWlmICghbm9yLT5zZmRwKQo+ICsJCXJldHVybiAwOwo+ICsK
PiArCW5wID0gb2ZfZ2V0X2NvbXBhdGlibGVfY2hpbGQoc3BpX25vcl9nZXRfZmxhc2hfbm9kZShu
b3IpLCAiamVkZWMsc2ZkcCIpOwo+ICsKPiArCWNvbmZpZy5kZXYgPSBkZXY7Cj4gKwljb25maWcu
b2Zfbm9kZSA9IG5wOwoKW1NldmVyaXR5OiBIaWdoXQpXaGVuIHRoZSBmbGFzaCBEVCBub2RlIGhh
cyBubyAiamVkZWMsc2ZkcCIgY2hpbGQgbm9kZSwgbnAgaXMgTlVMTCwgYW5kIGRvZXMKbnZtZW1f
cmVnaXN0ZXIoKSB0aGVuIGZhbGwgYmFjayB0byBiaW5kaW5nIHRoZSBTRkRQIE5WTUVNIGRldmlj
ZSB0bwpjb25maWcuZGV2LT5vZl9ub2RlPwoKZHJpdmVycy9udm1lbS9jb3JlLmM6bnZtZW1fcmVn
aXN0ZXIoKSB7CiAgICAuLi4KCWlmIChjb25maWctPm9mX25vZGUpCgkJbnZtZW0tPmRldi5vZl9u
b2RlID0gb2Zfbm9kZV9nZXQoY29uZmlnLT5vZl9ub2RlKTsKCWVsc2UKCQludm1lbS0+ZGV2Lm9m
X25vZGUgPSBvZl9ub2RlX2dldChjb25maWctPmRldi0+b2Zfbm9kZSk7CiAgICAuLi4KfQoKQmVj
YXVzZSBzcGlfbm9yX3JlZ2lzdGVyX3NmZHBfbnZtZW0oKSBydW5zIGR1cmluZyBzcGlfbm9yX3Nj
YW4oKSBiZWZvcmUKbXRkX2RldmljZV9yZWdpc3RlcigpIGNhbGxzIG10ZF9vdHBfbnZtZW1fYWRk
KCkgYW5kIG10ZF9udm1lbV9hZGQoKSwgdGhlClNGRFAgTlZNRU0gZGV2aWNlIGNsYWltcyB0aGUg
Zmxhc2ggRFQgbm9kZSBmaXJzdC4gIEFueSBudm1lbS1sYXlvdXQgY2hpbGQgb2YKdGhlIGZsYXNo
IG5vZGUgaXMgcG9wdWxhdGVkIG9uIHRoZSBTRkRQIGRldmljZSBpbnN0ZWFkIG9mIG10ZC0+bnZt
ZW0gKHNldHRpbmcKT0ZfUE9QVUxBVEVEX0JVUyBzbyBtdGRfbnZtZW1fYWRkKCkgc2tpcHMgaXQp
LCBhbmQgb2ZfbnZtZW1fY2VsbF9nZXQoKSBvcgpvZl9udm1lbV9kZXZpY2VfZ2V0KCkgbG9va3Vw
cyB0YXJnZXRpbmcgdGhlIGZsYXNoIG5vZGUgbWF0Y2ggdGhlIFNGRFAgZGV2aWNlCmZpcnN0IG9u
IG52bWVtX2J1c190eXBlIGluc3RlYWQgb2YgdGhlIGZsYXNoIE1URCBvciBPVFAgTlZNRU0gZGV2
aWNlcy4KClNldHRpbmcgY29uZmlnLm5vX29mX25vZGUgPSAhbnAgd291bGQgcHJldmVudCBudm1l
bV9yZWdpc3RlcigpIGZyb20gZmFsbGluZwpiYWNrIHRvIGNvbmZpZy5kZXYtPm9mX25vZGUgd2hl
biBubyAiamVkZWMsc2ZkcCIgY2hpbGQgbm9kZSBpcyBwcmVzZW50LgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC9jb3Zlci4xNzk2MDIzMDQ5
LmdpdC5tYW5pa2FuZGFuLm1AbWljcm9jaGlwLmNvbT9wYXJ0PTQKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
