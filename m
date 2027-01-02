Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EEE606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 07:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qDV5xuk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RamtAHjW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kz7h7dOWroIb0aPUGwjo96pIIUY0ZAslEJoCUHqnDf8=; b=1qDV5xukdR1JanDM/SRw3HQYRe
	iMaf/5JgttUhnjybOw32e8ZNKfLh0bJdrEHiKn7gnPla5zOhZEuWbjLSNXU6+2SoSfucRdAhEuiLY
	5s/4EKBnblXry3ML0fwmkO9jh9xAq6UXvP1VvDDQtbqb55OCp6S5uMumb955ZlPsR1Y5zhzeHQUX/
	u9R9iKy097N2V5hCihCaJ6y3sXNedk0sOxt08SGzfjS1SHxlUW8of07a0ZYrHp18KoUbDX63aSt8x
	CGUjNmAvM86mHGNUN6IweCk8iwh6qMGuzYF6bGIUgPi1UxWD96VfDWFZhesug8ePJcKBB93wP9JH7
	B6/PHACA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtnq-00000002DyR-44Sg;
	Sat, 02 Jan 2027 07:45:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtnp-00000002DyK-0PqK
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 07:45:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15FB660CF9;
	Sat,  2 Jan 2027 07:45:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9651F000C4;
	Sat,  2 Jan 2027 07:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798875923;
	bh=TF/7CvmorsabfmNKttiZ7AX4iSPNgSLyZ7uPSj3wc1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RamtAHjWHfSSJVRbz0593+ygL/gq3TaeOLGf5ysQM2PVQu16V0G0IeH5+DjLbWYws
	 D6EFePU+8Teom6ixylshy+nYxXxWCzSddDGMG3lHKGOTKHzraXn5+kqCpTGIDzYGe5
	 BNlOFCHFtfJNfwQWqaMd4sOmvSYt5mLwZffI1X3klDDW0uX97qdVvFbseXa/5PM7ZW
	 ygKq3cArKYtJhDpS4mcJDvij+sTLcMfAmNCxqid3QBBkhPFo+A0vtgjZPWXqmYsc8C
	 1/BDiAJ7SX6N1p23KtMPRJ5h/RbdcDol3nhi9S5gMHRZwW+90aypyqv8YO+khbyWdi
	 SdcfhmCJSCehQ==
Message-ID: <sashiko-outbox-295250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jffs2: use per-call buffers in jffs2_compress()
To: "Junlin Li" <junlin_0118@163.com>, dwmw2@infradead.org, richard@nod.at
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20270102073658.3214610-1-junlin_0118@163.com>
References: <20270102073658.3214610-1-junlin_0118@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 07:45:21 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gamZmczI6IG9wZW4tY29kZWQg
R0ZQX05PRlMgaW4gamZmczJfY29tcHJlc3MoKSBpbnN0ZWFkIG9mCiAgbWVtYWxsb2Nfbm9mc19z
YXZlKCkKLS0KCmNvbW1pdCA1NzAwYTZkZWM3NThhZjFlOGM3OGZhMjYzNDI3NWNlNDkxOWUxZTZl
CkF1dGhvcjogSnVubGluIExpIDxqdW5saW5fMDExOEAxNjMuY29tPgoKamZmczI6IHVzZSBwZXIt
Y2FsbCBidWZmZXJzIGluIGpmZnMyX2NvbXByZXNzKCkKClRoaXMgY29tbWl0IHJlcGxhY2VzIHRo
ZSBzaGFyZWQgcGVyLWNvbXByZXNzb3Igb3V0cHV0IGJ1ZmZlcnMgaW4KamZmczJfY29tcHJlc3Mo
KSB3aXRoIHBlci1jYWxsIHdvcmtfYnVmIGFuZCBiZXN0X2J1ZiBhbGxvY2F0aW9ucyBmb3IKSkZG
UzJfQ09NUFJfTU9ERV9TSVpFIGFuZCBKRkZTMl9DT01QUl9NT0RFX0ZBVk9VUkxaTywgYW5kIHJl
bW92ZXMgdGhlCnVudXNlZCBjb21wcl9idWYgYW5kIGNvbXByX2J1Zl9zaXplIGZpZWxkcyBmcm9t
IHN0cnVjdCBqZmZzMl9jb21wcmVzc29yLgoKPiBkaWZmIC0tZ2l0IGEvZnMvamZmczIvY29tcHIu
YyBiL2ZzL2pmZnMyL2NvbXByLmMKPiBpbmRleCA3NjRmMTlkZWMzZjBmLi5iYWFjOGYzMThkN2Nh
IDEwMDY0NAo+IC0tLSBhL2ZzL2pmZnMyL2NvbXByLmMKPiArKysgYi9mcy9qZmZzMi9jb21wci5j
CgpbIC4uLiBdCgo+IEBAIC0xNzIsMzggKzE3MiwyNSBAQCB1aW50MTZfdCBqZmZzMl9jb21wcmVz
cyhzdHJ1Y3QgamZmczJfc2JfaW5mbyAqYywgc3RydWN0IGpmZnMyX2lub2RlX2luZm8gKmYsCj4g
IAljYXNlIEpGRlMyX0NPTVBSX01PREVfRkFWT1VSTFpPOgo+ICAJCW9yaWdfc2xlbiA9ICpkYXRh
bGVuOwo+ICAJCW9yaWdfZGxlbiA9ICpjZGF0YWxlbjsKPiArCQl3b3JrX2J1ZiA9IGttYWxsb2Mo
b3JpZ19zbGVuLCBHRlBfTk9GUyk7Cj4gKwkJYmVzdF9idWYgPSBrbWFsbG9jKG9yaWdfc2xlbiwg
R0ZQX05PRlMpOwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGVzZSBhbGxvY2F0aW9ucyB1c2Ug
c2NvcGVkIG1lbWFsbG9jX25vZnNfc2F2ZSgpIGFuZAptZW1hbGxvY19ub2ZzX3Jlc3RvcmUoKSB3
aXRoIEdGUF9LRVJORUwgaW5zdGVhZCBvZiBvcGVuLWNvZGluZyBHRlBfTk9GUz8KClNjb3BlZCBt
ZW1hbGxvY19ub2ZzX3NhdmUoKSBpcyBwcmVmZXJyZWQgb3ZlciBwYXNzaW5nIEdGUF9OT0ZTIGRp
cmVjdGx5LAphbmQgc2NvcGluZyBpdCBhcm91bmQgdGhlIGYtPnNlbS1oZWxkIHJlZ2lvbiBvciBq
ZmZzMl9jb21wcmVzcygpIHdvdWxkCmFsc28gY292ZXIgc2libGluZyBhbGxvY2F0aW9ucyBzdWNo
IGFzIGpmZnMyX3NlbGVjdGVkX2NvbXByZXNzKCkgcmF0aGVyCnRoYW4gb25seSB0aGVzZSB0d28g
a21hbGxvYygpIHNpdGVzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI3MDEwMjA3MzY1OC4zMjE0NjEwLTEtanVubGluXzAxMThAMTYz
LmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
