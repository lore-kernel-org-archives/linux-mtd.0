Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2DC606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y9hCT6is;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTtQWGVi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MyNW47pVgmAlnmBJCTdsoCBVY2kuzAdfT5v6qwcFowA=; b=Y9hCT6isPuBzN9K4c4VmrOfL4j
	LKvNwdEshmgC8jNJI3ujgy2HHfuCxqu8BnAgRikeCCVnvkmUxskH300p6CsdkK5v1o9PdhSKUvs8A
	l+5ulDa7bhK5ejIwUVwzht3AKr6nHxMVG5ndJnbkJBdZYoHiApF9CJ8qyE4crTn5q9Pu1qq7y1C0a
	cdBZKEBvGflS4NA0YEo2GYxno7X1UvpspvfFJsJxzBVKsWE5snfjugrTb4rCY4gErNYMGtbP8VOMs
	8/eDCxeoHkSOYACLFvtdeGUnhbeu8jhLX1XPMY71J9OpKGZaI6boPIcI8dFtJ4LQijQrUNjA+UY7i
	wm3pX0VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMk-00000002AFU-0nja;
	Sat, 02 Jan 2027 06:13:22 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMi-00000002ACx-0BXD
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:21 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f84129609cso11986725ad.0
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870399; x=1799475199; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOdoj7ax80d78kUjah9ucTTSa3H8CzjQtehRYfT/4TI=;
        b=kTtQWGViRiQXdiCg/uPJ9J86V2ZO0XS+ii9kh4fEJTOWjP1Xq6Fdlao1XT1Ft5PVKt
         Ih97tGFcdWeAOLlKOWA8dQcEvND3ffaGzrGKmNm9KAYcPaupD4mEjPVFqbnxXcfBjV0H
         bK313dsGHqp9fmfF3AS8d+aWm01F315RWH4nYhABvrb1Oli6GAV9Kj2I/LNmEyTRtP7F
         8Wtcw22N4yNWAIqucOxDEUMD5ZRS+c10xgsVm6Z81H/sPTDdYdiZS+OMZRtnfWNISDr0
         Vmd8S5vdiPk2Vr8Gt9dVf2MJ15DtYTw/0wJgHvxHKAV4d8QEflg5v2lhvIr56T1rI/nA
         0szg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870399; x=1799475199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOdoj7ax80d78kUjah9ucTTSa3H8CzjQtehRYfT/4TI=;
        b=kE4xDIDo41eiDo+87knIQWbPm8GbxJmOYgizM9WeBD3RkaPqaodbuaRKDaQ2ZqnhJS
         7mvzCYH20tkYs8a5Fr/+wR6YtVMrISrGjeiSgAry5edjwTXI5XqP9qXwUhrMnsvf6Bhq
         xnSKDoR/OKqjgehaJK7WH9YcZDU+Q9qFlmCzsXFDMowRo3Dbi205SkGuOB8YpN+MLeHM
         0T9v3CHuawzDy/BGq6CF6zpN4SshUgB+pA0NlanNrfRlRdpVVeJGEv0Z6sn+lPf5EIkq
         CnkcyqkC1OzAlfAmlNRmmdl8wzJ0NKRqSaK5FfKI0Mt9pkO2O7X+0HJ1RBddn6MuLtoM
         mh9w==
X-Forwarded-Encrypted: i=1; AL+hErHmDjdahWrsi4oal6nKXlf20/1UYJK5tafCpiXYrJw6Wk//l2Ji74gLXrlKr0DEc0Sh/mC7EJXqgcA=@lists.infradead.org
X-Gm-Message-State: AB4q+uH9dEnFjnJHR+kEg/RD3IU0GIMnvtdg1ad77+5WtXdDrGjodG+R
	Y9Jqs69dAbH1wq8gJREcdssVgdRArum1DdxPT1bBlGVUNLWA9LMBe2tF
