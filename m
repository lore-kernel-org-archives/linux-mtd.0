Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171FD606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 11:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ONHudbDK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0dOgS8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eqWT4P21hWQ4VchmT7YdNUxUqcqLXSlD2wsx5Egoa+8=; b=ONHudbDKKEwEeVioc07f6APt66
	Wzx2jmy37JDuqjy6+NRiNnztyGSgtaC2IYe+cdR6YDuzCY9DPbclU9yaQN9JgUlNZNXW9ma5XJrit
	xD76zhJnDwIiIg4N4qJjNg+UW57AOlvgCDxL8/myVwSX/2v6ae2SuwWkTdnDmSVQFu0OV2Wf+GVdj
	zLX2ymKqcBSu78qFQNyNYI0Rv8y95tUcRTkLJPlFXILX+kzuBlNwIFQRLV+kZUbsJS2XReln3IWiS
	3lIjhwQhXkxYTR/fJlremQGaE8T5GmL+IfBWnjYoMrsCvc01PlJZIPd2XetvYid51yxhxGXLd1Jpf
	c0r7JtJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmmb-0000000DUuB-2Dw3;
	Wed, 16 Dec 2026 11:02:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmma-0000000DUtu-0fPX
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 11:02:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA7BF42DF0;
	Wed, 16 Dec 2026 11:02:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E2D1F01562;
	Wed, 16 Dec 2026 11:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418971;
	bh=VJls+VIqLrRaTTMOoBtbYBWdFMUe/Uk1Vf5xXfnmV9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0dOgS8fRL+N5KpB/nvSwgkVBxdSQk2FuIFaPfgX90Ua6RFxFB6AWSuz1FX0ideq2
	 esaTD+m+ihg7GxApesYgfvfDNe0zYo88EkmVPqFDigp28igbLwHnG1V9Ex7DD2ZF0h
	 9GPJPbyK8SO7YeRwk0R7NvL0GFVJLqwOTE92D4NWc6O/94N4yZdIwGvsV9Aru481o5
	 smkp6krw8vXL9TcxBmRzkzgA+m6PRWRgvTrVRVAcwwjSQcw1PoqatD0tTxpWmrSzYi
	 yYw8VY7j9w7nNgVzmdfbt7gFHuSSuYXTF/jxetFBJbJRsGB5DWQ8Msizfi2F/8kZoc
	 iHPUsP4r/DMyw==
Message-ID: <sashiko-outbox-272831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/13] mtd: spi-nor: winbond: Add support for
 W25H12RV-M
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Steam Lin" <STLin2@winbond.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261216-winbond-upstreaming-spi-nor-w25h-v2-5-3be65906a0e1@bootlin.com>
References: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
 <20261216-winbond-upstreaming-spi-nor-w25h-v2-5-3be65906a0e1@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:02:50 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjog
