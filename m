Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2390606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkK2fuLR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fA5oc/rY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RGE4Se0hdA8ppWIQvWkXHlcToenr8v+Yj0ZYh5GgwkY=; b=RkK2fuLR+jKlM1C+BUYGyqqkrP
	oVow1LvnfEvP/DBQUvj5MQkUvGusaa1aR+m9GtuDVDqdnldDcdEB+wdyHb5t0qmaX/eQw7eQF2FCO
	C8GasQnjMs9dCyB5sfkIZluRlO61XMCdKkouJUFKuCLMgb5MSo4N0kRlEMzQwsU4dJBP4Bqx8KSaV
	uNmuLj+2t6T/x41P1ohEs+GnK5sGOHYa1lwcc/duC8EAmPm9N9wVhq4QywiGWq9rygyKoky1QSIcP
	iWoebd7q76qmqAK2CEu2kZ8Yt4hVMxnH1CPeU9lmg8vObtOGfLBcTb5eZbR1mpjKlC299LCQLyshL
	xiu2g8Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEBA-0000000BQvT-2IS4;
	Wed, 09 Dec 2026 09:41:40 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEAu-0000000BQoJ-12yo
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:41:35 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C2BE8C08C91;
	Wed,  9 Dec 2026 09:41:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B7210601DE;
	Wed,  9 Dec 2026 09:41:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 323DD11ED065E;
	Wed, 09 Dec 2026 10:41:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796809279; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4k1CFFvivWwqcpfmq2FGoJy9VYjvmhpX1Cz0V8D/EUI=;
	b=fA5oc/rYGOkzqoqcr6oBbfFbquUK5QCthBEvB/cVMLrEV1T1tmq3MoOgiPcv02/KxhNAR1
	953kt0yiQeG3ys4x4G0+gpkycHAr/HhVwBiGNfAIn9eU2ARfj8P+TJZuRST6AkBs9aels9
	xm6JLni8iyEoduJ5IDaTeUsHZDVL4i+5fobGFvOkV3rhRpfEEPKavtJVZABYRBBclog19X
	OXs+iUmO9ff7uMkRBBLl5h/q+dPX/F+KBB+6N7be7orRrygwXmydt8f7UdaaezrOY86dMY
	/zrRlkUfSag79esT4S4Rar2YqIaiQxfojMcMoWDQfm/GxZf0j+HzfvfUkPAwbA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: Michael Walle <mwalle@kernel.org>,  Nuno =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  regressions@lists.linux.dev, Paul Cercueil
 <paul.cercueil@bootlin.com>
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page
 programs from 4BAIT
In-Reply-To: <20261209090009.267177-1-chengminglin@mxic.com.tw> (Cheng Ming
	Lin's message of "Wed, 9 Dec 2026 17:00:09 +0800")
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com>
	<20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
	<20261209014028.233661-1-chengminglin@mxic.com.tw>
	<DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
	<20261209090009.267177-1-chengminglin@mxic.com.tw>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 10:41:14 +0100
Message-ID: <871p7q6bb9.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_014124_438324_046B20DC 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDkvMTIvMjAyNiBhdCAxNzowMDowOSArMDgsIENoZW5nIE1pbmcgTGluIDxsaW5jaGVuZ21p
bmc4ODRAZ21haWwuY29tPiB3cm90ZToKCj4gSGkgTWljaGFlbCwKPgo+IE9uIFdlZCBEZWMgOSwg
MjAyNiBhdCA5OjQwIEFNIENFVCwgTWljaGFlbCBXYWxsZSB3cm90ZToKPj4gVGhlcmUgaXMgYWxz
byB0aGUgcGFyYW0gaGVhZGVyIHZlcnNpb24gZm9yIHRoZSA0QkFJVCB0YWJsZS4gV291bGQKPj4g
dGhhdCB3b3JrLCB0b28/IFVuZm9ydHVuYXRlbHksIEkgZG9uJ3QgaGF2ZSBhY2Nlc3MgdG8gYW4g
b2xkZXIKPj4gSkVTRDIxNkIuIEJ1dCBJIGd1ZXNzLCBpdCBzaG91bGQgaGF2ZSBiZWVuIHVwZGF0
ZWQuCj4KPiBJJ20gYWZyYWlkIG5vdC4gVGhlIDRCQUlUIHBhcmFtZXRlciBoZWFkZXIgc3RpbGwg
c2F5cyAxLjAgb24gbmV3ZXIKPiBwYXJ0cy4gSGVyZSBhcmUgdHdvIE1hY3Jvbml4IGZsYXNoZXMs
IHRoZSBvbmUgaW4gdGhpcyByZXBvcnQgYW5kIGEKPiBuZXdlciBvY3RhbCBvbmUgd2hvc2UgU0ZE
UCBkdW1wIGlzIGluIGNvbW1pdCBmMGE0OTlhY2I0YjY6Cj4KPiAgIGZsYXNoICAgICAgICAgIFNG
RFAgIEJGUFQgICAgICAgICAgICAgIDRCQUlUICA0QkFJVCBEV09SRDEKPiAgIE1YMjVVNTEyNDVH
ICAgIDEuNiAgIDEuNiwgMTYgRFdPUkRzICAgIDEuMCAgICAweGZmZmY4ZjdmCj4gICBNWDI1VVc1
MTI0NUcgICAxLjggICAxLjcsIDIwIERXT1JEcyAgICAxLjAgICAgMHgwMDBmMDY0Mwo+Cj4gU28g
dGhlIDRCQUlUIGhlYWRlciBpcyB0aGUgc2FtZSBvbiB0aGUgSkVTRDIxNkIgcGFydCBhbmQgb24g
dGhlIG5ld2VyCj4gb25lLiBPbmx5IHRoZSBCRlBUIHJldmlzaW9uIGFuZCBsZW5ndGggdGVsbCB0
aGVtIGFwYXJ0Lgo+Cj4gVW5sZXNzIHlvdSBzZWUgYSBwcm9ibGVtIHdpdGggaXQsIEknbGwgc2Vu
ZCBhIHBhdGNoIHRoYXQgaWdub3JlcyB0aGUKPiA0QkFJVCBiaXRzIHRoYXQgd2VyZSByZXNlcnZl
ZCBpbiBKRVNEMjE2QiB3aGVuIHRoZSBCRlBUIGlzIEpFU0QyMTZCCj4gb3Igb2xkZXIuCgpJc24n
dCB0aGlzIGFscmVhZHkgY292ZXJlZCBieSB0aGUgcGF0Y2ggZnJvbSBteSBjb2xsZWFndWUgUGF1
bD8KCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LW10ZC8yMDI2MTIwMzE1NDY0
NC4xNDQxOTgtMS1wYXVsLmNlcmN1ZWlsQGJvb3RsaW4uY29tLwoKVGhhbmtzLApNaXF1w6hsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
