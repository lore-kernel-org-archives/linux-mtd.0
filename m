Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C49606A331
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 21:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T79vT20P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erWZeDSS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3aKI3iutRkdsVAGizQnNChjgZ2qA32pcLBeBcTS8PL4=; b=T79vT20P73DCignrl6SnEbRTsa
	qKPFwdOGV1t0zW41H3lD1iMGBTAf3rjawsVk0lgcusq4HjAwerL5+Ej+5GuULsxvC32B8B6X8ihfS
	HuxYEGphcPbC8+dXJEJ1yjaBD9Bw4gwBNLwwiflcNXAi+vAnrzKfKiRxb4nXa6wEC3Q7IVgo2eFKS
	LlllManU2tNI9SnxItZPnxjdCHi4hEtXikANO2intATdBjperCapsejJw6kEkOuljZ6wXXFA+2kJd
	xZn5QBVHl0S4xWRCK5LcM9YgJKMnuU0HmJfYpeZcG2toUtEbk8j6aC6cCybl7GS9xqd/zsOQzyEqy
	ibb2Wmvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefWg-00000003gOy-3Tqs;
	Fri, 18 Dec 2026 21:30:06 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefWc-00000003gOO-0hug
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 21:30:03 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a32576da88so1423465f8f.3
        for <linux-mtd@lists.infradead.org>; Fri, 18 Dec 2026 13:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629400; x=1798234200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fmRXeV0OHpcqpLf3u2aAsyIvA+uciW+tY9VwWVMCmsI=;
        b=erWZeDSSXgcK6udVONecxJM/Vu/zwrfMeTGtacJlfQjGHa6M+ibsLpbjlcHRe2ckk4
         p4Hx7cZZvDy9pylpGE6gfGnxVD956XmMkp3Sa9UeAfIeypToO+pGgJN9z2bbv24aeJxk
         TgV9iDxEfcwe+XC7fYbHkHRTXLIDoTfdfQEb9WiIPpBJQB3NY2MoRxWMO2SoHhr2e6k0
         kEONzKpnb+mm6e5+XtXT6nINqj/FE2P5BpMPINBRSri/FP0ABkv1DXcXMqAzARSx6KWN
         eUuf+pSYLnXVox2S324jER4c0MVMNAV6SKSTB9pv8bqppN65qgnMzBf0SpJpDaB4MDZ6
         mPYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629400; x=1798234200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fmRXeV0OHpcqpLf3u2aAsyIvA+uciW+tY9VwWVMCmsI=;
        b=yannpO1ihsE2JVz4r3gJFOI3LcEVtgCGCyPAEDxhQr0VbHlKxvjdVwhjdud4Fh5NLR
         8mNREh7qTwKthTr1oqBTyGTLUBhspg7M/mlC6rfnn7dKgqnvsXaqxo+d+llMFxAMOywY
         jtllGovVwsNQo2wJ2HFLULNtaVEzsP/+fK+tpu6A3cqQ34wzKoCCsWkuv6ixBb5RQ84c
         /3eLcrPhDwofMfk/bSGxwNwGMEkU/RaaaqyNEFHKEV+SBsZpLHtZX+e5a+YadsasrYO1
         0sdqk8+GvLzPpWvVT/zHeAOtkmk3VXyI7qyFTUxvlhTaDL/Yu5MpM/SO8qVJSIcq2gK2
         aB9g==
X-Forwarded-Encrypted: i=1; AL+hErFDt41Nl36jo+zBmjXjRySjso7m45aHtkJTfK83AmqncXUXIh58W5BcoScUCnQPeb5uDFuI74GLziA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFFfE55s3n5JStcEHCYeM5s9pL2brlMrkPPPpGM+6HBc8xdOg7T
	5ehubn83w7fPqXZdEj1xFN1GXaTjmeQlAgGj1BvXsFOPhRB5fbdwEzUcTxbz
X-Gm-Gg: AZFdTZf9mLX3NoCgticGQ0//Z6UUeV99+w4Tk9qB5aiMuX3xLpUhopWHIwH9WHwOqK6
	V3BOYMZ/hxfpHrXhsoSXNvrDol3NvOcb5KkayJpBQrluH/uEStEB3o901KlPEwENie1iF0Bg1zV
	kME5wOwsZ/dI1pE/8YYZcFbJQqesaBSKGmzMX7kvFirDsP6r/XGyV9p23WDUGhjoWZj5m+yzLCp
	z0jSWXVNFuG28EISC0JM8sjZE7X1DrWSNf1N2QBGafEaurBjJMi0hS35TwwYYfDKlRti3p5byMz
	J68f0Z7IS9WYlige3D/EUmSjQoJgsopEsCP9dKb4oWWqD+pQpR42fssDBvVA0s117wcI8H8iZ66
	vZ+b0r8fCb2So01b3In6fjVTnMtccTNCCbAAfOjsHD4oW+37x0jYNXkZnY4EvrqjAFZ202/l5nw
	yXT0VVXxqL+PNS71/G1owDWrlzeNZ/1npN+20RzGdkq4rpoTM5/qNNOWsLpPszyjX044CPs9pLr
	fpgTsx6/R98G9Rl93eLeSNSDxsV+UwuMYtfEcS95JANfDgz9yaIZLdn5K/LPqzTLoiii0QA0Bbd
	iB3Xl96FzJI/woSQnDqyIeOlvVd6fYxNzzQO
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10445866f8f.23.1797629399761;
        Fri, 18 Dec 2026 13:29:59 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm21886718f8f.38.2026.12.18.13.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:29:59 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	tristan@talencesecurity.com
Subject: [PATCH v7] jffs2: skip inode cache deletion when xattr refs are present
Date: Fri, 18 Dec 2026 21:29:50 +0000
Message-ID: <20261218212950.2970754-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_133002_241438_CEF88878 
X-CRM114-Status: GOOD (  15.52  )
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

Add a jffs2_ic_has_xrefs() helper that reads ic->xref with READ_ONCE() when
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
Changes in v7:
 - Use READ_ONCE() for the ic->xref read in jffs2_ic_has_xrefs(),
   which runs outside c->xattr_sem (sashiko-bot).

Changes in v6:
 - Clarify commit message: name the nodes == ic condition under which
   jffs2_del_ino_cache() is reached (Haris Iqbal).
 - Collect Reviewed-by and Tested-by tags (Haris Iqbal).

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
 - Dropped patches 1/3 and 3/3 from the original series; this is a
   standalone single patch replacing the entire series.

Changes in v3:
 - Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
   WARN still triggered syzbot).

Changes in v2:
 - Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).
 fs/jffs2/readinode.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..dbc744aeaeb1a 100644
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
+	return READ_ONCE(ic->xref);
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
