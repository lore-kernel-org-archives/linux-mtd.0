Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEAE606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2q0UNhvl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BaW8Xw9d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TzWBtMBT0yRkhZpizRndIru+cxVlv797WeRpvgh4E1w=; b=2q0UNhvlkHl+yq2NRDi7J2Ouzn
	rBaN6nVnpZy3oMp0stx7rePJbz6tRbrpe7zTuO/VXxF6JbMfAPYGKjtiZcJiL0CebBZE/BFOh5A+n
	SFzaLAS/QnSxApaN/HSnMqqv924i+R8dMpS/oC+7ZviUtdvWaKn8STGj9tGfJ5Bkpj95xxWDwyzif
	Ogda93b4TqkX/p5+1iV+ZvijEbzPjaGwgyziDMXoX5wbXTaJENAlyzGadXYMhBN2GogzYqpGAZjLf
	85CVXgtuScUuh38yP6Xzqr7+AfcJXft0y8ZamD+23oioe7pdpLuASrcwcGzJBDj0jP4mvhtiT5D4z
	z8StDS8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBC-00000001ava-0eFF;
	Fri, 04 Dec 2026 21:51:00 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAm-00000001alN-2uBF
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:50:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 265FF1A1965;
	Fri,  4 Dec 2026 21:50:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E6CF0603C4;
	Fri,  4 Dec 2026 21:50:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6C3B511EA17E9;
	Fri, 04 Dec 2026 22:50:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421026; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SK7fB1xvEbH0dQjcni5qG3ZkCALGCRpLryj8ui0zop8=;
	b=BaW8Xw9dY8kxGpu6GQUpbpBfQzZihhbmBJ3Qf7zjyT6KL2/k9LGOvcIFlnavcR2RWmFnIG
	E+HTsacyiEFNMK9qF09rPmpIr2AJYekfTFDJFLKsmzEBmlUOu3rgSRqiWMfiEwaJSiIv7v
	MKw6rx4GtN/UVOKuU5YRPZfXChkuFsrWhwAsTE4w6jKXcjM2budvkhrKGVXhI5XRawz0CV
	X6U4hbIyRmFnfUL+/WlEJ1LiGeV5KCwWlueBW70I5bU/OYUCPGfyU58o429SQx+SxR/cPG
	+Vw0MaOWbMRCBvnr1vTaGtavxXXTr6PVN5MdZZ1J5XxBMEOrGGMKM1fSX3r2gA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 shao.mingyin@zte.com.cn
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261201225046814_l7P_pKitpwLv0fPKbc5_@zte.com.cn>
References: <20261201225046814_l7P_pKitpwLv0fPKbc5_@zte.com.cn>
Subject: Re: [PATCH] mtd: parsers: tplink_safeloader: prevent out-of-bounds
 table reads
Message-Id: <179642102312.1389060.6582636738632151234.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135034_257011_E939241C 
X-CRM114-Status: UNSURE (   9.93  )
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

T24gVHVlLCAwMSBEZWMgMjAyNiAyMjo1MDo0NiArMDgwMCwgc2hhby5taW5neWluQHp0ZS5jb20u
Y24gd3JvdGU6Cj4gVGhlIFNhZmVMb2FkZXIgcGFyc2VyIHN0YXJ0cyBzY2FubmluZyB0aGUgcGFy
dGl0aW9uIHRhYmxlIGF0IG9mZnNldCA0Lgo+IFRoZSByZWFkIGhlbHBlciBhbGxvY2F0ZXMgc2l6
ZSArIDEgYnl0ZXMgYW5kIHdyaXRlcyBhIE5VTCBhdCBidWZbc2l6ZV0sCj4gYnV0IHRoZSBzY2Fu
IGRvZXMgbm90IGNoZWNrIGl0cyBzdGFydGluZyBvZmZzZXQgYWdhaW5zdCB0aGUgdGFibGUgbGVu
Z3RoLgo+IAo+IElmIHNpemUgaXMgbGVzcyB0aGFuIDQsIHRoZSBmaXJzdCBzc2NhbmYoKSBzdGFy
dHMgcGFzdCB0aGUgYnVmZmVyLiBJZgo+IHRoZSBsYXN0IGVudHJ5IGlzIGZvbGxvd2VkIGRpcmVj
dGx5IGJ5IHRoZSBOVUwgaW5zdGVhZCBvZiBhIG5ld2xpbmUsIHRoZQo+IGJ5dGVzICsgMSBzdGVw
IHNraXBzIHRoZSBOVUwgYW5kIGNhbiBwdXQgdGhlIG5leHQgc3NjYW5mKCkgcGFzdCB0aGUKPiBi
dWZmZXIuIEJvdGggY2FzZXMgY2FuIGNhdXNlIGEgS0FTQU4gc2xhYi1vdXQtb2YtYm91bmRzIHJl
cG9ydCBpbgo+IHZzc2NhbmYoKS4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBtdGQvbmV4dCwgdGhh
bmtzIQoKWzEvMV0gbXRkOiBwYXJzZXJzOiB0cGxpbmtfc2FmZWxvYWRlcjogcHJldmVudCBvdXQt
b2YtYm91bmRzIHRhYmxlIHJlYWRzCiAgICAgIGNvbW1pdDogNDc4N2JiYTNkMTI5ZGQ0OTFjOTg4
N2Q3YjU5MTJlMjc4NWJiNGRkMAoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRk
L2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0
IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
