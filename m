Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F06606A339
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 09:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQ/bZlz+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9iwTci5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k4pTrGfEZHQ7AonyxnQSla+2doEB7LBzCj+To5MscL0=; b=sQ/bZlz+EGcMwENzXLEgB3RYHN
	+ySA0nFDrC06BpKhy6pCPK18Vri8xo3KfhlnxbaxxHv/Dx9Wr5VYbUDhaQjywvjOi0UQ3SGCHzTRN
	tlreUejjuR/c19Po+Kwh2PoMTTJEGKcpFJNjOejaslb8ZNcBMyhamQHc9CicTneKQFhlUm3mvwG0t
	Myln9CdhnGhSs6ENhecIt4lT7hdpyyhxPcdcC5uLFOe5O7/77BEepLsl1Xo3nlFo+2ug6PIgsXgZ5
	9IGakiKgxCXYmU/uGU2xK/LnvOb0cDVRAF4nCzDfmpLZp+bkHxhmJlgWL8Wdh1a+8IE50BGX2PHwN
	wDIyXoKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxTQ-00000003uBq-2nOk;
	Mon, 30 Nov 2026 09:15:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxTO-00000003uBa-3ZXV
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 09:14:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0555E60E01;
	Mon, 30 Nov 2026 09:14:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88BB1F00899;
	Mon, 30 Nov 2026 09:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030097;
	bh=VKL0j+oqoiNh3s20GFvmXaPopWFKc86K7XIqzGmRT6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9iwTci5DPmX0a/l9jPL9GtXDvDKYmGJL+Ydu5EZa8dqhXULrRRdT006MWUpgUtLh
	 WyB8kCdRKDqMxplD0icmwOUR9itEWkkACzXa6zHt4YTvBeANvI44Og3GFjLVKjpiJM
	 pFUbys79Km8yW/WApqwP6hwBtmf3gXbWas4ssOTWKi0UpJAx3YOWeoCwhQ51XNvnBx
	 B2q8gQkEOMOOzavZLr9xFm80TU1r09CZES/A/SipVgfWlVMVbVlL/lHInE++ljnc1j
	 UOxC1CSf7VXfoIJeugkXMxH0w7Mt/oRDyhv6JgLSn2U13SNj9ce1wFJZade4sXXUSL
	 rhZjfJaKsoxzw==
Message-ID: <sashiko-outbox-240765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/10] fuse: Add a public header for users outside of
 fs/fuse/
To: =?utf-8?b?UmljaGFyZCBXZWluYmVyZ2VyIChzaWdtYSBzdGFyIGdtYmgp?= <rw@kernel.org>, linux-mtd@lists.infradead.org
Cc: horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, upstream+linux@sigma-star.at, "Richard
 Weinberger" <richard@nod.at>
