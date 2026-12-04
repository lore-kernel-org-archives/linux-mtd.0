Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DF1606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zmarUOEf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWIzgf8N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3X7Gp0KXiew+5b/6lg53LsMSRb0qzdMUAY6NhfHywXM=; b=zmarUOEfiP1hKFuFE60DlbN2q0
	e/F6rdkz3ErbdvRDKQ/BLbXhD+N696N31ZRMdcvfSk8qthOk4iEuIMVjJ9heSNHezbae804mHGyfD
	NmTEyE7XZRGU2s4qFF+6O4iGXsgVaJs7H6yqdffVjx5FgZ46THCDpa0Vp8J0re75uxZObAJBBNycO
	rK7yYyVlbvh3HL7y73S8dMqGk3VJBLlxohQjW32H39sbRQMpx93+hprAyvf698rxDQ+IG/CtNfcwV
	ZxobgFJ02d6pp9BXfHU/XvPPcZeNob5oXXCVCe3wVplAD/jLj/o4jV28FZnnqfBGTeqwwbjFLRLVf
	0P2tHT1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ2e-0000000HRTe-1EAC;
	Fri, 04 Dec 2026 09:57:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQ2T-0000000HRRz-1r3W
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:57:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B112660E23;
	Fri,  4 Dec 2026 09:57:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3378E1F000C2;
	Fri,  4 Dec 2026 09:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796378232;
	bh=63vtNGRB0IDdLRhn6sTCK8hiHZk1BB+NV1ZN7eWju+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lWIzgf8NC9x852/Z2ef/7xkE5uTRUdbTbNlwhMGeOR3UgsN2+RjCXw/ZErzNyUioo
	 qYsSUvj+/caHVQBWNtt6il9kX2wtRLVZTAWaN1UuV2Bj8L+hVjR9JdNc9dbAhiqCW9
	 nCmtpGvEHzjoZA9h8oEPXB51C+nWLVE6DLltnMMBOLJFHkFKpJrz+2k5kHZHNKiNPO
	 2gorOBII55xL0RF+UZfPsoZ0qrq5FLU0p9vayOYmWEsBeqRYKbSBHCvrDtTaCmoU/Q
	 APvFW52DSQWHs1B9U3pQPpK04sK+NXk0sUPTd+RcGzyBTM4vKp3yJROXbTlnm0P2Yi
	 llxmk1WewlL6g==
