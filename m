Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BC2606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 15:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQazrHTq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vUSnkCMv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NGYNlbgx+F6IUEBU1/8AbnPSYU+zbGzRTm8lEAu9rfU=; b=vQazrHTq6jajmZzj/Odg2y/Oz4
	0d5hgShrzKEhQ8ZcWC32a19NXIyJtT9wPkqbfKKdmNFCvfGQUaGBYhC7WEU82de/jD5i38qPtv8nV
	TzbwP/MqDSiN7X39QeJz7ILXy93I4+3/vh65M/fyOA/uyQKn6K/8evHlB/ZgH40i53J3s0FAjS5Qn
	b3Zojm02EnJv8ftIdu7RvRsM4L0qbnSxgO5XmS9+OPEocuQ2ep8/A0onFSzHPFHvHXacDpLHLHeKq
	XnBeLRqMHRL2FFF+CEm2bIzXjtpItFiYU/TqbHk36qvR9c/H2COifA2FV3WA47JnzwODusG5fO8e1
	Uc3CZtNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqX6-0000000E8LM-3uYz;
	Wed, 16 Dec 2026 15:03:08 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqX4-0000000E8KX-0j9l
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 15:03:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E67154E419DC;
	Wed, 16 Dec 2026 15:03:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A7A6660887;
	Wed, 16 Dec 2026 15:03:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1DE9E103C1EFA;
	Wed, 16 Dec 2026 16:02:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433377; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6PKrvLV1rfO6nN21geZnQiQzYnaYYum0WtHBLKAoVa0=;
	b=vUSnkCMvQVnaXbxORJ2GwQNqbnvLldPGNg2PEaelnMwfbE/ylHYIKERpL7Sq4jxNz8qyC5
	xLjtQH5KldolUKy+HnK5iljfFdw4vRW1qkf+EIumiC/dIt8Ijfm60KrDRDOR9wRX6incuy
	uqCvaCR0KkE9XhXkGaup8ckIL4eFyI1DPTw3PaJ4eU6YvE9LJahJ4iU1am2tR8szCqC0Dx
	qvgeYfUw4dYusy6rEymQW0dKeTvHeGl0784vnIFxlBqTJVnXw4+YGzRn3L1F6X+jl3zEue
	cDlNhmTq6PTuPzlAhLQP5x5XDQ2KrYE01QLhhukV/82KfHch9smsRsZO5etVlg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  filipp.dunsky@gmail.com,  Alexander Usyskin
 <alexander.usyskin@intel.com>,  James Hilliard
 <james.hilliard1@gmail.com>,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2] mtd: core: pin the owner before calling ->_get_device()
In-Reply-To: <20261216-mtd-callbacks-v2-1-da50887a2929@gmail.com> (Fil Dunsky
	via's message of "Wed, 16 Dec 2026 15:55:28 +0300")
References: <20261216-mtd-callbacks-v2-1-da50887a2929@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:02:54 +0100
Message-ID: <87tskd8e01.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070306_346398_A0E4EF9E 
X-CRM114-Status: UNSURE (   9.24  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAxNi8xMi8yMDI2IGF0IDE1OjU1OjI4ICswMywgRmlsIER1bnNreSB2aWEgQjQgUmVs
YXkgPGRldm51bGwrZmlsaXBwLmR1bnNreS5nbWFpbC5jb21Aa2VybmVsLm9yZz4gd3JvdGU6Cgo+
IEZyb206IEZpbCBEdW5za3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgo+Cj4gX19nZXRfbXRk
X2RldmljZSgpIGNhbGxzIHRoZSBkcml2ZXIncyAtPl9nZXRfZGV2aWNlKCkgYmVmb3JlIHRha2lu
Zwo+IGEgcmVmZXJlbmNlIHRvIHRoZSBvd25lciBtb2R1bGUuIElmIHRyeV9tb2R1bGVfZ2V0KCkg
dGhlbiBmYWlscywKPiBpdCBhbHNvIGNhbGxzIC0+X3B1dF9kZXZpY2UoKSB3aXRob3V0IGEgbW9k
dWxlIHJlZmVyZW5jZS4KPgo+IFBpbiB0aGUgb3duZXIgYmVmb3JlIGVudGVyaW5nIHRoZSBkcml2
ZXIuIElmIHRoZSBjYWxsYmFjayBmYWlscywKPiBkcm9wIHRoZSByZWZlcmVuY2UgYW5kIHJldHVy
biB0aGUgZHJpdmVyJ3MgZXJyb3IuIE9uIHN1Y2Nlc3MsCj4gX19wdXRfbXRkX2RldmljZSgpIGFs
cmVhZHkgZHJvcHMgdGhlIHJlZmVyZW5jZSBhZnRlciAtPl9wdXRfZGV2aWNlKCkuCj4KPiBGaXhl
czogNzljNGE1NjI1MDIxICgibXRkOiBjYWxsIGV4dGVybmFsIF9nZXQgYW5kIF9wdXQgaW4gcmln
aHQgb3JkZXIiKQo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9zYXNoaWtvLW91
dGJveC0yNTg1NTZAa2VybmVsLm9yZy8KPgo+IFNpZ25lZC1vZmYtYnk6IEZpbCBEdW5za3kgPGZp
bGlwcC5kdW5za3lAZ21haWwuY29tPgoKSSdtIG5vdCBzdXJlIEkgZm9sbG93IHRoZSByYXRpb25h
bGUgYmVoaW5kIHRoaXMgcGF0Y2guIFdoeSBpcyB0aGlzCm5lZWRlZCBhdCBhbGw/IFdoeSBkbyB5
b3Ugd2FudCB0byBpbXBsZW1lbnQgc3VjaCBnZXQvcHV0IGZ1bmN0aW9ucyBpbgpjczc1MnggYW5k
IHdoeSBub2JvZHkgZXZlciBuZWVkZWQgdGhhdCBiZWZvcmU/CgpUaGFua3MsCk1pcXXDqGwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
