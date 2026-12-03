Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E68F606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 16:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nEKAs6FQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=LyT8t3HE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BV8U/0rvbvx4UciJouA71qT1AYethRyIOW1ei890QYg=; b=nEKAs6FQxFfDOJMuWv8zs+v23X
	cjzCE63TZPDveEmkkiGMYXqyrzdBZPN445kbIEUjhQw+uhBr1mQGma63QpQqu3lpF0o0vOHUkDhFN
	hS2WYFyJta0MNEZVlKeB/CDdNNfPZpFI00oMu1h/aZHQuDaZ1ZngzHFl5JLu3ORg/mBdCerWRONiU
	aHrUwbExLpGcEumxbXoiz7PDthqIWeTYGhosxiyDyi4z4Kloq606S8+ZHuUi+lR48iP3qqo3H57u/
	C81DQ46wRhwZrOttlaOyOWRWVT3DBppCGLc18Ixw6fAFjw17rbOnxn0wY6UBMf45BXoazaPeYImhz
	R3UZHSPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9wb-0000000FKJJ-2ZkO;
	Thu, 03 Dec 2026 16:46:05 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9wY-0000000FKIJ-2GeJ
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 16:46:04 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48dee593f18so51524f8f.3
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 08:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796316360; x=1796921160; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ac20fTX4mWkOt1NNWv8LInYaGWqqirFSOIzCl+B9mE=;
        b=LyT8t3HEjUNepGX/595JA2vYgVmxtekcoM9vayvD+7Q3nCROfTzY4CdodVB+VK0aSd
         RR3/UJFnHNhvkHp5mU8WhTK/z3A46P1ZeewatRZMMdmYp1m+tJRXGyinbOk+lPWi4Yhq
         SrFYstXGmdKlxxLs1UzKw+sKlumTZJw4K8CwX7Iwe2eJkoMATDVbyv+eWv6r3INmHWu2
         qgvcRZQiqccM4CEVaPMVPNupeNpG2fyRIUaYX1mdqHkXq4RU5GQOpKjMeYwRhFDGgQVJ
         psorWrJH87EF79hmBQ0xzUNuClbJwQbkr/St1Vkf51/uEAMdmhqQKcB0JgciDxfxF+XZ
         L/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316360; x=1796921160;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ac20fTX4mWkOt1NNWv8LInYaGWqqirFSOIzCl+B9mE=;
        b=vb/Aw/D/3GbaN72/ihTJFCYwGA2IXWI6xqg57LvorvgnV5XD2ZUAGv4awi0qIrC/y/
         InsRDeGr+1Qkb02EduMyD0z8YJPkkzEaFkGtBHWc/l82+IZpHS7pIBcVXHkLs7qWlItf
         1yZPx3HPCGEk7NGqk+gnkuLcLKi9dtGGmUc8Lc4JTe0j4QmouSjhsq3itFzY4Msc20xl
         KJvTLd8uceOInb1PogRNWvEyCe3foPx3aFKKc7HXliF+sAYYhEaqDd0QGDRJmpi9cHgC
         t4KnQ8QweUPTDc8hRuxi4USoOLxAGS4VsALzy/bIi4hk6j3Y+p5xLp0bB0tPZ1XfAGEl
         F3TQ==
X-Forwarded-Encrypted: i=1; AL+hErHxGOVqqKTi7AaOHxRJWJtBXn1y/DD1dI4uUyqdotjShqprpKfudGoXIk/boTrd1RDZYTS1vpaTnOc=@lists.infradead.org
X-Gm-Message-State: APuU4Z+5Dcp8p3dtsSP59ZNz3afh/wOPJdZdB+yJL8zdlJPXZE9230RJ
	fjaAk+TdrJn51nU547iwM7fvbc6c8zd9Q+XM8Kcrc02CGit1+NbUblwxxk4UFEsAg6E=
X-Gm-Gg: AZFdTZfmjhAq2rdkD6sR3DSVYPtlPXusFwmADwwc6RyqA4zsENvKeTQiCb/MAc/3Qml
	lMGzYVW16a+oM1Untn7N1PFQyXuj9cWP9v4XGeRYBPXbqlc8hHB4BLtEaLse9wXrhUW1EpQIP9Z
	QvAz8h6M1EhM0eY3cMDxRH8/pr6q1l7p4CGR40NLCWjCn20DgpWRvXIJDo0PAKMAixNaPJctuXr
	HKKx6anlbVIlK+E6WV0Y1lICOEXbW75LGHy0lTQU0ItgVUTDDxpFcnSxA7w0Q8Q1nFDuduT5xOY
	d39PEyvia58dTTdLoZ7gNclhHM+kUTS5LNuOeqVM9ESaNK+3hiLjiusAE/xtExNVqH36HvBdRC6
	k3ayyhxtCQcey34BktMFLyvS9tSQG4KcwgcHE8xHJ4HJyam1+I0mCM1D+Ocef6kzYrkQmleBYb7
	4Ei5osIGONn9OIqqAngqc0DhmtXJURfX+2IEOzjwI8/5D3IBnJlJcXX+Q1cqn04uC0JIdY71thM
	B6fnvQ8MZg2gb3kpb+QWHO4OTZ9PbBaqAcBIFdWp5e6RzUhMvoKpSlZ2MM3w5SVWd9qv9QbDyzM
	XB0Rz/+pAo/ZqLE7IGTGzC7Cky2day9EyjUNRA==
