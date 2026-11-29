Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B6F606A31C
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 21:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HJqwLwcO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oZ0b9EJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=axSYYuBvVM5MSWVVwGh3y7PEMntJJbt9PPKg2OZunkg=; b=HJqwLwcOUAYC+UrGVUQNUnWJoz
	sCxmBA8SZSMF4qgM1MEF6R58gZHATRXDfqIQ8X542wHT1z3w//iADAa7C4YdlsXcYSKulxjQDXfr4
	DmSVB2POaB7KYcykvOqrfB0pyb1Ply9RV7W4Jl679Ff1AEBsbKjAdArpj2otb5pv23aOgyIopE7mY
	WEAarh+OaFxsvJgZJ/ztzzPeSI7t4pkd8dBW4e9zuoA8tfwKuMtyV+zJ6JqBvwofg/fH9DTSjpBMX
	4sYfHA74BN96zHu8FPUJ/ii13SgAjdplD5fq8zEIQkSRBOLLi2bAQYeTxyRXXFwqaGN35BYv9PcJL
	XI6Cs0zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmMJ-00000002UoO-1gTh;
	Sun, 29 Nov 2026 21:22:55 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmM9-00000002Uo4-3Qku
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 21:22:49 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1565211366b.2
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 13:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987364; x=1796592164; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XBOD70DkDsqjJCrdSA5y5tXHdBATNKntCu8omzPhsgo=;
        b=oZ0b9EJ7wENwKW5Exz7IZTQzX39mHipeHBkXYWICeJrsbYTq00Cf7/WlZ1y8bvLYSQ
         40mGhsGzFaPx0oS96Z4eqFIGgi9rwLcFyHkMAYv5W6J74n1gYAP/EM9VFRgsZh9w6f+h
         TTNE0fSmmKzjaPwCZyhpxsVxlfXC6eLcxendls4A53HEJoaCtYpe6V5LQNsWwDRVuDAA
         W2G8g2UKC/UtGy0mzkDOaXEGQ5QsvfyaGMhmpNRDCNka7/uVc+RvxpTVqGahfuN3WJhb
         QCywffjASc2smRF0pIdUeee1K0zS3xwiFsnEW9nna6rB9F8FYd2aPgTPi7yVAy5vIQp7
         vuAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987364; x=1796592164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XBOD70DkDsqjJCrdSA5y5tXHdBATNKntCu8omzPhsgo=;
        b=iQEGS6AsnatnyMAiGIkloqjNIYb8lFf3EsV+htBujFSY69yAgqrZIU4GAbt6MV0YM0
         SuNYDnPw2yspzeo4aRxx9hBdEm2xswHi7oooaB7ArZpaM6umXt7eqzmwiUjbpe/aFV4v
         I50TSxtz2bcO9eutGDyjzJuSLnznAYWoZYwbij9uoX3JewkWnO1pBgukqzENl4Qjm7CJ
         FS8DmTvZqOBfjFfEzLk+vtBQj6buKyTF1fIxHQJcYtSbllhPseAxGMDP3GcyiqVGLLg5
         ZcSfGagBRfqW0XtI1czUcGLeO+G2eJut8OXPSUISARiD1BFKseiC5FbHGLBfL46T7QHu
         fMcQ==
X-Forwarded-Encrypted: i=1; AL+hErEieKG+bJYiYGM3Uq0IbvkgXBqK89CEICKDgKx6x7cZnwDN4+bBM0GME3IbnJFceecWj6S73zJvhiU=@lists.infradead.org
X-Gm-Message-State: APuU4Z9U4xTiFxB32n82UJYlhCqlXoNqvPGqCZ7XgtJOXqzjvvEBZzev
	XDQwfRS0AQoswAIHi4joKj6cNrG4g3etzqmPEJmJNEax3ZoWlZK3SJVONfWIh6SaPg==
