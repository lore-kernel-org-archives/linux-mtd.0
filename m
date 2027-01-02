Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30364606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WrTq6C5e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3FOIEeF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=66WUdCpzFoFUOa+KtIBtVQbz1kw2rKW7XmnfAm/CuSI=; b=WrTq6C5ekeUGwyMi7pLrYXh1Xz
	iqvLj3dMKXqhDbHdKAn4nKvDJxZNZuo4kUT53EYhh8m5fnNWp+iutZ3rFNmyx8aVLhjnlDCvRi5dX
	4kD+/NKORPU31K1cAOWx18hAmPE9524PncSkbrqm9Pditt1VpxAjf26ueRktE62/Qxw27mVvMEtZP
	yYNh/8kVAGNlkIfVdT3xsvv03Ui1gVgqmlxFjYKTuQb0Xny0IWkfohg7sJ9YGXzTWSB0QxWcUcrnC
	zZf2DCbQh3bO/D9ZwFexd7Kdh+njBx3Cx5ULDhTXg32lnz83fQtOcSFPXOwx+LoiGo6ecAkS6J/N9
	5WlMHP8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsZz-00000002Apy-3Tq9;
	Sat, 02 Jan 2027 06:27:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsZy-00000002Aps-0Yz7
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:27:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CE37601C8;
	Sat,  2 Jan 2027 06:27:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA191F000C4;
	Sat,  2 Jan 2027 06:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871221;
	bh=quQI7meKCg+eb22fayDFG7q+096fOKdqCvJXCI8AqX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O3FOIEeF07SqT8XLjHwpxRUlSvRr74LlB29r0AmTtrRMYPKkMKHuB+2QTRtLO1rCT
	 9iF42t1A4S9RBPSFrc9jM0tJ8V7NgOydZNP6rwwfgNN27heAnDVwMJLaujaQTOOzVr
	 Ng0qIPcS0H/8hv4WsnF8q5bstrZzbv7RI3VyjKQGXZ8C7ekfz8zQTqlRXMTFz9kde1
	 l+rguCtnlIY1NNWkCm9jSn9SAu9U55dQAt9/xaWRNh7+l6jzQUKnxTnLakSIemmjmb
	 4wNG4l4axWVP9nPygYyX/3p/zdqfTtSvkSDFUfoGzgeaOSgk3GgYMm7VD5pEE2eAER
	 qDZqwS3Qa+ftA==
Message-ID: <sashiko-outbox-295211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] ubifs: don't un-map old log LEBs
To: "Chung-Wei Lan" <zwwe1f@gmail.com>, "Richard Weinberger" <richard@nod.at>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Artem Bityutskiy" <dedekind1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20270102061205.4041-5-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
 <20270102061205.4041-5-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 06:27:00 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHViaWZzOiBhbGNfbXV0
