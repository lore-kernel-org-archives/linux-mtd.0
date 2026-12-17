Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8754606A32F
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gv/oto1n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gXhhvFtB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c2qAxUwURYNkXfD5Q/l8t3pE9grVpLu64ZGciWI10Bc=; b=gv/oto1nPsHQjKZk4T+x5o7r7s
	KQCdfL5DirGASSqjb4lokHFlo6UZv30McDAu9HRu+7er1Iw9GbTNe6IA4AYR1/7cjI2g5p8DVXePT
	PwBLNiFMPpRSmIMf6jtX+KC5DE3LEY3jkrDEogWOD1fbQ/3eFgSWdBqVKVNllkeLdqeZ6Ybotumbt
	O2HX+pO+et1vFIdDd4cRasqjVw6M2TDwJi5D0ROPbPW2nl9LyMKmJ6Lu3qLharZPFLV+vd3auI/pl
	fwaHWTyL1boUTNgn/kBg+NRltOlLuk1avCv4YRbsh/o/LP1YAcib0MHru4UeJ4fDG14a4QznMV2H0
	v4dIu/Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9GM-0000000GUx0-1ZAd;
	Thu, 17 Dec 2026 11:03:06 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9GJ-0000000GUwJ-31Sr
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:03:04 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0594AC072A0;
	Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7CE5D604ED;
	Thu, 17 Dec 2026 11:03:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28901103C1D48;
	Thu, 17 Dec 2026 12:02:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OyJUH5HhVArshGRLuwdaq/N2X8OCk+8zo7Xo+yydmKU=;
	b=gXhhvFtBYEYWJ7oRE1ntW5z1VF2SiUaMqKfUk6gbA8M2cWfaG0yJuC6dY1cMN4VtOYO0t/
	GkZLr/2Lvk6JC+dclCzpIOaOQLZ4JZPY0iDpz/ubMAvbx5XTOOJhWZCzoeXKOEX2YU9y2r
	a3NmKSyDKGGuvt/Q3C4S57Syv8ubz4KaAnehlmkArGTSZKgLOwO8BfHzAwGKuCL1Ylw5tS
	N4nARkkCH0G11By1FxEGSIQyj9EtW3wKCX4HTSnZyrBvlpCahfUXGUX088UNhExFWN+F1a
	p5JDvg2sOsSA786Q0pM6nV28cRK1yiyU7eDWVpBC7BKZpqXujmYOIuRMsYxNzg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Fang Xieyan <fangxy@xiaopeng.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261209134748.71300-1-fangxy@xiaopeng.com>
References: <20261209134748.71300-1-fangxy@xiaopeng.com>
Subject: Re: [PATCH v3] mtd: mtdpart: use parent_size consistently in the
 bounds check
Message-Id: <179750537679.79228.12427847698328608999.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:02:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_030303_901072_0B2D429B 
X-CRM114-Status: UNSURE (   6.53  )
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

T24gV2VkLCAwOSBEZWMgMjAyNiAyMTo0Nzo0OCArMDgwMCwgRmFuZyBYaWV5YW4gd3JvdGU6Cj4g
YWxsb2NhdGVfcGFydGl0aW9uKCkgdmFsaWRhdGVzIGEgcGFydGl0aW9uIGFnYWluc3QgcGFyZW50
LT5zaXplLCBidXQKPiB0aGUgc3Vycm91bmRpbmcgY2hlY2tzIGFuZCB0aGUgdHJ1bmNhdGlvbiBp
dHNlbGYgd29yayBvbiBwYXJlbnRfc2l6ZQo+IHNpbmNlIGNvbW1pdCA5ZTMzMDdhMTY5NTM6IHdp
dGggU0xDIGVtdWxhdGlvbiwgYWRkX210ZF9kZXZpY2UoKQo+IHNocmlua3MgbXRkLT5zaXplIHdo
aWxlIHBhcnQuc2l6ZSBrZWVwcyB0aGUgb3JpZ2luYWwgdmFsdWUuICBUaGlzCj4gbGVmdG92ZXIg
Y29uZGl0aW9uIG1peGVzIHRoZSB0d28gc2l6ZSBkb21haW5zLCBjYW4gZmlyZSBmb3IgYQo+IHN1
Yi1wYXJ0aXRpb24gdGhhdCBmaXRzLCBhbmQgaXRzIHU2NCBhZGRpdGlvbiBjYW4gb3ZlcmZsb3cu
Cj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogbXRk
cGFydDogdXNlIHBhcmVudF9zaXplIGNvbnNpc3RlbnRseSBpbiB0aGUgYm91bmRzIGNoZWNrCiAg
ICAgIGNvbW1pdDogNmZkYWVhMTllZmMyYmRmZGQ1ZDNkNTBiYjczNjg1NWZhNDlmZWQ3NgoKUGF0
Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpw
YXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0
aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
