Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD4360A2608
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FXH/P8CE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+no8PZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nOerocsGf+KtDNUNJGxf7xlmKHitIRkq2L1goO7n/lM=; b=FXH/P8CEwJP0opruBG+o3B3n4i
	FVOlZHhzNgquABsooAP3L6TSfvHzIh/0eD54ftR5hsm7rniaK2mzXbDDCRfg2J3csYBXDbwyN00hu
	SuG0gtUzLRvQV5xAOrIkmvrQWmFomDLf/rBHTijnvizUDTouNQwMFC4os4SPE2CWYqkItwwe94Deq
	eR6z0ijhkomV3FvLTGdUFRJX0eY5sSeyjw2FV+zez/awUyITBi7QmDk4md5o0iGSadbqfwiM3h80z
	ZSSMSST44DAwUlK7ELT3+paqOSkxzUl5v/Kcy2Dp3iUtBtdVYyD3l6WHcTbyLQsMOVl7/f4ENbG4w
	EgcRVgtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91Z-00000003RkW-1Oi6;
	Sun, 06 Dec 2026 09:59:17 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa91V-00000003RjH-2m3I
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 09:59:15 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3644012a34.1
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 01:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551152; x=1797155952; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JnPUPRhJ5TkT9AJsU2NlZph27fQfe91CWGc58p2WYtI=;
        b=g+no8PZs2RwTVYQ5R6NXZNsb9AKvolHKV6yqoTeumCF4Orf+rhhuHw4jVkQpZR9huB
         WctXEBHj6R8sRDkP5obHylm0ZvzGrY0d/InnjlzH/fPAXduF8x5zQLXR34m18VRcT0yu
         BrgbkfANblYykr9dXzFOznCpkGHDDxD9nbn4JSVyDGlKRdu1Hczl0ZmEXASshoHhLD2b
         yyHAiNJczNqX5LuXXC3uan76uDKjU8+SW9koAV1F7tFYHtfgs26VuK5xMBQaZ0ZPDY9B
         dCD1Ju10Scu1JM4Jc82o3KaDKusuKJyF/KyGYKcwPeirKt5zLv4MfaBiMAwZoOwr9TXm
         uxLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551152; x=1797155952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JnPUPRhJ5TkT9AJsU2NlZph27fQfe91CWGc58p2WYtI=;
        b=gH8wG5WQFc/sXa3SNrtzMEmzLnrMqWCe3SOwQttbVvH4TRJxUymsflNbE6E2vyJfzi
         gNnUfGWtqDMq/HK5GOfnu3LIeKCzi1quAF+PjjavSyPevJk7HV6f9UItaswZTF03MQqZ
         PlfJ3bD/HwYj5scwkRoV33N8ZhWUVmDbmfpSbopKT72r7Roa4EXrtBh7PtQLxi7tvqZd
         oXCtCWnLNiwZwYBE+WENTAdJJNhNHL8GSGF4Eo1cW4gdP4zthmPuwDUcc6teKnAt3Bfn
         UZMjthgnUXQoV+Bc9uVq6/eRL5PpMdSSJ05OQNTJHQyyieWnDEfC0VdkGX0TYvEsg34a
         q0cA==
X-Gm-Message-State: APuU4Z/1xNmQ3Wny9NwjhpMUC4rwNMVy1JAwHvdBSGNxIbjjZxpmrtrQ
	SQRt3uTQD3EJgjU1kMASrjCM+fmXkwN2xHGNnlCC+Ypkl6ldmPGIm6MD
