Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A316D606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AN3IOTPF;
	dkim=fail reason="signature verification failed" header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=B/8svaDu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=VVn+zC+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:References:
	In-Reply-To:Message-ID:Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Q5mtY7SMWAoSotcZLU9ZvaRqXwUHYL6jT2YthCDE+jg=; b=AN3IOTPFa6iJFCfqw8B4P0tf6L
	MIiw1GbfNUfAwNNu/m5jOSHVMSPnyp4a+QgyOcryEC2e1oeK8AgOQytTSHQLn+uLv2mMjN7/cYvyE
	UHUXqW2rxCD6k7yFSue6BiSguW2C6/ap3qekk1Ewjm6hKuLZ1APmP1D+imTDZxaydA6SWbuPDdyJX
	k5eMmHwSwSpHFh72xNHEN/tSSGAOoucb+L/UlnE9iXn7C0SA7BsgFW6zYxC/zgYb+/NfrHhfi2tGU
	JcNvMc08KETvwkv4VBrKBB0+bBn1/V59QDxmU+sAGCQkpplEbOnzi5bRYMxEPw4qij/XDh08681hO
	YogE1g5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqaJ-0000000CgiP-2TgD;
	Wed, 02 Dec 2026 20:05:47 +0000
Received: from calculus.sigma-star.at ([188.245.196.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqaH-0000000Cgi5-069J
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:05:46 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796241931; bh=x4gaJL/JMylWMiBZo7h9PW2
	3sjJB4GB/uF11FEkcHU4=; b=B/8svaDugFjp51QGvlRgQhtyg1KkkopJ28r6n43fmU+bjLxhYg
	pPw6692G2lwkAr9aB76Fel1uF4Nt9rerT+CQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796241931; bh=x4gaJL/JMylWMiBZo7h9PW2
	3sjJB4GB/uF11FEkcHU4=; b=VVn+zC+M6czA/5nA64gftxWI7jRTv9w2NQOPswr7gf9czoBtEI
	Dew+Yw0Xm6qXwDRTqKGhI4flVYXior5XzG/T/FDYMoVreJ/xZbFxYJ8c3i/cyuLkF0exN0jKy1i
	eohVF4tO7WSYpSTuAdjj90O/j5Fu2i/HRUB5d+1W64/QT96muK/6nGQEocztmKLhagGGVZWNaAy
	R/CmbxUuGUOSoBdAkJSnSYMRNBZo9Q8iH8cR/N04NaPFE7kpN/BHjWLaUhkhP+tiObEdZ+1wP4a
	gUpR3xlJo/ILBSF9BdPcVFbN93XWQaIpN2EdoPNG/+KWUKBLunqueS/k73J3tOoXEpg==;
From: "Richard Weinberger" <richard@nod.at>
To: "Tristan Madani" <tristmd@gmail.com>
Cc: "David Woodhouse" <dwmw2@infradead.org>, "Haris Iqbal"
 <haris.iqbal@linux.dev>, "KaiGai Kohei" <kaigai@ak.jp.nec.com>,
 <linux-mtd@lists.infradead.org>, <stable@vger.kernel.org>,
 <syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com>,
 <sashiko-reviews@lists.linux.dev>
Subject: =?us-ascii?Q?AW:_[PATCH_v4]_jffs2:_free_xattr_refs_before_deletin?=
 =?us-ascii?Q?g_inode_cache_in_jffs2=5Fdo=5Fclear=5Finode?=
Message-ID: <mx6k2gpp.df426abd-d6ba-4ca1-8715-001a9cc0d9dd@nod.at>
In-Reply-To: <20261202180549.4103211-1-tristan@talencesecurity.com>
References: <20261202142230.2786265-1-tristmd@gmail.com>
 <20261202180549.4103211-1-tristan@talencesecurity.com>
Date: Wed, 2 Dec 2026 20:05:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_120545_235770_EBD5C9C6 
X-CRM114-Status: UNSURE (   6.43  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Wed, Dec 2, 2026, 19:06 schrieb Tristan Madani <tristmd@gmail.com>:
> Richard,
> 
> Your helper function is a nicer approach.
> 
> I went through the same analysis after sashiko flagged v4 and reached
> the same conclusion: jffs2_xattr_free_inode() frees the slab objects
> immediately without obsoleting the raw_node_refs, so using it at
> runtime (outside put_super) leaves stale pointers for GC to follow.
> Skipping the deletion and letting jffs2_free_ino_caches() clean up at
> unmount is the right fix.
> 
> Reviewed-by: Tristan Madani <tristan@talencesecurity.com>

Feel free to take my suggestion and send it as v5. :-)

Thanks,
//richard

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
