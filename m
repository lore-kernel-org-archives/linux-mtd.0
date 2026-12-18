Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F000606A33C
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gtSphar3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX4uYGoz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d1CCorgwU0EKtIwm5pIQP/hwsgaf+ITTBxv8pA5KnSQ=; b=gtSphar3kQuzuUYoH0HpPxZEaO
	evpevhlAIAfJB1//oVMIVscGh71X4p/uzrAohLT3EZ1Mdz8htnmQbzLoqZCzNR32x8NfYItzxifwY
	Or3cole9AzO9ewWrPaEkG31HxwA6TAR69jFwCi24o+J4rPAV4ZJPxiE2aQXa9eXy72vS/7j74mKAQ
	1DBGyYjmoHv0eLaA2uqIIOqlqEbCJIHt2S1SAY7AB9UQP6xlChqOQNPwOsXKoL4+FFrXHcCKikEQC
	B7AQTUJGe5seADlhaJL5TTNjn9QOLSPiyGlMzM72CqL5/jC4C7ggYnQ7MJBjFvbff+Ljy5K+He1/y
	pYqiCsDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVZ7-000000025H1-3n7p;
	Fri, 18 Dec 2026 10:51:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVZ6-000000025Gu-46ZB
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:51:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6CA524465C;
	Fri, 18 Dec 2026 10:51:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 53E1E1F000DB;
	Fri, 18 Dec 2026 10:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591116;
	bh=B01oML1+dCBYSnzIJ6g46rcc/VJM++i+9anE9XVYjYQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gX4uYGozEBzN8j6/5KLv4Ts3AvM6xOa1Atyl053gZX8r7kIcY5Epp5RH8vk9ZMS7G
	 3RGgnBNL03ak0SFxO5p9f1n3TKTCsNKjNIHg8LG8iuXDPtkvlcsFxXT6tgd8LXckDB
	 THehOLYYsNPxDj2RowYnkbl10LppR80khGIYR9JNx9sjer1NBo35x9uall8mAYYxzz
	 7RNiv2ZSLNe2nOGEiesAJSnYc5CsM2GR92zqLDk1ikGT8NPbuTmqdkZSDgAzVEKwZy
	 VBfA5wnqJ436/RykuijGBWaYwzR101MTkPlmrON+PL8xbIFYl2xY9epoITKGKKsmHl
	 C1eRC9pM/Zjjw==
Date: Fri, 18 Dec 2026 11:51:53 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v7 1/6] nvmem: disconnect published devices before
 registration rollback
Message-ID: <cbe2vxtfomodb4vnboyushwlbx346q4ipvcrmfs4teixlrrf3a@hvxhvjiftl7f>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-1-091482ce6831@gmail.com>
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

On Tue, Dec 15, 2026 at 05:50:02PM -0700, James Hilliard wrote:
> A consumer can acquire an NVMEM device as soon as device_add()
> succeeds. If sysfs setup then fails, registration can tear down the
> layout while a cell read is still running its post-processing callback.
> Normal unregister disconnects the provider and drains I/O first.
> 
> Use the unregister path if layout or sysfs setup fails after the device
> has been published. Clear the layout pointer if adding the layout
> device failed, and send a removal notification only if registration
> sent the matching add event.
> 
> Draining I/O protects callbacks in progress. It does not pin the layout
> device for a consumer that releases a retained cell after unbind.
> 
> Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
