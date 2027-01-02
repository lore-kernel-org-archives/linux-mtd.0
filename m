Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D99B606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qpPt0JWp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtMuiUv4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0v8fU0lX7dVjn8VmWBI91IxN6a7Nu23uiNKc2riDXXQ=; b=qpPt0JWpGzfVxwQNT+8cOM59SW
	FSrgwdQIQnH1iDqraSVUjJckBYu2J5hjTmD5WdQWytuaJnV+GLKeVXc/C7730FiloKaUWItJYCUCE
	4AiqX3BJ/zrILfpS9doy4o+e03q0DUm8CPoQWgAFc1yIyWMGW4NZjXs2nvL3O7aSiiMkVuwEiWFO+
	9zKkU+Y8/BVg2GvPg2tCc6eD9U7sIefMCOtH9bEZjKd3mIQw5pCS5Ax7YebduxFJ26XNtj95uIJMi
	5qspxPknxucopAzMTwCRnwVyq9H90mIieVDvPuOPcqT1NjTNwwbx38jcLsWQx5Zd6EqtkHjw74YTn
	k6Cn9hnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMQ-00000002A2U-157V;
	Sat, 02 Jan 2027 06:13:02 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMN-00000002A0v-2zgr
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:01 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bce92c0a86so258717a91.3
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870379; x=1799475179; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJKjQJG8nXWegD/I51H9FcgF7boZCg3lMC3OknCyES0=;
        b=MtMuiUv4/RiFu6gB10hamwIu+mZqsvYdItKU8eJz13UWz2WeKgdYyM+ERrAWnZ3vUT
         0oGeaJtbuG875oqeCU+6p567iPVzbyWMc3IcQyN2JJ5Ago1sDbfFWVuPi4ryN8kMnVzM
         AtNjgNSeKICD++z3PnBoDThyYRQnoS/NuDgkTSgCuEAUrCOoiOrXqXsllm3Xxheji1EO
         SfgErMhVkW2qXrVrVaxXL0rjQXBKbQhPTNctRTlF4MyrVrEnMo0fpAWZ0ZE8k3SccJbp
         JKRAuupdxPoZt7kR7B69f/KtJepbi78s9bKq90p+0UcFQX9lBbBe2zt8RswkHSDgI/xP
         SeEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870379; x=1799475179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZJKjQJG8nXWegD/I51H9FcgF7boZCg3lMC3OknCyES0=;
        b=rKwgYKxfllTPUFCLWDUxysOx5TLBNTdCBTrscpgpfaNBnJxLea0p+WSFVoMG6eAW0J
         ty4ZWK+iKSs2TdHIB/fZtNYEpHitpfCAmHoqEurq7/fczmDqEoqBN8FwdRhnQVPcIX0G
         AqmVn+uxkiX+mEghbErVWCro0DXyZ7xcUjsYmpMiPJSKOrNE7ZCepJg1v8NmpRFg3rNN
         FPbT6CXN2URcKngDsRsEaCR9EGOHaf2uasa26sc7ZltZzJ5LRLykD6a+Pj3nk0rfNWEl
         UUVAh0jBusB54S4VrPLyQzjRQQgJdIsRukO4NcyQhmNuMEPmRgP3hYNdz5P/H0enHNtl
         0HRg==
X-Forwarded-Encrypted: i=1; AL+hErHzp1gd/2qyA7tANEB4Xf7PoT+peIS8rLhhYQ1+ouPPT2SBldky0fLwXH2iSudhERefim68Jw6PxqU=@lists.infradead.org
X-Gm-Message-State: AB4q+uH9q6Dbo8Fn0fgDz/5v5ZWItfXXHVJb2c07LQAmVlmKt4mYppq8
	KiE5cv7761rjOYbGHrCaAxBeM1EFyBoJPHliTmqc6s2jB4/O0WtrncMn
X-Gm-Gg: AZFdTZdmUjpExIE6m4hOrodLjbRL2R1ceTyU7Zt3omsaXX9SIM8zxntetCcRZP3g2io
	UNsM0BS3xlPxs4mjQKyi54k4hAimuk/kIMH75E+jo7+05cBDOX8y1y4hfUZ3vX55ALhloEIYinc
	+0pizMP/leke1V1mrVx4HnYZgK0niz19uZUYywSw3q5f7azYQSKk1N14cXqzpP5iPhRVX+OXGk5
	43pIWJgaFvunIKJ07wCsG3sViagGHYhzZtPNujCDkUpFU+WXeXjiZI1WVDYo87yi1/GDGcNAlF4
	ar550TDM4z3nnnytOXalhwI/4RlFeuQ2V2EFE3ruu83RNFNir5mWgfcNhVj8NXQn+7MSEp4RKJ0
	MoI6x7LGh5R6i5/tl+IBoT0mBpOPkTCj2vawUQGtXx0FG1tOyDse9YNQKREDT7DbWqdAvNWMfa3
	CBl3j83/c4nPccfABYtcFEwQTze+tdjSjZLE978FuVua6Aq9f0t7wlSEreF+sPlW2lTIidcewPc
	t+Ekxr38YdBbe5+MvQPqAOatFU40IcLCbof/iC7xBquIm5KeZdbcMdkN4Iv9o6B1PWAZuRPhn0O
	VkQc6h94UqE3DmvP0obbpXYYlbX8zqMl0sdWTsuF5FdZEy7KDl9WRaS+9A/v5eTf3Wr2aZxy/lo
	pjxyDmpxr8rkRRsoF9qCSmHpGTYvP
