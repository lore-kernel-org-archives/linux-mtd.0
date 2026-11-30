Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864DC606A320
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z75MFtpp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfX1OrOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vsaw3JUgqedC0vK5klzFvh4XE8TAWH69X2ptVPCKmPY=; b=Z75MFtpp+5kuIPa5Z90zr2XzTC
	rrLdGQyvdEhTmzHUqX4H/cAYJ6Jz6GAp8eVWguRTcxQbI/lh+2zte5k5v2m9v5JZ3Vc3i1oiLJ9Qr
	ifxzYDcut1ivYX6ZgGbrmr7oDEKQwpkDV1MqalWLnc7Wg+WTHcU4iF1TCwjtqxkRpMN0LAa76C3t+
	Aoa8O4LsOwvTlgrIegCt3l0lswc7WBplHxrV/W6RTjh4HLeMmp3CIO5n7pNrlAAOxM2WwtnMiRVrp
	AdlaWol8YCNBL/vLvu6CnQHxXvx0b77KCgo45ay5EG6S/CqeMusajK6E1GL06PQbbqylC5vyf4S87
	ALnx92vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzCp-00000004Ggd-3Pkw;
	Mon, 30 Nov 2026 11:05:59 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzCn-00000004Gg9-2UBS
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:05:58 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so10862029a12.0
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 03:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036755; cv=none;
        d=google.com; s=arc-20260327;
        b=A7zgDR7hY9v6803f6RhibErJcPEJJGN43ftcIvOuXoVNRgape1pOk4B89BBzY/z2m5
         KCB83GaXEQpEVgBPgE0irN2L3VXVwuTJdW5pb8NXOBCUDShT0aY4Ji7g8xGtx+rfS8RE
         IUhViZRD4Zc9VFK694ftgAftoLMd5uNy619V56zRkRIcCCQoVPpN6RT8L1Qet6x2fXTx
         zf5D1BUxQrglPVMRWxI/YlhvMtLAbGoNwfwe6wLqoLkGU7sIndlYrTG+voQoTGrUtnf8
         MXC+2lXM0AhvRsaH84GxeNwgOIohInPgxw2XGIgoTnwtk9q292+E+CBHv/hjD1DE86Jr
         if/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        fh=cd9QR6M7yYiIB8/P3Heeq9yaRFO+B5EwOxMQ9hbz678=;
        b=Hi71FPtVA2MDVXqSEJ2L91IH9wpsEBiQkW4n7bWiKs6KCsASpsNLi2Ff1/pQusAR2N
         BGYv3ZgDOUihjfgxo9Gd3Dux4aQ/76lgWEPNpe8NCavNj8aWB5wpQNX6mfFm4uJeIHHi
         jA4aHigMNDmzJeeXG8cWHt+Oc0+084kQn6xQa9LO62MfIz3kUTuQ9NXqzea/99KcFeq8
         Os50IqLTpSuCj3qBkZrn1dEQRqhqDomJ7i10Hmby5O+Ix6E7POOSMSw+tiTbFfp/5ZS4
         cN7oTPE3HyBmyV9HcKkMsBW3CbZhlA0mGJRR/L0rk57zx+t4qh/sfefS1tscsbJUKo+U
         w+2g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036755; x=1796641555; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        b=DfX1OrOMyhfK0vSNZJs5tNNptq3/pg5Y8WBticI1T7ibeTQ+I/N8IVi9c4jDTKDfAE
         AL4gFgJ+Z9sSN/S5SMt5+4YV4VtCakV+tlmBCOf+iLplGbhKaD2GUhvx/jSu18ocwB/N
         ecqLhZoaBTj6sr5hCKoi1jASTeF1xUu8yyWbiH8RaW+XDY4E2YWsBqaJFqddM0SJ3Gzl
         9quwUw+9MHvRseeaSWGuG3Mc9/222eUassOFFbkbfbM3OY/SC+BzrQh4aS6c1BGBTgnA
         kkjnRrRUK0KZX9TqvdhUsEYbpQs63CGLjF5OgdL1QAp1Rqy+K7WhM+9RsjWLQQz8C30M
         Z0Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036755; x=1796641555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        b=F9Rb080sq+Lo+MjD7UZ6sMK5rQJ5oMbDWrrjCAIfkFkXwFnFGGJA4aEjx94VVHtQzH
         m2NfvxKy4bCYjWFqMPQhUDnjslp1VS4qnMeWonxZ7kBPTkPwImkPB0urrwNbm+McTmcU
         uL5CpQTgrAIMk2ZE4ELyEqnVo4HlGAYqJSInkENvbin+b4HCJ1lsn9Tj1ESLXIoePE23
         2YAkmGKbZ0aNxnz6WKle0zLzvMTuUPdkMnVpMMCDMsAAgUXBdnilaj27atX6LFHWgNyn
         fiCaajtl8wJfmdgZdOQ4OPag2/zDC2FZtEg6nUarwY4K3FQBDDv4ajT3SFQDBkoJBPw+
         UlFg==
