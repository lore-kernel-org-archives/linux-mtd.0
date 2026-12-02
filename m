Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F5B606A31A
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 14:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1omEZsl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dz95V4ru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q4aRuPC8GxPxd+jzMX0a+LtlCMJeWlJZ3xgpMR/TwXI=; b=F1omEZslLCZ9siS2pzSvm6Teei
	J3eGCtW8lkPAaOBFEd2ip32nBXLSWjXJOcmCcVJhw90EIq4oPUdNB+b41vHcEo3pmnnGsC93QXFfD
	UI8LFqnn+IjpKz0wk354zUgPzxqDOVtuzvVK9P8ZLNmHxhqRm0y1LDuN1CNVLMD6PVt4NwZvee4DV
	yzd2ojQP2SpQtvkZ2DSWVNe1s0i/bFP8YEfA8A2jjMEWvNlGemobM76vhve2DuYUklpi75SStIHfQ
	yyPIr7RYJeBFnl/ITXcDEo2xUBIsYKYQmxdchCbj+z0VWvYnmaK96z65xW5C9WwyYVQvdezCEiv6U
	nEMOBZUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlEL-0000000BjyI-02iD;
	Wed, 02 Dec 2026 14:22:45 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlEI-0000000Bjxi-11EJ
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 14:22:43 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so100257045e9.3
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 06:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221360; x=1796826160; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2+VQ7M206y283A8e4gAA/CUE7nJaowcEgmRavJz8q+0=;
        b=Dz95V4rutGC/VsO8HkWKkLPY/eppMjEk4YQHsMBNQoFC8d6JLB3JFb7M7gypzsuET5
         3Jp6Gur/hV5/WB0FjNwTkjlThlT3bltOFA4RbQ0css9MuGMx/WdIDiaXV7RyWlR5N/AN
         xDWdD9AyiVUDsH0ZvTBbXQbAoC8/36h7Slf8ND7pywNlGi8t20VV4uHrjEIRx9I6XT9r
         VzV0hdaEfBqgbc/8PvK70UwdiEUnl84c9kJN23FvthZCYiyEA37X3qfsNdje9XYVduoT
         0iyq+8lwKAp7PwYvhILQlDLaBlqOYwju0WXvWFirx6P++TKsE03N1km+J8v8W7YHCMgJ
         ZFEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221360; x=1796826160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+VQ7M206y283A8e4gAA/CUE7nJaowcEgmRavJz8q+0=;
        b=zB5cEn7AoV90depCwHxephpUaxV77y9Q4mWirOvYhGSnCgEFIgpq0+khSZwhFdFwz3
         /U9azZX3HwMdSStaX69J0OSMm2nJFwTc/WSoQd4Ez1dgUt7598WxagoJCtVTp+SWefvj
         asn+sts3/cke3Md9VMlYTX8gDUyw8SY6pkpqpQVnde8eDeKW8ymwX/aJeML1SzBWQAFn
         TGQzCHhZESiRJIw2+8tZjLAD3TlGKHZcKuuxdvOyOs9Qf1EHVGULZR3wj1la2vSLB6aG
         NnkPJj45T2B5cnbXdt1+VVSxL3Hq20lxr3MPx31OQJQ8NaSHyY3WnJXaJHAPC5JZdeoM
         7fZw==
X-Forwarded-Encrypted: i=1; AL+hErFzIkLvFUiG94Vk+fw6U5IyhdA4e4l6YBAl7oXk0s3gE1AtXB7M6IKgUmQ8Fkv3Nn2m4m3NtVnZmZk=@lists.infradead.org
X-Gm-Message-State: APuU4Z8r7wkx4u0jk2ih3X6mkOPZ1RVJCKvJ6fgiz1ZywysUbaUd8Oex
	0PPH5yZPOPp/v+GJLBE2Fd2AqB2gfFQdu01/EUDUNzP6zlUZXxdb7TE=