X-Received: by 2002:a17:903:230f:b0:2f7:2cbc:7532 with SMTP id d9443c01a7336-2f7722e55ebmr410652545ad.2.1798870378714;
        Fri, 01 Jan 2027 22:12:58 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:58 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 3/9] ubifs: recovery: an orphan may be gone already
Date: Sat,  2 Jan 2027 14:11:58 +0800
Message-ID: <20270102061205.4041-4-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221259_766044_1F06D508 
X-CRM114-Status: GOOD (  23.71  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kill_orphans() deletes the inodes which were deleted while they were
open. It only removes them from the TNC, and nothing in the journal says
so. Then the recovery runs a commit. If such an inode was the last valid
node in its LEB, ubifs_gc_start_commit() un-maps the LEB. If the power
is cut before this commit is finished, the next mount starts with the
old index again, and kill_orphans() looks up the same inode. But now
there is nothing in its LEB. So the mount fails, and so does every later
one:

  UBIFS error (ubi0:0 pid 1): ubifs_read_node: bad node type (255 but expected 0)
  UBIFS error (ubi0:0 pid 1): ubifs_read_node: bad node at LEB 13:27072, LEB mapping status 0

This is so since kill_orphans() checks the link count of the inodes.
Before, it did not read them. Commit 4ab25ac8b2b5 ("ubifs: Fix
ubifs_tnc_lookup() usage in do_kill_orphans()") fixed the case that the
inode is not in the index any more. Here it is still in the index, but
not on the flash.

There can be dangling branches here, as in the replay, and for the same
reason. So set @c->replaying in kill_orphans() too, and let
ubifs_tnc_locate() return -ENOENT if there is no node behind a branch.
If there is no inode node any more, delete the inode once more.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: ee1438ce5dc4 ("ubifs: Check link count of inodes when killing orphans.")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/orphan.c | 10 +++++++++-
 fs/ubifs/tnc.c    |  7 +++++++
 fs/ubifs/ubifs.h  |  2 +-
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/orphan.c b/fs/ubifs/orphan.c
index 85e467646e..04e6fa266f 100644
--- a/fs/ubifs/orphan.c
+++ b/fs/ubifs/orphan.c
@@ -601,8 +601,10 @@ static int do_kill_orphans(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
 			/*
 			 * Check whether an inode can really get deleted.
 			 * linkat() with O_TMPFILE allows rebirth of an inode.
+			 * If there is no inode node, a previous recovery has
+			 * deleted this orphan, but did not finish its commit.
 			 */
-			if (err == 0 && ino->nlink == 0) {
+			if (err == -ENOENT || ino->nlink == 0) {
 				dbg_rcvry("deleting orphaned inode %lu",
 					  (unsigned long)inum);
 
@@ -664,7 +666,12 @@ static int kill_orphans(struct ubifs_info *c)
 	 * complete successfully). In that case, no orphans will have been lost
 	 * due to the way that orphans are written, and any orphans added will
 	 * be valid orphans anyway and so can be deleted.
+	 *
+	 * A previous recovery may have deleted the same orphans and un-mapped
+	 * their LEBs, and then failed to finish its commit. So there may be
+	 * dangling branches here, as in the replay.
 	 */
+	c->replaying = 1;
 	for (lnum = c->orph_first; lnum <= c->orph_last; lnum++) {
 		struct ubifs_scan_leb *sleb;
 
@@ -691,6 +698,7 @@ static int kill_orphans(struct ubifs_info *c)
 		}
 		ubifs_scan_destroy(sleb);
 	}
+	c->replaying = 0;
 	return err;
 }
 
diff --git a/fs/ubifs/tnc.c b/fs/ubifs/tnc.c
index c9d8935f66..2a9830cdb1 100644
--- a/fs/ubifs/tnc.c
+++ b/fs/ubifs/tnc.c
@@ -1504,6 +1504,13 @@ int ubifs_tnc_locate(struct ubifs_info *c, const union ubifs_key *key,
 		err = tnc_read_hashed_node(c, zt, node);
 		goto out;
 	}
+	if (c->replaying) {
+		/* The branch may be dangling, and then there is no node */
+		err = fallible_read_node(c, key, zt, node);
+		if (err >= 0)
+			err = err ? 0 : -ENOENT;
+		goto out;
+	}
 	if (safely) {
 		err = ubifs_tnc_read_node(c, zt, node);
 		goto out;
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index b85b45a056..a6e1cabe0c 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1246,7 +1246,7 @@ struct ubifs_debug_info;
  *
  * @empty: %1 if the UBI device is empty
  * @need_recovery: %1 if the file-system needs recovery
- * @replaying: %1 during journal replay
+ * @replaying: %1 during journal replay and orphan recovery
  * @mounting: %1 while mounting
  * @probing: %1 while attempting to mount if SB_SILENT mount flag is set
  * @remounting_rw: %1 while re-mounting from R/O mode to R/W mode
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