X-Gm-Message-State: APuU4Z9ZZCqiVIPnSSUlIkRpZ4D5y8QnYkiqalAwC1HCwd2vKzepXOrB
	2IoEcJhAO5PZE2BWcvty9vEDjW9r3P4P1AoZyyvJbMdED0dSekqvhwQtGq0jMii25jAahv0Ytkr
	lg1aBrbtcNnnO25Y/jPmXCZhvDi0t91I=
X-Gm-Gg: AZFdTZeCjhUjks5mWBr+XRf4LfKA7MmVzxCHNHr1mVFIAfwytlK4TAesEZRB8hPr6wX
	/X+GYepKHoLz1URTbbuKOLNWnUWY9SKJaIMT2LLA62cQFg1O8C5DIA28YC6K9N99KyCYzpS3Czd
	b4peRcTtTBhRsqTuF6Q6SEik3GfoZFRkefmXXzdpvdol4XVIQJtOdkHTviPP0+1vTEVKibQ9YGJ
	2ir2boAWnpjMIJuihldp8alrf/zTJJcV87iEcrq5OMUuv/GXBl943GarGPOC1bMkIwmS7rdRPgz
	/TdTkga63QIPpwlCLTJqmgrkmUiqfPXMk9eKJFcPjYiGO6Kz6ZPuIAfR/MrFjDeZoAaSZkkAXVP
	OMeS8yUy8OZ3dphClhDuxI8+9OsB9ShcGXJgNEtxZy/9tSd+wbai4Y10ohG/ysS3NAyeCAA==
X-Received: by 2002:a05:6402:3553:b0:6bb:2049:ca92 with SMTP id
 4fb4d7f45d1cf-6bb2049ce80mr13584995a12.18.1796036754765; Mon, 30 Nov 2026
 03:05:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130082634.2750846-1-rw@kernel.org> <20261130082634.2750846-3-rw@kernel.org>
In-Reply-To: <20261130082634.2750846-3-rw@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 12:05:42 +0100
X-Gm-Features: Aa3M54oRZEsPaJYYq8glMcjXSoZ_73gLNnka3EQNthtE0nuUtWTzzJS06xf1QbQ
Message-ID: <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
Subject: Re: [PATCH 02/10] fuse: Add a public header for users outside of fs/fuse/
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev, 
	netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, 
	edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, 
	miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, 
	upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030557_646282_2D573260 
X-CRM114-Status: GOOD (  11.28  )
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgOToyNuKAr0FNIFJpY2hhcmQgV2VpbmJlcmdlciAoc2ln
bWEgc3RhciBnbWJoKQo8cndAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBGcm9tOiBSaWNoYXJkIFdl
aW5iZXJnZXIgPHJpY2hhcmRAbm9kLmF0Pgo+Cj4gQSBkcml2ZXIgd2hpY2ggaW1wbGVtZW50cyBh
IHVzZXJzcGFjZSBiYWNrZWQgZGV2aWNlIG9uIHRvcCBvZiB0aGUgRlVTRQo+IHRyYW5zcG9ydCBk
b2VzIG5vdCBoYXZlIHRvIGxpdmUgaW4gZnMvZnVzZS8uIFNvIGZhciBzdWNoIGEgZHJpdmVyIHdv
dWxkCj4gbmVlZCBmdXNlX2kuaCwgYW5kIHdpdGggaXQgZXZlcnkgaW50ZXJuYWwgZGF0YSBzdHJ1
Y3R1cmUgb2YgRlVTRS4KPgo+IEFkZCA8bmV0L2Z1c2UuaD4gYW5kIG1vdmUgdGhlIGJhcmUgbWlu
aW11bSB0byBpdDogdGhlIHJlcXVlc3QgYXJndW1lbnRzCgpXaHkgbmV0L2Z1c2UuaD8gV2h5IG5v
dCBsaW51eC9mdXNlLmg/IG9yIGxpbnV4L2Z1c2VfdHlwZXMuaD8KClRoYW5rcywKQW1pci4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
