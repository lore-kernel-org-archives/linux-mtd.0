Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96585606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2lYg/RmM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YV8OMlN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sqcCkv3CajG9drvgW1z/qkJ+1mMdZH+nIEbpHoaMWGI=; b=2lYg/RmM8Q935HZEIRDpyqFgPe
	iEf0qjRMvaYYBYb15xcCEw8CEx3RE5mFK44klhy7bp+Cc+sksGxEIDp9IowdZWstqwMxo7YOeBNuV
	fpjeTqPmTN3KEY0aNABF8ReI6tICCKn+s18OoOyQ1Tszh9rX/xedO26f7i/u/ygqtgQror+jPHlhB
	SsYQSMFI5I+fL+qM85lrvzsVXRz2Xtl7K14B3vF9R3IqN4f9yY4MKlzJf8hJxicIMa2QWHFQ2F908
	mE/HVo2RckY6PPqwl1DgQBwbZNqvk2uaIeS7vgekWu/Z/ttNeUXFyWpZercDOQA8CSEe72ype8ztx
	lYf/p8TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb48s-0000000AWt8-2PKn;
	Tue, 08 Dec 2026 22:58:38 +0000
Received: from mail-ua1-x92d.google.com ([2607:f8b0:4864:20::92d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb48p-0000000AWsg-3NvI
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 22:58:37 +0000
Received: by mail-ua1-x92d.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so83145241.1
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 14:58:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796770714; cv=none;
        d=google.com; s=arc-20260327;
        b=p55vhHjCC4AqqNZgix5bRmlK1XTFAP6dvBSegOlQ1ls8DOON9KQNVFz6Wfqngwx7wK
         bg9yQqh3ngxVDMfUpXHHRvttGLUo9sJO1tuchRE6lCVpBZHfQLkk5r1uM/3LByyNJJ9E
         1ump/ryKyOn3OBZcQ/0UhZgjlwPm4xsFsirMpdMdKckjyf9jhET1Yc/kPw5peePUrRSJ
         UwBoo/6n9K+KGf5A9XMiNn8r405sw/djs/c1ERwN6FSxeTcFEqlKoaLk4cwADbkr+0Pr
         EwKhSmT7c/cTOTwFuZw83rpL1BTpFdcPnj+as7ouPT+e1lH8RLNLq7NNJsL2MvOB6DTb
         4qpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        fh=QuX38imIq0PA38wcKB+9tQv8X61vSivFN/eZ2nmGmbM=;
        b=nuLzNoYlCrEgs8QHIZ/A4PNuNqxGyafCm9mBLe9gfTm3AFtJHE8xMQRo7bL3LOcUuW
         INzQ2zlpl10qT2iGU59/qhLVECF4jWAhBUVZdyY+NKPelU98jFvSoQxgBz+QTwMe2VOI
         UG+u2byDXL1srju0mox6F/X/xGwmAoSyIj7YUZH9whG4DWPbAKoI0vMqpUbrhXPRzdSP
         IJJF+lUan9cIurz753qGDtQYl5Ymak/7OrWHMqMzH/eQ8mrdiEG505I1mw6GJQuZhMiG
         x95HsrDjY5gjGAL0kON97CYTeLCjOP1ROzbQCVXDVYmB52rL7NjRSKfb+xa/31m4NDkV
         Rxhg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796770714; x=1797375514; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        b=YV8OMlN7y9HVeKOk3wvHDFqDhiY2j23i6vlmczi2mjlolEHPcavO1aOKa8ktdvLtYj
         dPzFljXuMDvBY+SPB7JIFU5XH0ncToibaxLcD6asb4MXEB3iGPe0VUQAgSaulerWG5vR
         /7qMx2iu59hN2qNtCrv/p4vBgPv+LctL6BueP14JaPp9amos+kJE0sn8Yp6ynlB4rpYl
         SMyI6fsv/C+IA8vULiuldU64HqGR+jr9R51N3gE0aHcztFksNmlV+qYqXZvjPSjnsGVN
         HRKlBrnpICycA/wO2asNCY4KNbCrwu/EdxxJXC19UOuIs/Jkn8icvAXgESsmYjL43uS8
         qYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770714; x=1797375514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6Ilhv36LywXTpLfjOat/ddx5gZ1fWSvX14v+WD/Hv8=;
        b=qS9PcBlHLUIY74OB2r02NO+nWGP6oRgb15NyZvApRm3TqlJ0+wdhyBv6h0eX4XG9yX
         zN6xeH9vTdoXjuRxadxmtEdXllIL+FY6O5TqSDfNyomPegzK5DvESOBzgBuHo15eRc6M
         5qCmBNPJ3XMTBNtOkQWrSCZr+V6UhRetAHGlu40/BIOU3masF1JB8+nHl8LSKGmILw5G
         8JYuwiclIHCBz/inktcKUtYcuN+5EPfKQkXriSXdOvbjY/Ip8Bia+/PwYvZtw9VbyNi3
         L39fuGLg1UiHZR0dedkusvqjyyxM/RLWTFdLnESdPmhv48ZytTMQeBTpdGfTJGIdU5ne
         HPiA==
X-Forwarded-Encrypted: i=1; AL+hErGq7c6cqdbHyoLM6wtGaXPCYHpg1s+C/0vd8uwXtzs+RUj8ax6iOge0muIUFuypHb8lGmYifr1VKTI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHBmY0rx5QYXT6Mw2Z/juCDDC57OGKJfkbSQNJl8IOx1NWFkyV2
	Mj7GHndXqHp1wUULhCCRoFCqHdya1/z86Hr+6M/JkEzpeIZsh2f0p+TFqzOFww466DswVlA/Drb
	a9sK+40ZoNRNCbB4cX8JaQUQ+IFgGISY=
X-Gm-Gg: AZFdTZf/HPnOa/k5wq1LLn3JcTXfxIeaJ5mC9v/+d6r/nT00uDIwguLcZ5XbN04OlSS
	YiBkye3uLbtibWy8OGQFY1y0ZGQBxkKJ4SnMsRJImnBtiCbmlEt3bjTvjwJjydHoJ6srusOGuns
	r/+viAmhoIa1Gc/4/NFQVwmowkhKbjznk4UTvHaEsr0+SVMgmJwqPW+GkXquiWmefpuFY+wPkhE
	90RpchNcaQao/z2p8oRP5yQH1v3DE+6vaIkfScUJ/uBD3lEJ+uQSyaoxvUM+lUYz5k6uyPfUK91
	hd4iVSxIHnDVmnOBIvOdRVGjMSQWKFKNXWFWgd7dnYcEw2/KDvzxkohNKUoqR7NVwvGzvsnBihW
	asDll2jIxfL1Va9d0apZeBej/KDaWiaucYSs1tto2/qpZDTBrTiZGduhAEQq77YGpbdBVS0kIh2
	u0xVQavMm6Gnr9WOde1LwB/SNX6AoNsKfsMAjrE2Mu1tHrqNfmp3KTcU3naCfKjXwkedIQum0w9
	4v1tQkWUn03qhlAH6ZIAaxhuvVWzk4=
X-Received: by 2002:a05:6122:390f:b0:5ef:f645:f785 with SMTP id
 71dfb90a1353d-5f05312e251mr328675e0c.3.1796770714071; Tue, 08 Dec 2026
 14:58:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
 <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com> <87o6av5rzi.fsf@bootlin.com>
In-Reply-To: <87o6av5rzi.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 15:58:22 -0700
X-Gm-Features: Aa3M54rDuvjPfCZQPaLUb_icoRXk_bXD8Hsa_a6gJajgG9UOr3Nvlh63obgbSpo
Message-ID: <CADvTj4rzDvaBb9kSosZ+yYSM73sx2zLS96PpVABQBQ+9tz7uCw@mail.gmail.com>
Subject: Re: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their
 backing pages
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	=?UTF-8?B?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_145835_859490_480C58C5 
X-CRM114-Status: GOOD (  14.22  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAzOjI24oCvUE0gTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJh
eW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBPbiAwNi8xMi8yMDI2IGF0IDAyOjU4OjUwIC0w
NywgSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgo+Cj4g
PiBBIE1FTVJFQUQgY2FuIHJldHVybiB0aGUgc2FtZSBzcGFyZSBieXRlcyB0d2ljZSBpZiBhIGNo
dW5rIHJlYWRzIHBhc3QKPiA+IGl0cyBsYXN0IGRhdGEgcGFnZQo+Cj4gSSBkb24ndCB0aGluayBz
by4gSSdtIHNvcnJ5LCBJJ20gbm90IGdvbm5hIGJvdGhlciByZWFkaW5nIHRoZSByZXN0LiBJZgo+
IHRoYXQgaGFwcGVucywgdGhlbiB0aGUgZml4IHNob3VsZCBiZSB0byBwcmV2ZW50IGl0LgoKSXQg
aGFwcGVucyBvbiBTUEktTkFORC4gbXRkY2hhcl9yZWFkX2lvY3RsKCkgbGltaXRzIHRoZSBkYXRh
IGFuZCB0aGUKc3BhcmUgYnl0ZXMgb2YgZWFjaCBjaHVuayBzZXBhcmF0ZWx5LCBlYWNoIHRvIGVy
YXNlc2l6ZSBieXRlcy4Kc3BpbmFuZF9tdGRfcmVndWxhcl9wYWdlX3JlYWQoKSB3YWxrcyB0aGUg
cGFnZXMgd2l0aApuYW5kZGV2X2lvX2Zvcl9lYWNoX3BhZ2UoKSwgd2hpY2ggc3RvcHMgb25seSB3
aGVuIGJvdGggdGhlIGRhdGEgYW5kCnRoZSBzcGFyZSBieXRlcyBhcmUgZG9uZS4gV2hlbiBhIGNo
dW5rJ3Mgc3BhcmUgYnl0ZXMgY292ZXIgbW9yZSBwYWdlcwp0aGFuIGl0cyBkYXRhLCBpdCB0aGVy
ZWZvcmUgcmVhZHMgc3BhcmUgYXJlYXMgcGFzdCBpdHMgbGFzdCBkYXRhIHBhZ2UuCm10ZGNoYXIg
dGhlbiBhZHZhbmNlcyByZXEuc3RhcnQgYnkgb3BzLnJldGxlbiwgdGhlIGRhdGEgYnl0ZXMgYWxv
bmUsIHNvCnRoZSBuZXh0IGNodW5rIHJlYWRzIHRob3NlIHNwYXJlIGFyZWFzIGFnYWluLiBSYXcg
TkFORCBpcyBub3QgYWZmZWN0ZWQKYnkgdGhpcyBwYXJ0LCBiZWNhdXNlIG5hbmRfZG9fcmVhZF9v
cHMoKSBzdG9wcyBhdCB0aGUgbGFzdCBkYXRhIHBhZ2UuCgpGb3IgZXhhbXBsZSwgb24gYSBXMjVO
MDFHViAoMjA0OC1ieXRlIHBhZ2VzLCA2NCBzcGFyZSBieXRlcywgNjQgcGFnZXMKcGVyIGJsb2Nr
KSwgdGFrZSBhbiA4IE1pQiBNRU1SRUFEIGluIE1URF9PUFNfUExBQ0VfT09CIG1vZGUgd2l0aCBh
bGwKMjU2IEtpQiBvZiBpdHMgc3BhcmUgYnl0ZXMuIFRoZSBmaXJzdCBjYWxsIHJlYWRzIHRoZSBk
YXRhIG9mIHBhZ2VzCjAtNjMgYW5kIHRoZSBzcGFyZSBhcmVhcyBvZiBwYWdlcyAwLTIwNDcuIFRo
ZSBzZWNvbmQgc3RhcnRzIGF0IHBhZ2UgNjQKYW5kIHJlYWRzIHRoZSBzcGFyZSBhcmVhcyBvZiBw
YWdlcyA2NC0yMTExLiBVc2Vyc3BhY2UgZ2V0cyB0aGUgc3BhcmUKYXJlYXMgb2YgcGFnZXMgNjQt
MjA0NyB0d2ljZSBhbmQgbmV2ZXIgZ2V0cyB0aG9zZSBvZiBwYWdlcyAyMTEyLTQwOTUsCmFuZCB0
aGUgaW9jdGwgc3VjY2VlZHMgd2l0aCBib3RoIGxlbmd0aHMgcmVwb3J0ZWQgaW4gZnVsbC4KCkEg
c3BhcmUtb25seSBNRU1SRUFEIG9mIG1vcmUgdGhhbiBlcmFzZXNpemUgYnl0ZXMgcmVwZWF0cyBw
YWdlcyBvbiByYXcKTkFORCBhcyB3ZWxsOiBvcHMucmV0bGVuIHN0YXlzIDAsIHNvIHJlcS5zdGFy
dCBuZXZlciBtb3ZlcyBhbmQgZXZlcnkKY2h1bmsgcmVhZHMgdGhlIHNhbWUgcGFnZXMgYWdhaW4u
CgpQcmV2ZW50aW5nIGl0IG1lYW5zIHN0b3BwaW5nIHRoZSBzcGFyZSBieXRlcyBvZiBlYWNoIGlu
dGVybWVkaWF0ZSBjaHVuawphdCBpdHMgbGFzdCBkYXRhIHBhZ2UsIGFzIGFkanVzdF9vb2JfbGVu
Z3RoKCkgYWxyZWFkeSBkb2VzIGZvcgpNRU1XUklURSwgYW5kIG1vdmluZyByZXEuc3RhcnQgcGFz
dCB0aGUgcGFnZXMgYSBzcGFyZS1vbmx5IGNodW5rIGhhcwpyZWFkLiB2MSBbMF0gbWFkZSB0aGUg
Zmlyc3QgY2hhbmdlIGFsb25lLCBpbiB0aHJlZSBsaW5lcy4KClswXSBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9yLzIwMjYxMTA2LXN1Ym1pdC1tdGRjaGFyLXBhZ2UtY2h1bmtpbmctdjEtdjEtMi0y
OTczYTAzNTMxYmNAZ21haWwuY29tLwoKPgo+IE1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
