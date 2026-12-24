Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC4B606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 24 Dec 2026 12:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wgi2NDic;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IQc4Erl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y5oHZrQn0HeNjS4kHY/gW943cuYf4JMIPBek7tmgPBQ=; b=wgi2NDicjWyFUAD+tJEtamtkEv
	R85cgtV0Behr7RPb7Im9ECPhbhhPyUPCXliFw6FckNJJHi8fXbkNO15ykMs3qTG+XPiHTJQu869WP
	2EP9PYRKWbg6FMUlfBNw1INvlYIZoilVG0evyLx1d6Qs3OxNOULNWiivJBDwx8UchcRe/kQhTmeQm
	Ib3eeMl/r6xzu7xuIr2iTJLBN4aV1NDKDlU3NWAAa0THcn18F+GSVgTj9bsAfQxqt03i8gj5XEbZp
	GoneQsqxyHi5F7lFZp635vfaoawe1lAtTWvWXtAfitci3ISOdA8Z1nykOU888EFMYET9nyXqWhP+W
	wEdoATtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghW3-0000000F1VD-3Xo9;
	Thu, 24 Dec 2026 12:01:51 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghW0-0000000F1Uk-3Xu2
	for linux-mtd@lists.infradead.org;
	Thu, 24 Dec 2026 12:01:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7FAC4C0D619;
	Thu, 24 Dec 2026 12:01:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3C423604ED;
	Thu, 24 Dec 2026 12:01:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7FC67103C114E;
	Thu, 24 Dec 2026 13:01:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798113704; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=j9k+K+2heisflUBVPupZ8/223JxXLVDQrdwEBs+e7QI=;
	b=IQc4Erl5vcxfdwK4wuyGeIczDUdqVuegzYKn+ItjQFNMVMMU91PShzzGHRcP9ukj3HzdRG
	erTj2hCw5kpgjdf3DGKuWo7b3jK9tWChWutkJWjL/Wa+1YWb6Jkgsq6iAf3mpkW4RW7TQ0
	EPOtj4QmwZbxUfH1bDTRRwmBgIsjqGOc5zqQ+jGR65FpClykza34dELkkQiJc9kJ69J5hc
	SqLsuQNX8355miPU+TT8jkxz0Xb5GGawDE6YdNlmLZEqeEyk+W15lCB1pdJW0BHxchhQy6
	EMJkjsrptw39HPmoAt0bvbFKQksIvC1rHoJgpm6A2QpUsEelnF5zmCal3DYC6A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Ziheng Wei" <zihengw03@163.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,
  sashiko-reviews@lists.linux.dev,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v5] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
In-Reply-To: <sashiko-outbox-287173@kernel.org> (sashiko-bot@kernel.org's
	message of "Thu, 24 Dec 2026 10:07:02 +0000")
References: <20261224095619.262635-1-zihengw03@163.com>
	<sashiko-outbox-287173@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 13:01:38 +0100
Message-ID: <87y09e51lp.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_040149_036878_DEAFABCC 
X-CRM114-Status: UNSURE (   4.51  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> [Severity: Medium]
> Can this overflow status_buf and buf when chip->ecc.steps exceeds
> TOSHIBA_NAND_MAX_ECC_STEPS?

I didn't say to drop it off entirely, but do check it only once, if
that was needed. Seems like my comment has not been addressed correctly.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
