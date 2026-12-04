Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB90606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 05:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PkSeH55O;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dxEl5etT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DbKtqVq2AGgk9ATc9SDLbo7mXd/MIyZYLZ5fnbXiGC4=; b=PkSeH55OcqSkBiP2TPmfY0cg22
	Ml6XcmvjGAQbKdLSt2nEtxu104hcHN0B4L+QLP/47eu/j52m68gBA9o+Kyus4EX/1cP95OXoLEZB+
	g2UJBex9tbfLnPLMJTkSom4m9FUmqlGmpJbx/kAASxnI3ZEFyv4ehrkfkvOA7U6p/LyICOMHsD7lm
	BJVuV24qpgucWWBCgsNnng3X79HHzxE6fMugqyavl7mlEyV2vSAa0VjXDs3FsbJjQjd6Uqcgi20yq
	G4BjfCedcuiRvEAo/m3THOIWvVk+cLxwg35B2R+s8R1ugtjtiX3N0nQcczALktAOolOnV+uO0WVFX
	9GlEoBwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLd8-0000000Ggy1-3PdE;
	Fri, 04 Dec 2026 05:14:46 +0000
Received: from out203-205-221-202.mail.qq.com ([203.205.221.202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLca-0000000Ggwv-2IFv
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 05:14:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796361240; bh=efcRY5IakS+eVHeLPfXXvrQcDOANWRWilazKHgEAoV4=;
	h=From:To:Cc:Subject:Date;
	b=dxEl5etTX6VjUr0POQ5Go7QPnvQNzLzSayv8BuIpR2D42eUIdSFQuTA73y4ZB8WHR
	 1CCWfJpd66U0HMkb1R32Jg2u/9Xjx+ohx7ZxUm2PymTlWYVL+f3XhyWQubkMSK7B9N
	 qb1q/F6XqZieVnSsl5/6qv3A85k/V42XSd0Spcko=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 3799704A; Fri, 04 Dec 2026 13:13:57 +0800
X-QQ-mid: xmsmtpt1796361237tdc6m9kn0
Message-ID: <tencent_874E70B9634A17B0E8C86B351DE39288450A@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoewDdqwl8upAom+jAlPVget28zl84snyCUB/mD+FuZIQjW8jDmTD
	 be4oiJk5JK2iFt2w69fz5jmnbINJPsesKd6Y9fHoGku6k/m8UUYTwwBdAF3MQxwAoiFwLvf12RyO
	 rrDG9UICJyL7ukf8QguY34Sb6KphsDicZ8zPCKbcaCKjD7ONsaBIebxxbwnBPtZM6UshZuxQasHx
	 +vOnvPifqrcxan/KihdZBkMf6QKbzIr0jwaZ9z+8uZeq29WscmyZRja06uw2jOwUFTaZknXpV5SG
	 ZqZtaZMu+WszhYN2e7d+Ll/NstmKQbMf98JXUr7KmkUKygHP1+AguI0oX9oGUtZHQhla2Rgq+OgS
	 s0BqWgBK8eT2k5z1Hdo256R0M0BChTOLlFbykrhfxoX9z7L3RPvjolEpUEFg1N3kQpwYrqtkBkL6
	 sxDxhtM6bnTTMRiSBb1wIJyGCpJAjObX0AyNwZ1FrKC4ciINpzpEuwzYw/7yWX7lTh1ROxMeCnDz
	 JK6rGPSzU7DJVr5WOJECmnAl0G2tl7GARb/PFnoB375imWRQunGNESk1epKih53R8ECJANi+zmKR
	 Ha5gfH1M/u+pP9Rps1ZGrIK+XmSt8F/r3TP+jo6XurgZ50IshlsT761LCkqbAQNGqo5uH3/SPuUj
	 z3esgAOeRWtLxQmRukHQzIK2Ek+kLEIOqlM/m/KVltsFq1+IS3dtwaBdTlONhpdMIYqb2EJcx/jn
	 0bqdoHu1j6D2R8/76vQnFhtrOIMi2qlXQgtfMftXK3z3tTb4uZLPF0Kan4G8HWHD23aMxcKITyT4
	 FqzBHFH7v8x3h5RunxIOVxJivlErtqUzC+yggpja3qRDKBIkZrJWnchLJKJnm8AUT/GKZaMkfmy+
	 gkPJNza7JzYUAkqlvtONp1q6jXlcqlib43SX0B9WUsUXhURtpO6cImKIM6NLzjAPBxtXYaTsC1Qa
	 /O369dCKpiDSp6LgwpmBf+01cWeoDRlRzufeU9GDA3jIvPTy07uvjiZWJ71u7VMEzMs8DxokYzz5
	 jx0zbIVu2RSEo7wvcQXsqaJ/jx1fRSj/EsKobCl4xXySd0YqPM2JWbze0OrSeEtmEuSuZM2Q==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Shuai Liu <847807867@qq.com>
To: linux-mtd@lists.infradead.org
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	David Woodhouse <dwmw2@infradead.org>,
	syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com
Subject: [PATCH] jffs2: wait for INO_STATE_CLEARING in jffs2_do_read_inode()
Date: Fri,  4 Dec 2026 13:13:57 +0800
X-OQ-MSGID: <20261204051357.910434-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_211414_637261_59316DF1 
X-CRM114-Status: GOOD (  13.57  )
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

A concurrent jffs2_do_read_inode() can observe an inocache in
INO_STATE_CLEARING and hit the BUG() at the end of the state switch.

jffs2_do_clear_inode() sets INO_STATE_CLEARING on the inocache before
releasing the metadata node, the fragtree and the dirents, and only
restores INO_STATE_CHECKEDABSENT afterwards.  During that window the
inocache stays on the inocache hash list, so a concurrent reader can
still find it.  Eviction is not serialized against the garbage
collector: jffs2_garbage_collect_pass() holds alloc_sem, but the final
iput() -> jffs2_evict_inode() -> jffs2_do_clear_inode() path needs no
alloc_sem, so the GC thread can iget() an inode whose in-core copy is
being cleared at that moment.  jffs2_gc_fetch_inode() then goes through
jffs2_iget() -> jffs2_do_read_inode(), which finds the inocache in
INO_STATE_CLEARING -- a state with no case in the switch -- and calls
BUG().

  kernel BUG at fs/jffs2/readinode.c:1365
  RIP: 0010:jffs2_do_read_inode+0x699/0x6a0
  Call Trace:
   jffs2_iget+0x228/0xcc0
   jffs2_gc_fetch_inode+0xd9/0x340
   jffs2_garbage_collect_pass+0x1a69/0x2170
   jffs2_garbage_collect_thread+0x693/0x720

The clearing state is transient and always ends in INO_STATE_CHECKEDABSENT
(jffs2_set_inocache_state() wakes the inocache wait queue on every
transition), so a reader can simply wait for it, exactly like it already
waits for INO_STATE_CHECKING and INO_STATE_GC.  If the inocache is removed
while waiting, the retry loop re-reads the hash and fails with -ENOENT as
it already does for a nonexistent inode.

Fixes: 67e345d17ff8 ("[JFFS2] Prevent ino cache removal for inodes in use")
Reported-by: syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=40179a6b1f86287d2848
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/jffs2/readinode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..70df024789bdf 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1344,7 +1344,8 @@ int jffs2_do_read_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 
 		case INO_STATE_CHECKING:
 		case INO_STATE_GC:
-			/* If it's in either of these states, we need
+		case INO_STATE_CLEARING:
+			/* If it's in any of these states, we need
 			   to wait for whoever's got it to finish and
 			   put it back. */
 			dbg_readinode("waiting for ino #%u in state %d\n", ino, f->inocache->state);
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
