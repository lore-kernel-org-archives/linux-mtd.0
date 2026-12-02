Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A83606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 08:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nyvqfTFS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=dSw+ZdvL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=92COOsrGOBVW6H3JGdk1F2ECckZIs0u0YSpqoybqxG0=; b=nyvqfTFSrQm5ag6T0EGYIRI/Ef
	HA7bBikHb/8e72C9jGF7icVcBoYKJw1U/XYpl/chtRsEvSOkLKAsGyKzzP6gcS9/T7Pmdb7w2dVt3
	wSxFfdxU/H9IESuFI+y7mB+93KYQiiUb9B5HYhUYd/AFgVjiFlXBR7FD/8QmHe7KxjWY77tt9WYiC
	hiFQrM4pWXgNBZldQMSwHqknoTJVD8LxVcEbKkqVevlO14zuZ4or1NSEZj4PoPkpWMiMw65Rmf4QS
	b0LyIoyLLw25yG+/pELuQVGEGQcAa5h7l+T0HJJONT+5ij+gvr2NCVIzROj8J4POmeXDJdfZsc9gl
	jpVt8YQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfIZ-0000000Ac2Y-3jux;
	Wed, 02 Dec 2026 08:02:43 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfIW-0000000Ac0n-1MQy
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 08:02:42 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so8034832a12.3
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 00:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796198558; x=1796803358; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
        b=dSw+ZdvLl2O/jtiBesNSFpeYYV7uLcoulJXV8R7O/oy78C8rV6MJ0iNEjsmC/X3th4
         Pwh8h/RCJ/McdUu+znhhod8xrU8eEq9XtiPSP5/sG1hs55tecY+MRUInI8cvScAWa7X6
         36cICr9WyVU5MdZSZUPESkgaXEkwEQ4sxMMwcSRaEr0/mj5n2S1hBHtRG/Y8Va6V44sw
         j+JKLD0uy8bUaipzib/yJS1X8WSA2wF+2n2z6gv5p1sNAyCjb+QLYdDkUa2pp/3V95K1
         dk56xmlhGTjiUX6NNdHUljdGZ4WlVVDiJuMXiTjebrojod1y7dTtnLM/G0qBxTOxJ6v6
         PfNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198558; x=1796803358;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVA0rxhpPtuUTQpGbd3QA3kIWoxQ0WzFgCUHOqg75Yg=;
        b=fjdfPhNNB3GYZiFoeSRstCQ6K1KR0wMOloJzkEK9/4cNRn5IJl+biBsQ7nnh4JFmjL
         q6TmdJHhrVeRA3wmTkWSfgf+xO/T3ltrqJcwY1KEOQoiKE2UKG/+bADyXptQGuSfsuNy
         YmCvnzTOihOX/40bYUhFIL3j3wiGKur7Yf5iYgzUkI3imlfXJTjs9knQOeoHvl+bWV5m
         BzselMsqlDHbac3m6mYGsjl9dcq/+HSya1opfCgml3BEdYxLQfU585O0kmSpEaPRoxxC
         oERGkJo0jPXqS9pBtY3gEYZ1RdN8je5MsUm1/jBbbEnIA4eMH/Uo4JgJfFOB0ed2sAMx
         6LeA==
X-Forwarded-Encrypted: i=1; AL+hErHxqiiz8uQ8Gn/GvoclztBcMx9+rsg6+HVq5BuV9alqtdjlK0b6fLJFziNXzbE4f1ilkjBVr0LEI54=@lists.infradead.org
X-Gm-Message-State: APuU4Z9oMv3b3IanKFHw0IQqSzWueYGEx/WJ60nQwUk43i1AvFMj7rbJ
	gBftLaSeQ+MXVrGFE/JQDh75DWHqONp3bwFAs7CWEkYMCd5fa9j3Y1mJoJZ6hKvd9Zk=
X-Gm-Gg: AZFdTZezkQsoFsuy5dqcDMJbeGvC3HKrjrgaof120yrdnCQ3MvaS/OUcaf38Lx+gzEl
	Bb+wa5KGVvhy1yoWqHSoUe/62UWkeaHqwF7OEjCgYql/T8degI27KHxgU1nnmnVWY1kVsI6dyWY
	6GgouwkPknrgnRess2qGlG/j+DoZx47jfEN2voR7TzngmYq8EmP9JJzZiSdGRHKND7q4RSS0e8S
	cM/uvZ9FiDGIiznPP0HL7IE3482vAEt0WTg4mZo321WLq4L23f9s1VaBXzMuQfc5J0alG41Ap1r
	NPblS++aSuxTRZyAqAoVMC3d2jnRlqxlOFBbezblXMAjB40cekJZ4ZfdBvRED/5FOef0t9a0yT/
	bxPWyNI/iyyX9sQ9e94G7xCm3T9YN81uj1ekEiwDS3K1Biwtln4HIWs9gg5FTZ4e2Io8JyYkb2g
	g1rJiwzwwqIV7wCFnktK16xtByJNuHcg7v8mlKbf2yzmp0GzQ0BWNNc9wuk+nq0dpw17IBQsbb4
	e1wSlipnOCPtZnwuMrGzwy7iODVgNQIfMLmhD/YWaVyNj//2E8T+Pz9phmwAbaAZqbD1yDsGomO
	ATxZ75S6FUavmr0oZWSDl2pF9QzZdmvcuUXgrdHNThBh3xPzWqJIGRe1SckcRPfKK9iz5R0cynY
	LAR536MSIRflRyQY=
