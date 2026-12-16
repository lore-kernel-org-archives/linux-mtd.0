Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF169606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 11:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ekz8oMLn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DjXAmuHj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LJDTRHjWN3vZhdkka343Pwr5nRigxzM3MApag1DhMqk=; b=ekz8oMLnnlkSW0NazKlSPFyfnt
	2dWgQESKhSAawPDuUnM9fSaCb4m9pC565JVkjT8WdHHmEkoeA9gqGsfZI+b7nmOl9w6DtubUYX2xE
	ZzKK3NahXQR1sloaugUkgBAWShJDQ7fb7b8GJWS3xDatFjtRqn0EOLZ68PlfDkg1a2KErPLBkt3I3
	1GcAd0Vg6J8w/f8puVFphDxyHVYP9tT7tK4y2eZ7xs1e3MNNDdmkWc5D+FTIsqwsivWeXPx3mJtWD
	6SOm/gLxGYXCCx02ulTqlfSWxiDNpCmCCz7GcLsIbm9OmEt/VgmYu5RJG3ZTU0JLTz6llBDy8y1zq
	RuxZgSow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn22-0000000DXvX-2UPR;
	Wed, 16 Dec 2026 11:18:50 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn1z-0000000DXuh-3Chr
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 11:18:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2CF661A1ADD;
	Wed, 16 Dec 2026 11:18:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E481160887;
	Wed, 16 Dec 2026 11:18:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD6DE103C1F17;
	Wed, 16 Dec 2026 12:18:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797419925; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kt07xEy0AdqgfxcuI6c4pMKYzHvej9Cw967mp8fdHKs=;
	b=DjXAmuHj+8zKa2YLUESGxCYlVVaBT0GU3s8oSrYObBrm6o2GBpCd1yzT5aAOS7NRPlmWGj
	xr5Fxu5D9zICB9LgbVU6dTZgDjcy7HA1xDbo66WuyVQvdbsLUQkBtmFOyHEZCp1mfTsLXc
	fRwa8+U3WucY6WL4ueWpnNpHBc3n/tR/gWGoJ186trtdE5zlexiQtySorvKOQBTFy/m8F6
	B0fklo/NVjxf/4FSmYBHO7B01VsqO/uO4d8H17Drs0KDLxZDVjCqtgjh0xFT7p+6t/Vr2k
	7eJMWecwPK3XT5lBiNzOgnEyjwfUYZF1v4Ka5MQ5m58iWpJ3kKUsDDseMWXLeA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  filipp.dunsky@gmail.com,  James Hilliard
 <james.hilliard1@gmail.com>,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH RFC 0/2] mtd: Keep the owner pinned during device
 callbacks and review unregister
In-Reply-To: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com> (Fil Dunsky
	via's message of "Sat, 12 Dec 2026 09:30:03 +0300")
References: <20261212-mtd-callbacks-v1-0-66268d573fdc@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 12:18:43 +0100
Message-ID: <87sdzxcw30.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031847_941255_95141478 
X-CRM114-Status: UNSURE (   5.07  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAxMi8xMi8yMDI2IGF0IDA5OjMwOjAzICswMywgRmlsIER1bnNreSB2aWEgQjQgUmVs
YXkgPGRldm51bGwrZmlsaXBwLmR1bnNreS5nbWFpbC5jb21Aa2VybmVsLm9yZz4gd3JvdGU6Cgo+
IFRoaXMgUkZDIGdyZXcgb3V0IG9mIHRoZSBDUzc1NDIgTkFORCByZXZpZXcgWzFdIGFuZCB0aGUg
ZGlzY3Vzc2lvbgo+IGFib3V0IHJldGFpbmluZyBhbiBNVEQgb2JqZWN0IGFjcm9zcyB1bmJpbmQg
WzJdLiBUaGUgY29udHJvbGxlciBoYXMKPiBtYW5hZ2VkIGhhcmR3YXJlIHJlc291cmNlcy4gQW4g
b3BlbiBwYXJ0aXRpb24gY2FuIGtlZXAgYSBzZXBhcmF0ZQo+IHJlZmVyZW5jZSB0byB0aGUgY2hp
cCBzdGF0ZSB1bnRpbCB0aGUgbGFzdCBjbG9zZS4KClBsZWFzZSByZXNlbmQgd2l0aCB0aGUgZml4
ZXMgdGFnIGFuZCB3aXRob3V0IHRoZSByZmMgcHJlZml4LgoKVGhhbmtzLApNaXF1w6hsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgg
TVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
