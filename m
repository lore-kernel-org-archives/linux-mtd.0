Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CA3606A324
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A/4GLEnn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vua7UzPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b0hfMDpiVGH3SxhvHz9imUBisslw5hsjlWxSShRxSwI=; b=A/4GLEnn+4Nb4PgW+3Qypiio1C
	MU6wKuhwRq2gdKBHyJ/xmfo+BIO+JukFihIiGHPrd6diyme+XJ7PCkBnAtB5DN2uCmD0sxDBSqNuv
	Jc7RBP9UeOTP44rOCTIKDFmfwCRZ6YL6tRejAEViBOg9VgsPseXoux3aHHFaFGrO21WDP6aqlUp8T
	XxT9hDG3aLRQRk27+EKyp0e8YAM8W5VZYPvKczYPF/HGM+HYykzh1BwVeeDdPAkXqmRJQVBSbaGSf
	SVopTGrgSrMRPVXWkrVJDT2c97MJpupDMQyf+VIsm5jiFV/wcdaaXRo1vNwC0J/LmtaOQE6+7GSDQ
	pzMtJsGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcO-00000004R3e-1r3v;
	Mon, 07 Dec 2026 02:38:20 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcL-00000004R0h-2jWV
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:18 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f03f3631b2so17379425ad.2
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 18:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611096; x=1797215896; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
        b=vua7UzPgZsn1MHfLQ0ezYs7zuhQAF2KTmw9f+pcka2jnKQ27/G99D3Wi/55ZfLM023
         zB3FQfjnD4ztCs47re6nNjBtl2v3fviqVWB+MySE0ILDwh3YHAXUfDW0qrvsYMJzP/ko
         XNAxxDC1fSWKEDF2icenZTrZz9XWRnXpHp54OCYypYoxrA9dlZy0nFPQBvEvZV0rkdbe
         0Njnn3Hl7gXo2jDZlGDPulfia9ZVBIXILOjgGnB9bLQMO0dvP9inVBO8YGLVgbbcOEia
         dAT7YKKQJjvUcz+TfDzpyPY/2Jb/npFT4jui0xtxLDuZwLbGPbqmrN17e+KklZ+HeRhB
         4aAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611096; x=1797215896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
        b=Gh1mfUIKy6sqqryQiVfOXRkj1s+Yeu4KNCaoqdtrCHvn3xHZL7a/ysKh4jNwUwOyNT
         eoC2J92+13KrMQdGCBHO87RIjuzHlb5x5Y4ejYY6CX2qZPyaE2lXDaZ8R5KCokBEFL6n
         J++DBjN7v7IZF82j022JCNWt3tlXXN27La9zDuheFMOg9bO7WjUrhYDqpt5WGvM/Pomd
         OpSJiq8qLGvCa51YbHOuRTgnMC0DvkorQRCjARC1TQKx1POck2wnHwJhgrN44bQFdnld
         9DV7IjcblhW1kkOcIudXRhRagpwpdSQyQskSNavMPIYuGbBSp0LlDZlSvxQ7HpdmKZIQ
         DEhg==
X-Forwarded-Encrypted: i=1; AL+hErGqGv6YKs7q8c2hT7Q0G5mZq8y9HJ5movlFYoMbyrYI8BAS5jkSWn9znX3mYlU1pj2I//2dLVP2BPg=@lists.infradead.org
X-Gm-Message-State: AB4q+uF+A+x6g4qN0tpDnZDztnve9kTtNxwUJeBz5CMxNFiR3g2vXEw6
	o/zbwoUaENAOq4KoOMnrFzFE/qPw4kBx3aVhKYRmGK6P6XiYSIl5Nfa0
X-Gm-Gg: AZFdTZcA9oenkjwYPztOjOx1FcXxE5iiJGAFam7ZHSeCfRomr5rH0Kjk7uqgRWJfL9J
	Gfwb2EIT44BDd5caOnSt5U078cz1UCt7bu/GVU25sZbxjvnC59E5uedVSy+s64JrpHOWkKGi/vh
	l0kzJbur2vPrHeJASImudkMWy6ghwDZUu0qfCxIsdn9XgLhX0HPt4Xd/yrJKnEGF410k4WLqZjW
	Wi22jeDbUh+tcoGqN3VoHW4CDJldHNsLsHcuNC7LFsMm1xXerhf2nIxD18EFL4sEH5GAPVTU/p4
	nDn2arb+XPfjTEEuDgrAGdNjas1JUUQ5GyeHCQ3kn2IfkU5pkhciNj+XJik0EPC1mKLXAlx/TBE
	uhLXbCaxUNbAJseAjy4/Tx6ndnx0nGPJ0MUjp/AxDyz0i7UKPNYugHOy3yeH/53R75ICpzNTD2E
	pvDipWotn1gdQUjqH41ucNK90jTco8XtGeI1zrwhU5EDZErMXAQBwCbQ4m+VwzQAwYVak0diKnt
	fi/4EvCB3a/tuEBZa1YmSV+YhiYdj94WY0h/5/p+OOKOQtu45lpRRz0ozyc+V3YGnIicrug+MVN
	gWZGLeHcaeiicYR2uohtZEXUfWXtBC9mww==
X-Received: by 2002:a17:90b:2d4e:b0:3ab:5832:72af with SMTP id 98e67ed59e1d1-3b5e0622a67mr7235625a91.32.1796611096539;
        Sun, 06 Dec 2026 18:38:16 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:16 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/4] mtd: mtdchar: clamp bounce buffer size to the remaining transfer
Date: Mon,  7 Dec 2026 10:37:59 +0800
Message-Id: <20261207023801.1784434-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183817_690973_4205CA8D 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtdchar_read() and mtdchar_write() initialize the bounce buffer
size with the raw count from userspace, then clamp count to what
actually remains in the device.  The bounce buffer therefore gets
allocated with the unclamped size: a read() of a few MiB near the
end of a small device allocates a few MiB of bounce buffer to
carry only a few KiB, which wastes memory and may even fail with
-ENOMEM for a trivially small transfer.

Set the bounce buffer size after count has been clamped.

Fixes: 3e45cf5e85a4 ("mtd: mtdchar: retry large buffer allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdchar.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac72931..2b6e70864bfbb 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -133,7 +133,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	size_t total_retlen=0;
 	int ret=0;
 	int len;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 
 	pr_debug("MTD_read\n");
@@ -148,6 +148,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
@@ -219,7 +220,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 {
 	struct mtd_file_info *mfi = file->private_data;
 	struct mtd_info *mtd = mfi->mtd;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 	size_t retlen;
 	size_t total_retlen=0;
@@ -237,6 +238,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
