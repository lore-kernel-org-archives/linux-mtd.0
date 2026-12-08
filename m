Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50766606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 10:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOrBinFW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yB/QCS6X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+TIO+T1V8ZRxXeXYVIoqkkTui9JJcRuI2WuWN8VVFSc=; b=IOrBinFWqdISOfDPhM5x/JFFOl
	mYZn1MgW7ULAYPoOeEx0HWSlssL9hszkLQcyUWsGWAx4IibExkUQ+i8Pa4vQixveG6Wg5e/G3mW+m
	Rv7zmRn+rueZ/ZNZt8kc0btMba2hwYa5FaqhPTNfFOJgUZRdJMm34neMY8BEcmMYzI6L7fPdBpSBC
	ICteZDNDkyooXOSyMTnQw3ei5PDaFZMYAikiAXZPdRv04uGhilBudB+DI1quyxd/XFdjTVG3Q5Bwq
	WMvPSJQvE203XUBu6xqIP795lf03UmIJln42b4O6iFDZqUVruHpM+idBuxh3aXAYXqDlCLErFRa0n
	mRZ2q8wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasRC-00000008l84-0897;
	Tue, 08 Dec 2026 10:28:46 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasR8-00000008l74-2uba
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 10:28:44 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 18CCA4E41908;
	Tue,  8 Dec 2026 10:28:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E11E860259;
	Tue,  8 Dec 2026 10:28:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9445A11EA0C52;
	Tue, 08 Dec 2026 11:28:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725720; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OdrcCB8S2zFoHbPuvHHcgXtwP3VcfVOxRqjxm8wMSbk=;
	b=yB/QCS6XXaP7sCYZijK1X3IOma3qz7NxdTRFIU7q6b1Ioa1c/nCUM7XFABr7Pm/RJXAw71
	F0xMvujEARWPhEmWzOiJz0qpK7Rl2EF9QvRPx3DqhaqsbbDZdnvwIbyTreoKsBX4FULoDJ
	qocsF2svRaO+XJvTJAZgKlriuA+GWiiI1HINiD0hXHo1cObm60Bu0qg/xvFSi1is0gBWSE
	bpYPilyJcel3bfcQ9nCp0W9O9aV7XWU7EhazDhlzKn4DHum6/t0x+xTfTPvHGCTx2VvSbW
	lz/Z7YMKCqim2zb33mExghQZRQb4j0uSNy8n/FcBmNhjLaWJngXc01mRQDHPJg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Lee Jones" <lee@kernel.org>,  "Richard Weinberger" <richard@nod.at>,
  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Vipin Kumar"
 <vipin.kumar@st.com>,  "Viresh Kumar" <vireshk@kernel.org>,  "Artem
 Bityutskiy" <artem.bityutskiy@linux.intel.com>,  "David Woodhouse"
 <David.Woodhouse@intel.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 09/10] mtd: rawnand: fsmc: Reinitialise completion and
 sync DMA on timeout
