Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46951606A697
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 08:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GpPHXjQG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzhJdt/S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y18GvUIInci/W8/9G0LaPhblXuKP76GjXBb3OOf4SWM=; b=GpPHXjQG/WRXBsjLwAySAdBd9o
	7B9Zwm6IAYIfUQMl5qzPdpw657LkV/RBkVha9+kFms3pxQjLRDoSkjMeVPOQZ/bV8EP39lVe/Vase
	PJgzArHmD8NEhVuhXvBxMrWAoqaHIf6kH4iHNdT1PGexn0fpc5pg8FD+9SvOtcLa6v4kgRX8QPT/v
	4ZBawL9F9uO3zTeyTX0JMEEGpC7jxlHCWT9/Xns8YwYTqzsHmAaAsXlGWFLkF8qZEeaOcJXCy/nQh
	4hWl7+nd/q36rHwjRhMOt6rj5Xjty9+Bf9jWZKfdFhWrVbBXV3bgNDz8u0eK5PlcNiPhRBdnlDTUM
	UtcEetwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipEy-00000005Erj-26GA;
	Wed, 30 Dec 2026 08:41:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipEy-00000005ErD-04pP
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 08:41:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78359446CB;
	Wed, 30 Dec 2026 08:40:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3AA1F008B4;
	Wed, 30 Dec 2026 08:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620059;
	bh=BwdQRfec91LTgHcXEfeE8e/LnHBRYMVriFJcfch/sx0=;
	h=From:To:Cc:Subject:Date;
	b=XzhJdt/St7gX85qaSNjakbhuu0AoQGYzd1cUaik5jM6iGW75GRqEzdDcolDBJIPCq
	 ICCs4cXbBqghy1EX09PmoJiXDRW52Ufsh1SV258yVzqEv9GLAtR1+sKL/CoWkLeP/A
	 t0vs/OJQsz2NLTgZBNVsNtG04kn1G87xgE5pPBVMIhYpm6t00rUelHoJO3bYSrs22j
	 MyCrMN/JguP67V3lGsfdzTI9UQtFnARKSwwkTf+6nyI6CAKDRv2ii14RxPlApakf9v
	 3R//gk+Y0+RlhehsvNIyQsgyH45xrHB4n7U3TNUsSgmUK4tHONdlDNLUmNVe4q601z
	 pU4UdMs4vrMUQ==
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
Subject: [PATCH v2 1/2] ceph: return -EPERM on inconsistent encryption context in ceph_atomic_open()
Date: Wed, 30 Dec 2026 08:40:52 +0000
Message-ID: <20261230084051.3372853-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v2:
- Add Reviewed-by and Tested-by tags from Xiubo Li.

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
