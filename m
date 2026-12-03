Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A71C606A332
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 01:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=la89xa3H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfPDcS0j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hXujm/0UaDibJGTcpeB/3S8A2ylYnarSroKdJM/1rXg=; b=la89xa3Hg/hrBbWtjNqdn9XUGI
	w0UAJ5a0PWvZkp7BshyVZ8p308nJUDfp+o9ReWrnVrYxZAsvAm+PY4o/+YzpJXL6LcjeF/u0kHIE7
	qzeA9S6qXApNr8Qp+NJatcejUMHGhfLdRPVHaRwgXXWkMD6zJvdRAjltr+YLz9lK0r3Hvcj0mj+S2
	HXiSESb40b4ZC8ZKrnGwHhtHV+ukDC78fiKqLHALViPoLEGgYC+j/y2dwPp7ICJ/HvXmm2/i9VnlS
	Lo/4RCfe5AI4QAxk3feobHtysog1Z2I/wAXqf9W8QtGxM2mgxqohCACOr1wiiSkn6wl9r2tp7AtpP
	Y/EVopcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvyC-0000000DA7B-1jO0;
	Thu, 03 Dec 2026 01:50:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvyB-0000000DA6v-26MJ
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 01:50:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F39744763;
	Thu,  3 Dec 2026 01:50:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B931F000C1;
	Thu,  3 Dec 2026 01:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262646;
	bh=ES7gdvQhLy+OEWfi955UN+QFOSURHswY10sMup2DLYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hfPDcS0jZSNT45kRn0ceQfGDiveAqb0viEmbVPbRaiBFjpfWQLPiB0cKcaA2Gg9g0
	 zgCLaZyzb5toQK2Pz87+tbuY/Wtkrmz7AomNt//V0T4NfTMqwGbxgYHaoMFe5EReMs
	 uvPEBHBpcMDJi0HAKF3Hg7LtqAx4997YgH8T3k/hdeIW6gCs1SraCyAtPZjdjZgqVE
	 3WBw0hugolG8dfQ3pqWxTr0MIbKgyfkHrCUpRxdPJ1sOa2f94GyrmIYacVJ4EAigNc
	 clLywgzCXuNV2Eu5N8n4K0ofvnrcnWvSh9+NMfOF1DfL+BTT7UCmdMIH2DK19ozLDf
	 edBHs/zeEPR9g==
Message-ID: <sashiko-outbox-246907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spi-nor: sfdp: check the length of the Sector Map
 Parameter Table
