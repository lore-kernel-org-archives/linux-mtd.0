Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99744606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jhMI/uh5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=I1vOFArr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=25gYxOGL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yUPHxBslieLdWwb+0Yjnh1b0oNMjQ7nuUvtRJ0yM5LE=; b=jhMI/uh5WzOqSURWHTRvIea1Ze
	HBplfrNtD5qBxFk+Hltpdbm3zL0Bc+KCxJHeSz21QF+kv1wihcSjOymNHmZOZ0hN3P741rEzsLBVs
	fsHw6C++fdn2GaUjoUggAs8+6ndTd5vqiVEqDzP7ZH6IfMGb7K4b5ubST23KlF1fMHimKX5/ivT5e
	U+veo8Snt/yo6J8EowPTAHY71DnTISicl32Y0ZPEZHbMFbvxbtCmqhsH9ZRoPN9QHF1S3CAu+wfVO
	YywthKh84n5hqPc3YiqmU1kRdxUNnDS/yTjKieVTmL6PNLs7v/JoVXvT+3lWdyQwftHO5BDc/pBZ1
	WlKlDV4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbC1-00000001bAQ-04BO;
	Fri, 04 Dec 2026 21:51:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBN-00000001ayV-0gZC
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:51:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=1qiEM+dvZOK4cKjpPtdFBzpcAu96lAGIiFsnlcxkylg=; b=I1vOFArrSuDM93hwhMY63LL3jQ
	x2Kmw1NIziXPQ2aJqeXGKHjl1Ia7R/uM3oG/KsrnLd+RJNy9cTG0sxbLpSCKHG5H+pSwtf0FDJpzo
	ngz1hH1zmpxNgipYKD8D/aZtAjkPAavwB9Vj0/5kvTmOPeY3uSH79adgwa4NDOm9eh/G++RhYwbos
	m9B+oohQ6B7NXEkoFTcc8uof2z7MSbUa97VeVjvpIg1I/5bgOwLEyPHt4oB3MhHS974wRtK38RUWw
	Xlwhd/utPjbRM+t6ZmHa5yzGGezO7aGHxblgU92giWh7L1PYYrvdB5Rb+yrYLAGpgFRe7dOOxf6Yi
	WSYuieBg==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBJ-0000000EpR8-0BkE
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:51:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C13A61A1969;
	Fri,  4 Dec 2026 21:51:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8E09D603C4;
	Fri,  4 Dec 2026 21:51:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F244311EA17C9;
	Fri, 04 Dec 2026 22:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421062; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1qiEM+dvZOK4cKjpPtdFBzpcAu96lAGIiFsnlcxkylg=;
	b=25gYxOGL5Yq3Pv3IuXZF+pPdfeoJo5KhrXv4Hlu+WEG2WmBF94cOEMws3Vt0y0ndwcrb3W
	RUlqTurAaDeyGvA8rr7XQonLGF8kqaROc2h/IuZ8tYLARJk9Ao33EkdjwSh8skx1SBm1EF
	WbN+WGJLIdIiQvw1qCWkdRaHS9HsQNIisBhaa5X8NtPvrQbnf/kuHY8i6WyvzuDSihHu7M
	5UGbyZPFEkCF3Y/LMlip6Pf9YRfR91tFOCUTBJTZ1N7dqJzu+zD5+l0F3gdwEzGezpYSeY
	tw1KwWeKpnI9nkPp7J9fLNRtf+0Dtkf/vFhBshyut2gdnWaroiIHquFFlcKzwg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, tsbogend@alpha.franken.de, 
 Orgad Shaneh <orgads@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linusw@kernel.org, kaloz@kernel.org, 
 ulli.kroll@googlemail.com, john@phrozen.org, nico@fluxnic.net, 
 dwmw2@infradead.org, corbet@lwn.net, linux-doc@vger.kernel.org
In-Reply-To: <20261126085906.814373-1-orgads@gmail.com>
References: <20261126085906.814373-1-orgads@gmail.com>
Subject: Re: [PATCH v5 0/4] mtd: point() for cfi_cmdset_0002, on simple
 maps only
