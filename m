Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A8F606A687
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q+qHU9pW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JB/7uRus
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zwz68qENKeZIvqMNIQ/RfT7xXmZs+7bR+gk0TSaHxEw=; b=q+qHU9pWAizPb9smiNp6ihvEtI
	LVvcxfzeNxxQGPfFGWFo4oOtOzOb7kPwBrRo8KnTDGuhOqTq6tn209t1fAJWm6QMqbL2HsLa19MGP
	nVTXUmjAtYyKdiufzMLWmlRc6O2eAxb0YUT+QtHZKryZreTabzE6dbgE3N2DJxMpLtfrLJ/nbkGHw
	PozXm9frQ2X41NahymWtjkRTldjqZD/NTo9UCm3P2yXq/Eanu9D3B/FsQT17TcDl7dRxv2E0evXbY
	7D8Kk5LD9v+SUvWS6yEq0MgpyYfCgeEKcKaxBbkOEhjs+npcQ1ijXzQEjT4VEZ41JZjzYTQKONiwl
	YICywoGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3D2-000000051F6-1M1X;
	Mon, 30 Nov 2026 15:22:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3D1-000000051Ek-3i9k
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 15:22:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id EE78361CCF;
	Mon, 30 Nov 2026 15:22:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B90171F00919;
	Mon, 30 Nov 2026 15:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052146;
	bh=ek4FT59J/n52kcSALesUjMjmjzWud6nRyykIx0bzBVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JB/7uRus4xBRVjCGOKc+76LdyawIACANrVECnWdxxGu8UwSnlmWY2SwSnmXsnsR2l
	 3arveYte0b3AqkScEnuOAXqrjDzQCTO2pFGfnYHG6jskd1n2vcRsHvGe91kpC9wPpo
	 8XjpaAd2YLEwHneEWf8KGtS6z4t2GDRBe5x50JpUP3gIqpTiSZoEmWe3z7zX3RH2QT
	 mp6iJuqAz9a+102TtsKgN2/VSQVpRFf40LlRcYZbz/ETP0GbZo/mbNOqNK8h1m9ukj
	 4M+gv0JCHUsGAWbbllAEkOrlBmUm9QIIS+Ejb9JW9l6w85c24kQQCwGSIBZ0M58PbV
	 ZJ22QGpE0mMDQ==
Date: Mon, 30 Nov 2026 16:22:22 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Khouloud Touil <ktouil@baylibre.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Paul Cercueil <paul@crapouillou.net>, 
	linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 06/11] nvmem: manage cell attributes independently of
 device resources
Message-ID: <kultxxxrgqemzsawkptri6fgpo6fjsfz6irwexzjs4ocyv6ee3@z6lt4ryudwz5>
References: <20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com>
 <20261120-submit-nvmem-provider-lifetime-v1-v3-6-523610652402@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261120-submit-nvmem-provider-lifetime-v1-v3-6-523610652402@gmail.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 01:08:36PM -0700, James Hilliard wrote:
> Cell attributes are populated once and remain until device deletion. A
> layout bound after provider registration therefore cannot publish its
> cells through an existing group, and the group cannot be refreshed when
> cells are removed.
> 
> Keep the group in the NVMEM device and explicitly allocate and release
> its attributes. Each attribute holds a cell reference until sysfs has
> drained its readers. Rebuild the group from the current cell list, and
> unwind partial allocations if population fails.
> 
> Serialize group replacement separately from cell-list updates so removal
> can wait for sysfs readers without holding nvmem_mutex. Remove the group
> before device deletion on both unregister and registration failure.
> 
> Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

FWIW I've posted an overlapping patch several weeks ago:
  https://lore.kernel.org/all/20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com/

Bart

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
