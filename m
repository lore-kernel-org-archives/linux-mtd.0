Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF794606A32F
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ew/s+miU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJO3KDa0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9FnIdW1CYTxPxIDTehDkfDPdUGiq17INFWRMDeqVq8I=; b=ew/s+miUp45jKpeSRX9ttLfm2d
	4I3wROmoYEhM69wEUqU2F/9oNdcNPVFrp4/57gtq63CK5OSTC7gplPcta6MTP8Gu85JnoykYknqAr
	+faZdwftCZ2YGWid5KRdQp54LWAIotmj5UwGFQp1cNkhTNWKnLhAoKSr4M7QjRuFRhOfyICF+ItsE
	uYO4wilkXUHe9oLmaiEW3styNZJYKPMDbYBeTY3H4fA9ZVhjdlOWJUh1lQI2yG86VdDiuCSgcjGN/
	lUcnZBTkLXTmHPHTEesGsuI4JkpC1t30b8Q6OP/9HiTuzAGdG+fYdqMmDBT/HFlgv+58C442G2XuN
	/b/LqEiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevXA-00000004xpX-15ZH;
	Sat, 19 Dec 2026 14:35:40 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevX7-00000004xov-0sBV
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:35:38 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso1782489e87.2
        for <linux-mtd@lists.infradead.org>; Sat, 19 Dec 2026 06:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690933; x=1798295733; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8P7PNzHd507ABHP6m8vsG6VbJykiCF7F2V0LN1NJ+0Y=;
        b=wJO3KDa003Sdxptx749I4F1lt9xzTIOLvxaj4IDN0WDrNhA9dvPBUgQ23gRyXqCJH2
         5LCOWqTzaVV/iXNVFIuIq/vhVKzPHsuuSSPV110kiyw8aVqA9Vr9tLZJ5eS1zGkzwZYC
         HZZS5VYF9Dj/MSMHIY/YO1Rg83+X3aHDtScEdLHTMP6x5VRCmDprw1IpCrHrwzf1omNg
         2g/i9hahm4Bty3lzc0fkjYejvd+XLBJ5VGZ/7V0lUWXSEHxC0SpivU9ja47++VcSSUI2
         BizyP6NXmPfjU0tXTBUaWSKjzoQrU+HfXduOd9bxxGm5IbzHUSpi8wWJDaOAf8NtpdT0
         mHGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690933; x=1798295733;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8P7PNzHd507ABHP6m8vsG6VbJykiCF7F2V0LN1NJ+0Y=;
        b=U0zomab7GyVcfQucweJJ6TvV+G288OmXG+ZSOlqmYh+Cpg60mlIU1HQVDhdsboXXJH
         LPC1rZGl0u0epUakekk6X32JfKWcjXQBHG63MnEqobXeGShTR/8UBoG6ScSkKxSIXqCq
         IIF3Mq49LaSLfV6cmBFHJVjRfI+RfOKeFi0I2a6c0KEBwu2C0LP1JNMNqgr4Z+w82fzy
         TGekgxeBSoK4TYsGn47eUEaGnd3GYzIeArUKb7sanS9j4FHOwJ26lJ0UbCTF4SZUDyQl
         5QGDiud85WyUImvb3tiKvfSd4gAilVcMdi8mvO0KPalqQYKY+asEkobQHuPuSA1nHr4Q
         LODw==
X-Forwarded-Encrypted: i=1; AL+hErFBVuKvK3v9HDVbU4Vx6T4wLsUtKHQYNu0no2onLTu8YsHigVahVL83i5A6MjZHq3IShhER3ey83lA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHPUjryzI+YyqOEvh56zzkFFJlnslz3tf93fwZlLA6XG1vENY8B
	QAYxCol9gUNlywB1CptZcA69lSiTwNr6b2tOwtifSjs+GbXBjlVsSKT1