Message-Id: <179642105879.1389060.5208384239146225230.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_215104_977514_7A073901 
X-CRM114-Status: GOOD (  10.55  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyNiBOb3YgMjAyNiAwODo1OTowMiArMDAwMCwgT3JnYWQgU2hhbmVoIHdyb3RlOgo+
IGpmZnMyIHNjYW5zIGEgZmxhc2ggaW4gcGxhY2UgdGhyb3VnaCBtdGRfcG9pbnQoKSB3aGVuIHRo
ZSBjaGlwIGRyaXZlcgo+IG9mZmVycyBpdCwgYW5kIGNvcGllcyBldmVyeSB1c2VkIGVyYXNlYmxv
Y2sgb3RoZXJ3aXNlLiBjZmlfY21kc2V0XzAwMDIKPiBoYXMgbm8gcG9pbnQoKSwgc28gYW4gT2N0
ZW9uIENONjYzNSBib2FyZCB3aXRoIGEgMTAwIE1CIGpmZnMyCj4gcGFydGl0aW9uIG9uIGFuIDgt
Yml0IE0yOUVXIHNwZW5kcyAxNS0zMCBzIG1vdW50aW5nIGl0IGF0IGV2ZXJ5IGJvb3QuCj4gCj4g
MS80IGxldHMgcG9pbnQoKSB0aHJvdWdoIG9ubHkgZm9yIG1hcHMgcmVhZCB0aHJvdWdoIHRoZSBz
aW1wbGUKPiBhY2Nlc3NvcnM7IGNmaV9jbWRzZXRfMDAwMSwgbHBkZHIsIG1hcF9yYW0gYW5kIG1h
cF9yb20gcG9pbnQgdG9kYXkgYXQKPiBtYXBzIHdob3NlIG93biBhY2Nlc3NvcnMgc3dhcCBieXRl
cywgc3dpdGNoIHBpbnMgb3IgbG9jayB0aGUgYnVzLgo+IDIvNCBhZGRzIHBvaW50KCkgdG8gY2Zp
X2NtZHNldF8wMDAyIGJlaGluZCB0aGF0IGdhdGUuCj4gMy80IGdpdmVzIGVhY2ggT2N0ZW9uIGZs
YXNoIGRldmljZSBpdHMgb3duIG1hcC4KPiA0LzQgbGV0cyB0aGF0IG1hcCB1c2UgdGhlIHNpbXBs
ZSBhY2Nlc3NvcnMgd2hlbiBubyBlTU1DIHNoYXJlcyB0aGUKPiBib290IGJ1cy4gMy80IGFuZCA0
LzQgYnVpbGQgYWxvbmUsIGJ1dCA0LzQgb25seSBwYXlzIG9mZiB3aXRoIDEvNCBhbmQKPiAyLzQs
IHNvIHRha2luZyBhbGwgZm91ciB0aHJvdWdoIG10ZCB3aXRoIGFuIGFjayBmcm9tIFRob21hcyBz
ZWVtcwo+IHNpbXBsZXN0Lgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG10ZC9uZXh0LCB0aGFua3Mh
CgpbMS80XSBtdGQ6IG1hcHM6IG9ubHkgcG9pbnQoKSBtYXBzIHJlYWQgdGhyb3VnaCB0aGUgc2lt
cGxlIGFjY2Vzc29ycwogICAgICBjb21taXQ6IDkxNmEyM2MzY2UyZDBkMWFiNDhkZDU3ZjNjMTk2
MjYwMDM4NmU3NTIKWzIvNF0gbXRkOiBjZmlfY21kc2V0XzAwMDI6IGltcGxlbWVudCBwb2ludCgp
IGZvciBzaW1wbGUgbGluZWFyIG1hcHMKICAgICAgY29tbWl0OiA0ZTU0NTdmY2JjMTRkMjFlN2Mw
MDRjMzE1OWU3OGZjNjM4MzgwMjllClszLzRdIE1JUFM6IE9jdGVvbjogZmxhc2g6IGFsbG9jYXRl
IHRoZSBtYXAgcGVyIGRldmljZQogICAgICAobm8gY29tbWl0IGluZm8pCls0LzRdIE1JUFM6IE9j
dGVvbjogZmxhc2g6IHVzZSB0aGUgc2ltcGxlIG1hcCBhY2Nlc3NvcnMgd2l0aG91dCBhIHNoYXJl
ZCBlTU1DCiAgICAgIChubyBjb21taXQgaW5mbykKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxh
YmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJv
dmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1p
cXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
