Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762F0606A338
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUC58K/j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tvywrCr3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x8Ifm4785ygPhnbdkBdoxD2daC3gf0qOHnMSiQr+K7g=; b=oUC58K/jD5OyMwFoZ1SbU3AKCB
	TDaxSkJR/8KV4yWGY2UEcoz7AOkV873c+LkDiO5xUNYaJeAH4oTD+Fi7YOOjL5/6GXIvFBD4uMM1V
	G2x2afcRRy49oI3/1KCKRPtuMa5XgREq2X8EO1JQpVKpC3WLwu7kspi7VWEn87VHVLS6JnoazrpL4
	NxhVrIr4YZpxjxOwyfx8jRoA263kD7KlIXyaMVAi918xa/bysRMrJg0+TKhAVryuQVHyj3+stzBCR
	hmGiyDFgVTatzomZyQUgk2DDoPF+zBN3ugk82y25aBfea051bVwXdkDAexg4INuVEApxktq7l4veM
	IbiGTB8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFG-0000000Bemg-0t1f;
	Wed, 09 Dec 2026 10:49:58 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFD-0000000Beif-3Uic
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:49:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E20461A19E2;
	Wed,  9 Dec 2026 10:49:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B09E9601DE;
	Wed,  9 Dec 2026 10:49:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6DEFE11ED0930;
	Wed, 09 Dec 2026 11:49:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813392; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=L+25TNrw83AO3wQYuOhji5vGWjtuBx9/dIyu2myDh8Y=;
	b=tvywrCr3ZTOhOepVok2NrWv+zz+ZzpJJMMgOOtlxixUfDVIhgud0lcaq9ArcNs/SRM/4or
	VBOWk34YbCEq4CBPsgogZDZt3vu3l+8td1cDSDVUdG3rq6lFQsKtp+0ZXCyuJLAQLLL5Y6
	Ad/ErAXGqusunGSl7WqPvM26Q/CYlQoTVOrGDAcOiD57BMjVGOym8A0m8NZTghEmpwvH0T
	OdTVOoz1ry2nqGzEsWZOCUI2GN3swGey9h9WuMIw0ormFlUmYfD49nQnx7pQVnLX7y9pPC
	sCNa8LY3o4kSzP3Zh6MuBSt8Gq3thlec5LCEB8cQ9S6NvT25K//l16KMxuDSlA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 shao.mingyin@zte.com.cn
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, linusw@kernel.org, 
 pengpeng@iscas.ac.cn, fthain@linux-m68k.org
In-Reply-To: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
Subject: Re: [PATCH 0/4] mtd: fix SSFDC probing and AFS/RedBoot partition
 parsing
Message-Id: <179681338729.2394714.4501832442389901547.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024956_173569_F508AC77 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAwNyBEZWMgMjAyNiAyMjozMjo1OCArMDgwMCwgc2hhby5taW5neWluQHp0ZS5jb20u
Y24gd3JvdGU6Cj4gVGhpcyBzZXJpZXMgZml4ZXMgZm91ciBpbmRlcGVuZGVudCBpc3N1ZXMgaW4g
dGhlIE1URCBjYXJkLXByb2JpbmcgYW5kCj4gcGFydGl0aW9uLXBhcnNpbmcgY29kZS4gIEVhY2gg
Y2hhbmdlIGlzIHNlbGYtY29udGFpbmVkIGFuZCBjYW4gYmUKPiBhcHBsaWVkIGluIGFueSBvcmRl
cjsgdGhlcmUgYXJlIG5vIGRlcGVuZGVuY2llcyBiZXR3ZWVuIHRoZSBwYXRjaGVzLgo+IAo+IFBh
dGNoIDEgcmVzdG9yZXMgdGhlIGJhZC1ibG9jayBjaGVjayBpbiB0aGUgU1NGREMgQ0lTIHByb2Jl
LiAgVGhlCj4gbmVnYXRpb24gd2FzIGxvc3Qgd2hlbiB0aGUgZGlyZWN0IGJsb2NrX2lzYmFkIGNh
bGxiYWNrIHdhcyByZXBsYWNlZCBieQo+IHRoZSBtdGRfYmxvY2tfaXNiYWQoKSB3cmFwcGVyLCBz
byB0aGUgQ0lTIHdhcyBvbmx5IHJlYWQgZnJvbSBibG9ja3MKPiByZXBvcnRlZCBiYWQgYW5kIGEg
aGVhbHRoeSBjYXJkIG5ldmVyIGF0dGFjaGVkLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG10ZC9u
ZXh0LCB0aGFua3MhCgpbMS80XSBtdGQ6IHNzZmRjOiBmaXggaW52ZXJ0ZWQgYmFkIGJsb2NrIGNo
ZWNrIHdoZW4gcHJvYmluZyB0aGUgQ0lTCiAgICAgIGNvbW1pdDogMjZhMWJhYTYxMWQyMGI3ZjBk
NmU2OTdlYmNhZDllNDJiZDhjYTExMQpbMi80XSBtdGQ6IGFmczogcmVqZWN0IHVudGVybWluYXRl
ZCB2MSBpbWFnZSBuYW1lcwogICAgICBjb21taXQ6IDRkZGI3MjFhMDgzN2JiMjA5MjJmNDg0ZWI5
MWQyMmNjODk4N2M5NWUKWzMvNF0gbXRkOiBhZnM6IGRvbid0IGNvdW50IGhpZGRlbiBTSUIgZW50
cmllcyBhcyBwYXJ0aXRpb25zCiAgICAgIGNvbW1pdDogNTcxY2NmNjUzNjljNTZhZWQ5NGUzNWQ4
MTBhZmE2ZGFlMjNjNzBmZQpbNC80XSBtdGQ6IHBhcnNlcnM6IHJlZGJvb3Q6IGF2b2lkIE5VTEwg
ZGVyZWZlcmVuY2UgZm9yIGFuIGVtcHR5IEZJUyB0YWJsZQogICAgICBjb21taXQ6IGE4NDNhYzMy
NzdiZWRkNTNkNWUyMTBlOWUzMzVmMDU4ZWJiNmQ5OTUKClBhdGNoZShzKSBzaG91bGQgYmUgYXZh
aWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAo
cHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMs
Ck1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
