Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCF3606A335
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dgSbV2r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nrcb/QUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0gYePwnUrbR35yepSkce1+/nEtMEECZGW1lbncf8/iA=; b=1dgSbV2rQnjiBKppj75QwBCHwh
	nc/VIOsy2GG2Dcw17nJq9mTJo/MhJvDjPr/9Vz2CgUobFaI9UtS345jHcRwKcDgY4d4my4e22tKm4
	+/UZc/++eJeTGpCkj29NsPl0p6PUk0gOxoNV5H2G1k1DUb9tC98Q3W882ib1McEvNLjIxzooMAm7e
	jOBAg2lsdYpsc9QXOBg6xyUZZJYN6uBTfWV9VcMPrQntukIzi/ZIsvlTlEIkLdUp5Pox/SmjpcyuK
	8cveGHIbcW83/Kayw4kXBOoJYLBTfOfsmOM6spbRXR/MMP0JDrlfWxOu3pClEqYCP1FjzYooOC/zF
	SvVy8TPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaup-00000001XUe-2svT;
	Fri, 04 Dec 2026 21:34:03 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauY-00000001XMM-2oCb
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 07760C026DE;
	Fri,  4 Dec 2026 21:33:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 06724603C4;
	Fri,  4 Dec 2026 21:33:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0462E11EA1870;
	Fri, 04 Dec 2026 22:33:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420024; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UuVrm4aAtA2C62w/b8aq7Gi5u6g492tFB+8spMCz+r8=;
	b=Nrcb/QUojLLsf4Bc/iiLC1tGIGsSqSSuXiYWxYDzSHEQ3gyLbeiKRw4GQdJKcgrCdpfvZM
	3ZZIi8OPKRLoBoinI1XGputNmkhhmMjXegX4fu3G/WfakcqgsQ/JTzSpexIXm4faOXOOnZ
	7WhpOlW3bXSxyjYZ0oDNPB0nofBOlrRCnWEzLb3ERPUqbcy0SN0x0KkjjbW8CAR4lrDcWp
	SuC1Xw5FYGxU0z6SpNmPTGb7TAD7hu7spPxIevYfNfObckf1pIWBp/0PEiE0rBHwvaousT
	ThExFi1oLhWeWR1k4PJni7HlopGu5KVeT5VX6VfvlT6k+//63S1PTSX1nXzDEg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Daisuke Mizobuchi <mizo@atmark-techno.com>, 
 Dominique Martinet <dominique.martinet@atmark-techno.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118-winbond-master-w25nxxlvw-v2-0-55956313d6cb@bootlin.com>
References: <20261118-winbond-master-w25nxxlvw-v2-0-55956313d6cb@bootlin.com>
Subject: Re: [PATCH v2 00/13] mtd: spinand winbond: Add support for
 W25NxxLV and W25NxxLW chips
Message-Id: <179642002187.1379194.985138908207606508.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133352_999438_1D16430D 
X-CRM114-Status: UNSURE (   8.09  )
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

