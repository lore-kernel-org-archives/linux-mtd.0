Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2CE606A32C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lKXdvXpH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0uVb9O9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HMiYXNXdmK/4jdlmhkYgwTSLojMUzVynUTts9tYVXTE=; b=lKXdvXpHYWalu+42fvM4q2iexC
	5077JgUIMCdbHrihD6RCBH+hsQmFlAIAwvbUDvPqkrDR+gfsAtCbb0+rGS1NUTXR9rJcNdW7q9eb2
	E2kvZl+z241GYU7RwzV8NF/7NXLf5bn1x2kc8VWLDxuUL/nPI4cQn5AgsUzDEYWh6yhfL8ZLkfRFv
	0UqR9R8yYEZAd2vZE+EAKOeBBfVaYh08h0dLD7SRb89BL0paLtTFR1Z9VHtEiBGUwTfe6NDLowOwH
	FVY9XqHXJX598V/oONsO3zTYlP2fzifICAyI0216vnfMnd/JwYnRQVDFRWsL4NQ45gjqjY9WCRjpF
	eMTM9lbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzYG-00000004KZE-12Vj;
	Mon, 30 Nov 2026 11:28:08 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzYC-00000004KYs-1wvB
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:28:06 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so89297035e9.0
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 03:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796038082; x=1796642882; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
        b=G0uVb9O9pQdsSLlT4jxEAYUYPhObvkm4ZxY7+fsbzPbSaaooKpHtJDucbWagoRPi/m
         El00PpayeG0DjhXlrBEaCDkwRYGbbAZUaJD2thRE3chCO8Oi51/0zy4yhSFt2W5s822U
         FEvRmcyXfti/wDgrFypJQch4aGx71TSZBD0wZo67fzDQwZEVKhktWwO3/qQlATnHlKBE
         14ZYA8y84UyoYR54THFO8dijaICXhwg+BYTSk/prVZuI0+wSqBuK0mNmf10SMcmL74g6
         VD023UyYFEArwY3qiEPuOk+MwXETVZUdxLcNny1QPj7vTysnAgCFM1lasnO63uHr1Rsr
         TsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038082; x=1796642882;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
        b=bcT9SUmWM9phKrgpXHsZUz2s6ksCx2Jr4o/6xQKOrA0M2brLezteENkSUZyYV3l7BQ
         0VMqLURJ3Zml8Aiadq7AjK0QVMnELdeGZ+/trYNTkQOLMmpe5xUMcagZrMqV2fjsGrzM
         8rGUTQt/GpeffNodvBsGaravUCye+7XQZY1Cl05q6OXK6spWYGZBB0zdkbUlpuYOzebw
         W2ixwkUGMnyDHBWTbY9HtFRUQOrXquE9a1g44oWY8I6BObRTOt6PmWWtqWAS1VKkJGNv
         l01/WzkB/wPMTotSMA9R4Z9eAOUPDngwQXgxT0c0rGFINwZuOtrDrKplAXgDDJj3/1UZ
         m36w==
X-Gm-Message-State: APuU4Z9FdXWh3LX+wCUSEXWs2d8LGPLuqNq6tK9IeZxWV7NRsmsIpj2h
	mqqVGj+DW7JDOn+fx1FZoBnp9FhZ8u8OZr6yLYQCxIjS3b/YFjNWZszZiRs5tvrXiTU=
