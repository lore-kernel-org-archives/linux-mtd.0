Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3677E606A338
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GjFP2V1A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pczOfi1c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DtJjMzyn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H9KKcS7wtWvgqcWTWartpyyPA0PGzJenlWbeqFYteac=; b=GjFP2V1AynFTU0rPwiu67WHVw9
	XLLDtv/2KQaY7xdmuJci+FIwjUlhdgkxtHYV3CKJZ1SCIynyTCm+XHgQALHzIsCDs+cyiWqmmjMcc
	l4n6icmpNZ3Qw6sF4M5I0aPc91vRd+A0jHTSokwMJQys5gcqskTxvF0LOKXXcygV9w8mbNOpsY2sK
	b0Sy5P8oR+NFN0MkoFqsXkemvso9cZ84NomYIfx6/4Eop4jGi6UJ9LjrTV3IwTqIEtiZdHYcMeI/N
	k8TWo9bnDWcPlE3cEqqGvJ7NJa8uPiah26wznxnyZDDEiON9BVmIxTuRe2LMn23zSvrrqnWb9JyVo
	9NTucgoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJk-00000000clr-41kW;
	Fri, 11 Dec 2026 12:01:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJj-00000000cl8-2y28
	for linux-mtd@bombadil.infradead.org;
	Fri, 11 Dec 2026 12:01:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=7JJLcZwjtSC3aJE1LIDeg68ryYCxZmYiYTMRL6EArI8=; b=pczOfi1c9jv02CwVMm3vephrxC
	SC52L7nCp61kqojsvPPUPGBXdUsQQoxoAbqJCvXJATtkwr7yiqnP5Q7/xNBVUreGexRkkWrrfCnb2
	6lfrLr6U7IswvQFbl/jPKdnbe7mJDnUXCtYyj4t+uaT6qWmTFjbT/UF83q2MEIYglgx6GyrW6uT85
	IxSE+dElsn0ftXxOnRiu4/CJ+SJYSZGDeOrdd4c59lIVSrIt7dqSKQ4x9UG/z1Wx2VDBn1C2wwDfG
	QAr3UvecG1ugi0nHoHuO0+hVTwj/YA+YdgNHpiRawSQZCiRAwABc8yf5YmqbU3iD0TIn/y9AxRaYs
	emHELWpg==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzJg-00000002b6B-0Xlu
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:01:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 044EEC000A4;
	Fri, 11 Dec 2026 12:01:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0580B60223;
	Fri, 11 Dec 2026 12:01:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2307111ED00CD;
	Fri, 11 Dec 2026 13:01:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796990480; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=7JJLcZwjtSC3aJE1LIDeg68ryYCxZmYiYTMRL6EArI8=;
	b=DtJjMzynHXpHJH2/4j6s+OJCaORO/b3Ggcm+VQTpfpO5k6HzzvLowoMKauZeNqyfg6IFFf
	L7FmMzmm9OVO3fDYVnSiXN8P11XCrt3dAVSmXu6fYb5Q/DEM5Vzo/Kt2NvIMcYdC/9xTev
	1tqnot4eEc8iY47wVXAJVOX4EPCy6C9ZdRQFX4rGUKRA56Xg7HBT9tjvYE4aU/hOceXMfG
	kKa6LGub8tayPdwXIqeWUJ4qr5XYt4SmTC9hYWA6Uo50CEssahmn6Bx1pBqy2h5T70nPOM
	jDelD9aeNgKqr8YpOg6HBzq6eOQxkWAqtgKBFxfrDMUf3LWSMgxO0iHguTtgxQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 00/13] mtd: spi-nor: winbond: Add support for the W25HxxRV
 family
Date: Fri, 11 Dec 2026 13:01:10 +0100
Message-Id: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NPQ6DMAxA4asgz7WEg+jfVaoOgbjgoU5kU6iEu
 Hujjt/y3g7OJuxwb3YwXsUlawWdGhjnqBOjpGoIbThTIMJNdMia8FN8MY5v0Qm9CGo23EI/49h
 zuty6doh0hZopxi/5/heP53H8APfd0udyAAAA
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
X-CRM114-CacheID: sfid-20261211_120136_616931_93CC8A52 
X-CRM114-Status: UNSURE (   6.93  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
LQpNaXF1ZWwgUmF5bmFsICgxMyk6CiAgICAgIG10ZDogc3BpLW5vcjogd2luYm9uZDogUHJlcGFy
ZSBpbnRyb2R1Y3Rpb24gb2YgVzI1SHh4UlYgcGFydHMKICAgICAgbXRkOiBzcGktbm9yOiB3aW5i
b25kOiBBZGQgc3VwcG9ydCBmb3IgVzI1SDY0UlYtUQogICAgICBtdGQ6IHNwaS1ub3I6IHdpbmJv
bmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVINjRSVi1NCiAgICAgIG10ZDogc3BpLW5vcjogd2luYm9u
ZDogQWRkIHN1cHBvcnQgZm9yIFcyNUgxMlJWLVEKICAgICAgbXRkOiBzcGktbm9yOiB3aW5ib25k
OiBBZGQgc3VwcG9ydCBmb3IgVzI1SDEyUlYtTQogICAgICBtdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6
IEFkZCBzdXBwb3J0IGZvciBXMjVIMjVSVi1RCiAgICAgIG10ZDogc3BpLW5vcjogd2luYm9uZDog
QWRkIHN1cHBvcnQgZm9yIFcyNUgyNVJWLU0KICAgICAgbXRkOiBzcGktbm9yOiB3aW5ib25kOiBB
ZGQgc3VwcG9ydCBmb3IgVzI1SDUxUlYtUQogICAgICBtdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFk
ZCBzdXBwb3J0IGZvciBXMjVINTFSVi1NCiAgICAgIG10ZDogc3BpLW5vcjogd2luYm9uZDogQWRk
IHN1cHBvcnQgZm9yIFcyNUgwMVJWLVEKICAgICAgbXRkOiBzcGktbm9yOiB3aW5ib25kOiBBZGQg
c3VwcG9ydCBmb3IgVzI1SDAxUlYtTQogICAgICBtdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFkZCBz
dXBwb3J0IGZvciBXMjVIMDJSVi1RCiAgICAgIG10ZDogc3BpLW5vcjogd2luYm9uZDogQWRkIHN1
cHBvcnQgZm9yIFcyNUgwMlJWLU0KCiBkcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuaCAgICB8ICAx
ICsKIGRyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jIHwgNzAgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKystLS0tLQogMiBmaWxlcyBjaGFuZ2VkLCA2MyBpbnNlcnRpb25z
KCspLCA4IGRlbGV0aW9ucygtKQotLS0KYmFzZS1jb21taXQ6IGI5NTljZTE2MTZjZTA3YzI0MjZm
MTgwYWE1YjcyODY2OTk1NWYzMTEKY2hhbmdlLWlkOiAyMDI2MTIxMS13aW5ib25kLXVwc3RyZWFt
aW5nLXNwaS1ub3ItdzI1aC1jNWVkNzkzMGJhMTgKCkJlc3QgcmVnYXJkcywKLS0gCk1pcXVlbCBS
YXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+CgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
