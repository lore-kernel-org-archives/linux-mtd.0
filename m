Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36B5606A330
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 11:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fmoXLIJt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=VY/Dg55K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lzUZFmtAtk2Rv/QSi4AGIfW7B+8FHbjaZ6evq469fHU=; b=fmoXLIJt6u1aiVC8jxvXRH++zz
	y1p/FqsFr4fo8e3+UQU2BMLlszVMikF7bp30rrd7kfk83JDvGhYD8tLjz/cffRw2i1cQysJkB8W3D
	NRbeYMR3wjLNDIjrg5vdpdcJ0Giuxz9nD79u6HZXYf4Sily0Thd6rtXlEJhJa9uSy6D8rDzgBzGR2
	9SYDK1E8/L9uJHijD5kEPd5zo4gDXAcDE6pQvG973922Z04+FelAZ6hDX4zhpYUXq0V3RZs6ZHYOJ
	3f/BwD2egE6dvGOL500ysOIeZ0YNDxXkMfuITJffIYtc4uyEtBGKmDYujWHGT1ym1l3dRXyUs/Lg7
	d2BNxNKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY02t-00000004RJJ-32fj;
	Mon, 30 Nov 2026 11:59:47 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY02q-00000004RIF-2dib
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 11:59:46 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1534892666b.3
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 03:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796039983; x=1796644783; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaMv/nJUxN9T2G/GVy1CbdjmAtV2W3kfUKFm3mzfTDI=;
        b=VY/Dg55KvfJFKEZ1OAy1BUTmwgKYgE1dV5Dnku5lAFLg7R4Xqka8E1GG3hKkiP4yll
         JpmUjETAoaTtIEEQrhGJXR5tqpC145O+Bo1desi35c85GoqUSCPQCvGauQKL2Hj4uJaN
         CwrbYwGSQoeDG0w+jSv/ap9M3SyJmj42VAm4/V8izh7UVKzPJytdm7SnEQkI+OlMD3P9
         ZNyVjwi+UCe7LRmRiIxjTHZCxMou/yRj9+MmeBUb2AK6Tl3gSGjDfavsTpTxGMIYKYyO
         IX5e2/DfOAsLhc8WojMyT6KIwNug8wEvTenFb2htD5wtuTWDHfTtf+fasNODpTIYauvD
         Nhvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039983; x=1796644783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaMv/nJUxN9T2G/GVy1CbdjmAtV2W3kfUKFm3mzfTDI=;
        b=Jqb+7xLgJD0yJVnzni1ULybZQwTco1KVmbvPFpfzfJ2Ul4JekF9ZDS+dR2i4x5GYQR
         HMFRK5CXzSV5eCAUsNQt9oYtLVptlKl1xqNoVXevDbKCG+1xnHv5p/TgxvpFisBWtEWk
         AXlBZ2CL7BmDKO4ScSW8wamEA8ZPos5qNXDuzV5zq+Wb/8Opx5iMh5K0nn4w37jAQCVc
         Esb6AMPLAfYpol34cSUXv7kBzcHl7TPo4gPWB026NwK7bC+t7exnopb9fe1O4BF9fr9D
         ohpFLGD3dQBcs1n1OJevuUUCdKtuT5JoZsfeknoWEU3yzPcs8rqoPd1Z8AhsUpcQ/bEf
         8vLg==
X-Gm-Message-State: APuU4Z8NP57OcE5puv/XnpQi1of74GuwbIzPlZqnPq7p5/IYar6UPCJa
	fJ6OAMJGUltyDCmNdgCV0CDtOMuXHwZS1mwhvBct6vv3zyiIUHEXOXVja1JF2g==