X-Gm-Gg: AZFdTZfScU5CFhKwKy9Mbww9/0l5OwRkcqSSKzyVeIw8NGBJXMDVVDBHpjU9RMgXRt3
	5He2U6cntfeXqX+kCG+ydTtwzdTQ/UHb9gw7S39xVKx8hL2HUNPVSRUfjSQB9Hfu9HSOICMjL9g
	DLnwU7WUkzxyIGvI+S9glnd8jTJdeFXUDUpzKJoFpAqi3sn/mB0LWFoEaR14GCj0e3bUt2DJHsV
	9xghIX8hVYJypRac4e30b4NuwxR+iQvAQzeYqJ4k4elDg7zd5jvA+gL/Nc5iLyDkbSdQAdXvVlZ
	jSOw3MQuNsAGdzwbSZqMiYBWlq3U5Y2Fsj8DFYNMrl53cW261GczT/GVketHPCQ5wFe1/mkvhGT
	IH09/WSJk4bKMfDhz/RP1Mn0oo0+MLFVYorbtUZypTgngpnGsMT8X2zs2nnMiktm7urlBv7142u
	4rqM4C/BP+IbSFg6s6PlclHc4HdW/dIxxDfC6Tw+XasjxNqp1hqklWHiltX7NSNaqkAUWgZ0+ck
	//WUTFKKxGNAegqXlU/EyEvMOPyHH+KhLwx0Uwi/HOOzvVDg5rKbxOHqkg61ncObQfnss4ZJQpz
	T0519Gg798yPgpI/WMG7n/oyvVR6mTSi2TH4LF3xgSR+tAaWnHtAES4K55a0qbe/CX2CfctOpJf
	OvBVOtaIiyl5upGAZen6Sm3adCjYmgHhjSsmglBPSuKhF7E1NkTC0IPzSy0YVAj9csG+mP+egH9
	ScEmoo29ok45g9bqJtxhfN31As13zmkdxDzZhh40Yr46L4nRMOryELqVM=
X-Received: by 2002:a05:6830:6416:b0:846:7d51:d9d7 with SMTP id 46e09a7af769-863f89e3d4bmr7667125a34.28.1796551152591;
        Sun, 06 Dec 2026 01:59:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:46 -0700
Subject: [PATCH v4 1/9] mtdchar: calculate OOB capacity from the backing
 page column
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-1-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_015913_713137_3FA644C2 
X-CRM114-Status: GOOD (  14.98  )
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

When the spare capacity of a MEMWRITE data chunk exceeds U32_MAX, the
32-bit multiplication in adjust_oob_length() wraps before the result
is compared with the requested OOB length. This can shorten the OOB
write even when all the requested spare bytes fit alongside the data.

Count the pages touched by the chunk from its starting column on the
backing device, and multiply by the per-page OOB capacity in u64. Use
the offsets of parent partitions to find that column. SLC emulation
instead addresses logical pages from the start of its partition.

A later patch uses this calculation for MEMREAD on read-only partitions
that start partway through a backing page.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 9 ++++-----
 drivers/mtd/mtdcore.h | 9 +++++++++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index cbc7114686b9..d385dd67f98d 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -576,18 +576,17 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
-	uint32_t start_page, end_page;
+	u64 pages;
 	u32 oob_per_page;
 
 	if (ops->len == 0 || ops->ooblen == 0)
 		return;
 
-	start_page = mtd_div_by_ws(start, mtd);
-	end_page = mtd_div_by_ws(start + ops->len - 1, mtd);
+	pages = mtd_div_by_ws(mtd_oob_page_offset(mtd, start) + (u64)ops->len - 1,
+			      mtd) + 1;
 	oob_per_page = mtd_oobavail(mtd, ops);
 
-	ops->ooblen = min_t(size_t, ops->ooblen,
-			    (end_page - start_page + 1) * oob_per_page);
+	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
 static noinline_for_stack int
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index b014861a06a6..3e65f85ec39a 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -14,6 +14,15 @@ int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
 void release_mtd_partition(struct mtd_info *mtd);
 
+static inline u32 mtd_oob_page_offset(struct mtd_info *mtd, u64 addr)
+{
+	/* SLC emulation walks write units relative to the partition. */
+	if (!(mtd->flags & MTD_SLC_ON_MLC_EMULATION))
+		addr = mtd_get_master_ofs(mtd, addr);
+
+	return mtd_mod_by_ws(addr, mtd);
+}
+
 struct mtd_partitions;
 
 int parse_mtd_partitions(struct mtd_info *master, const char * const *types,

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
