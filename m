Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D40606A329
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rscgy0Tw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqIzIiYy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QHxNWQQWT24P1qVS3JWTw/gZaxymSvYcK3o6LbF7u5o=; b=Rscgy0TwWNQl8pkZKled+cC1HB
	+X1DUiIANSgFegm4XUg7jezvBF57zen+ubZUNJoFk2/7H9kvEHgQT1O6K60L37nHJD5gkW9bQIhYI
	8EIxdU224HZGpJKF6iiLNYaiS+FcpIV2ICdT3iupjGubDz3vplevDpEOZxLaR+9pnNu+QbmimmXyY
	fQlMabNShEob9K0jkTbsRdPOg+hIthxuPvZ3kIHLPeHMXdYtK8hbnp5vviNQojBqviD2XkUET5SGT
	MoV5CWGmmC8HzsxjAbaY8+9uim7zoMj9fv7JRd+ePxdJrxcXtJ38TmAeZVSL1fKQuDeIfrcKA//3h
	TmM63mHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9R-0000000GpGz-3zcV;
	Thu, 17 Dec 2026 13:04:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9Q-0000000GpGX-08ba
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 13:04:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7142C62435;
	Thu, 17 Dec 2026 13:04:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD39D1F00936;
	Thu, 17 Dec 2026 13:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512643;
	bh=fCYBh+rix8rZBWLUoxQNeBDyKOvROa4b+bqIrIAIITs=;
	h=From:To:Cc:Subject:Date;
	b=jqIzIiYydvjgaYrG24GMTdy8M8UROa5kwSKRpqmQiiixFHu+sahsbQQNoSVR1XaEt
	 Xw4T5xLHSmpbOUcGYgIuYnQgHne3/z++UlVLPHI2knPhHD0vl52/yE4MgmQ5xbD/21
	 qrZdFUrbI+iwf/gA4aNbeyuxn9MEGzrG7OmBwGEc/EQNUscI+sy1CaHcUYUthifqoV
	 hBqkzw90kPYvXZiSBALrIfo7wsOZyM+wk57SGfIzw6yu+FuZ6eai53+M6xU5L8AEU7
	 5t6m4i+nDD54vL01C2R+AK23zn8hFFI4lpnrP486pjTV0rcx19OqopR9nc0KSXjYvL
	 nOyYmPi4PwG+g==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH v2 1/2] jffs2: don't sleep under erase_completion_lock in jffs2_wbuf_recover()
Date: Thu, 17 Dec 2026 08:04:00 -0500
Message-ID: <20261217130401.2741020-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write on jffs2 over NAND or other write-buffered flash that hits a
failed page program can end up sleeping in a spinlock. When the
write-buffer flush fails, jffs2_wbuf_recover() moves the nodes from the
buffer to a new eraseblock, and for every node of an in-core inode it
calls jffs2_gc_fetch_inode() and jffs2_gc_release_inode() with
c->erase_completion_lock held. Those are iget_locked() or ilookup() and
iput(), which can sleep:

  BUG: sleeping function called from invalid context at fs/inode.c:1478
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 273, name: dd
  preempt_count: 1, expected: 0
  RCU nest depth: 0, expected: 0
  locks held by dd/273: 6, on CPU#0:
   #0: ffff8880098c4450 (sb_writers#10){.+.+}-{0:0}, at: vfs_write+0x185/0xa20
   #1: ffff88800e4d3860 (&sb->s_type->i_mutex_key#16){+.+.}-{4:4}, at: generic_file_write_iter+0x7d/0x260
   #2: ffff8880060ee130 (&c->alloc_sem){+.+.}-{4:4}, at: jffs2_reserve_space+0x82/0xa80
   #3: ffff88800e4d36c0 (&f->sem){+.+.}-{4:4}, at: jffs2_write_inode_range+0x18d/0xbb0
   #4: ffff8880060ee4b8 (&c->wbuf_sem){++++}-{4:4}, at: jffs2_flash_writev+0x91/0x1170
   #5: ffff8880060ee288 (&c->erase_completion_lock){+.+.}-{3:3}, at: __jffs2_flush_wbuf+0x1309/0x2cc0
  Call Trace:
   <TASK>
   dump_stack_lvl+0x54/0x70
   __might_resched+0x339/0x490
   iget_locked+0x79/0x560
   jffs2_iget+0x24/0x9b0
   jffs2_gc_fetch_inode+0xb0/0x200
   __jffs2_flush_wbuf+0x159a/0x2cc0
   jffs2_flash_writev+0x53d/0x1170
   jffs2_write_dnode+0x381/0xc40
   jffs2_write_inode_range+0x5a3/0xbb0
   jffs2_write_end+0x442/0x9c0
   generic_perform_write+0x421/0x5b0
   generic_file_write_iter+0x9c/0x260
   vfs_write+0x745/0xa20
   ksys_write+0xba/0x180
   do_syscall_64+0x15d/0x480
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

