Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EB7606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 06:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MO7fOnkQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MoedpcYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5cQmmwEHbNDIPZSZblUds1ScTXVY9XaMT0xDt6HTg/4=; b=MO7fOnkQzLLj060Gw6A69fYsEi
	SWjwLhksLKfpjKC/0uSAzq1Eg7P3TJww0whRfi0rzWdneBFRn+kD6JpCbC7vaHc3W6qFkgBFxw3ca
	d78O2KXz8SfBYMm9FTAqiilXWOdUis4OhLDpWQh3/nlQxueIDqfwZjhcQN4hhHLYBbpJ0Fm46IZJb
	y8VNEtRTr4FgBkJhYiP5ZJhPCwDKmovW9rvyQRW75+a9w5Yn6JvWmcN+8pyIkH1k0ootuvZzjQ9QN
	guaxFC0UICaZhbL3jkk6JCv24pmyd8CdCj34UebwgMf4gyzVK8Ag8wLz84N9q2d1DGud4Yag2dM3V
	5Mn2oFgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa63b-00000003L9q-3pG3;
	Sun, 06 Dec 2026 06:49:11 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa63W-00000003L9S-2kZy
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 06:49:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796539739; bh=L6Hw6EhnaWfc8ZE/eJ6QgeVpj6yZUBW50mRKYxC0Zx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MoedpcYnP+YGl52HPOnqPxDNRcw50bYYIAU1HbLThXnFDkV7o0OFljLnZ0FSNPxw+
	 byD163uW//Ee3C407ei/hvC3b/AXfi4Jq21Vv1ZBZdsvs8D2N3wufh0GXOjq/Lt5u7
	 nWdF/rNzDnbngyBMsH1ie1/KZj2tK7CTLSRhUDIk=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id C38B80B4; Sun, 06 Dec 2026 14:48:56 +0800
X-QQ-mid: xmsmtpt1796539736t8op9oplc
Message-ID: <tencent_C20AF7454C64E2D43D479A87854B5EA52905@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X89GI6RZ7jYhpZWCo9bPs31EN8Dfncug2JcmLZ4oCzMe8EAJcEo
	 R0amcrPAG5sENvT6ZhJSZGGqbW8Wu3pbUVlUqo0jICP9qy4wCEAM9Nr7b2kQ3oiQBNtktayijzIz
	 ZPK7sPAYMvS16F8x8Q/EVABsYCvV5uonrN27U28IVTblVyb6wPIHEmpoR6ZTUde08gQjCNS8ktdC
	 JL8NtWLLkst+BmUO3OOLgf8O7hIXFLUVd12jRT16J6GwVjvyRRiXgSLWGWX/8cUAK/lpsNJwIKQu
	 naROZEw6sar6MBfpq1Vb0WH4XqeGWizmpqx956XD/kVhmRla8RsRcm/0ZegRA4JtXKyqV9e2smYo
	 U+7t2FoeuIRIjFBBj94fsANH8nJcodsbZzjPWcVCMWtmHqHjKPXufglFfiwGSZ0udJtBI5s7FkFm
	 4jh3C1STY8/+K55EsHGFBPk0r2oxXGD5IPpVErjp7pY8DdI7QPh5p+4g/grdYarAhuYO1qMAXrXs
	 sNcehG05CLjzphyNJIbZkYQXneXNOqnwZ8oocKak0Tqdf9Ul/faMRyDNiHJ/RdmGnHGCslqlm1TV
	 CgD+WfW+7OEWkm5UYAqFKjwMDEty/3DHS3apqpHJV2ttU1b5+qWaDNQGnxrRlylXBg1P+0NDby9e
	 BvYb8l+D19n9eUFoI68Le7IsQ3PliP0ilPMPzbXcUuDwLAtKG67/X8SsSp4XCi5nAHKpqC2359Hk
	 8neW4/EPy43/35JyL2PQtBhbtMNGXAk5LeedeDnMySJ6piuN0AUdQlfztA3OFvEYviGLq0YUX2bi
	 HwafiwwNn3tcwx/ZT1g8VLsSAunanNXgpyz6QDoQlKCH8xR/tJvSEm9OkxAHFfjaCjdeqybt6UCY
	 WhQWs56G0s+25WcEuyim/729pOBz91OXuRgj7D1eexd8AoTr0dzsAyPAGRXaK4XCBSswh2wyscRX
	 ke4xydr04RAiJF/JRNv18zV9OjBAowy3+QmIP1YQjYnKmxhT3nw1MBLaR0nZZqcp+oqSYYXioGsH
	 g6jNm/pMFJRxx7GszO+bwzlZl8SMurF3exYPKT08Rli7FJlB2bZYJgYLdC5ww=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Shuai Liu <847807867@qq.com>
To: syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com
Cc: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com,
	dwmw2@infradead.org
Subject: Re: [syzbot] [jffs2?] kernel BUG in jffs2_do_read_inode
Date: Sun,  6 Dec 2026 14:48:56 +0800
X-OQ-MSGID: <20261206-jffs2-clearing-report@847807867.qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b142a61.7375a9b9.1d867b.10fd.GAE@google.com>
References: <6b142a61.7375a9b9.1d867b.10fd.GAE@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_224907_240549_370CB715 
X-CRM114-Status: UNSURE (   9.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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

syzbot has now found a C reproducer for this issue (dashboard:
https://syzkaller.appspot.com/bug?extid=40179a6b1f86287d2848).

The fix below was posted on 4 Dec in an independent thread [1]. Posting it
on the report thread as well, since the #syz test command is currently
disabled (syzkaller issue #8122), so this is the way for the bot to pick
the patch up for testing.

The patch makes jffs2_do_read_inode() treat INO_STATE_CLEARING like the
existing INO_STATE_CHECKING/INO_STATE_GC cases: wait on c->inocache_wq
and retry the hash lookup.  The wait sleeps on the superblock-wide
waitqueue without holding or dereferencing the inocache, and
jffs2_del_ino_cache() unhashes and frees the inocache inside the same
inocache_lock critical section, so a woken reader either finds the
inocache in a usable state or misses it in the hash and fails with
-ENOENT as for a nonexistent inode.

[1] https://lore.kernel.org/linux-mtd/tencent_874E70B9634A17B0E8C86B351DE39288450A@qq.com/

Reported-by: syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com
Signed-off-by: Shuai Liu <847807867@qq.com>

---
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


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
