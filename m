Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26C4606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XrxRwpOu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NmsLTpy9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KYVybB6Hf2D1fMpUzVLCL/jeDhuDuaXcJPV3xakKawE=; b=XrxRwpOuQpcrLi9YtgQ+QGif/N
	7/DtMS0Lg1lR5HABxuoBFjClz4TCvyf9Pi/xYD6YZUkU0jzMos5Ytu2vR4Ao7b8pS/cPSVUwR36TS
	V7o7Hwu7B9Yz+PpA1uNFe7JGksib5LUsp+3nk26H3pE3qVQ7wGrnCryNVo/U/FSf2hSTCTxbHE7oq
	wtnxImpzz7M9f0UuTZRFwr3yPo5b8DSlVQPEMofKBR6TaaNVxp1PAMM2fUaQ4KdwoZf91QUlTaA9+
	WlVsL2zAhubjqcJOQC/5mBvllPRujWgK6rohIssM9VYX9WdKdsNhq7+bstD/JC+Y+MbB/x5dPUym1
	zRfrWiTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFNo-0000000BiSE-3TFj;
	Wed, 09 Dec 2026 10:58:48 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFNE-0000000BiPt-1ex6
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:58:39 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A40364E41929;
	Wed,  9 Dec 2026 10:58:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7965E601DE;
	Wed,  9 Dec 2026 10:58:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 00EFA11ED0A63;
	Wed, 09 Dec 2026 11:58:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813889; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nc62NNip44ZULHrwp+/8Fgn+azQkC7EUwsHffCmVM9E=;
	b=NmsLTpy9tQY9z8pQ2MP5XyrpwRhpQA2DVmgLuFGpAz0xLs6MB53zrGU3Daz33g6Ywsw2Vm
	OE9S3Q4Ich87dikQLb+rvlrveM4o3Xhq/Mz8oFdWJn8plOQtLQO5J4+FdvWMtpycJp3Bny
	R/0048vu6RR4dOvuEjdr4Au9/C/KdW6jhMXQkCwuZYsKj03hI9wPMtmShNCT5QRzlH7Jsr
	76Psmb+2G57/dIfV+YkYEQxYbQ1J0E/5p2i2JRsTBRb4235xzHF4ydmuuUZUb37gL9TlmJ
	R7EbKSa9w6eif1SOaaeJ3x8RZxZVo7zhpqbQnJDbv3SEC8tqx2HeqeyCDCkLWw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH v2] mtd: mtdpart: use parent_size consistently in the
 bounds check
In-Reply-To: <20261204154447.49925-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Fri, 4 Dec 2026 23:44:47 +0800")
References: <20261204154447.49925-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 11:58:05 +0100
Message-ID: <87zeue3ema.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025812_599535_72EA0A59 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDQvMTIvMjAyNiBhdCAyMzo0NDo0NyArMDgsIEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Bl
bmcuY29tPiB3cm90ZToKCj4gYWxsb2NhdGVfcGFydGl0aW9uKCkgdmFsaWRhdGVzIGEgcGFydGl0
aW9uIGFnYWluc3QgcGFyZW50LT5zaXplLCBidXQKPiB0aGUgc3Vycm91bmRpbmcgY2hlY2tzIGFu
ZCB0aGUgdHJ1bmNhdGlvbiBpdHNlbGYgd29yayBvbiBwYXJlbnRfc2l6ZQo+IHNpbmNlIGNvbW1p
dCA5ZTMzMDdhMTY5NTM6IHdpdGggU0xDIGVtdWxhdGlvbiwgYWRkX210ZF9kZXZpY2UoKQo+IHNo
cmlua3MgbXRkLT5zaXplIHdoaWxlIHBhcnQuc2l6ZSBrZWVwcyB0aGUgb3JpZ2luYWwgdmFsdWUu
ICBUaGlzCj4gbGVmdG92ZXIgY29uZGl0aW9uIG1peGVzIHRoZSB0d28gc2l6ZSBkb21haW5zLCBj
YW4gZmlyZSBmb3IgYQo+IHN1Yi1wYXJ0aXRpb24gdGhhdCBmaXRzLCBhbmQgaXRzIHU2NCBhZGRp
dGlvbiBjYW4gb3ZlcmZsb3cuCj4KPiBDb21wYXJlIHRoZSBzaXplIGFnYWluc3QgcGFyZW50X3Np
emUgLSBjaGlsZC0+cGFydC5vZmZzZXQgaW5zdGVhZCwKPiB3aGljaCB0aGUgcHJlY2VkaW5nIG9m
ZnNldCBjaGVjayBndWFyYW50ZWVzIG5vdCB0byB1bmRlcmZsb3cuICBUaGUKPiBwcmFjdGljYWwg
aW1wYWN0IGlzIGxpbWl0ZWQ7IHRoaXMgaXMgbWFpbmx5IGEgc21hbGwgZml4IHRvIGtlZXAgdGhl
Cj4gYm91bmRhcnkgaGFuZGxpbmcgY29uc2lzdGVudC4KPgo+IExpbms6IGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL2xpbnV4LW10ZC8yMDI2MTIwMzA4MDU0Ny4xNTYxOS0xLWZhbmd4eUB4aWFvcGVu
Zy5jb20vCj4gRml4ZXM6IDllMzMwN2ExNjk1MyAoIm10ZDogQWRkIHN1cHBvcnQgZm9yIGVtdWxh
dGVkIFNMQyBtb2RlIG9uIE1MQyBOQU5EcyIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcK
PiBTaWduZWQtb2ZmLWJ5OiBGYW5nIFhpZXlhbiA8ZmFuZ3h5QHhpYW9wZW5nLmNvbT4KPiAtLS0K
Pgo+IEJhc2U6IHY3LjQtcmM1IChmZTZmZjhkNWQ2NzUpOyB0aGUgY29uZGl0aW9uIGlzIHVuY2hh
bmdlZCBzaW5jZQo+IDllMzMwN2ExNjk1My4KClBsZWFzZSByZWJhc2Ugb24gbXRkL25leHQsIGl0
IGRvZXMgbm90IGFwcGx5LgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFp
bGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtbXRkLwo=
