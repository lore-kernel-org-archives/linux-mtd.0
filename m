Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162FC606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1CnNsHB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aqKKkDmp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nzJIENi4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qur7wvx6nUi6+sul1yHZT/1GSVwFzdSqY1Y0v7hMsow=; b=z1CnNsHBqSlKe6E9ZIP06Ij8HT
	xqGKWHja9wv8M0Z2yu9Bm7GPL06uIZDB+vc1a7AlIVMgs76wMITw+o8qnqqtjEE9NH0HB+cbrR1RT
	Xfb/XMvJ+EVT3MCGvtcnO5w///px6K5MsBGhpKl1QfI9yL5h6MUVZEMpQzQo6o7C8ngpGi7D3BI04
	hHhdjz8GQEvz41vSlf4afnAR9j64QClzkTyfEGDLC1HiGs3qoisXyVgodRKXbsaxKzjTvLNJtVm6M
	qms0S9mchsFwzPP0gvP78Ms8yJJC23Nx97vt5t/S87omO4b6VgK2AiBBg1I0UatSSqiWaBY7Xd1mN
	g6XLvd9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawI-00000001YU8-3IOG;
	Fri, 04 Dec 2026 21:35:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav9-00000001Xit-13kE
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=D8Q1RWnIwImSakn4coGA195HwP7upOmwhKbb8WRYW0A=; b=aqKKkDmp4AGUHuI+KXlUyKqFDA
	H19uMvObOQ53RJPtLWNKNQ2oj7JCto8NAJbBYiByq47TBd938R6ZouKn0y6iRjHAdrdcB8gYQY68D
	1vls8tiVMtiMVUa8NUXK8jORkFQ3jSbS/6S7KKs839MchQweb3O4CdT98wbr4jYvtmNdSkJ6mN031
	O1/1uQ5HvuyC5NKVoE5UC73j+U+dBfVQgYkCb+UckTHH70eMb2rNVNau13BcSPwyW4VXc+xy7rsRz
	Mvlro+4iIfLDCLhGm7m0Grc5+mopNxEXrjA8Q4Nr/MLvi+aItkmMp/r3bD5yEurLd+LY7Zg73B7Pp
	YAg5M5qQ==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav0-0000000Eo9s-13CX
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 954FC1A1957;
	Fri,  4 Dec 2026 21:34:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6338A603C4;
	Fri,  4 Dec 2026 21:34:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C157611EA1870;
	Fri, 04 Dec 2026 22:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420051; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=D8Q1RWnIwImSakn4coGA195HwP7upOmwhKbb8WRYW0A=;
	b=nzJIENi4MYAGRyqSWj59TOt7j6DmT12b9GLeRMe8nGnaL1FQLZCtNzLjGwVCN1GfaXJaYl
	iAKM7NcXN68klZctcwZrDTsn0ku2r+frVo9u0awPsWP3fIozk9lMuxtNVJhPC8tIgpOp6K
	BZadWWQ91ru2QM307k3EeBGUSgIMEh9VqA7lCaOKh9Bi7G5d78g6oOkzlC0lRRGp2nFSFA
	y/OtUemOBEI/BPQK1yVYPSadxNWafYbNG7fbKoLcGUekgdwDOY7vhIP8nZHf+IPhH9hWQp
	r3Tzc8FZEyP7Jku5zhZHPv0b2N447VN//6JgyXPBbYD79bOYGXN6aM81ZlF4Nw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>
Cc: bcm-kernel-feedback-list@broadcom.com, 
 David Regan <david.regan@broadcom.com>, Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Sasha Levin <sashal@kernel.org>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Han Xu <han.xu@nxp.com>, 
 David LaPorte <dalaport@amazon.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261201190503.4023210-1-florian.fainelli@broadcom.com>
References: <20261201190503.4023210-1-florian.fainelli@broadcom.com>
Subject: Re: [PATCH v2] mtd: nand: spi: add Etron EM73C044VCF support
Message-Id: <179642004757.1379194.12253818862084283588.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213414_685735_3BA649B6 
X-CRM114-Status: UNSURE (   9.74  )
X-CRM114-Notice: Please train this message.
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

T24gVHVlLCAwMSBEZWMgMjAyNiAxMTowNTowMiAtMDgwMCwgRmxvcmlhbiBGYWluZWxsaSB3cm90
ZToKPiBBZGQgc3VwcG9ydCBmb3IgdGhlIEV0cm9uIEVNNzNDMDQ0VkNGIFNQSS1OQU5EIGNoaXAg
KG1hbnVmYWN0dXJlciBJRAo+IDB4RDUsIDFHYi8zLjNWLCA0LWJpdCBFQ0MpLiBUaGUgZGV2aWNl
IG9ubHkgcmVwb3J0cyBmb3VyIEVDQyBzdGF0dXMKPiBzdGF0ZXMgb24gcmVhZCwgc28gdGhlIGV4
YWN0IG51bWJlciBvZiBjb3JyZWN0ZWQgYml0ZmxpcHMgaXMgbm90IGtub3duCj4gZm9yIHRoZSAi
c29tZSBiaXRmbGlwcyBjb3JyZWN0ZWQiIHN0YXRlIGFuZCB0aGUgbWF4aW11bSBmb3IgdGhhdCBz
dGF0ZQo+ICgzKSBpcyByZXBvcnRlZC4gVGhlICJjb3JyZWN0aW9uIGxpbWl0IHJlYWNoZWQiIHN0
YXRlIHJlcG9ydHMgNC4gV2l0aAo+IGEgNC1iaXQgRUNDIHN0cmVuZ3RoIHRoZSBNVEQgYml0Zmxp
cCB0aHJlc2hvbGQgaXMgMywgc28gYW55IGNvcnJlY3RlZAo+IGJpdGZsaXAgaXMgcmVwb3J0ZWQg
dG8gdXBwZXIgbGF5ZXJzIGFzIC1FVUNMRUFOLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQv
bmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiBuYW5kOiBzcGk6IGFkZCBFdHJvbiBFTTczQzA0NFZD
RiBzdXBwb3J0CiAgICAgIGNvbW1pdDogMzc3NWZiZTQ5MGE3YmM4MWIyMjY3Y2U2MTdmNjhhYjFh
ZGY4ZDA3ZgoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBh
bmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNv
bXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vz
c2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1tdGQvCg==
