Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E735D606A33D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fYEa8amL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSRZdDwg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ElmUJFrjk3YwZYK8bxAFoHhp1MpKWbWw2ko2dU0UE2M=; b=fYEa8amL318L1lGGHoN+eymbwz
	eRZO9mUssg76cqk+wjzNiG1YlDFfnXomN4ede6uJXv7W7T0PMFctznH0jPdsj6yaYOvAqyeYloLAh
	+etSKB0wJazOhuH2yeD3N9kIsenEogHYGIBMprgwcLSM6pmaHMcDTKW7bVWFPgzLrZxRgKGe9EgXF
	SKDBjyaEmfEvW6rrHvCEp0yBpYI63Mf4GqCma4lFSR6xONieEwn5rSuh6FiFdu63vp7ggRO5+qmaI
	N76kMcM6yo2qagzk1DsFkcGHY9cS1m90/kSOLMB/C3fvTCVI4LtBxcrEybsQcp7n1Udz9xr5ClLJU
	4ma/fAwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWiY-00000002L6k-38X6;
	Fri, 18 Dec 2026 12:05:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWiW-00000002L6R-3fIj
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 12:05:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFFE54038A;
	Fri, 18 Dec 2026 12:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF0F1F000D9;
	Fri, 18 Dec 2026 12:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595543;
	bh=vrb9l9DbJbWWqALoy3DH8jCPiIL+q+Qokmo3k4TiV3w=;
	h=From:To:Cc:Subject:Date;
	b=CSRZdDwg2q7Rsw+2EjkNtEeUIglQFcRrXeayawOucqq782//zNUjyhrT8ZpFFqFpj
	 1k1GPkQORqSNysvL7CjQg2fkvk0snJrWbtNH4wt3lQIUG0dKMRc2V91iR4IOz71Wmb
	 JbuTumzsQBqQxbWOVhLYqteaTYfyTN8hRL0/gFnaRy4xRIqPw8rYApSaWJj2ERM+Yz
	 e3BWCEY4HE6yWLVvWhBuQceP3M+EOkIppdGUQ0xWN9PHXX8hdlIMr5BEaMxPZt6ZGL
	 NrMkPExXTLgiTKyE5qvZ0qQQKaGF66JpVwHwiwp1fyo9vL1ShV0/f8WVx1YoiJEi6M
	 TErcjky2B0fIw==
From: Chao Yu <chao@kernel.org>
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-mtd@lists.infradead.org,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption context in ceph_atomic_open()
Date: Fri, 18 Dec 2026 12:05:34 +0000
Message-ID: <20261218120533.2866891-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Yu <chao@kernel.org>

In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
still 0, so jumping to out_req returns 0 without calling finish_open() or
finish_no_open().  This triggers the VFS warning
"->atomic_open() left file->f_path.dentry unset!" and returns -EIO instead
of -EPERM.

Set err = -EPERM before jumping to out_req.

Cc: stable@vger.kernel.org
Fixes: 94af0470924c ("ceph: add some fscrypt guardrails")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index bbb986781891..49b6e66d2577 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -992,6 +992,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			pr_warn_client(cl,
 				"Inconsistent encryption context (parent %llx:%llx child %llx:%llx)\n",
 				ceph_vinop(dir), ceph_vinop(d_inode(dentry)));
+			err = -EPERM;
 			goto out_req;
 		}
 
-- 
2.49.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
