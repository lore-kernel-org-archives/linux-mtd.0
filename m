Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF30606A329
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 21:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QciFlzoP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fxQnsMGt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SwA1XTmKxOqu15knMj2BaLM6HyOLDsZTrIpTZ7kKZ2U=; b=QciFlzoPBjA+sDzuePM4wl5zdK
	NGmfIrMJBo0Q+COsz9M02Z7KPk7DVZiJQQ8jwirzNTO7tQAAkA2HTu44MAn93byjrgdhumKaCeNZl
	2PpBjX1/I7Tshvyd5V3xax/wBt0fAeCLU8cuFvOe/UxlWYcoil/Tm98VszcbavAKIh73VrxGZYDTa
	cxvr9Hm0bhPlVHnys8tKB23YAIhQThj/rsAPD3zj83fg+s00r3a1hyVC/TgpVE0RALn4cLqiF+c8n
	eLZEfNspTKDRmYR2wD5PMCZ66b4pA8sFVN8qczHhXVvwnWXJK1R7t2AF8peQWHEigbNNN3dvjm46Z
	QB26h6ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmMl-00000002Urq-29dv;
	Sun, 29 Nov 2026 21:23:23 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmMh-00000002Uqw-109p
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 21:23:21 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c4d21051042so620299466b.0
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 13:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987397; x=1796592197; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=36ckgAOxHhtIN4RdTTBLnmFcQ1nPO9ZJdEKoPg4v404=;
        b=fxQnsMGtyKdazY1rTSqcw0Fcjmo6Yup1mn3zF0McnXnXUojARrsSgwf/5gaNoD+BjX
         /uPpd97xJpW2b8WsYB67MsfeEs96LXvQIwL6+7KNYO68IOw1T55fXAR1LzFpd9NAjQVY
         iKZaGaBEyxP5qd/IEE00xZfUML/bTCcNl+q1vRNCASaTnhfyHLn4CEarzP3hkDCNU5JC
         m5Nz1Gy8VBOvLhedqezg/Dz+AkZTfaSlFywSRpGUyYjKU/qv8JIcZoUe2L6iUphxv4AC
         dja+1aWUCjchq4gYQSXfMUgQQNJaOaQ8KHYLE0e76OMhtvFeBbA0TZN4G0DWy/BR09OD
         Hq4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987397; x=1796592197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36ckgAOxHhtIN4RdTTBLnmFcQ1nPO9ZJdEKoPg4v404=;
        b=UC/Xs+7Y6asxrsK48eMNaisNptEgtZx9SxyfO7o7gJOIndfdatOiozkGRG7WmhZOCq
         cYkG8XCKR1xb4F6zPuwEejTR0q9XzowoSZBBg9uULBMU9TsjoRU3w2uh012LYDBfahQ9
         ytL5kKQKRGJPtbNFicg2cjKBJ4St5/0rjcHea6XBHUaVTRuCJ407SFqzFfJpxkvh/3wJ
         OpHE2A4kn6dIYuii7TcOksSKu+90P9ira5JOolxIJgvxAuTNUih7t17o4kjnTFWcRPcV
         BfBVWTUZbE6exeIH1ZHm3lBYah85Mm1qs9L7J6HOjx6XJfyqK0w2YICtExo5myMom/QJ
         lQkQ==
X-Forwarded-Encrypted: i=1; AL+hErG5VLtFD5zzL3qNkjYvD/L6c+PoJ2Ks0/sE6VNASAQy91YyHwMV4z2l7qwetbXoZSQ5bsFn5rKMZzI=@lists.infradead.org
X-Gm-Message-State: APuU4Z9eneUVfhpOV6wuxVpiO07pRpw2zoeyMbPoJbqgeJsQLpuiexpH
	oI1qjx7QN4q9BWFRalLQrS6L13M/WjfwAa3ZIftb8PsAE0iUQe2JwTEOtvUuhYL/mKoBcQ5v0cq
	pPMHeR/cy
X-Gm-Gg: AZFdTZfZaw376vZI6bsoYBmkfQ+m5wam53ib2YxDikt3QAu6GgLUpET7pipcH1ezM2U
	Qcvw/976OS/rrjruGa5GDycX0QDRxv4yKeHpNsiAz15LTb/S09BiWlViQrNkCKR9Vi/bS0jNkQt
	kvwc3T6p9b9RmAOj9p8GEIX92CYaZoeq4Q0g/DC1BNBA1HkfhRiL3gXkuMT76xrCExJyU6NP2er
	yK+tsmaFasdVmTGprGFAiWHCyPy3NuUA38MZSBmWoyt6bJx7zG7Xq1KsPwWhpvqzCMXX4J4GTqp
	D5UysFxPVO18fNjrgbGueLcvKKSXOXbRxvv0+4RjkeON/7iNNj445H06QEjNZgKg28ckALISTo0
	iAO0927gXdarTNO1RTol2NVTHdSy1W6TzphRF701OfQWEPUAQhosWSOFH/ad4fnERuY86prmllt
	VKNgYO7HCP2WSi+CZ54Jxys+rqRe2PcoI7TyHOYcPbovqhR3ZItXDhYDuXjnLnjuH9CoUSxXFcG
	VXGFtkGmcclp93yUsOaP+T+72GH+v7EgF29Zuk/wl1lKooJPTlJ1n27W2No18FIx9Ps3ftrBBMx
	xGgbxINAr1HeeoYWFD3zaNQFzx8U4yqcPbCJq3Xqr/m7ed8BwX0MLsIY3BlEOT26DanxkQOg9MK
	/lW5L0280ZDAo1tNOU08SN8HEwoHrKhfd0r15ZTVIB6U/krwfcrv9FRlcn8OtaHNDW6jhF3J3lM
	xwBEyy9BvJVLitHwmr39Xh7yVlXaYZuOLAUUbK6PH4n4z09/6yBvPKE3lFRtEekHotWKSTnEfSP
	fndTadGOlWFR+Ufg+A1ebBTduhQIMANmPulEyz25w5KvE/jei3wpi9wfRkumJqe6C+Gp0xlBGZY
	7uqcY8w7zFJH
