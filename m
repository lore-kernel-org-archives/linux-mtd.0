Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B0B606A687
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 02:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRB7j6R1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL080O1H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	Cc:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ILNzr39Yn92Z/jJRfwe/6t/fmGt7T4fw9kXX/pDvT/E=; b=FRB7j6R1dhttn+KVthAIcBb989
	NGtClunyaZL7Tu7GoZfxiuZoo7GuCH1QiC5tJuM1J58hrLhq1Zi5a2VhALxbA6JJUS9oYIJrh9nxH
	K3aHpWzUWV0lPRxhiNq8XnkQmsuOYFHunRTM3wRI/vaWd2HUGlNaT6ZSL8jj1gkQw4Vm4oVao4OuH
	LmHzcyDOtW2Zc79wfRN6CAXcCt9QHFDw3WvJ1j0SsREIa+R7SHtQ54rpmsvXUGrlRh4Hgy/3eU1rZ
	j17zrUBbVtvfuf9waUINIiPEtkzgXdWuSNocDUY5ryFpIOPrEzYqh7gHLmgb81WNYxVOuxZklJ5cY
	5OmVajaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5ho-00000006mDn-2B4h;
	Thu, 31 Dec 2026 02:15:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5hn-00000006mDh-0juA
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 02:15:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA4BE41991;
	Thu, 31 Dec 2026 02:15:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AC41F000DA;
	Thu, 31 Dec 2026 02:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683350;
	bh=L+0wMwJm+/hJy+7x8yTp2sqMeMsvK8132bE3YdKDP2A=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=ZL080O1HMIuL8YKgeFKwPzXAw/OO9ovigmN6Gzt/888MpYN7M7LtgYMfq3DAGV10J
	 vkfAq+9uPQ6/7xaZsLZq5kMTpJPptuzth2+0+Pns+xd+mb4GSTn3Qrf6MRQJtAh0Gq
	 6PD6ufqQvZW9ioA1sEOQRWU1YTkiSiSkw5cyq+VzMbwi7puyaRG64sUQ7t1OcOi3DD
	 ov2/f4ucB0raiLlkg00vQqq8WvjJVEU/+1/cro4vsVigSjCf5uBNbb5Po+O56f+bcW
	 rvXqDn1F+ymYT2OqPfr5pWlzmO+//xNyYM7OE4gQ+lNNTKXU831wor0i9KxI9YAFw7
	 Xj2Z582Ijdsow==
Message-ID: <d4ac49d9-f95a-45ce-8611-bb21d5be5bf5@kernel.org>
Date: Thu, 31 Dec 2026 10:15:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, linux-fscrypt@vger.kernel.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, Xiubo Li <xiubo.li@clyso.com>,
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-mtd@lists.infradead.org, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] fscrypt: don't report errors as policy violation
 in permitted context check
To: Eric Biggers <ebiggers@kernel.org>
References: <20261230084051.3372853-3-chao@kernel.org>
 <20261230084051.3372853-4-chao@kernel.org> <20261230204312.GB2538@quark>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261230204312.GB2538@quark>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 04:43, Eric Biggers wrote:
> These two patches have no base-commit, and they don't apply to mainline
> or linux-next.  There's also no cover letter.  So while I'd like to
> apply these to fscrypt/for-current once they're ready, I can't really do
> anything with them yet.

Updated in v3, please help to take a look.

Thanks,


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
