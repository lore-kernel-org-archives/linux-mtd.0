Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9941606A69A
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qspi3PnW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3+7ezjo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8f/fLLA1ttgxeX3BVSnHMRrpxIsWtE8KMtPOB+yOlMU=; b=qspi3PnW5RtMzLMqQXOJDIIhld
	Lp0G7DXpfLFHIW9zsg4nf/3w07AD+npQ13iNddHgmC9MfZlxRIXaA+UJ6idXs4N4kIaS3y00+/R6p
	nX0PaW1k3nO3ARymHnUNboKltXnmOwwaHey7upkBvzgisCgBU9vROSQTbFBZaOcZV4TaGISUljbhw
	u+XPjqMPL2kchmuZ/D2vrf8ElboInZJAAnE7jkGi/Pl/xQV2XWDMWaa0dSCtYnKYfgC6Jpm0iWQjE
	mYQr4vInYwSdljw4rEdSdWy3D7tkugsfG787R3mB4BXSA0ovxYSZF8d53GIZ6ToLK3ArVNY/XWqUf
	eC0HOraA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91j-00000003Ruz-1aAe;
	Sun, 06 Dec 2026 09:59:27 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91e-00000003RnU-2aOa
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:24 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-85a5455bd3cso1335033a34.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551161; x=1797155961; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
        b=m3+7ezjoodWHus//eaVA3qhnS7gXjz7lXq8waHgY9fCS7GlDVqbKYqGgIVF3avYown
         UnzRV6FjRUWpvTUwhZEoIW0uxPgUOMl4IXUVoi88Cl/iRK2odsYqIX2cHbSMyWcuzbTn
         tAvGIDNzvZ49GUSBtrFpYsurRnjmboUgtgDMJwV9yRDAUyMq7QDjrnHZSXIOahf250nh
         SPD2eNmoXpTPffGROghYqGPcrVBbV2AkeKj4t/jDLEmuqh3oJWprm8a2FoFp+ssZ96oZ
         QcuLtx6Y44GuC0cmVCFD9JtZEsmBRek//pqZdCTBqV0AnZHzbZysCIsqMx9zpzdADg7j
         0szg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551161; x=1797155961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
        b=W8AJQ3aozNgkFY2u2nhuORpqPa0liotDnwQyNKyrTKzaKFcWei2pZQMcCJLJeBwojC
         WuYrrG1XVB0p1bPLxR/ARbQktk7x5w3okwFpA49dFP5rCE5c4L2btsBpvBn/R2uO5SO+
         UWkevHqkshgzdkrM3heZnoPUR0Ne/XlDFSN87RfOmU3K7rjDa03UrSMyCb8/alKk9xvr
         +eKqlKrhLxlLa7BqBMRd5fvnrxvRQOwNYGG09sNbtGh9u6zCHeZfOEWDOQ9nomEPWxkG
         q+J11z5PieuEvuS4JBJXw2OzhU/jhC8YLtt8Xl4sIbti355qL9aAzHXQtO02dmJXl1Nl
         52DQ==
X-Gm-Message-State: APuU4Z/EQ4AvwIXGsVj542+Rsi7eVWKkk4SLXUq1b4n9NWs6v3gFtiAt
	5R3xFfiXAXvWJA+yHog/3O3VNrxzXVz2wK0vZ4ewrQbDWSzAurkFKsL+
X-Gm-Gg: AZFdTZca/3qcTlyMWDD0jN9hR2nrEAjYTGVZurdqqYp6uZw8cKd9hq+B9PYRF9nzzJm
	zB/wdCpWwOEVgymQymDCq37ZuvdIvHaD8NS7P0MllF3o7XCnjSxFYuFryeTpafUo6WfmuAOa/m/
	TibCSeo9g6tK7XkqUkNDEtQIx5aWmQ4X8CYytuL5BD+45Buy+N9r/jJso/l5OxMW4Z2yV3MgPKY
	3UW+DcoeK9cO2jAueqrj4NSDv0g979CRrxwqt+cJHlZ1HC8XiB3zj0y3vgCTQgeMvjcSp194ICI
	zMmbzBA23csDQVJIuF2XwRJXJi4tw8z5KCcHp4K5wyZ0Xjsh+eYrXHt05P759wLmkN+RG9cnSEw
	GGvRS+lJJImIzUv6Vj3Q2tsJKDtXYB6ZU4sS8tej6Cgbm2LcNA43GSL1mtiP7jMhHob3U3sNE0U
	Cd2Qztg6qZYdmlXmtZkSP3SHettXRxWdBHNYCqby2Vq+j1V3OjaoaYuolePGp0LYel3lXEAXtKd
	LUBGtKBAzulI18qPYTgiXPuf9AC3dn+FH/E+Ci7S508ejMMQgdZFxqJvKub2vLFexGUIQmTE6dT
	lq5+haA2K1Bc7QajqlyeV4xl3Pmlm711B4sXHaXIuLV5o+xrM8DjF40mi5RsHUbAOkg8sQy5W/s
	E7xihhDd2k8Dd5UADPEfV05Xz+ajX0SJJGAG36ZxyYSBPKS8/WALzns3M1sy1tfcDJ2pLBk5fg7
	3V3zBSCSoPOcA+rrR+JGSKZQ0CDXq7mwFwD8BUDf/+lvJDhLn9cvwfVnQ=
X-Received: by 2002:a05:6830:640c:b0:824:e29:e00e with SMTP id 46e09a7af769-863f89bfa34mr7656235a34.20.1796551161572;
        Sun, 06 Dec 2026 01:59:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:53 -0700
Subject: [PATCH v4 8/9] mtd: concat: return a short OOB write before
 advancing to another member
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-8-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015922_671278_59AC47C1 
X-CRM114-Status: GOOD (  15.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a member reports a successful but short write, concat_write_oob()
can program the next member with bytes that belonged to the first one.
This can happen even if the original request fits in the first member.

Return the counts accumulated so far when either stream falls short.
Let the caller decide whether it can resume at the reported position.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 4dec8cc067cc..648136711e44 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -363,6 +363,10 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 		if (err)
 			return err;
 
+		/* Return a short write before moving to the next member. */
+		if (devops.retlen != devops.len || devops.oobretlen != devops.ooblen)
+			return 0;
+
 		if (devops.datbuf) {
 			devops.len = ops->len - ops->retlen;
 			if (!devops.len)

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
