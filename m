Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915C4606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DiWszDwF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjA71yUY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bwU/nDvfUk8UpZaBVFCij6EKCrR48iO39IKp+uIynvw=; b=DiWszDwFfeoYX/R4aV75VqQFKh
	lEK6lAwNwFBhz0MufVKrqpAqz9MORlqPpIho3yfqPoGpBs8PmT5mCYSQMEsXqqqupV+Mdmlip/dBO
	nULzoIytqjcWkGo7fkEgF0zryZiPK1dX4edic+e/Y9YjQV8g0OAsDkme3KvBZpNXaZyz2tEo4u93P
	+ctKE/BQcrZsNRPzt1tahJgpW6gUT59jYIWxlu7A0hP36BOymWDBaTPH4ZulbFxgJDQXYUpx0EJwq
	lc4MIo54zF+vtcy3SlUqm+yVCuNiyIJYsw7sG/R2edPqYsG1EoFZ7KGkFhJKcC5HhTJaq4qwZazoV
	Pf2OEdSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMn-00000002AJC-1HN9;
	Sat, 02 Jan 2027 06:13:25 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMk-00000002AGB-3qAg
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:24 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f2374fa7a5so443009b3a.2
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870402; x=1799475202; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT/datcLCcjUUMaDd/KcOw+ZKPT60tFnNYp1tkcnVOg=;
        b=WjA71yUYYCez97+neqWsy5Q8VBB1uWESI+zsqXNfxOXX+7vPDYhRmkJCTk+czrfIXY
         QuQD3xGQCh4HrEaqrbaRRmB4zAlXNgAOc8habs034/Z4QYizAu6r224XxFghJ6OoLwdI
         oXRrzhd1IWGY08RU+1wZQ6Zzz/traKf1tBrwdsRRkuXWy4rUcIPspCGYYHGS8qyyddVL
         bBKfwdI61U2iNNxNxig7edponWv1uSiSh2P3RHpaoP4bF/i0pfDAlkhSH/5IybU9VSsp
         7DBnmZeUxU8at+ebv+2ByAJU4dKm2EkfRJ5eiExAl9Pw4UWXWIWcY+oryhHqLWm/Y1os
         M1xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870402; x=1799475202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KT/datcLCcjUUMaDd/KcOw+ZKPT60tFnNYp1tkcnVOg=;
        b=aNnvGLxWmESn1pOzQuFFaWptKbBvNCQKemzoxa5G3GXWYf0VndSsMJVlI+2QNtTlyD
         9MJRMpukzZiN1N3NEd/92LPtoIf/1W18zwI1KOCjfNno0lLmA7o7ZrUpokYJHOwPIc6Y
         AlfXWeab3xw25cLF2oEmTlZKTOsHTt72CjnoTBuB9XhTH4UqlfqMEzTw0+UsT6AomGJl
         BNp5RF5IAr/kfYS18qUb569ALvz/AKC+1I050DUpS7kbjYnp07kM2PgJ89Ie7NY8cfIj
         gYhd3qQ+oJ4zfIfuJ9vwHzyWebZOWAn74BwSSPCcgHCGnq2/MYVmR7lI6kZtY6BXC1Y+
         UM1Q==
X-Forwarded-Encrypted: i=1; AL+hErHxC2GeK0cpgsnT6a1rJ3vMU+I13y2ikS/P6RbBAbbOUD7Va8KARnkIJEnJa3ukr3/NTXWDfTSArXQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHk09kEr0vqYoQnUuQh+D71nWTXzemZERaJAbm6J8RlRFzeaeZW
	N4Q5JUWlIUixGch1NV3HtRrZAAefUU08sgbG2w/mXD5WaXPpPuH/8P2vjc7yiw==
X-Gm-Gg: AZFdTZf1Jx3qL/eZi0N8t1C1iK90dQ5905iSIyCqm/yoEDFzx2v6yW18U0pWi/b5D6J
	ukR/0bBFTr97EFf8w2c4l6yDQMVAqWH3BuCdGCN0Bxifq3hKSMz3vVTdfuceETc04yybNlVrQZr
	HL7YS0FFlzVNjOYyuBSgvwLKKTL8EiGhE60+GDvzs1l5NAJ6qUf7M6a4xdA88e5AvS+H18xcAfR
	7CcdAE1If2BFFqCdJXwEhtbfzwm48PNakThm6MVyQcmICCKOdEEHmKbBqIkI6ewN1qAEbQxX0Io
	oa0p9JhNMMdshu8gBVkmrM0XV7wuGlFlGfXcNyAdGSgpGoP31LMD4BEEV2GIzJJHz56Z57DMMyb
	wEwmJdTpJ3Lo20FjgTufyxvTGPZU0xusHlXaFuF9Hx9te9ggeMVjyuwWgRLd9VTpxNV0Kn5QbY+
	EdbI2QDyeDvHFIY73Mj32r6RvYKj50UWQGa0QWpUAEoinRpJxS1gr605k6RFDowt7xHBNxy8idi
	cDygBQ2meCWHwuqp1Tqj2axfO4+1nBVE+QtK0OxxkhP0mFKJ9izG/uZ+ZPLiHS9BHdez3Hg25SD
	Ut/iEgXsbpixGOYQWEoIEGDIBBtZpNJJpqf2X6+bqNRmSo7lg+OtbS/XF+ZRYt3RI/amGyAuOgA
	yCYj0q9IU72klmNCOg5yatjsWLSe8
