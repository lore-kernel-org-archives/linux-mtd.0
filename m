Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D78606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 15:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jniPSjbG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyFs1FJA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xsGX9tpXleDcFAeVzOaqDpoYPe1M8qp5NjUDNIr2qnY=; b=jniPSjbGGkcOop50qEJoaXEgny
	e7oNmNXfdbge/30A0X4tsjtRKJyrPnaVLdvpGyz+kA1ZMU9MlYdMiDsbCBci89iIQKGHHbMnLQHAk
	1jtl2PL9cPiYGPvJIf6893NeI4pgdJ3B1btn4T1r66F0PpXdbH5b1MuzYyZbz1m+QD/EJqMkBRxg3
	SGKQe48xBO2NpNnTkKEn/HZ3F++OjgwuSaT+eYMesUi8/8QyfHZxp9UgT4kdSzd4zbz2jfws9JfS2
	it7PvbmzAsufZ8zHnJ/XUYl407g6z6ivj5BpLjt+9zGbrk9IgKbAM40KAZDKO7kcOky10oLW7YarZ
	qv1R0zJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3BV-000000050xl-2mFH;
	Mon, 30 Nov 2026 15:20:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3BU-000000050xf-2WtP
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 15:20:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id BD48E620F1;
	Mon, 30 Nov 2026 15:20:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 33F7D1F00899;
	Mon, 30 Nov 2026 15:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052051;
	bh=yB+XW1ADlAClOXfUC5laJCM8SovjYRGaLRnrJgLAsuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lyFs1FJALq8p4WYLbF2D7T1hsq+9L4n/2VcLFn+cXTpa+2Md5ypcn+39+r08lfRph
	 hDGHKC82A2idQ+Xz3BdEnRUbOwRQtbXTMw1A4CVFJXn/5b6FsU93INXV+R2huUjO6E
	 nE+h/k0taUP5oHKu7lwmXTtQAtuEoSTSOMRILqjxKk+eTjXGixy+/HIjzRddahN9w1
	 3YSykmYnAKD7TxEb6mXIA0Wfz62F5fnzt/FnW5n2lnfxUOKaFLZYd/9NIsoucfweL0
	 BMWyOnLpxK408FFaDW2xsH9s0QXgPdFLi50MnSs060yJThEMtTgn1oSeqZ0hrwMbw6
	 ZEG3ltTDlrRUg==
Date: Mon, 30 Nov 2026 16:20:47 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Khouloud Touil <ktouil@baylibre.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Paul Cercueil <paul@crapouillou.net>, 
	linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 05/11] nvmem: reference cell entries independently of
 their provider list
Message-ID: <7e5gsznzxfxoshy3cpimcev6lbzwbz5nzinlytk263vw45dc4q@sycydknmrvq7>
References: <20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com>
 <20261120-submit-nvmem-provider-lifetime-v1-v3-5-523610652402@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261120-submit-nvmem-provider-lifetime-v1-v3-5-523610652402@gmail.com>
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

On Fri, Nov 20, 2026 at 01:08:35PM -0700, James Hilliard wrote:
> Cell handles currently borrow entries from the provider list. Give each
> list entry a reference and acquire another during lookup, before releasing
> nvmem_mutex. Return that reference when the consumer releases its handle
> or handle allocation fails.
> 
> This separates cell metadata lifetime from list membership, so a cell can
> be unpublished while existing consumers retain its description.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
