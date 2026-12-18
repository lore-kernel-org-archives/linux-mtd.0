Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945C1606A33E
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DSoXBqoc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghC928Du
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bv2eVLIWT5cVUJ4encHw3RElEgZVbeuweheV30YmW0A=; b=DSoXBqoc+BScEFIWCQEsjiwcF3
	b4Vb1g5eRouVslH3n3esWqrbV647O/hZyZZssod+J/wyCHUMGMTs90detxYmAmpL9Z22LeOYxMlm0
	qP/gzzNJz2BGzrUPNTC8GlThqalvGFBIgd+hdAAyFe9TeHOj9GWIH5+JickkOSkOexLguY4Qs0C/b
	EV8mQNYL5WVVOZhsm0Q2k4g4xa6hTXunzXaqU/jxYXfOa6K/bjz4A9nREcZe5IGKuv3RJpoyytJNP
	GgLc7ukytihNqWtbCf5x34/58zO8/CVp2W+AZxgLhBEo1n0GbRXOhFYGGt5DF4xPZWZXkT9uD1+jp
	mmLxWQBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMUJ-00000000ux6-1Osk;
	Fri, 18 Dec 2026 01:10:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMUI-00000000uwk-3JUZ
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 01:10:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C13242B21;
	Fri, 18 Dec 2026 01:10:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1BDD1F000D9;
	Fri, 18 Dec 2026 01:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556222;
	bh=A6xBIPJGXqnxrdDOP22iamK95ydaQN0pS5ll5pz5ltQ=;
	h=From:To:Cc:Subject:Date;
	b=ghC928Duc2+8qseGSPmd5DebEZgG9TFZcxI0EDIyRQ3fx3JDGgX/pNegceaKcl4LX
	 cJ/0pPy8dzaEIB+wIobTbWzuzCHroUHdFNFzfEEWj4LHsCOrZM3viva8cm5uRetQJu
	 TQuBV0iTcH60FoM/0u6d73MHS2ItDL2RT6B/v8QA2W457bOkvrecLpwXwX6MzUyM6H
	 0OotouoTHh67Pon+id+0LCK5HwUKfrZRBtjO1FH933ApjfI3zUQWzvDzuqU8TD8wYk
	 AR6jOY8pT141lbCHtFYHknkrzxbDFLMr60DVbZ9kuCLDcygvEJ1bJ962ELdrWU2vF3
	 chMlgOwWrLULQ==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: don't flush the wbuf in jffs2_add_physical_node_ref()
Date: Thu, 17 Dec 2026 20:10:20 -0500
Message-ID: <20261218011020.1676930-1-sashal@kernel.org>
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

On NAND and other write-buffered flash, a failed program of the last
page of an erase block can crash the kernel when a dirent or inode node
that has just been written ends 1 to 3 bytes before the end of the
block and the block has no dirty space. A dirent with a name length
that is not a multiple of 4, the inode node of a symlink or device
node, or a data node can end there. With summaries enabled, only a
block whose summary has been disabled fills up that far.

jffs2_flash_writev() keeps the last bytes of such a node in the wbuf,
because the wbuf is not full. jffs2_add_physical_node_ref() then links
the node into the node list of its inode, sees that the block is full
and has no dirty space, and flushes the wbuf with padding. When that
write fails, jffs2_wbuf_recover() copies the nodes of the page to a new
block and updates the in-core structures that point to them. The new
node is not among them yet: the caller stores it in f->metadata, the
fragtree or the dirent list only after jffs2_add_physical_node_ref()
has returned. jffs2_incore_replace_raw() does not find it and hits
BUG_ON(!frag) or BUG():

  jffs2: jffs2_flush_wbuf(): Write failed with -5
  jffs2: Recovery of wbuf succeeded to 00fa0000
  kernel BUG at fs/jffs2/wbuf.c:219!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:__jffs2_flush_wbuf+0x2c41/0x2d80
  Call Trace:
   <TASK>
   jffs2_flush_wbuf_pad+0x52/0x80
   jffs2_add_physical_node_ref+0x1ee/0x5a0
   jffs2_write_dirent+0x97d/0xe10
   jffs2_do_link+0x3a7/0x730
   jffs2_link+0x1e7/0x3f0
   vfs_link+0x3fd/0x5b0
   filename_linkat+0x1a9/0x430
   __se_sys_linkat+0x5b/0x260
   do_syscall_64+0x15d/0x480
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

When the recovery gets through, as for an xattr datum node, whose
pointer it updates through xd->node, jffs2_add_physical_node_ref() goes
on as decided before the flush. It adds the block to clean_list,
although the recovery has already put it on bad_used_list or
erase_pending_list, and it clears c->nextblock, which by then names the
block that holds the recovered nodes, so that block is left on no list.
With CONFIG_DEBUG_LIST, after this has happened to a block on
bad_used_list, the next refile to that list triggers a list_add
corruption warning.

Don't flush there. While the wbuf still holds the end of the block,
leave the block as c->nextblock, as is already done for a full block
with dirty space. The next jffs2_do_reserve_space() flushes the wbuf
and files the block before it hands out more space. Every other flush
runs under alloc_sem, and the writers link their node in core before
they drop it; the flushes in jffs2_flash_writev() run before the node
being written is added to the block at all. As for any partly filled
wbuf page, the last page of such a block is now written at the next
flush of the wbuf, for example at the next space reservation, at sync
or at unmount.

Found while reviewing a fix for a report from slockdep.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jffs2/nodemgmt.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/fs/jffs2/nodemgmt.c b/fs/jffs2/nodemgmt.c
index 3fb9f9807b665..dd0fff01ab486 100644
--- a/fs/jffs2/nodemgmt.c
+++ b/fs/jffs2/nodemgmt.c
@@ -536,18 +536,17 @@ struct jffs2_raw_node_ref *jffs2_add_physical_node_ref(struct jffs2_sb_info *c,
 
 	new = jffs2_link_node_ref(c, jeb, ofs, len, ic);
 
-	if (!jeb->free_size && !jeb->dirty_size && !ISDIRTY(jeb->wasted_size)) {
-		/* If it lives on the dirty_list, jffs2_reserve_space will put it there */
+	/*
+	 * A full block with dirty space, or with its last page still in the
+	 * wbuf, stays nextblock: jffs2_do_reserve_space() flushes the wbuf and
+	 * files the block. Flushing here could start wbuf recovery before the
+	 * caller has linked the new node in core.
+	 */
+	if (!jeb->free_size && !jeb->dirty_size && !ISDIRTY(jeb->wasted_size) &&
+	    !jffs2_wbuf_dirty(c)) {
 		jffs2_dbg(1, "Adding full erase block at 0x%08x to clean_list (free 0x%08x, dirty 0x%08x, used 0x%08x\n",
 			  jeb->offset, jeb->free_size, jeb->dirty_size,
 			  jeb->used_size);
-		if (jffs2_wbuf_dirty(c)) {
-			/* Flush the last write in the block if it's outstanding */
-			spin_unlock(&c->erase_completion_lock);
-			jffs2_flush_wbuf_pad(c);
-			spin_lock(&c->erase_completion_lock);
-		}
-
 		list_add_tail(&jeb->list, &c->clean_list);
 		c->nextblock = NULL;
 	}
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