X-Gm-Gg: AZFdTZcRhmQ9VC2UocVQDHH7L2HMjVh21Bh9b8vL23dB6HWccJ1Fvzbs4PV5z88dc3s
	z/3WJDKj74aZDz8HPVoPdmdXo4oR5DtzYpcMhV7q0BzsfuXBfo1fecfNB7w9ELTE/fTDyx4Gt1k
	Rhz2iZHEFCR+uxrhXJBQFVQe+cFPv4z/fQKQJsDwPTPBE/PfVYElmOnk9+NeDJzcj1OjMB2mpFn
	uLqxAASaFaqkAtUpCEHKfqb2HLDWjlYYEflG8RF352vdiwQh84asd7CmeOm+BG3OBN2oCPiR3zd
	4wP6BAloFT+PTXbJIFppEOBkRsKpirXyh5FxIb7cpng/PlLDUU8eoZ60+pJt6We9DWnJ2Bod5al
	VFz4FbbaiAds+2fN4MVUWItRPaM/cUjltCi13GNoPI3ETecVTQE8hoylETO32WVycdXxJQF7ZQA
	PjlT8rBUVQzGYSrkB+sM+pTPfTFwx3jcMtXUpyRuSkWN7SJVEaz/TbU4qnXL+LPtcYAl916mwzf
	td4/RWLY53iEpxWdOXho33I1kII9RtH3ptG91rvBh9745CbcfQQfksLFHLYonxOU2WcFCZgzAQF
	c6FlEUN77/yX6C3efirgcSLeAS/IAFAdbTJOFd/7mLURrvu+wuG2mDtfNoefmEZ6UwD8Uw==
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr611673205e9.23.1796038081851;
        Mon, 30 Nov 2026 03:28:01 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm847699855e9.1.2026.11.30.03.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:28:01 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 upstream@sigma-star.at
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev,
 netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org,
 edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com,
 miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at,
 upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>,
 Amir Goldstein <amir73il@gmail.com>
Subject: Re: [PATCH 02/10] fuse: Add a public header for users outside of fs/fuse/
Date: Mon, 30 Nov 2026 12:28:00 +0100
Message-ID: <zbda5OkUTua-5INAeeT4dA@sigma-star.at>
In-Reply-To: <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
References: <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-3-rw@kernel.org>
 <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032804_995780_1E69C220 
X-CRM114-Status: GOOD (  11.39  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9udGFnLCAzMC4gTm92ZW1iZXIgMjAyNiAxMjowNSBBbWlyIEdvbGRzdGVpbiB3cm90ZToK
PiA+IEEgZHJpdmVyIHdoaWNoIGltcGxlbWVudHMgYSB1c2Vyc3BhY2UgYmFja2VkIGRldmljZSBv
biB0b3Agb2YgdGhlIEZVU0UKPiA+IHRyYW5zcG9ydCBkb2VzIG5vdCBoYXZlIHRvIGxpdmUgaW4g
ZnMvZnVzZS8uIFNvIGZhciBzdWNoIGEgZHJpdmVyIHdvdWxkCj4gPiBuZWVkIGZ1c2VfaS5oLCBh
bmQgd2l0aCBpdCBldmVyeSBpbnRlcm5hbCBkYXRhIHN0cnVjdHVyZSBvZiBGVVNFLgo+ID4KPiA+
IEFkZCA8bmV0L2Z1c2UuaD4gYW5kIG1vdmUgdGhlIGJhcmUgbWluaW11bSB0byBpdDogdGhlIHJl
cXVlc3QgYXJndW1lbnRzCj4gCj4gV2h5IG5ldC9mdXNlLmg/IFdoeSBub3QgbGludXgvZnVzZS5o
PyBvciBsaW51eC9mdXNlX3R5cGVzLmg/CgpJdCB3YXMgc3VnZ2VzdGVkIGJ5IE1pa2xvcyBzb21l
IHRpbWUgYWdvOgpodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvQ0FKZnBlZ3ZOMktkTWpfN1Qt
T0YxUEFzOHhaaVUzZjQyMzNBdmlnYVh3d1JBc2dRRWp3QG1haWwuZ21haWwuY29tLwoKSSBkb24n
dCBtaW5kIHVzaW5nIGEgZGlmZmVyZW50IHBhdGguCgpUaGFua3MsCi8vcmljaGFyZAoKLS0gCuKA
i+KAi+KAi+KAi+KAi3NpZ21hIHN0YXIgZ21iaCB8IEVkdWFyZC1Cb2RlbS1HYXNzZSA2LCA2MDIw
IElubnNicnVjaywgQVVUIFVJRC9WQVQgTnI6CkFUVSA2Njk2NDExOCB8IEZOOiAzNzQyODd5CgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
