Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F55606A32F
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 13:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IlQ3Nxvm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Biq14lcx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PAxPyehN8lYfODRJ3z3aceAQpTjqhAAaybaSV/z8Mxw=; b=IlQ3NxvmqjcokQf0VAICEVzcKi
	vKhFNENP/OOSdYBKtsnvfEEo10hIZQ2oKOtatY0R07H2T8INXS7dALWn5Ik9kNVHriJVGBy430k/V
	WkrZZDrok7eZqSiCrEzH068w2cGaJaxB8Z9rIMRYWhr8csSb8V0OAvBfa8sed023s918Xfw0Mrah5
	BSAQwVSbyEf+9SG1IjqcgmlLCYOkejidIuwEnjsOi9qrFgO8LU+6vQs+y8iDbIWkmA0EziL/T9P76
	oHVsArgdRGujSG3AeGOnOosgR50TSYy1pwFfn+fEc3hxSKCdX/Qbq+0C91CQ9TpTBIVOyQLUzmrRm
	rx5dqfSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQI-00000004rov-1aQo;
	Sat, 19 Dec 2026 13:24:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQE-00000004ro6-0Zu1
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 13:24:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86E14613A9;
	Sat, 19 Dec 2026 13:24:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCCF61F000D9;
	Sat, 19 Dec 2026 13:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686665;
	bh=nr+zo6zqI3+1Mz9JauDF4YudhMSrDaqAIp8y/ReFyds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Biq14lcxKTn4KWTrDfdPB0Mx8WAmYwfiQQu4WiZFlOYoGMv4BU30avNyX8dtq5vB/
	 MWG2yWomXVWRa+f2bjfbuKVyA7UpOuN16VrYCJPQAHf4JZEDe8SWmaPvBA/kr+5gn4
	 sc6KDPrpapIMaEx6L3r9jZFalGCqWN9Iq9gCH55TroufeFG5k/gXiKtuEGUNC5cXuY
	 5bLJQoCmditDyOrFhv1+Dd0f0ZvoUrFkm2epGoFyxRs2xNaNZ6YdQA3kmBF7fCAf1G
	 dcdgD/RHrDJhpHJiEBsnXQQM1LNyYtaEqKpIGPbrc7qT4kwriPsfnvrt41SJgr2CA2
	 2jhclXe9b3x2Q==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH 3/4] jffs2: don't get or wait for inodes in jffs2_wbuf_recover()
Date: Sat, 19 Dec 2026 08:24:20 -0500
Message-ID: <20261219132421.2526174-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219132421.2526174-1-sashal@kernel.org>
References: <20261219132421.2526174-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

jffs2_wbuf_recover() runs with alloc_sem and wbuf_sem held and takes a
reference to each in-core inode whose node it moves. Getting the inode
can read it from flash, which takes wbuf_sem again, or wait for an inode
whose reader or eviction waits for wbuf_sem or xattr_sem. Dropping the
last reference, for a deleted inode or for a new inode whose creation
failed meanwhile, evicts it under wbuf_sem and takes its f->sem, which
ranks before wbuf_sem. Here the recovery waits for the wbuf_sem it holds:

  INFO: task dd:19588 blocked for more than 30 seconds.
   jffs2_flash_read+0x66/0x360
   jffs2_do_read_inode_internal+0xccf/0x6280
   jffs2_iget+0x158/0x9b0
   jffs2_gc_fetch_inode+0xb0/0x200
   __jffs2_flush_wbuf+0x1493/0x2f80
   jffs2_flash_writev+0x53d/0x1170
  INFO: task dd:19588 <reader> blocked on an rw-semaphore likely owned by task dd:19588 <writer>

Look the inode up with find_inode_nowait() and take no reference. The
match callback returns with i_lock held, which keeps an inode that is
not already being freed from being evicted until its in-core node is
updated. An inode being evicted is skipped if it is still linked; for a
deleted one the recovery takes f->sem with mutex_trylock() or waits for
the eviction to finish.

Found while reviewing a fix for a report from slockdep.

