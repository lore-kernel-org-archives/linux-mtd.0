Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72A6606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRbwilLr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MgHX1OML
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=piIJZvAGmB2fBGgw/StykFWe3/kfOkAlCeGyrGxCX/c=; b=uRbwilLr95hhgprmeq8ztOzudf
	A9y2CndGM8iUXKCWmGrUXXKDW2cWt4Ala9AHwR8SM7vz9jvZ7iR41HHw8uyt4E74tFrMiAztDkYJn
	Qh6bLGNu2twTvUG4il8Kjsj2CdG/2NYMbvaWf0NhN6rnqXZlVOWBD2EryBWPTQZoEHEShCuzYgzBe
	aqa+Zqe4+rsR6SWUNMnjOjq2Zj5yol2GYY1XReFz7iiJShSF822DWaEk52UNKLtSpuQ1cTZQHSAEL
	BG7ld6OcevbzGRtyf1IbV7Svr9k91KbVMnGtpeLZNX+c3YfeyFnNv6ULM6CJ6PLKHwZ+rKbWry73x
	5iUuDZJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZanB-00000001WsF-2aan;
	Fri, 04 Dec 2026 21:26:09 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZan8-00000001Wrw-1bfZ
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:26:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 84EFD4E418A2;
	Fri,  4 Dec 2026 21:26:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E95F603C4;
	Fri,  4 Dec 2026 21:26:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A41E11EA18B6;
	Fri, 04 Dec 2026 22:25:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419559; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QvzODArhRel6Y6ZVEuxbrFzDuJORn9wv8HS1JsCo2bM=;
	b=MgHX1OML140k5bvzRk8b5yprs2mJwnAMzsZe3onW67fpPUlfdsMQN0lu7uxNmp2uPK6lkA
	Zypcd91f7FaPcniaDHC32BwzwnDQumSgnfqwYHptcByAIUam3SImZuNUyI/omMp4p2SL+7
	S8MQbR19HPnKJex/z6+e5VZgchRPE7Kh1NogBjb1atW29Hj1tIB3npfUL7Zqr/sbmHpjQ3
	rGPboMqNWp1f57ZJZvsc6q/NxcQ9lmcHpzFYVW+sMqMf8lVMgR2XtJlgB7gTk2U38zitKM
	RimMa7/SepIVlucwha7ad3nqHmdukhnN8V9lANmdqziUIRld2rz9RBdMwr3fEQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Arseniy Krasnov <AVKrasnov@sberdevices.ru>,  Kyle
 Roeschley <kyle.roeschley@ni.com>,  Boris Brezillon
 <bbrezillon@kernel.org>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
In-Reply-To: <20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com>
	(James Hilliard's message of "Thu, 26 Nov 2026 13:04:50 -0700")
References: <20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 22:25:55 +0100
Message-ID: <87fqwc68m4.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_132606_569512_226E4BC6 
X-CRM114-Status: UNSURE (   7.97  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAyNi8xMS8yMDI2IGF0IDEzOjA0OjUwIC0wNywgSmFtZXMgSGlsbGlhcmQgPGphbWVz
LmhpbGxpYXJkMUBnbWFpbC5jb20+IHdyb3RlOgoKPiBSb3V0ZSByYXcgTkFORCBPVFAgY2FsbGJh
Y2tzIHRocm91Z2ggY29yZSB3cmFwcGVycyB0aGF0IGhvbGQgdGhlIGNoaXAKPiBhbmQgY29udHJv
bGxlciBsb2NrcywgYW5kIHByb3RlY3QgbWFya2VyIHdyaXRlcyBwZXJmb3JtZWQgYnkgQkJUCj4g
ZmFpbHVyZSByZWNvdmVyeS4gQm90aCBwYXRocyBpc3N1ZSBOQU5EIGNvbW1hbmRzIG91dHNpZGUg
dGhlIG9yZGluYXJ5Cj4gTVREIHJlYWQvd3JpdGUgd3JhcHBlcnMsIHNvIHRoZXkgbmVlZCB0aGUg
c2FtZSBzZXJpYWxpemF0aW9uIGFuZAo+IHN1c3BlbmQgaGFuZGxpbmcgYXMgbm9ybWFsIG9wZXJh
dGlvbnMuCj4KPiBUaGUgZmlyc3QgcGF0Y2ggcmVnaXN0ZXJzIG1hbnVmYWN0dXJlciBPVFAgb3Bl
cmF0aW9ucyB3aXRoIHRoZSByYXcgTkFORAo+IGNvcmUsIHdoaWNoIGludm9rZXMgdGhlbSB1bmRl
ciB0aGUgbm9ybWFsIGxvY2tzLiBUaGUgc2Vjb25kIHVzZXMgdGhvc2UKPiBsb2NrcyBhcm91bmQg
QkJUIHJlY292ZXJ5IG1hcmtlciB3cml0ZXMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBKYW1lcyBIaWxs
aWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KClBhdGNoIG5vIGxvbmdlciBhcHBsaWVz
LCBwbGVhc2UgcmViYXNlIG9uIHRvcCBvZiBuYW5kL25leHQuCgpUaGFua3MsCk1pcXXDqGwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
