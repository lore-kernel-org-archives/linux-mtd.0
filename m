Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD29606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 19:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smDAadlk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQnLRMbd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4ymO6jmoD9btW6A0F9qi4eUKLblAj82OtLy/mB5wSeo=; b=smDAadlkP1zzWGBaAclumKWoCr
	SxOAhTdDRLHptsY/97FL74CfKrAzJ3yWG2+q7EPca8lWBONygyZ64REbzj1CyCr/i2JpU/KnbH2fs
	p67YSiakWCR7QGamc+la/cKPt21pGJecacIE+ehiGTm2o/oqwgDEySpnYfwY+RPpzg2PIgEVC2rRK
	MPWTwzODcj8V5XCKe9eyJ5hvmvaPNs6mM+Dv88qOFPu/4+4bGfomoI3SRng9E6PVyxwEK29mYgBc6
	AvlElbTpEwlyCnq2bf3k+3bPNqahzFl55kUj5eZWQ2hpbKN4pT23NprYAxBMmBb/utKUah3PzLPuM
	/78BNq3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkFC-0000000GSby-27oM;
	Thu, 10 Dec 2026 19:55:58 +0000
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkF7-0000000GSbD-3S9Z
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 19:55:55 +0000
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f04986986aso51840e0c.2
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 11:55:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932552; cv=none;
        d=google.com; s=arc-20260327;
        b=d/pv6T+uICVfPrxnnG3yRISAQMgpUaN27AdNcTZRWolvmVFSYSdDN8EsSR6iE5MED3
         vwK5StSfyYfmaFx1KJ62umqxO4HfwXzpKSn4MOeI7zS7CahvCwy4r/pK//EM2gwRrjBu
         riv38L5uNJaqjXav2WXKQsQTcLUSWsjwVaEEDMdETM+Hi6tYu//VMiH8/SpZlMtBwM3q
         56o3JFvg6ESk823nU76egcY8RzMXv5va+uUhKOmj/cF2GaWRvDp9FVd4qA6x48QJEi+f
         QyPap55eOb5yzxSlCfSz8KHkDCfny7Hrn5CVtI8NxpdJhhKiaeWUvxjKV7geJQzwZZFI
         onkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        fh=L5r/Xvqf5Rb9PigkKUgRmDV+zcLwfkGlE9hckW2YkoA=;
        b=K7PcQFEiWWMYNpHl1cQNHr37PdpoIzL50O8TPFRgzvbuhmeW+byIJ10RXlFN1EaT9W
         U4BqOad3PP8X7U/chQPShY+MAmtwEocPlXrXkFsJYtWE8cVjjuYa/rPpF/pO8WgfcHKR
         XX3Kbbbxwxss1MvsWJWP79rDVAtCWwc8fOe/k/ai6w6iXuHNBOs0/qX9GrmQTEVph4Ev
         fTw+Kqcy0j/+JZY5QLD2XP+6hIRtwmBodVBbGjHCSL3zx4GZKFvBHnMWIK7MMdf/zFRb
         /PRhCQAF5lySolXGbpS4zP/bLoEU9ZnPZ4Q7l36RtnYFXfnjyQ3JW9TmNC0DT+6fvqz+
         MzLQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932552; x=1797537352; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        b=rQnLRMbd7vJUPcFRAyz4qgUBcXhlRTjnnu8J56lqr7rIbetnPvb5ACyA7dPjlXXMx+
         cfCEoDkmMjtPpITk+y4y6ZiEqXUUIz2wVzjYHUM9d/hV8U0jTzRiZWogVkjxre4Qh6ux
         FSw6bWswe91SH/wQD1eEqvbgM+pn/Yc6OYIDxoikSg77ZHaSi7PET3sXzTu3h2KUoFI6
         njV9sJpWDtZkjyf35Ro/l16nVLjWZUM7qnep06Mffdqs3Gx7gD8DlkmEnlN+oPNXFvXP
         ewkBzQ8D9X0KK442216IuBH3ECUqxID6Cn1AJ2ak92002D9/Lp5nRa4FuDbgzJ+xiDPx
         0h9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932552; x=1797537352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        b=vRL3iYCvvSzYfEVtf4d7PJNOzPCNP+b32knZ222CbY8ei9pivFPvsXvWsopbm5b+fw
         r+62PvLiEZb2ARjTcOlWEII/KdL7AwNn0wXU/xKzx3qZMysmSa+S7EYg7osMuhexzX4K
         FjM9/4kjCotAw8TBRLw1YCymGAHtAgBxMTRnEYh3mrxyIEmD9RLD4/UtYlAiCHuC0OQX
         qOdo5zvm0LEkF2cryxBL2dhTMqgMzoOuMuIEjB8kmIGDnZuPPbsrHfraNS/UkZwUR4uz
         YBDSc2IyVYLrxIgnjFFqJLBnuOV8tHPOrLUpzi4V1qsJ4ufp+NNvZFF3p3jtmzHELMPn
         cuvg==
