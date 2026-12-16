Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540F2606A327
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z4DXTGbi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TJdg1pnj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HNVySfo8zRnvrb9dfYngl9TzRC0ZAyzjv+qi1blmsoo=; b=Z4DXTGbi2OtPQ7VArfQNjlPd4l
	lpUXxIrwTtQd3hmKWZuXGi+uFxbmH2tV91FUbxFOtXhy1i/YTO5Fua+rgF8ZqhcO72iQwto6N0p1M
	3pR8AMgnwvkgWBWKq03ws7bkDonAgdwlCidyTAYg5IjZrvHvI3kBubO/8A8lgMwOKPPTUU1XXekOc
	p/r9FMLlhlWpf4+XC/T+zGwjcXcMgnB6LMP9/DQXxLru25ZM8P9rAP8Q6KrBOG7Q+vzpUwjRcYtEz
	N7ciaMbJ00ownGAjO23Pa/rvR29sAvtL8S0hiV0Gh9NIbROOb2HD6QyO+ieXHt0f46X3CKFKwuM0C
	fxkYtSOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmP9-0000000DQ6r-3Aoj;
	Wed, 16 Dec 2026 10:38:39 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmP6-0000000DQ6Z-3Ent
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:38:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BB266C0728F;
	Wed, 16 Dec 2026 10:38:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A74F560887;
	Wed, 16 Dec 2026 10:38:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9A4B5103C16ED;
	Wed, 16 Dec 2026 11:38:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417509; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=yY26baVagnrZF93arISTZVtSfIX0QhZrN0X98S8XjI4=;
	b=TJdg1pnj46sa72GCoiD4+2va0zBxPaQq9EkC3y4My03TCmIbWTjCJtZ/+aBmFDBDcjxWp8
	L5ONKbOYXoM/KAbp6Zc5jmGCwWap6WpY7NlJ6oJB+mI6fIQjmDGPNL6r0VEDmOLlEjhIxL
	Kn/3SCHNVn0ET8ODoqMJc+FOWKtFsU2KM+mlF8eeHOoKpoSPSOrsfcwqSZq1bo2r3Nq52s
	xf38PSHkdFzufdyTaO8l+sZ03Ogl6uf9WezN+XC2M8Dv3YLAy507l2QqJc5nxv0gk93Xv4
	lOaf1OQrKyZ5mD4/hFqPn8d17Z/RIP4GTcXc6P3Rm9NSyfHJAeWHose4pZRu7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v2 00/13] mtd: spi-nor: winbond: Add support for the
 W25HxxRV family
Date: Wed, 16 Dec 2026 11:38:21 +0100
Message-Id: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WNQQ6CMBAAv0J6dg1tUxFP/sNwKHSBTWRLWgQN6
 d+t/MDjzGFmFxEDYRS3YhcBV4rkOYM6FaIbLQ8I5DILVaqLVFLCRtx6dvCa4xLQTsQDxJmAfYB
 NmRE6g66qddlaeRU5Mwfs6X0sHk3mkeLiw+c4rvJn/4ivEkqotEXX10ZrU99b75cn8bnzk2hSS
 l+O6C6Q0gAAAA==
