Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D0D606A320
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 12:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8DsVKaa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLDb7Eda
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=esV9AyEso9/+jgIildJE99zFzsSDdolLolq8m7bO0o0=; b=k8DsVKaagkmlSSy/X6oQjiatcX
	eViEVd2SdxR/4Ilhvi8z91iU0NIZJPy6nKPV/1HHi2Af2e+fQKIiv/kyMAmtr7Ic51c06X3i9HofF
	aqEa5kIoFP/Ob5pXHbu48WAKIFaCulh/i/Zp7oI1dgCRkpUtrVA4v1PBMHtlZInyv8B+K42v/d1hY
	4/45cIqYNxsDEyvMU/8aWG02QZ11egNlyAf9YebnOczmBW1UKVnFt8LYze2Er9nuMQqN5xj1Vzo6t
	1QjXxpSb8rqTQCbrWNyqdrlxCj2S5ZdIKuW1Zkwkjeh1jtGVZduUgAtsPSlY4TuB5qcp1ccCmiYQ0
	JKKX38ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNJW-00000007pt9-10DN;
	Tue, 01 Dec 2026 12:50:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNJU-00000007psP-33QC
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 12:50:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 123D5443FA;
	Tue,  1 Dec 2026 12:50:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7602D1F0089F;
	Tue,  1 Dec 2026 12:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129427;
	bh=bddljgJPGrh0LWV7srGbVdQvwDxvIsSWemyaPPjE0Qg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLDb7Eda6UNkPV/eqxFBryJBmG5M5jX4PRUpefd7+852SKTDY2MVMzWqTePAKbdg+
	 +pCxEnAzG7/DhHlXGnNv5WhbCec6QlzwYP6liA7cjOnReoHyA5r7iMCvDaRSXOYGlQ
	 3DZv5NxWQxF+Fsm29ektHgcDGJkJeDfTUeHdFXIVyi3qWF3S57mb3vjCVJNMPBiP0p
	 HmVOtr7KNdSBQqXPhdLyWutJb8e23SpGzigqT1SbugZDpiAFQKo5V0C//pYrwgckdT
	 nKcSD1+xrcWY4aJxKFjRalQZtx6b5yFY09XBUBmguUIDMrkft7LPSqaWB0kz112ngr
	 nTJ6zzCW45MWA==
Message-ID: <sashiko-outbox-243311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mtd: spi-nor: Reset flash device on resume
To: "Srikanth Boyapally" <srikanth.boyapally@amd.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, michal.simek@amd.com, git@amd.com, "Sai
 Krishna Potthuri" <sai.krishna.potthuri@amd.com>
In-Reply-To: <20261201-ospi_reset_v2-v2-2-ceb06548d531@amd.com>
References: <20261201-ospi_reset_v2-v2-0-ceb06548d531@amd.com>
 <20261201-ospi_reset_v2-v2-2-ceb06548d531@amd.com>
