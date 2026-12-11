Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0C4606A33F
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 10:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Az1gh58;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hufT4Pvb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y1GmizqXaynrldn587Xj8YTH5sHuBsNYyKh8atlkfyU=; b=0Az1gh58I0no9Eglb0YhhCZfz+
	f4te76iHFJ6cTr73iTYPq7643/r2ihCjufaCW4buRYjGJ1qoYM5ZuB643BHObQkYwVUbGU1UcJg1j
	/BiMwldjPaIHzCicDrX67v5qVh+qWzKjbB5oF0qQVculj+bZAL9m/ANAvck8ug7xCMcKlLHcUdlBv
	QuOhWyxqLnN8usSzkBogmtHNuTNRh4eGwwiZHcqEIZR+6H7gKXjo1lBc/LCfN8XnUTOQGkbQtuK0J
	iOfFXQfbYm4uVhNfcHbjkPsuk9mnPohe2zO/WLV+loYorQP3WPY1qmR1eCWxme5HI5QRrFw0FhnCV
	wFeAa7kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby2g-00000000SSr-2FBg;
	Fri, 11 Dec 2026 10:39:58 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby2c-00000000SS6-33Bg
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 10:39:56 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6173BC000A4;
	Fri, 11 Dec 2026 10:40:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C71860223;
	Fri, 11 Dec 2026 10:39:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59E1E11ED0058;
	Fri, 11 Dec 2026 11:39:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985588; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=stQRmzg5GOqAPNvafLmUsUj9gUZPifyNXmvn3omosS8=;
	b=hufT4PvbnoM6tkcBPSO/4zxNV2IpYJDSnbzdahrMVU2dawUbCH1kt0IKB/di8w/Gsq/HWt
	UgHHLBb/xIK2E2CzrR3D0CCBRvUAZul0TzUhQOgNWsNOXDGiJqJCFfSSdHVKLHLwu7SRuE
	N+qrT+kowevHfEMGG1Nd6hh92qtiW+GYuvE4i+cnHOw03jm7DT9dq0dAlERKAIClUKfNhr
	c4kb6bjJSCuNDVcdbYy26IkZoHy4S5S3VBfW051mt2kuzhOvski26uUaOAXQcaLbfWT23y
	dXaRb/RPhNtuWC7RoKu+oMIEfi3+zSAnSz9SbEt/Br+ONOqnFjfj0PVVdEPXew==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Nuno =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,
  linux-mtd@lists.infradead.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  gregory.clement@bootlin.com,
  maxime.chevallier@bootlin.com,  thomas.richard@bootlin.com,  Cheng Ming
 Lin <linchengming884@gmail.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
In-Reply-To: <3884399f7311a308f861f66a920bc0e44b52b640.camel@bootlin.com>
	(Paul Cercueil's message of "Thu, 10 Dec 2026 17:18:40 +0100")
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
	<sashiko-outbox-260820@kernel.org>
	<3884399f7311a308f861f66a920bc0e44b52b640.camel@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 11 Dec 2026 11:39:41 +0100
Message-ID: <87ld5wnlsi.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023954_932987_BF584023 
X-CRM114-Status: UNSURE (   9.26  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGF1bCwKCj4gVGhpcyBpcyBCUy4KPgo+IFRoZSBtaW5vciByZXZpc2lvbiBpbiB0aGUgU0ZE
UCB0YWJsZSBtYXBzIDE6MSB0byBhIEpFU0QyMTYgc3RhbmRhcmQuIEEgbWlub3IKPiB2YWx1ZSBv
ZiAweDYgbWVhbnMgSkVTRDIxNkIuCj4KPiBTbyBpZiBhIGNoaXAgcmVwb3J0cyBhIG1pbm9yIG9m
IDB4NiwgaXQgaXMgbm90IHNwZWMtY29tcGxpYW50IHdpdGggSkVTRDIxNkMsCj4gYmVjYXVzZSB0
aGUgSkVTRDIxNkMgc3RhbmRhcmQgbWFuZGF0ZXMgYSBtaW5vciB2YWx1ZSBvZiAweDcuCj4KPiBU
aGVyZWZvcmUgYSAic3BlYy1jb21wbGlhbnQgSkVTRDIxNkMvRCB3aXRoIHNmZHBfaGVhZGVyLT5t
aW5vciA9PSAweDA2IiBpcyBub3QgYQo+IHRoaW5nLgo+Cj4gSSBiZWxpZXZlIHlvdXIgY2lyY3Vp
dHMgYXJlIG92ZXJoZWF0aW5nLCBiZWNhdXNlIHRoZSBJU1NJIElTMjVXWDAxRyBpcyBhCj4gSkVT
RDIxNkUgY2hpcCB3aXRoIGEgbWlub3IgdmFsdWUgb2YgMHgwOS4KPgo+IEJlc2lkZXMsIGFza2lu
ZyBtZSB0byBoYW5kbGUgaXQgdGhyb3VnaCB0aGUgQkZQVCB0YWJsZSBpcyBqdXN0IGRpc3Npbmcg
eW91ciBvd24KPiByZXZpZXcgb24gdGhlIHYxLgoKSSdtIGhhcHB5IHRvIHNlZSB0aGF0IGV2ZW4g
U2FzaGlrbyBtaXhlcyBTRkRQIGFuZCBCRlBUIG1pbm9ycyA6LSkKCkkgYWdyZWUgdGhpcyByZXBv
cnQgaXMgd3JvbmcuCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