X-Gm-Gg: AZFdTZc71ZQneJlUU2bfJ3E7ONvs90TbE205nAtrDynukmeDJ2bDkPMwJucCwq1z+El
	NFDh3g9XaU4qsptRo/TF5BuI5XlQ++vJBEMN43zCxdLAYmKeDtYPbPhpN10NHk5Vdge63jpjQZi
	/pwOlfppHV8rRcRDT8mxEizSifT3mB1NRj9OPOa8jZXjM1RjxLVHDP/eT+cS9E+kh5UQGAAY3mI
	Id0/UkXO3AEr2SDwyN8LL08NXpUHIUASHCrnCx79hTYrrJSSO4v5cJ5jOHkL6zcHPf43EKrgODE
	fxKOb+mXSH8CVuON1WldbmHNi7SWJ4ph1mZTzvHyHdoAx484eXpeq/1YIU5VlbM0CKrCy+L+hz8
	4Sv/nyS0HuNcOil1XkPhnLXxDzKLfdfao0z+Kh/Y3yjDABB6tXrwVZDMoHL1RGdVG9v0CNrhmLH
	ITm5WE1sq1p2jcqholZpv9cmwHGrxBBhhYhRkmsHKyOBY9cjQeweb6WwbXl2yVGL8ATTiBAqYOj
	48Z3tC0uqr8/zcBxk9g0/xTTYXixjHQyG+9uolOGzQBmbhtX1On2PHzd/G5u1EuiMxNXvIX6tox
	RXfq82BLYYL230+UeA3ngxPYojgRWvYFD4blVD7USmPbQTom1/uboid5qkecwIyWz03RMenlYAz
	t
X-Received: by 2002:a05:6512:3e29:b0:5c3:a7a5:883f with SMTP id 2adb3069b0e04-5c580a50c2emr331303e87.39.1797690933316;
        Sat, 19 Dec 2026 06:35:33 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d68d4sm381051e87.4.2026.12.19.06.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:35:33 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Alexander Usyskin <alexander.usyskin@intel.com>,
 James Hilliard <james.hilliard1@gmail.com>, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2] mtd: core: pin the owner before calling ->_get_device()
In-Reply-To: <87tskd8e01.fsf@bootlin.com>
References: <20261216-mtd-callbacks-v2-1-da50887a2929@gmail.com>
 <87tskd8e01.fsf@bootlin.com>
Message-ID: <179769092155.7.5058017640111645149@gmail.com>
Date: Sat, 19 Dec 2026 17:35:21 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_063537_319568_F8BFB00C 
X-CRM114-Status: GOOD (  10.43  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlxdcOobCwKClBsZWFzZSBkcm9wIHRoaXMgdjIuIEkgY291bGRuJ3QgZGVtb25zdHJhdGUg
YSBuZWVkIHRvIGNoYW5nZSB0aGUKZ2V0IHBhdGguIFRoZSBmaXggZm9yIHRoZSBmaW5hbCBwdXQg
aXMgYWxyZWFkeSBpbiBtdGQvbmV4dCBhcwplYmUwYzQyZGMxNWEuCgpJIGFkZGVkIHRoZSBjYWxs
YmFja3MgdG8ga2VlcCB0aGUgY29udHJvbGxlciBhbGxvY2F0aW9uIGFsaXZlIGlmIGEKcGFydGl0
aW9uIHdhcyBzdGlsbCBvcGVuIGR1cmluZyBtYW51YWwgdW5iaW5kLiBJIGNvbmZsYXRlZCB0aGF0
CmxpZmV0aW1lIGlzc3VlIHdpdGggdGhlIG9yZGVyaW5nIG9mIHRoZSBtb2R1bGUgcmVmZXJlbmNl
LgoKSSd2ZSByZW1vdmVkIHRoZSBwcml2YXRlIGdldC9wdXQgY2FsbGJhY2tzIGFuZCBrcmVmIGZy
b20gdGhlIENTNzUyeApkcml2ZXIuIEl0IG5vdyBkcmFpbnMgaW4tZmxpZ2h0IHRyYW5zZmVycywg
dW5yZWdpc3RlcnMgdGhlIE1URCBkZXZpY2UKYW5kIGNhbGxzIG5hbmRfY2xlYW51cCgpLiBUaGUg
TkFORCBzZXJpZXMgbm8gbG9uZ2VyIGRlcGVuZHMgb24gdGhpcwpwYXRjaC4KCk9uZSBxdWVzdGlv
biByZW1haW5zLiBBbiBvcGVuIHBhcnRpdGlvbiBjYW4gb3V0bGl2ZSB0aGUgY29udHJvbGxlcidz
Cm1hbmFnZWQgYWxsb2NhdGlvbiBvbiBmb3JjZWQgdW5iaW5kLiBJcyB0aGVyZSBhIHByZWZlcnJl
ZCB3YXkgdG8KaGFuZGxlIHRoYXQgaW4gcmF3IE5BTkQsIG9yIHNob3VsZCB3ZSBhZGRyZXNzIGl0
IHNlcGFyYXRlbHkgaW4gTVREPwoKVGhhbmtzLApGaWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
