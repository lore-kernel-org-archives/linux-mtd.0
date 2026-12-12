Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A67606A31D
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bE49zgIQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juMPQaqM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pEg6ciGgJ1bs5H6qMl409Tuguzx3pjMZvk9hdzCnc0U=; b=bE49zgIQWYMg5FgXmtSyYpz1oG
	pRDOkEIGKmPXwuL1zDTfByELoD0HhafGYxP0GNVhrLsA1dwxvXST+J3as8SjE9AUYeY7aE4u1LI4S
	Pl8J+p4rA7/br4uXy144IPXzURGLFB+PBeDOvm0K+5dluQItGm6ue5g3EYef7HlZrPyd0m3TWsgf7
	8aT7oxLzqRujSmsbCzxQTn3gB+asqqnAibRkr6UVuRThrL8MlpJhzLac9QihVxZwg6u7SheQuDDVA
	CjYs4MmpfB8JC6+uY1Qv0fH59AqWkPYN3lV8BO7OaJWlT/kKl+Qsm2xItFgebFdtypq9s5MdFeGjA
	n6fRt7Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGuu-00000002c1J-02So;
	Sat, 12 Dec 2026 06:49:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGus-00000002c1C-3SxN
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:49:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75C6043272;
	Sat, 12 Dec 2026 06:49:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E221F1F01564;
	Sat, 12 Dec 2026 06:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058150;
	bh=sJiUj+EguKgG5+2NATknbzknfe2KAViYSA8fb9zP1A4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=juMPQaqMaBHJn4Et9AUuwF1+8QJWBmqMk9kmrJbpu0qAWuZCSgR9up4WbKcXziJVL
	 DQcVWWi2TaDeqj8JX3ss+vgZgRIk2peIMxesoLvltov4MxQ78mKXxLjz5OCMT+0PRg
	 yfjL2UAiFudywI8WFv/I0V7NNfDmW/extU9+Nh5DKiHUIidcAww48kLZI6xfjZx+AD
	 7oZwRW8gmdilLOACnH4mPhb/0pTTIkH5uPwwQFNhPz8UqaWP6+RfFHR7WgdSxi/Dqr
	 o3chadLoZzu1zVra9XywEqvZXTDZ4vTQZDH0i3pjro4QWuyyRxILK0HjomjeV2EVUt
	 O7ilFnCwVRhQA==
Message-ID: <sashiko-outbox-265138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261212-b4-cs7542-nand-v15-2-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
 <20261212-b4-cs7542-nand-v15-2-178a2b9d060e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 06:49:08 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IG10ZDog
