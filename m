Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34573606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YkTmN4QR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfHagAk4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WS361PfCNRvsYCZno8TcdwZg380OyYnJZbPM6NoQf6c=; b=YkTmN4QRc1xwmb1clfPlccssBj
	V5/T91kntt6ueacOXsvooY1RygAhKuozwRBOGThjJ7iXqu5CBJQ2THSj4/eVcc2o6E/t3mAYz+ggC
	LtbmLQEX3tDOZhb0zcAeSlcfH7Md1p1+EKknxaEFXwJR2EM/M3Zh/gsxvI0enEz3rKoNkOfSzsLiY
	xu0AaoTzveViwcGFnBDSL1CG2wLvl9zp7HgEzRdFGWsRVyLcHF9i4JG78eEp1BZ9enT+eLv+MX8S4
	WivXV+Y0IoTGy47BmHv9shAsVB1Uh3PVBNGH3BS26+MfVAEvFc1Fy5T28Xp5Q4SipocSPiiiQLl2s
	kdF1JIVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGlZ-00000002boQ-35bw;
	Sat, 12 Dec 2026 06:39:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGlW-00000002bo8-22gS
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:39:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 661DE6112D;
	Sat, 12 Dec 2026 06:39:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D721C1F01562;
	Sat, 12 Dec 2026 06:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057569;
	bh=Y+uygpwNluvkOhzUV/J4R2z8DScQ28BLocwh5jRa5Vk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LfHagAk4bidSptmCxOxvmTC2VqAn0404GXrgIDCP9CRuiy9pU0TObgfz+NfwZ0n8l
	 FyU2n7zHaD6pulnmlgto6v8YZbPVfei4AUO/6r9cwoXEEShlAWfireQCtR/CxRWcHw
	 MF0/p7mTnagCj/xou9PPpBTkQAOoBa+vOPKNKFcgy3PQi6icjUf4pJyK1ua1gYGlsG
	 9wC0QnYN3fiOy7vp+zJr0IUa2bUoGFItwg9lq170v51HaAY1lzAMNHhzHHVm2p+YKL
	 2laUNI7Luy/4Lmnv10Z8mAv8ae70i/SS9eaedjHvnvylm1dUr2TSjW23T/RJZwvKkE
	 oFzb7OIx/S0uw==
Message-ID: <sashiko-outbox-265129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] mtd: Hold the owner across the device callbacks
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "James Hilliard" <james.hilliard1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261212-mtd-callbacks-v1-1-66268d573fdc@gmail.com>
References: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
 <20261212-mtd-callbacks-v1-1-66268d573fdc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 06:39:28 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBtaXNzaW5nIEZpeGVz
IHRyYWlsZXIgZm9yIGNvbW1pdCA3OWM0YTU2MjUwMjEKLS0KCmNvbW1pdCAwY2YzZWJhZDNhZjNi
YjZhZGE0ZGFhZmJlNjBkMDk2ODEzNmFjNDhiCkF1dGhvcjogRmlsIER1bnNreSA8ZmlsaXBwLmR1
bnNreUBnbWFpbC5jb20+Cgo+IG10ZDogSG9sZCB0aGUgb3duZXIgYWNyb3NzIHRoZSBkZXZpY2Ug
Y2FsbGJhY2tzCj4KPiBBbiBNVEQgZHJpdmVyIG1heSByZWxlYXNlIGl0cyBsYXN0IHByaXZhdGUg
cmVmZXJlbmNlIGluIF9wdXRfZGV2aWNlKCkuCj4gUGluIGl0cyBtb2R1bGUgYmVmb3JlIGludm9r
aW5nIF9nZXRfZGV2aWNlKCkgYW5kIHNhdmUgdGhlIG93bmVyIGZvciB0aGUKPiBtYXRjaGluZyBw
dXQgYWZ0ZXIgX3B1dF9kZXZpY2UoKSByZXR1cm5zLiBUaGlzIGtlZXBzIGJvdGggY2FsbGJhY2tz
IGluCj4gbGl2ZSBjb2RlIGFuZCBhdm9pZHMgcmVhZGluZyBtYXN0ZXIgYWZ0ZXIgdGhlIGRyaXZl
ciBjYW4gZnJlZSBpdC4KPgo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9zYXNo
aWtvLW91dGJveC0yNTg1NTZAa2VybmVsLm9yZy8KPgo+IFNpZ25lZC1vZmYtYnk6IEZpbCBEdW5z
a3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgoKW1NldmVyaXR5OiBMb3ddClRoaXMgZml4ZXMg
dGhlIG1vZHVsZSByZWZlcmVuY2Ugb3JkZXJpbmcgcmVncmVzc2lvbiBpbiBfX2dldF9tdGRfZGV2
aWNlKCkKYW5kIF9fcHV0X210ZF9kZXZpY2UoKSB3aGVyZSB0aGUgZHJpdmVyIGNhbGxiYWNrcyBj
b3VsZCBydW4gd2l0aG91dCB0aGUKbW9kdWxlIHBpbm5lZC4gIFNob3VsZCB0aGlzIGluY2x1ZGU6
CgogIEZpeGVzOiA3OWM0YTU2MjUwMjEgKCJtdGQ6IGNhbGwgZXh0ZXJuYWwgX2dldCBhbmQgX3B1
dCBpbiByaWdodCBvcmRlciIpCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEyLW10ZC1jYWxsYmFja3MtdjEtMC02NjI2OGQ1NzNm
ZGNAZ21haWwuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