It can also hang. ilookup(), which is used for unlinked inodes, waits
for an inode that is being freed, and the eviction of an unlinked inode
marks its nodes obsolete in jffs2_mark_node_obsolete(), which spins on
erase_completion_lock. If the reference dropped by
jffs2_gc_release_inode() is the last one, the recovering task runs that
eviction itself and spins on the lock it holds.

Take the inode reference with the lock dropped and look at the node
again once the lock is retaken, as the inode may have changed state in
between. Update the in-core node only through the reference taken for
its inode, since ic->state can change without erase_completion_lock.
Keep the reference while the following nodes belong to the same inode,
and drop the last one after the lock is released.

While the lock is dropped, other tasks can mark the remaining nodes of
the failed block obsolete. If that empties the block,
jffs2_mark_node_obsolete() puts it on erasable_pending_wbuf_list while
the write buffer is dirty, but on the erase lists otherwise, where the
garbage collector could erase it and free the node refs being walked.
The recovery can leave an empty write buffer, so set c->wbuf_len only
after all the refs have been moved. Any other block emptied meanwhile
waits on erasable_pending_wbuf_list until a successful flush refiles it.
When the recovery leaves the write buffer empty, refile those blocks at
its end, as such a flush would.

Found with slockdep.

Fixes: 9bfeb691e75b ("[JFFS2] Switch to using an array of jffs2_raw_node_refs instead of a list.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes in v2:
- Decide the in-core update on the inode reference held instead of a
  second read of ic->state. The state can become INO_STATE_PRESENT after
  the first read, and v1 then passed a NULL or stale inode to
  jffs2_incore_replace_raw() (review feedback).
- Refile the blocks on erasable_pending_wbuf_list when the recovery
  leaves the write buffer empty. With the deferred c->wbuf_len store,
  blocks emptied while the lock was dropped could stay there (review
  feedback).
- The iget() and final iput() under wbuf_sem, and the BUG() for an inode
  in INO_STATE_READING or INO_STATE_CLEARING, are older than this patch
  and are left for separate changes.

v1: https://lore.kernel.org/all/20261216155407.897943-1-sashal@kernel.org/

 fs/jffs2/wbuf.c | 53 ++++++++++++++++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 16 deletions(-)

diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index 3b7803c75d582..7ada419603f0c 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -276,11 +276,12 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 {
 	struct jffs2_eraseblock *jeb, *new_jeb;
 	struct jffs2_raw_node_ref *raw, *next, *first_raw = NULL;
+	struct jffs2_inode_info *f = NULL;
 	size_t retlen;
 	int ret;
 	int nr_refile = 0;
 	unsigned char *buf;
-	uint32_t start, end, ofs, len;
+	uint32_t start, end, ofs, len, wbuf_len;
 
 	jeb = &c->blocks[c->wbuf_ofs / c->sector_size];
 
@@ -441,9 +442,9 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		}
 		pr_notice("Recovery of wbuf succeeded to %08x\n", ofs);
 
-		c->wbuf_len = (end - start) - towrite;
+		wbuf_len = (end - start) - towrite;
 		c->wbuf_ofs = ofs + towrite;
-		memmove(c->wbuf, rewrite_buf + towrite, c->wbuf_len);
+		memmove(c->wbuf, rewrite_buf + towrite, wbuf_len);
 		/* Don't muck about with c->wbuf_inodes. False positives are harmless. */
 	} else {
 		/* OK, now we're left with the dregs in whichever buffer we're using */
@@ -453,7 +454,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			memmove(c->wbuf, c->wbuf + (start - c->wbuf_ofs), end - start);
 		}
 		c->wbuf_ofs = ofs;
