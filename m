Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4108D606A32F
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 05:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mEu9BtSS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ody2U9of
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A2TzKKVyREgVDJbiaJMvIdbxQwOMyrjplRc+vrofORk=; b=mEu9BtSSV7rmi9zSnLvaLjWSC9
	ltwCBMjsRzWDmqs6UT7DLpU4Wnd8YCO3mDc8oCoukps+qlqK1tEZDqDqIkMTLYvcyKhsOI9+s7ZAA
	kAMDdZAR+W7pelhODv1fMWA17LDI2SXfibR+rA6XTpgRU/qT+9btOG+nbMwouCdSkmra24dZ6RkQz
	tf0nZT+qSTxGzLOqlGoXpLnzDGC+jloc42Bh247ywiMoVwuXqqdZ//mhMmW3ZgEZPs6/dKvRGzlON
	r5y4GteNxTwFhr3rYSW6OamB2Gk0xs4tjzrEb9YeHlTrdyhNunBeeveo6VxuJsTRNCjUAwJsLgQr8
	1oQpzg5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8G-0000000GirC-33vE;
	Fri, 04 Dec 2026 05:46:56 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM84-0000000GioQ-3RXD
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 05:46:55 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so197280b3a.3
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 21:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363204; x=1796968004; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xn5h80ZVIitL5U9Ih40sqb9brgltKvVHBo9bXWI/61E=;
        b=Ody2U9of60Fiqq5/emnyg1UTeSllzUEhF/Y/rV+kXKnQYRCDuf2qockHfzgZBplcFz
         5JE09Rq+MI9ZA6x2o0Irih0TS4y7JmOcb21Iy3YhXgaajUsSM2YVQw2/sTq4yu+jxdXV
         hi4LPImadRoRJ220K30IzB8LUD3KF2Zq1MCmPeQGzNA+d6m6vvS9QE5UA33ReT/4Z6cG
         F32qGX594DykTmLzor3gWe5zvzuM5o7NAy26DvGYw/dfy8vetUSOZxhkvfTnSppH2eSW
         EJXuBpjXUT2NWa2qxMc2kP+f8BQ2rOLIuM/p6EJnLIYjJ+diJVYljQQqAVpb1XZf9tL6
         Qliw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363204; x=1796968004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xn5h80ZVIitL5U9Ih40sqb9brgltKvVHBo9bXWI/61E=;
        b=NSUL+tWqHPnj+SE5eqymrehUhsNIITzzFDiVPjfY7triBS+CIuEg3QsQaBmmQmUv1i
         5v5BeSZQSOxQShE8iwndZW2zDNznsrEt0Go9M2tTSFpf1LLWWVDplCoQlOeR1bGtWKh/
         qZ2HGS0JWgOTbzFVE3O7cyroIqUYoR3Z4VGE6dGX2jFSthVtO3q3F7iwb090+OjD34ZR
         WDtEQ2mYU5uAdwsujwh4iOCDsGu21wYVOe7yZgnNyB1UszGWY747e88Q5tbXGw8SNMe6
         6FfrU8uCB5Epq0E6Pj4yCOdWBK6VepTvxNFy8ZsDAtlQ5878pXS/fWTjeHMi3jM5Br+0
         KKFg==
X-Forwarded-Encrypted: i=1; AL+hErGtZ6TK/lIQBFHIXU853eNPnbZuj5T4I35hIaqfLsonjmm7bcW7SyrLJUVthwaXIC6tPmQ0xHQU3ik=@lists.infradead.org
X-Gm-Message-State: APuU4Z/iSV8JNhLWpYBH4uNdQ2ZFF1IxQcHS3N1lKzA3/b1GvKjZ3xQR
	yOzevmVesHxXbOKYygekqa+e0rAr+ALABHxVW82oNr/Bzrqab7Dh+HhG
X-Gm-Gg: AZFdTZf+mELf2Tst6dkMSYYq/eH/dT9qmjvNZqW+ckKegAys4Fgeg6KIc1DZlITtu/Q
	LR/AERKc5HwIaJUyJwFDkEK+Fa4dfHWbkCpoP1nri/M3Rl2KTeyTRmR1Gq/DOWbWk/d9J0hb4sl
	p652/c/UWLt2ZXdXcoq36e7I3TI84CEr1VUuwrWVU0CEc07DOjV4atMQdmzNLgcSTCW+Yt4Uu23
	oJ0mQXc0ZbzmA8UaYvdDG3vrv2f5ohL27viWYfTN49VE5cJ0T264QC2/ackN83hG992fy2LGHNv
	4YTQpC9NO8jKuB32BEyc//gSMzabrBdeVqJrkqYx9vCP+mhOMjRIIqUO9SPg8VXJ7U1etY18Fwq
	gL2CG8cdBScDJlRDcjneKR9Z8kRdvscQ9b5EHja7/KUiexyu2R/UoOew3yqMc9P2t+B5Q2pfnvx
	tdDWoa7+JD50wk3uiIprt/5vFI5HSVrdpsdR2ZlM8UnMD+S8/3T/MCL/2LFp1rVxLDQCetnxgfS
	4tCs3TLE7ojKtmWfSfrxxXFnEBdeL8V3X4kxiPnqV2e8oNohnz4GYr9v2d3X6mpx54Zv2/03QZp
	1eg+aOSTCdeGANNPA2uPxWQBOTOofuycJQ==
X-Received: by 2002:a05:6a00:3d08:b0:8a0:58c3:8ceb with SMTP id d2e1a72fcca58-8de2e2e69demr1059445b3a.45.1796363204030;
        Thu, 03 Dec 2026 21:46:44 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:43 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 3/4] mtd: hyperbus: accept vmalloc'd bounce buffers
Date: Fri,  4 Dec 2026 13:46:29 +0800
Message-Id: <20261204054630.3443342-4-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_214654_809713_B0E40FEE 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both current hyperbus controllers fall back to a CPU copy when the
provided buffer is not usable for their DMA engine, so vmalloc'd
bounce buffers can be handed over safely.  Opt in to keep large
read()/write() transfers in one piece under fragmentation.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/hyperbus/hyperbus-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/hyperbus/hyperbus-core.c b/drivers/mtd/hyperbus/hyperbus-core.c
index 4d8047d43e48e..d61bd4fbc966a 100644
--- a/drivers/mtd/hyperbus/hyperbus-core.c
+++ b/drivers/mtd/hyperbus/hyperbus-core.c
@@ -114,6 +114,7 @@ int hyperbus_register_device(struct hyperbus_device *hbdev)
 
 	hbdev->mtd->dev.parent = dev;
 	mtd_set_of_node(hbdev->mtd, np);
+	hbdev->mtd->allows_vmalloc_bufs = true;
 
 	ret = mtd_device_register(hbdev->mtd, NULL, 0);
 	if (ret) {
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
