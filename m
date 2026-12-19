Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FD4606A332
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vh75YQ1Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDueX6YJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xyZxwogZ1c8kR1OetLf4GklzEIOu59Wy+jsquy+Up6A=; b=Vh75YQ1QmM1cfOv03KK8dVJFAq
	RD872Myz9c4bgbklPfkA+2B6RH3FnkvGJcO8NBgkaNdou9AIJ3Z5r0NaEKCXV/toV6uzMNjf2SCCs
	8kBXmLAiVX1ejwDKf4TtjS6d4qeDiur5JVov9Rdt3CiNDXbor5nyMmqG5SyT7VmWMQRgA2MoP+I0T
	FpkJqebaLbsFk9bWUuksD/CDCegfOhnwDr0DI2EIgr1OOmoheQiY/cpTA67AwfkO0z8PCXFXio/Ek
	cwBve+JqA9xCloFDz9FzsVHZwKsO38sQn2A9a68C1SVZONG8yelNrfYFNitmmGvOEWzwBiPE6ag6i
	/i2t06UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQI-00000004rop-0n8w;
	Sat, 19 Dec 2026 13:24:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuQD-00000004rnz-33o7
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 13:24:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D53AD61349;
	Sat, 19 Dec 2026 13:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2DC1F000DA;
	Sat, 19 Dec 2026 13:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686664;
	bh=fC91KshkWJ4o9lpvlEKwwpKytk3mjOkFOvFdpIilJyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDueX6YJ2CoNx+m2mk0on35Mo2dkKz0o9X7Wyw9SzdFZ0G+VpTjCDKbjdKJRnEB/o
	 PKHe5AgsLCKAtJ3j5KMx1MVQc8tC8hawSdDA9bR6EMQFhghgs3aGo9mo0zsDTRtJ28
	 naEbJvggBjWl0OkKf6ZSTk3HCCTUlzPaO9H+FyLs0WH+9ZV786CIghQjf6d7kNh8KZ
	 jg4bqpr3mQHLVHXpDty7rcGnByZIqMKIEWlgUT6PeXAM9QKEQADUUN5jcEeIWju+Lz
	 SfA/LbzBGzHQ9LIUflOenY+evsMqC6kJruJhULavpDICAxvxHG3MMR/3yU+vHuzJhO
	 rBqygk0co2hEA==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH 2/4] jffs2: don't BUG() in jffs2_wbuf_recover() for an inode being evicted
Date: Sat, 19 Dec 2026 08:24:19 -0500
Message-ID: <20261219132421.2526174-2-sashal@kernel.org>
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

A failed write-buffer flush crashes the kernel when the buffer holds a
node of an inode that is being evicted, for instance by drop_caches:

  jffs2: jffs2_flush_wbuf(): Write failed with -5
  jffs2: error: (5213) jffs2_wbuf_recover: Inode #3 is in strange state 6!
  kernel BUG at fs/jffs2/wbuf.c:568!
  RIP: 0010:__jffs2_flush_wbuf+0x2f62/0x2f80
   jffs2_flash_writev+0x53d/0x1170
   jffs2_write_dnode+0x381/0xc40
   jffs2_write_inode_range+0x5a3/0xbb0
   jffs2_write_end+0x442/0x9c0

jffs2_do_clear_inode() keeps the inode in INO_STATE_CLEARING while it
frees the in-core nodes, and the recovery BUG()s on that state.

If the inode is still linked, move the node as for an inode that is not
in core. Link the new node before unlinking the old one, because
jffs2_do_clear_inode() frees the inode cache when it finds the node list
empty. If the inode was deleted, its eviction marks its nodes obsolete
through in-core nodes that still point to the old refs, so wait for the
eviction to finish and look at the node again.

Found while reviewing a fix for a report from slockdep.

