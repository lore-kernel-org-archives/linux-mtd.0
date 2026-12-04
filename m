Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB04B606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 14:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vsEcNCWb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cli9ziHX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AM05S01U1vkTIYhf9+da5gvjx9N4HX8CooNS7K29yes=; b=vsEcNCWbZvV74wizRrNSFANB3t
	fSMcLJovfvQo/abBX88xJ4GI6po0Vq4MqLbB0gd4KfwmuHqta6yDz5jPu1Vv+5E08P2QEQOVss/fn
	FaPXWricQB0G3UrfZnpKmC49HNZhga/h+muuCqaHGCe8ZaO5qfP9n/jvBo1qgrieo9XSb4fmba31t
	PqM4vvM56YxBqDiSDvMI0bU/HyWw8reUC5Vk8S1nz1i81AOvOSBbxQknfHP36afAcAUL7nAHdfdkh
	JIf3mAJQO4yeq3pox3Tu2smlBTtf+PiMa12NNs91rZeXk2k9CwkMPAdQ2qGE+MEmfNDolNC9fTKRi
	JKsqpzRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZURD-00000000dsg-1Emr;
	Fri, 04 Dec 2026 14:39:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUR9-00000000drL-2pJU
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 14:39:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DE7D4055A;
	Fri,  4 Dec 2026 14:38:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E561F000C2;
	Fri,  4 Dec 2026 14:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395139;
	bh=Sx+7+hYNr0aCBnUntDj/ognhyKXc8jX5hOennvIHbeg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cli9ziHX/mOjmjZTLopCAOeBGNUVGh5zVMBgkyrXAiIwR707avTuHpQLamlHXmAb/
	 ROdSHiqL0MJmCUCyDEH8S0l5x0iz5k5dSoJuOoVaCqIzDsM+sykMjhE8VhNi9Lgfu4
	 JqpR6fxPY25btFJIP9csI3QCKavtuGIdRjQiVDx6HVfQIhMPePZt7vESi2/juzvDVQ
	 ZIAJAyVtGdjWGI4VAR6MZVBYPeDXc8RiozbtAoXn23pvK7jeBxaPtqv87XvmXJuAk1
	 OKxNCfnX0sWN2jEbU9Bd9sS0vINSp2NhbGd7LyVW4Fch3xTa7SmDABY6VEWqXZy6qw
	 ZmCNEDxHnmseA==
Message-ID: <sashiko-outbox-249991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
 <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
