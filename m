Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C421F606A68C
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 02:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cV6p0YI8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuhORmOR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=leG6kd6fLjb05C30yUEP6PxjI4da4R+Uw9mE7a9dUxs=; b=cV6p0YI86QMPIKditp7zxCtO23
	A2a5gp/q2oj/QhhcCMN+UUzxdQXbOpIf/rM4BtMU7+jJ3e/J2NMXabVRYep3BIkAmOqqfa0lp2PWz
	rMbTJ7xPgAeLX3UHg670o+PgBRVMT87X1onsc7NjKhx1LTiCfBay5pUXKYSPL5hanZDxb1zKd1ddA
	eSNk4Iqj4SpCfQi2vYS2kxFWKqDxvsDiuW3yIGKDYze+9jwCYje2NO66WHS4j+GaWLP32EqkVXg2g
	c3gD7fXqHQVXdXTqV9gDCEuS3NXOt3Vo8Htuzj0pXoyJGBabgYuYNE+1WAQgXBMhrrx5XB9k8qaa8
	aPgE9Q8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5bM-00000006loL-0DMq;
	Thu, 31 Dec 2026 02:09:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj5bL-00000006loF-1iau
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 02:09:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB90B43EE5;
	Thu, 31 Dec 2026 02:09:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F76F1F000DA;
	Thu, 31 Dec 2026 02:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682950;
	bh=1AhV0yZRKHLaYCLwk81Z5TpgaMAInt6WpQrC5mrghTc=;
	h=From:To:Cc:Subject:Date;
	b=UuhORmOR5zkgVSBBF1hhaxsA6KdrSMkCjjzSco18sL/wHtUGW1dg/ozhtmCELqGL9
	 rsVAvRbOpYbsvy3crwuTdADGvRKxqvGZobkYjFqVMTxoJ60X3T3q3mWdSm6YuBzlHt
	 cDpI0W8b5JdX/RLwyuCbm/EgMwcY6WA8TMndbooDC6jf81XNjdGIfWY7HTTF7G/ErU
	 of1C/b8+iSHo4EOReSDYJ0+VMtZLMWPNC7qY4L/cQ/ib6A7YeaG/lIMcBo2ScmLw7s
	 iWdDIXZ6YAepSe0ek0SV4syhaJ3g6m8LNjlaqbtfENSMUtIR3lCDZLXHY2J8wSajYZ
	 MwsJpbPaRRy/g==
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
	Chao Yu <chao@kernel.org>
Subject: [PATCH v3 0/2] fscrypt: propagate errors in permitted context check
Date: Thu, 31 Dec 2026 02:09:03 +0000
Message-ID: <20261231020902.1116488-4-chao@kernel.org>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, fscrypt_has_permitted_context() returns a boolean and falls back
to "forbidden" on any error (e.g. -ENOMEM) when retrieving an inode's
encryption context or policy.  As a result, callers warn about an
"Inconsistent encryption context" and return -EPERM (or -EXDEV for
link/rename), turning transient failures into apparent encryption policy
violations.

This series fixes an independent bug in ceph_atomic_open() first, and then
replaces fscrypt_has_permitted_context() with
fscrypt_check_permitted_context() so callers only warn on and report -EPERM
for real policy violations while propagating other errors as is:

- Patch 1 fixes ceph_atomic_open() jumping to out_req with err == 0 on
  inconsistent encryption context, which triggered a VFS WARN() and
  returned -EIO instead of -EPERM.
- Patch 2 introduces fscrypt_check_permitted_context() (exported with
  EXPORT_SYMBOL_GPL()), converts all callers (fscrypt hooks, ceph, ext4,
  f2fs, and ubifs), and removes fscrypt_has_permitted_context().

Changes since v2:
- Rebase onto fscrypt/for-current (86d355d34e65).
- Add cover letter and base-commit.

Changes since v1:
- Patch 1: Add Reviewed-by and Tested-by tags from Xiubo Li.
- Patch 2:
  - Explicitly list missing encryption context (-ENODATA) and unparseable
    ceph encryption context (-ENOBUFS) in the commit message table.
  - Mention EXPORT_SYMBOL -> EXPORT_SYMBOL_GPL change in the commit message.
  - Drop Cc: stable@vger.kernel.org due to backport conflicts on v6.12/v6.18
    and errno behavior changes for invalid/missing contexts.
  - Fix 6 checkpatch --strict parenthesis alignment nits.

Chao Yu (2):
  ceph: return -EPERM on inconsistent encryption context in
    ceph_atomic_open()
  fscrypt: don't report errors as policy violation in permitted context
    check

 fs/ceph/file.c          | 17 ++++++++++------
 fs/crypto/hooks.c       | 38 +++++++++++++++++++---------------
 fs/crypto/policy.c      | 45 ++++++++++++++++++++++++-----------------
 fs/ext4/namei.c         | 18 ++++++++++-------
 fs/f2fs/namei.c         | 15 ++++++++------
 fs/ubifs/dir.c          | 15 ++++++++------
 include/linux/fscrypt.h |  8 ++++----
 7 files changed, 93 insertions(+), 63 deletions(-)


base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
-- 
2.49.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
