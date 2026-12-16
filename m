Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA809606A68E
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 21:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SF4zVnkx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ldHeHM+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XY97LPigsux0CdNxoQt2GpvNo6+bWPfEU8QgA7BbHMg=; b=SF4zVnkxiNz+wQP4y8tZvn/rMe
	xqEtngr2L+TktDkyIe9QNFvGj7QQ8OTVAVAqWc8dW9PQzet29BEB94WdHlTJAmkv+IrsktpUWKwEq
	HoRb9NznXpm0BoknY1pgdTvrrl3VQ5iuyGyqTfEEg8kNGmDVIEVBT3gLbK92OpMKdHcE9MJ3VRJ9A
	qOn8QVhOoPj8MCBTxsKCy3JeArOZHGhuBHQk4JSt31ky7XUaYP+y5z8mVSwDVeC3NptK0pqxtbR07
	e88Rp4Wai6ltQqWY+lGRNCjey5ZndavaWm/FJ49wEyJfb0zi/irKMW6hd4ENpPL07hUE2XnNgtFCM
	fDrcUvWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwml-0000000FFey-1kpn;
	Wed, 16 Dec 2026 21:43:43 +0000
Received: from out-120.mta0.migadu.com ([2001:41d0:1004:224b::78] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwmg-0000000FFeC-1jRG
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 21:43:41 +0000
X-Envelope-To: linux-mtd@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=/WojulPdjdoBIolshvC0PZDb9eLzZ+4yeBSbmd/5v7E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797457414; v=1; x=1798062214;
 b=ldHeHM+9sn/tuNZcYfkN7PkUEpwACMibZ72bwbPa+z69IUTEyhdosaQPBBsH6qyEqmnQxSjp
 aZYY/OZ1DV435cF2iM9iM4oVyjFQKvFz81XN8Zj1wSOGow+ZfbbRWJY9Ap2Zmp2x0QLbKuDolJE
 6ryn2nVcSD+UmTR2L2qv0oik=
X-Envelope-To: linux-mtd@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 13b9c5dbc90e522b;
	Wed, 16 Dec 2026 21:43:34 +0000
X-Mizu-Trace-ID: 13b9c5dbc90e522b
X-Migadu-Flow: FLOW_OUT
Message-ID: <0db52940-bf94-4f39-8876-6d0eb1943138@linux.dev>
Date: Wed, 16 Dec 2026 22:43:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] jffs2: skip inode cache deletion when xattr refs are
 present
To: Tristan Madani <tristmd@gmail.com>, David Woodhouse
 <dwmw2@infradead.org>, Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>, linux-mtd@lists.infradead.org,
 stable@vger.kernel.org, syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
References: <20261206203746.3410073-1-tristmd@gmail.com>
Content-Language: en-US
From: Haris Iqbal <haris.iqbal@linux.dev>
In-Reply-To: <20261206203746.3410073-1-tristmd@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_134339_412164_CAFD638F 
X-CRM114-Status: GOOD (  26.11  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/6/26 21:37, Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
> 
> jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
> entry still has xattr references.  This can happen during unmount:
> generic_shutdown_super() calls evict_inodes() before put_super(), but
> jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
> only clears xrefs when pino_nlink == 0.  For inodes with nlink > 0
> at unmount time, xrefs survive past eviction, and the subsequent
> jffs2_del_ino_cache() hits the BUG_ON.

Nit: jffs2_do_clear_inode() only calls jffs2_del_ino_cache() when the
inode cache has no nodes left, like the root inode of a freshly erased
filesystem. Files with xattrs and their own nodes unmount fine, so it
may be worth naming that condition here

> 
> Rather than freeing the xattr ref slabs at this point (which would leave
> dangling raw_node_refs reachable by GC), skip the inode cache deletion
> entirely when xrefs are still attached.  The inode cache and its xrefs
> are then torn down together by jffs2_free_ino_caches() during
> jffs2_put_super().
> 
> Add a jffs2_ic_has_xrefs() helper that checks ic->xref when
> CONFIG_JFFS2_FS_XATTR is enabled, so the check compiles cleanly in
> both xattr and non-xattr configurations.
> 
> Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
> Suggested-by: Richard Weinberger <richard@nod.at>
> Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version. 5)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

Tested in a QEMU/KVM x86_64 guest, on the ubifs next branch (7.2.0-rc6) 
with this patch applied, using the syzbot steps on 128 KiB / 4 KiB 
mtdram (setxattr on the root of a freshly erased fs, then umount):
the BUG_ON is gone. A remount and the mtd-utils fs-tests, with no KASAN 
or lockdep reports.

Tested-by: Md Haris Iqbal <haris.iqbal@linux.dev>
Reviewed-by: Md Haris Iqbal <haris.iqbal@linux.dev>

> ---
> Changes in v5:
> - Instead of freeing xattr ref slabs (which leaves dangling raw_node_refs
>    for GC), skip the inode cache deletion when xrefs are still attached
>    and let jffs2_free_ino_caches() tear down both at unmount.  This avoids
>    both the stale raw_node_ref issue and the sleeping-after-state-change
>    race identified in v4 review (Richard Weinberger).
> 
> Changes in v4:
> - Move jffs2_xattr_free_inode() call from jffs2_del_ino_cache() (which
>    can be called under spinlock) to jffs2_do_clear_inode() (which holds
>    only the inode mutex), avoiding sleeping-in-atomic (Richard Weinberger).
> - Use Haris Iqbal approach of placing the call just before
>    jffs2_del_ino_cache() inside the nodes-exhausted check (Haris Iqbal).
> - Dropped patches 1/3 and 3/3 from the original series; this v4 is a
>    standalone single patch replacing the entire series.
> 
> Changes in v3:
> - Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
>    WARN still triggered syzbot).
> 
> Changes in v2:
> - Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).
>   fs/jffs2/readinode.c | 17 ++++++++++++++++-
>   1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
> index 1caabff9dc910..5516779270255 100644
> --- a/fs/jffs2/readinode.c
> +++ b/fs/jffs2/readinode.c
> @@ -1410,6 +1410,20 @@ int jffs2_do_crccheck_inode(struct jffs2_sb_info *c, struct jffs2_inode_cache *i
>   	return ret;
>   }
>   
> +/*
> + * xrefs point to their inode cache and GC reaches them via the raw node
> + * refs, so an inode cache with xrefs has to stay until
> + * jffs2_free_ino_caches() tears down both.
> + */
> +static bool jffs2_ic_has_xrefs(struct jffs2_inode_cache *ic)
> +{
> +#ifdef CONFIG_JFFS2_FS_XATTR
> +	return ic->xref;
> +#else
> +	return false;
> +#endif
> +}
> +
>   void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
>   {
>   	struct jffs2_full_dirent *fd, *fds;
> @@ -1439,7 +1453,8 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
>   
>   	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
>   		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
> -		if (f->inocache->nodes == (void *)f->inocache)
> +		if (f->inocache->nodes == (void *)f->inocache &&
> +		    !jffs2_ic_has_xrefs(f->inocache))
>   			jffs2_del_ino_cache(c, f->inocache);
>   	}
>   


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
