Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA4F607188D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=21S7R+5S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c25XKoH+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iDa0xTMwgoEqGo9LLf9HEhRVr1+8q351Rl3OEHzISyQ=; b=21S7R+5SA+wtAHAOq0mdm6VAwm
	S1MXyL3EONK+9Nq6g3H7A1/+rckh90W0y7e2HiT9qN7tDIWyiBTUxjmfkgET56ZiQsHcmq/XnB0dK
	fJzNDdF7rYmQL0JqiGCxbPqahgQ+HBfvW4MK78YD2qLWY/Hlt2+x86V86loy6aLMFkkOgUrU8+dtY
	ttwHMR0ZxwPRSLKbOnUYhtONtKswE0KxbIdvGsZqHLt+alGx0wFsbafATfZ3gWZntXD+S5sfj3b+0
	2D08riUTg+auP25x/eZp3lCsMK5ErUKIRuHKOMbK182znPJj5tQn/eLh/1kWpkB9QiGLB+Ymz6AwY
	xHlpTWFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22K-00000006nqc-41uj;
	Mon, 14 Dec 2026 09:08:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22F-00000006nm2-2Jes
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AA3843E2F;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3B61F01812;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=zJaTKqnQyjFQk/9efbQgJdgILz3IO0q1Ewneb0QzfXo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c25XKoH+bWhWIVMtf8JMVv7JSnJxO6pD0n0fQo1TZUnOq3IDMOeSMGwgh/NR6BNbe
	 IoO+OKKiI07LIMUnyfmiimH+BQNwVIX1G4I0DOwsDGdbVYGT0oWZGc65es++mym4mg
	 8f4DV3U3gmM03bDo10JP1LBLVUKPy/ih+U7UWprhjE2ZxM6F51teFJaRsm2pS3CZVb
	 9ZwuNOY2iry2q5Yk1VCkDCDb7vorQEgOIamVlubRIOJiTeolud+taX7R55RRsQ6r5F
	 AqLl24pJiXdOXX53u63AHCZvigqeo3SCMdHrx7fPBN3QKlFY8Z+t2IakGhBEGd4o+b
	 kfeqp5VjkWSbQ==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Vignesh Raghavendra <vigneshr@ti.com>, 
	linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>, 
	linux-mtd@lists.infradead.org, Richard Weinberger <richard@nod.at>
Subject: Re: [PATCH] mtd: spear_smi: initialize the wait queue before
 requesting the IRQ
Message-ID: <20261214-spry-horse-of-opportunity-e8cbd0@quoll>
References: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 22:37:01 +0800, Yuanfu Xie wrote:
> devm_request_irq() starts the interrupt before cmd_complete is
> initialized, so a pending SMI interrupt left by the bootloader runs
> spear_smi_int_handler() and wakes an all-zero wait queue.  Initialize
> the mutex, wait queue and hardware before requesting the IRQ.
> 
> Fixes: f18dbbb1bfe0 ("mtd: ST SPEAr: Add SMI driver for serial NOR flash")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on an x86_64 v7.3 KASAN+LOCKDEP guest with a synthetic SMI device
> (MMIO page + virtual IRQ) and the unmodified driver built out-of-tree:
> a pending SMI interrupt in the probe window crashed 3/3; this patch
> completed the same probe 2/2 with no report.
> 
> Crash signature observed in the window (full log in the private report):
> 
>   BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>   Read of size 8 at addr 0000000000000000 by task swapper/1/0
>   __wake_up_common+0x62/0x110
>   __wake_up+0x36/0x60
>   spear_smi_int_handler+0x6e/0x80 [spear_smi]
>   Kernel panic - not syncing: Fatal exception in interrupt
>  drivers/mtd/devices/spear_smi.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
