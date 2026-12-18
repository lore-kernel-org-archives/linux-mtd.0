Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94275606A32D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vFnjzLXh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DizNrTU2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5+os2UjyAf9vzYF+334CMogmTIqZ7AxSPOQrBWurA4w=; b=vFnjzLXhdpxDNndBi8hmQvDyB8
	uAtukPZNIUnD2z42KMh0zD/5cZLx7WyJfakoeDcqWySyJgIeSl5W+ReOQ+Rae2i61Go1vvYQDaJC1
	C6pd5HnYoeCPrrAVQPZC3kTXPYt0IdUKW09aQgEZYSVrhQtTyse3wqvosz7YmoUVf214GfD7+x8nC
	BoGtV5DjxTq9OWKiacUoOAWQKo53etd+BZ3j1E/alV3DocP6HT58MQhob2wO6M3oZ3gUZziGA/E6A
	eOymAJNn1l9cVz2zCbbKDtJ6hYH3psLZyKo8CS19NlU1y0UhviK8ojtBzsLlvOaYIqJ1kTr2Vg+z1
	+rGCWEMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVdV-000000025gV-1xBR;
	Fri, 18 Dec 2026 10:56:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVce-000000025cJ-3TVt
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:55:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 78DFD43256;
	Fri, 18 Dec 2026 10:55:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8A5971F000D9;
	Fri, 18 Dec 2026 10:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591336;
	bh=UVJl3xLCbmf2YYzlFSFRzyx49ETkKrUG2h3xo8uzFzQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DizNrTU2h6W225U/J9t684r2ju4zkF9f4bs4WRnDx99Kux62mPpBdnJvi7XkShuKw
	 +n4hvnql3KkqDiqfE5BlEIzEWBjjxydQePuejrKSMbRvrP/HFxpvlt21ye1jZPeyJ2
	 XM1sf9kkvnwJob6SiYslp4cvHgrK39kfvoY+B9csDzVx5sizhAsZhZXoUEohnaPOQp
	 TSEopqBwJ5K2CQCddFJKJZREXCJkP5UdeSy0XjGK5dYLt4L/f/cup+kwaQt5pRod0l
	 pflaR7Diw2+bc7g/E0wiijW5hPCMKkpgp8U4pFdPPBre0MNPir9ZfvARrQN22ia6PS
	 M026+7Ixj1ohA==
Date: Fri, 18 Dec 2026 11:55:33 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v7 4/6] nvmem: manage sysfs files per cell
Message-ID: <yaojgcezga4rh2nap7vdvn23dqv6pokvf4ceyl7igljwurnu3t@xmfctvfnffvt>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-4-091482ce6831@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-4-091482ce6831@gmail.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:50:05PM -0700, James Hilliard wrote:
> The cells directory contains attributes from both the provider and its
> layout. A single attribute group gives the core no way to remove just
> one layout's files without also invalidating open provider files.
> 
> Keep the directory until provider unregistration and store each binary
> attribute with its cell. Remove the file and drain its readers before
> dropping the registration reference. Release the cell-list mutex before
> waiting for readers. Keep the existing one-time publication for now.
> 
> Each cell now owns its attribute and name, so the provider no longer
> needs the attribute arrays and group it kept for removal at
> unregistration.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

...

> diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
> index 8dfc992cbf8f..af16acb06bf1 100644
> --- a/drivers/nvmem/internals.h
> +++ b/drivers/nvmem/internals.h
> @@ -38,12 +38,10 @@ struct nvmem_device {
>  	struct nvmem_layout	*layout;
>  	struct nvmem_operations __rcu *ops;
>  	void *priv;
> -#if IS_ENABLED(CONFIG_NVMEM_SYSFS)
> +#ifdef CONFIG_NVMEM_SYSFS

What's the purpose of this change?

Bart

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