X-Gm-Gg: AZFdTZduyER9F2wzuBukgt+NEDNBDhSxgmvMxBh3HlYss16RBdSEVZs5Bgwqi9F2jBg
	XBtAGmamnaUCo0SXlI3+li29F0vvMh/Neij3v/8YAdmU6GzgU+30xhCBHrdd4QKiNfHJPPzBusD
	OycQNeW7KXHrBQRA24sXldSiyq15DVofNHLL6KPWVlNlhYZD5oTDYhf2eGqp33LFv6byDDlFlgI
	VXOmgb4fEXpZ/dqEJo7YFzhgNO8p74TGHT4bp+BQ3WiKZ/nsGuzXrUmXY5Q7T6ml244DojUxyDX
	SaQlczEWIM6m96FsYc0OAxCKTrq+agFJqf2Rw72xRM5rSE3Caroajc2Xh7jCe9mX3dsY6ZTcmuk
	mirfzZ662GwKEavl7zzQzx7II1G0hzXiCNW52z65nQ2y5yZlQAVcG/TX50s69WwI7IautJO0Ff0
	VMYLXg94LPlts1YFrRp4b1Kt+o1rGnsGiG66YUnrjU1uqzVZVfWMiAUMWIcMiNNeF5D6obmKafp
	g/8yIEBNiYqMQpWjGxircFbi9IJfHN2p3FQEdXeFc7d/bR52CJLph1DArtdU86SGAKCrnJnVkV4
	VsLRrZg69mnJaHcBGFEUdp9LFFVh2MWiIpbKUIgtHbC+PTf//9tP7+YkFApOEsNeFjgIeHApXum
	E/Ru2lam/
X-Received: by 2002:a17:906:3e1a:b0:c41:285a:46a9 with SMTP id a640c23a62f3a-c513ac9c0cemr1993638966b.46.1796039982451;
        Mon, 30 Nov 2026 03:59:42 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1138018266b.58.2026.11.30.03.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:59:41 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: linux-mtd@lists.infradead.org
Cc: David Oberhollenzer <david.oberhollenzer@sigma-star.at>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH mtd-utils] ubihealthd: fall back to the getrandom syscall
Date: Mon, 30 Nov 2026 12:59:41 +0100
Message-Id: <20261130115941.2639110-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_035944_680147_D4634FC0 
X-CRM114-Status: GOOD (  12.17  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

C libraries without a getrandom() wrapper, e.g. glibc < 2.25, don't
have <sys/random.h>, so the build of ubihealthd fails:

  ubi-utils/ubihealthd.c:15:24: fatal error: sys/random.h: No such file or directory

Commit 1312aedbe0a3 ("ubihealthd: Build only if sys/random.h is
present") made ubihealthd optional in that case, but since the
rework of the configure switches, configure only warns about the
missing header and builds ubihealthd anyway.

As the kernel has provided the getrandom syscall since 3.17, call it
directly if <sys/random.h> is missing, instead of dropping ubihealthd.

Fixes: edc83b61745e ("Unify handling of configure switches")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ubi-utils/ubihealthd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/ubi-utils/ubihealthd.c b/ubi-utils/ubihealthd.c
index 27799f7..f8dd894 100644
--- a/ubi-utils/ubihealthd.c
+++ b/ubi-utils/ubihealthd.c
@@ -12,7 +12,11 @@
 #include <string.h>
 #include <sys/ioctl.h>
 #include <syslog.h>
+#ifdef HAVE_SYS_RANDOM_H
 #include <sys/random.h>
+#else
+#include <sys/syscall.h>
+#endif
 #include <sys/signalfd.h>
 #include <sys/stat.h>
 #include <sys/timerfd.h>
@@ -206,6 +210,14 @@ static int get_peb_count(void)
 	return dev_info.total_lebs;
 }
 
+#ifndef HAVE_SYS_RANDOM_H
+/* C libraries without getrandom(), e.g. glibc < 2.25 */
+static ssize_t getrandom(void *buf, size_t buflen, unsigned int flags)
+{
+	return syscall(__NR_getrandom, buf, buflen, flags);
+}
+#endif
+
 static void init_prng(void)
 {
 	int ret, seed;
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
