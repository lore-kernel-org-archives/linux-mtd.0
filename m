Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9A5606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 20 Dec 2026 20:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jGA9ZTYQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4F7n39v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q0wc9BImZowVmwu5wkhMbuXry3egyQrsov57bKn5aME=; b=jGA9ZTYQS4VkjGW/nk6nobx0JA
	NYB10qOgI5PXN5lXEvIIu3uyRnMNsYjJwyvspZH/l3mu/+kuVLRi6hOzhB6YZf+T2kMGwhSM5+K0d
	iuf+BoFbKifQphQN1EY10fWp3tKcvJWZwsOnTBYRfNTbIUf0ueDrwcohgUh9NVgYAHngRSE5exUfP
	D3yJlEVApX6dPXMVEFDCHvQ4M06K/md8T40TGm/i9KQd1lq3QmNtLLRe1m/Zdkso4o123XbEudOa5
	BoeKqZPLF1gc2XrJU9sOYTREm0RWIv0UIq3DRd/9Fryam7HU4KCV6Pn17tjo/jFVF30zD0L4QLNl2
	hHmYGeAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfNI4-00000006lvq-1jUL;
	Sun, 20 Dec 2026 20:13:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfNI2-00000006lvP-3XEc
	for linux-mtd@lists.infradead.org;
	Sun, 20 Dec 2026 20:13:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1CAA260E0A;
	Sun, 20 Dec 2026 20:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B0F1F000D9;
	Sun, 20 Dec 2026 20:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797633;
	bh=yWtXAUbpVFXqKRVQsZKHd2jBwJlhBOOb7mCELlawy+U=;
	h=From:To:Cc:Subject:Date;
	b=R4F7n39viHMxlP+RfzcCH1raglHWraUNzCAYRlF+M7NpfKGxTnukqLTqaex46g+Q0
	 wKGjDZ4nOvjBCQQBGk8Oqae4n0r5qrjffr8Se1y4ABXyb/a7RgJ1fEn5YWhT/46ltw
	 Hz7i+5HP7tflabOicSRjzD5q9BVcPqa6YAM+yCQnBHaRUsPsjYSgSYWKmuUKuZpu78
	 +7dNauATMUJwlcxjFtGdQgLLdeFTMvHW60t/Al3hoorigWq8+n2G+F6t5lbkiRzqWI
	 yt40S7tsWvP28Ow7mMimDD/MXwOZCH9K5uB5/37LJJcYt3tw4geAtsLfZ9XXE1L7w9
	 zWn6liAMN5wAg==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org
Subject: [PATCH] jffs2: keep xattr node lists intact in jffs2_wbuf_recover()
Date: Sun, 20 Dec 2026 15:13:52 -0500
Message-ID: <20261220201352.892096-1-sashal@kernel.org>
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

With CONFIG_JFFS2_FS_XATTR on NAND or other write-buffered flash, a
failed page write while xattr nodes sit in the write buffer can corrupt
the in-core node lists of those xattrs. A later getxattr, removexattr,
garbage collection pass, erase or failed write can then crash following
the broken list. If the buffer holds both the xref node that set an
xattr and the one that removed it, the recovery itself can hit a
BUG_ON().

jffs2_wbuf_recover() treats the moved xattr datum or xattr ref node as
the only node of its object: it links the copy with no owner and makes
it the head. The list then ends in NULL instead of at its owner and
loses the older nodes behind it. The node to be moved is not always the
head either: removexattr links a delete marker in front of the xref node
that setxattr wrote.

Put the copy in the old node's place in the list instead.

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000001: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:load_xattr_datum+0x101/0x990
  Call Trace:
   do_jffs2_getxattr+0x1a5/0x3b0
   __vfs_getxattr+0x325/0x360
   vfs_getxattr+0xd0/0x160
   __x64_sys_getxattr+0x13f/0x180

Found while reviewing a fix for a report from slockdep.

Fixes: 9bfeb691e75b ("[JFFS2] Switch to using an array of jffs2_raw_node_refs instead of a list.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Applies on top of my jffs2_wbuf_recover() series [1] and its v3 base [2].
On plain mainline only context differs; patch -p1 applies it with fuzz.
[1] https://lore.kernel.org/all/20261219132421.2526174-1-sashal@kernel.org/
[2] https://lore.kernel.org/all/20261218011011.1668102-1-sashal@kernel.org/

 fs/jffs2/wbuf.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/fs/jffs2/wbuf.c b/fs/jffs2/wbuf.c
index fd4bdbec4f270..30024558d0156 100644
--- a/fs/jffs2/wbuf.c
+++ b/fs/jffs2/wbuf.c
@@ -525,6 +525,7 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		struct jffs2_inode_cache *ic;
 		struct jffs2_raw_node_ref *new_ref = NULL;
 		struct jffs2_raw_node_ref **adjust_ref = NULL;
+		struct jffs2_raw_node_ref *xattr_next = NULL;
 		struct jffs2_inode_info *f = NULL;
 		struct inode *inode = NULL;
 		struct jffs2_wbuf_match m = {};
@@ -552,17 +553,12 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 			}
 		}
 
-		/* Ick. This XATTR mess should be fixed shortly... */
-		if (ic && ic->class == RAWNODE_CLASS_XATTR_DATUM) {
-			struct jffs2_xattr_datum *xd = (void *)ic;
-			BUG_ON(xd->node != raw);
-			adjust_ref = &xd->node;
-			raw->next_in_ino = NULL;
-			ic = NULL;
-		} else if (ic && ic->class == RAWNODE_CLASS_XATTR_REF) {
-			struct jffs2_xattr_datum *xr = (void *)ic;
-			BUG_ON(xr->node != raw);
-			adjust_ref = &xr->node;
+		if (ic && (ic->class == RAWNODE_CLASS_XATTR_DATUM ||
+			   ic->class == RAWNODE_CLASS_XATTR_REF)) {
+			adjust_ref = &ic->nodes;
+			while (*adjust_ref != raw)
+				adjust_ref = &(*adjust_ref)->next_in_ino;
+			xattr_next = raw->next_in_ino;
 			raw->next_in_ino = NULL;
 			ic = NULL;
 		} else if (ic && ic->class == RAWNODE_CLASS_INODE_CACHE) {
@@ -616,6 +612,8 @@ static void jffs2_wbuf_recover(struct jffs2_sb_info *c)
 		if (!new_ref)
 			new_ref = jffs2_link_node_ref(c, new_jeb, ofs | ref_flags(raw), rawlen, ic);
 
+		if (xattr_next)
+			new_ref->next_in_ino = xattr_next;
 		if (adjust_ref) {
 			BUG_ON(*adjust_ref != raw);
 			*adjust_ref = new_ref;
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