To: "Eric Yun Lin Chiang" <ericyunlinchiang@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261203014046.3154332-1-ericyunlinchiang@gmail.com>
References: <20261203014046.3154332-1-ericyunlinchiang@gmail.com>
Date: Thu, 03 Dec 2026 01:50:45 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBz
ZmRwOiB1bmNoZWNrZWQgbm9uLW1hdGNoaW5nIG1hcCBpbgogIHNwaV9ub3JfZ2V0X21hcF9pbl91
c2UoKQotLQoKY29tbWl0IDZiMGVmYjIwYjA1ZmVmZjM1YzdmOGQyNWI2NThhNTMyMGU1Yjk3NzQK
QXV0aG9yOiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5nQGdtYWlsLmNvbT4K
Cm10ZDogc3BpLW5vcjogc2ZkcDogY2hlY2sgdGhlIGxlbmd0aCBvZiB0aGUgU2VjdG9yIE1hcCBQ
YXJhbWV0ZXIgVGFibGUKClRoaXMgY29tbWl0IGFkZHMgYm91bmRzIGNoZWNrcyBpbiBzcGlfbm9y
X2dldF9tYXBfaW5fdXNlKCkgc28gdGhhdCBkZXRlY3Rpb24KY29tbWFuZCBkZXNjcmlwdG9ycyBh
bmQgdGhlIHNlbGVjdGVkIGNvbmZpZ3VyYXRpb24gbWFwJ3MgcmVnaW9uIGRlc2NyaXB0b3JzCmRv
IG5vdCByZWFkIHBhc3QgdGhlIGVuZCBvZiB0aGUgU2VjdG9yIE1hcCBQYXJhbWV0ZXIgVGFibGUg
YnVmZmVyLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmMgYi9kcml2
ZXJzL210ZC9zcGktbm9yL3NmZHAuYwo+IGluZGV4IGUwODU0YjhmMWQ1NTEuLjAzNWMxNTVlODE4
ZDMgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci9zZmRwLmMKPiArKysgYi9kcml2
ZXJzL210ZC9zcGktbm9yL3NmZHAuYwoKWyAuLi4gXQoKPiBAQCAtODc5LDcgKzg4NSw5IEBAIHN0
YXRpYyBjb25zdCB1MzIgKnNwaV9ub3JfZ2V0X21hcF9pbl91c2Uoc3RydWN0IHNwaV9ub3IgKm5v
ciwgY29uc3QgdTMyICpzbXB0LAo+ICAJcmV0ID0gRVJSX1BUUigtRUlOVkFMKTsKPiAgCXdoaWxl
IChpIDwgc21wdF9sZW4pIHsKPiAgCQlpZiAoU01QVF9NQVBfSUQoc21wdFtpXSkgPT0gbWFwX2lk
KSB7Cj4gLQkJCXJldCA9IHNtcHQgKyBpOwo+ICsJCQkvKiBUaGUgbWFwIGhlYWRlciBpcyBmb2xs
b3dlZCBieSBvbmUgRFdPUkQgcGVyIHJlZ2lvbi4gKi8KPiArCQkJaWYgKGkgKyBTTVBUX01BUF9S
RUdJT05fQ09VTlQoc21wdFtpXSkgPCBzbXB0X2xlbikKPiArCQkJCXJldCA9IHNtcHQgKyBpOwo+
ICAJCQlicmVhazsKPiAgCQl9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KV2hhdCBoYXBwZW5zIGlmIGEg
bm9uLW1hdGNoaW5nIG1hcCBkZXNjcmlwdG9yIGhhcyBhIHJlZ2lvbiBjb3VudCB0aGF0IHJ1bnMK
cGFzdCBzbXB0X2xlbj8KCkJlY2F1c2UgdGhlIGJvdW5kcyBjaGVjayBvbmx5IHJ1bnMgd2hlbiBT
TVBUX01BUF9JRChzbXB0W2ldKSA9PSBtYXBfaWQsIGEKbm9uLW1hdGNoaW5nIGRlc2NyaXB0b3Ig
d2l0aG91dCBTTVBUX0RFU0NfRU5EIHJlYWNoZXM6Cgpkcml2ZXJzL210ZC9zcGktbm9yL3NmZHAu
YzpzcGlfbm9yX2dldF9tYXBfaW5fdXNlKCkgewoJLi4uCgkJLyogaW5jcmVtZW50IHRoZSB0YWJs
ZSBpbmRleCB0byB0aGUgbmV4dCBtYXAgKi8KCQlpICs9IFNNUFRfTUFQX1JFR0lPTl9DT1VOVChz
bXB0W2ldKSArIDE7Cgl9CgpTaW5jZSBpIGlzIGEgdTggYW5kIFNNUFRfTUFQX1JFR0lPTl9DT1VO
VChzbXB0W2ldKSArIDEgY2FuIGJlIHVwIHRvIDI1NywgYW4KdW52YWxpZGF0ZWQgbm9uLW1hdGNo
aW5nIGRlc2NyaXB0b3Igd2hlcmUgaSArIFNNUFRfTUFQX1JFR0lPTl9DT1VOVChzbXB0W2ldKQor
IDEgPj0gMjU2IHdyYXBzIGkgbW9kdWxvIDI1Ni4gIEluIHBhcnRpY3VsYXIsIFNNUFRfTUFQX1JF
R0lPTl9DT1VOVCgpID09IDI1NQphZGRzIDI1NiBhbmQgbGVhdmVzIGkgdW5jaGFuZ2VkLCBzcGlu
bmluZyBmb3JldmVyIGluIHdoaWxlIChpIDwgc21wdF9sZW4pLAp3aGlsZSBvdGhlciB3cmFwcGVk
IHZhbHVlcyBjYW4ganVtcCBiYWNrd2FyZHMgaW50byBlYXJsaWVyIGNvbW1hbmQgb3IgcmVnaW9u
CkRXT1JEcy4KCkNoZWNraW5nIHRoYXQgaSArIFNNUFRfTUFQX1JFR0lPTl9DT1VOVChzbXB0W2ld
KSA8IHNtcHRfbGVuIGF0IHRoZSBzdGFydCBvZgp0aGUgd2hpbGUgKGkgPCBzbXB0X2xlbikgbG9v
cCAoYW5kIGJyZWFraW5nIG91dCBvbiBmYWlsdXJlKSB3b3VsZCB2YWxpZGF0ZQpldmVyeSB0cmF2
ZXJzZWQgbWFwIGRlc2NyaXB0b3IgYW5kIHByZXZlbnQgdTggd3JhcGFyb3VuZCB3aGVuIGFkdmFu
Y2luZyBpLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIwMzAxNDA0Ni4zMTU0MzMyLTEtZXJpY3l1bmxpbmNoaWFuZ0BnbWFpbC5j
b20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
