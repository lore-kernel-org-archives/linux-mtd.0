Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB2E606A32C
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 07:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dblP35dF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eE7EJ+yt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MK7P+nh39O6Q5nJNDAdsDBG+b4g3mKDgSlA0LdYYU4s=; b=dblP35dFKBfX+V10PvZdaJJBze
	97fouNXjEsV60IMndIXfi8LB98rsJUAdwtf2kAcxOOIoFYMGh+voF+BpF4tpVlz5T0L88uM91FbfE
	dVZAiEw1psuMro75TFOFq1JdO3rFbk0b0t6SKj1BcZrNrTcWq3U1DOASRO9UmHW4L+AamfQKebMiI
	sEPWDXvAF3Cl5jj4F1dtrk2zTfCt+ZEoKaYlYvyXxF5fhbdg4tfsNHVnE23jc2IdtiGJ8Lngu+TUi
	Lmtxus3oVbfvmGXlCO7JfqJlAA8B8c+PmTZb9VnPSy5dWrTGUy5CNdh+ceNyeHrIylkwlQdFIba/Z
	5Fia1P0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6G2-0000000G0UI-2JVT;
	Thu, 17 Dec 2026 07:50:34 +0000
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6Fv-0000000G0SQ-2orn
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 07:50:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797493820; bh=d6W1C0Pb+m08piIJjh5Kce+dqUF+smRdRUqQE8Up++4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eE7EJ+ytVwSPu6/7NieIaGdUPpkAXAvfy3/LRBXEsmK5W6sMlWmj2vtRCXtbX1aUp
	 cTvN/ikp/IRgGqyxXhkLolDSsmcJIvmOZ9/dtl6800anOithJ6RVWIH9BSBwE0ncNw
	 UuDwCP4AO4X+OaCKxUU2GBqvfTGqKq/JcWpZN0qk=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id C91814E6; Thu, 17 Dec 2026 15:50:17 +0800
X-QQ-mid: xmsmtpt1797493817tgmcz8gk1
Message-ID: <tencent_1383C526276ADC5FA4A758C4E4D99B207009@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+QoFZV69HOAnMbamqNwaLLQc0pi4gvU/5vMmIPOHWaAhjgnQ+Ea
	 LsseZYNtZplDoajJ2Ld0B+MKhNn7VVmvufDYeqXcGQSQPzWemMw0FePNoABaufpkvMhokDDz0cXm
	 PQ/PQiCjza2dQDdd3U/Aj/qvwu8oHs69+wSIElkC9nfMJcWeNu03dZqON2dnRhVkTmtKPw+kgTEZ
	 Wzq0Ahvyyc5si6RN+Ah0sbHnoUilIgocJjnixKufLrdbJEbV9+RhGuDDtC0VOKtKwMLvVeMU15HR
	 3cjYvyCmI5Ki8RglwmK9QDo9lZm2eS8FYWf3AB09t6sQ4A+fRqt2xe/R6Aqk1FH6vMbK4MEHtTUj
	 fAw8bs/z7hQnhchrsXzzxIMPyCGHA/00Z9fShvjtZnhTlpqJ2lbROQxY3+fT+piiV++sIdzD8RFp
	 gDHOM/F72QTaVvUhjI/fbri7thD7ShfNXia/c79aoKE92JIZ9TZxM1H4LNuBgkPTHPgczgVJybc0
	 JjSvZjsfS+9uCSSCLvkowvyLjaqEJ4MbojTpBu/gJBieMFBgcRjTBZUbngM54XRaCfeoTVi100Bm
	 i98E3Hj6KoiL84NLyYVdRjn3577IYUWGY/Xo9dYgsDfXf8H+Ffhg7FeF682RS21+SO/Sq9ZuYnjW
	 lxb2uOfSlt4JYpgIjzXGUYIM3FWroXutFNVV9klyB1BLis9RXNa3iwhA2gnqFGMBG/0UpnbVSEgh
	 1sEOr7toAbDPdAkzhoAncCEHWKFY7RJg3nhrynEQunX2ejMotS18HQlsGD3ENbJL9np0Bx+mc8IV
	 Cxbyzyojv+71teIgJA16amNgWd+ocFH0HP0w7I9/zb8zy0XdFKR+yHtn+BcQOvPQdb5D1dyARJmB
	 VgaVJSKiNV3eJV6JBBZZsQrBfQb5ecl+sKEkGCtgBhRfCCAYhReo3H88UkHZaaocSVg7pPDl3rrr
	 Zc7OQYDQGFmaXnPgxxF0ClkPFNSwx6SJoa/lE9jx/WeI61NzKE9ss4dhmj7KQyOIoQXL09Lr0QeI
	 +fS2gl/36RGnOqTw5wgcoF+NofCxqW5t1Jt435ocLJ12B+vjy1Tq4KmxYWh6jjLZJGTrs1+HQAaz
	 vJRXuE
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: linux-mtd@lists.infradead.org
Cc: dwmw2@infradead.org,
	richard@nod.at,
	dhowells@redhat.com,
	viro@zeniv.linux.org.uk,
	syzbot+1989e204392f8731ab08@syzkaller.appspotmail.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shuai Liu <847807867@qq.com>