In-Reply-To: <20261130082634.2750846-3-rw@kernel.org>
References: <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-3-rw@kernel.org>
Date: Mon, 30 Nov 2026 09:14:56 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZnVzZTogcHVibGljIEZVU0Ug
dHJhbnNwb3J0IGhlYWRlciBwbGFjZWQgaW4gaW5jbHVkZS9uZXQvZnVzZS5oCi0tCgpjb21taXQg
MDQ5NDUxZDAyODJhMzcxN2FlYzUyYjZiNTc2NTBlNzVkYmE1YmU5MwpBdXRob3I6IFJpY2hhcmQg
V2VpbmJlcmdlciA8cmljaGFyZEBub2QuYXQ+CgpmdXNlOiBBZGQgYSBwdWJsaWMgaGVhZGVyIGZv
ciB1c2VycyBvdXRzaWRlIG9mIGZzL2Z1c2UvCgpUaGlzIGNvbW1pdCBpbnRyb2R1Y2VzIGluY2x1
ZGUvbmV0L2Z1c2UuaCB0byBleHBvc2UgdGhlIGNvcmUgRlVTRQp0cmFuc3BvcnQgc3RydWN0dXJl
cyBhbmQgaGVscGVycyB0byBkcml2ZXJzIG91dHNpZGUgb2YgZnMvZnVzZS8uCgo+IGRpZmYgLS1n
aXQgYS9NQUlOVEFJTkVSUyBiL01BSU5UQUlORVJTCj4gaW5kZXggNjhkNTczNmNhM2NjZC4uMGEy
Yzc5Njk1OTMxNSAxMDA2NDQKPiAtLS0gYS9NQUlOVEFJTkVSUwo+ICsrKyBiL01BSU5UQUlORVJT
Cj4gQEAgLTExMDU0LDYgKzExMDU0LDcgQEAgVzoJaHR0cHM6Ly9naXRodWIuY29tL2xpYmZ1c2Uv
Cj4gIFQ6CWdpdCBnaXQ6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQv
bXN6ZXJlZGkvZnVzZS5naXQKPiAgRjoJRG9jdW1lbnRhdGlvbi9maWxlc3lzdGVtcy9mdXNlLyoK
PiAgRjoJZnMvZnVzZS8KPiArRjoJaW5jbHVkZS9uZXQvZnVzZS5oCj4gIEY6CWluY2x1ZGUvdWFw
aS9saW51eC9mdXNlLmgKPiAgRjoJdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvZmlsZXN5c3RlbXMv
ZnVzZS8KPiAgClsgLi4uIF0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9uZXQvZnVzZS5oIGIvaW5j
bHVkZS9uZXQvZnVzZS5oCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAw
MDAwLi4yMDYxOTNmNDY1M2E3Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2luY2x1ZGUvbmV0L2Z1
c2UuaAo+IEBAIC0wLDAgKzEsODUgQEAKPiArLyogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQ
TC0yLjAgKi8KPiArLyoKPiArICogRlVTRSB0cmFuc3BvcnQgaW50ZXJmYWNlIGZvciB1c2VycyBv
dXRzaWRlIG9mIGZzL2Z1c2UvLgo+ICsgKgo+ICsgKiBUaGlzIGlzIHRoZSBiYXJlIG1pbmltdW0g
YSBkcml2ZXIgbmVlZHMgdG8gaW1wbGVtZW50IGEgZGV2aWNlIHdoaWNoIGlzCj4gKyAqIGJhY2tl
ZCBieSBhIHVzZXJzcGFjZSBzZXJ2ZXIuCj4gKyAqLwo+ICsKPiArI2lmbmRlZiBfTkVUX0ZVU0Vf
SAo+ICsjZGVmaW5lIF9ORVRfRlVTRV9ICgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgcHVi
bGljIEZVU0UgdHJhbnNwb3J0IGhlYWRlciBsaXZlIHVuZGVyIGluY2x1ZGUvbGludXgvIHJhdGhl
cgp0aGFuIGluY2x1ZGUvbmV0Lz8KCmluY2x1ZGUvbmV0LyBpcyByZXNlcnZlZCBmb3IgbmV0d29y
a2luZyBoZWFkZXJzIGFuZCBpcyBjb3ZlcmVkIGJ5IHRoZQpGOiBpbmNsdWRlL25ldC8gd2lsZGNh
cmQgZW50cnkgdW5kZXIgTkVUV09SS0lORyBbR0VORVJBTF0gaW4gTUFJTlRBSU5FUlMsCnNvIHBs
YWNpbmcgYSBGVVNFIGRldmljZS10cmFuc3BvcnQgaGVhZGVyIHRoZXJlIHJvdXRlcyBwYXRjaGVz
IHRvdWNoaW5nCmluY2x1ZGUvbmV0L2Z1c2UuaCB0byBuZXRkZXZAdmdlci5rZXJuZWwub3JnIGFu
ZCBuZXR3b3JraW5nIG1haW50YWluZXJzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTEzMDA4MjYzNC4yNzUwODQ2LTEtcndAa2Vy
bmVsLm9yZz9wYXJ0PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