Date: Tue, 01 Dec 2026 12:50:27 +0000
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
cGlfbm9yX3Jlc3VtZSgpIGNhbGxzIHNwaV9ub3JfaW5pdCgpIG9uIDQtYnl0ZQogIG1vZGUgZmFp
bHVyZQotLQoKY29tbWl0IDRjYzg1MWJlZTE2ZTA5MDM0MjNhMGJlNzY5ZGIzY2U5MDM3ZTA2NDcK
QXV0aG9yOiBTYWkgS3Jpc2huYSBQb3R0aHVyaSA8c2FpLmtyaXNobmEucG90dGh1cmlAYW1kLmNv
bT4KCm10ZDogc3BpLW5vcjogUmVzZXQgZmxhc2ggZGV2aWNlIG9uIHJlc3VtZQoKVGhpcyBjb21t
aXQgcmVzZXRzIHRoZSBTUEkgTk9SIGZsYXNoIHZpYSBpdHMgaGFyZHdhcmUgcmVzZXQgR1BJTyBk
dXJpbmcKcmVzdW1lIGFuZCByZXN0b3JlcyA0LWJ5dGUgYWRkcmVzcyBtb2RlIGlmIGl0IHdhcyBp
biB1c2UgYmVmb3JlIGNhbGxpbmcKc3BpX25vcl9pbml0KCkuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL210ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gaW5k
ZXggMGUwOTYwYmM2ZjYzZi4uMDE2NmYyYjMzMjQ2OSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210
ZC9zcGktbm9yL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCgpbIC4u
LiBdCgo+IEBAIC0zMTg4LDYgKzMxOTEsMjQgQEAgc3RhdGljIHZvaWQgc3BpX25vcl9yZXN1bWUo
c3RydWN0IG10ZF9pbmZvICptdGQpCj4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSBub3ItPmRldjsK
PiAgCWludCByZXQ7Cj4gIAo+ICsJLyoKPiArCSAqIFJlc2V0IHRoZSBmbGFzaCB0byBhIGtub3du
IHN0YXRlIGJlZm9yZSByZWluaXRpYWxpemluZyBpdC4gVGhlIHJlc2V0Cj4gKwkgKiByZXR1cm5z
IHRoZSBmbGFzaCB0byBpdHMgcG93ZXItb24gYWRkcmVzcyBtb2RlLCB3aGljaCBpcyAzLWJ5dGUK
PiArCSAqIGFkZHJlc3NpbmcgdW5sZXNzIGNvbmZpZ3VyZWQgb3RoZXJ3aXNlIGluIG5vbi12b2xh
dGlsZSBtZW1vcnkuCj4gKwkgKiBSZS1lbnRlciA0LWJ5dGUgYWRkcmVzcyBtb2RlIGlmIGl0IHdh
cyBpbiB1c2UsIHNvIHRoYXQgdGhlIGZsYXNoCj4gKwkgKiBtYXRjaGVzIHRoZSBjYWNoZWQgYWRk
cmVzcyBtb2RlIHVzZWQgYnkgc3BpX25vcl9pbml0KCkuCj4gKwkgKi8KPiArCWlmIChub3ItPnJl
c2V0KSB7Cj4gKwkJc3BpX25vcl9od19yZXNldChub3IpOwo+ICsKPiArCQlpZiAobm9yLT5wYXJh
bXMtPmFkZHJfbW9kZV9uYnl0ZXMgPT0gNCkgewo+ICsJCQlyZXQgPSBzcGlfbm9yX3NldF80Ynl0
ZV9hZGRyX21vZGUobm9yLCB0cnVlKTsKPiArCQkJaWYgKHJldCkKPiArCQkJCWRldl9lcnIoZGV2
LCAiZmFpbGVkIHRvIGVudGVyIDQtYnl0ZSBhZGRyZXNzIG1vZGU6ICVkXG4iLAo+ICsJCQkJCXJl
dCk7Cj4gKwkJfQo+ICsJfQo+ICsKPiAgCS8qIHJlLWluaXRpYWxpemUgdGhlIG5vciBjaGlwICov
Cj4gIAlyZXQgPSBzcGlfbm9yX2luaXQobm9yKTsKPiAgCWlmIChyZXQpCgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KU2hvdWxkIHNwaV9ub3JfcmVzdW1lKCkgcmV0dXJuIGVhcmx5IHdoZW4gc3BpX25vcl9z
ZXRfNGJ5dGVfYWRkcl9tb2RlKCkKZmFpbHM/CgpXaGVuIHNwaV9ub3Jfc2V0XzRieXRlX2FkZHJf
bW9kZSgpIHJldHVybnMgYW4gZXJyb3IsIHRoZSBmbGFzaCByZW1haW5zIGluCml0cyBwb3dlci1v
biAzLWJ5dGUgYWRkcmVzcyBtb2RlIHdoaWxlIG5vci0+cGFyYW1zLT5hZGRyX21vZGVfbmJ5dGVz
IHN0YXlzCjQuICBGYWxsaW5nIHRocm91Z2ggdG8gc3BpX25vcl9pbml0KCkgd2lsbCB0aGVuIGlz
c3VlIHZvbGF0aWxlIHJlZ2lzdGVyCndyaXRlcyB3aXRoIDQtYnl0ZSBhZGRyZXNzZXMgKHN1Y2gg
YXMgbWljcm9uX3N0X25vcl9vY3RhbF9kdHJfZW4oKSksCmNhdXNpbmcgdGhlIGZsYXNoIHRvIHRy
ZWF0IHRoZSBmb3VydGggYWRkcmVzcyBieXRlIGFzIGRhdGEgd3JpdHRlbiB0byB0aGUKd3Jvbmcg
Y29uZmlndXJhdGlvbiByZWdpc3Rlci4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDEtb3NwaV9yZXNldF92Mi12Mi0wLWNlYjA2
NTQ4ZDUzMUBhbWQuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