-		c->wbuf_len = end - start;
+		wbuf_len = end - start;
 	}
 
 	/* Now sort out the jffs2_raw_node_refs, moving them from the old to the next block */
@@ -465,12 +466,30 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		struct jffs2_inode_cache *ic;
 		struct jffs2_raw_node_ref *new_ref;
 		struct jffs2_raw_node_ref **adjust_ref = NULL;
-		struct jffs2_inode_info *f = NULL;
 
 		jffs2_dbg(1, "Refiling block of %08x at %08x(%d) to %08x\n",
 			  rawlen, ref_offset(raw), ref_flags(raw), ofs);
 
-		ic = jffs2_raw_ref_to_ic(raw);
+		/* Getting the inode can sleep; look at the node again after it */
+		while ((ic = jffs2_raw_ref_to_ic(raw)) &&
+		       ic->class == RAWNODE_CLASS_INODE_CACHE &&
+		       ic->state == INO_STATE_PRESENT && !ref_obsolete(raw) &&
+		       (!f || f->inocache != ic)) {
+			uint32_t ino = ic->ino;
+			int unlinked = !ic->pino_nlink;
+
+			spin_unlock(&c->erase_completion_lock);
+			if (f)
+				jffs2_gc_release_inode(c, f);
+			f = jffs2_gc_fetch_inode(c, ino, unlinked);
+			if (IS_ERR(f)) {
+				/* Should never happen; it _must_ be present */
+				JFFS2_ERROR("Failed to iget() ino #%u, err %ld\n",
+					    ino, PTR_ERR(f));
+				BUG();
+			}
+			spin_lock(&c->erase_completion_lock);
+		}
 
 		/* Ick. This XATTR mess should be fixed shortly... */
 		if (ic && ic->class == RAWNODE_CLASS_XATTR_DATUM) {
@@ -498,17 +517,10 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 				p = &((*p)->next_in_ino);
 			}
 
-			if (ic->state == INO_STATE_PRESENT && !ref_obsolete(raw)) {
+			if (f && f->inocache == ic && !ref_obsolete(raw)) {
 				/* If it's an in-core inode, then we have to adjust any
 				   full_dirent or full_dnode structure to point to the
 				   new version instead of the old */
-				f = jffs2_gc_fetch_inode(c, ic->ino, !ic->pino_nlink);
-				if (IS_ERR(f)) {
-					/* Should never happen; it _must_ be present */
-					JFFS2_ERROR("Failed to iget() ino #%u, err %ld\n",
-						    ic->ino, PTR_ERR(f));
-					BUG();
-				}
 				/* We don't lock f->sem. There's a number of ways we could
 				   end up in here with it already being locked, and nobody's
 				   going to modify it on us anyway because we hold the
@@ -530,8 +542,6 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			BUG_ON(*adjust_ref != raw);
 			*adjust_ref = new_ref;
 		}
-		if (f)
-			jffs2_gc_release_inode(c, f);
 
 		if (!ref_obsolete(raw)) {
 			jeb->dirty_size += rawlen;
@@ -544,6 +554,11 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		ofs += rawlen;
 	}
 
+	/*
+	 * Set this only now: a dirty wbuf is what keeps the old block off
+	 * the erase lists while the lock is dropped above.
+	 */
+	c->wbuf_len = wbuf_len;
 	kfree(buf);
 
 	/* Fix up the original jeb now it's on the bad_list */
@@ -555,6 +570,9 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		jffs2_garbage_collect_trigger(c);
 	}
 
+	if (!c->wbuf_len)
+		jffs2_refile_wbuf_blocks(c);
+
 	jffs2_dbg_acct_sanity_check_nolock(c, jeb);
 	jffs2_dbg_acct_paranoia_check_nolock(c, jeb);
 
@@ -563,6 +581,9 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 
 	spin_unlock(&c->erase_completion_lock);
 
+	if (f)
+		jffs2_gc_release_inode(c, f);
+
 	jffs2_dbg(1, "wbuf recovery completed OK. wbuf_ofs 0x%08x, len 0x%x\n",
 		  c->wbuf_ofs, c->wbuf_len);
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
