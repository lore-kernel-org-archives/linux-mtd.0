Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B7606A332
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rFjztj27;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lecWO4sn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlXBoAwE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bQ7eHHuXiOKZqq+wXFpwg0Xg0qVqp5F5kues1BrAEZM=; b=rFjztj274CYIZjfyQSkOSrQtFH
	7ne71S1raUYvHxpcT+ZoP24OeBfxzMGwTR50UlVh7eg/L7wkAsRbBIVV+PSouDVwWllwKfNYBdbvU
	hORUfQigGr1causce9Fq3rJ8Qqd/utChtoPAGEsTkIrXNawIdr3x/rLA70bMieR/AvvcjqlxyXOVf
	BMD+LXfPlmD/8xb+LCbe9/H9XacLz4y3WIUGE/j8805gLPjx8RoHJTez57vkcbuj66oNJ3aptyZJp
	bLTPg1ty8kHpsTwMJNhP5l2myiMzka/5Aw9xRaXG4EHEewdJxh1ZtJV8mQ2xFyMVVDLsQqBfam/uM
	PyY0dsGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPd-0000000HKOE-3cLR;
	Fri, 04 Dec 2026 09:17:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPV-0000000HKLL-1Bew
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 09:17:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=; b=lecWO4snLX5+RDv7PiW+p6mV4m
	3eW28II04SD8zKqbgtnDHTXrBeoYLK+QIrAn4osLz39GteaNCXunQLMT2jSdwIQdIHq6O1gzM0eHn
	HowWIYoidM9lbsMUB76P/u5ulRFGhgSmRsDE0YiIyvhKZndKMVygHUOhfvIq74SNmnDsqxQbD8aoY
	zw0XmiJVSZm21bZNxRF12xupcvZ/kg5qTovOtAf1mXwDEByvsH7izqwEZV5LegESY16gHvCbrF4SE
	pld1z8o24ULXGfjbjIO1aLef6ayexKwoWNU7+Duro+7hYqsffXWWisFGaBcRrcCiVlZX15/w9RbS7
	rKXtZPNQ==;
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPS-0000000ECpD-39z0
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:16:56 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso410404a91.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 01:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375812; x=1796980612; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
        b=nlXBoAwEVvgSRhgLCxREemJ7Q93BG+VT3ZTGRJfMAKL5IGtGutmbBEtYOff1i5AkjU
         kQeNpHp+yslzH5coUDmdjD0VL4+gDDaIqH6E1+pclpuKq2DHrrRfwK2oykGkpyHGmuME
         Mw++KFm3v9VxCastvqY0KsROczaWR/d7a6uykUsVmCqqCFmu1rDdt87kEPY1Gm6kAFIE
         4W0NTK8IDr7K385QANtxleLXK95G0N6eLNJwzsdiI5XLwuSrdSBjf4e9woyGzl3V+rxW
         9rfxDm8chrZfpKQfEt6+vu1Wf+uCjlcHNXxQpuX3HjowzUMF1eVVTnFNB2ysTZaOfmD1
         tR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375812; x=1796980612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
        b=YMT8fYuymvleOMpor1PC5/UlsqcfA+3PfLlqqYW2Zpu5fFUblVvz05lFQ3ZyIes1ZZ
         FqlNIvzNYTOBENqJT2wp8PaqFtcz2vhUDMqfZuX7sMusmL9qCp8V4e46MfSao4p7iNOi
         U6OGFyj81W/I2kVek/bM3OedPG6j6+gFVcMklMQarAV0QUk5KaWv5bJRmxuSophRdnX5
         Jv5ZMnqXI5mSZ0FnaZsoSf2Ev2Rz+47yIdCRqvnyDSAiOtGUWSU25d+r9jXFWquC8X7k
         L9FVoeNYdDdjYPsICS2x9QQ20m60W1Z1M2AIlKRtNPScYG0b9usPtKL2XNouiBH04O3+
         n58g==
X-Forwarded-Encrypted: i=1; AL+hErEUvYl73bbcF5B+OVSUOJ8WGM5B/DnSCiY3LpyezYq7Xvgd2iiDMCRovsORheaNe+4pRuru5o4oFAE=@lists.infradead.org
X-Gm-Message-State: APuU4Z9OJKr2Pp5YtsqGnRChQnvWbP7FpC/QchUNLgoRqyJdiu09RRv8
	DGX9FBbI2aSnhHEIo0Vu0/pVg1NRH2FYqmApj13qFOXPaheBwQSJxjMQ
X-Gm-Gg: AZFdTZcSkAAe0loPExHJDO04X7NeLRogeDZ9xLMncbm2H/x7AOSW984+3lnz4AGJm0y
	1JY1w1sgpq97fJ5IXGdH96mVlvKRx6rLpkxGq/zVvZVZYsz6ZixTEd1evekCJAOadWpX3Rtiqym
	iLP9Q4sOQm42aL7P/3yYsYDW6wl6jrI8aDv7CTNSkvCrE5l/bAfUBbSPXZEkZcqWkusuw1Y7YcY
	MbucwjQPTdOdNS9OzlBq10H+BDLfLag+ECzFxaEfUk8ASxSlqVXEDvuutBV0qZVHPR+cLsgxYNz
	fJ/KcbYGmZ/fziONN2n/2ggQ3LOhGFA7qVucWoC5AxoX4XMAB3kJDTkQWmLX2vgi3BqPYdB1jj6
	EcUScISQK77nfpym4nBPOO7UW3RQsOm/KW3UYbx+Agth/QqlUy4SmTZukIpG7yhLdl7Ipk0l26a
	eEpOfrEHE3ynB1OUL8uMFqF4BBGOm27ThLx4+aB6tKmx/yL9005cDeGGqjKT28QKkwaCklPzPeG
	8SlzJqmDYwg0E6MTQpIttoxsAS82L5LmkiWPvjji41VtVzKc3q+Ua+KgHCHGbaPcRdrM/DPOMrQ
	5oGZOtyXARoFp94Gc3I3Z1g06oxX+FPAng==
X-Received: by 2002:a17:90b:37d0:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b5e06a234cmr1178475a91.25.1796375812069;
        Fri, 04 Dec 2026 01:16:52 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:51 -0800 (PST)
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
Subject: [PATCH v4 2/4] mtd: mtdchar: clamp bounce buffer size to the remaining transfer
Date: Fri,  4 Dec 2026 17:16:38 +0800
Message-Id: <20261204091640.444442-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091654_715326_BD58EA67 
X-CRM114-Status: GOOD (  12.54  )
X-Spam-Score: -0.2 (/)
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
carry only a few KiB, which wastes memory and vmalloc space and
may even fail with -ENOMEM for a trivially small transfer.

Set the bounce buffer size after count has been clamped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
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