Message-ID: <sashiko-outbox-249551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] mtd: hyperbus: rpc-if: accept vmalloc'd bounce
 buffers
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204091640.444442-5-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
 <20261204091640.444442-5-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 09:57:11 +0000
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBycGMtaWY6IGFs
bG93c192bWFsbG9jX2J1ZnMgZHJvcHMgc2l6ZSBmYWxsYmFjayBhbmQgYWRkcwogIF9fR0ZQX05P
UkVUUlkKLS0KCmNvbW1pdCAzNDc4ZmE0NjlkYjI1ZGU4MGVkZDI5YjBiYmNkMTdhZDA3YTMxNzQ1
CkF1dGhvcjogUGluZyBMaSA8bGVlb25pb24ubXV5dUBnbWFpbC5jb20+CgptdGQ6IGh5cGVyYnVz
OiBycGMtaWY6IGFjY2VwdCB2bWFsbG9jJ2QgYm91bmNlIGJ1ZmZlcnMKClRoaXMgY29tbWl0IGFk
ZHMgYW4gYWxsb3dzX3ZtYWxsb2NfYnVmcyBmbGFnIHRvIHN0cnVjdCBoeXBlcmJ1c19kZXZpY2Us
CmNvcGllcyBpdCB0byB0aGUgTVREIGRldmljZSBiZWZvcmUgcmVnaXN0cmF0aW9uLCBhbmQgZW5h
YmxlcyBpdCBmb3IgdGhlClJlbmVzYXMgUlBDLUlGIEh5cGVyQnVzIGRyaXZlci4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvbXRkL2h5cGVyYnVzL3JwYy1pZi5jIGIvZHJpdmVycy9tdGQvaHlwZXJi
dXMvcnBjLWlmLmMKPiBpbmRleCA5ZWFjYzllYzczODJkLi5kYzE3MjcwOWQxMjY3IDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvbXRkL2h5cGVyYnVzL3JwYy1pZi5jCj4gKysrIGIvZHJpdmVycy9tdGQv
aHlwZXJidXMvcnBjLWlmLmMKPiBAQCAtMTQyLDYgKzE0Miw3IEBAIHN0YXRpYyBpbnQgcnBjaWZf
aGJfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgCWh5cGVyYnVzLT5jdGxy
LmRldiA9IGRldjsKPiAgCWh5cGVyYnVzLT5jdGxyLm9wcyA9ICZycGNpZl9oYl9vcHM7Cj4gIAlo
eXBlcmJ1cy0+aGJkZXYuY3RsciA9ICZoeXBlcmJ1cy0+Y3RscjsKPiArCWh5cGVyYnVzLT5oYmRl
di5hbGxvd3Nfdm1hbGxvY19idWZzID0gdHJ1ZTsKPiAgCWh5cGVyYnVzLT5oYmRldi5ucCA9IG9m
X2dldF9uZXh0X2NoaWxkKHBkZXYtPmRldi5wYXJlbnQtPm9mX25vZGUsIE5VTEwpOwo+ICAJZXJy
b3IgPSBoeXBlcmJ1c19yZWdpc3Rlcl9kZXZpY2UoJmh5cGVyYnVzLT5oYmRldik7Cj4gIAlpZiAo
ZXJyb3IpCgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIGVuYWJsaW5nIGFsbG93c192bWFsbG9jX2J1
ZnMgY2F1c2UgcnBjLWlmIHJlYWQoKSBhbmQgd3JpdGUoKSBjYWxscyBvbgovZGV2L210ZFggdG8g
cmVncmVzcyB0byAtRU5PTUVNIHVuZGVyIG1lbW9yeSBwcmVzc3VyZT8KClByZXZpb3VzbHksIG10
ZGNoYXJfcmVhZCgpIGFuZCBtdGRjaGFyX3dyaXRlKCkgYWxsb2NhdGVkIGJvdW5jZSBidWZmZXJz
IHZpYQptdGRfa21hbGxvY191cF90bygpLCB3aGljaCBoYWx2ZWQgcmVxdWVzdHMgdW5kZXIgZnJh
Z21lbnRhdGlvbiBhbmQgdXNlZCBwbGFpbgpHRlBfS0VSTkVMIGZvciB0aGUgZmluYWwgYWxsb2Nh
dGlvbiBhbmQgYWxsIHJlcXVlc3RzIG9mIFBBR0VfU0laRSBvciBsZXNzLgpXaXRoIGFsbG93c192
bWFsbG9jX2J1ZnMgc2V0LCBtdGRfYWxsb2NfYnVmKCkgc2tpcHMgdGhhdCBmYWxsYmFjazoKCmRy
aXZlcnMvbXRkL210ZGNvcmUuYzptdGRfYWxsb2NfYnVmKCkgewoJLi4uCgkqc2l6ZSA9IG1pbl90
KHNpemVfdCwgKnNpemUsIEtNQUxMT0NfTUFYX1NJWkUpOwoJcmV0dXJuIGt2bWFsbG9jKCpzaXpl
LCBHRlBfS0VSTkVMIHwgX19HRlBfTk9SRVRSWSk7Cn0KCkZvciB0cmFuc2ZlcnMgb2YgUEFHRV9T
SVpFIG9yIGxlc3MsIF9fa3ZtYWxsb2Nfbm9kZV9ub3Byb2YoKSBrZWVwcwpfX0dGUF9OT1JFVFJZ
IGludGFjdCBhbmQgcmV0dXJucyBOVUxMIHdpdGhvdXQgYXR0ZW1wdGluZyB2bWFsbG9jLgpfX2Fs
bG9jX3BhZ2VzX3Nsb3dwYXRoKCkgdGhlbiBnaXZlcyB1cCBhZnRlciBhIHNpbmdsZSBkaXJlY3Qg
cmVjbGFpbSBwYXNzLCBzbwpzbWFsbCB0cmFuc2ZlcnMgZ2V0IG5vIHZtYWxsb2MgYmVuZWZpdCBi
dXQgY2FuIGZhaWwgd2hlcmUgR0ZQX0tFUk5FTCByZXRyaWVkLgoKRm9yIGxhcmdlciB0cmFuc2Zl
cnMsIF9fR0ZQX05PUkVUUlkgbWFrZXMgdm1hbGxvYydzCm1lbWFsbG9jX2FwcGx5X2dmcF9zY29w
ZSgpIGFwcGx5IG1lbWFsbG9jX25vcmVjbGFpbV9zYXZlKCkgdG8gcGFnZS10YWJsZQphbGxvY2F0
aW9ucywgc28gdGhleSBjYW4gZmFpbCB1bmRlciBtb2RlcmF0ZSBtZW1vcnkgcHJlc3N1cmUuICBX
aXRob3V0CmNodW5rZWQgZmFsbGJhY2ssIGxhcmdlIHJwYy1pZiB0cmFuc2ZlcnMgY2FuIG5vdyBy
ZXR1cm4gLUVOT01FTS4KClNob3VsZCBtdGRfYWxsb2NfYnVmKCkgZHJvcCBfX0dGUF9OT1JFVFJZ
IGZvciBQQUdFX1NJWkUgb3Igc21hbGxlciByZXF1ZXN0cywKb3IgZmFsbCBiYWNrIHRvIG10ZF9r
bWFsbG9jX3VwX3RvKCkgd2hlbiB2bWFsbG9jIGZhaWxzPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNDA5MTY0MC40NDQ0NDIt
MS1sZWVvbmlvbi5tdXl1QGdtYWlsLmNvbT9wYXJ0PTQKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
