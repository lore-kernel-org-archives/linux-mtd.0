Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7081B606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQxwdztD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SK1liX6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4gF3N7UtytSBqpfRLGbdLehO6NhKoVUF6wD/MLPNIxA=; b=PQxwdztDvftzphWoeDcsiO5KBX
	cX5xgWxHoLUuBQ+VgbdoYFIEnTrXpYgkAdx0xCwV+2buiYU9eU/ov5iOqnka1EfI4SFaDTmjDIJdx
	bV2r8Cn+Ado0KA8wuxsrXPIhV1c0dqpBqMQdALMaT8Jbad7dM6yUEu37vs/02Y5M9PXpYNgyb+zae
	EBu2ccakZWf75ZB0MVDmbgnRh2vJReK/FGphX8XaClwV++OzLaX06cisI4TYBOfkyYkvZzeF1vico
	lNZHOEZBS+hm/ssnd06GUzVIMjHaiZ+0cmDgsGIQm76EJvUiQAsdIRE2VQIS9KiUS1pq1DvvBPRTv
	v8Rb1mew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9UJ-0000000GXNJ-3ZEH;
	Thu, 17 Dec 2026 11:17:31 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9UF-0000000GXMf-1N3y
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:17:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B2A8D4E419FE;
	Thu, 17 Dec 2026 11:17:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7FA0D604ED;
	Thu, 17 Dec 2026 11:17:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 13D51103C1F92;
	Thu, 17 Dec 2026 12:17:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506239; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=7PyOz1/Xiz5b6SnlqczX795Hy16EbuVeee9rkwtPgdg=;
	b=SK1liX6aX4bXuxMJVCizUsDtzUOq2+zfnxs0bM/ZdYCgvikPuec7Qn9zV7cz4mX7HjPwrE
	W+FBVnrpkPMtKKBPdq6Ev5OG2v2akd0AGvbctEKE7ALCmBZRYB3cTXhdoYtMdR1Wxb5QUI
	fx9ljEVv5miAKMT/4p98yYlzuXB55nAvo0DmuTVomBwENOD4z8BEGjgBZZ7ve+I/Y6Lam5
	/uv56FdLONz7hbvFxJra9qGmHobNkE9kfOBAflevxkH92Szbowjokf0juntPfY6RkLte5a
	W2tTRSYCF4XrJqIYhFnR+jG1yjIAaI8jK7lVSLmK8xXV1YfT7Oz8DgSiqQzw4g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Gleixner
 <tglx@kernel.org>,  Thomas Gleixner <tglx@cruncher.tec.linutronix.de>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
In-Reply-To: <CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
	(James Hilliard's message of "Thu, 10 Dec 2026 12:55:41 -0700")
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
	<875wx24tc9.fsf@bootlin.com>
	<CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
	<878q1x1lfe.fsf@bootlin.com>
	<CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
	<87o6atz7it.fsf@bootlin.com>
	<CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:17:16 +0100
Message-ID: <87wlp8dumb.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031727_517754_E0E27885 
X-CRM114-Status: GOOD (  22.77  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>> >> >> Prerequisites are not relevant. The onenand patch set should be
>> >> >> independent. Please base all your series on nand/next or mtd/next, not
>> >> >> on your other series. Otherwise when I apply them it creates an absolute
>> >> >> mess and a lot of conflicts. Order and pace the submissions if needed.
>> >> >
>> >> > I based these two OneNAND patches directly on 4e5457fcbc14, which was
>> >> > the tip of mtd/next when I posted them. Neither patch depends on the
>> >> > mtdchar series or any other series.
>> >> >
>> >> > I rechecked both patches from lore. They apply cleanly, in order, to
>> >> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
>> >> > other patches needed first.
>> >>
>> >> I don't know, they pulled many of you other patches. The dependencies
>> >> need fixing. You can maybe retry since I updated the tip. You probably
>> >> don't need deps at all in this case actually.
>> >
>> > I'm confused, none of the metadata specifies any prerequisites in
>> > this series at all. I double checked this applies, the metadata format
>> > is slightly different here since I'm using a pre-release b4 but none
>> > of what is specified here is a dependency and should work fine in
>> > older b4 versions.
>> >
>> > When specifying a dependency in b4 you would see tags like these:
>> > prerequisite-change-id
>> > prerequisite-message-id
>> > prerequisite-patch-id
>>
>> I use 0.14.3. No idea why it pulled those other patches.
>
> I reproduced this with b4 0.14.3 using the OneNAND cover letter's
> message ID. It's a b4 bug that was fixed in 0.15.0 [0].
>
> When b4 shazam looks for a newer revision, it finds my mtdchar v4
> cover letter [1], which lists OneNAND in a prerequisite-change-id
> trailer. b4 0.14.3 mistakes that for mtdchar's own change-id and
> treats mtdchar v4 as a newer revision of OneNAND. It then applies 16
> patches: five DiskOnChip G3, two OneNAND, and nine mtdchar. The
> OneNAND series itself has no prerequisites.
>
> I checked the same message ID with b4 0.15.0 and current master.
> Plain b4 shazam applied just the two OneNAND patches on both.
>
> On 0.14.3, I verified that pinning v1 also applies just those two:
>
>   b4 shazam -v1 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com
>
> Alternatively, b4 am skips the newer-revision lookup by default:
>
>   b4 am -o - 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com
> | git am
>
> [0] https://git.kernel.org/pub/scm/utils/b4/b4.git/commit/?id=8a652aeaaa90be4c26d7c2fb5cf899840c737ebd
> [1] https://lore.kernel.org/r/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com/

Applied manually.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