X-Forwarded-Encrypted: i=1; AL+hErGvh+1PMheqR7gL0lM52xUNaivTbQE83B4BmOxNRr6SJ9mEk6RwMorKIm2t8B5vZzecXi9glfE0bOk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGw5pPCFcNswRZ4B62YjOncIb4H3Bpw0rBDHmXmQm99s771VFKC
	Zc1s/TRQBza+uAErRsnmCun/0cQg6gJzBoLQOMhELk6jCS+ztOrqWQzvojVx5Ymub9Xnam9DR0h
	n29lJDrKdrSq0a2EBYpL8yVGB4KZkM0k=
X-Gm-Gg: AZFdTZcTRzHjXrdgw6U99hlaKl7zruBjcepFuUyOVGZ0V1/5/rJw5UJCHoRZKd0a13g
	GOoSDl2zgYPE+G5RlTcXlv9hi4aJ03duDBA/GwYNuUvojRwDxJeKizBdEWqOqnBueI+Vv8W5IbA
	SNlpGIRm49IllPAYGOhR2sIoCN8uT4Wl8mYZTFYFsjY2vujxFsMnZjXk/gk16hFBkz9Bdaaj/vR
	Hl32RNKh1K+nmwiveu9DHNVAcAIHH7lbUknzzXZWqZyQRnzUQuHR0emzkX1pj0enqRh6D4yHMtp
	6xydnq+29pdDeDQAkNih0Ge3WvIftIUJuYoztRMXaKxUqymzkgJjR7EIwgfptmTIRZPASJmZTTQ
	4ThwURS/8Ff5c6KXFgfkiKNjY1rrvF10fTAGJL3HKJk9my80Mb48wG+uTK6IjEuE06gcBYDc8v+
	EFgHjRofERTy8qzwT7cG5CONaw0VwoYFAvFR2brhK2OXHUuoN997ZOzk95ValdJm1cNj8neiqri
	rQHonpnrY9JW14sm29B5Cqpwykzm2ddyewshIvL1tyYMfC3v/UO
X-Received: by 2002:a05:6123:45:b0:5f0:48eb:e662 with SMTP id
 71dfb90a1353d-5f06769a349mr383631e0c.16.1796932552338; Thu, 10 Dec 2026
 11:55:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
 <875wx24tc9.fsf@bootlin.com> <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
 <878q1x1lfe.fsf@bootlin.com> <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
 <87o6atz7it.fsf@bootlin.com>
