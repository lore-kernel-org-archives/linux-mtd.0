Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30206606A33C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 08:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8aMYGjn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgoWamee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=67sSdt37Bi35zNFkYgmvS1LTxQmabB7s+2lF4Qo2f4E=; b=R8aMYGjnGQbARn8S5SChO+krwn
	0VMWseKe9RflGG6izOaG2x1zjGreMdxLxANFSsDMBbFwVnSfQdam3O5P5ZfJLum/DNNWS2Cptjapy
	UX0ndpe5oFRUPnUGxf00jRSmEZXYHNnR9Fsrt0DjObLFBW+y5/MbxIrtEpnZjp5Ve2oA+jEQeq8v3
	bM6nv+89vjlA/u4KLOljJw9Qn3tLkULfI9Y3OmvRKn6uW8iMVL+O59XD82NNv2BJAIXrsXBxHmEdx
	Vjexy+FC54imfJR/OnpSzJaAk2qBOxNRRYZcipwewhZR35dSv0v8l+lOLzSvFHgipA4aAO5Uu0BTG
	+jd4fqjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjK-00000003kKA-2bWx;
	Mon, 30 Nov 2026 08:27:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjI-00000003kIh-2wAe
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 08:27:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28B29611CA;
	Mon, 30 Nov 2026 08:27:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446511F00898;
	Mon, 30 Nov 2026 08:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027239;
	bh=NsGCpQBFoSXRA1Q2zjOug1wpwdX64nT/9tBCgPp0IeI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgoWamee4fFGCKKz9C+X0ldahEupvJZND+dyTpn0UDNF3Ih343po6OW0O3Rh6lK7z
	 uOL+PP8YJktUBnxJRzthO/N/SAHfmD1k7ce4i+O0Gl2UUcLHUUA2fg3+UYNX4x2rxQ
	 5S8dOuNs4ekBzKfJI3HhU4yMJAVhIpPJJ/CSY6Be8e3sAplUzed14qn8PaVY09lSCu
	 edSay2NWI/iorGiTRZS8pUTPIDvveBna59muYvn0j1bTFr0CKr1RUkhf2XnuBOL4se
	 uR29YwlmZz25bK+k4KBydcnjCN1SknFQ7FLKijzG1/rWn3HdHz57MSO4Qv8+2newOK
	 kXtGQvgoL/blA==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: linux-mtd@lists.infradead.org
Cc: fuse-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pabeni@redhat.com,
	kuba@kernel.org,
	edumazet@google.com,
	davem@davemloft.net,
	miklos@szeredi.hu,
	vigneshr@ti.com,
	miquel.raynal@bootlin.com,
	david.oberhollenzer@sigma-star.at,
	upstream+linux@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [PATCH 07/10] mtd: Add MTD_MUSE flag
Date: Mon, 30 Nov 2026 09:26:30 +0100
Message-ID: <20261130082634.2750846-8-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130082634.2750846-1-rw@kernel.org>
References: <20261130082634.2750846-1-rw@kernel.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Weinberger <richard@nod.at>

This flag is set if an MTD is implemented in userspace using MUSE.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 include/uapi/mtd/mtd-abi.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/mtd/mtd-abi.h b/include/uapi/mtd/mtd-abi.h
index 714d55b49d2a..f72d07387b5e 100644
--- a/include/uapi/mtd/mtd-abi.h
+++ b/include/uapi/mtd/mtd-abi.h
@@ -152,6 +152,7 @@ struct mtd_read_req {
 #define MTD_NO_ERASE		0x1000	/* No erase necessary */
 #define MTD_POWERUP_LOCK	0x2000	/* Always locked after reset */
 #define MTD_SLC_ON_MLC_EMULATION 0x4000	/* Emulate SLC behavior on MLC NANDs */
+#define MTD_MUSE		0x8000	/* This MTD is implemented in userspace */
 
 /* Some common devices / combinations of capabilities */
 #define MTD_CAP_ROM		0
-- 
2.55.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
