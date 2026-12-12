Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235EF606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xsJVmMCx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwKAERnF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cXEUjlkvTRbR8z/o1ktMEMExIwJsuOoBM923TYroJmI=; b=xsJVmMCx2zkQfR6KWB0iuz0UJW
	nzBO7QVdqu8BWtuiP6AO952ysZ4XhqKDP5eSw86faZ8GY3VQOQafAdRDXSB2Wr9NkYWdFTzelR2Zc
	J+4L+3jygR+iqdwbwezU7FMtMGqmnfKwP970zfKkOlwGriH9C8GScwb4wh1XIHzbutFJBlli/8xQP
	CZAlTe53Ehk/TD1HwFKz8VGEh+o5fi7jF7crSduP74StS0lPXqT25ygw4/QW9GVhHbpDDf0SB0gXE
	j8842x0f71Et6dWuMbvHhShiEzBEAEpSJ9hQyE0UR09zFjEpAyf4yU97ivNAcWKy+GOyK8gtXNzC1
	hM7n3GqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGto-00000002bxE-3JuD;
	Sat, 12 Dec 2026 06:48:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGtn-00000002bx4-2cB2
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:48:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEC5560D7E;
	Sat, 12 Dec 2026 06:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4851F01562;
	Sat, 12 Dec 2026 06:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058082;
	bh=cRVvm764M5MWHLz4sIln18b5PTjnoHvxJQfv+GHB5EY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YwKAERnF93ZsIvm2OGhPkZDxXbDBth47LNBehJsJr41bGCJsEuhsc9MI+ugeLouuG
	 Emh0/dpgiFZjh0k+k1Q6ZXjzw3gw4XieRQ/ZVcuukc7BykJhmiU9wnCpqKJ+adUp1+
	 NOn7+APmpW9bqVU3GjsEBKFBXd2m33meKXr44jx1CQhnPGdmmjCiNbMGp2kCRPfxf0
	 Z4jHeYqSd6Y31i+z5K+f8p71dXuB2XV3dMUcFQEv9q1zFGKMdX82wVxg6X00bJwViN
	 XLy+Jx4h7Uks3J9MsPAg5yv9LuphlvRRRjhSQ6W4TJudBAquntJgZN3N2kA7leedu7
	 w7UnBYrdR9kZQ==
Message-ID: <sashiko-outbox-265137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] mtd: Finish removing the master if a partition
 was already absent
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "James Hilliard" <james.hilliard1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261212-mtd-callbacks-v1-2-66268d573fdc@gmail.com>
References: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
 <20261212-mtd-callbacks-v1-2-66268d573fdc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 06:48:01 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBtaXNzaW5nIEZpeGVz
IHRyYWlsZXIgZm9yIG10ZF9kZXZpY2VfdW5yZWdpc3RlcigpIGJ1ZyBmaXgKLS0KCmNvbW1pdCA5
OTc2OTNlY2E1MDYxMTUwZDgyYzExMjZhOGVlZDE4MGI1ZjUyNmNlCkF1dGhvcjogRmlsIER1bnNr
eSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+Cgo+IG10ZDogRmluaXNoIHJlbW92aW5nIHRoZSBt
YXN0ZXIgaWYgYSBwYXJ0aXRpb24gd2FzIGFscmVhZHkgYWJzZW50Cj4KPiBQYXJ0aXRpb24gcmVt
b3ZhbCB3YWxrcyB0aGUgd2hvbGUgbGlzdCBhbmQgcmVwb3J0cyAtRU5PREVWIGlmIGFuIGVudHJ5
Cj4gaXMgbWlzc2luZyBmcm9tIHRoZSBkZXZpY2UgdGFibGUuIFRoZSBtYXN0ZXIgbWF5IHN0aWxs
IGJlIHJlZ2lzdGVyZWQuCj4gRHJvcCBpdHMgcmVnaXN0cmF0aW9uIHJlZmVyZW5jZSBhcyB1c3Vh
bCBhbmQgcmV0YWluIHRoZSBwYXJ0aXRpb24gZXJyb3IKPiBmb3IgdGhlIGNhbGxlci4gUHJlc2Vy
dmUgdGhlIGV4aXN0aW5nIGVhcmx5IHJldHVybiBmb3Igb3RoZXIgZXJyb3JzLgo+Cj4gTGluazog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsL3Nhc2hpa28tb3V0Ym94LTI1ODU1NkBrZXJuZWwu
b3JnLwo+Cj4gU2lnbmVkLW9mZi1ieTogRmlsIER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5j
b20+CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBsb29rcyBsaWtlIGEgYnVnIGZpeCBmb3IgdGhlIGVh
cmx5IHJldHVybiBpbiBtdGRfZGV2aWNlX3VucmVnaXN0ZXIoKQp3aGVuIGRlbF9tdGRfcGFydGl0
aW9ucygpIHJldHVybnMgLUVOT0RFVi4gIFNob3VsZCB0aGlzIGluY2x1ZGU6CgogIEZpeGVzOiBm
NTY3MWFiM2Y2N2EgKCJtdGQ6IGludHJvZHVjZSBtdGRfZGV2aWNlXyh1bilyZWdpc3RlcigpIikK
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMTItbXRkLWNhbGxiYWNrcy12MS0wLTY2MjY4ZDU3M2ZkY0BnbWFpbC5jb20/cGFydD0y
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