Fixes: 9bfeb691e75b ("[JFFS2] Switch to using an array of jffs2_raw_node_refs instead of a list.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Applies on top of v3 of the jffs2 write-buffer recovery series:
https://lore.kernel.org/all/20261218011011.1668102-1-sashal@kernel.org/

 fs/jffs2/wbuf.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index 2f4a01bf195da..5dde626eb507c 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -258,6 +258,22 @@ static struct jffs2_inode_info *jffs2_wbuf_fetch_inode(struct jffs2_sb_info *c,
 	return jffs2_gc_fetch_inode(c, ino, unlinked);
 }
 
+/*
+ * The eviction of a deleted inode marks its nodes obsolete through its
+ * in-core nodes, which still point to the old refs. Let it finish.
+ */
+static void jffs2_wbuf_wait_clear(struct jffs2_sb_info *c,
+				  struct jffs2_inode_cache *ic)
+{
+	spin_unlock(&c->erase_completion_lock);
+	spin_lock(&c->inocache_lock);
+	if (ic->state == INO_STATE_CLEARING)
+		sleep_on_spinunlock(&c->inocache_wq, &c->inocache_lock);
+	else
+		spin_unlock(&c->inocache_lock);
+	spin_lock(&c->erase_completion_lock);
+}
+
 #ifdef CONFIG_JFFS2_FS_WBUF_VERIFY
 static int jffs2_verify_write(struct jffs2_sb_info *c, unsigned char *buf,
 			      uint32_t ofs)
@@ -500,7 +516,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 	for (raw = first_raw; raw != jeb->last_node; raw = ref_next(raw)) {
 		uint32_t rawlen = ref_totlen(c, jeb, raw);
 		struct jffs2_inode_cache *ic;
-		struct jffs2_raw_node_ref *new_ref;
+		struct jffs2_raw_node_ref *new_ref = NULL;
 		struct jffs2_raw_node_ref **adjust_ref = NULL;
 		uint16_t state;
 
@@ -508,6 +524,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			  rawlen, ref_offset(raw), ref_flags(raw), ofs);
 
 		/* Getting the inode can sleep; look at the node again after it */
+retry:
 		while ((ic = jffs2_raw_ref_to_ic(raw)) &&
 		       ic->class == RAWNODE_CLASS_INODE_CACHE &&
 		       (state = ic->state) == INO_STATE_PRESENT &&
@@ -528,6 +545,13 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			spin_lock(&c->erase_completion_lock);
 		}
 
+		if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE &&
+		    state == INO_STATE_CLEARING && !ic->pino_nlink &&
+		    !ref_obsolete(raw)) {
+			jffs2_wbuf_wait_clear(c, ic);
+			goto retry;
+		}
+
 		/* Ick. This XATTR mess should be fixed shortly... */
 		if (ic && ic->class == RAWNODE_CLASS_XATTR_DATUM) {
 			struct jffs2_xattr_datum *xd = (void *)ic;
@@ -544,6 +568,13 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		} else if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE) {
 			struct jffs2_raw_node_ref **p = &ic->nodes;
 
+			/*
+			 * Link the new node before the old one goes: an
+			 * eviction running meanwhile frees the inode cache in
+			 * jffs2_do_clear_inode() if it finds the list empty.
+			 */
+			new_ref = jffs2_link_node_ref(c, new_jeb, ofs | ref_flags(raw), rawlen, ic);
+
 			/* Remove the old node from the per-inode list */
 			while (*p && *p != (void *)ic) {
 				if (*p == raw) {
@@ -567,13 +598,15 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 								      (void *)(buf?:c->wbuf) + (ref_offset(raw) - start));
 			} else if (unlikely(state != INO_STATE_PRESENT &&
 					    state != INO_STATE_CHECKEDABSENT &&
+					    state != INO_STATE_CLEARING &&
 					    state != INO_STATE_GC)) {
 				JFFS2_ERROR("Inode #%u is in strange state %d!\n", ic->ino, state);
 				BUG();
 			}
 		}
 
-		new_ref = jffs2_link_node_ref(c, new_jeb, ofs | ref_flags(raw), rawlen, ic);
+		if (!new_ref)
+			new_ref = jffs2_link_node_ref(c, new_jeb, ofs | ref_flags(raw), rawlen, ic);
 
 		if (adjust_ref) {
 			BUG_ON(*adjust_ref != raw);
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
