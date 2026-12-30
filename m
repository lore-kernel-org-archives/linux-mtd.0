Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E3D606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 08:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ti2Ujt+Q;
	dkim=temperror header.d=eltavine.com header.i=@eltavine.com header.a=rsa-sha256 header.s=spacemail header.b=HgYqJ4Ia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q+6UMr15ZGUsI2qDecJAn93nPwhFSXPPqyouabTttPM=; b=Ti2Ujt+QZW7t6wRMytHpIu6Xyn
	mn1KoX/K4umObV4A8MfJiAL5HC7yf3L9q55k43mzsgRt7kLT04SM7pwnoZniVBRfSe/+WW+Pv/kBt
	DsFewB00noD1PcyJfHnO6NO9/mZcvbrZ9HvVm0SXPzpG+DECDShSVmnMD2pmZgPZzfeLqbL97Nzrb
	H4aXY6KuzfmBUriGvXzqFL8YHCP1k9doGfLn0qGQ5gaiUTMf/nzT83cyH8M3Jphkqgx+pFuNVYXAN
	RmrGx/gfTfUSsGiccMZTdsHWQJDngh3IIEGN9Yx8Zxyl42jflAEM7UVl3vaKw/uLXcxBZ4vaEcg7F
	upYVJPHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioji-00000005BMn-15qF;
	Wed, 30 Dec 2026 08:08:42 +0000
Received: from out-2uec-a81.jellyfish.systems ([63.250.43.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiojf-00000005BLz-2arM
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 08:08:41 +0000
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjPc5bznz2x99;
	Wed, 30 Dec 2026 08:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618106;
	bh=9wEOGPG8QSqaWvgS3vXdKgh8SIO4kSVHwY+Dxx5qhvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HgYqJ4Ias1eKh5tJ4zQ0wXwjvZKCLw6tboUurXB0CUCwW2cvYQDts8lZOQwO93/5n
	 5O2ocvB0yPZfuOH9uQ/YqVahZAw0NTjKEXJTEnEcP2lfQp9rVkCTCAq9UaZAgbm+oS
	 2yQhedLYXEgxjJe6jhrXdtdhzhluBEZOUOKQyFUva2y/WwCmF5I1bQf5U3oUcLQSz3
	 Yng1/8xXwVgu6qISAa40vmUrb6c6KPaekR0hrTKvAZ304dtJRW6ieIV6JuIxL8aGuB
	 pRNHpbqUzc5ZR8vizcb2c/VXR0o78SyUam7UuFdFi3xZmcRsuFzJZzQqi+37S+LPAm
	 mT3nI6jwd08BA==
From: eltavine <me@eltavine.com>
To: linux-mtd@lists.infradead.org,
	Shuai Liu <847807867@qq.com>
Cc: dwmw2@infradead.org,
	richard@nod.at,
	linux-kernel@vger.kernel.org,
	syzbot+0727f46a0571de01bf93@syzkaller.appspotmail.com,
	syzbot+48f2d47f83a4c223ad14@syzkaller.appspotmail.com,
	syzbot+e4484dcf0982d86ca2e1@syzkaller.appspotmail.com,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] jffs2: fix kernel BUG in jffs2_sum_write_sumnode on empty summary
Date: Wed, 30 Dec 2026 16:07:22 +0800
Message-ID: <179861779121.49196.5061084126336969837@eltavine.com>
In-Reply-To: <tencent_9EF27B4D21B82E623513AEEE6ED2F92C7D08@qq.com>
References: <179393007518.5660.257036208046697688@eltavine.com> <tencent_9EF27B4D21B82E623513AEEE6ED2F92C7D08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Envelope-From: me@eltavine.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_000839_930302_FA6751FA 
X-CRM114-Status: UNSURE (   6.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.5 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David, Richard and Shuai,

Shuai, thanks for testing and posting v2. David and Richard, could you
take a look when you have a chance? I'd be happy to help with any
further testing of the empty summary case.

Thanks,
eltavine

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
