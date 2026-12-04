Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF83606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 05:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06mPkInG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Z03/1I47;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/pBSRSX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A+joVUm0hNwV9ED8QVLu64b/HeGYSNZSCUDZBH25aJU=; b=06mPkInGWbEU9YM7GogoYyArG3
	OVKRaUAM1Xd0pOCCTIOtaKKp1r8Z0Uj99EgYquDV46eVVF8OA+UJd6TzdoYPQ92LnaCWQkVn69xqj
	SIKS/V3/mSurSzIIMS26XC/hJ0v/Y2BKlCp13NlI4P9wzjgOaWZrgZCo2ceyXTFtxKN/pRQf+4Mcs
	AZ1CuYE8m+yPOPmsRFehBl4O2IPmc9lxvwn/w8ASFUKG0Cjx3/v+NNo6fpaBtbu23DhPSJAP83ik+
	ThaIUtWXSFhxaBzvXkcqJyLhJ6SFLpvNUN9AtD1LLmHrDxrdh2kt8LakM2V2ZXA2Ruk3lNCHqISlv
	Pqb1Y06Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8F-0000000GiqW-2GoA;
	Fri, 04 Dec 2026 05:46:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8D-0000000Giob-0H6J
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 05:46:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Q0Rvc4ADadxEfnXYww4gd39UEhg3tlZ9Ssc3K/uStmA=; b=Z03/1I47OWD8+wnPrMR68v7BnA
	10bjh18nEisTvfKuI04XJ9L6X8JMui8Ga/2dulHTOa8AKXoe8kH6mVJ1MAynRphISjmujv55p2QjS
	+OqS6M/TxX1bWR84wC9e5eVmKONltva0vSs+6unqJ7NOscLRkmbzjCb9AL4kntyqDWht8r4Z9+GF6
	SNRMg5XHiZL6R4diF/ysjZmLy0iX5XRAVBSAu4eCLXXzixxa3KNmQ+dMzfIKYk7Y5MG4G0ZC8TTB+
	+8kILSJ1qazngWdwa1/la0OtrkhoDhvpq2kORtl2tNYdD2NIQCLytDhcPFoMD5HfXpRWCNuFc+uW0
	aNDTh9Lg==;
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8A-0000000E17m-0zaj
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 05:46:51 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so248535b3a.1
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 21:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363207; x=1796968007; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0Rvc4ADadxEfnXYww4gd39UEhg3tlZ9Ssc3K/uStmA=;
        b=a/pBSRSXlT1kGjUwOWNdC+RFLdsnA4HWIEYoZSq4xi4IcxO7rrlUlo4S41DgScAWkF
         jzTV2jN0UHBrXhgUGeWWAU6LDWvpp6smiA6bGHvftHvLebO4u6OAVECmNweWw0rwTO+B
         ny+4ADKlXW206fC4+x35rHCLsNUqj0qN8w/c0ch9kD9DLvagOSOeLKDCpbrU1S0aA7jS
         vPFKwmxVozC9L4WB/bnsRhLGRe7fNJgikaSu41bka3HKDr2/xtrourv5tWyyYBso6T/4
         WaD50oDmOKsyu1I9PV82lhHqso+uBaPj5PmtJ1ru9z8aodB/J5a1uIXqBih7wVKmvn72
         rApg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363207; x=1796968007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0Rvc4ADadxEfnXYww4gd39UEhg3tlZ9Ssc3K/uStmA=;
        b=Lr9fG4PXC93IxuclSQ/784bVBbi2Fv5mO5SrdG7guKg0sUchbyzclAxx2yZ1qyUjac
         U2KDhFHhtAI/6qEHqBj65s46Lv3KGCjOsmrq/eEYBOXKobwC6ZrPNocE7ufR4z1ibHCR
         YJfNq7E6Eu4nEjiQqjSbAfEwBcaAGkUqRfxEPmycl/9i0GR9ku7A2WmNwq1WdmxEp2ia
         EnOgq1UBYauPFPwGlEqqAIuAdb1D938a8NyLFRYK8RZJS+onfaaRZ7Uuw2VYodYjmaq7
         1OFaoXuGsJ7c/M612067iureB0Zo9Hu9EuwzeQg+P7H5drITMeSoC9/T3tJmWOtkjJCT
         fp7Q==
