Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34B1606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 21:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlgaa0zs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTxPFhMQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YLIcFAF1TQQsd2l6S3ppdAKGdM1oaeT4PwGmGUZxmGA=; b=nlgaa0zsf0LzaRdT/p7Js5n6Zr
	zTcIENlqiyd88mN8sMElN1tQQX6z4dmbPmpeJGu3WDWo6Mb9inA+VP6mvswsDTw59g1yIpC/7tY/A
	VDMjB1Je/UdEtwA5XmCI119Bikw2eBRM752/W8SeiKGdBXb4UNv3Kf+bfPYrNPAsc0Pwb/S6YkTW5
	uhKWZ35ZyvPeDZb3Qfl+v7cQUkRJMzq1xj9nb0mWjnP3URwpNUNtAYycCxQD3cTSAzPzo2L8JAE+n
	5YJB0w5n7VPAjEawvDQyw6NUqtgd6kOymQRNKCbM0yt0tAB055039Hy7W2i2jc0J15MnBG/WnVpd8
	9XEEpI1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblMs-0000000Ge3j-2zpY;
	Thu, 10 Dec 2026 21:07:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblMr-0000000Ge3N-1YGn
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 21:07:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC3BF60E10
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 21:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940751F00A06
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 21:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936875;
	bh=Sa6EGDxuCm1lepeaD4niM4P4JlUwp52iZUxohc26AWw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iTxPFhMQ3/qVpb4D6pmlRzpUzz88m+FlriJATM8TJ9sM0IT2Q/Do19FdCo3u78Ps3
	 EASjS7wGUMIYwo6IJJlwhfhkG0RW/K0yahwdxv6zoT32ankCOVHWN9UKwUSBClmleI
	 ebMJbDQGgHgjecbjdFSTRa+FO0Q5FlZ1HkcwEgki8sBot8xl8zop392idRbTUePYjg
	 LvfAczcNGBfYgUKgSCNOP9D/EmswNcObItTFt3Ij8kFdjkeLtgGJcULWGCK8jAi3Ky
	 wGgxnLkotpGPW6/GA4rQUwnxyE57mUdwe/p+/JLU+lACcLi29CgnAOX7EmegEEzvNt
	 sFIPK7X7F67Rw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso104755e87.3
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 13:07:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEi9abu7mbPo6XQXPluYSEVckmmSgn/N4WJ5qMttpYZIkSFAIv9FmTJzO0nRSRFeOzXMM4fG8X5Ja0=@lists.infradead.org
X-Gm-Message-State: AB4q+uEeXHRaUaSiZ9KHe8IAAhrXVlVjxZedT3Tu1ExJ2dLgjOBoxbGB
	U2sdR1uQJzr4mYsxLJ6hk1etdoGZQTsoW2bPa9abdhRMeou+swHHt1pZdxHkfZkG6JDKdo1Shay
	iJgvKqG3axBUm9cca3GJFHTKGn5G8X5o=
X-Received: by 2002:a05:6512:3da5:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c505535db5mr106382e87.54.1796936874413; Thu, 10 Dec 2026
 13:07:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
In-Reply-To: <20261207223305818OU11h_NnBuRSj4B99kmkh@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:07:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLmgrBXUgoHrc2XHd=YF=tWFV+Y-rVfY6AW74mLecbbgqA@mail.gmail.com>
X-Gm-Features: Aa3M54roYtal1yBClUpuIH3iB98PDamRnUJVO4WuhSVfgy0UEZmjDoKbafaVvE4
Message-ID: <CAD++jLmgrBXUgoHrc2XHd=YF=tWFV+Y-rVfY6AW74mLecbbgqA@mail.gmail.com>
Subject: Re: [PATCH 3/4] mtd: afs: don't count hidden SIB entries as partitions
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgNywgMjAyNiBhdCAzOjMz4oCvUE0gPHNoYW8ubWluZ3lpbkB6dGUuY29tLmNu
PiB3cm90ZToKCj4gRnJvbTogU2hhbyBNaW5neWluIDxzaGFvLm1pbmd5aW5AenRlLmNvbS5jbj4K
Pgo+IGFmc19wYXJzZV92MV9wYXJ0aXRpb24oKSByZXR1cm5zIDAgd2l0aG91dCBmaWxsaW5nIHRo
ZSBwYXJ0aXRpb24gZm9yCj4gZm9vdGVycyBpdCBoaWRlcyBvbiBwdXJwb3NlOiB0aGUgU3lzdGVt
IEluZm9ybWF0aW9uIEJsb2NrICh0eXBlIDIpIGFuZAo+IGltYWdlcyB3aG9zZSBpbmZvcm1hdGlv
biBibG9jayBvciBkYXRhIHBvaW50ZXIgbGllcyBvdXRzaWRlIHRoZSBlcmFzZQo+IGJsb2NrLiAg
VGhlIGNhbGxlciBzdGlsbCBhZHZhbmNlcyB0aGUgcGFydGl0aW9uIGluZGV4IGZvciBldmVyeSBi
bG9jawo+IHRoYXQgY2FycmllcyBhIHYxIGZvb3Rlciwgc28gc3VjaCBhbiBlbnRyeSBzdGF5cyBp
biB0aGUgcmV0dXJuZWQgYXJyYXkKPiB3aXRoIGEgTlVMTCBuYW1lLgo+Cj4gYWxsb2NhdGVfcGFy
dGl0aW9uKCkgdGhlbiBjYWxscyBrc3RyZHVwKCkgd2l0aCB0aGF0IE5VTEwgbmFtZSwgZ2V0cyBO
VUxMCj4gYmFjayBhbmQgYWJvcnRzIHRoZSB3aG9sZSByZWdpc3RyYXRpb24gd2l0aCAtRU5PTUVN
LCBsZWF2aW5nIHRoZSBkZXZpY2UKPiB3aXRob3V0IGFueSBwYXJ0aXRpb24uICBPbmx5IGFkdmFu
Y2UgdGhlIGluZGV4IHdoZW4gdGhlIHBhcnNlciBmaWxsZWQgaW4KPiBhIG5hbWUsIGFuZCBoYW5k
bGUgYSB2MiBpbWFnZSB3aXRob3V0IHJlZ2lvbnMgdGhlIHNhbWUgd2F5Lgo+Cj4gRml4ZXM6IGZm
ODI3YjRlOGQzNiAoIm10ZDogYWZzOiBmYWN0b3IgZm9vdGVyIHBhcnNpbmcgaW50byB0aGUgdjEg
cGFydCBwYXJzaW5nIikKPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25lZC1vZmYt
Ynk6IFNoYW8gTWluZ3lpbiA8c2hhby5taW5neWluQHp0ZS5jb20uY24+CgpPb29wcyBteSBmYXVs
dC4KUmV2aWV3ZWQtYnk6IExpbnVzIFdhbGxlaWogPGxpbnVzd0BrZXJuZWwub3JnPgoKWW91cnMs
CkxpbnVzIFdhbGxlaWoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
