Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B45606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 16:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=424tbBHh;
	dkim=fail reason="signature verification failed" header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=xS4b1Gy2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=NW0bFNgX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:References:
	In-Reply-To:Message-ID:Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=m/DqdZwcOZvyVC/sK80SDF/OKjOmQAuVQk9d2V4vzBY=; b=424tbBHhaO6jKFnyzqoiH/pZ7J
	6VdP9h4d+LaXrLPVA/mTDGnr7YPkpE0MRMm/f1u2olCP2Y9NlZrns2zveh1H50TdSLvH7K2QInnyD
	13OKAyOMzH3V2oZRtvPdN3pdATxncSoQVbhXkAgitBU8E8boTTo99qfxbUKw2N0T8Gm/c9pXglr5M
	gvJNJZk6f28GMYjVHTcNFJPYXPW5v2QmjGCNcGhRJ/SZSFCNNLtYclqkoE3lfq0zkK3ZuukV0a2hT
	0daEAG9yY6XJEtE3ux60TE1gRZxzKzBeKdJh44Pb5QiCUGd9zm9ioxdYkE/rb5gTIO32/XKbNy+06
	3XtmubRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnYs-0000000CHYa-3Otk;
	Wed, 02 Dec 2026 16:52:06 +0000
Received: from calculus.sigma-star.at ([188.245.196.96])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnYo-0000000CHXN-1Xvg
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 16:52:04 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796230278; bh=ymzazevqnRXnD2MrFYnkbrC
	Ed4y2xFp78x+KZHsE0v4=; b=xS4b1Gy2Rwg/p45EQQFS8MJAui1qMIyGVhFqEbzAazQm1CVPtN
	S1+aqgk/oHqveI3b6ynPNSyEpZ4liBnRI2CA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796230278; bh=ymzazevqnRXnD2MrFYnkbrC
	Ed4y2xFp78x+KZHsE0v4=; b=NW0bFNgXilsD/EBf+a7JzJOTbkBDnTzlHB1mdWw8vmnwNTiXE0
	fRVQ/8UtqE2ARtWFnvt+wB13jw/p4Yvn09uwvAj/LlStWVaLIAhSdeoJzkX3tSYBtNOPonD8G0U
	McgncD/BakcVmIFqGe9l3FUOWgt0R7kh9km2uyNHkTcNfmeiZqMsAZ1goU8GLzkVxCp74lfZ3PB
	R6CnUkhtaRspq8dXLJy6jO7yad1TTh4Jqbmj8/K4JCDY/IvyC6rg9z8xmVhsG6cpApaDitTp5Vl
	BfNVPUuzthc1mO4PCObmbwM1UYrQmDApXh0pp8dd3/2XOWL3gGvzDiQVhUBHFIR3OFw==;
From: "Richard Weinberger" <richard@nod.at>
To: <sashiko-reviews@lists.linux.dev>, "Tristan Madani" <tristmd@gmail.com>,
 "David Woodhouse" <dwmw2@infradead.org>
Cc: "Haris Iqbal" <haris.iqbal@linux.dev>, "KaiGai Kohei"
 <kaigai@ak.jp.nec.com>, <linux-mtd@lists.infradead.org>, "Tristan Madani"
 <tristan@talencesecurity.com>,
 <syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com>
Subject: =?us-ascii?Q?AW:_[PATCH_v4]_jffs2:_free_xattr_refs_before_deletin?=
 =?us-ascii?Q?g_inode_cache_in_jffs2=5Fdo=5Fclear=5Finode?=
Message-ID: <mx6d4p9q.05e3190c-c914-4031-85d1-52c00da9a2c6@nod.at>
In-Reply-To: <sashiko-outbox-246013@kernel.org>
References: <20261202142230.2786265-1-tristmd@gmail.com>
 <sashiko-outbox-246013@kernel.org>