X-Change-ID: 20261211-winbond-upstreaming-spi-nor-w25h-c5ed7930ba18
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023836_954421_E96774FA 
X-CRM114-Status: UNSURE (   7.21  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpUaGlzIGFkZHMgdGhlIFdpbmJvbmQgVzI1SHh4UlYgYXV0b21vdGl2ZSAzLjNWIFNQ
SS1OT1IgZmFtaWx5LCBvbmUgcGF0Y2gKcGVyIGRlbnNpdHkuIFRoZXNlIGFyZSBhdXRvbWF0aXZl
IHBhcnRzLCB3aXRoIEVDQy4KClRoZSAtUSB2YXJpYW50cyBzaGFyZSB0aGUgVzI1UXh4UlYgSURz
IGFuZCBhcmUgZGlzY3JpbWluYXRlZCB1c2luZyB0aGVpcgpTRkRQIHJldmlzaW9uLiAtTSBwYXJ0
cyBoYXZlIHRoZWlyIG93biBKRURFQyBJRC4KClRlc3QgcnVucyBhcmUgZ2l2ZW4gZm9yIGV2ZXJ5
IHBhcnQsIGV4Y2VwdCBvbmUgdGhhdCBJIGRvIG5vdCBvd24uCgpUaGFua3MsCk1pcXXDqGwKClNp
Z25lZC1vZmYtYnk6IE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+Ci0t
LQpDaGFuZ2VzIGluIHYyOgotIERyb3AgdGhlIFFVQURfUFAgZmxhZyBpbiBsb3cgUlYtTSBkZW5z
aXRpZXMsIGl0IGlzIG5vdCByZXF1aXJlZC4KLSBEaXNjYXJkZWQgdGhlIHR3byBvdGhlciAiZmlu
ZGluZ3MiIGZyb20gU2FzaGlrby4KLSBMaW5rIHRvIHYxOiBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9yLzIwMjYxMjExLXdpbmJvbmQtdXBzdHJlYW1pbmctc3BpLW5vci13MjVoLXYxLTAtNzNhZWRm
OTUzMzU5QGJvb3RsaW4uY29tCgotLS0KTWlxdWVsIFJheW5hbCAoMTMpOgogICAgICBtdGQ6IHNw
aS1ub3I6IHdpbmJvbmQ6IFByZXBhcmUgaW50cm9kdWN0aW9uIG9mIFcyNUh4eFJWIHBhcnRzCiAg
ICAgIG10ZDogc3BpLW5vcjogd2luYm9uZDogQWRkIHN1cHBvcnQgZm9yIFcyNUg2NFJWLVEKICAg
ICAgbXRkOiBzcGktbm9yOiB3aW5ib25kOiBBZGQgc3VwcG9ydCBmb3IgVzI1SDY0UlYtTQogICAg
ICBtdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVIMTJSVi1RCiAgICAg
IG10ZDogc3BpLW5vcjogd2luYm9uZDogQWRkIHN1cHBvcnQgZm9yIFcyNUgxMlJWLU0KICAgICAg
bXRkOiBzcGktbm9yOiB3aW5ib25kOiBBZGQgc3VwcG9ydCBmb3IgVzI1SDI1UlYtUQogICAgICBt
dGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVIMjVSVi1NCiAgICAgIG10
ZDogc3BpLW5vcjogd2luYm9uZDogQWRkIHN1cHBvcnQgZm9yIFcyNUg1MVJWLVEKICAgICAgbXRk
OiBzcGktbm9yOiB3aW5ib25kOiBBZGQgc3VwcG9ydCBmb3IgVzI1SDUxUlYtTQogICAgICBtdGQ6
IHNwaS1ub3I6IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVIMDFSVi1RCiAgICAgIG10ZDog
c3BpLW5vcjogd2luYm9uZDogQWRkIHN1cHBvcnQgZm9yIFcyNUgwMVJWLU0KICAgICAgbXRkOiBz
cGktbm9yOiB3aW5ib25kOiBBZGQgc3VwcG9ydCBmb3IgVzI1SDAyUlYtUQogICAgICBtdGQ6IHNw
aS1ub3I6IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVIMDJSVi1NCgogZHJpdmVycy9tdGQv
c3BpLW5vci9zZmRwLmggICAgfCAgMSArCiBkcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYyB8
IDcwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0KIDIgZmlsZXMg
Y2hhbmdlZCwgNjMgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKLS0tCmJhc2UtY29tbWl0
OiBiOTU5Y2UxNjE2Y2UwN2MyNDI2ZjE4MGFhNWI3Mjg2Njk5NTVmMzExCmNoYW5nZS1pZDogMjAy
NjEyMTEtd2luYm9uZC11cHN0cmVhbWluZy1zcGktbm9yLXcyNWgtYzVlZDc5MzBiYTE4CgpCZXN0
IHJlZ2FyZHMsCi0tIApNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
