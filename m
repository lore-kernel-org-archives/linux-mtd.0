Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FBE606A320
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DeKi4l3O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=faKqHQHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v7nLaL5Uhu5aGnm1xRTmyDLc5wu5W2ShGW093R7qmDM=; b=DeKi4l3OmSbOnC7qDf16+NLmM9
	8pbYJsTpTvtYh7dy4wLPMlqL7pvXRaYnq/czGh4hIUv4I0hK8fLbwdLgn3RVpNfM7uN/Oqtx/TvUe
	Lqz/SMBr9zKSa++4zHgqtrxLzww4zF4d6ve3EwJVEJdDhN8xGETwj+wZwzaHaBr/apxZjHT8cZ3Er
	4j/NXEB6YEWPAfyaT8UvGp5ILcKq+qT0XRmLFdrUkikqUrMSly8papTDwErzBUk1hegsEXb9w8cIf
	VkJRhXeIgQkkiiITehHmWZdfLRWjLBXk/v2B7okEvmU3f2+BirE4iJVbhSxrRX2PFu2kaH+TFb995
	EnBOYRpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWJt-00000009YQF-3G5q;
	Tue, 01 Dec 2026 22:27:29 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWJo-00000009YPf-3xhU
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 22:27:28 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so92605715e9.3
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 14:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796164042; x=1796768842; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h+VbPS7ECE2TfI6nd+2wimYhC0LSXQy4auyTFoi2OhI=;
        b=faKqHQHHlaRMAuTKASxH43XQgDC3l0k7WjkHtw5bMREXcmZ/RM6nKVVPcg7w3OrhEW
         eMQFURTQJ8gNJlTGiJluipJmXCjwoe1kiCtpCWkQydO2/YNK5ri6YalWbE/jky8u6wh8
         9YKyw7QU7YW8Wi2PG2boZBfZSoTNCbYojZFJIDZzWPqJqRSzq9seWh7q4hwpbQSVYKy4
         7NRiYtDWvtsTCh4kKI2OrtZhYDkjo+BnS8iJWmGSuFJNDRhw58kgC8SZF77/vH7+0g+e
         3JnpXb8stbIS94j43fkIcocf6PSzwVt+h+ScHn9QaJIUnZkeG8a3RQooy/r/8iVw2gqE
         3GWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164042; x=1796768842;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h+VbPS7ECE2TfI6nd+2wimYhC0LSXQy4auyTFoi2OhI=;
        b=j/hcy24RGdjJO7LvRCT2Ti7KCYw0OiYb8PkzsNI9oie3FV/3+S0k/lhk4nFPIJJHLJ
         OEXgDdDutpKH/KDTdONW3uidlC6A5p3I2docR/zu2ANiebbRl9ObWepOfz11f78PDvCu
         5HMGk318yhcCMB7u6Q4r9gfZ4iJTxPH90+9xKsbV5hg6aZ6d9IXMX4uCo2Y0J+Zc3qj1
         rixZr2S2z+5SQspRQ2FTdoLAezaxLaYwyetdcdP2p0V6vXH2JexKCknEF3Qv0dm8VfPM
         ySopoD82xp69D4cF1Jn/wahZ3j9b3n1JjicFHBMiO6PYzWmDspFRTyLoO9Po0xw5ZKMP
         vetw==
X-Gm-Message-State: APuU4Z8hl2UfSzjL4I9qAE1c3Ewc0t/loLk/ArmVicYNYA81tOxFw5Sh
	nxduDb1z4Ap44zkojV0MMHFYqtyGhCQg/Ym9bbU5W3jIf2AZ3o7RtMxc6d9j07uF3qhtuktzDhS
	6wjLm