X-Received: by 2002:a17:907:2d0e:b0:c51:e820:661b with SMTP id a640c23a62f3a-c51e8209357mr394582066b.27.1795987397299;
        Sun, 29 Nov 2026 13:23:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022e84sm1096544366b.84.2026.11.29.13.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:23:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Yuqiang Sun <izaiahsun@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: virt_concat: join the parts in part-concat-next order
Date: Sun, 29 Nov 2026 22:23:16 +0100
Message-ID: <20261129212316.3517322-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_132319_429163_912C09D4 
X-CRM114-Status: GOOD (  18.03  )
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

The partition that carries part-concat-next is the first part of the
concatenated device, and the partitions it lists follow in list order.
mtd_virt_concat_add() however appends each part to concat->subdev[]
when its partition is added, so the parts end up in partition table
order, and mtd_virt_concat_create_join() concatenates them as they
are. When the partition carrying the property is not the first of its
chain in the table, the device is assembled in the wrong order. With

	part1: partition@0 {
		reg = <0x0 0x10000>;
	};
	part0: partition@10000 {
		reg = <0x10000 0x10000>;
		part-concat-next = <&part1>;
	};

the first 64 KiB of "part1-part0-concat" are part1, so every access to
the concatenated device lands at the wrong flash offset.

Sort the parts into the order of item->nodes[], which holds them in
part-concat-next order, once all of them have been added and before the
device is created.

Fixes: 43db6366fc2d ("mtd: Add driver for concatenating devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    Found while checking whether OpenWrt's concatenated flash layouts can
    move to part-concat-next. Reproduced on mtd/next in UML booted with a device tree: a test
    driver registers a RAM-backed MTD device whose 64 KiB blocks hold 'a',
    'b', 'c' and so on, and whose partitions p0 to p7 form three chains:
    p0 -> p1, p3 -> p2 and p6 -> p4, p5. Before the patch /proc/mtd lists
    "p2-p3-concat" and "p4-p5-p6-concat", whose blocks read "cd" and "efg";
    with it, "p3-p2-concat" and "p6-p4-p5-concat" read "dc" and "gef". The
    chain p0 -> p1 reads "ab" in both. mtd_virt_concat.o builds without
    warnings at W=1 for arm64 and for UML x86_64.
    
    Yuqiang Sun's teardown rework [1] and James Hilliard's retained
    concatenation patch [2] also keep each part in the slot of its node, as
    part of larger changes. This patch only orders the parts, once all of
    them are present, so subdev[] stays dense for the put and teardown
    paths and the fix can be backported on its own.
    
    [1] https://lore.kernel.org/all/20261103143953.69642-1-izaiahsun@gmail.com/
    [2] https://lore.kernel.org/all/20261115-submit-rawnand-retained-handle-lifetime-v1-v5-4-cbc49c5c5e74@gmail.com/
    
    I used Claude (Anthropic) to help write these patches.

 drivers/mtd/mtd_virt_concat.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/mtd/mtd_virt_concat.c b/drivers/mtd/mtd_virt_concat.c
index 6abc88251..37cac1ba4 100644
--- a/drivers/mtd/mtd_virt_concat.c
+++ b/drivers/mtd/mtd_virt_concat.c
@@ -284,6 +284,30 @@ int mtd_virt_concat_node_create(void)
 	return ret;
 }
 
+/**
+ * mtd_virt_concat_order - Put the parts of a concatenation in DT order
+ * @item:        concat item whose parts have all been added
+ *
+ * mtd_virt_concat_add() appends each part when its partition is added,
+ * which follows the order of the partitions in the partition table. Sort
+ * the parts into the order of @item->nodes[], which is the partition that
+ * carries "part-concat-next" followed by the partitions it lists.
+ */
+static void mtd_virt_concat_order(struct mtd_virt_concat_node *item)
+{
+	struct mtd_concat *concat = item->concat;
+	int i, j;
+
+	for (i = 0; i < concat->num_subdev; i++) {
+		for (j = i; j < concat->num_subdev; j++) {
+			if (concat->subdev[j]->dev.of_node == item->nodes[i]) {
+				swap(concat->subdev[i], concat->subdev[j]);
+				break;
+			}
+		}
+	}
+}
+
 /**
  * mtd_virt_concat_create_join - Create and register the concatenated
  *                                 MTD device.
@@ -310,6 +334,8 @@ int mtd_virt_concat_create_join(void)
 		if (item->count != concat->num_subdev) {
 			continue;
 		} else {
+			mtd_virt_concat_order(item);
+
 			/* Calculate the legth of the name of the virtual device */
 			for (idx = 0, name_sz = 0; idx < concat->num_subdev; idx++)
 				name_sz += (strlen(concat->subdev[idx]->name) + 1);

base-commit: b3b86fbd14b98c6a1786308ba0ecd666827dcb0e
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
