Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E2E606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 06:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CH1MnAsc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXawgpsq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LsO0vDvqxPEKVLdugT6sBqcrSmk7o+0uB5sfRxuF8aI=; b=CH1MnAscgItAeA/CfjbjYK2TNH
	pxLXrmTChtjgOOOvUv5gkS+s9/BRwqYpcR5LxQpp9cWjHBDCPtJ6s9sMpdJLyUvviNpAk+/jHmFN8
	FfUqOZiIvAqqN503+Zh+Z4F0LwxQOLtKRDp64FH6cN85merIH4eTlIJjDF+hLFr9cbgzDmP2LsMdf
	c5tuou1hGMI61jD73ORMpxvtafuVWJRp+b7BRjECT9wneo5x/lxFzwErWc0R33WaqKzt7eicx4o7S
	E6O1owEw+Tu5gHOEPAWmIGF3mWgDZQzSrnO1GK3mHbjlqupZhdYHp16J/+aAvihd12E6lY+wGZWyu
	sjVdSi5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoun-00000008JOS-0CZo;
	Tue, 08 Dec 2026 06:43:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoum-00000008JOK-0apa
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 06:43:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB35842AE5;
	Tue,  8 Dec 2026 06:43:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC441F0092B;
	Tue,  8 Dec 2026 06:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712183;
	bh=NU+cXX1iEIgrXp7N5nh1U9xAEKAiNHv5kG1ZGu3BBm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GXawgpsqCB6MxeguQNJW5LH8Jokc+8hJJjswn5An/ZwlqfN3rSav0D5b/CmFOe6em
	 HPjhwJIgKiPgEzHKoYYI2VdTUCU1ve7hM635pYD8WCGZwYIY51R0aqYKZZCmI2X8ew
	 bzqgCQEc0AoaqIi8YAiZagkQgOyb4h+VoeM6yBMqfGJPc248hF4cTI/uirUAG2AzeR
	 xiIBKVKIbsqOAlfRL+FWEAnDYRqLb4eeBeEp8gxK4jCDuaaboS/kNGYpuxuobwQMvN
	 3f7LTrlBHp1UkO49nFW/IAUIs+AT1nsRbyLa70lp2+fthCdzMiSZh9nxxDVzOfzPcW
	 ZNOPbrLQlpFQQ==
Message-ID: <sashiko-outbox-255881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261208-b4-cs7542-nand-v12-2-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
 <20261208-b4-cs7542-nand-v12-2-b28d2a8032e0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:43:02 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IG10ZDog
Y3M3NTQyIG5hbmQtY29udHJvbGxlciBmYWlscyB0byBjb25zdHJhaW4KICBuYW5kQDIuLmYKLS0K
CmNvbW1pdCAwMjQ2N2U3ZGUzOTRkZTM0MjI0ZTFjMmQ5OWUyMDFmZDQ5NjZmZTdiCkF1dGhvcjog
RmlsIER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+CgpkdC1iaW5kaW5nczogbXRkOiBE
ZXNjcmliZSB0aGUgQ29ydGluYSBDUzc1NDIgZmxhc2ggY29udHJvbGxlcgoKVGhpcyBwYXRjaCBh
ZGRzIHRoZSBEZXZpY2UgVHJlZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhlIENvcnRpbmEgU3lzdGVt
cwpDUzc1NDIgZmxhc2ggY29udHJvbGxlciwgY292ZXJpbmcgaXRzIHNoYXJlZCByZWdpc3RlcnMs
IGJhbmtlZCBkYXRhCmFwZXJ0dXJlLCBhbmQgTkFORCwgcGFyYWxsZWwgTk9SLCBhbmQgU1BJIGZs
YXNoIGNoaWxkIGludGVyZmFjZXMuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvbXRkL2NvcnRpbmEsY3M3NTQyLWZsYXNoLnlhbWwgYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbXRkL2NvcnRpbmEsY3M3NTQyLWZsYXNoLnlhbWwKPiBu
ZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjhlM2EwOGE4MWNkZjgK
PiAtLS0gL2Rldi9udWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L210ZC9jb3J0aW5hLGNzNzU0Mi1mbGFzaC55YW1sCgpbIC4uLiBdCgo+ICsgIG5hbmQtY29udHJv
bGxlcjoKPiArICAgIHR5cGU6IG9iamVjdAo+ICsgICAgJHJlZjogL3NjaGVtYXMvbXRkL25hbmQt
Y29udHJvbGxlci55YW1sIwoKWyAuLi4gXQoKPiArICAgIHBhdHRlcm5Qcm9wZXJ0aWVzOgo+ICsg
ICAgICAiXm5hbmRAWzAxXSQiOgo+ICsgICAgICAgIHR5cGU6IG9iamVjdAo+ICsgICAgICAgICRy
ZWY6IC9zY2hlbWFzL210ZC9yYXctbmFuZC1jaGlwLnlhbWwjCj4gKyAgICAgICAgcHJvcGVydGll
czoKPiArICAgICAgICAgIHJlZzoKPiArICAgICAgICAgICAgbWluaW11bTogMAo+ICsgICAgICAg
ICAgICBtYXhpbXVtOiAxCj4gKyAgICAgICAgdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxzZQo+
ICsKPiArICAgIHVuZXZhbHVhdGVkUHJvcGVydGllczogZmFsc2UKCltTZXZlcml0eTogTG93XQpD
YW4gbmFuZEAyIHRocm91Z2ggbmFuZEBmIGNoaWxkIG5vZGVzIGJ5cGFzcyBib3RoIHRoZSByZWcg
bWF4aW11bSBhbmQgdGhlCmNoaXAtbGV2ZWwgdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxzZSBo
ZXJlPwoKbmFuZC1jb250cm9sbGVyLnlhbWwgbWF0Y2hlcyBebmFuZEBbYS1mMC05XSQgYWdhaW5z
dCByYXctbmFuZC1jaGlwLnlhbWwsCndoaWNoIGhhcyBubyB1cHBlciBib3VuZCBvbiByZWcgYW5k
IHNldHMgYWRkaXRpb25hbFByb3BlcnRpZXM6IHRydWUuCgpBcyBhIHJlc3VsdCwgYSBub2RlIHN1
Y2ggYXMgbmFuZEAyIHdpdGggcmVnID0gPDI+IHNraXBzIHRoZSBsb2NhbApebmFuZEBbMDFdJCBz
dWJzY2hlbWEsIHlldCBpcyBzdGlsbCBtYXJrZWQgZXZhbHVhdGVkIGJ5Cm5hbmQtY29udHJvbGxl
ci55YW1sLiAgVGhlIHBhcmVudCB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlIHRoZW4KYWNj
ZXB0cyBpdCBhbG9uZyB3aXRoIGFueSB1bnJlY29nbml6ZWQgcHJvcGVydGllcyBpbnNpZGUgaXQu
CgpNYXRjaGluZyBebmFuZEBbYS1mMC05XSQgaGVyZSAoYW5kIHJlamVjdGluZyBebmFuZEBbMi05
YS1mXSQgd2l0aCBmYWxzZSkKd291bGQgZW5mb3JjZSB0aGUgcmVnIGxpbWl0IGFuZCBjaGlwLWxl
dmVsIHVuZXZhbHVhdGVkUHJvcGVydGllczogZmFsc2UKYWNyb3NzIGFsbCBOQU5EIGNoaWxkIG5v
ZGVzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIwOC1iNC1jczc1NDItbmFuZC12MTItMC1iMjhkMmE4MDMyZTBAZ21haWwuY29t
P3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