X-Gm-Gg: AZFdTZe6gmCjpQMXRDS9zUdUnJdStfmQIxfnkBWU3zPjTFkkxJolvoJLhprHB1FFsWq
	wvZrP54VaIbjh6djHRaOlF+Eg/kkadGiumag7mdhQdNLtZZ/uYQisf//Qutkg5IJsy6EBES+BaQ
	DbZejPfB6DmE2uiLglDS/Yvju9Jmg5XnZc4exwlKCWx2vt/aJxbPK6pk5UishRnNNrXM4LZPivT
	cIpzvyzjg8M6sAFlO3TMBDYXije9gFsvZRXFoMs7MP8t3SJRkWaKFDNm8LiXJXEFYPXHLDSFdeb
	rfy14VG+ljRnhoI3+f/gk1Rtgl7AnwroOMrBODdxmKwup4j/hyCd0jwjYDujTM5eLmppa1xMLrR
	xbDik0yXLRWJzppjaWFRi4SdPkaSAiJcATOv2UQ9pWq101cYRNuQTbM1tCzcNX40mCObtr9T54Y
	90u1OM4g2dZQW+MgJkJEgzG2pSEN0PXc0ktO+0fDiLwjn6UK7jY42dJwLyen4/oKqljLq8TMoUK
	XMWqZDo9BipCZ1OIHEkiVpgixTETPqrQe0TMYe8BDI3R3nUItbLe0M2w87naLzW9O18UspqEwWJ
	1NwpxoTbn8xOOKI+qiDCkzszcqpDS7yjT4GT25zxEF4mJ/yK7vLoiszk0aVsOQdoWDBi8hZFszO
	KzYXjuFqOOflgQVoXCRaBo/fmbMVWYdQ=
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr44587264a91.4.1798870399094;
        Fri, 01 Jan 2027 22:13:19 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:18 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 8/9] ubifs: replay: don't miss a dangling branch behind other names
Date: Sat,  2 Jan 2027 14:12:03 +0800
Message-ID: <20270102061205.4041-9-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221320_175091_F560C95C 
X-CRM114-Status: GOOD (  18.64  )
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

The garbage collector may move the node of a directory entry and un-map
its old LEB before the next commit. After a power cut the index of the
last commit still has a branch to the old place. The replay knows about
these dangling branches. When it adds the entry at its new place, it
also removes a dangling branch with the same key.

But it may miss this branch if three or more names in the directory have
the same hash, and so the same key. fallible_resolve_collision() starts
at one of them and looks to both sides. To the left it looks at all
branches with this key. To the right it stops at the first name which is
greater, even if it looks for a dangling branch. And ubifs_tnc_add_nm()
looks for a name which is less than all others, so the first valid node
is the end. If the dangling branch is behind it, it stays in the index,
and after the mount UBIFS may find it instead of the right one. Then a
name is gone which was synced before:

  UBIFS error (ubi0:0 pid 1): ubifs_read_node: bad node type (255 but expected 2)

So look at all branches to the right, too, if nothing is added.

It also takes a power cut between the garbage collection and the next
commit. With random names, three equal hashes are likely only in a
directory with about a million files. But the hash is simple, and for
alal, alba and baal it is the same.

A model of this function, with all combinations of up to four names,
goes wrong in 4477 of 22376 cases before this patch, and in none of them
with it.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/tnc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/tnc.c b/fs/ubifs/tnc.c
index 2a9830cdb1..1380db5c66 100644
--- a/fs/ubifs/tnc.c
+++ b/fs/ubifs/tnc.c
@@ -1009,8 +1009,12 @@ static int fallible_resolve_collision(struct ubifs_info *c,
 			err = fallible_matches_name(c, &znode->zbranch[nn], nm);
 			if (err < 0)
 				return err;
-			if (err == NAME_GREATER)
-				break;
+			if (err == NAME_GREATER) {
+				if (adding)
+					break;
+				/* A dangling branch may be behind this one */
+				continue;
+			}
 			*zn = znode;
 			*n = nn;
 			if (err == NAME_MATCHES)
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