X-Gm-Gg: AZFdTZc5vgr39Wak7UBE5eX8BcMuGG2qsiafFfUo1/z+wg7pDV5rUx3CBn6IvPm+G7Y
	sRt+aDvfZxcl85CH5lxGk958wIuqANaT/vLD/SU4+9lTiersRYPJba9Z9XuJVpDnmjUlGe7nEVu
	lKK62/pzCKwPPCFFwpV8mWxbDE+oWhJ87kEWCAvL7CNKkxHMDJCr8Mb0McfhsnCb71o1QGvJdhw
	OMcCTDdSCnaYhO5JC5yCIzlG7Qp6r9+cw9D6k04BumtqVBZ7GHfCsWLP6xKZrYgVyn6DNY2pp6w
	tRhwjfisIM4DXyonNT4yntC9MsbY+Gnmjh40iT5WN2QSVGgjW1ZRIJxUqknoM9UUCFWe2HJgpVa
	WPMtiS1whCsA1zCXJyVvezM/c7q8HTxtVhQq/Yb3WCYVbzJqECDs2WFEGK/BlUDsYzOi7secOzI
	+8BLcf90icl673eyC/QOpyQPF/tuaJzh92f2ffHD1cNvUCG+x3VG1SwZHUt9zXlclv6HXeaN+tt
	v/thBF83lvWdRldGJR9TBRileqoPgE/Dc9WsyLuEjVusKV8oStjpt7mScIM37HfU57oFrnLUFdN
	nj5YYUq6t4PZQSJFat9HG5Zn6Jpv2XzeuFzs
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr759544385e9.17.1796221359527;
        Wed, 02 Dec 2026 06:22:39 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm76528647f8f.1.2026.12.02.06.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:22:38 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: Haris Iqbal <haris.iqbal@linux.dev>,
	KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Subject: [PATCH v4] jffs2: free xattr refs before deleting inode cache in jffs2_do_clear_inode
Date: Wed,  2 Dec 2026 14:22:29 +0000
Message-ID: <20261202142230.2786265-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_062242_295606_0552AF51 
X-CRM114-Status: GOOD (  15.04  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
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

Call jffs2_xattr_free_inode() just before jffs2_del_ino_cache() in
jffs2_do_clear_inode(), where no spinlock is held and the semaphore
in jffs2_xattr_free_inode() can safely sleep.  This cleans up the
remaining xrefs for inodes whose nlink was still positive at unmount.
The earlier jffs2_xattr_delete_inode() call at the top of
jffs2_do_clear_inode() already handles the nlink == 0 case by writing
delete markers to flash; jffs2_xattr_free_inode() handles the
remaining entries without writing to flash, which is appropriate
since the flash state is reconstructed by the next mount scan.

Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
Suggested-by: Haris Iqbal <haris.iqbal@linux.dev>
Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version. 5)")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- Move jffs2_xattr_free_inode() call from jffs2_del_ino_cache() (which
  can be called under spinlock) to jffs2_do_clear_inode() (which holds
  only the inode mutex), avoiding sleeping-in-atomic (Richard Weinberger).
- Use Haris Iqbal's approach of placing the call just before
  jffs2_del_ino_cache() inside the nodes-exhausted check (Haris Iqbal).
- Dropped patches 1/3 and 3/3 from the original series; this v4 is a
  standalone single patch replacing the entire series.

Changes in v3:
- Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
  WARN still triggered syzbot).

Changes in v2:
- Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).

 fs/jffs2/readinode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..9ff780e5f65f1 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1439,8 +1439,10 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
 
 	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
 		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
-		if (f->inocache->nodes == (void *)f->inocache)
+		if (f->inocache->nodes == (void *)f->inocache) {
+			jffs2_xattr_free_inode(c, f->inocache);
 			jffs2_del_ino_cache(c, f->inocache);
+		}
 	}
 
 	mutex_unlock(&f->sem);
-- 
2.47.3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