Date: Wed, 2 Dec 2026 16:51:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_085202_806639_9149ED6E 
X-CRM114-Status: GOOD (  23.55  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Wed, Dec 2, 2026, 15:54 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] jffs2: slab use-after-free and double-free via
>   jffs2_xattr_free_inode()
> - [Medium] jffs2: race in jffs2_do_clear_inode() sleeping before
>   jffs2_del_ino_cache()
> --
> 
> commit f0babf6847b43591c83eb9e29c15e43ea415f4c6
> Author: Tristan Madani <tristan@talencesecurity.com>
> 
> jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inode
> 
> This commit calls jffs2_xattr_free_inode() before jffs2_del_ino_cache() in
> jffs2_do_clear_inode() to clear any remaining xattr references on the
> inode cache entry before deleting it.
> 
> > diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
> > index 1caabff9dc910..9ff780e5f65f1 100644
> > --- a/fs/jffs2/readinode.c
> > +++ b/fs/jffs2/readinode.c
> > @@ -1439,8 +1439,10 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
> >  
> >  	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
> >  		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
> > -		if (f->inocache->nodes == (void *)f->inocache)
> > +		if (f->inocache->nodes == (void *)f->inocache) {
> > +			jffs2_xattr_free_inode(c, f->inocache);
> >  			jffs2_del_ino_cache(c, f->inocache);
> > +		}
> >  	}
> >  
> >  	mutex_unlock(&f->sem);
> 
> [Severity: High]
> Does calling jffs2_xattr_free_inode() here cause a use-after-free and
> double free of struct jffs2_xattr_ref and struct jffs2_xattr_datum?
> 
> Each on-flash xattr node is tracked by a physical jffs2_raw_node_ref in
> c->blocks whose next_in_ino list terminates directly at the
> jffs2_xattr_ref or jffs2_xattr_datum object:
> 
> fs/jffs2/nodelist.h:jffs2_raw_ref_to_ic() {
> 	while(raw->next_in_ino)
> 		raw = raw->next_in_ino;
> 
> 	/* NB. This can be a jffs2_xattr_datum or jffs2_xattr_ref and
> 	   not actually a jffs2_inode_cache. Check ->class */
> 	return ((struct jffs2_inode_cache *)raw);
> }
> 
> jffs2_xattr_free_inode() is an unmount teardown helper that immediately
> frees ref and xd back to their slab caches without unlinking or obsoleting
> their raw_node_ref chains in c->blocks.  In the normal unmount path,
> jffs2_free_ino_caches() runs right before jffs2_free_raw_node_refs()
> bulk-frees the raw_node_ref arrays.
> 
> When jffs2_do_clear_inode() runs earlier (for example during runtime
> eviction after jffs2_iget() fails and obsoletes an inode's dnodes while
> pino_nlink > 0, or during unmount before jffs2_put_super() flushes the
> write buffer), the physical raw_node_ref entries for the xattrs remain
> live in c->blocks.  Later calls to jffs2_raw_ref_to_ic() during garbage
> collection (jffs2_garbage_collect_pass()), eraseblock cleanup
> (jffs2_remove_node_refs_from_ino_list()), or write-buffer recovery will
> follow raw->next_in_ino into the freed xattr_ref and xattr_datum objects
> (and dereference the freed inocache via ref->ic) and free them a second
> time via jffs2_release_xattr_ref() and jffs2_release_xattr_datum().
> 
> [Severity: Medium]
> Can sleeping in jffs2_xattr_free_inode() after setting the inocache state
> to INO_STATE_CHECKEDABSENT also allow a concurrent reader to claim the
> same f->inocache before jffs2_del_ino_cache() unlinks it?
> 
> jffs2_set_inocache_state() sets f->inocache->state to
> INO_STATE_CHECKEDABSENT, wakes c->inocache_wq, and drops c->inocache_lock
> while f->inocache is still linked in c->inocache_list.  When
> jffs2_do_clear_inode() is reached via iget_failed(), the VFS inode has
> already been unhashed, so another thread calling jffs2_iget() for the same
> inode number is not serialized by the VFS inode cache:
> 
> CPU0                              CPU1
> jffs2_do_clear_inode()
>   jffs2_set_inocache_state(...,
>     INO_STATE_CHECKEDABSENT)
>   jffs2_xattr_free_inode()
>     down_write(&c->xattr_sem)
>       [blocks]
>                                   jffs2_iget()
>                                     jffs2_do_read_inode()
>                                       f->inocache = jffs2_get_ino_cache()
>                                       /* sees INO_STATE_CHECKEDABSENT */
>                                       f->inocache->state = INO_STATE_READING
>                                     /* fails as nodes == inocache */
>                                     iget_failed()
>                                       ...
>                                         jffs2_do_clear_inode()
>                                           jffs2_xattr_free_inode()
>                                           jffs2_del_ino_cache()
>                                             jffs2_free_inode_cache()
>   jffs2_del_ino_cache()
>     jffs2_free_inode_cache()  <-- use-after-free / double free
> 
> Both threads end up running jffs2_xattr_free_inode() and
> jffs2_del_ino_cache() on the same inocache entry.

I fear sashiko is right.

How about something like that?
diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc91..551677927025 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1410,6 +1410,20 @@ int jffs2_do_crccheck_inode(struct jffs2_sb_info *c, struct jffs2_inode_cache *i
 	return ret;
 }
 
+/*
+ * xrefs point to their inode cache and GC reaches them via the raw node
+ * refs, so an inode cache with xrefs has to stay until
+ * jffs2_free_ino_caches() tears down both.
+ */
+static bool jffs2_ic_has_xrefs(struct jffs2_inode_cache *ic)
+{
+#ifdef CONFIG_JFFS2_FS_XATTR
+	return ic->xref;
+#else
+	return false;
+#endif
+}
+
 void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
 {
 	struct jffs2_full_dirent *fd, *fds;
@@ -1439,7 +1453,8 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
 
 	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
 		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
-		if (f->inocache->nodes == (void *)f->inocache)
+		if (f->inocache->nodes == (void *)f->inocache &&
+		    !jffs2_ic_has_xrefs(f->inocache))
 			jffs2_del_ino_cache(c, f->inocache);
 	}

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
