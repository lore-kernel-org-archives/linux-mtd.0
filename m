Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07B5606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FrmyJ3jW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r1K8Qd3u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=up2ncOJLhMqQAVdFcMeq+zbEmO4D64m9t3idWmNxhgg=; b=FrmyJ3jWCIS+bLhopWdbjercIc
	DgC7dInlTCpbo1L7mgtE+OvCFPRyBnlHm64y4ZPuhn29siNHLUe4WB35VDV9KmDAgRHqcVs8pwWid
	xJp46q/dCrZDkZFebi4tFtiz9ej3SRljtsgWkf5ATxIjPvpwXOJvgc+HZo/hTgiqDaEYN7qI7BH2Z
	/ByILB/8an+op6p9X9XVYtUWHhDtDz8g2tCD7f0gQWnLbIuInIWyAq/jYerz33XQXf7zCD+hruY2j
	UVb6ZT8ZvWevwZLJK7nmSDq4tRWYqszeOGKYRRuABEDJaBZMFskwdJZNOw2nWzEPXP+Oiu9ScPf0w
	RrxXparA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZab5-00000001VhN-06G4;
	Fri, 04 Dec 2026 21:13:39 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaaz-00000001Vfw-1B1x
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:13:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 214811A190F;
	Fri,  4 Dec 2026 21:13:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E240F603C4;
	Fri,  4 Dec 2026 21:13:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4155A11EA17C8;
	Fri, 04 Dec 2026 22:13:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796418803; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Udyd2iLKifXn8vORq3lL3U2v308GvdtJKpfd7L9BIqw=;
	b=r1K8Qd3u9P1sl2SoLeDk4hdbgX0VTp4TS4LOBhYZ31KG/suKNC8uC3aGawFhMJgRxh+xeM
	TdX/dj5+LbCmYLjyDYenfyAC8fSQtJq60Le30e97iOgzupsZFUtctBuG23skf3Jmm7RcBH
	flWMOMyP9+J4ky8aPuL1ZSQN8wL4f14CuWt2jRutsbaUZaixnCZaTZxydHuNlmEU+RylGR
	wwM/zGEL/zMrqSNZqwdio5ocMLEp0nGHpO05ltr4zqZkIb+GyEvgSYNfhpszyYE6GCokxJ
	ylcj7vuQYe7mY/QUlSzl6Ab0dIY514y6prcHTI7X8hi5YVU8Zz3yzWfq2mJjbA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Maxim Levitsky <maximlevitsky@gmail.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH] mtd: rawnand: r852: disable the engine when card
 registration fails
In-Reply-To: <20261108-submit-r852-registration-unwind-v1-v1-1-e54be2c652c2@gmail.com>
	(James Hilliard's message of "Sun, 08 Nov 2026 17:20:55 -0700")
References: <20261108-submit-r852-registration-unwind-v1-v1-1-e54be2c652c2@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 22:13:20 +0100
Message-ID: <87ecbwhhqn.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_131333_962794_0BFD80AF 
X-CRM114-Status: UNSURE (   8.56  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDgvMTEvMjAyNiBhdCAxNzoyMDo1NSAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gcjg1Ml9yZWdpc3Rlcl9uYW5kX2RldmljZSgpIGVu
YWJsZXMgdGhlIE5BTkQgZW5naW5lIGJlZm9yZSBzY2FubmluZyBhbmQKPiByZWdpc3RlcmluZyB0
aGUgY2FyZC4gSWYgc21fcmVnaXN0ZXJfZGV2aWNlKCkgb3IgZGV2aWNlX2NyZWF0ZV9maWxlKCkK
PiBmYWlscywgdGhlIGVycm9yIHBhdGggbGVhdmVzIHRoZSBlbmdpbmUgZW5hYmxlZCB3aGlsZSBj
YXJkX3JlZ2lzdGVyZWQKPiByZW1haW5zIGNsZWFyLgo+Cj4gQSBzdWJzZXF1ZW50IHJlbW92YWwg
d29yayBpdGVtIHNlZXMgbm8gcmVnaXN0ZXJlZCBjYXJkIGFuZCBza2lwcwo+IHVucmVnaXN0cmF0
aW9uLiBUaGUgZGV2aWNlIHJlbW92YWwgcGF0aCBhbHNvIHJldHVybnMgaW1tZWRpYXRlbHkgZnJv
bQo+IHI4NTJfdW5yZWdpc3Rlcl9uYW5kX2RldmljZSgpIGluIHRoaXMgc3RhdGUsIHNvIG5laXRo
ZXIgcGF0aCBkaXNhYmxlcwo+IHRoZSBlbmdpbmUuCj4KPiBEaXNhYmxlIHRoZSBlbmdpbmUgaW4g
dGhlIGNvbW1vbiByZWdpc3RyYXRpb24tZmFpbHVyZSBwYXRoIGFmdGVyIGFueQo+IHJlcXVpcmVk
IE5BTkQgY2xlYW51cC4KPgo+IEZpeGVzOiA2N2UwNTRlOTE5MjQgKCJtdGQ6IG5hbmQ6IEFkZCBk
cml2ZXIgZm9yIFJpY29oIHhEL1NtYXJ0TWVkaWEgcmVhZGVyIikKPiBDYzogc3RhYmxlQHZnZXIu
a2VybmVsLm9yZwo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Ivc2FzaGlrby1vdXRi
b3gtMjA0MTY5QGtlcm5lbC5vcmcvCj4gU2lnbmVkLW9mZi1ieTogSmFtZXMgSGlsbGlhcmQgPGph
bWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+CgpTZWVtcyBsaWtlIHRoZXJlIGlzIGEgY29uZmxpY3Qg
d2l0aCB0aGUgb3RoZXIgcGF0Y2hlcy4gUGxlYXNlIHJlYmFzZSBvbgp0b3Agb2YgbmFuZC9uZXh0
LgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