In-Reply-To: <sashiko-outbox-254403@kernel.org> (sashiko-bot@kernel.org's
	message of "Mon, 07 Dec 2026 15:54:05 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-10-lee@kernel.org>
	<sashiko-outbox-254403@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:28:36 +0100
Message-ID: <87y0a06p7v.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_022842_886321_CA4BCDE2 
X-CRM114-Status: GOOD (  14.90  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiBhdCAxNTo1NDowNSBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTG93XSBtdGQ6IHJh
d25hbmQ6IGZzbWM6IHBhdGNoZWQgZG1hX3hmZXIoKSBwYXRoIGlzIHVucmVhY2hhYmxlIGRlYWQK
PiAgIGNvZGUKPiAtLQo+Cj4gY29tbWl0IGYyMDkwOTI5ZTYzN2E0NmRmZTc4ZmFmYzFjODNkOWI3
NDYyYTI2MWIKPiBBdXRob3I6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+Cj4KPiBtdGQ6IHJh
d25hbmQ6IGZzbWM6IFJlaW5pdGlhbGlzZSBjb21wbGV0aW9uIGFuZCBzeW5jIERNQSBvbiB0aW1l
b3V0Cj4KPiBUaGlzIGNvbW1pdCByZWluaXRpYWxpc2VzIGhvc3QtPmRtYV9hY2Nlc3NfY29tcGxl
dGUgYmVmb3JlIHByZXBhcmluZyBlYWNoCj4gRE1BIHRyYW5zZmVyIGluIGRtYV94ZmVyKCkgYW5k
IHJlcGxhY2VzIGRtYWVuZ2luZV90ZXJtaW5hdGVfYWxsKCkgd2l0aAo+IGRtYWVuZ2luZV90ZXJt
aW5hdGVfc3luYygpIG9uIHRpbWVvdXQuCj4KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25h
bmQvcmF3L2ZzbWNfbmFuZC5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvZnNtY19uYW5kLmMKPj4g
aW5kZXggMzFkYjIzNTkzZmYyYS4uNGQ1OGVkN2FkODA5ZSAxMDA2NDQKPj4gLS0tIGEvZHJpdmVy
cy9tdGQvbmFuZC9yYXcvZnNtY19uYW5kLmMKPj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcv
ZnNtY19uYW5kLmMKPj4gQEAgLTUxNCw2ICs1MTQsOCBAQCBzdGF0aWMgaW50IGRtYV94ZmVyKHN0
cnVjdCBmc21jX25hbmRfZGF0YSAqaG9zdCwgdm9pZCAqYnVmZmVyLCBpbnQgbGVuLAo+PiAgCQlk
bWFfZHN0ID0gZG1hX2FkZHI7Cj4+ICAJfQo+PiAgCj4+ICsJcmVpbml0X2NvbXBsZXRpb24oJmhv
c3QtPmRtYV9hY2Nlc3NfY29tcGxldGUpOwo+PiArCj4+ICAJdHggPSBkbWFlbmdpbmVfcHJlcF9k
bWFfbWVtY3B5KGNoYW4sIGRtYV9kc3QsIGRtYV9zcmMsIGxlbiwgZmxhZ3MpOwo+PiAgCWlmICgh
dHgpIHsKPj4gIAkJZGV2X2Vycihob3N0LT5kZXYsICJkZXZpY2VfcHJlcF9kbWFfbWVtY3B5IGVy
cm9yXG4iKTsKPj4gQEAgLTUzNyw3ICs1MzksNyBAQCBzdGF0aWMgaW50IGRtYV94ZmVyKHN0cnVj
dCBmc21jX25hbmRfZGF0YSAqaG9zdCwgdm9pZCAqYnVmZmVyLCBpbnQgbGVuLAo+PiAgCXdhaXRf
Zm9yX2NvbXBsZXRpb25fdGltZW91dCgmaG9zdC0+ZG1hX2FjY2Vzc19jb21wbGV0ZSwKPj4gIAkJ
CQkgICAgbXNlY3NfdG9famlmZmllcygzMDAwKSk7Cj4+ICAJaWYgKHRpbWVfbGVmdCA9PSAwKSB7
Cj4+IC0JCWRtYWVuZ2luZV90ZXJtaW5hdGVfYWxsKGNoYW4pOwo+PiArCQlkbWFlbmdpbmVfdGVy
bWluYXRlX3N5bmMoY2hhbik7Cj4+ICAJCWRldl9lcnIoaG9zdC0+ZGV2LCAid2FpdF9mb3JfY29t
cGxldGlvbl90aW1lb3V0XG4iKTsKPj4gIAkJcmV0ID0gLUVUSU1FRE9VVDsKPj4gIAkJZ290byB1
bm1hcF9kbWE7Cj4KPiBbU2V2ZXJpdHk6IExvd10KPiBDYW4gZG1hX3hmZXIoKSBldmVyIGJlIHJl
YWNoZWQgYXQgcnVudGltZT8KPgo+IGZzbWNfbmFuZF9wcm9iZSgpIHplcm8taW5pdGlhbGl6ZXMg
aG9zdCB3aXRoIGRldm1fa3phbGxvY19vYmooKSwgbGVhdmluZwo+IGhvc3QtPm1vZGUgYXQgMC4g
IE5vdGhpbmcgaW4gZHJpdmVycy9tdGQvbmFuZC9yYXcvZnNtY19uYW5kLmMgYXNzaWducwo+IGhv
c3QtPm1vZGUgc2luY2UgY29tbWl0IGExYjFlMWQ1YmRmZSAoIm10ZDogbmFuZDogZnNtYzogZmlu
YWxseSByZW1vdmUKPiBmc21jX25hbmRfcGxhdGZvcm1fZGF0YSIpLgo+Cj4gQmVjYXVzZSBVU0Vf
RE1BX0FDQ0VTUyBpcyAxLCBldmVyeSBob3N0LT5tb2RlID09IFVTRV9ETUFfQUNDRVNTIGNoZWNr
IGluCj4gZnNtY19uYW5kX3Byb2JlKCkgYW5kIGZzbWNfZXhlY19vcCgpIGlzIGFsd2F5cyBmYWxz
ZS4gIERNQSBjaGFubmVscyBhcmUKPiBuZXZlciByZXF1ZXN0ZWQgYW5kIGRtYV94ZmVyKCkgaXMg
dW5yZWFjaGFibGUgZGVhZCBjb2RlLgo+Cj4gU2luY2UgdGhpcyB0aW1lb3V0IGNhbm5vdCBoYXBw
ZW4gYXQgcnVudGltZSwgQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBzZWVtcyB1bndhcnJh
bnRlZC4gIFVubGVzcyBETUEgc3VwcG9ydCBpcyBnb2luZyB0byBiZSB3aXJlZCB1cCBhbmQgdGVz
dGVkLAo+IHJlbW92aW5nIHRoZSBkZWFkIERNQSBwYXRoIHdvdWxkIGJlIGNsZWFuZXIgdGhhbiBw
YXRjaGluZyBpdC4KClRoZSBjb25jbHVzaW9uIG9mIHRoaXMgcmVwb3J0IGlzIHdlaXJkLiBJZiBp
dCdzIGRlYWQgY29kZSwgdGhlbiBpdApzaG91bGQgYmUgcmVtb3ZlZC4gU28gcGxlYXNlIGZlZWwg
ZnJlZSB0byByZW1vdmUgd2hhdCBpcyAiZGVhZCBjb2RlIgp0aGVyZSBpbnN0ZWFkLgoKVGhhbmtz
LApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
