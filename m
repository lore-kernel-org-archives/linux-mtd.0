Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C33606A339
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 07:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHQu7ZjJ;
	dkim=fail reason="signature verification failed" header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=UxAsOLbC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=QlsngfF6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YKfBzCL0a7myMbiD8u4MmXJSrcwhuQNvn2mtkoWMHtA=; b=YHQu7ZjJ8FHKuyDJ09GHQHq1P6
	XOSkcrtd8Wm1gSXRAm0ObNiCDrTh/7qaO3jy/ZQ5DuOH2sFR15+7q2P15DPVghYVDnJSNR2QKWLrE
	mF5dZj9xDsxFyevnLiSypJq4Y7tR9+bwqA+2iHY8sOawvfJHMXo8veAFbY+9vPv+L6RQTsvsvMAaB
	gZMLEQJlzYKUvrUyDmpT4mobQ0ndsnQQNWSo07KHbQcQyA2+9jEuN/+GhcGDixAQ0qAjh9EQdYDBq
	XqhfRuwWUA/mQj9J1NmeQF5Yrx2iL9yo0zwfZJEPz4gnvNJnxIEEtEJ3W/oEAKYnVc9P3KqzA7NZs
	net5EQxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6D8-0000000G0HT-0P0X;
	Thu, 17 Dec 2026 07:47:34 +0000
Received: from mail.mainlining.org ([5.75.144.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6D5-0000000G0Gm-1n0W
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 07:47:32 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797493642; bh=9Asm50R6fYBWVjMPqjiTDxS
	Y2MX8rW9g6HxqQY2BIkI=; b=UxAsOLbC5f8Z1hbthfvnY3gs86MlrSRk0MVCgxMILLPNxFJyIn
	9tTU21S2SF002gK+ziLL2HOgQC61uZtdTgCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797493642; bh=9Asm50R6fYBWVjMPqjiTDxS
	Y2MX8rW9g6HxqQY2BIkI=; b=QlsngfF6W7w2XKaObR468kmZv7Gp54w8iZanGzBGyaYvalV/wA
	jYEVGFPEtleduj0RDnMLu/Ej4uTEP48VGuRyQjci6oomFCI3zMHPZva0Qa9Yg/pzEX1CTNTglxB
	pyytTpxWigheaqYZeAa/AVPtCb8mJMEDbtLMwlSDVs/xIVkw7E7R37Il+XGMB6Rd6WuPG9UKAAU
	9qi2QSCGo7CON9RGDadB1xpu8on/C8+BGVCYsMb2tZ3QqmKdzUtqVyPHU9TLAEqcVK36lQOozho
	UsMB+QgcU16TV7jzR4EKBuaHH2P+UvcMeOa2uDb3XlfkfoObNBgCfRZv7i1IXjWlBIA==;
Message-Instance: m=1; h=sha256:tl0ssyXLeYSyDoD9mG6eYZfZ4zFQCPRDOKjk5WQA
	B1c=:rwnqQyj83JuXbnpqlRQVSLoSrYvQkM6npuJbT7KKpek=;
DKIM2-Signature: i=1; m=1; t=1797493642; d=mainlining.org; mf=PHNldG90YXVA bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHJkdW5sYXBA aW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+, PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+,PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQu b3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHJpY2hhcmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRp LmNvbT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5r ZXJuZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2 Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:xAlMY7OgphXz7Bt4 Md58CZpVbCAD2xUx2KEcJ8DGmfbvbaZf45djgZXflJs5vO0Uf75zB/xB3N/bUikqk5Y2CQ==| v2-mldsa44-20261206:mldsa44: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 AAAAAAAAAA8iLzk=|v2-rsa-20261206:rsa-sha256:Lx6+8KcgRZ9lFfwLIq7ubd4dYquz
 oS118rD3PggrlryAgqFL+MM1v4OoJP8jrM+TLpqPsZz+vf+9Og0yG8Kxkf50l1rvu/cdbmgh Mk2UXemWU0zuFmXnzAAQrH9cLgVVXzEv+weW1FY00o/hYEekGS+Od89fFaMAjvtb3h4mBY2Z SZwoR19m66UQ+4vbPiagnHISnOlKUcU83/F1PZhvZnCPUQ7u3P/VRsor+Zu+XuTufcDdSUaP qdWUrjDe21VxcCnLFiR0QMUw31J5IL4lluDbhqxgSJoriKtvfTSmmq5IYKy61PN53Av6sXsg rt2MMLbYsinWy3CRUPyxESzKHw==;
Message-ID: <1fbb0a30-58a6-4124-8e8f-841fa747b487@mainlining.org>
Date: Thu, 17 Dec 2026 10:47:21 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] dmaengine: Add support for immediate commands
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Richard Weinberger <richard@nod.at>,
 Vignesh Raghavendra <vigneshr@ti.com>, dmaengine@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
 <871p7hb9ss.fsf@bootlin.com>
Content-Language: ru-RU, en-US
From: Nickolay Goppen <setotau@mainlining.org>
In-Reply-To: <871p7hb9ss.fsf@bootlin.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234731_483828_AB59B02E 
X-CRM114-Status: UNSURE (   9.69  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CjE2LjEyLjIwMjYgMTc6MDUsIE1pcXVlbCBSYXluYWwg0L/QuNGI0LXRgjoKPiBIaSwKPgo+IE9u
IDExLzEyLzIwMjYgYXQgMDA6MTM6MDUgKzAzLCBOaWNrb2xheSBHb3BwZW4gPHNldG90YXVAbWFp
bmxpbmluZy5vcmc+IHdyb3RlOgo+Cj4+IFRoZSBJUEEgdjIueCBibG9jaywgZm91bmQgb24gc29t
ZSBvbGRlciBRdWFsY29tbSBTb0NzLCB1c2VzIEJBTSBETUEgdG8KPj4gc2VuZCBhbmQgcmVjZWl2
ZSBwYWNrZXRzIGZyb20gdGhlIEFQLiBJdCBhbHNvIHVzZXMgQkFNIHRvIHJlY2VpdmUKPj4gY29t
bWFuZHMgZnJvbSB0aGUgQVAgKGFuZCBwb3NzaWJseSB0aGUgbW9kZW0pLiBUaGVzZSBjb21tYW5k
cyBhcmUKPj4gZW5jb2RlZCBhcyAiSW1tZWRpYXRlIENvbW1hbmRzIi4KPiBIb3cgc2hvdWxkIHRo
ZXNlIHBhdGNoZXMgYmUgYXBwbGllZD8gQ2FuIEkgdGFrZSB0aGUgbXRkIHBhdGNoIGFsb25lIG9y
Cj4gd2lsbCBpdCBicmVhaz8gSWYgSSBjYW5ub3QsIGhvcGVmdWxseSB0aGUgZmlyc3QgZG1hIHBh
dGNoIGNhbiBiZSBhcHBsaWVkCj4gdGhpcyBjeWNsZSwgb3RoZXJ3aXNlIEknbGwgbmVlZCBhbiBp
bW11dGFibGUgdGFnLgpZb3UgY2FuIGFwcGx5IHRoZSBmaXJzdCBwYXRjaCBhbmQgdGhlIG10ZCBw
YXRjaAo+IFRoYW5rcywKPiBNaXF1w6hsCgotLSAKQmVzdCByZWdhcmRzLApOaWNrb2xheQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
