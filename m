Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27330606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 11:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hUf0GEOd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pO5DPG96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8N36ZoG0xyaFV66zSfPVEvcaFvznHb0FFm4h9CdWVV8=; b=hUf0GEOdvNsNRsISMHqDdWQ8/c
	MMwLjqGxRTcC5G5kZ63QcfA/BjHe3showC/W81yeImRXMI5eEvCi9K8qp9Hdi+3UCmlw8rNcTp1VX
	miMBugnjSXqg/ahPLpbh16duzcZPEdy4XQ8B/iKDJqs27IDVRaGr+EPauvowu/A8+FWW2rN6lKtSt
	tJ5ZOs66letkvv51GvpJ/FqlC+31+uCrz5NFG3kHgx4Elh9rNOpmyEajUpc59VXMkRbB15fggyAM6
	an65RvzIBaqQUDGKOczUu5WmShRhtXUpYmgLaa0BtoaXM8PXlA8UTRPMtKxkQThK/twu+hgvecJx+
	ngEtAZHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRBs-000000005YT-1GWe;
	Fri, 04 Dec 2026 11:11:00 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRBq-000000005Xh-1kYa
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 11:10:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 752794E4185D
	for <linux-mtd@lists.infradead.org>; Fri,  4 Dec 2026 11:10:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4A0D2603C4;
	Fri,  4 Dec 2026 11:10:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0FD5211EA1959;
	Fri, 04 Dec 2026 12:10:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796382650; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=DjT59hH7UUJqYkaBr8tsnluKyxC0hslE2eUFnOgTBwk=;
	b=pO5DPG960+O9b9wuO7CiNoAsZq3PziDTut5MPFK7ih6F0AsrX/IS/4fjuf5zk+fyaVm0CO
	K5oCOUHN9HgHrZMPpjZXfSrAlg0drmq34fWuLHGDEP2Cecz14v7YFpU2T7p4Vk+dysPN2z
	gNUgyReln2x7NiPz1P9kqOEK+4W+3S8/Ax5kTG3+z6T2ttWooSmGvpd4ezbtqSITRpQDCM
	aQitgLmZ6WwUcxBJL2vS6iaN8N72pHokv9tMtfAGVjX01s/QrCj4Yr1W4KIZ6rLkjDuLoO
	q+QCIOhlQxEcqudFVCSWickc+WMbUtPgju44pcID73dQoWRFgSDxzyZPxDG3Yw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Cc: pratyush@kernel.org,  mwalle@kernel.org,  richard@nod.at,
  vigneshr@ti.com,  takahiro.kuwano@infineon.com,
  linux-mtd@lists.infradead.org,  mika.westerberg@linux.intel.com
Subject: Re: [REGRESSION] mtd: spi-nor: driver probe fails with -EINVAL on
 intel-spi v7.4-rc1
In-Reply-To: <111cfeb5ffc603883b6573c62e49675bc3924b0a.camel@linux.intel.com>
	(Alan Borzeszkowski's message of "Thu, 03 Dec 2026 14:15:10 +0100")
References: <111cfeb5ffc603883b6573c62e49675bc3924b0a.camel@linux.intel.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 12:10:47 +0100
Message-ID: <87pkvhgv2g.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031058_620863_CCFF4AF6 
X-CRM114-Status: GOOD (  10.16  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxhbiwKClRoYW5rcyBmb3IgdGhlIHJlcG9ydCwgc29ycnkgZm9yIHRoZSBicmVha2FnZS4K
Cj4gU2luY2UgdjcuNC1yYzEsIHNwaS1ub3IgZmFpbHMgdG8gcHJvYmUgb24gc29tZSBvZiBvdXIg
Y2xpZW50IHBsYXRmb3Jtcwo+IGR1cmluZyBpbnRlcm5hbCB0ZXN0aW5nLCB3aXRoIHRoZSBNVEQg
ZGV2aWNlICgvZGV2L210ZCkgbWlzc2luZyBhcyBhCj4gcmVzdWx0LiBLZXJuZWwgdjcuMyB3b3Jr
cyBmaW5lIG9uIHRoZSBzYW1lIG1hY2hpbmUuCj4gVGhlIGZsYXNoIGlzIGEgV2luYm9uZCB3MjVx
NTEybndxIGJlaGluZCB0aGUgSW50ZWwgU1BJIGNvbnRyb2xsZXIuCj4KPiBEbWVzZyBsb2c6Cj4g
PT09PT0KPiBjYWxsaW5nICBzcGlfbm9yX21vZHVsZV9pbml0KzB4MC8weGZmMCBbc3BpX25vcl0g
QCA3NjcKPiBzcGktbm9yIHNwaTMuMDogc3VwcGx5IHZjYyBub3QgZm91bmQsIHVzaW5nIGR1bW15
IHJlZ3VsYXRvcgo+IHNwaS1ub3Igc3BpMy4wOiB1c2luZyBsb29rdXAgdGFibGVzIGZvciBHUElP
IGxvb2t1cAo+IHNwaS1ub3Igc3BpMy4wOiBObyBHUElPIGNvbnN1bWVyIHJlc2V0IGZvdW5kCj4g
c3BpLW5vciBzcGkzLjA6IGVycm9yIC1FSU5WQUw6IEZhaWxlZCB0byByZWdpc3RlciBPVFAgTlZN
RU3CoGRldmljZQoKSSBiZWxpZXZlIHdlIHNob3VsZCBzdGljayB0byB0aGUgLUVPUE5PVFNVUFAg
ZXJyb3IgY29kZSwgd2hpY2ggbWFrZXMgdGhlCmZpeCBhIHRyaXZpYWwgb25lbGluZXIuIENhbiB5
b3UgcGxlYXNlIHRlc3QgdGhlIGZvbGxvd2luZyBwYXRjaCBhbmQgdGVsbAptZSBpZiB0aGF0IGZp
eGVzIHlvdXIgaXNzdWU/CgpodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1tdGQvMjAyNjEy
MDQtd2luYm9uZC11cHN0cmVhbWluZy1maXgtc3IyLWVpbnZhbC12MS0xLWFiMTM2YmZiMjEyOUBi
b290bGluLmNvbS9ULyN1CgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
