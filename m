Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2DC606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=32c1WARg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pCADFF06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lKGowIt3yDdWNp3tqkd/tsbYzEtHep10GdFc3/6WFwg=; b=32c1WARgRpQRMBuJruWbD1CNb1
	aE05g2z+TgegOMECp3EgOXCDwftM7KgcYbs+BNCZoXCIJQ7o7wplWM/FOZfAvc4EgjdGEoSaXn7ze
	1q7xEMAUtWQyTgw4AjhiB9gJ803Jco6I3d3gCMdATLpqhnIXhtCmc3qSaL/veiT0Xosyr2hM7Q2ls
	Mxk3xqTIMwnp7jJ+yfSk3qZXfkYKV3FaOfipZ9Cub5zRSC/z7iczBhc/N8TAfk/hWP15xu/SoZTgc
	L9xbvss3r8oZo47UlkcPpCFxiBm8vB5SJAEo1HOOlTfYBctvNI3SjX/Zv5I2zRa0zFNKzIN4lhdHH
	ypclIsdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFK6-0000000Bh3g-2mrz;
	Wed, 09 Dec 2026 10:54:58 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFK2-0000000Bh1s-1PUL
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:54:56 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 89F661A1922;
	Wed,  9 Dec 2026 10:54:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5006E601DE;
	Wed,  9 Dec 2026 10:54:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 92E2811ED09C8;
	Wed, 09 Dec 2026 11:54:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813690; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=r8EHoU4grHPajKrVbRwK0djjtUgoIBteDT5KW1c0QJ8=;
	b=pCADFF068+aUFlKlJm2rx7fqOvk5hAV2ZbhMw3q+7yhEMn+lVXVD8Wkw+bwGCYXpzii7Mv
	J6gDtBg/nvycktiXftd9lyt6xcbBBiThLx2auyb8phg/7N6kPoosIJcvjccvIfryOjs1E5
	dEPEQycg6yE7P18O4SMCAyhEzY/fy87JgrhkkH2SY271Zry+pRFVr1IrQhdqHxltDl1JS6
	c6SYsPdvbU9TdryYsX82wyrB8CsLSccFImvcp1JaUCErGf9y6moEiGVGMHeS8XJ11Qq9tc
	UhQ3hNiI5YmoRd7LZR+QH7HZUJRG4xxyPIfvRQksMQ50f7Z77nk+L1LHcLMV6Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	(James Hilliard's message of "Fri, 04 Dec 2026 23:53:32 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 11:54:46 +0100
Message-ID: <875wx24tc9.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025455_651937_EE9D8687 
X-CRM114-Status: GOOD (  13.22  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDQvMTIvMjAyNiBhdCAyMzo1MzozMiAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gQSBzcGFyZS1vbmx5IHJlYWQgdGhhdCBlbmRzIHBh
cnR3YXkgdGhyb3VnaCBpdHMgbGFzdCBwYWdlIGNhbiBjb3B5IG1vcmUKPiBieXRlcyB0aGFuIHJl
cXVlc3RlZC4gU2VwYXJhdGVseSwgT25lTkFORCB1c2VzIGxvdyBiaXRzIG9mIHRoZSBtYWluCj4g
ZGF0YSBhZGRyZXNzIHRvIHNlbGVjdCBzcGFyZSBieXRlcywgc28gYSByZWFkIG9yIHdyaXRlIGNh
biBzdGFydCBhdCB0aGUKPiB3cm9uZyBwb3NpdGlvbiB3aXRoaW4gdGhlIHNwYXJlIGFyZWEuCj4K
PiBMaW1pdCB0aGUgbGFzdCByZWFkIHRvIHRoZSBieXRlcyBzdGlsbCByZXF1ZXN0ZWQuIFRha2Ug
dGhlIHNwYXJlCj4gb2Zmc2V0IGZyb20gdGhlIE9PQiByZXF1ZXN0IGFuZCBoYXZlIHRoZSBiYWQt
YmxvY2sgbWFya2VyIHdyaXRlciBwYXNzCj4gaXRzIG9mZnNldCB0aGVyZSBhcyB3ZWxsLgo+Cj4g
U2lnbmVkLW9mZi1ieTogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+
Cj4KPiAtLS0KPiBKYW1lcyBIaWxsaWFyZCAoMik6Cj4gICAgICAgbXRkOiBvbmVuYW5kOiBsaW1p
dCB0aGUgbGFzdCBzcGFyZS1hcmVhIHJlYWQgdG8gdGhlIHJlbWFpbmluZyBieXRlcwo+ICAgICAg
IG10ZDogb25lbmFuZDogdGFrZSB0aGUgc3BhcmUtYXJlYSBjb2x1bW4gZnJvbSB0aGUgT09CIHJl
cXVlc3QKPgo+ICBkcml2ZXJzL210ZC9uYW5kL29uZW5hbmQvb25lbmFuZF9iYXNlLmMgfCAxMzAg
KysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDQwIGlu
c2VydGlvbnMoKyksIDkwIGRlbGV0aW9ucygtKQo+IC0tLQo+IGJhc2UtY29tbWl0OiA0ZTU0NTdm
Y2JjMTRkMjFlN2MwMDRjMzE1OWU3OGZjNjM4MzgwMjllCj4gYmFzZS10cmVlOiBnaXQ6Ly9naXQu
a2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvbXRkL2xpbnV4LmdpdCBtdGQvbmV4
dAo+IGNoYW5nZS1pZDogMjAyNjEyMDQtc3VibWl0LW9uZW5hbmQtb29iLWZpeGVzLXYxLTEwZGIz
NDdjZjRiYwoKUHJlcmVxdWlzaXRlcyBhcmUgbm90IHJlbGV2YW50LiBUaGUgb25lbmFuZCBwYXRj
aCBzZXQgc2hvdWxkIGJlCmluZGVwZW5kZW50LiBQbGVhc2UgYmFzZSBhbGwgeW91ciBzZXJpZXMg
b24gbmFuZC9uZXh0IG9yIG10ZC9uZXh0LCBub3QKb24geW91ciBvdGhlciBzZXJpZXMuIE90aGVy
d2lzZSB3aGVuIEkgYXBwbHkgdGhlbSBpdCBjcmVhdGVzIGFuIGFic29sdXRlCm1lc3MgYW5kIGEg
bG90IG9mIGNvbmZsaWN0cy4gT3JkZXIgYW5kIHBhY2UgdGhlIHN1Ym1pc3Npb25zIGlmIG5lZWRl
ZC4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
