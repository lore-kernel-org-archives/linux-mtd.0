Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42F2606A68F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 02:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQ4WwaLu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYde8LqO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JQa5pfxZEZlxcZ7+1XKtO+dwo7UBNP0ivR40OPDCTa8=; b=kQ4WwaLuAgJ0Ef5jzAPY5C2fow
	aFlM3Rah2jr/M4pm0SUAf7jbU1iT56XsP13JJs0yEXZC+ZWuUMJVX9hZfiN7xhIRJZ3AsEBJnMShb
	o27dm6CbgfMmUoG9id1zJiAyMuGaOipW0p2k62zOqe++qxw3U/J56m66YQ4lCj1eLGRKMr2EoIKbA
	tReqMaNvZSBZ6yRruJuePNaprEPyYApRFrVqXpKTO8ikggTWmDoBS0gNNGCPDFybISQ7NH9doSLvj
	L8LiUwkQatAHfGFsbhME0ckZsbVSHo/BWK0hnbI47K5kF/izhAvZxgts3ko/56kUNVk+4hJ9CJ99u
	1GDytUcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5bO-00000006lob-0WAV;
	Thu, 31 Dec 2026 02:09:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5bM-00000006loT-46jR
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 02:09:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC35242A8D;
	Thu, 31 Dec 2026 02:09:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A8F1F000DA;
	Thu, 31 Dec 2026 02:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682952;
	bh=6KP0xz8oJJ0COmIHkIxLSxekG9yg5qndIq4sxPeUj/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IYde8LqOn++uygGstLbERE6DK+MkD46qT88hzHtR6+YZsxtrRBuRL48egTr3FPiGw
	 K+NA48VVz7519M5C+nC6OmWcoFadB/KmY0DOz6WAUWN3NbFCcFXmWh/qpfsp/WddMt
	 wZJWSykXy79ItnXV1Dzu8abQjdYE5aOXBxk8qLSRVHmEwQxmfwt/0btAPPYhbuOI0W
	 5pBJDWmfyJzggChQK71hzQg4I/wiIgvFYHurRO/+GUGMfnjoJ/jDCJCo50vm3159al
	 IGAWwQV/+Q0DfXl9WVWy6VTYDbNoNbPagBAgVbhDsENGEKkQcdY+ycGDfTKNaKVzT1
	 TAlI+Q5MzagJw==
From: Chao Yu <chao@kernel.org>
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Xiubo Li <xiubo.li@clyso.com>,
	linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-mtd@lists.infradead.org,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ceph: return -EPERM on inconsistent encryption context in ceph_atomic_open()
Date: Thu, 31 Dec 2026 02:09:04 +0000
Message-ID: <20261231020902.1116488-5-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261231020902.1116488-4-chao@kernel.org>
References: <20261231020902.1116488-4-chao@kernel.org>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
---
v3:
- Rebase onto fscrypt/for-current.
v2:
- Add Reviewed-by and Tested-by tags from Xiubo Li.

 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4a19a00be96f..4e3a5eeb46cb 100644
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