aGFyZGNvZGluZyBqZWRlYyxzcGktbm9yLnlhbWwgcmVmIG9uIHNwaSBmbGFzaAogIGNoaWxkcmVu
Ci0tCgpjb21taXQgMzk3NjhlNjk1NzQyYjUwMjg0ZDk4MmNlYjAzNjRlOTMzZGI0OWQzZgpBdXRo
b3I6IEZpbCBEdW5za3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgoKZHQtYmluZGluZ3M6IG10
ZDogRGVzY3JpYmUgdGhlIENvcnRpbmEgQ1M3NTQyIGZsYXNoIGNvbnRyb2xsZXIKClRoaXMgY29t
bWl0IGFkZHMgdGhlIERldmljZSBUcmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgQ29ydGluYSBT
eXN0ZW1zCkNTNzU0MiBmbGFzaCBjb250cm9sbGVyLCBjb3ZlcmluZyBpdHMgc2hhcmVkIHJlZ2lz
dGVycywgZGF0YSBhcGVydHVyZSwKY2xvY2ssIGludGVycnVwdCwgcmVzZXQsIGFuZCBpdHMgTkFO
RCwgcGFyYWxsZWwgTk9SLCBhbmQgc2VyaWFsIGZsYXNoCnN1Ym5vZGVzLgoKPiBkaWZmIC0tZ2l0
IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL210ZC9jb3J0aW5hLGNzNzU0Mi1m
bGFzaC55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL210ZC9jb3J0aW5h
LGNzNzU0Mi1mbGFzaC55YW1sCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAw
MDAwMDAwLi4wYTFkZjNlNjI2MTMxCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9tdGQvY29ydGluYSxjczc1NDItZmxhc2gueWFtbAo+IEBA
IC0wLDAgKzEsMjIxIEBACgpbIC4uLiBdCgo+ICsgIHNwaToKPiArICAgIHR5cGU6IG9iamVjdAo+
ICsgICAgZGVzY3JpcHRpb246IERlZGljYXRlZCBzZXJpYWwgZmxhc2ggY29tbWFuZCBhbmQgZGF0
YSBpbnRlcmZhY2UuCj4gKyAgICAkcmVmOiAvc2NoZW1hcy9zcGkvc3BpLWNvbnRyb2xsZXIueWFt
bCMKPiArICAgIGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZQo+ICsKPiArICAgIHByb3BlcnRp
ZXM6Cj4gKyAgICAgICcjYWRkcmVzcy1jZWxscyc6Cj4gKyAgICAgICAgY29uc3Q6IDEKPiArCj4g
KyAgICAgICcjc2l6ZS1jZWxscyc6Cj4gKyAgICAgICAgY29uc3Q6IDAKPiArCj4gKyAgICBwYXR0
ZXJuUHJvcGVydGllczoKPiArICAgICAgJ15mbGFzaEBbMDFdJCc6Cj4gKyAgICAgICAgdHlwZTog
b2JqZWN0Cj4gKyAgICAgICAgJHJlZjogL3NjaGVtYXMvbXRkL2plZGVjLHNwaS1ub3IueWFtbCMK
PiArCj4gKyAgICAgICAgcHJvcGVydGllczoKPiArICAgICAgICAgIHJlZzoKPiArICAgICAgICAg
ICAgbWF4aW11bTogMQoKW1NldmVyaXR5OiBMb3ddClNob3VsZCAnXmZsYXNoQFswMV0kJyBhdm9p
ZCByZWZlcmVuY2luZyBqZWRlYyxzcGktbm9yLnlhbWwgZGlyZWN0bHk/CgpqZWRlYyxzcGktbm9y
LnlhbWwgaXMgYSBzdGFuZGFsb25lIGxlYWYgZGV2aWNlIGJpbmRpbmcgdGhhdCByZXF1aXJlcyB0
aGUKamVkZWMsc3BpLW5vciBjb21wYXRpYmxlIGFuZCBjbG9zZXMgdGhlIG5vZGUgd2l0aCB1bmV2
YWx1YXRlZFByb3BlcnRpZXM6CmZhbHNlLiAgSGFyZGNvZGluZyB0aGF0ICRyZWYgaGVyZSBjYXVz
ZXMgZHRic19jaGVjayB0byByZWplY3Qgb3RoZXIgdmFsaWQKc2VyaWFsIGZsYXNoIGJpbmRpbmdz
IHN1Y2ggYXMgc3BpLW5hbmQgdW5kZXIgdGhpcyBpbnRlcmZhY2UuCgpTZXR0aW5nIGFkZGl0aW9u
YWxQcm9wZXJ0aWVzOiB0cnVlIG9uICdeZmxhc2hAWzAxXSQnIGFuZCBjb25zdHJhaW5pbmcgb25s
eQpyZWcsIGFzIGluIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zcGkvcm9ja2No
aXAtc2ZjLnlhbWwsIGxldHMKdGhlIG1hdGNoaW5nIGxlYWYgZmxhc2ggc2NoZW1hIGFwcGx5IGF1
dG9tYXRpY2FsbHkgYnkgY29tcGF0aWJsZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTItYjQtY3M3NTQyLW5hbmQtdjE1LTAt
MTc4YTJiOWQwNjBlQGdtYWlsLmNvbT9wYXJ0PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