In-Reply-To: <87o6atz7it.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:55:41 -0700
X-Gm-Features: Aa3M54orDLZxsMsdsPCaXgzf5bV-CNnOw7t-MomNWmF0I8Ic-y1dwk_wvm_vYKI
Message-ID: <CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_115553_904178_0447D309 
X-CRM114-Status: GOOD (  33.51  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgNDo0MuKAr0FNIE1pcXVlbCBSYXluYWwgPG1pcXVlbC5y
YXluYWxAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gT24gMTAvMTIvMjAyNiBhdCAwMzo1MTozMyAt
MDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPiB3cm90ZToKPgo+
ID4gT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMzoyNuKAr0FNIE1pcXVlbCBSYXluYWwgPG1pcXVl
bC5yYXluYWxAYm9vdGxpbi5jb20+IHdyb3RlOgo+ID4+Cj4gPj4gT24gMTAvMTIvMjAyNiBhdCAw
Mjo0NDo0NyAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPiB3
cm90ZToKPiA+Pgo+ID4+ID4gT24gV2VkLCBEZWMgOSwgMjAyNiBhdCAzOjU04oCvQU0gTWlxdWVs
IFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4gPj4gPj4KPiA+PiA+
PiBPbiAwNC8xMi8yMDI2IGF0IDIzOjUzOjMyIC0wNywgSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhp
bGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgo+ID4+ID4+Cj4gPj4gPj4gPiBBIHNwYXJlLW9ubHkg
cmVhZCB0aGF0IGVuZHMgcGFydHdheSB0aHJvdWdoIGl0cyBsYXN0IHBhZ2UgY2FuIGNvcHkgbW9y
ZQo+ID4+ID4+ID4gYnl0ZXMgdGhhbiByZXF1ZXN0ZWQuIFNlcGFyYXRlbHksIE9uZU5BTkQgdXNl
cyBsb3cgYml0cyBvZiB0aGUgbWFpbgo+ID4+ID4+ID4gZGF0YSBhZGRyZXNzIHRvIHNlbGVjdCBz
cGFyZSBieXRlcywgc28gYSByZWFkIG9yIHdyaXRlIGNhbiBzdGFydCBhdCB0aGUKPiA+PiA+PiA+
IHdyb25nIHBvc2l0aW9uIHdpdGhpbiB0aGUgc3BhcmUgYXJlYS4KPiA+PiA+PiA+Cj4gPj4gPj4g
PiBMaW1pdCB0aGUgbGFzdCByZWFkIHRvIHRoZSBieXRlcyBzdGlsbCByZXF1ZXN0ZWQuIFRha2Ug
dGhlIHNwYXJlCj4gPj4gPj4gPiBvZmZzZXQgZnJvbSB0aGUgT09CIHJlcXVlc3QgYW5kIGhhdmUg
dGhlIGJhZC1ibG9jayBtYXJrZXIgd3JpdGVyIHBhc3MKPiA+PiA+PiA+IGl0cyBvZmZzZXQgdGhl
cmUgYXMgd2VsbC4KPiA+PiA+PiA+Cj4gPj4gPj4gPiBTaWduZWQtb2ZmLWJ5OiBKYW1lcyBIaWxs
aWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KPiA+PiA+PiA+Cj4gPj4gPj4gPiAtLS0K
PiA+PiA+PiA+IEphbWVzIEhpbGxpYXJkICgyKToKPiA+PiA+PiA+ICAgICAgIG10ZDogb25lbmFu
ZDogbGltaXQgdGhlIGxhc3Qgc3BhcmUtYXJlYSByZWFkIHRvIHRoZSByZW1haW5pbmcgYnl0ZXMK
PiA+PiA+PiA+ICAgICAgIG10ZDogb25lbmFuZDogdGFrZSB0aGUgc3BhcmUtYXJlYSBjb2x1bW4g
ZnJvbSB0aGUgT09CIHJlcXVlc3QKPiA+PiA+PiA+Cj4gPj4gPj4gPiAgZHJpdmVycy9tdGQvbmFu
ZC9vbmVuYW5kL29uZW5hbmRfYmFzZS5jIHwgMTMwICsrKysrKysrKystLS0tLS0tLS0tLS0tLS0t
LS0tLS0tCj4gPj4gPj4gPiAgMSBmaWxlIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKyksIDkwIGRl
bGV0aW9ucygtKQo+ID4+ID4+ID4gLS0tCj4gPj4gPj4gPiBiYXNlLWNvbW1pdDogNGU1NDU3ZmNi
YzE0ZDIxZTdjMDA0YzMxNTllNzhmYzYzODM4MDI5ZQo+ID4+ID4+ID4gYmFzZS10cmVlOiBnaXQ6
Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvbXRkL2xpbnV4LmdpdCBt
dGQvbmV4dAo+ID4+ID4+ID4gY2hhbmdlLWlkOiAyMDI2MTIwNC1zdWJtaXQtb25lbmFuZC1vb2It
Zml4ZXMtdjEtMTBkYjM0N2NmNGJjCj4gPj4gPj4KPiA+PiA+PiBQcmVyZXF1aXNpdGVzIGFyZSBu
b3QgcmVsZXZhbnQuIFRoZSBvbmVuYW5kIHBhdGNoIHNldCBzaG91bGQgYmUKPiA+PiA+PiBpbmRl
cGVuZGVudC4gUGxlYXNlIGJhc2UgYWxsIHlvdXIgc2VyaWVzIG9uIG5hbmQvbmV4dCBvciBtdGQv
bmV4dCwgbm90Cj4gPj4gPj4gb24geW91ciBvdGhlciBzZXJpZXMuIE90aGVyd2lzZSB3aGVuIEkg
YXBwbHkgdGhlbSBpdCBjcmVhdGVzIGFuIGFic29sdXRlCj4gPj4gPj4gbWVzcyBhbmQgYSBsb3Qg
b2YgY29uZmxpY3RzLiBPcmRlciBhbmQgcGFjZSB0aGUgc3VibWlzc2lvbnMgaWYgbmVlZGVkLgo+
ID4+ID4KPiA+PiA+IEkgYmFzZWQgdGhlc2UgdHdvIE9uZU5BTkQgcGF0Y2hlcyBkaXJlY3RseSBv
biA0ZTU0NTdmY2JjMTQsIHdoaWNoIHdhcwo+ID4+ID4gdGhlIHRpcCBvZiBtdGQvbmV4dCB3aGVu
IEkgcG9zdGVkIHRoZW0uIE5laXRoZXIgcGF0Y2ggZGVwZW5kcyBvbiB0aGUKPiA+PiA+IG10ZGNo
YXIgc2VyaWVzIG9yIGFueSBvdGhlciBzZXJpZXMuCj4gPj4gPgo+ID4+ID4gSSByZWNoZWNrZWQg
Ym90aCBwYXRjaGVzIGZyb20gbG9yZS4gVGhleSBhcHBseSBjbGVhbmx5LCBpbiBvcmRlciwgdG8K
PiA+PiA+IG5hbmQvbmV4dCBhdCA5MWQ2N2U5Y2I5MDcgYW5kIHRvIG10ZC9uZXh0IGF0IDkyMWFl
N2I3ODRlZCwgd2l0aCBubwo+ID4+ID4gb3RoZXIgcGF0Y2hlcyBuZWVkZWQgZmlyc3QuCj4gPj4K
PiA+PiBJIGRvbid0IGtub3csIHRoZXkgcHVsbGVkIG1hbnkgb2YgeW91IG90aGVyIHBhdGNoZXMu
IFRoZSBkZXBlbmRlbmNpZXMKPiA+PiBuZWVkIGZpeGluZy4gWW91IGNhbiBtYXliZSByZXRyeSBz
aW5jZSBJIHVwZGF0ZWQgdGhlIHRpcC4gWW91IHByb2JhYmx5Cj4gPj4gZG9uJ3QgbmVlZCBkZXBz
IGF0IGFsbCBpbiB0aGlzIGNhc2UgYWN0dWFsbHkuCj4gPgo+ID4gSSdtIGNvbmZ1c2VkLCBub25l
IG9mIHRoZSBtZXRhZGF0YSBzcGVjaWZpZXMgYW55IHByZXJlcXVpc2l0ZXMgaW4KPiA+IHRoaXMg
c2VyaWVzIGF0IGFsbC4gSSBkb3VibGUgY2hlY2tlZCB0aGlzIGFwcGxpZXMsIHRoZSBtZXRhZGF0
YSBmb3JtYXQKPiA+IGlzIHNsaWdodGx5IGRpZmZlcmVudCBoZXJlIHNpbmNlIEknbSB1c2luZyBh
IHByZS1yZWxlYXNlIGI0IGJ1dCBub25lCj4gPiBvZiB3aGF0IGlzIHNwZWNpZmllZCBoZXJlIGlz
IGEgZGVwZW5kZW5jeSBhbmQgc2hvdWxkIHdvcmsgZmluZSBpbgo+ID4gb2xkZXIgYjQgdmVyc2lv
bnMuCj4gPgo+ID4gV2hlbiBzcGVjaWZ5aW5nIGEgZGVwZW5kZW5jeSBpbiBiNCB5b3Ugd291bGQg
c2VlIHRhZ3MgbGlrZSB0aGVzZToKPiA+IHByZXJlcXVpc2l0ZS1jaGFuZ2UtaWQKPiA+IHByZXJl
cXVpc2l0ZS1tZXNzYWdlLWlkCj4gPiBwcmVyZXF1aXNpdGUtcGF0Y2gtaWQKPgo+IEkgdXNlIDAu
MTQuMy4gTm8gaWRlYSB3aHkgaXQgcHVsbGVkIHRob3NlIG90aGVyIHBhdGNoZXMuCgpJIHJlcHJv
ZHVjZWQgdGhpcyB3aXRoIGI0IDAuMTQuMyB1c2luZyB0aGUgT25lTkFORCBjb3ZlciBsZXR0ZXIn
cwptZXNzYWdlIElELiBJdCdzIGEgYjQgYnVnIHRoYXQgd2FzIGZpeGVkIGluIDAuMTUuMCBbMF0u
CgpXaGVuIGI0IHNoYXphbSBsb29rcyBmb3IgYSBuZXdlciByZXZpc2lvbiwgaXQgZmluZHMgbXkg
bXRkY2hhciB2NApjb3ZlciBsZXR0ZXIgWzFdLCB3aGljaCBsaXN0cyBPbmVOQU5EIGluIGEgcHJl
cmVxdWlzaXRlLWNoYW5nZS1pZAp0cmFpbGVyLiBiNCAwLjE0LjMgbWlzdGFrZXMgdGhhdCBmb3Ig
bXRkY2hhcidzIG93biBjaGFuZ2UtaWQgYW5kCnRyZWF0cyBtdGRjaGFyIHY0IGFzIGEgbmV3ZXIg
cmV2aXNpb24gb2YgT25lTkFORC4gSXQgdGhlbiBhcHBsaWVzIDE2CnBhdGNoZXM6IGZpdmUgRGlz
a09uQ2hpcCBHMywgdHdvIE9uZU5BTkQsIGFuZCBuaW5lIG10ZGNoYXIuIFRoZQpPbmVOQU5EIHNl
cmllcyBpdHNlbGYgaGFzIG5vIHByZXJlcXVpc2l0ZXMuCgpJIGNoZWNrZWQgdGhlIHNhbWUgbWVz
c2FnZSBJRCB3aXRoIGI0IDAuMTUuMCBhbmQgY3VycmVudCBtYXN0ZXIuClBsYWluIGI0IHNoYXph
bSBhcHBsaWVkIGp1c3QgdGhlIHR3byBPbmVOQU5EIHBhdGNoZXMgb24gYm90aC4KCk9uIDAuMTQu
MywgSSB2ZXJpZmllZCB0aGF0IHBpbm5pbmcgdjEgYWxzbyBhcHBsaWVzIGp1c3QgdGhvc2UgdHdv
OgoKICBiNCBzaGF6YW0gLXYxIDIwMjYxMjA0LXN1Ym1pdC1vbmVuYW5kLW9vYi1maXhlcy12MS12
MS0wLTZjNjg2MzRkMjM5YkBnbWFpbC5jb20KCkFsdGVybmF0aXZlbHksIGI0IGFtIHNraXBzIHRo
ZSBuZXdlci1yZXZpc2lvbiBsb29rdXAgYnkgZGVmYXVsdDoKCiAgYjQgYW0gLW8gLSAyMDI2MTIw
NC1zdWJtaXQtb25lbmFuZC1vb2ItZml4ZXMtdjEtdjEtMC02YzY4NjM0ZDIzOWJAZ21haWwuY29t
CnwgZ2l0IGFtCgpbMF0gaHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL3V0aWxzL2I0L2I0
LmdpdC9jb21taXQvP2lkPThhNjUyYWVhYWE5MGJlNGMyNmQ3YzJmYjVjZjg5OTg0MGM3MzdlYmQK
WzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMDYtc3VibWl0LW10ZGNoYXItcGFn
ZS1jaHVua2luZy12MS12NC0wLTViMjNjNzQ4N2QzOEBnbWFpbC5jb20vCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1
c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtbXRkLwo=
