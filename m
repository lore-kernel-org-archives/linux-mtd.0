Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88043606A687
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0sqseyHe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwO0cn69
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UCsYGIYcQ+rGCsUOu9z0CmKdTTlRQqXVOITN3rpo+cM=; b=0sqseyHeJ1tGUF3Ao6rNC5voVe
	nPEGI0C0dQ5Jzxe44VthNS8u2hs624ivkVe/0GXnNANID1Elr1bRz0FlFnyQFV78k8e7u4/t5S2sh
	kPrB4XWLzbl66G1PNkz9PgwXIBEADcRg8FXRknKYFRMfpwHYzy+JD1MCuEGlfSqpDCrX7xcA4UMPE
	H0eGxpY6iv58ysXRXdKk3b+n43n8N1WB/lajX3My0PJuTyJxn+mZC8CWD4mB4sGIOOTq2+P0QFRoa
	XrfFA1IdEUpOjOaZjgG4kExinecER2inUv2hLA3l/q/WiRXNC7JcGARJcZGHmDRENcXWDx9FsYNNH
	7vUmJDnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMUB-00000000usT-3ytT;
	Fri, 18 Dec 2026 01:10:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMU9-00000000urX-3T8a
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 01:10:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E4470613AB;
	Fri, 18 Dec 2026 01:10:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0501F000D9;
	Fri, 18 Dec 2026 01:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556212;
	bh=dOlflvct+aMR+o+0n+69NVtMHnouRBpsNTmwFV5+q94=;
	h=From:To:Cc:Subject:Date;
	b=BwO0cn69VCN9Td0LiR/ObC1AKzv5fYvKqLahOVqL9zBFmLHlsQsXHX5ohTHFgoAQ5
	 zZ58BJz2xOZCiVXilhOFtWPkatvChRhI7erfozL/aHfqOyH+am6zVotcbqyHKCCNMf
	 cvEzTbxQk0SgUxsSUq2vk3FpG5jw8F6c4LUom5G8Je+gJgFDaWjNnEGVrV8NKZIPhR
	 omzjUENOjQZ/n8IrarOX9YHQAW4yN57orfqomyj1n7r11XbP0axNyeuPmcjI4qpZF/
	 WIkSzdIee771Oo4ESRMU1gfToTwnk1kr1CuCwTOUz66CBJq1u0kbGnM4dmOjH5ukNh
	 9AiVlT6mWdM8g==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH v3 1/2] jffs2: don't sleep under erase_completion_lock in jffs2_wbuf_recover()
Date: Thu, 17 Dec 2026 20:10:10 -0500
Message-ID: <20261218011011.1668102-1-sashal@kernel.org>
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
The state check that follows uses the ic->state value from the last
look at the node, the one that settled whether a reference was needed,
so that an inode that becomes INO_STATE_PRESENT while ic->nodes is
walked cannot pass that check without its in-core node being updated.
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
Changes in v3:
- Use the ic->state value read in the loop condition for the
  strange-state check. v2 read it again after the walk of ic->nodes, so
  an inode whose read finished in between skipped the in-core update and
  passed the check (review feedback).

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

v2: https://lore.kernel.org/all/20261217130401.2741020-1-sashal@kernel.org/
v1: https://lore.kernel.org/all/20261216155407.897943-1-sashal@kernel.org/

 fs/jffs2/wbuf.c | 62 +++++++++++++++++++++++++++++++++----------------
 1 file changed, 42 insertions(+), 20 deletions(-)

diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index 3b7803c75d582..aad4d46995cbb 100644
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
@@ -465,12 +466,31 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		struct jffs2_inode_cache *ic;
 		struct jffs2_raw_node_ref *new_ref;
 		struct jffs2_raw_node_ref **adjust_ref = NULL;
-		struct jffs2_inode_info *f = NULL;
+		uint16_t state;
 
 		jffs2_dbg(1, "Refiling block of %08x at %08x(%d) to %08x\n",
 			  rawlen, ref_offset(raw), ref_flags(raw), ofs);
 
-		ic = jffs2_raw_ref_to_ic(raw);
+		/* Getting the inode can sleep; look at the node again after it */
+		while ((ic = jffs2_raw_ref_to_ic(raw)) &&
+		       ic->class == RAWNODE_CLASS_INODE_CACHE &&
+		       (state = ic->state) == INO_STATE_PRESENT &&
+		       !ref_obsolete(raw) && (!f || f->inocache != ic)) {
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
@@ -498,17 +518,10 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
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
@@ -516,10 +529,10 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 				   which we can get away with without upsetting readers. */
 				adjust_ref = jffs2_incore_replace_raw(c, f, raw,
 								      (void *)(buf?:c->wbuf) + (ref_offset(raw) - start));
-			} else if (unlikely(ic->state != INO_STATE_PRESENT &&
-					    ic->state != INO_STATE_CHECKEDABSENT &&
-					    ic->state != INO_STATE_GC)) {
-				JFFS2_ERROR("Inode #%u is in strange state %d!\n", ic->ino, ic->state);
+			} else if (unlikely(state != INO_STATE_PRESENT &&
+					    state != INO_STATE_CHECKEDABSENT &&
+					    state != INO_STATE_GC)) {
+				JFFS2_ERROR("Inode #%u is in strange state %d!\n", ic->ino, state);
 				BUG();
 			}
 		}
@@ -530,8 +543,6 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			BUG_ON(*adjust_ref != raw);
 			*adjust_ref = new_ref;
 		}
-		if (f)
-			jffs2_gc_release_inode(c, f);
 
 		if (!ref_obsolete(raw)) {
 			jeb->dirty_size += rawlen;
@@ -544,6 +555,11 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		ofs += rawlen;
 	}
 
+	/*
+	 * Set this only now: a dirty wbuf is what keeps the old block off
+	 * the erase lists while the lock is dropped above.
+	 */
+	c->wbuf_len = wbuf_len;
 	kfree(buf);
 
 	/* Fix up the original jeb now it's on the bad_list */
@@ -555,6 +571,9 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		jffs2_garbage_collect_trigger(c);
 	}
 
+	if (!c->wbuf_len)
+		jffs2_refile_wbuf_blocks(c);
+
 	jffs2_dbg_acct_sanity_check_nolock(c, jeb);
 	jffs2_dbg_acct_paranoia_check_nolock(c, jeb);
 
@@ -563,6 +582,9 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 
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