X-Gm-Gg: AZFdTZcV4YlNIK0l6yoLbZ6UOvlUWYv/Oi6E44MLQosFMq0iBX6X2G/AFZlYd74dhEH
	LSohLU3+i3FdfmTW1J9o69/d61M9ymps75Ddr6WkU5/ziaR1edJkImCw4+PH1oZX3Sqmo7592HG
	Y9EwZGLAgpYUhry1tSIyiv1ppSwT2mUFPI4F6N7z80XVDBPB3q6U6n8pgisDEGgiWNrXXAvomyY
	YtYn32OP0KZ3FSHzSQ+z+hbzo0/yTc9yGD0ydiWekjAxiEEaFVbsS2n//H60jvYYHT9+rpnSmGW
	wcfInYsMSEUSVBnrHwOQQSJFloNE3WQpdxtAj4dO79B84ZtxFT4ODSYe7yV+D5ljvrgvcMWvovR
	pga3aian0HIKxtSyhVH5Hd2xpPDGle1a7N3GwY36ytUI3Rl71PybS3cccu3rvHE6skSZ5BRsCuZ
	tnt2xydye2WG3XtGdpUxH3St41d6J5UkD4KcN/HybND2MvH46S05mcS8eUgHO/KgukvZviQ1w1P
	cU4d27rf/1pphyRy8SX04ttN62ZtH3x6iVXD+qNL34QoFZ3AUA5Pskc9SuKf/KcIerHedQepagT
	6vU2A3UIrrpZJfJV8nuAn67PEW1zHt2r8K5hPE5PkzGr4Bwtilv/A5Sz2GdH8f+HqPjl2g==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr754245135e9.3.1796164041395;
        Tue, 01 Dec 2026 14:27:21 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm75913097f8f.11.2026.12.01.14.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:21 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: linux-mtd@lists.infradead.org, David Woodhouse <dwmw2@infradead.org>,
 Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
 Artem Sadovnikov <a.sadovnikov@ispras.ru>, Kees Cook <kees@kernel.org>,
 linux-kernel@vger.kernel.org, Michael Bommarito <michael.bommarito@gmail.com>
Subject: Re: [PATCH 2/2] jffs2: bound summary entry walks against the payload
Date: Tue, 01 Dec 2026 23:27:20 +0100
Message-ID: <mOV3A8U8Q0mjokJUCPhaWA@sigma-star.at>
In-Reply-To: <20260415124813.246588-3-michael.bommarito@gmail.com>
References: <20260415124813.246588-1-michael.bommarito@gmail.com>
 <20260415124813.246588-3-michael.bommarito@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_142725_332618_8E92BCB1 
X-CRM114-Status: GOOD (  16.61  )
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

