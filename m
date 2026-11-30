Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DF2606A32F
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 08:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KymlcJiV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOY/tHMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Reia/konKmbKg+I7npW+Pnlm/LQdlq7QoXYq2gralBc=; b=KymlcJiVmHVv2HC9z+CtQXyXte
	V9G+Tvzdhv3s3UlXFsBEzWcxy4NzZjmxfKktmxauJiFWC8N9feAbn0RkYKMn8+6LoHZJ8w9FDYwtV
	AgSkAtsp0xI7F08grLoLx6P89yVL4CqYMLHRZNgB6NLw5HvDA1G5xj7Mix6bCAbCMERg8RH/OFRHi
	ndy7f2VgCrv6iM+G3dXyhSUlqrLnmEuFILqQWc8q987LpktomlFWATSk9iDPGp54F4Ramit35DZ6H
	mVNLrVANA/vSObVq61i46wnflvRiJux/36jLccIr/4XNwAhOviCephiukyZw7zX9EzbstAEw+7sM8
	3NvTiAhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwja-00000003kUL-0MCO;
	Mon, 30 Nov 2026 08:27:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjY-00000003kTB-32ti
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 08:27:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FF8460207;
	Mon, 30 Nov 2026 08:27:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4D91F008A0;
	Mon, 30 Nov 2026 08:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027255;
	bh=aPMJi+3bUfmU3er0ckuuS3nuy6gl5/tJ40f6LyAurHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cOY/tHMBLtoIceCJYZBUoWcp3XpmwpwKGLwvkvfYhbQyxTPZ4y1z6uQ7he5lkwGnT
	 DvMlkUCPOeRjC5fNJBL578pJh9k6uT7+cAQLiYXG9gjf/wUsMt022Kp1sVJvLwin7+
	 SnMU0HJumaa4/ViWwG9UxHwLzGa7m/D99it975EqUkfq2r+wNKZc8PvfCbMovgSF2s
	 yGbvzjXjZuNoWhTStlw7wql6eg423Eay4Hr+u4sWWMTsCwnP170vMhA1G8BkM8yYKW
	 9ZcrWmjFWDLhXJxHNaCSRYQLxjrEA/nVTfNw2bB2q+iOUO+SaP3uqbQbxecDem8bmu
	 K7vUUigz/y2mw==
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
Subject: [PATCH 10/10] MAINTAINERS: Add entry for MUSE
Date: Mon, 30 Nov 2026 09:26:33 +0100
Message-ID: <20261130082634.2750846-11-rw@kernel.org>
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

MUSE is an MTD driver which sits on top of the FUSE transport. Make
sure that both linux-mtd@ and linux-fsdevel@ are CC'ed on patches such
that MTD and FUSE related aspects of changes can be reviewed.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6626e026deea..1bb8c7e90f99 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19186,6 +19186,13 @@ L:	linux-usb@vger.kernel.org
 S:	Maintained
 F:	drivers/usb/musb/
 
+MUSE: MTD IN USERSPACE DRIVER
+M:	Richard Weinberger <richard@nod.at>
+L:	linux-mtd@lists.infradead.org
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	drivers/mtd/muse.c
+
 MXL301RF MEDIA DRIVER
 M:	Akihiro Tsukada <tskd08@gmail.com>
 L:	linux-media@vger.kernel.org
-- 
2.55.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
