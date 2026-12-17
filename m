Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92738606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 08:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IwO/zxCJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wDKbJxzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=llBq2eEd5spTdyVmSOLR1lG7e2ai/m0Fdy54A/EDCOQ=; b=IwO/zxCJepxRKi61KrZ81BUI9V
	S+HIzE61T9gExQYBYdmdT5xLP91sNb0k1sj1yB6c4ykel1likTLvuPQz8s3D9Hzoj+ySSq+D2qI66
	VFr1CeJTnW2mWMdn6vYtvhsKswd1NJFcktbHVcJ1vfga8lhOlxC8KisCS7bemJzFG6uObdubZYHaL
	3TfaAzPlOvK3fdzYXy1NUj4vNIWlYOt1V8HcM69kQGHPTGUV2nAuPi2XgjGGJJPZmclD4yJ1eDl3y
	S80YUEhDdRrva0kqZ3/31kxiBLMaVrtXDbGO6SjVEasslq6eiI0LrkQqXzbhTNu6RDL40DOCuYwUU
	zVxc+e8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6uF-0000000G4E4-2zsy;
	Thu, 17 Dec 2026 08:32:07 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6uD-0000000G4DY-07qA
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 08:32:06 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 38F441A1AF4;
	Thu, 17 Dec 2026 08:32:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C40B604ED;
	Thu, 17 Dec 2026 08:32:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 29CA6103C1F81;
	Thu, 17 Dec 2026 09:31:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797496321; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dJ06uqUiB8TnE39e9D7gaue7eUiHvoTfYC5O8xkbVjI=;
	b=wDKbJxzsIKYgmh8ZYZnD+I59vi12L969NOnJg98jOLsrvwF85RZnHcMHZTWVi3jawVlPz3
	GYYwG46H5FxcTtFIkH9UtdI+QPIaIjcsSGi+ueMFQDSLwqBdC8TcboArJRqFgRfj090SEU
	IB0r4RbGs8hkJVWLrFOk+p+9T9VOrV4/AVv4vl0FMIzOc9lagSIdVMfwxo1MEsaGkzjCz9
	gvkPKZUc/LPYOblbCctqhhpEtmkrct+Gi02gmM9Lgvl1vJ+oKjpiAQG1hwJWr6Xm6ptFko
	SCPigtA2F+Tug1fyyMqcoIy1DDBOs+epteyfrvQD2OyugV8ZzsNEpxQFGs3BIA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 0/3] dmaengine: Add support for immediate commands
In-Reply-To: <1fbb0a30-58a6-4124-8e8f-841fa747b487@mainlining.org> (Nickolay
	Goppen's message of "Thu, 17 Dec 2026 10:47:21 +0300")
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
	<871p7hb9ss.fsf@bootlin.com>
	<1fbb0a30-58a6-4124-8e8f-841fa747b487@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 09:31:56 +0100
Message-ID: <875wws71fn.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_003205_207203_224B4E21 
X-CRM114-Status: UNSURE (   9.83  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTcvMTIvMjAyNiBhdCAxMDo0NzoyMSArMDMsIE5pY2tvbGF5IEdvcHBlbiA8c2V0b3RhdUBt
YWlubGluaW5nLm9yZz4gd3JvdGU6Cgo+IDE2LjEyLjIwMjYgMTc6MDUsIE1pcXVlbCBSYXluYWwg
0L/QuNGI0LXRgjoKPj4gSGksCj4+Cj4+IE9uIDExLzEyLzIwMjYgYXQgMDA6MTM6MDUgKzAzLCBO
aWNrb2xheSBHb3BwZW4gPHNldG90YXVAbWFpbmxpbmluZy5vcmc+IHdyb3RlOgo+Pgo+Pj4gVGhl
IElQQSB2Mi54IGJsb2NrLCBmb3VuZCBvbiBzb21lIG9sZGVyIFF1YWxjb21tIFNvQ3MsIHVzZXMg
QkFNIERNQSB0bwo+Pj4gc2VuZCBhbmQgcmVjZWl2ZSBwYWNrZXRzIGZyb20gdGhlIEFQLiBJdCBh
bHNvIHVzZXMgQkFNIHRvIHJlY2VpdmUKPj4+IGNvbW1hbmRzIGZyb20gdGhlIEFQIChhbmQgcG9z
c2libHkgdGhlIG1vZGVtKS4gVGhlc2UgY29tbWFuZHMgYXJlCj4+PiBlbmNvZGVkIGFzICJJbW1l
ZGlhdGUgQ29tbWFuZHMiLgo+PiBIb3cgc2hvdWxkIHRoZXNlIHBhdGNoZXMgYmUgYXBwbGllZD8g
Q2FuIEkgdGFrZSB0aGUgbXRkIHBhdGNoIGFsb25lIG9yCj4+IHdpbGwgaXQgYnJlYWs/IElmIEkg
Y2Fubm90LCBob3BlZnVsbHkgdGhlIGZpcnN0IGRtYSBwYXRjaCBjYW4gYmUgYXBwbGllZAo+PiB0
aGlzIGN5Y2xlLCBvdGhlcndpc2UgSSdsbCBuZWVkIGFuIGltbXV0YWJsZSB0YWcuCj4gWW91IGNh
biBhcHBseSB0aGUgZmlyc3QgcGF0Y2ggYW5kIHRoZSBtdGQgcGF0Y2gKCkZpcnN0IHBhdGNoIGlz
IGZvciBkbWFlbmdpbmUsIEkgY2Fubm90IGFwcGx5IGl0IHdpdGhvdXQgYW4gZXhwbGljaXQgQWNr
CmZyb20gVmlub2Qvd2hvZXZlciBlbHNlIG1pZ2h0IGJlIGluIGNoYXJnZSBvZiB0aGF0IHBhcnQu
CgpNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
