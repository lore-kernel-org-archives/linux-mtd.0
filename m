Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDA3606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 06:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbbjDyxG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cp1ObEMb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BIUsZ8kmqdFsc4xDpLjEEiM7+KZ9VNUN2HIjo2byjA0=; b=sbbjDyxGIranNAmuFBsYyuvjhQ
	jlrE4OIlD5gNvJz9kp6crYKy66w9V7EYtgUJoTIBsXmuPGyNRGe6/N6WktAtg46dkiesqXFDzXsUi
	KzX4o9QmclJFlzMnz4RyY89JUTB2HLYcWSQV0quRajvr47qJN2DuE3EPmdK8p6t63wXmcY1lKaXyI
	Ss0U8VB6xFizPzHVTxgXGaU8HNtuI4jiLcJRqa2H9Q+GkFy3KNM9dvSkepmJlKi6/zGfiinVn1P12
	ol7vMHrpNR22YLAc/17kZFai3eTyCiIlnlD7ZZpJGh8nsdd4qd6TFoG4n5cFmg7i65wSIfEApn4/p
	XEsyfsRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQO9-00000003SdN-2SHY;
	Tue, 29 Dec 2026 06:08:49 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQO5-00000003Scv-1Y4H
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 06:08:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=B4
	pxIqi1w6Qj0zZ+A8WcRq7Qqab2dZtwwPqnkKq4Bsk=; b=cp1ObEMbfCLpCJNz5k
	AMggSkl1n256J+d8lqJt62un/9IWZ2SU1Mxm3SffgLSur8G4Em2heFmuP1zyLwDw
	eT57nKiAdliEVOknxY4PK5nw1AZX1E089bBKKR6tG811c0GH6ggXvEvYWj2uhRvc
	qbTqQtGZhHALk7pFWzejkHmZs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD336RaTjNrFCsqRw--.1260S2;
	Tue, 29 Dec 2026 14:08:27 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Zhihao Cheng <chengzhihao1@huawei.com>
Cc: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
Date: Tue, 29 Dec 2026 14:08:25 +0800
Message-ID: <20261229060825.2194665-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
References: <20261227144504.2042860-1-zihengw03@163.com> <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD336RaTjNrFCsqRw--.1260S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7GFyfWr1UtF15ZrWDGw15Arb_yoW8JF15p3
	yktFyFyr48J3yfA3srta12kF10qwnrt3Z8AFs8AF17AF43Ww1S9a45KFy5trWkGan3A3yj
	qa90g3yfCFWUZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRuc_hUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RtRoWszTlsMbAAA3r
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_220845_886510_72443B8C 
X-CRM114-Status: GOOD (  14.39  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 12:47:08 +0800, Zhihao Cheng wrote:
> On 2026/12/27 22:45, Ziheng Wei wrote:
> > vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
> > vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
> > vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
> > can pass *offp > vol->used_bytes. The following clamp then underflows
> > count because count is size_t:
> >
> > 	if (*offp + count > vol->used_bytes)
> > 		count = vol->used_bytes - *offp;
> Hi Ziheng,
> How does the underflow happen if '*offp >= vol->used_bytes' has been
> checked pass?

Hi Zhihao,

Thank you for pointing this out. You are right, once
'*offp >= vol->used_bytes' is checked, the subtraction can no longer
underflow. I did not word that sentence carefully in the commit message.

I had changed '*offp + count > vol->used_bytes' to
'count > vol->used_bytes - *offp' mainly to avoid possible addition
overflow, though looking again, rw_verify_area() already checks
'(loff_t)(pos + count) < 0' on the VFS path, so that change may not
even be necessary.

If you think keeping the diff minimal is better, I can drop those two
lines and update the commit message in v3. Please let me know what you
think.

Best regards,
Ziheng


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
