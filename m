Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC73606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HVFKpSxJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xdjsxgj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xu8+s0VYJr6DQrHyUAf/+HbN5b6s4PAH30HVCSAhAxg=; b=HVFKpSxJLNCpdq0dxpUJ1zlCD/
	Yl+npS7p6l3vyjORqPBYTGv6opqLQgqY5fBfQNcMyfbXHqzunrBDnJpUYMf5BFMTSzSY1AnN90Oa5
	8TUoyE00WjJWfFXDNLDRwMx9hJxOHvL/Gnb9OOIhBtcMt79F4U75v0f883sz1szMy0Kwck0444Osy
	CZdNJ5fD1cOkGkAzd7Y4DIPTeZDMjRuSqDmgDZlvdVo5d5fSTyFwkAXzgCgWcEroLKjFCLKhxYLHG
	XayewEVEPwUYzGVEOAZTTF89jklXfqftc0m1vhals4Am/k1bvEesO45giFjrYfNK8oSXI+VZdujA+
	qG5mfB5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJB-0000000BSO4-2mEN;
	Wed, 09 Dec 2026 09:49:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEIn-0000000BSHu-2d5D
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:49:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E44A3621A2;
	Wed,  9 Dec 2026 09:49:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467961F00A12;
	Wed,  9 Dec 2026 09:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809772;
	bh=zjSyadNTeA/muqKTQ4P9+ndyeHVebUu0DXLG2uY9Y+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xdjsxgj81Gd97CLSj4gjGJz0jz+HtFTDlmZDrEvCFfYI4io39V61PAifSgr1FoIVE
	 D2L7SwljnBpFFzg9fUA5UuiKwr0WQyT8wZXowIss3p9qV6civu/crlmF6pO/kFkACz
	 /3iJMs/y8S+o6I5I2oyJrY7iez+1jKVvCgbFdswRtahgBHbOy4FXX1IT6fhDCJGea4
	 WVyVbhOTv7YPFGpIStUZRVt82jLm1TJmnsLe+IH8AteeifgseisvOb5hWx/WGNnksp
	 qxabqKVfr4llL7Lm/zXjwR26JRGDemHl2lPr8u4FgTOd7xhA88j5HnNJXwELEJJJIy
	 S9chkvpL6opbw==
Message-ID: <sashiko-outbox-258440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] mtd: spi-nor: gigadevice: Add support for
 gd55lf01gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkT/I/UuQ9aPaRW@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkT/I/UuQ9aPaRW@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:49:31 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjog
Z2lnYWRldmljZTogNC1iaXQgQlAgbGVhdmVzIGdkNTVsZjAxZ2YgU1IxIGJpdAogIDYgKEJQNCkg
dW5tYW5hZ2VkCi0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBnaWdhZGV2aWNlOiBnZDU1bGYwMWdm
IG1pc3NlcyBDTVAgYW5kIGNsb2JiZXJzCiAgU1IyIG9uIFdSU1IKLSBbTG93XSBtdGQ6IHNwaS1u
b3I6IGdpZ2FkZXZpY2U6IGdkNTVsZjAxZ2YgZW50cnkgYnJlYWtzIEpFREVDIElEIHNvcnQKICBv
cmRlcgotLQoKY29tbWl0IGE5MjdlYjc4ZWRkZmRmNGQxZWRkMzE3Njg3MWYyMDEzMmFmY2Y5MTkK
QXV0aG9yOiBUZW5nIFd1IDxnaWdhZGV2aWNlMjAyNUBnbWFpbC5jb20+CgptdGQ6IHNwaS1ub3I6
IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1bGYwMWdmCgpUaGlzIGNvbW1pdCBhZGRz
IGEgZmxhc2hfaW5mbyBlbnRyeSBmb3IgdGhlIEdpZ2FEZXZpY2UgR0Q1NUxGMDFHRiBTUEkKTk9S
IGZsYXNoIHdpdGggU1BJX05PUl9IQVNfTE9DSyBhbmQgU1BJX05PUl80QklUX0JQIHRvIGVuYWJs
ZSBzb2Z0d2FyZQp3cml0ZSBwcm90ZWN0aW9uIHdoaWxlIHJlbHlpbmcgb24gU0ZEUCBmb3IgdGhl
IHJlbWFpbmluZyBwYXJhbWV0ZXJzLgoKTGluazogaHR0cHM6Ly9naXRodWIuY29tL1dULTg4Ni9E
QVRBU0hFRVQKCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5j
IGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBpbmRleCA1M2M0NmZhZDU0YTVh
Li5mZmIzODdiY2NiNzNjIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRl
dmljZS5jCj4gKysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBAQCAtNTYs
NiArNTYsOSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGZsYXNoX2luZm8gZ2lnYWRldmljZV9ub3Jf
cGFydHNbXSA9IHsKPiAgCX0sIHsKPiAgCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NjAsIDB4MWMp
LCAvKiBnZDU1bGIwMmdmICovCj4gIAkJLmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9O
T1JfNEJJVF9CUCwKPiArCX0sIHsKPiArCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NjMsIDB4MWIp
LCAvKiBnZDU1bGYwMWdmICovCj4gKwkJLmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9O
T1JfNEJJVF9CUCwKCltTZXZlcml0eTogTWVkaXVtXQpXaGF0IGhhcHBlbnMgaWYgbm9uLXZvbGF0
aWxlIFNSMSBiaXQgNiAoQlA0KSBpcyBhbHJlYWR5IHNldCBpbiBoYXJkd2FyZQpiZWZvcmUgTGlu
dXggYm9vdHM/CgpXaXRoIFNQSV9OT1JfNEJJVF9CUCBhbmQgbm8gVEIgZmxhZywgc3BpX25vcl9n
ZXRfc3JfYnBfbWFzaygpIG9ubHkgY292ZXJzCkJQMC1CUDMgYW5kIHNwaV9ub3JfZ2V0X3NyX3Ri
X21hc2soKSByZXR1cm5zIDAuICBBcyBhIHJlc3VsdCwKc3BpX25vcl9nZXRfbG9ja2VkX3Jhbmdl
X3NyKCkgaWdub3JlcyBCUDQgYW5kIHNwaV9ub3JfYnVpbGRfc3IoKSBwcmVzZXJ2ZXMKaXQgdW5j
aGFuZ2VkIGFjcm9zcyBldmVyeSB3cml0ZS4KCklmIGZpcm13YXJlIGxlYXZlcyBCUDQgc2V0LCBs
b2NrIHN0YXR1cyBpcyBtaXNyZXBvcnRlZCwgdW5sb2NrIG9wZXJhdGlvbnMKKGluY2x1ZGluZyBz
cGlfbm9yX3RyeV91bmxvY2tfYWxsKCkpIGNhbiBuZXZlciBjbGVhciBCUDQsIGFuZCBsYXRlciBs
b2NrCmNhbGxzIHByb2dyYW0gYW4gdW5pbnRlbmRlZCA1LWJpdCBCUCB2YWx1ZSB0aGF0IHByb3Rl
Y3RzIHRoZSB3cm9uZyByZWdpb24Kd2hpbGUgbGVhdmluZyB0aGUgcmVxdWVzdGVkIHJhbmdlIHdy
aXRhYmxlLgoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgZW5hYmxpbmcgU1BJX05PUl9IQVNfTE9D
SyB3aXRob3V0IFNQSV9OT1JfSEFTX0NNUCBvciBhbiBTUjIgcmVhZApvcGNvZGUgY2xvYmJlciBT
UjIgb24gZXZlcnkgbG9jay91bmxvY2sgd3JpdGUgYW5kIG1pc3MgQ01QIHByb3RlY3Rpb24/CgpG
cm9tIHRoZSBTRkRQIGR1bXAsIEJGUFQgRFdPUkQgMTUgaGFzIFFFUj0wMDFiLCBzbyBzcGlfbm9y
X3BhcnNlX2JmcHQoKQpjbGVhcnMgb3Bjb2Rlcy5yZWFkX3NyMiBhbmQgb3Bjb2Rlcy53cml0ZV9z
cjEgd2hpbGUga2VlcGluZyAyLWJ5dGUgV1JTUgooMHgwMSkuICBXaXRob3V0IHJlYWRfc3IyLCBz
cGlfbm9yX3JlYWRfc3IyX2NhcmVmdWwoKSBuZXZlciByZWFkcyBTUjIgYW5kCmluc3RlYWQgc3lu
dGhlc2l6ZXMgMHgwMiBpbiBRdWFkIG1vZGUgb3IgMHgwMCBpbiAxLWJpdC8yLWJpdCBtb2RlLgoK
RXZlcnkgbG9jayBvciB1bmxvY2sgd3JpdGUgdGhlbiBzZW5kcyB0aGF0IHN5bnRoZXNpemVkIFNS
MiBieXRlIHZpYSAyLWJ5dGUKV1JTUiBhbmQgc2tpcHMgU1IyIHZlcmlmaWNhdGlvbiBpbiBzcGlf
bm9yX3dyaXRlX3NyMV9hbmRfc3IyX2FuZF9jaGVjaygpLApjbG9iYmVyaW5nIG5vbi12b2xhdGls
ZSBTUjIgYml0cyAoQ01QLCBTUlAxLCBhbmQgUUUgaW4gbm9uLVF1YWQgbW9kZSkgYW5kCnNpbGVu
dGx5IHVubG9ja2luZyBjb21wbGVtZW50LXByb3RlY3RlZCByZWdpb25zIGR1cmluZyBhIGxvY2sg
Y2FsbC4KCkluIDEtYml0IG9yIDItYml0IG1vZGUsIHNwaV9ub3JfcXVhZF9lbmFibGUoKSBhbHNv
IHNraXBzIHdyaXRpbmcgU1IyLCBzbyBhCnByZS1leGlzdGluZyBDTVA9MSB3aXRoIEJQPTAgaXMg
bWlzcmVwb3J0ZWQgYXMgdW5sb2NrZWQgYW5kIGxlZnQgcHJvdGVjdGVkCndoZW4gc3BpX25vcl9z
cl91bmxvY2soKSByZXR1cm5zIGVhcmx5LiAgU2V0dGluZyBTUElfTk9SX0hBU19DTVAgYW5kCnJl
c3RvcmluZyBvcGNvZGVzLnJlYWRfc3IyIGluIGEgbGF0ZV9pbml0IGZpeHVwIHdvdWxkIGF2b2lk
IHRoaXMuCgo+ICAJfSwgewo+ICAJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg0MCwgMHgxNiksCj4g
IAkJLm5hbWUgPSAiZ2QyNXEzMiIsCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgZW50cnkg
YmUgcGxhY2VkIGF0IHRoZSBlbmQgb2YgZ2lnYWRldmljZV9ub3JfcGFydHNbXSBhZnRlcgpTTk9S
X0lEKDB4YzgsIDB4NjAsIDB4MTgpIGluc3RlYWQgb2YgYmVmb3JlIFNOT1JfSUQoMHhjOCwgMHg0
MCwgMHgxNik/CgpDb21taXQgMWQ4ZTY0ZjQwYjI0ICgibXRkOiBzcGktbm9yOiBnaWdhZGV2aWNl
OiBzb3J0IGZsYXNoX2luZm8gZGF0YWJhc2UiKQpzb3J0cyB0aGlzIHRhYmxlIGJ5IEpFREVDIElE
LCBhbmQgdGhlIGNvbW1lbnQgYWJvdmUgdGhpcyAxLjhWIGdyb3VwIGFsc28KcmVmZXJzIHRvIHRo
ZSAzLjNWIHBhcnRzIGFzIGJlaW5nIGFib3ZlIGl0LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC82Mzc3YjAyYzY5OGU0MmU5YjFmZmNiOTJk
NGQ0YjM2N0BnbWFpbC5jb20/cGFydD05CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
