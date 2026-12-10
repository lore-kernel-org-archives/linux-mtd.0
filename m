Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B135606A32D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 21:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SCK/cYfr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOouyCiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SPyvUXfZRULQC4MAIldX0Mc53RlHLfZI7xcdz+NAy6c=; b=SCK/cYfrFLY9ue3Gp+Pi4WmNX3
	JQXyEAeDnrNTATHCs48wq9lglzDk7agAwwpCJ0xGlkD6FdBjjul9uFB4UVL8dKoEkLni/fbdBuDr2
	brWsfzm+4vm+otqqP1XYw8vaApJHTG14GwyV9yE6BUysYKZp5Wkn0gq7uXPFE8+HbM0YlqdcHCeod
	b3XXH7kSE0QNiSEaWevQm8UKy1eLeMvvpmg6J0yKjFkybU9DL42EKUOQ+UmcNh3mPJqK6Xk7fubvo
	flgOcXS3iXEfVeuHM3OxzZDeNO62zIfb/+nz/mHI2K43nMXo5fSBazBQL+PwgZ0Xll6DlCTiJrFqn
	TWIQk75g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblLr-0000000Gdu6-262R;
	Thu, 10 Dec 2026 21:06:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblLp-0000000Gdtk-0ydX
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 21:06:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C132445413
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 21:06:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49E51F00A11
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 21:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936812;
	bh=YbuvG5kTJvHPa2FJaQrB4/TzgEPg00/zCgDTIE1c224=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BOouyCiwnyjSuc7v3QU0544qeV2JPBM9eZdK0DWaObdq62xYIwPqMpqiyArcR8TaV
	 dr8pyBvKEkE589YOC2/g96QhoETAWN7dYkpMiUlgjTFbgsQnEPmRNambiwBJ/zRSKP
	 kTIVnoVtlbKt67qLhRQRWBL2bVf6tEtZHaF/teohx0gVrhQaBr5+t9eL6cTDQfGDjk
	 jldWmdZqCcLZupd7XWt7AwAv1T8WjO9WOZOpSUVQDGHcXGL9KSpfP/9QxASKFdZlO/
	 9vsZmiPs9wwMzJhcFEj+lvnNNbdwwFzwHLSUg6pJAQzryGqSHHVRzcpureJzz7o06I
	 T78X+BJ8bcxbQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so173236e87.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 13:06:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+ifJNJy+uyBwOITQlstmHHpLJY03ePV1JZXyxZi/oDYtr3U30tKyTATxcWujun9DJaaVIQtSb0Qg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGaUsZdupMthKDazazSoK4WmOYJGXxxHDp5ggKx+6jDyXMsy0jK
	KSNW3JscxO/WL0wd6baQpV+7/67GJgswsSjPIM2m7nf+qQfdB/yHvud46/eUjmsaAEXzc/iB8BH
	cI2ntovGmcUIi37pImjIdK9fvlVSeoSs=
X-Received: by 2002:a05:6512:3d8c:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c50555ec1cmr102093e87.35.1796936811447; Thu, 10 Dec 2026
 13:06:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223303518hVcEQw1RB3tIjyctC0dYH@zte.com.cn>
In-Reply-To: <20261207223303518hVcEQw1RB3tIjyctC0dYH@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:06:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLkQq=BNeUFEF9b-MH3ngC9gXfjX+UsxgihQL5N4nBZxUQ@mail.gmail.com>
X-Gm-Features: Aa3M54q8sH4ZsdqLs3I6U9X9z52Ki1D_xZAqtr9DlQ-zFr5nMvTY-8GkxIdLCuw
Message-ID: <CAD++jLkQq=BNeUFEF9b-MH3ngC9gXfjX+UsxgihQL5N4nBZxUQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] mtd: afs: reject unterminated v1 image names
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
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

T24gTW9uLCBEZWMgNywgMjAyNiBhdCAzOjMz4oCvUE0gPHNoYW8ubWluZ3lpbkB6dGUuY29tLmNu
PiB3cm90ZToKCj4gRnJvbTogU2hhbyBNaW5neWluIDxzaGFvLm1pbmd5aW5AenRlLmNvbS5jbj4K
Pgo+IGFmc19wYXJzZV92MV9wYXJ0aXRpb24oKSB2YWxpZGF0ZXMgdGhhdCB0aGUgMTYtYnl0ZSBu
YW1lIG9mIHRoZSBpbWFnZQo+IGluZm9ybWF0aW9uIHN0cnVjdHVyZSBpcyBOVUwgdGVybWluYXRl
ZCwgYnV0IHRoZSBsb29wIGxlYXZlcyBpIGF0Cj4gc2l6ZW9mKGlpcy5uYW1lKSB3aGVuIG5vIHRl
cm1pbmF0b3IgaXMgZm91bmQgYW5kIHRoZSBjaGVjayBvbmx5IHJlamVjdHMKPiBpID4gc2l6ZW9m
KGlpcy5uYW1lKS4gIEEgbWFsZm9ybWVkIGltYWdlIHdob3NlIG5hbWUgZmlsbHMgdGhlIHdob2xl
IGZpZWxkCj4gdGhlcmVmb3JlIHBhc3NlcyBhbmQga3N0cmR1cCgpIHdhbGtzIHBhc3QgdGhlIHN0
YWNrIHN0cnVjdHVyZS4KPgo+IFJlamVjdCB0aGUgdW50ZXJtaW5hdGVkIG5hbWUgaW5zdGVhZC4K
Pgo+IEZpeGVzOiAzMmU2OGJlYTkzMzggKCJtdGQ6IGFmczogZmFjdG9yIHRoZSBJSVMgcmVhZCBp
bnRvIHBhcnRpdGlvbiBwYXJzZXIiKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2ln
bmVkLW9mZi1ieTogU2hhbyBNaW5neWluIDxzaGFvLm1pbmd5aW5AenRlLmNvbS5jbj4KClJldmll
d2VkLWJ5OiBMaW51cyBXYWxsZWlqIDxsaW51c3dAa2VybmVsLm9yZz4KCllvdXJzLApMaW51cyBX
YWxsZWlqCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
