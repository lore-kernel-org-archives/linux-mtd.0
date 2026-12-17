Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0FE606A320
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 02:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f8wuUG3t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEla6STX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aKYK3i5ccRcTUv7G7ad5I0cnfg4g1PwRw5NcKTIkhGE=; b=f8wuUG3tWFBkEeY7YNSZE6lKu1
	/FXqEjzCwbKc1AJLKQ/ukE+MD3ipybVFb6kCjH1PI7e2cXeiGKaSRWPHZAMWxlicsb239dHhqAUOr
	ao8fbtoNx61PVUUZfaxdKrlYBEMfgjZ/aHiBgHXBNPvjZq4x7mCn8YB4qlu7Dn/bCROwt5qGl7ESw
	QUZaWkYKDnJ/FHsnYX1UMvIkamm/Odpu6NGaqUu0/XC3QRdAyQ3ABHeKaaTAmzTrXAANNQgMLa3Ic
	LiVFCGJe2DCWlbRwHK7/1b6KPGNlQ1bpekZd0ggwLk3N86aBMtZBf1CtQnAs4EtUIrVe+nAgzdREz
	XmCtxRPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1R4-0000000FaG1-00pS;
	Thu, 17 Dec 2026 02:41:38 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1R1-0000000FaFB-2gbX
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 02:41:37 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-49412eb1474so103807f8f.3
        for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 18:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475293; x=1798080093; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouYf79D9nUbEFDJPmmFvlCPoxcChkkgddbdcGPuO8TY=;
        b=OEla6STXQUPa2ChM55arCaYVlj/0BxdcH6QWmlndOGV2lsppVZnbhLxwogUKYUlcPy
         CH38Nza/hS51gflz2DRokld3yh8zIxkMLUKzWxyz96MqTCIViVTPMsSeG2nqmXEI5P7I
         ckKSRhfhFcPTeE0eFnT0Drnyun2a1YWDRXVa5ApZ4i06D34w7gD304ZcUt+eMCOxeCHS
         Hjr+WFFbraPCe/f2EU8y7Rj6YJ733FgUVFjvO3j7ll5XCGU5NUyEChJvnsIDL60aDEjC
         hg7r/VpD1mKaKCQhRhtlE5bzhpaVJ5Ky1dyAZn3zft4RTCYzubW9dDezqAW9E3LmKhTR
         5/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475293; x=1798080093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouYf79D9nUbEFDJPmmFvlCPoxcChkkgddbdcGPuO8TY=;
        b=QXtU3yCLpCm0acbasmZ1XfSSIdkzFg7TJG4KVCO9JYgjzqVjq7tBhRVvcpM4rnF7Z9
         I1gW8ko7bnfkK0u79Z/mVnQh01IXQDnWri81l6YM+hNkfKyMd8EYw0LpAYYGyS5pFkmw
         ICtdYCVVnkiGJg7wMhdA2eg0QoldrOUqEsXbxm87q6ENFUxCAXGxJyVCkaF4pKVaZIUL
         rQa1NlZBT4dwIecG41kCvAN5p8ceh5z6tZn7IolbOg5iYjEuleGNslZ5sSBVA8wS9dNh
         bT/tJayC4h85hwFxEDPo0XoF8AR2dS6jMpIu59TLtx1pyEkBVfOQ9Rx8GAG+60JUAElA
         WjIw==
X-Forwarded-Encrypted: i=1; AL+hErHs1ebDyAPefm8b2HEJl5/gvADMwzjcHcJXtxSovgqLzk7W1ObZSjRlJV89j2OqsOvG5D3O8rZFGlk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHzIkHp51plN7cKa9vbWlHELbY6oxGsn7zlx5WxCSGE7qTIOLGD
	f0CYbJuufY3cQ1zfrC2SJt41SJXhIWWts77d8lOHXT7xmiG4pGMnaTg=