d2luYm9uZDogbWlzc2luZyB3MjVxMTI4X2ZpeHVwcyBmb3IgVzI1SDEyUlYtTQotIFtNZWRpdW1d
IG10ZDogc3BpLW5vcjogd2luYm9uZDogbWlzc2luZyBTUElfTk9SX1FVQURfUFAgZmxhZyBmb3IK
ICBXMjVIMTJSVi1NCi0tCgpjb21taXQgYjE5OTYwMjMxNzQ3OTQxNjAxMDYzZDMxMWU3NmQ0NDdi
ODBhYzQ0YwpBdXRob3I6IE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+
CgptdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVIMTJSVi1NCgpUaGlz
IGNvbW1pdCBhZGRzIGEgd2luYm9uZF9ub3JfcGFydHNbXSBlbnRyeSBmb3IgdGhlIDEyOCBNYml0
IFcyNUgxMlJWLU0KYXV0b21vdGl2ZSBTUEktTk9SIGZsYXNoIHdpdGggSkVERUMgSUQgMHhlZiAw
eDkwIDB4MTggYW5kIHNvZnR3YXJlIHdyaXRlCnByb3RlY3Rpb24gZmxhZ3MuCgo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Iv
d2luYm9uZC5jCj4gaW5kZXggNjRmZDQ0YWNmMDM5NS4uNTYxZThiNDdlZjhmYyAxMDA2NDQKPiAt
LS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3Nw
aS1ub3Ivd2luYm9uZC5jCj4gQEAgLTU1Miw2ICs1NTIsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVj
dCBmbGFzaF9pbmZvIHdpbmJvbmRfbm9yX3BhcnRzW10gPSB7Cj4gIAkJLyogVzI1SDY0UlYtTSAq
Lwo+ICAJCS5pZCA9IFNOT1JfSUQoMHhlZiwgMHg5MCwgMHgxNyksCj4gIAkJLmZsYWdzID0gU1BJ
X05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfSEFTX1RCIHwgU1BJX05PUl9IQVNfQ01QLAo+ICsJfSwg
ewo+ICsJCS8qIFcyNUgxMlJWLU0gKi8KPiArCQkuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4OTAsIDB4
MTgpLAoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB3aW5ib25kX2ZpeHVwc1tdIGFsc28gcmVn
aXN0ZXIgdzI1cTEyOF9maXh1cHMgZm9yIHRoaXMgSUQ/CgpDb21taXRzIGY4NDM5N2E3NjljOSAo
Im10ZDogc3BpLW5vcjogd2luYm9uZDogQWRkIHN1cHBvcnQgZm9yIFcyNVExMlJWLVEvTiIpCmFu
ZCAxMTQ4NGViNTQ1OGYgKCJtdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBX
MjVRMTJSVi1NIikKZG9jdW1lbnQgdGhhdCAxMjggTWJpdCBSViBwYXJ0cyBhZHZlcnRpc2UgdGhl
IHdyb25nIHNpemUgaW4gU0ZEUCBCRlBUIGFuZApyZWx5IG9uIHcyNXExMjhfcG9zdF9iZnB0X2Zp
eHVwcygpIHRvIGZvcmNlIFNaXzE2TS4KCkJlY2F1c2UgdGhpcyBlbnRyeSBvbWl0cyAuc2l6ZSBh
bmQgd2luYm9uZF9maXh1cHNbXSBvbmx5IHJlZ2lzdGVycyBFQ0MKZml4dXBzIGZvciBTTk9SX0lE
KDB4ZWYsIDB4OTApLCBXMjVIMTJSVi1NIHdvdWxkIHByb2JlIHdpdGggYSB3cm9uZyBmbGFzaAph
bmQgZXJhc2UtcmVnaW9uIHNpemUgaWYgaXQgc2hhcmVzIHRoYXQgQkZQVCBidWcuICBBZGRpbmcg
dzI1cTEyOF9maXh1cHMKZm9yIFNOT1JfSUQoMHhlZiwgMHg5MCwgMHgxOCkgaXMgaGFybWxlc3Mg
aWYgU0ZEUCBhbHJlYWR5IHJlcG9ydHMgMTYgTWlCLgoKPiArCQkuZmxhZ3MgPSBTUElfTk9SX0hB
U19MT0NLIHwgU1BJX05PUl9IQVNfVEIgfCBTUElfTk9SX0hBU19DTVAsCgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KSXMgU1BJX05PUl9RVUFEX1BQIG1pc3NpbmcgZnJvbSAuZmxhZ3MgaGVyZT8KCkJGUFQg
ZG9lcyBub3QgYWR2ZXJ0aXNlIHBhZ2UgcHJvZ3JhbSBtb2RlcywgYW5kIDMtYnl0ZS1hZGRyZXNz
ZWQgV2luYm9uZApwYXJ0cyBkbyBub3QgaW1wbGVtZW50IDRCQUlULCBzbyBzcGlfbm9yX2luaXRf
ZGVmYXVsdF9wYXJhbXMoKSBvbmx5CmVuYWJsZXMgMS0xLTQgUXVhZCBJbnB1dCBQYWdlIFByb2dy
YW0gd2hlbiBTUElfTk9SX1FVQURfUFAgaXMgc2V0LgoKV2l0aG91dCBpdCwgd3JpdGVzIHRvIFcy
NUgxMlJWLU0gb24gUVNQSSBjb250cm9sbGVycyBmYWxsIGJhY2sgdG8gMS0xLTEKUGFnZSBQcm9n
cmFtIGluc3RlYWQgb2YgbWF0Y2hpbmcgc2libGluZ3MgVzI1SDEyUlYtUSBhbmQgVzI1UTEyUlYt
TS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvMjAyNjEyMTYtd2luYm9uZC11cHN0cmVhbWluZy1zcGktbm9yLXcyNWgtdjItMC0zYmU2NTkw
NmEwZTFAYm9vdGxpbi5jb20/cGFydD01CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
