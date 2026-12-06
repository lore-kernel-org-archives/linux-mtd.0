Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE49606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 20:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k+VUTs6/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jXWBt6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8Y2Z3Q5t6JZshr2QjsJ0bJlTocsHcz2CuLjpSl4eAK8=; b=k+VUTs6/lsWzFe9ykr1q+ATnB4
	nn7ehvLraU5gBBPKoqwAaHGi45S07Rh+gcSYqiFTMjjmpbkZVg7ZTOQJQvH0VLvJeiXLjfSypHU2l
	Sn5eo+742/iLatJ3Okbk9oEtQYZKY9vKtOb3VWgZXCg9GP0sivxDPjHFl0KCg4+yGPQMcbLLCEl7H
	M7Gzkis9eBTMlkvZu2AIJFAc0PjuM4OYrCKE/Adag6D925ntlvn+sao3hPwUO3F9a98PptpPDyFpA
	+OZ1XK3jdsjFBeN9suJfNlVHaSzeBrjWccssjV0ib//cSffhm7LbfgvOroqQSk+A2kbrKg1z2x8m/
	BUj7QSOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIzj-000000042yY-1I9O;
	Sun, 06 Dec 2026 20:38:03 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIze-000000042yB-28kF
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 20:38:00 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1521390f8f.2
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 12:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796589476; x=1797194276; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWkxCSRtbrTkMY/EPM1Chzm/DwDntiymX/yXto0U6fo=;
        b=0jXWBt6R4NVu2QUxwtHRlSlz+YzGgrkvW9/hi/kjgjMLnPYdNRTaKaJditBUH5D7fK
         w99KVJl7kvAoVw/jdUqVKIOjcMH3QXnCVrOSBQErKe7JxlzSijDa2b8AYh1tH6M0DMdP
         3Z6rzrcoVnLy5FVWQ82IuD1ne+vzjyrXY7Zq2GgXJxWyZsydInQTgwi422yxRHKl7q5c
         Cn3RzIuYgFFbwjiVbFqIYQWSKfGV0VZ3PM200nWbNpJ77/lHR+FmSr91ocMi/F9hawMx
         3KiLouVKEGYuftmNBHVvI6US77OA8ol4o6tAzqzFVhhpz1bXs3kbO8ss2Ls6gzijqq8p
         +OSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589476; x=1797194276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWkxCSRtbrTkMY/EPM1Chzm/DwDntiymX/yXto0U6fo=;
        b=sHst6RAL4uFZJ9suGpzcvVwNaMkKwFdc/SiefBywwWFBpqp3BUzqTzJjxT8IfzlfrD
         RDqz/2Bp3nooJO/JmqHxZMVfalkk5rwIOOpF84InGWSdkdyprCGgRg9OiZrYALgQIqdt
         wD0TFpnGeYCBZsGTMNVERUjG3l4HhMCUtvV+eeP6G7WhpI+FsnubG6M12OSnOMXCN/6h
         YOos3Zr4QhALxzUBwhidlU6m07wHbcRfPM5ZAZ+alU7BUZNwGTA1WHGM6c8ArVWKZsUT
         POBfbhLgGXTfuQEbPlc7bxPyvFEcoUFnNPRQic6PO1eZu/j3ek1t2eMyg9jXsTTWGswE
         Pozw==
X-Forwarded-Encrypted: i=1; AL+hErFclduz5kCkIzHaksEGg66eu0dnq+cxzuqKO8TxkJG18qRRXGvbX0Nycu/gRpcAIVuRVhl1aiuyoq8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGdAyHF5DabSjeno59P21AocHdyprDM16UUTlVKhb0LSaMeffib
	J0VtUgvv3UWWbWEDKmlf64l/a2KCnd+wlA5L/aN3DgEhYbLXsDIm4rU=
X-Gm-Gg: AZFdTZc/MdsclngarUb5rF1kVms2kPNz6xwt3Y46D9ZmbiLt2BagPbzfQbE4RO9qlNh
	1KR2Z8NEz6O9k1rKpffXIfpAFkwddzle+V6ivUSY7MNRWnu4+K7KJPp8PIjHDu0fOGJoE8miZj3
	LwQfqwGl9VfvdeiTxehMvkjqDlxm/RFdsokzVjTthkrHK/tUxFXhXt5cbFqohK+3zA/dZOtnrI+
	V9i11DYHIhVyZcMWW+wrhJS/12cyg4vL1WmZUxyxrrOcw5hlPdRUPaNsI1i1ch7VhomIkyZi4qW
	7pS8PPCCPftNLQjoOxdRnlDHjMNgMexj54wAUb6U992lZ224ai9VvHF6B+Kv/jm0+cGxSJLK28/
	6cMlwdzr+mQbyCyxc2TaG8+kHoeaek1yiFwa9IBTm2ynNuQeT20MUM68lQ/Nmhef8qqIRPP8njP
	KrDDujPVOBZlY/pHF7h3HlFhlfXrNlcJ0mNx3BGPzwkm6TPAXAr7R/kN9YQRAV7lxb0ig3c/JGt
	o5qldxTTeiguytnzpDr+QNiIZ1HDi4Y3IHLnKJllOmlOyC4ajv/2MtWrmNBsfJqSzNIMQdIWsmq
	h9UNDjXEkzcl5s0I71gsGE19a/68PEcvF0Dz
X-Received: by 2002:a05:6000:2f87:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4d1ea5a8a51mr16275197f8f.45.1796589475809;
        Sun, 06 Dec 2026 12:37:55 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm20098173f8f.47.2026.12.06.12.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:37:55 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Subject: [PATCH v5] jffs2: skip inode cache deletion when xattr refs are present
Date: Sun,  6 Dec 2026 20:37:46 +0000
Message-ID: <20261206203746.3410073-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_123758_596660_D2FB58A6 
X-CRM114-Status: GOOD (  15.12  )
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

jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
entry still has xattr references.  This can happen during unmount:
generic_shutdown_super() calls evict_inodes() before put_super(), but
jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
only clears xrefs when pino_nlink == 0.  For inodes with nlink > 0
at unmount time, xrefs survive past eviction, and the subsequent
jffs2_del_ino_cache() hits the BUG_ON.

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
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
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
