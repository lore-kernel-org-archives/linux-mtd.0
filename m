Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74D0606A689
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JJ84gMdS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vOMvI5T3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8M1YXUTqc3n1E2B7ypRuRJUWQZOIurgzsri1Ci+qd8E=; b=JJ84gMdSloeELeSTv++IQ2xGgL
	qYOx8oBCOWHRZ2DHaPQcdnP/UJUFlYnLex4TGrakI1uIlTpTzuHY/OPY6xTPKBFXeOvTPxCZP4qNq
	QHcJd5iZzHnwq1UjQ/AWSKE85Pk6UALMDeU272UX4RpNLz3kDHNMxZ8Zm3AYPQAiV4gCb1KCXY1lW
	/I0otTAYnT9PfikdEgC/wk4YJ1GfCQAOdtOgh4XGFSyaOdt0q76bN7HvMZG0IgemN1/54Vw/cpZ3g
	p+f0eVaAEniugCKal6cKjo3JjCU/VMyqWr9ruUMP35/LO2wupKo5HhaOHSHhIbOE3UnTv1CFsBSi5
	OsB+qVgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFL-0000000BesV-2fwm;
	Wed, 09 Dec 2026 10:50:03 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFI-0000000BeoK-41qa
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:50:02 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59200C08CA0;
	Wed,  9 Dec 2026 10:50:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48C8060439;
	Wed,  9 Dec 2026 10:49:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE0D911ED0A2B;
	Wed, 09 Dec 2026 11:49:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813398; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VIqrehXfKw7I04jqO76T6rbpPqpTtSjomk+jFR9bFo0=;
	b=vOMvI5T31Ci0LuotsTJ+gJFfLh1Zd5J9DsZLy7C2yERep0vh+u3DaVOPCVQqSeZpAwLUka
	khCCqi4QPvJdD+gvASiXMHTpeTddy//y3Wf8dnrdXU6XtEyJftC0zTfFO15JlkoLFc3mTg
	XMQPHry60F5r2+VZVxIz7vY8qOQKSwasdShw7YsF/L3QZz5Ce2/iH5GVW0J8JMSi/P9kjv
	XumrrCz0PvgllylQNzpO3JoGNnRh9v6p9QDXvEq4O521khCXZ56zRARq3fqhg/AkbY1/kO
	kOTdLElviJ4O/4kdRcPp7NFiiArNbFZ66nNkL4ki3VRPugkn36sRXsuzBZawiw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
Subject: Re: [PATCH v4 0/3] mtd: serialize dynamic partition registration
 with removal
Message-Id: <179681339671.2394714.1078721147539016329.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025001_146487_C1E72983 
X-CRM114-Status: GOOD (  10.80  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAwOCBEZWMgMjAyNiAyMTo0MDo1OCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gQSBCTEtQRyBwYXJ0aXRpb24gdXBkYXRlIHRoYXQgcnVucyB3aGlsZSB0aGUgZmxhc2ggZHJp
dmVyIGlzIGJlaW5nCj4gcmVtb3ZlZCBjYW4gbGVhdmUgYSBuZXcgcGFydGl0aW9uIHJlZ2lzdGVy
ZWQgYWZ0ZXIgdGhlIGRyaXZlciBmcmVlcyB0aGUKPiBtYXN0ZXIsIG9yIHJlbW92YWwgY2FuIGZy
ZWUgdGhlIHBhcnRpdGlvbiB3aGlsZSB0aGUgaW9jdGwgaXMgc3RpbGwKPiBhZGRpbmcgaXRzIHN5
c2ZzIGZpbGVzLiBQYXRjaCAxIGFjY2VwdHMgQkxLUEcgdXBkYXRlcyBvbmx5IGFmdGVyCj4gbXRk
X2RldmljZV9wYXJzZV9yZWdpc3RlcigpIGhhcyBzdWNjZWVkZWQgYW5kIHVudGlsCj4gbXRkX2Rl
dmljZV91bnJlZ2lzdGVyKCkgc3RhcnRzLiBJdCBkb2VzIG5vdCBkZXBlbmQgb24gdGhlIG90aGVy
IHR3bwo+IHBhdGNoZXMuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEK
ClsxLzNdIG10ZDogc2VyaWFsaXplIGR5bmFtaWMgcGFydGl0aW9uIHJlZ2lzdHJhdGlvbiB3aXRo
IHJlbW92YWwKICAgICAgY29tbWl0OiBjMmM4MWE0NTZkZTU0ZDhmM2JjZDBjYTljYTk1MWI0OGFj
YzhmMzc4ClsyLzNdIG10ZDogY29yZTogaW5pdGlhbGl6ZSBtYXN0ZXIgcGFydGl0aW9uIHN0YXRl
IGluIGEgaGVscGVyCiAgICAgIGNvbW1pdDogNzVhNDZhMjgwNzM2Mjc1MjhlZDNiYTQyNTFmNmFh
YjhmOGYwNzFiOApbMy8zXSBtdGQ6IHZpcnRfY29uY2F0OiBpbml0aWFsaXplIHRoZSBtYXN0ZXIg
c3RhdGUgb2YgdGhlIGNvbmNhdGVuYXRlZCBkZXZpY2UKICAgICAgY29tbWl0OiA5MjFhZTdiNzg0
ZWQzZmZjMjk2MGM2ZDg0YzZmMDZlODhmMDY4NzgwCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWls
YWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHBy
b3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApN
aXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
