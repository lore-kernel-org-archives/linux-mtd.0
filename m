Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84ECD606A339
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LoQxXyl1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qned5AWT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AB/5HXToYk9ZVezfAAFBMYYylhoTSGquq66WB+BayFI=; b=LoQxXyl1OJj2frkxCL0QuHpexc
	LbDeI8mW/ODNIfOhwuHjEaFfE2+jfgIGmglIG4iFMFWojm++6PcKyZ5STZQP06q5FddbzyT8qWsWM
	t3Dcrmhx/3C2gPaAsBrosF9WmiUMqP5aha276ZgpODzbYLqBJ6xNUFYTTX6ZO0pfZ2xc9Tc80g6zg
	qPvwBBuuUd7rzk3YQeXQfrUjVSwDwZb4mbbY6U/fKxjalB+y4QWgdVpuYqtqkYJ2F/kwaeW7bT69C
	/2V7QwcYVfMEe8/GD3WcSe3BTjHKaCgL8QS4VWM9G0OAhrUxIW2oC07gpUpi3h25K8aF/fQQ7LV0k
	mytyM1Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwvL-0000000AMp8-0yzg;
	Tue, 22 Dec 2026 10:16:51 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwvI-0000000AMoj-39hi
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:16:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 877274E41A86;
	Tue, 22 Dec 2026 10:16:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5B992602E5;
	Tue, 22 Dec 2026 10:16:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A2D7103C1B77;
	Tue, 22 Dec 2026 11:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797934603; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=DjBT3jZypcQSC9abWCCbFmye4Xyy7nAyDr+Pjquc0Qw=;
	b=qned5AWTY3/lLmPUYwgnAVdS5vNhDE5q3jhDFrMFLxcEA4bT4VOr/KEXk6PRDABVBVjnRI
	HBWcjqJssTln7lSyI/79HcTPGK+4Wyx0Ae096Nzi3QYGilBBlmdTs+APlzMbtjPY9JltKl
	ugu6F+RZ/F/nQWWM8yHgSrD/PJtMMhZiI+dTfo+QRqH1iyV9TmoKjD3i/TVQ50iJZbvy5a
	QsdlqVYT3HuK95cU0F5iWeDNkhic7UwaXGynWm767NO5OZZIf7qkqK6WpEetBU0WXuJlJW
	mdzbo5Qg6PDEC3f5df8hQUpre5wN8+huKfm6b9Kzx1kxY4IKk9fmEsBNLZUhQg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Liu Chao
 <liuc63@xiaopeng.com>
Subject: Re: [PATCH 1/2] mtd: rawnand: nuvoton: reject invalid BCH error counts
In-Reply-To: <20261222100116.76262-2-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:15 +0800")
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
	<20261222100116.76262-2-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:16:39 +0100
Message-ID: <87ld5h8vso.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021648_956776_BB8E4114 
X-CRM114-Status: GOOD (  11.65  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjIvMTIvMjAyNiBhdCAxODowMToxNSArMDgsIEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Bl
bmcuY29tPiB3cm90ZToKCj4gbWEzNV9uZmlfZWNjX2NoZWNrKCkgdGFrZXMgdGhlIGVycm9yIGNv
dW50IGZyb20gdGhlIGNvbnRyb2xsZXIgc3RhdHVzCj4gcmVnaXN0ZXIsIG1hc2tzIGl0IHdpdGgg
RUNDX0VSUl9DTlRfTUFTSyAoR0VOTUFTSyg0LCAwKSwgc28gaXQgcmVhY2hlcwo+IDMxKSBhbmQg
cGFzc2VzIGl0IHRvIG1hMzVfbmZpX2NvcnJlY3QoKSB1bmNoZWNrZWQ6Cj4KPiAJY250ID0gKHN0
YXR1cyA+PiAyKSAmIEVDQ19FUlJfQ05UX01BU0s7Cj4gCW1hMzVfbmZpX2NvcnJlY3QoY2hpcCwg
aiAqIDQgKyBpLCBjbnQsIGFkZHIpOwo+IAltYXhiaXRmbGlwcyA9IG1heF90KHUzMiwgbWF4Yml0
ZmxpcHMsIGNudCk7Cj4gCW10ZC0+ZWNjX3N0YXRzLmNvcnJlY3RlZCArPSBjbnQ7Cj4KPiBtYTM1
X25maV9jb3JyZWN0KCkgZmlsbHMgdGVtcF9kYXRhW10gYW5kIHRlbXBfYWRkcltdLCAyNCBlbnRy
aWVzIGVhY2gsCj4gZnJvbSB0aGF0IGNvdW50IGFuZCB0aGVuIHdhbGtzIGVycl9jbnQgb2YgdGhl
bSwgc28gYSBjb3VudCBhYm92ZSAyNAo+IHJlYWRzIGJvdGggYXJyYXlzIHBhc3QgdGhlIGVuZCBh
bmQgdXNlcyB1bmluaXRpYWxpemVkIHN0YWNrIHdvcmRzIGFzCj4gY29ycmVjdGlvbiBvZmZzZXRz
IGFuZCB2YWx1ZXM7IHRoZSBjb3VudCBpcyBhbHNvIHJlY29yZGVkIGFzIGNvcnJlY3RlZAo+IGJp
dGZsaXBzLCBhbHRob3VnaCB0aGUgZHJpdmVyIG9ubHkgc3VwcG9ydHMgQkNIIHN0cmVuZ3RocyBv
ZiA4LCAxMiBhbmQKPiAyNC4KClRoYXQncyBoYXJkd2FyZS4gVW5sZXNzIHdlIGhhdmUgcHJvb2Yg
dGhhdCB0aGUgaGFyZHdhcmUgaXMgYnVnZ3ksIHRoZXJlCmlzIG5vIHJlYXNvbiB0byBkbyB0aGF0
LiBUaGUgY29udHJvbGxlciBjYW4gb25seSBiZSBjb25maWd1cmVkIHRvCmNvcnJlY3QgdXAgdG8g
MjQgYml0ZmxpcHMsIHNvIGl0IHdvbid0IHJldHVybiBhIGJpZ2dlciBudW1iZXIuIFdlIG5lZWQg
NQpiaXRzIHRvIHN0b3JlIHRoaXMgdmFsdWUsIHRoYXQncyB3aHkgd2UgcmVhZCA1IGJpdHMuCgpU
aGlzIGlzIGFuIExMTSBoYWxsdWNpbmF0aW5nIGJlY2F1c2UgaXQgZG9lcyBub3QgdW5kZXJzdGFu
ZCB0aGUgcGh5c2ljYWwKd29ybGQuCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