X-Forwarded-Encrypted: i=1; AL+hErEM4k8JjkYS55ZMNfwdKbIkFi64g7xa50WQ2ut4BwLwp9YfhAM9wCiDcHBTMlZxjKSDeJDZR6ej7ts=@lists.infradead.org
X-Gm-Message-State: APuU4Z/g+YbCkKnIltt0INF0qlDH8HVpLp64Iwx2VYRqYFH414B8GVeM
	WHXxEw6o4ptQzqsTVH7I9IwBJns2Vt2YVf4ByZKbkx1386rsUJoQrcld
X-Gm-Gg: AZFdTZeEwa3rVWPSwV04kTosowzAyQEPtu71SibCLTJ5zeAVkF5tdhtMJPp/eKQihrz
	O6PTywuHOwZW1iJKkgXEBoBihikZpooV+Ti1aBFqB3reBhwfdaZZq5jYjjuqITdOnFOk3J2yYRd
	0aF7dU9HX48OGV4tvC6bQyAXTNUM7+AxrEf6v05YQ05a9+kVhT5MFtz2PpPNA6yE1Q3KhwmNm+Y
	CNaehpO/pFjpCu28VwWpgpWfSJuk20PxOwfVBIfZ1Re+L+CT6oeGO2UDahiK56Un0wnh5i/x3Mh
	zqAFgSlgZUxrF45cLBGavR8zfOScwKaZnPLKT/Ic7QwckFPk+s+ulcKIi0++ghckGfzj+MSvPTj
	aDoSz8X9qPWhMBhZN4APYRaEasM+NaNbVO4xxtr2pFWDmXB2KHW1e4BUxCLdfW2puzfArCyeIKq
	kdyEx0ySHTMlJtIWiJuwaza0YQXdx8R2nfaVV8ack5a+21xjsQUNRSl/9vGFuYAmat9mtJLkTDn
	yT3Fj4DeLXf41LnhNW1Ch7RcUjSV3mYwnmZBNH8s8VC5kSha/vM5aQSoAvx2PMLmfZaepDDXSSF
	ZHm/wN8bL3DUu//U3QWnJKIbY1KSBMx/TQ==
X-Received: by 2002:a05:6a00:6ca9:b0:8dc:e196:d122 with SMTP id d2e1a72fcca58-8de2d425f7emr1080108b3a.26.1796363206837;
        Thu, 03 Dec 2026 21:46:46 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:46 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 4/4] mtd: onenand: samsung: accept vmalloc'd bounce buffers
Date: Fri,  4 Dec 2026 13:46:30 +0800
Message-Id: <20261204054630.3443342-5-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054650_140238_C8FED85B 
X-CRM114-Status: GOOD (  10.21  )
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

The controller's DMA path handles vmalloc'd buffers by mapping
them page by page.  Opt in to keep large read()/write() transfers
in one piece under fragmentation.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_samsung.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/onenand/onenand_samsung.c b/drivers/mtd/nand/onenand/onenand_samsung.c
index 8c2d3866a6d6d..a50009345b5cb 100644
--- a/drivers/mtd/nand/onenand/onenand_samsung.c
+++ b/drivers/mtd/nand/onenand/onenand_samsung.c
@@ -931,6 +931,8 @@ static int s3c_onenand_probe(struct platform_device *pdev)
 	if (s3c_read_reg(MEM_CFG_OFFSET) & ONENAND_SYS_CFG1_SYNC_READ)
 		dev_info(&onenand->pdev->dev, "OneNAND Sync. Burst Read enabled\n");
 
+	mtd->allows_vmalloc_bufs = true;
+
 	err = mtd_device_register(mtd, pdata ? pdata->parts : NULL,
 				  pdata ? pdata->nr_parts : 0);
 	if (err) {
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
