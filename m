Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36C3606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4RC9o+Yl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hi2G7haG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LKkDSNP7d/n/FW8AMtvf6Mtms5fRZKgi9JPqUegaPbk=; b=4RC9o+YlPKLCWIDPYwVl2BmL20
	ZhMgA3vO5UXWXj5VV8w6BJluMkTDYR+BXy50IEbcAOD7xuGOInZRy27goWvd7H4mWV8sz+QRNJ3zh
	ri8DQRPr3kNSSSmdXGn/AJku/frtQpWzEkdzFbsuGH8Oydqt3fjIidKJuqVKrGHmxHDjit8Qlaf9Z
	Ra5/MoI5i/Vk++7uTP0xY7cgnoQKMh77W6hJP5xVc95XFHhhFkS2V2YklecwIL79ApdGQzbYL1dPc
	b+hqT9lyTe5OuIPl4etB4Ggg8AhxbaEBf3At6FF79Bssyj3WJEI6XUPJTIMIbKOoatLU+voH1LQA/
	PKuLokvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaui-00000001XOn-0Edz;
	Fri, 04 Dec 2026 21:33:57 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauN-00000001XH6-3pKD
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:45 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 405D8C026DC;
	Fri,  4 Dec 2026 21:33:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3D15D603C4;
	Fri,  4 Dec 2026 21:33:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1C8DF11EA1941;
	Fri, 04 Dec 2026 22:33:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420009; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WBHznRnSictzzAu91Cr6O4fsRqn8mnCK6B+zZGNFn6s=;
	b=Hi2G7haGSdG5mnYkUTbMARJa/pIoSdF8n9KkGuwTT4DQEap/GNDWb9hkyg8Tx+pidyOtHB
	Zfkewh6RUccYqYS59LELjqRwB3EKNPgLaqqSXr7sISihkFYy30I6X3Ozn392OYgeVl0p+5
	TcI8lx1GZxKnATwGpeyixAXOgyLIO2CklQU42ZLE2oSzvvaFMoYyKcQ5Rzt+x8K+i5XNhM
	clbJ5KxxHLXNLDMEVpIkDqzMWDAXLs5rCnsa6EKE10RwMcnIAoo9nnJMSYbUui4Sq0S8ds
	DzFzNBX7cNrw1p1h+zr79N20tobbIiQy1I3J0lrI6bnXUue9Z5YtuEpL9MJrDg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Sricharan R <quic_srichara@quicinc.com>, 
 Md Sadre Alam <quic_mdalam@quicinc.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108-submit-qcom-nand-child-probe-errors-v1-v2-0-4a8704cbf7b4@gmail.com>
References: <20261108-submit-qcom-nand-child-probe-errors-v1-v2-0-4a8704cbf7b4@gmail.com>
Subject: Re: [PATCH v2 0/4] mtd: rawnand: qcom: unwind failed child
 initialization
Message-Id: <179642000570.1379194.9641439270893335662.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133336_155936_3249D0B2 
X-CRM114-Status: UNSURE (   7.98  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCAwOCBOb3YgMjAyNiAxNTo0MjowNyAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gS2VlcCB0aGUgc2hhcmVkIEJBTSB0cmFuc2FjdGlvbiB1c2FibGUgd2hlbiByZXNpemluZyBp
dCBmYWlscywgdmFsaWRhdGUKPiB0aGUgYm9vdC1wYXJ0aXRpb24gbGF5b3V0IGJlZm9yZSBwdWJs
aXNoaW5nIGEgY2hpcCwgYW5kIHByb3BhZ2F0ZSBjaGlsZAo+IHByb2JlIGZhaWx1cmVzIGFmdGVy
IHVucmVnaXN0ZXJpbmcgYW55IHByZXZpb3VzbHkgcHVibGlzaGVkIGNoaXBzLgo+IAo+IFRoZSBm
aXJzdCB0aHJlZSBwYXRjaGVzIGZpeCBsYXlvdXQgdmFsaWRhdGlvbiwgYWxsb2NhdGlvbiBmYWls
dXJlIGFuZAo+IGNvbnRyb2xsZXItd2lkZSBwcm9iZSB1bndpbmQuIFRoZSBmb3VydGggc2NhbnMg
ZXZlcnkgY2hpcCBiZWZvcmUKPiBwdWJsaXNoaW5nIGFueSBNVEQgZGV2aWNlcywgc28gaW5pdGlh
bGl6YXRpb24gY2Fubm90IHJhY2Ugd2l0aCBJL08KPiBvbiBhbiBlYXJsaWVyIGNoaXAgdXNpbmcg
dGhlIHNoYXJlZCBjb250cm9sbGVyIHN0YXRlLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQv
bmV4dCwgdGhhbmtzIQoKWzEvNF0gbXRkOiByYXduYW5kOiBxY29tOiBwYXJzZSBib290IHBhcnRp
dGlvbnMgYmVmb3JlIHJlZ2lzdGVyaW5nIE1URAogICAgICBjb21taXQ6IDQ4NGYyZTQzMTFkNjEw
MTJjOWRhYWIxY2JlMmYyZWVmZjAwMDc4Y2UKWzIvNF0gbXRkOiByYXduYW5kOiBxY29tOiByZXRh
aW4gdGhlIEJBTSB0cmFuc2FjdGlvbiBpZiByZXBsYWNlbWVudCBmYWlscwogICAgICBjb21taXQ6
IDJiMjBkMGJjZDE5MDVjZDAyNDkwZTBkYzE4YjU4ZTk3NWY1YzJlZDUKWzMvNF0gbXRkOiByYXdu
YW5kOiBxY29tOiB1bndpbmQgcmVnaXN0ZXJlZCBjaGlwcyBvbiBjaGlsZCBwcm9iZSBmYWlsdXJl
CiAgICAgIGNvbW1pdDogM2JhYTAzNzc0YThlOGEwZDM1MzY0NmYxOTA2NjQ2Y2EyNWYyYTdmNQpb
NC80XSBtdGQ6IHJhd25hbmQ6IHFjb206IHNjYW4gYWxsIGNoaXBzIGJlZm9yZSByZWdpc3Rlcmlu
ZyBNVEQgZGV2aWNlcwogICAgICBjb21taXQ6IGZjYTRjNzg2YTc4NDMwZWU0YWYxODllNzFmMTcz
OTI1ZTI5OTdmNjUKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5n
aXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2Jv
dCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRp
c2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtbXRkLwo=
