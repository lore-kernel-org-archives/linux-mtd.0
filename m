Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC12606A334
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ze4LkSNS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMK12e8x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1/fmVGkj0hlNjTZaK5Yrkt1yfpLNnzKMsSgN8bP4BmE=; b=Ze4LkSNSchSxaFYHuiiBX4WStf
	3P+R4Q3PZfclqCk8VYZjiI6qzguBMXscZgBvXHfNFRArXOOIi5P14/2mCwFF76csLGP4ZWf4BzZ+c
	cXjL8bfExQSVxTA+FYoQwDhWWh/bYk3gfPcghU/6ozmatyW4cgNOGP9DS15ber4QzNJEXSKMDArQ4
	IbwVzoeJ/GhfCOHRmNVSdiONw4NcnZ3GhXdWhr7DqqjLuF0B0MQXoiyqEiZ8gNRU+iE8gVmjO970l
	tznnBulO+o6riHA4gSVUieXB9Ge7HxUXjEfbHDg0lRjPnTajEvYq+tlBodu3rnGlT4DI4VB5v82Vx
	8C0pUYEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVZu-000000025P8-0Day;
	Fri, 18 Dec 2026 10:52:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVZp-000000025OH-0KDN
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:52:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 2C275611E8;
	Fri, 18 Dec 2026 10:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 587DC1F000D9;
	Fri, 18 Dec 2026 10:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591159;
	bh=wKVxWMQ+iEwuRKW90PwhouZ2IGOX8/WORif/KiQ1kUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PMK12e8xB6jw3ZSYkTydIu6hWvbNZWWxc7y4lNBzxJfCkN6WCHFpGhb4OwmrWUF1k
	 I7OtNf4/U/w6t9IaflWoSkG9/3+U/AyHLucoKqLUHmjGm34keoSCsvhVzAybhgzbbX
	 KqoiuxJlkAZxCP2FuThwfToLiIwivBhN4FADu9EkR37NJdbT2hwiwsT9ymlXhLr74r
	 2+thlApHoFp5kGDcmPWdc/AHfATa+nGUeb6y43kwY1b11ji+/lJ9g2I6JSwkMECHFv
	 aCSMdILhwKi83mpyblnDN6enxZUb6GEjf9W+A47f1Q8+VpKM47q4SK8iudiyKDTl37
	 MGQl09GQKraqA==
Date: Fri, 18 Dec 2026 11:52:36 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org, 
	stable+noautosel@kernel.org
Subject: Re: [PATCH v7 6/6] nvmem: u-boot-env: propagate cell registration
 errors
Message-ID: <tugvs3bgi6cakhgrveoacdtjigmk7uaywnrfg4damhhhvxjhvx@bsqmssbogelu>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-6-091482ce6831@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-6-091482ce6831@gmail.com>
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:50:07PM -0700, James Hilliard wrote:
> When registration of an environment variable fails, the parser reports
> success with an incomplete set of cells. It also leaves the OF node
> reference for the rejected cell unclaimed.
> 
> Return the error and release that node. The layout core now removes
> cells added earlier in a failed probe; the legacy provider already
> unregisters its managed NVMEM device when its probe fails.
> 
> Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
> Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