T24gV2VkLCAxOCBOb3YgMjAyNiAxODowODoxNyArMDEwMCwgTWlxdWVsIFJheW5hbCB3cm90ZToK
PiBUaGVzZSBjaGlwcyBtb3N0bHkgcmV1c2UgdGhlIGV4aXN0aW5nIGluZnJhc3RydWN0dXJlIGFu
ZCBoYXZlIGJlZW4KPiB0ZXN0ZWQgdXNpbmcgdGhlIG10ZC11dGlscyB0ZXN0IHN1aXRlLiBJbiBw
YXJ0aWN1bGFyLCBJIHdyb3RlIGFuZAo+IGNvbnRyaWJ1dGVkIGEgbmV3IHRvb2wgdG8gZWFzZSBj
b250aW51b3VzIHJlYWQgdGVzdGluZzoKPiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1t
dGQvMjAyNjEwMzAxNDQxMDguMjIxMTYwNC0xLW1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20vVC8j
dQo+IAo+IEEgYml0IG9mIHJlb3JnYW5pemF0aW9uIGFuZCByZW5hbWluZyBpcyBiZWluZyBkb25l
IGFzIHdlbGwgYXMKPiBwcmVwYXJhdGlvbi4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25l
eHQsIHRoYW5rcyEKClswMS8xM10gbXRkOiBzcGluYW5kOiB3aW5ib25kOiBGaXggYW4gT09CIGxh
eW91dCBpbmNvbnNpc3RlbmN5IHdpdGggVzI1Tnh4TFcgY2hpcHMKICAgICAgICBjb21taXQ6IGIy
YjgwN2JhNTI1MGY0MGNjYzY5YjRhODQzYmM4NjljZjgwMTA4ODQKWzAyLzEzXSBtdGQ6IHNwaW5h
bmQ6IHdpbmJvbmQ6IEdlbmVyYWxpemUgdGhlIEtWIE9PQiBsYXlvdXQKICAgICAgICBjb21taXQ6
IDFkODUyNTFiYThlMDZkNjZlY2Y5NjA1YjBiZmY4ZDQ1ZDlhZmJiMjAKWzAzLzEzXSBtdGQ6IHNw
aW5hbmQ6IHdpbmJvbmQ6IEdlbmVyYWxpemUgdGhlIExXIE9PQiBsYXlvdXQKICAgICAgICBjb21t
aXQ6IDIwNGZjYTVkNGEzZTRiNDQ1ZjUxYzM5MGE3MWQ1MTU5ZTllNjFhNDQKWzA0LzEzXSBtdGQ6
IHNwaW5hbmQ6IHdpbmJvbmQ6IFJlbmFtZSB0aGUgLT5zZXRfY29udF9yZWFkKCkgaGVscGVyCiAg
ICAgICAgY29tbWl0OiBiMGM5NTgyZTU3Zjg2NGJlNWE3MTE4YzIyZWE4MmI5YzMxNzI0MDI4Clsw
NS8xM10gbXRkOiBzcGluYW5kOiB3aW5ib25kOiBSZW5hbWUgdGhlIC0+ZWNjX2dldF9zdGF0dXMo
KSBoZWxwZXIKICAgICAgICBjb21taXQ6IGM1NGU2Zjk4NTc0MTM5ZWNjNjE3MTM5ZWIyNTJlYmEz
NTViNjAwMmEKWzA2LzEzXSBtdGQ6IHNwaW5hbmQ6IHdpbmJvbmQ6IEFkZCAxU18xU18xUyBjb250
aW51b3VzIHJlYWQgdmFyaWFudAogICAgICAgIGNvbW1pdDogNGZlMjQwZDFmYjZmOGU5ZGM1Nzli
ZTQ0NjY4MjQ4OTU3YzdlOTcwZQpbMDcvMTNdIG10ZDogc3BpbmFuZDogd2luYm9uZDogQWRkIGJh
c2ljIHN1cHBvcnQgZm9yIFcyNU4wMkxWCiAgICAgICAgY29tbWl0OiAyNTM0Y2RhMjQxMTJkODBh
NTNmMmIzMjk3MjBkYThlZDJlNjFjOGU5ClswOC8xM10gbXRkOiBzcGluYW5kOiB3aW5ib25kOiBB
ZGQgYmFzaWMgc3VwcG9ydCBmb3IgVzI1TjA0TFYKICAgICAgICBjb21taXQ6IDI3NTM0MzAyYWNh
ZGY2ZGMyZjM5ZWQ1MjJiZTM0NDJlYTFkYjFiNjkKWzA5LzEzXSBtdGQ6IHNwaW5hbmQ6IHdpbmJv
bmQ6IEFkZCBiYXNpYyBzdXBwb3J0IGZvciBXMjVOMDJMVwogICAgICAgIGNvbW1pdDogMThkZjRk
MmJlZDhlYzY3ZTJmMjJlMmJlNWIxNmFkYzMwN2RkMmNlYwpbMTAvMTNdIG10ZDogc3BpbmFuZDog
d2luYm9uZDogQWRkIGNvbnRpbnVvdXMgcmVhZCBzdXBwb3J0IGZvciBXMjVOMDJMVgogICAgICAg
IGNvbW1pdDogZTgxYzQ0MTU0N2M4Zjc0NDQ3NzA1YjVlNjQxYTQyYWJlZjgyYzcyYQpbMTEvMTNd
IG10ZDogc3BpbmFuZDogd2luYm9uZDogQWRkIGNvbnRpbnVvdXMgcmVhZCBzdXBwb3J0IGZvciBX
MjVOMDRMVgogICAgICAgIGNvbW1pdDogNzI0YmYwMGJiYzk5YzUwM2ExM2MzYjA1OGY2Mzc1NGJm
MTA5ZjZkNwpbMTIvMTNdIG10ZDogc3BpbmFuZDogd2luYm9uZDogQWRkIGNvbnRpbnVvdXMgcmVh
ZCBzdXBwb3J0IGZvciBXMjVOMDJMVwogICAgICAgIGNvbW1pdDogZTAyMjJlNjJjZjQxOTVlYTBm
MDYxOGI4MjlhMGQwN2UwMDgwMTE1YgpbMTMvMTNdIG10ZDogc3BpbmFuZDogd2luYm9uZDogQWRk
IGNvbnRpbnVvdXMgcmVhZCBzdXBwb3J0IGZvciBXMjVOMDRMVwogICAgICAgIGNvbW1pdDogOTA4
ZDUyN2VhYzA3ODg2MzE2ODZkZTkwMjQxNmIwZmU0ZmQ5NGFkMwoKUGF0Y2hlKHMpIHNob3VsZCBi
ZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0
IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVn
YXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
