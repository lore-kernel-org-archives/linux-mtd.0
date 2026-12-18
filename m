Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50510606A32D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CjRr391z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUc0PvU3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CKMUYYfTMbbXQ739El4b6OoD2psEnGVCC0KAtEXKuOU=; b=CjRr391zQe+H5Oq0VjT8yftKTW
	7QDPx5PdJaYsqI57mcw53ukIngZgCKfGRI9FYGWHLwRzq5ikBeazVmBav+Afb+NVpttzzZuCYcOEs
	j29U09LKZ8SI+d1amo0XH35WogAFfDLKMJlAh0nUhMn+DAXNYlJk4Q3OQk5lP9f2bFIyAQWyj3a1W
	qvHk0k+TSxGKI6m4X2bfbMS70xh7fv82pEgNr4ggHmSg8pAXOooUxcaplYhWJhk7enKzdMPkHP5j7
	d3kLbjXVPDtduCLtWX5+d/bC+n2WUU6dluTFFBzUILnxaBwRIQjMbeh/NZ7pyxCK9asOPkIgr9fyn
	1cnGeFyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVfb-0000000265n-3wwH;
	Fri, 18 Dec 2026 10:58:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVe9-000000025t5-17Gq
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:57:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 637AA61CE4;
	Fri, 18 Dec 2026 10:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3ABB51F000D9;
	Fri, 18 Dec 2026 10:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591428;
	bh=/AqeGCyQvez3lYLCar+3fVEAEM9jHwLQMlycLOSyNn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUc0PvU3zbMiEQ2o3EDwTDR7JqJ4IqaiGK4yMekKCmNzJ4bwkqsjgIrddp5YKSIOp
	 0SEWv6rcTvjw8AFTaABaKLMfue0gCtzmkgn1sxV/dAbgwkFuO3lhzjO1OzIGvm8c4Z
	 db5o9au3fAPCUR/6/cnTR9swgOVsWDEabejC7E/gxpLgOWIK5VAIBbrkgCjOyG60uf
	 LJS9qRMzLqXb0AzWXUdJ5TfOzBhg3qJ8tH+LkCfamU1FhzbWgb9A9jQ1oXx1wINCMj
	 mn2s2ctE7wMD5I6qB6EB8gFeUqIzq8dwb1RC72UhmzhOOG3bNfVDpawz8+pAaAW9CV
	 cNVFS4wJuUAlw==
Date: Fri, 18 Dec 2026 11:57:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v7 3/6] nvmem: distinguish layout cells from provider
 cells
Message-ID: <na6hyksatuxamelbgvzi3ojmcdlbzvupcsmoyuwp5khgdmkhiu@bo3lw4kkmkrz>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-3-091482ce6831@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-3-091482ce6831@gmail.com>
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

On Tue, Dec 15, 2026 at 05:50:04PM -0700, James Hilliard wrote:
> Layouts and providers currently add cells through the same interface.
> Record the owner when a layout adds a cell so removing that layout can
> leave independently registered provider cells intact.
> 
> Add layout-specific registration helpers and convert all layout drivers.
> The fixed-layout driver was the only user of nvmem_add_cells_from_dt()
> outside the core, so remove that exported wrapper. Keep the shared
> U-Boot environment parser usable by both its layout driver and the
> legacy provider, recording layout ownership only for the layout caller.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
