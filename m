Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29AF606A338
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1PY0NO3q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq8OsnpF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YpRACbaeC7mBYRLg0eXvk5DOt8ihhRxLmuVMr4q3uaU=; b=1PY0NO3qMH7oKo9GGIZL2rasJG
	Ek/JGm66MmadAoX7AJoXuohID50OepSmCqX2GmCPH0VYjRRQBdNPJUyS3TNFI9GebS7WU8ykcWDAq
	uz7jigjHqZM0TW5kUnef8Wht+yhwtphvYScDjAtsmPF+aWPcQsCDTu1+gszGfb3PK+a7FK0t5q+dj
	6+T4NoT7/lzMm5RlLtiq83iKwAxBfMNHyx+s8hew0iT6LsDSgGUa30a7rVINXahsVK1KOvxs9IExB
	jvWiEp0Dngrt9So5SsQPDQ4fMyo25F3U4I9gST7z0mgHz/rkqdd1413lXFRqx4AwuMt1tKimQcfiV
	xhvk4S3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbztl-00000000iJu-0alS;
	Fri, 11 Dec 2026 12:38:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbztj-00000000iJZ-3cRA
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:38:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 525FD629CE;
	Fri, 11 Dec 2026 12:38:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F6F1F00A04;
	Fri, 11 Dec 2026 12:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992731;
	bh=n8/FrMVCdIUCg/7tbP3WkDz6DLJXNXVMTYTuuoj5Pxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pq8OsnpFQGVzxicBHFBUyjc7LmdZdCS5jRbV9JbsNtYL230zrkIpR/YiZIWH6Rr+I
	 JqNKAG3w0TLOhJYxOo/miP2sp16vvX9qQEgIzpeczDFQGcatw+aQKMrkhLMCPS9RI4
	 mPz3QYXwaozmGpilQLzxCyyWptEFJNIzkVZ4ROKtR4+chU+URUT9OEd9DIRNS7+LiN
	 4BgO7tK+C54TTYPMpQpNAnYepClUzk5qGEWrdhmBjehFgyVSgeT5SRUjsK7vFFTrrc
	 0eC0ZYYJ34wBhCFf3XOKMU2Js2ixlH5JAo3zXmDkQgkD0jfkusaTzidy87FMW/kwUP
	 9G92oi+AtGXgw==
Message-ID: <sashiko-outbox-263408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mtd: rawnand: omap_elm: arm the IRQ after the
 controller is initialized
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, linux-mtd@lists.infradead.org
Cc: "Vignesh Raghavendra" <vigneshr@ti.com>
In-Reply-To: <20261211122329.1163887-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-262919@kernel.org>
 <20261211122329.1163887-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:38:50 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogb21hcF9lbG06