ZXggYW5kIG1vdmVfbXV0ZXggc3RhbGxzIGZyb20KICB1Ymlmc19sZWJfY2hhbmdlKCkgb24gbG9n
IExFQnMKLSBbTWVkaXVtXSB1YmlmczogZmxhc2ggd2VhciBhbmQgRmFzdG1hcCBjaHVybiBmcm9t
IGtlZXBpbmcgb2Jzb2xldGUgbG9nCiAgTEVCcyBtYXBwZWQKLS0KCmNvbW1pdCBmODliNGRlNGM3
MmNjOTY4MzFlZTUwMjYzNzZkNDBmYjI3MDJjNmZiCkF1dGhvcjogQ2h1bmctV2VpIExhbiA8end3
ZTFmQGdtYWlsLmNvbT4KCnViaWZzOiBkb24ndCB1bi1tYXAgb2xkIGxvZyBMRUJzCgpUaGlzIHBh
dGNoIHN0b3BzIHVuLW1hcHBpbmcgb2Jzb2xldGUgVUJJRlMgbG9nIExFQnMgYWZ0ZXIgY29tbWl0
IGFuZCBpbnN0ZWFkCnJlcGxhY2VzIHRoZSBmaXJzdCBub2RlIG9mIGEgcmV1c2VkIGxvZyBMRUIg
YXRvbWljYWxseSB2aWEgdWJpZnNfbGViX2NoYW5nZSgpCmluIHViaWZzX2xvZ19zdGFydF9jb21t
aXQoKSBhbmQgdWJpZnNfd3JpdGVfbm9kZV9obWFjKCkuCgpMaW5rOiBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9yLzE0MTU3OTEyMjkuMjI4ODcuMjA2LmNhbWVsQHNhdXJvbi5maS5pbnRlbC5jb20K
Cj4gZGlmZiAtLWdpdCBhL2ZzL3ViaWZzL2xvZy5jIGIvZnMvdWJpZnMvbG9nLmMKPiBpbmRleCAw
MjE1MzkyYjljNzg0Li5iY2M1MzFlNzA4YmNhIDEwMDY0NAo+IC0tLSBhL2ZzL3ViaWZzL2xvZy5j
Cj4gKysrIGIvZnMvdWJpZnMvbG9nLmMKClsgLi4uIF0KCj4gQEAgLTQyNCwxNCArNDE2LDEwIEBA
IGludCB1Ymlmc19sb2dfc3RhcnRfY29tbWl0KHN0cnVjdCB1Ymlmc19pbmZvICpjLCBpbnQgKmx0
YWlsX2xudW0pCj4gIAkJYy0+bGhlYWRfb2ZmcyA9IDA7Cj4gIAl9Cj4gIAo+IC0JLyogTXVzdCBl
bnN1cmUgbmV4dCBMRUIgaGFzIGJlZW4gdW5tYXBwZWQgKi8KPiAtCWVyciA9IHViaWZzX2xlYl91
bm1hcChjLCBjLT5saGVhZF9sbnVtKTsKPiAtCWlmIChlcnIpCj4gLQkJZ290byBvdXQ7Cj4gLQo+
ICsJLyogVGhlIG5leHQgTEVCIG1heSBjb250YWluIG9sZCBsb2cgZGF0YSwgcmVwbGFjZSB0aGVt
IGF0b21pY2FsbHkgKi8KPiAgCWxlbiA9IEFMSUdOKGxlbiwgYy0+bWluX2lvX3NpemUpOwo+ICAJ
ZGJnX2xvZygid3JpdGluZyBjb21taXQgc3RhcnQgYXQgTEVCICVkOjAsIGxlbiAlZCIsIGMtPmxo
ZWFkX2xudW0sIGxlbik7Cj4gLQllcnIgPSB1Ymlmc19sZWJfd3JpdGUoYywgYy0+bGhlYWRfbG51
bSwgY3MsIDAsIGxlbik7Cj4gKwllcnIgPSB1Ymlmc19sZWJfY2hhbmdlKGMsIGMtPmxoZWFkX2xu
dW0sIGNzLCBsZW4pOwo+ICAJaWYgKGVycikKPiAgCQlnb3RvIG91dDsKCltTZXZlcml0eTogTWVk
aXVtXQpDYW4gY2FsbGluZyB1Ymlmc19sZWJfY2hhbmdlKCkgb24gc3RpbGwtbWFwcGVkIGxvZyBM
RUJzIHN0YWxsIHdyaXRlcnMgb24KdWJpLT5hbGNfbXV0ZXggYW5kIHViaS0+bW92ZV9tdXRleD8K
CnViaWZzX2xvZ19zdGFydF9jb21taXQoKSBydW5zIHVuZGVyIGRvd25fd3JpdGUoJmMtPmNvbW1p
dF9zZW0pLCB3aGljaCBibG9ja3MKYWxsIGZpbGVzeXN0ZW0gd3JpdGVycy4gIFdpdGggdWJpZnNf
bGViX2NoYW5nZSgpLCB1YmlfZWJhX2F0b21pY19sZWJfY2hhbmdlKCkKdGFrZXMgdGhlIGRldmlj
ZS13aWRlIHViaS0+YWxjX211dGV4IGFuZCwgYmVjYXVzZSB0aGUgb2xkIGxvZyBMRUIgaXMgc3Rp
bGwKbWFwcGVkLCB0cnlfd3JpdGVfdmlkX2FuZF9kYXRhKCkgY2FsbHMgdWJpX3dsX3B1dF9wZWIo
KSBpbmxpbmUuCgpJZiB3ZWFyX2xldmVsaW5nX3dvcmtlcigpIGlzIG1vdmluZyB0aGF0IG9sZCBs
b2cgUEVCIChlID09IHViaS0+bW92ZV9mcm9tKSwKdWJpX3dsX3B1dF9wZWIoKSBibG9ja3Mgb24g
dWJpLT5tb3ZlX211dGV4IGFjcm9zcyBmdWxsLVBFQiB1YmlfZWJhX2NvcHlfbGViKCkKYW5kIHN5
bmNocm9ub3VzIGRvX3N5bmNfZXJhc2UoKSwgaG9sZGluZyBjb21taXRfc2VtIGZvciB0aGUgZW50
aXJlIG1vdmUgYW5kCmVyYXNlLgoKU2ltaWxhcmx5LCB1Ymlmc19hZGRfYnVkX3RvX2xvZygpIGF0
IGxoZWFkX29mZnMgPT0gMCBub3cgZW50ZXJzCnViaV9lYmFfYXRvbWljX2xlYl9jaGFuZ2UoKSB2
aWEgdWJpZnNfd3JpdGVfbm9kZV9obWFjKCkgd2hpbGUgaG9sZGluZwpjLT5sb2dfbXV0ZXggYW5k
IHdidWYtPmlvX211dGV4LCBzdGFsbGluZyBqb3VybmFsIHJvbGxvdmVyIGJlaGluZCBjb25jdXJy
ZW50CmNvbW1pdC1lbmQgdWJpZnNfbGViX2NoYW5nZSgpIHdyaXRlcyBpbiB1Ymlmc190bmNfZW5k
X2NvbW1pdCgpIGFuZAp1Ymlmc19vcnBoYW5fZW5kX2NvbW1pdCgpLgoKWyAuLi4gXQoKPiBAQCAt
NTI3LDE3ICs1MTYsOCBAQCBpbnQgdWJpZnNfbG9nX3Bvc3RfY29tbWl0KHN0cnVjdCB1Ymlmc19p
bmZvICpjLCBpbnQgb2xkX2x0YWlsX2xudW0pCj4gIAkJa2ZyZWUoYnVkLT5sb2dfaGFzaCk7Cj4g
IAkJa2ZyZWUoYnVkKTsKPiAgCX0KPiAtCW11dGV4X2xvY2soJmMtPmxvZ19tdXRleCk7Cj4gLQlm
b3IgKGxudW0gPSBvbGRfbHRhaWxfbG51bTsgbG51bSAhPSBjLT5sdGFpbF9sbnVtOwo+IC0JICAg
ICBsbnVtID0gdWJpZnNfbmV4dF9sb2dfbG51bShjLCBsbnVtKSkgewo+IC0JCWRiZ19sb2coInVu
bWFwIGxvZyBMRUIgJWQiLCBsbnVtKTsKPiAtCQllcnIgPSB1Ymlmc19sZWJfdW5tYXAoYywgbG51
bSk7Cj4gLQkJaWYgKGVycikKPiAtCQkJZ290byBvdXQ7Cj4gLQl9Cj4gLW91dDoKPiAtCW11dGV4
X3VubG9jaygmYy0+bG9nX211dGV4KTsKPiAtCXJldHVybiBlcnI7Cj4gKwo+ICsJcmV0dXJuIDA7
Cj4gIH0KCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGtlZXBpbmcgb2Jzb2xldGUgbG9nIExFQnMg
bWFwcGVkIGNhdXNlIGV4dHJhIGZsYXNoIHdlYXIgYW5kIEZhc3RtYXAKY2h1cm4sIGNvbnRyYXJ5
IHRvIHRoZSBjb21taXQgbWVzc2FnZSdzIGNsYWltIHRoYXQgd3JpdGVzIGFuZCBlcmFzZXMgc3Rh
eQp0aGUgc2FtZSB3aXRob3V0IGEgcG93ZXIgY3V0PwoKV2l0aG91dCB0aGUgdW5tYXAgbG9vcCwg
dXAgdG8gYy0+bG9nX2xlYnMgLSAxIG9ic29sZXRlIGxvZyBMRUJzIHN0YXkgbWFwcGVkCmluIHVi
aS0+dXNlZCB1bnRpbCB0aGUgbG9nIHdyYXBzIGFyb3VuZC4gIE9uY2UgdGhleSBsZWF2ZSBwcm90
X3F1ZXVlLAp3ZWFyX2xldmVsaW5nX3dvcmtlcigpIGNhbiBjb3B5IGFuZCBlcmFzZSB0aGVtIHZp
YSB1YmlfZWJhX2NvcHlfbGViKCkgYW5kCmRvX3N5bmNfZXJhc2UoKSwgYW5kIG1vdW50IHJlcGxh
eSByZWFkaW5nIHRoZSBvYnNvbGV0ZSBsb2cgTEVCIHRyaWdnZXJzCnViaV93bF9zY3J1Yl9wZWIo
KSBvbiBhbnkgY29ycmVjdGFibGUgYml0ZmxpcC4KCk9uIG5lYXItZnVsbCB2b2x1bWVzIHdpdGgg
VUJJIEZhc3RtYXAgZW5hYmxlZCwgcGlubmluZyB0aG9zZSBleHRyYSBQRUJzIGFsc28KcmVkdWNl
cyBsZWZ0X2ZyZWVfY291bnQodWJpKSBpbiB1YmlfcmVmaWxsX3Bvb2xzX2FuZF9sb2NrKCksIHNo
cmlua2luZwpmbV9wb29sIHJlZmlsbHMgYW5kIGluY3JlYXNpbmcgc3luY2hyb25vdXMgdWJpX3Vw
ZGF0ZV9mYXN0bWFwKCkgd3JpdGVzIGFuZAplcmFzZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjcwMTAyMDYxMjA1LjQwNDEtMS16
d3dlMWZAZ21haWwuY29tP3BhcnQ9NAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
