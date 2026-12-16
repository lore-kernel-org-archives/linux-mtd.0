Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C683606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4aWaIY+a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VCBwhqhE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g/JvIsDayDhHKG56VJEOWAH9id1VTChzKMRh03tkTD4=; b=4aWaIY+aIbflh0yx/qtAKU0y2n
	TkspmFcen8IaayvM5HXxNqERJxuFwWoOVaMmB027Zdf3X6toq6QI8MavCZeSgFDl6/ccZ8mTrCe7E
	oxc0GTRVQMi9uhuW70bEyYsZW+gGDNoStIosEI6BIWCR02+BQZAuosEopUiw3uxUhHsXGBEVZcP3g
	DNEk4uO/MnCLkEPMCsHexQynONZn7Bivd56yUhCOAch4hfQ31MbrBghUhV36WYcJ2q8yMaP8p3QM7
	hQG3flYECmSYT7XQ1K/D2W82HpyQc8EIyYCqXhxrs39NOeuETN7Mc23lEJ/Rv7pbwGlHkshiNwiz+
	/+PYo9vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqV2-0000000E7sZ-2QRt;
	Wed, 16 Dec 2026 15:01:00 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqUt-0000000E7pI-03Hu
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 15:00:53 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EE64BC07290;
	Wed, 16 Dec 2026 15:01:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6CDA60887;
	Wed, 16 Dec 2026 15:00:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 58C53103C1F22;
	Wed, 16 Dec 2026 16:00:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433247; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=am22dICjHxWvKeDuV1HY5F4Vb/J3DjKpSDxD77SrQwU=;
	b=VCBwhqhEEwHxWhn9tCbU/WfEVcbwMfaGkXJNJ3bnPNctBYbe1a9LPnYsi37EEMvd36US5G
	8U//DVJDXVnVegHYOO/VCzW2CLJGfs8vdCHpftC+TDm48umnbF28EHH1KoqQ0qzsxDu/dd
	5i2OaIeEsiev2VFd/6xReMKBfuOkR1K9ZtgQSVVxZzq1RDqY7DSeSAPeIPf6XedUX3aBDs
	GECxJop67CfCGdKfIQXeX0FNdBwK6QvR6O45LZ/tkwf+oWkiwjCNjVhd0gqnI5TtjDy50p
	QgbA9LSz1GrhNR7rXaSJ3ro3YTnqK6j0YtHc85GsWIpPTWNnlTMcwci8EO7QhQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: sashiko-reviews@lists.linux.dev,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Kees Cook <kees@kernel.org>,
  Tony Luck <tony.luck@intel.com>,  "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,  WeiXiong Liao <gmpy.liaowx@gmail.com>,
  linux-mtd@lists.infradead.org
Subject: Re: mtd: mtdpstore: dumps corrupted or lost when zones are reused
In-Reply-To: <20261216142836.712601-2-aambrozewicz@nvidia.com> (Adrian
	Ambrozewicz's message of "Wed, 16 Dec 2026 15:28:37 +0100")
References: <20261216131424.3587061-2-aambrozewicz@nvidia.com>
	<sashiko-outbox-273072@kernel.org>
	<20261216142836.712601-2-aambrozewicz@nvidia.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:00:43 +0100
Message-ID: <87zeu58e3o.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070051_973388_0C986630 
X-CRM114-Status: UNSURE (   8.34  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWRyaWFuLAoKT24gMTYvMTIvMjAyNiBhdCAxNToyODozNyArMDEsIEFkcmlhbiBBbWJyb3pl
d2ljeiA8YWFtYnJvemV3aWN6QG52aWRpYS5jb20+IHdyb3RlOgoKPiBPbiBXZWQsIERlYyAxNiwg
MjAyNiBhdCAwMTozMzo0M1BNICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOgo+
PiAtIFtIaWdoXSBtdGQ6IG10ZHBzdG9yZTogbWlzc2luZyBtYW5kYXRvcnkgU2lnbmVkLW9mZi1i
eSB0cmFpbGVyCj4+IC0gW0xvd10gbXRkOiBtdGRwc3RvcmU6IG1pc3NpbmcgRml4ZXMgdHJhaWxl
ciBmb3IgY29tbWl0IDc4YzA4MjQ3YjlkMwo+Cj4gVGhhbmtzIGZvciB0aGUgcmV2aWV3LiBUaGUg
bWFpbCBpcyBhIGJ1ZyByZXBvcnQgYW5kIHRoZSBkaWZmIGEgZHJhZnQsCj4gc28gbmVpdGhlciB0
YWcgaXMgdGhlcmUuIExpbmUgbnVtYmVycyBiZWxvdyBhcmUgYXQgdjcuNC1yYzYuCgpUaGFua3Mg
Zm9yIHRoZSBidWcgcmVwb3J0LCBtYXliZSBzb21lb25lIHdpbGwgcGljayB0aGlzIHVwLCBidXQg
c2luY2UKdGhpcyBoYXMgYWxyZWFkeSBiZWVuIHRocm91Z2ggYSBudW1iZXIgb2YgY3ljbGVzIG9u
IHlvdXIgc2lkZSwgd2h5IG5vdApzdWJtaXR0aW5nIGEgcHJvcGVyIHNlcmllcz8gSSBkb24ndCBt
aW5kIGlmIG5vdCBhbGwgaXNzdWVzIGFyZSByZXNvbHZlZCwKYnV0IHRoZSBvbmVzIHRoYXQgeW91
IGNhbiBmaXggYXJlIHdlbGNvbWUuIFlldCwgYXMgeW91IHBvaW50IG91dCwgYQpwcm9wZXIgY29t
bWl0dGVkIGZpeCBpcyByZXF1aXJlZC4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNz
aW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LW10ZC8K