X-Gm-Gg: AZFdTZcfvbvMwbDkeydURuzM6k1QW7tGnMl7bc+d8OBEz0nKEINDWqUMUpDmG71Ypd3
	XHtu3MI7keh1OatE/WpAwPouXRN7KBNFuGjkcHeHVnzwRY8CLpzFaRgkwoR5sZqfiVW9A6cjSLF
	b4Ua+gWK3Y704w/la4fZB4oTa7vVoaUsyC1z9ic94XByuvqrAkMO9qozcI3YBG9v8l+F19yUOVU
	7qZdCbvz6dyEDm4SEqlF7pCUDtNglkkqM3ZisJuB0AyuZvrZQaGT6I/nSIMF4tJCoWxcZPfzS4m
	aKPGppkghhSshny2ojYhuGoy27kwBSAp9VEjdBroxy6coVk5rMAm3B8arn/4/ce3E7sq1O8qgXn
	IwgTJC0VahxwiHe0iCoVyxBddJlpGXtAWVqHb8AQ5CVjlc7mHVtrPHGNGE7o8CtNyTl7d4a1Omd
	KMwReHjjw/abyCktYS9bcL8wxppvqEFrPC18eNblhJ1gAP2ydmsS4chrOR9LlVGObkySNiHAsCX
	AYzwNft93JMx31xB7roE9/OyJ+1DVOjWUKF+Vta0UDOzv+fKRXG7UG3+v31uEuqs2XupIqjE9wW
	yw/6p2D49MF07oxm939/W6F1UU4c3kejHaNV
X-Received: by 2002:a05:6000:24c8:b0:488:7787:469d with SMTP id ffacd0b85a97d-4ec1cdfb29emr872799f8f.25.1797475293085;
        Wed, 16 Dec 2026 18:41:33 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm9242001f8f.28.2026.12.16.18.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:41:32 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v6] jffs2: skip inode cache deletion when xattr refs are present
Date: Thu, 17 Dec 2026 02:41:22 +0000
Message-ID: <20261217024122.3982295-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_184135_707303_5CE13886 
X-CRM114-Status: GOOD (  16.00  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tristan Madani <tristan@talencesecurity.com>

jffs2_do_clear_inode() calls jffs2_del_ino_cache() when the inode
cache has exhausted its raw node refs (nodes == ic, the self-pointer
indicating no remaining nodes).  jffs2_del_ino_cache() then triggers
BUG_ON(old->xref) if the cache still has xattr references.

This condition occurs for inodes like the root of a freshly erased
filesystem that carry xattrs but have no data or metadata nodes of
their own; inodes that still have their own nodes skip the deletion
and unmount fine.

During unmount, generic_shutdown_super() calls evict_inodes() before
put_super(), but jffs2_evict_inode -> jffs2_do_clear_inode ->
jffs2_xattr_delete_inode only clears xrefs when pino_nlink == 0.
For inodes with nlink > 0 at unmount time, xrefs survive past eviction
and the subsequent jffs2_del_ino_cache() hits the BUG_ON.

Rather than freeing the xattr ref slabs at this point (which would leave
dangling raw_node_refs reachable by GC), skip the inode cache deletion
entirely when xrefs are still attached.  The inode cache and its xrefs
are then torn down together by jffs2_free_ino_caches() during
jffs2_put_super().

Add a jffs2_ic_has_xrefs() helper that checks ic->xref when
CONFIG_JFFS2_FS_XATTR is enabled, so the check compiles cleanly in
both xattr and non-xattr configurations.

Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
Suggested-by: Richard Weinberger <richard@nod.at>
Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version. 5)")
Cc: stable@vger.kernel.org
Reviewed-by: Md Haris Iqbal <haris.iqbal@linux.dev>
Tested-by: Md Haris Iqbal <haris.iqbal@linux.dev>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v6:
- Clarify commit message: name the nodes == ic condition under which
  jffs2_del_ino_cache() is reached (Haris Iqbal).
- Collect Reviewed-by and Tested-by tags (Haris Iqbal).
- Code unchanged from v5.

Changes in v5:
- Instead of freeing xattr ref slabs (which leaves dangling raw_node_refs
  for GC), skip the inode cache deletion when xrefs are still attached
  and let jffs2_free_ino_caches() tear down both at unmount.  This avoids
  both the stale raw_node_ref issue and the sleeping-after-state-change
  race identified in v4 review (Richard Weinberger).

Changes in v4:
- Move jffs2_xattr_free_inode() call from jffs2_del_ino_cache() (which
  can be called under spinlock) to jffs2_do_clear_inode() (which holds
  only the inode mutex), avoiding sleeping-in-atomic (Richard Weinberger).
- Use Haris Iqbal approach of placing the call just before
  jffs2_del_ino_cache() inside the nodes-exhausted check (Haris Iqbal).
- Dropped patches 1/3 and 3/3 from the original series; this v4 is a
  standalone single patch replacing the entire series.

Changes in v3:
- Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
  WARN still triggered syzbot).

Changes in v2:
- Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).
 fs/jffs2/readinode.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..5516779270255 100644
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
 
-- 
2.47.3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