X-Received: by 2002:a05:6402:c521:20b0:6ba:a614:2fa6 with SMTP id 4fb4d7f45d1cf-6bb92479c87mr9209482a12.43.1796198557440;
        Wed, 02 Dec 2026 00:02:37 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm77981858f8f.31.2026.12.02.00.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:02:37 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org,
 Haris Iqbal <haris.iqbal@linux.dev>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Tristan Madani <tristan@talencesecurity.com>,
 syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
 Tristan Madani <tristmd@gmail.com>
Subject: Re: [PATCH 2/3] jffs2: clean up xattr refs in jffs2_del_ino_cache instead of
 BUG_ON
Date: Wed, 02 Dec 2026 09:02:35 +0100
Message-ID: <GgsQSotOTt670iDuv3uaEA@sigma-star.at>
In-Reply-To: <6fd8cc9d-57e7-46ee-ba38-df4e8e3132dd@linux.dev>
References: <20260501110246.50647-1-tristmd@gmail.com>
 <5hmscKuSR3ughce1aoesBg@sigma-star.at>
 <6fd8cc9d-57e7-46ee-ba38-df4e8e3132dd@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_000240_812740_21E492F9 
X-CRM114-Status: GOOD (  14.03  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTWl0dHdvY2gsIDIuIERlemVtYmVyIDIwMjYgMDI6MTggSGFyaXMgSXFiYWwgd3JvdGU6Cj4g
SSB3YXMgYWJsZSB0byByZXByb2R1Y2UgdGhlIGFib3ZlIEJVR19PTiBoaXQgZGVzY3JpYmVkLgo+
IAo+IE9uZSBhbHRlcm5hdGUgd2F5IHRvIHNvbHZlIGl0IHdvdWxkIGJlIHRvIG1vdmUgdGhlIGZy
ZWUgaW50byAKPiBqZmZzMl9kb19jbGVhcl9pbm9kZSgpLgo+IAo+IGRpZmYgLS1naXQgYS9mcy9q
ZmZzMi9yZWFkaW5vZGUuYyBiL2ZzL2pmZnMyL3JlYWRpbm9kZS5jCj4gaW5kZXggMWNhYWJmZjlk
YzkxLi45ZmY3ODBlNWY2NWYgMTAwNjQ0Cj4gLS0tIGEvZnMvamZmczIvcmVhZGlub2RlLmMKPiAr
KysgYi9mcy9qZmZzMi9yZWFkaW5vZGUuYwo+IEBAIC0xNDM5LDggKzE0MzksMTAgQEAgdm9pZCBq
ZmZzMl9kb19jbGVhcl9pbm9kZShzdHJ1Y3QgamZmczJfc2JfaW5mbyAKPiAqYywgc3RydWN0IGpm
ZnMyX2lub2RlX2luZm8gKmYpCj4gCj4gICAgICAgICAgaWYgKGYtPmlub2NhY2hlICYmIGYtPmlu
b2NhY2hlLT5zdGF0ZSAhPSBJTk9fU1RBVEVfQ0hFQ0tJTkcpIHsKPiAgICAgICAgICAgICAgICAg
IGpmZnMyX3NldF9pbm9jYWNoZV9zdGF0ZShjLCBmLT5pbm9jYWNoZSwgCj4gSU5PX1NUQVRFX0NI
RUNLRURBQlNFTlQpOwo+IC0gICAgICAgICAgICAgICBpZiAoZi0+aW5vY2FjaGUtPm5vZGVzID09
ICh2b2lkICopZi0+aW5vY2FjaGUpCj4gKyAgICAgICAgICAgICAgIGlmIChmLT5pbm9jYWNoZS0+
bm9kZXMgPT0gKHZvaWQgKilmLT5pbm9jYWNoZSkgewo+ICsgICAgICAgICAgICAgICAgICAgICAg
IGpmZnMyX3hhdHRyX2ZyZWVfaW5vZGUoYywgZi0+aW5vY2FjaGUpOwo+ICAgICAgICAgICAgICAg
ICAgICAgICAgICBqZmZzMl9kZWxfaW5vX2NhY2hlKGMsIGYtPmlub2NhY2hlKTsKPiArICAgICAg
ICAgICAgICAgfQoKVGhpcyBmaXhlcyB0aGUgYnVnIHdpdGggYSByZWd1bGFyIEpGRlMyLCBhIGNy
YWZ0ZWQgSkZGUzIgaW1hZ2UKY291bGQgc3RpbGwgaGl0IHRoZSBCVUdfT04oKS4KT24gdGhlIG90
aGVyIGhhbmQsIEkgdGhpbmsgaXQncyBva2F5IHRoYXQgYSBjcmFmdGVkIGltYWdlCmNhbiB0cmln
Z2VyIGEgQlVHX09OKCkuCgpUaGFua3MsCi8vcmljaGFyZAoKLS0gCuKAi+KAi+KAi+KAi+KAi3Np
Z21hIHN0YXIgZ21iaCB8IEVkdWFyZC1Cb2RlbS1HYXNzZSA2LCA2MDIwIElubnNicnVjaywgQVVU
IFVJRC9WQVQgTnI6CkFUVSA2Njk2NDExOCB8IEZOOiAzNzQyODd5CgoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vz
c2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1tdGQvCg==