Subject: [PATCH] jffs2: fix GC thread being started on read-only mounts
Date: Thu, 17 Dec 2026 15:50:17 +0800
X-OQ-MSGID: <20261217075017.211386-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b221735.68e0b293.1287c7.0001.GAE@google.com>
References: <6b221735.68e0b293.1287c7.0001.GAE@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_235030_009922_10164A8B 
X-CRM114-Status: GOOD (  14.59  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fspick() reconfiguration which does not mention "ro"/"rw" leaves the
mount read-only: FSCONFIG_CMD_RECONFIGURE on a plain fspick() creates
the fs_context with empty sb_flags and sb_flags_mask
(fs_context_for_reconfigure(target, 0, 0)), reconfigure_super() calls
->reconfigure() unconditionally and only afterwards updates sb->s_flags
with the mask.

jffs2_do_remount_fs() decides whether to start the garbage collect
thread by testing !(fc->sb_flags & SB_RDONLY) without honouring
fc->sb_flags_mask.  On a read-only mount this evaluates to true, so
jffs2_gcd_mtdN is spawned while the superblock stays RDONLY, violating
the invariant that the GC thread only runs on writable mounts.  A
second such reconfiguration then hits BUG_ON(c->gc_task) in
jffs2_start_garbage_collect_thread().

On unmount jffs2_kill_sb() gates jffs2_stop_garbage_collect_thread()
on !sb_rdonly(sb), which is also true, so the GC thread survives the
superblock teardown.  jffs2_put_super() then frees the raw node ref
blocks while the still-running thread dereferences a freed
jffs2_refblock in do_verify_xattr_datum():

  KASAN: slab-use-after-free Read in do_verify_xattr_datum
  Read of size 4 by task jffs2_gcd_mtd0
  ...
  Freed by task ...:
    jffs2_free_raw_node_refs
    jffs2_put_super
    jffs2_kill_sb

Compute the target read-only state honouring sb_flags_mask so the GC
thread is only (re)started when the mount ends up writable, and stop
the GC thread in jffs2_kill_sb() whenever the filesystem was
successfully mounted (sb->s_root set) instead of gating on
!sb_rdonly(sb).  The GC thread is only started from the successful
mount path, so s_root also guarantees that the locks used by
jffs2_stop_garbage_collect_thread() are initialised.

Verified on x86_64 with QEMU (KASAN + mtdram): an initramfs trigger
mounts jffs2 read-only, issues two fspick() reconfigurations (baseline
hits the BUG_ON, fixed survives), then unmounts while waking the GC
thread (baseline reports slab-use-after-free in jffs2_garbage_collect_pass()
on the freed jffs2_sb_info, fixed reports nothing).

Reported-by: syzbot+1989e204392f8731ab08@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=1989e204392f8731ab08
Fixes: ec10a24f10c8 ("vfs: Convert jffs2 to use the new mount API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/6b221735.68e0b293.1287c7.0001.GAE@google.com/T/
Signed-off-by: Shuai Liu <847807867@qq.com>

This patch was prepared with the assistance of an AI coding assistant
(bug triage, analysis, patch authoring and repro verification);
reviewed and submitted by a human.
---
 fs/jffs2/fs.c    | 8 ++++++--
 fs/jffs2/super.c | 2 +-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/fs.c b/fs/jffs2/fs.c
index 05cf860307c7..871a2c96c9a1 100644
--- a/fs/jffs2/fs.c
+++ b/fs/jffs2/fs.c
@@ -396,8 +396,12 @@ void jffs2_dirty_inode(struct inode *inode, int flags)
 int jffs2_do_remount_fs(struct super_block *sb, struct fs_context *fc)
 {
 	struct jffs2_sb_info *c = JFFS2_SB_INFO(sb);
+	bool rdonly = sb_rdonly(sb);
 
-	if (c->flags & JFFS2_SB_FLAG_RO && !sb_rdonly(sb))
+	if (fc->sb_flags_mask & SB_RDONLY)
+		rdonly = !!(fc->sb_flags & SB_RDONLY);
+
+	if (c->flags & JFFS2_SB_FLAG_RO && !rdonly)
 		return -EROFS;
 
 	/* We stop if it was running, then restart if it needs to.
@@ -411,7 +415,7 @@ int jffs2_do_remount_fs(struct super_block *sb, struct fs_context *fc)
 		mutex_unlock(&c->alloc_sem);
 	}
 
-	if (!(fc->sb_flags & SB_RDONLY))
+	if (!rdonly)
 		jffs2_start_garbage_collect_thread(c);
 
 	fc->sb_flags |= SB_NOATIME;
diff --git a/fs/jffs2/super.c b/fs/jffs2/super.c
index 81396a092ba8..94da74111580 100644
--- a/fs/jffs2/super.c
+++ b/fs/jffs2/super.c
@@ -345,7 +345,7 @@ static void jffs2_put_super (struct super_block *sb)
 static void jffs2_kill_sb(struct super_block *sb)
 {
 	struct jffs2_sb_info *c = JFFS2_SB_INFO(sb);
-	if (c && !sb_rdonly(sb))
+	if (c && sb->s_root)
 		jffs2_stop_garbage_collect_thread(c);
 	kill_mtd_super(sb);
 	kfree(c);
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