Fixes: 9bfeb691e75b ("[JFFS2] Switch to using an array of jffs2_raw_node_refs instead of a list.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Applies on top of v3 of the jffs2 write-buffer recovery series:
https://lore.kernel.org/all/20261218011011.1668102-1-sashal@kernel.org/

 fs/jffs2/wbuf.c | 117 ++++++++++++++++++++++++++----------------------
 1 file changed, 63 insertions(+), 54 deletions(-)

diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index 5dde626eb507c..b9409be0c04bf 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -226,36 +226,43 @@ static struct jffs2_raw_node_ref **jffs2_incore_replace_raw(struct jffs2_sb_info
 	return NULL;
 }
 
-static int jffs2_match_creating(struct inode *inode, u64 ino, void *data)
-{
-	if (inode->i_ino != ino)
-		return 0;
-
-	guard(spinlock)(&inode->i_lock);
-	if ((inode_state_read(inode) & (I_CREATING | I_FREEING | I_WILL_FREE)) !=
-	    I_CREATING)
-		return 0;
-	__iget(inode);
-	return 1;
-}
+struct jffs2_wbuf_match {
+	struct jffs2_inode_cache *ic;
+	bool locked;
+	bool busy;
+};
 
 /*
- * A new inode stays I_CREATING until d_instantiate_new(), but its metadata
- * node can be in the wbuf before that. iget() fails for it, and waiting for
- * I_NEW to clear could deadlock: the creator may be this task, or it may be
- * waiting for the alloc_sem we hold.
+ * find_inode_nowait() callback of jffs2_wbuf_recover(), which must not
+ * instantiate an inode (that reads it from the flash under wbuf_sem), wait
+ * for one (that task may need wbuf_sem), or drop a reference to one (that
+ * may evict it under wbuf_sem). It returns 1 with i_lock held instead,
+ * which keeps an inode that is not being freed from being evicted. That
+ * includes an inode that is still I_NEW, either being created or read in.
+ * The eviction of a linked inode frees its in-core nodes without looking
+ * at them; for a deleted one, f->sem keeps jffs2_do_clear_inode() out.
  */
-static struct jffs2_inode_info *jffs2_wbuf_fetch_inode(struct jffs2_sb_info *c,
-						       u32 ino, int unlinked)
+static int jffs2_wbuf_match_inode(struct inode *inode, u64 ino, void *data)
 {
-	struct inode *inode;
+	struct jffs2_wbuf_match *m = data;
 
-	inode = find_inode_nowait(OFNI_BS_2SFFJ(c), ino, jffs2_match_creating,
-				  NULL);
-	if (inode)
-		return JFFS2_INODE_INFO(inode);
+	if (inode->i_ino != ino)
+		return 0;
 
-	return jffs2_gc_fetch_inode(c, ino, unlinked);
+	spin_lock(&inode->i_lock);
+	if (inode_state_read(inode) & (I_FREEING | I_WILL_FREE)) {
+		if (m->ic->pino_nlink) {
+			spin_unlock(&inode->i_lock);
+			return 0;
+		}
+		if (!mutex_trylock(&JFFS2_INODE_INFO(inode)->sem)) {
+			spin_unlock(&inode->i_lock);
+			m->busy = true;
+			return -1;
+		}
+		m->locked = true;
+	}
+	return 1;
 }
 
 /*
@@ -271,6 +278,7 @@ static void jffs2_wbuf_wait_clear(struct jffs2_sb_info *c,
 		sleep_on_spinunlock(&c->inocache_wq, &c->inocache_lock);
 	else
 		spin_unlock(&c->inocache_lock);
+	cond_resched();
 	spin_lock(&c->erase_completion_lock);
 }
 
@@ -324,7 +332,6 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 {
 	struct jffs2_eraseblock *jeb, *new_jeb;
 	struct jffs2_raw_node_ref *raw, *next, *first_raw = NULL;
-	struct jffs2_inode_info *f = NULL;
 	size_t retlen;
 	int ret;
 	int nr_refile = 0;
@@ -518,38 +525,31 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		struct jffs2_inode_cache *ic;
 		struct jffs2_raw_node_ref *new_ref = NULL;
 		struct jffs2_raw_node_ref **adjust_ref = NULL;
+		struct jffs2_inode_info *f = NULL;
+		struct inode *inode = NULL;
+		struct jffs2_wbuf_match m = {};
 		uint16_t state;
 
 		jffs2_dbg(1, "Refiling block of %08x at %08x(%d) to %08x\n",
 			  rawlen, ref_offset(raw), ref_flags(raw), ofs);
 
-		/* Getting the inode can sleep; look at the node again after it */
 retry:
-		while ((ic = jffs2_raw_ref_to_ic(raw)) &&
-		       ic->class == RAWNODE_CLASS_INODE_CACHE &&
-		       (state = ic->state) == INO_STATE_PRESENT &&
-		       !ref_obsolete(raw) && (!f || f->inocache != ic)) {
-			uint32_t ino = ic->ino;
-			int unlinked = !ic->pino_nlink;
-
-			spin_unlock(&c->erase_completion_lock);
-			if (f)
-				jffs2_gc_release_inode(c, f);
-			f = jffs2_wbuf_fetch_inode(c, ino, unlinked);
-			if (IS_ERR(f)) {
-				/* Should never happen; it _must_ be present */
-				JFFS2_ERROR("Failed to iget() ino #%u, err %ld\n",
-					    ino, PTR_ERR(f));
-				BUG();
+		ic = jffs2_raw_ref_to_ic(raw);
+		if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE) {
+			state = ic->state;
+			if (state == INO_STATE_PRESENT && !ref_obsolete(raw)) {
+				m = (struct jffs2_wbuf_match){ .ic = ic };
+				inode = find_inode_nowait(OFNI_BS_2SFFJ(c), ic->ino,
+							  jffs2_wbuf_match_inode, &m);
+				if (m.busy) {
+					jffs2_wbuf_wait_clear(c, ic);
+					goto retry;
+				}
+			} else if (state == INO_STATE_CLEARING && !ic->pino_nlink &&
+				   !ref_obsolete(raw)) {
+				jffs2_wbuf_wait_clear(c, ic);
+				goto retry;
 			}
-			spin_lock(&c->erase_completion_lock);
-		}
-
-		if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE &&
-		    state == INO_STATE_CLEARING && !ic->pino_nlink &&
-		    !ref_obsolete(raw)) {
-			jffs2_wbuf_wait_clear(c, ic);
-			goto retry;
 		}
 
 		/* Ick. This XATTR mess should be fixed shortly... */
@@ -567,6 +567,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			ic = NULL;
 		} else if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE) {
 			struct jffs2_raw_node_ref **p = &ic->nodes;
+			bool same = false;
 
 			/*
 			 * Link the new node before the old one goes: an
@@ -585,7 +586,13 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 				p = &((*p)->next_in_ino);
 			}
 
-			if (f && f->inocache == ic && !ref_obsolete(raw)) {
+			if (inode) {
+				f = JFFS2_INODE_INFO(inode);
+				spin_lock(&c->inocache_lock);
+				same = f->inocache == ic && ic->state == INO_STATE_PRESENT;
+				spin_unlock(&c->inocache_lock);
+			}
+			if (same) {
 				/* If it's an in-core inode, then we have to adjust any
 				   full_dirent or full_dnode structure to point to the
 				   new version instead of the old */
@@ -612,6 +619,11 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			BUG_ON(*adjust_ref != raw);
 			*adjust_ref = new_ref;
 		}
+		if (inode) {
+			if (m.locked)
+				mutex_unlock(&f->sem);
+			spin_unlock(&inode->i_lock);
+		}
 
 		if (!ref_obsolete(raw)) {
 			jeb->dirty_size += rawlen;
@@ -651,9 +663,6 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 
 	spin_unlock(&c->erase_completion_lock);
 
-	if (f)
-		jffs2_gc_release_inode(c, f);
-
 	jffs2_dbg(1, "wbuf recovery completed OK. wbuf_ofs 0x%08x, len 0x%x\n",
 		  c->wbuf_ofs, c->wbuf_len);
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
