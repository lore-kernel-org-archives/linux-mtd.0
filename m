Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90497606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rggh4MBd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oR6w3Q0i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P6J1303Jqte4z92HC72fdT0dM+qozk7IiiOMc1IF/ys=; b=Rggh4MBdkdSIKrPqrrm4fHtqhf
	ugbwLtp3d8mkJ9dYJLCJWw/8kXmoY0HeMnki7X97YnE5tjC0j1aHjPspjbBB6ddKA6biWQpYVVNnT
	5EFRSJd0koj6gSk2oTFJ9/YfSuG1bT04tMzGVqjuJpRza+SNI3fFOUwDCZjzne68bLSjyk8/OVkrb
	YlQ0DcknDgVuUQLgnslD5egpU8vCIPvoHZVWbkYOsMljtFMwNpBCsm/RMx6MdcIk/D1LtMcIYKS7H
	I/oDxcm7e2G9W8Brl3rpBO1Dg1rV9TZgzaI6GyrT4+YONH5CEONR5bneAa9JC5vCuXVBLjBGNJHoh
	AqfMbcSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9l2-0000000Gaf4-0IPZ;
	Thu, 17 Dec 2026 11:34:48 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9l0-0000000Gady-0YAj
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:34:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 34561C072A0
	for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 11:26:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A9551604ED;
	Thu, 17 Dec 2026 11:26:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8B58F103C0B34;
	Thu, 17 Dec 2026 12:26:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506781; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Vb7B5xSEv+MsxLtNmrVz8qQsdw/YpMJPKDy/TilzVYA=;
	b=oR6w3Q0i7xJxLrTHF4W1RZlfnA5fGNroTLZzK8HPC7XtUhd44QHH0elABTkL32WkAvajdt
	AzSExUbYgB7R+PZfA7Xd2i0Q1VAkqNM6qfjHCTebp+vpqh2RFpJ6ooNAbFYywkHP/HE1el
	vJ4nbJd7n2jV/5nH0yOR33wwtLf6rTLqja/8vfz9ktI1xtXzfTJqhnGJAGxdcupbpBv9mK
	CbQEmeapKruenA2IFBt3KiTKMM/6XsT7htwQAhj1xq4ruXpZBTsd/anfzu3zVy8V6K0B+Y
	mtvYg0mSNnFV1zKhM8VzbuN8mZVqLEoaIPAkMtzEswf+rOmUm0LaS8ztt2Un/A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217050823.22738-1-fangxy@xiaopeng.com>
References: <20261217050823.22738-1-fangxy@xiaopeng.com>
Subject: Re: [PATCH v2 0/2] mtd: rawnand: diskonchip: fix parts[]
 under-sizing
Message-Id: <179750677845.120437.10029863433241940431.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033446_318820_68536046 
X-CRM114-Status: UNSURE (   8.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAxNyBEZWMgMjAyNiAxMzowODoyMSArMDgwMCwgRmFuZyBYaWV5YW4gd3JvdGU6Cj4g
Q2hhbmdlcyBzaW5jZSB2MToKPiAtIEZpeCB0aGUgc3ViamVjdCBxdW90ZWQgaW4gdGhlIEZpeGVz
OiB0cmFpbGVyIChTYXNoaWtvIC8gTWlxdWVsIGZlZWRiYWNrKS4KPiAtIEFkZCBMaW5rOiB0YWdz
IHJlZmVyZW5jaW5nIHRoZSB2MSBtZXNzYWdlcy4KPiAtIE5vIGNvZGUgY2hhbmdlcy4KPiAKPiBC
b3RoIHBhdGNoZXMgZ3JvdyBhIHN0cnVjdCBtdGRfcGFydGl0aW9uW10gc3RhY2sgYXJyYXkgaW4g
dGhlCj4gRGlza09uQ2hpcCBHMyBkcml2ZXIgdG8gbWF0Y2ggdGhlIG51bWJlciBvZiBlbnRyaWVz
IGl0cyBwYXJ0c2Nhbgo+IGhlbHBlciBjYW4gcHJvZHVjZSB3aGVuIHNob3dfZmlybXdhcmVfcGFy
dGl0aW9uIGlzIHNldC4gIFdpdGggdGhlCj4gcGFyYW1ldGVyIGVuYWJsZWQgdGhlIGxhc3QgZW50
cnkgc2NyaWJibGVzIHBhc3QgdGhlIGNhbGxlcidzIGFycmF5Owo+IHRoZSBkZWZhdWx0IHBhdGgg
aXMgdW5hZmZlY3RlZC4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEK
ClsxLzJdIG10ZDogcmF3bmFuZDogZGlza29uY2hpcDogc2l6ZSBpbmZ0bCBwYXJ0c1tdIGZvciB0
aGUgd29yc3QtY2FzZSBwYXJ0aXRpb24gY291bnQKICAgICAgY29tbWl0OiAzNzQwNTI2NTFmYjJm
ZDk4NDQ3NzBiZjYyZjBmYTg3OTlkMjQwNmI3ClsyLzJdIG10ZDogcmF3bmFuZDogZGlza29uY2hp
cDogc2l6ZSBuZnRsIHBhcnRzW10gZm9yIHRoZSB3b3JzdC1jYXNlIHBhcnRpdGlvbiBjb3VudAog
ICAgICBjb21taXQ6IGFlNmU5MTFmOGRiZDMyNTBmNmE4ZWRhNDdiYjJhM2I0YzEwNGUwODIKClBh
dGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUK
cGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkg
dGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGlu
ZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
bXRkLwo=