X-Received: by 2002:a05:6000:18a6:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4abab5ea3a8mr90298117f8f.4.1796316359921;
        Thu, 03 Dec 2026 08:45:59 -0800 (PST)
Received: from somecomputer ([2001:4bb8:12c:218f:664f:ae72:378a:3e49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad349sm166154f8f.16.2026.12.03.08.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:59 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Usyskin, Alexander" <alexander.usyskin@intel.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 "linux-mtd@lists.infradead.org" <linux-mtd@lists.infradead.org>,
 "NG, TZE YEE (Altera Corp)" <tze.yee.ng@altera.com>,
 "horms@kernel.org" <horms@kernel.org>,
 "pabeni@redhat.com" <pabeni@redhat.com>, "kuba@kernel.org" <kuba@kernel.org>,
 "edumazet@google.com" <edumazet@google.com>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "miklos@szeredi.hu" <miklos@szeredi.hu>, "vigneshr@ti.com" <vigneshr@ti.com>,
 "david.oberhollenzer@sigma-star.at" <david.oberhollenzer@sigma-star.at>,
 "upstream+linux@sigma-star.at" <upstream+linux@sigma-star.at>,
 Richard Weinberger <richard@nod.at>,
 "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
Date: Thu, 03 Dec 2026 17:45:52 +0100
Message-ID: <KNRUN1wmQ06DjuLs7C7D3w@sigma-star.at>
In-Reply-To: <87wlpqiqh2.fsf@bootlin.com>
References: <20261130082634.2750846-1-rw@kernel.org>
 <DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
 <87wlpqiqh2.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_084602_909203_E54DFB6E 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRG9ubmVyc3RhZywgMy4gRGV6ZW1iZXIgMjAyNiAxMTo1NCBNaXF1ZWwgUmF5bmFsIHdyb3Rl
Ogo+ID4+IEkgd29uZGVyZWQgd2h5IHRoaXMgY2FuIGhhcHBlbiwgdGhlbiBJIGZvdW5kIHRoYXQg
bXRkY29yZSBjYWxscwo+ID4+IG1vZHVsZV9wdXQoKQo+ID4+IGJlZm9yZSAtPl9wdXRfZGV2aWNl
KCkuCj4gPj4gVGhpcyB3YXMgaW50cm9kdWNlZCBieSBjb21taXQgNzljNGE1NjI1MDIxICgibXRk
OiBjYWxsIGV4dGVybmFsIF9nZXQgYW5kCj4gPj4gX3B1dCBpbiByaWdodCBvcmRlciIpLgo+ID4+
IAo+ID4+IEhvdyBjYW4gdGhpcyBiZSBjb3JyZWN0Pwo+ID4+IAo+ID4KPiA+IEkgc3VwcG9zZSB0
aGF0IHdhcyBvdmVyc2lnaHQgaW4gbXkgcGF0Y2ggLSBJJ3ZlIG1pc3NlZCB0aGF0Cj4gPiBtb2R1
bGVfcHV0KCkuCj4gCj4gU2FtZS4KPiAKPiA+IFRoZXJlIGlzIGEgcGF0Y2ggZnJvbSBUemUgWWVl
IE5nIHRoYXQgZml4ZXMgdGhpczoKPiA+ICJbUEFUQ0ggdjMgMS8yXSBtdGQ6IGNvcmU6IGRyb3Ag
dGhlIG1vZHVsZSByZWZlcmVuY2UgYWZ0ZXIgLT5fcHV0X2RldmljZSgpIgo+ID4gaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMDIyMDM1MzUyLjUyMTI5LTItdHplLnllZS5uZ0BhbHRl
cmEuY29tLwo+IAo+IEkgd2lsbCB0YWtlIGl0IHRocm91Z2ggbXRkL25leHQgKG5vdCBmaXhlcywg
SSBoYXZlbid0IHNlbnQgdGhlIFBSIHlldCwKPiBiZWNhdXNlIEknbSBsYXRlLCBhbmQgaW50cm9k
dWNpbmcgdGhpcyBraW5kIG9mIGNoYW5nZSBhdCB0aGUgbGFzdCBtaW51dGUKPiBpcyB0b28gcmlz
a3kpLgoKVGhhbmsgeW91IGJvdGggZm9yIHRoZSBxdWljayBjbGFyaWZpY2F0aW9uIQpHb29kIHRv
IHNlZSB0aGF0IHRoZXJlIGlzIGFscmVhZHkgZml4IGF2YWlsYWJsZS4KClRoYW5rcywKLy9yaWNo
YXJkCgotLSAK4oCL4oCL4oCL4oCL4oCLc2lnbWEgc3RhciBnbWJoIHwgRWR1YXJkLUJvZGVtLUdh
c3NlIDYsIDYwMjAgSW5uc2JydWNrLCBBVVQgVUlEL1ZBVCBOcjoKQVRVIDY2OTY0MTE4IHwgRk46
IDM3NDI4N3kKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