Date: Fri, 04 Dec 2026 14:38:58 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBtdGQ6
IG5hcnJvdyBuYW5kQFswMV0gcGF0dGVybiBsZXRzIG5hbmRAMi4uZiBieXBhc3MKICBzY2hlbWEg
Y2hlY2tzCi0gW0xvd10gZHQtYmluZGluZ3M6IG10ZDogbmV3IGNvcnRpbmEsY3M3NTQyLW5hbmQg
ZXhhbXBsZSB1c2VzCiAgZGVwcmVjYXRlZCBuYW5kLWVjYy1tb2RlCi0tCgpjb21taXQgYzVhOGM5
OTllZTM2YzA0M2Q2NzkwYzRkYjg3MjYyY2UzMWU5N2E2MQpBdXRob3I6IEZpbCBEdW5za3kgPGZp
bGlwcC5kdW5za3lAZ21haWwuY29tPgoKZHQtYmluZGluZ3M6IG10ZDogQWRkIENvcnRpbmEgQ1M3
NTQyIE5BTkQgY29udHJvbGxlcgoKVGhpcyBjb21taXQgYWRkcyB0aGUgRGV2aWNlIFRyZWUgYmlu
ZGluZyBzY2hlbWEgZm9yIHRoZSBDb3J0aW5hIFN5c3RlbXMKQ1M3NTQyIE5BTkQgZmxhc2ggY29u
dHJvbGxlciwgZGVzY3JpYmluZyBpdHMgcmVnaXN0ZXJzLCBvcHRpb25hbCBkYXRhCmFwZXJ0dXJl
LCBjbG9jaywgaW50ZXJydXB0LCBzaGFyZWQgcmVzZXQsIGFuZCB0d28gY2hpcC1zZWxlY3QgY2hp
bGQgbm9kZXMuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvbXRkL2NvcnRpbmEsY3M3NTQyLW5hbmQueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9tdGQvY29ydGluYSxjczc1NDItbmFuZC55YW1sCj4gbmV3IGZpbGUgbW9kZSAx
MDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi4zYmM1YjE0MTEzM2Q2Cj4gLS0tIC9kZXYvbnVs
bAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tdGQvY29ydGluYSxj
czc1NDItbmFuZC55YW1sCj4gQEAgLTAsMCArMSw4OSBAQAoKWyAuLi4gXQoKPiArYWxsT2Y6Cj4g
KyAgLSAkcmVmOiBuYW5kLWNvbnRyb2xsZXIueWFtbCMKClsgLi4uIF0KCj4gK3BhdHRlcm5Qcm9w
ZXJ0aWVzOgo+ICsgICJebmFuZEBbMDFdJCI6Cj4gKyAgICB0eXBlOiBvYmplY3QKPiArICAgICRy
ZWY6IHJhdy1uYW5kLWNoaXAueWFtbCMKPiArICAgIHByb3BlcnRpZXM6Cj4gKyAgICAgIHJlZzoK
PiArICAgICAgICBtaW5pbXVtOiAwCj4gKyAgICAgICAgbWF4aW11bTogMQo+ICsgICAgdW5ldmFs
dWF0ZWRQcm9wZXJ0aWVzOiBmYWxzZQoKW1NldmVyaXR5OiBMb3ddCkNhbiBjaGlsZCBub2RlcyBu
YW1lZCBuYW5kQDIgdGhyb3VnaCBuYW5kQGYgYnlwYXNzIHRoZSByZWcgbWF4aW11bSBhbmQgY2hp
bGQKdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxzZSBjaGVjayBoZXJlPwoKQmVjYXVzZSB0aGlz
IHNjaGVtYSBpbmhlcml0cyBuYW5kLWNvbnRyb2xsZXIueWFtbCMsIGl0cyBebmFuZEBbYS1mMC05
XSQKcGF0dGVybiBldmFsdWF0ZXMgbmFuZEAyLi5mIGFnYWluc3QgcmF3LW5hbmQtY2hpcC55YW1s
Iywgd2hpY2ggc2V0cyBubyByZWcKdXBwZXIgYm91bmQgYW5kIGFsbG93cyBhZGRpdGlvbmFsUHJv
cGVydGllcy4gIFJvb3QgdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOgpmYWxzZSB0aGVuIGFjY2VwdHMg
b3V0LW9mLXJhbmdlIGNoaXAgc2VsZWN0cyBhbmQgdW5rbm93biBjaGlsZCBwcm9wZXJ0aWVzLgoK
TWF0Y2hpbmcgXm5hbmRAW2EtZjAtOV0kIGhlcmUgKG9yIHNldHRpbmcgXm5hbmRAWzItOWEtZl0k
OiBmYWxzZSkgd291bGQKZW5mb3JjZSB0aGUgdHdvLWNoaXAtc2VsZWN0IGxpbWl0IGFuZCBjaGls
ZCBwcm9wZXJ0eSBjaGVja3MgYWNyb3NzIGFsbCBOQU5ECmNoaWxkIG5vZGVzLgoKWyAuLi4gXQoK
PiArICAgICAgICBuYW5kQDAgewo+ICsgICAgICAgICAgICByZWcgPSA8MD47Cj4gKyAgICAgICAg
ICAgIG5hbmQtZWNjLW1vZGUgPSAiaHciOwo+ICsgICAgICAgICAgICBuYW5kLWVjYy1hbGdvID0g
ImhhbW1pbmciOwo+ICsgICAgICAgICAgICBuYW5kLWVjYy1zdGVwLXNpemUgPSA8MjU2PjsKPiAr
ICAgICAgICAgICAgbmFuZC1lY2Mtc3RyZW5ndGggPSA8MT47Cj4gKyAgICAgICAgfTsKCltTZXZl
cml0eTogTG93XQpTaG91bGQgdGhlIGV4YW1wbGUgYXZvaWQgdGhlIGRlcHJlY2F0ZWQgbmFuZC1l
Y2MtbW9kZSBwcm9wZXJ0eT8KCnJhdy1uYW5kLXByb3BlcnR5LnlhbWwgbWFya3MgbmFuZC1lY2Mt
bW9kZSBhcyBkZXByZWNhdGVkLiAgTmV3IGJpbmRpbmdzIGNhbgp1c2UgbmFuZC1lY2MtZW5naW5l
IGluc3RlYWQsIG9yIG9taXQgaXQgc2luY2UgdGhlIHJhdyBOQU5EIGNvcmUgYWxyZWFkeQpkZWZh
dWx0cyB0byBvbi1ob3N0IEVDQy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDQtYjQtY3M3NTQyLW5hbmQtdjgtMC1iYjA2ODY0
NGY3MWZAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