X-Received: by 2002:a05:6a00:1395:b0:8a0:8282:6462 with SMTP id d2e1a72fcca58-8f274dd6d9cmr43226835b3a.3.1798870402158;
        Fri, 01 Jan 2027 22:13:22 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:21 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 9/9] ubifs: replay: accept ECC errors behind a dangling branch
Date: Sat,  2 Jan 2027 14:12:04 +0800
Message-ID: <20270102061205.4041-10-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221323_034540_3FA8356E 
X-CRM114-Status: GOOD (  31.84  )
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

The replay starts with the index of the last commit. This index may have
branches to nodes which were deleted or moved after that commit, and the
garbage collector may have un-mapped their LEB already. The replay knows
about these dangling branches. When it looks for the name of a directory
entry or of an extended attribute, and there is no valid node behind a
branch, it goes on without it.

But if the power is cut shortly after UBI has started to erase such an
LEB, UBI may map it again, with garbage in it. Then try_read_node() gets
-EBADMSG from UBI, and returns this error. So the mount fails, and so
does every later one:

  UBIFS error (ubi0:0 pid 1): ubifs_leb_read: reading 59 bytes from LEB 11:2048 failed, error -74
  UBIFS error (ubi0:0 pid 1): try_read_node: cannot read node type 2 from LEB 11:2048, error -74

The garbage collector does more when the file system is nearly full, so
this is where it happens most. It can also happen when kill_orphans()
looks for an inode which is gone already. @c->replaying is set there,
too.

So ignore -EBADMSG while @c->replaying is set, as ubifs_read_node()
always does. try_read_node() checks the magic number, the type, the
length and the CRC, so it finds out if there is a valid node. Nothing
changes outside of the replay and of kill_orphans(). After the mount
ubifs_tnc_locate() uses this function to read data nodes, and this stays
as it is.

The replay can't tell this from a real ECC error in a node which is
still in use, so it may remove the branch to such a node, too. But it
only removes a branch with the same key as the entry which it adds or
deletes. So this is an older entry of the same name, which goes away
anyway. It can be another name only if both have the same hash. A wrong
CRC has the same result already today. In the same way kill_orphans()
may delete an inode which got a new link, but only if its node can't be
read any more. Up to now the mount failed then.

But now the replay must not read such a node twice. Its cells may be
unstable, so that one read finds the node and the next one does not. (Up
to now the first ECC error was the end of the mount.) ubifs_tnc_add_nm()
does two reads: first it compares the name of the old entry, and after
it has added the new one it looks for a dangling branch to remove. If
only the second read finds the node, the old entry stays. Then the
directory has two entries with the same name, and readdir() goes from
the first to the second one again and again. So remove the old entry
first. ubifs_tnc_remove_nm() reads the node only once, and removes the
entry in both cases.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/tnc.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/fs/ubifs/tnc.c b/fs/ubifs/tnc.c
index 1380db5c66..ab1f489f3f 100644
--- a/fs/ubifs/tnc.c
+++ b/fs/ubifs/tnc.c
@@ -487,8 +487,13 @@ static int try_read_node(const struct ubifs_info *c, void *buf, int type,
 
 	dbg_io("LEB %d:%d, %s, length %d", lnum, offs, dbg_ntype(type), len);
 
-	err = ubifs_leb_read(c, lnum, buf, offs, len, 1);
-	if (err) {
+	/*
+	 * During the replay the branch may be dangling. Then its LEB may have
+	 * been un-mapped, but not completely erased, and -EBADMSG only means
+	 * that the data have to be checked. This is what we do below anyway.
+	 */
+	err = ubifs_leb_read(c, lnum, buf, offs, len, !c->replaying);
+	if (err && !(err == -EBADMSG && c->replaying)) {
 		ubifs_err(c, "cannot read node type %d from LEB %d:%d, error %d",
 			  type, lnum, offs, err);
 		return err;
@@ -2460,6 +2465,19 @@ int ubifs_tnc_add_nm(struct ubifs_info *c, const union ubifs_key *key,
 	int found, n, err = 0;
 	struct ubifs_znode *znode;
 
+	if (c->replaying) {
+		/*
+		 * Remove the old entry first. It may be a dangling branch, and
+		 * if its LEB is not completely erased, one read may find the
+		 * node and the next one may not. 'ubifs_tnc_remove_nm()' reads
+		 * it only once, and removes the entry in both cases. With two
+		 * reads this name could be there twice in the end.
+		 */
+		err = ubifs_tnc_remove_nm(c, key, nm);
+		if (err)
+			return err;
+	}
+
 	mutex_lock(&c->tnc_mutex);
 	dbg_tnck(key, "LEB %d:%d, key ", lnum, offs);
 	found = lookup_level0_dirty(c, key, &znode, &n);
@@ -2512,23 +2530,6 @@ int ubifs_tnc_add_nm(struct ubifs_info *c, const union ubifs_key *key,
 		ubifs_copy_hash(c, hash, zbr.hash);
 		key_copy(c, key, &zbr.key);
 		err = tnc_insert(c, znode, &zbr, n + 1);
-		if (err)
-			goto out_unlock;
-		if (c->replaying) {
-			/*
-			 * We did not find it in the index so there may be a
-			 * dangling branch still in the index. So we remove it
-			 * by passing 'ubifs_tnc_remove_nm()' the same key but
-			 * an unmatchable name.
-			 */
-			struct fscrypt_name noname = { .disk_name = { .name = "", .len = 1 } };
-
-			err = dbg_check_tnc(c, 0);
-			mutex_unlock(&c->tnc_mutex);
-			if (err)
-				return err;
-			return ubifs_tnc_remove_nm(c, key, &noname);
-		}
 	}
 
 out_unlock:
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