T24gTWl0dHdvY2gsIDE1LiBBcHJpbCAyMDI2IDE0OjQ4IE1pY2hhZWwgQm9tbWFyaXRvIHdyb3Rl
Ogo+IGpmZnMyX3N1bV9wcm9jZXNzX3N1bV9kYXRhKCkgaXRlcmF0ZXMgc3VtbWFyeS0+c3VtX251
bSB0aW1lcywgcmVhZGluZwo+IHRoZSBuZXh0IGVudHJ5J3Mgbm9kZXR5cGUgZnJvbSB0aGUgY3Vy
cmVudCBzcCBhbmQgZGlzcGF0Y2hpbmcgaW50bwo+IHR5cGUtc3BlY2lmaWMgaGFuZGxlcnMgdGhh
dCBhZHZhbmNlIHNwIGJ5IGEgZml4ZWQgb3IgbnNpemUtZGVwZW5kZW50Cj4gYW1vdW50LiAgVGhl
cmUgaXMgbm8gdXBwZXIgYm91bmQgb24gc3VtX251bSBmcm9tIHRoZSB3cml0ZXIgc2lkZSwgYW5k
Cj4gb24gcmVhZCB0aGUgc2Nhbm5lciB0cnVzdHMgdGhlIG9uLWZsYXNoIHZhbHVlIHVuY2hlY2tl
ZC4KPiAKPiBBIGNyYWZ0ZWQgZmxhc2ggaW1hZ2UgY2FuIHRoZXJlZm9yZSBzZXQgc3VtX251bSA+
IChhY3R1YWwgZW50cmllcwo+IHRoYXQgZml0IGluIHRoZSBwYXlsb2FkKS4gIE9uY2Ugc3AgcnVu
cyBvZmYgdGhlIGVuZCBvZiB0aGUgc3VtbWFyeQo+IGJ1ZmZlciB0aGUgbm9kZXR5cGUgcmVhZCBh
dCBzdW1tYXJ5LmM6NDA3IGxhbmRzIG9uIGFkamFjZW50IHNsYWIKPiBtZW1vcnkuICBJZiB0aG9z
ZSBieXRlcyBoYXBwZW4gdG8gZGVjb2RlIGFzIG9uZSBvZiB0aGUga25vd24gdHlwZXMKPiAoSkZG
UzJfTk9ERVRZUEVfSU5PREUgLyBfRElSRU5UIC8gX1hBVFRSIC8gX1hSRUYpIHRoZSBoYW5kbGVy
IGNhbGxzCj4gc3VtX2xpbmtfbm9kZV9yZWYoKSB3aXRoIG9mZnNldCAvIHRvdGxlbiBwdWxsZWQg
ZnJvbSB3aGF0ZXZlciBzbGFiCj4gbmVpZ2hib3IgaXMgbmV4dCB0byB0aGUgc2NhbiBidWZmZXIu
Cj4gCj4gUmVwcm9kdWNlZCBvbiB2Ny4wLXJjNyB1bmRlciBVTUwgKyBDT05GSUdfS0FTQU49eSB3
aXRoIGEgY3JhZnRlZAo+IGltYWdlIGNhcnJ5aW5nIG9uZSByZWFsIElOT0RFIGVudHJ5IGFuZCBz
dW1fbnVtPTI6Cj4gCj4gICBCVUc6IEtBU0FOOiBzbGFiLW91dC1vZi1ib3VuZHMgaW4gamZmczJf
c3VtX3NjYW5fc3Vtbm9kZSsweDZiZAo+ICAgUmVhZCBvZiBzaXplIDIgYXQgYWRkciAwMDAwMDAw
MDYyMWZiMDAwIGJ5IHRhc2sgbW91bnQvMzEKPiAgIExvY2F0ZWQgMCBieXRlcyB0byB0aGUgcmln
aHQgb2YgYWxsb2NhdGVkIDQwOTYtYnl0ZSByZWdpb24KPiAKPiBUaGUgbWF0Y2hpbmcgc3VtX251
bT0xIGltYWdlIChzYW1lIGJ5dGVzLCBob25lc3Qgc3VtX251bSkgbW91bnRzCj4gd2l0aG91dCBh
IEtBU0FOIHJlcG9ydCwgc28gdGhlIE9PQiBpcyBzdW1fbnVtLXNwZWNpZmljLgo+IAo+IFBhc3Mg
c3Vtc2l6ZSBpbnRvIGpmZnMyX3N1bV9wcm9jZXNzX3N1bV9kYXRhKCkgYW5kIGJvdW5kIHNwIGFn
YWluc3QKPiBzdW1tYXJ5ICsgc3Vtc2l6ZSAtIHNpemVvZihzdHJ1Y3QgamZmczJfc3VtX21hcmtl
cikgYmVmb3JlIGV2ZXJ5Cj4gbm9kZXR5cGUgcmVhZCBhbmQgYmVmb3JlIGV2ZXJ5IHR5cGUtc3Bl
Y2lmaWMgZmllbGQgYWNjZXNzLiAgSWYgdGhlCj4gYWR2YW5jZSB3b3VsZCBsZWF2ZSB0aGUgcGF5
bG9hZCwgd2FybiBhbmQgZmFsbCBiYWNrIHRvIGEgZnVsbCBzY2FuCj4gdmlhIC1FTk9UUkVDT1ZF
UkFCTEUuCgpJIGZlYXIgdGhpcyBpcyBub3QgY29ycmVjdC4gSWYgeW91IHJldHVybiAtRU5PVFJF
Q09WRVJBQkxFIHlvdSBoYXZlCnRvIHVuZG8gZmlyc3QgZXZlcnl0aGluZyB3aGF0IHRoZSBzdW1t
YXJ5IGNvZGUgZGlkIGJlZm9yZS4KU2VlIHRoZSBleGlzdGluZyAtRU5PVFJFQ09WRVJBQkxFIGNh
c2UsIGl0IHJlc2V0cyB0aGUgY291bnRlcnMgYW5kCmNhbGxzIGpmZnMyX2ZyZWVfamViX25vZGVf
cmVmcygpLgoKVGhhbmtzLAovL3JpY2hhcmQKCi0tIArigIvigIvigIvigIvigItzaWdtYSBzdGFy
IGdtYmggfCBFZHVhcmQtQm9kZW0tR2Fzc2UgNiwgNjAyMCBJbm5zYnJ1Y2ssIEFVVCBVSUQvVkFU
IE5yOgpBVFUgNjY5NjQxMTggfCBGTjogMzc0Mjg3eQoKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFp
bGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtbXRkLwo=
