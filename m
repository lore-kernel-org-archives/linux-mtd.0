Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7E8606A68C
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Os348For;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jp6joT1O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jlee5W8PzB238clCLU3EMNuGi01wHiTkpBoubHQvMg8=; b=Os348ForhqxZ09lIsGLtF3bLmK
	SWOaSp4gAmM+QoVdJ4iyIK/S7SJQLCNmx3+hPM9YP5wfauYECmTRb8ZBV0+rPlsiodMbPgBTE1kHo
	7tBp4p+Vhm30dnRA7AXwvNICMAKx+FM1lCIdAM99bpnJgcE6ajh2LnTtBUF0d+eH6OYe+nIMqmp4u
	j2mMHENqEdN6bY/luTKIlWqlJzd2QQ8wBTQzMkHhu9P/DmbSFI90xl5wsphZvAnyOy5ioUs5F8b6p
	tniKjLrZj6kT+S3dtw0wyuhKW3pk4RmCKC/lWMPKAF0srnAf1+7MQrHMp/YwLBNIYDuO9525PK7Cp
	TY7f90MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFl-0000000BfHx-0gx9;
	Wed, 09 Dec 2026 10:50:29 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFd-0000000BfAW-2McY
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:50:26 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 04E031A19E2;
	Wed,  9 Dec 2026 10:50:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6FFB601DE;
	Wed,  9 Dec 2026 10:50:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3AC9611ED0930;
	Wed, 09 Dec 2026 11:50:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813419; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=rzka5HI9nuPzOa/4T4ME+iXd1Li65l9fMwm+h8C/Urc=;
	b=jp6joT1ONfrDzt5FLOM5FLzNCdF7+7DAusL9zNa75Vl9E1PVF1aDRMxVT0CoYG0aYGYFAw
	8x0W91IaQlPgHnuEdMI5oIcFSt66bxDGXrPXadAbfo3Ec4uzQoarsFr1b7QLN4CEbO3+07
	gmaSUbIyYNVCBVHphRwikUpVWeKavIdnmRYepTnTSBaAj8BTk20pkJPvSb4AyZqZRniF53
	zrjG7e77H6mEjwFpRasvodSbVFyaoaFaSueD7SO7Keyke+wKd2aLDWWuE9V7K4CyPj99V7
	N5buwqhqcgoVVfL9qJ9xnVzA7CM5fKdvkePkpR0NgD+xyw7cUDb77TWUtq/afg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Pratyush Yadav" <pratyush@kernel.org>,  "Takahiro
 Kuwano" <takahiro.kuwano@infineon.com>,  "Pawel Zalewski"
 <pzalewski@thegoodpenguin.co.uk>,  <linux-mtd@lists.infradead.org>,
  <linux-kernel@vger.kernel.org>,  Uwe =?utf-8?Q?Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
In-Reply-To: <878q21bili.fsf@bootlin.com> (Miquel Raynal's message of "Mon, 07
	Dec 2026 09:28:09 +0100")
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
	<179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
	<DNECQL9PIP32.12J7AOB7WS4LO@kernel.org> <878q21bili.fsf@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 11:50:15 +0100
Message-ID: <87bj6u4tjs.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025022_126506_799DADD6 
X-CRM114-Status: UNSURE (   5.54  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 at 09:28:09 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> On 07/12/2026 at 09:19:30 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>
>> On Fri Dec 4, 2026 at 10:50 PM CET, Miquel Raynal wrote:
>>> [02/10] mtd: spi-nor: Use named initializers for spi_device_id
>>>         commit: 18422f2d11f9061aa7c9c7ecd0f9c2df41ba9a33
>>
>> Actually, I didn't want to pick that one.
>
> Ah, sorry, I'll drop it.

Done.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