X-Gm-Gg: AZFdTZc6m7Ii3wF8V2YGTU3rjanAl/KnX42VPFu7shsz2FIpmoTKfPDCOBoGOxUQmKy
	IrgUhYVS+TSAjD6tzg84EtOehZF1yiSohMFhPyzB5D9XQssBh0XDEnxyygXyM5q2ONtzpCl9ErM
	+iwjN58lDqvEzMlzvhXiCgD9glbw2I5l255pmzylhdwbTnbt48tbIzGSJmh98wJPbjgJNwUbVRD
	uO06Fu1VmDC9mWAPrThNdPI53mrTfN+3dn8ew8VLMAFlOFtNgN+7MXnmjF193vbb1F7QNkZDUDA
	8nEFBWmxGwVGPJvm9ULrw6nM8woSuZdf9kU9qyYqqO5xh9G2JUUZvVExDpoB+po702LG8Jemgr8
	WSTwQj+/OlCZT5jrzFwRGT86Ah3piKGWtE9M1hkox2Rz8unEjNTg0sMRL9Ho5eBQdreCQvrA53x
	M2Z6D9iqGfZ3v2nCMCua75iCs0qlHce1rnoeJ1xP6nl1iLoqFcC5Iz+nt7UjETFiIbGsCAjmdGR
	kpa/HyjbIpBjXhLxmOa6D/jIYCtQiqok+asOIHVRSNROaQptB09ZxTHWmbUk8blwXbKyCfESSGw
	5YVdUZ3cm3AJIQc8UB6OTbvavBcRuAC9GEaAtzf0KEqwUEhKoxpsHsJVKjYuxMW7Qxjn3Qq3kFF
	E4Gf8sBepTOtxK6aPw4IYJI0j6+8aO4Io+pfGV/x/ZUIv/paEhQwPBNrUniTiYsMZJ1QF/QMkby
	PtebU08lvYgBzDufXUdG0ZYu0uji8URopZSSvQJenaWZ2UqEUXgHZOYrasFxIZMuXQIx8ME26ua
	Lea7NFBL7fyBYxp+Iiy3e1o655vHHOQzEmo4Xav923y8OWnsmxpklEUOjIzUfc1+lkuYhipu284
	vfoRbraLmWt0
X-Received: by 2002:a17:906:688a:b0:c41:4d5:e97c with SMTP id a640c23a62f3a-c513aaad0b5mr1877574866b.37.1795987363504;
        Sun, 29 Nov 2026 13:22:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1085343866b.11.2026.11.29.13.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:22:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: concat: include <linux/mtd/mtd.h>
Date: Sun, 29 Nov 2026 22:22:42 +0100
Message-ID: <20261129212242.3471386-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_132245_877214_F31B027C 
X-CRM114-Status: UNSURE (   9.49  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 59509da0cb51 ("mtd: Move struct mtd_concat definition to
header file"), <linux/mtd/concat.h> embeds a struct mtd_info in struct
mtd_concat, and its declarations use bool, but the header includes
nothing. It builds only after <linux/mtd/mtd.h> has been included; a
file that includes concat.h first fails with

  include/linux/mtd/concat.h:19:25: error: field 'mtd' has incomplete type

Include <linux/mtd/mtd.h> in the header so it can be included on its
own.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    Found when OpenWrt's out-of-tree mtd-concat driver, which includes
    concat.h before mtd.h, stopped building on v7.4. All six in-tree users
    include <linux/mtd/mtd.h> first, so no in-tree build fails, and the
    patch carries no Fixes tag. A file that includes only
    <linux/mtd/concat.h> fails to build on mtd/next with the error above
    and "unknown type name 'bool'". With this patch it builds without
    warnings at W=1 for arm64 and for UML x86_64, and so do mtdconcat.c,
    mtd_virt_concat.c, mtdcore.c and mtdpart.c for arm64.
    I used Claude (Anthropic) to help write these patches.

 include/linux/mtd/concat.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/linux/mtd/concat.h b/include/linux/mtd/concat.h
index f8d4d6ac1..337769b4f 100644
--- a/include/linux/mtd/concat.h
+++ b/include/linux/mtd/concat.h
@@ -8,6 +8,7 @@
 #ifndef MTD_CONCAT_H
 #define MTD_CONCAT_H
 
+#include <linux/mtd/mtd.h>
 
 /*
  * Our storage structure:

base-commit: b3b86fbd14b98c6a1786308ba0ecd666827dcb0e
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