IGVsbV9wcm9iZSgpIGxlYXZlcyBFTE1fUEFHRV9DVFJMIGFuZAogIEVMTV9JUlFTVEFUVVNbNzow
XSBkaXJ0eQotIFtMb3ddIG10ZDogcmF3bmFuZDogb21hcF9lbG06IGNvbW1pdCBtZXNzYWdlIG1p
c3N0YXRlcyBwcmUtcGF0Y2ggSVJRCiAgY3Jhc2ggbW9kZQotLQoKY29tbWl0IDUyM2ZjZjMyM2I0
MzlmMmY4MTNiNTJiODRmYTUwZWVkNzdkNTI1NjgKQXV0aG9yOiBZdWFuZnUgWGllIDx5dWFuZnV4
aWVAc3R1LnBrdS5lZHUuY24+CgptdGQ6IHJhd25hbmQ6IG9tYXBfZWxtOiBhcm0gdGhlIElSUSBh
ZnRlciB0aGUgY29udHJvbGxlciBpcyBpbml0aWFsaXplZAoKVGhpcyBjb21taXQgbW92ZXMgZGV2
bV9yZXF1ZXN0X2lycSgpIGluIGVsbV9wcm9iZSgpIGFmdGVyIHJ1bnRpbWUgUE0KZW5hYmxlbWVu
dCwgSVJRIG1hc2tpbmcvY2xlYXJpbmcsIGFuZCBjb21wbGV0aW9uIGluaXRpYWxpemF0aW9uLCBh
bmQKcmVpbml0aWFsaXplcyBlbG1fY29tcGxldGlvbiBhdCB0aGUgc3RhcnQgb2YgZWxtX2RlY29k
ZV9iY2hfZXJyb3JfcGFnZSgpLgoKTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2
MTIxMTA4NDA0My40MzQ2MDQtMS15dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24KCj4gQSBib290bG9h
ZGVyIGNhbiBsZWF2ZSB0aGUgcGFnZS12YWxpZCBpbnRlcnJ1cHQgbGF0Y2hlZCBpbgo+IEVMTV9J
UlFTVEFUVVMgd2l0aCB0aGUgcGFnZSBpbnRlcnJ1cHQgZW5hYmxlZC4gIEFzIHNvb24gYXMKPiBk
ZXZtX3JlcXVlc3RfaXJxKCkgaGFzIHJ1biwgZWxtX2lzcigpIGNvbXBsZXRlcyBlbG1fY29tcGxl
dGlvbiBhbmQgdGhlCj4gZG9uZSBjb3VudCBzdGF5cyBzZXQsIHNvIHRoZSBmaXJzdCBlbG1fZGVj
b2RlX2JjaF9lcnJvcl9wYWdlKCkgcmV0dXJucwo+IGZyb20gd2FpdF9mb3JfY29tcGxldGlvbigp
IGJlZm9yZSB0aGUgRUxNIGhhcyBsb2NhdGVkIHRoZSBlcnJvcnMsIGFuZAo+IGV2ZXJ5IGxhdGVy
IGRlY29kZSBpcyBvZmYgYnkgb25lLgoKW1NldmVyaXR5OiBMb3ddCklzIHRoaXMgZGVzY3JpcHRp
b24gb2YgdGhlIHByZS1wYXRjaCBmYWlsdXJlIGFjY3VyYXRlPwoKQmVmb3JlIHRoaXMgcGF0Y2gs
IGRldm1fcmVxdWVzdF9pcnEoKSByYW4gYmVmb3JlIHBtX3J1bnRpbWVfZ2V0X3N5bmMoKSBhbmQK
aW5pdF9jb21wbGV0aW9uKCkuICBBbiBpbW1lZGlhdGUgaW50ZXJydXB0IHdvdWxkIHJlYWQgRUxN
X0lSUVNUQVRVUyB3aGlsZQp1bmNsb2NrZWQgYW5kIHRoZW4gY2FsbCBjb21wbGV0ZSgpIG9uIGEg
emVyb2VkIGNvbXBsZXRpb24sIGNhdXNpbmcgYSBOVUxMCnBvaW50ZXIgZGVyZWZlcmVuY2UgaW4g
c3dha2VfdXBfbG9ja2VkKCkuCgpFdmVuIHdpdGhvdXQgdGhhdCBjcmFzaCwgaW5pdF9jb21wbGV0
aW9uKCkgcmFuIGFmdGVyd2FyZCBhbmQgcmVzZXQgZG9uZSB0bwowLCBzbyBhIHByb2JlLXRpbWUg
aW50ZXJydXB0IGNvdWxkIG5vdCBsZWF2ZSB0aGUgZG9uZSBjb3VudCBzZXQgZm9yIHRoZQpmaXJz
dCBlbG1fZGVjb2RlX2JjaF9lcnJvcl9wYWdlKCkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210
ZC9uYW5kL3Jhdy9vbWFwX2VsbS5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvb21hcF9lbG0uYwo+
IGluZGV4IDY3MzZkYWMyNmIyZDIuLjE4MWY4YmRkOTEwMjIgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9tdGQvbmFuZC9yYXcvb21hcF9lbG0uYwo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L29t
YXBfZWxtLmMKClsgLi4uIF0KCj4gQEAgLTQxNSw4ICs0MTAsMjEgQEAgc3RhdGljIGludCBlbG1f
cHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgCQlyZXR1cm4gcmV0Owo+ICAJ
fQo+ICAKPiArCWVsbV93cml0ZV9yZWcoaW5mbywgRUxNX0lSUUVOQUJMRSwgMCk7Cj4gKwllbG1f
d3JpdGVfcmVnKGluZm8sIEVMTV9JUlFTVEFUVVMsIElOVFJfU1RBVFVTX1BBR0VfVkFMSUQpOwoK
W1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBlbG1fcHJvYmUoKSBhbHNvIGNsZWFyIEVMTV9QQUdF
X0NUUkwgYW5kIHRoZSBwZXItdmVjdG9yIHN0YXR1cyBiaXRzCihCSVQoMCkuLkJJVCg3KSkgaW4g
RUxNX0lSUVNUQVRVUz8KCk9uIHBsYXRmb3JtcyB3aGVyZSBFTE0gaXMgbm90IHJlc2V0IGJlZm9y
ZSBwcm9iZSAoc3VjaCBhcyBUSSBLMyBBTTY0L0FNNjIKd2l0aCB0aSxhbTY0LWVsbSksIGJvb3Rs
b2FkZXIgc3RhdGUgaW4gdGhvc2UgcmVnaXN0ZXJzIHBlcnNpc3RzIGludG8KZWxtX3Byb2JlKCku
CgpCZWNhdXNlIGVsbV9jb25maWd1cmVfcGFnZV9tb2RlKCkgb25seSByZWFkLW1vZGlmeS13cml0
ZXMgRUxNX1BBR0VfQ1RSTCBmb3IKc2VjdG9ycyB3aXRoIGVycm9yX3JlcG9ydGVkIHNldCwgYSBz
dGFsZSBiaXQgZm9yIGFuIHVudXNlZCBzZWN0b3IgaXMgbmV2ZXIKY2xlYXJlZCBvciBzdGFydGVk
LiAgVGhhdCBwcmV2ZW50cyBJTlRSX1NUQVRVU19QQUdFX1ZBTElEIGZyb20gYXNzZXJ0aW5nCmFu
ZCBoYW5ncyB3YWl0X2Zvcl9jb21wbGV0aW9uKCkgaW5kZWZpbml0ZWx5LgoKU3RhbGUgcGVyLXZl
Y3RvciBzdGF0dXMgYml0cyBCSVQoMCkuLkJJVCg3KSBsZWZ0IGxhdGNoZWQgaW4gRUxNX0lSUVNU
QVRVUwpjYW4gYWxzbyBjYXVzZSBwcmVtYXR1cmUgcGFnZS12YWxpZCBjb21wbGV0aW9uIGJlZm9y
ZSBlbG1fc3RhcnRfcHJvY2Vzc2luZygpCmZpbmlzaGVzIHRoZSBuZXdseSBsb2FkZWQgc3luZHJv
bWVzLgoKQ2xlYXJpbmcgRUxNX1BBR0VfQ1RSTCB0byAwIGFuZCBjbGVhcmluZyBhbGwgc3RhdHVz
IGJpdHMgaW4gRUxNX0lSUVNUQVRVUwoob3Igc29mdC1yZXNldHRpbmcgdGhlIG1vZHVsZSkgaW4g
ZWxtX3Byb2JlKCkgd291bGQgc2FuaXRpemUgdGhlIGxlZnRvdmVyCmJvb3Rsb2FkZXIgc3RhdGUu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjExMTIyMzI5LjExNjM4ODctMS15dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24/cGFydD0x
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
