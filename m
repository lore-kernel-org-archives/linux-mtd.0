Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B49A606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NqQY1RPJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxjAUrP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NGAVXEAhczKqHdpzdZ39+zlHj+udukJvc09mEoO/+1M=; b=NqQY1RPJ2WsHm92Hlt4kPvH6R2
	DtydhoEbcSbg1pEZHQZRrMZ92+0Js4VPdb5fO1CJiz4fEmpOjU1SaJETgMHGu60bwxRAwKMHgR9k6
	brTZBJngwktYa8XHpZs9AuF0PRabhIOioCMCLMTfH3ZMN07fV2BLDJyzLvvsr49ktUcSwweQC2LP4
	5AllmVvlJ+Yub2FmrudASeXwKjaUM/5Z5QtAzpM/7/hxCubR3iGpCVFM53ezgnkaibh3vXP0JZLIe
	/qU3MNYdCniH63I3Y8yeObLGuQYM5EY3V5n5aGUp4dU5l8kW92IewiTrm/vD1FI3iN+rV0t95JlwL
	813uQFSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwyd-0000000ANka-1RAp;
	Tue, 22 Dec 2026 10:20:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwyZ-0000000ANjX-2mb8
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:20:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 027CD6205E;
	Tue, 22 Dec 2026 10:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34CF41F000D9;
	Tue, 22 Dec 2026 10:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934810;
	bh=SWkTIIXJg/lT83hf7b/bR3HIwDZshGVGPSq0jajwnQ4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lxjAUrP1FxlZ50DXO2dTUr+wkWpxRrp9WvmTq4efMkvEU6rQa4w+kK+mO5X1JoDM/
	 YVZ7uWNm/VxU87q5aT8BhgyaRtqD+BX2l/vBogo7c8dbJ31pRw+VY9mJ/jg8msV5x1
	 JMCTVwPLGOisAyik/4XU+KeAQ/HvHNAByNB//cYk+Jknq5+B0zIYXWaOUOKNJRa0Ji
	 jipbwokEclE9HbcVO4AtKgyTO1H8fpT3C/r4OtF3AA1u6HUXBYmvwIp0aXzYxOq7+S
	 O3Xyq6LXUJeh/qei95PuB7zcUanzNXLsrgwrFBAb6wQ2lln0hfUYgWBWU3JCnJpOeL
	 CfDfaP9DkeiOg==
From: Pratyush Yadav <pratyush@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH] MAINTAINERS: remove myself from SPI NOR maintainers
In-Reply-To: <87jyl2aeua.fsf@bootlin.com> (Miquel Raynal's message of "Mon, 21
	Dec 2026 15:27:41 +0100")
References: <20261221120030.1046262-1-pratyush@kernel.org>
	<87jyl2aeua.fsf@bootlin.com>
Date: Tue, 22 Dec 2026 10:20:07 +0000
Message-ID: <2vxz7bh162i0.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21 2026, Miquel Raynal wrote:

> Hi Pratyush,
>
> On 21/12/2026 at 12:00:26 GMT, Pratyush Yadav <pratyush@kernel.org> wrote:
>
>> I have not been able to dedicate pretty much any time to SPI NOR over
>> the past year due to my focus on other subsystems. Remove myself from
>> the maintainer list and add a CREDITS entry.
>
> Thanks for all the good work you've done in helping maintaining this
> subsystem! I'm happy to see SPI NOR is still active, thanks to Michael
> and Takahiro efforts.

Yes, I am quite pleasantly surprised on how the development has picked
up recently. Thanks all for the good work on this!

>
> See you on another mailing-list :-)

-- 
Regards,
Pratyush Yadav

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
