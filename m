Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7DF606A330
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mee5Kth3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NAcHZK8x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifN9MaEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XqGLcAaRoN5jEp22j0QS2t9fd+r1IrDjOXcgMEeRzzQ=; b=Mee5Kth3KsXfBmJAO6bi4qnMq/
	tppacCMV4i9EnJYUTll36gArP8eERMLxCmpG2E0c6AAR7e/lhZpg1Mfeq1pZHlNv07IbuV+HgOABC
	Lw1q9njhxPG6Ibmihct6Ac4Dl+9v/y0dJcOJx3KPKGF3ZtsTjXE1EC8SnrbCnzhmalyqHwy7JGWeG
	n9lEROKNYrUQ1KKPJ2bAPPL+k0R3a4uEdXO1ABf0xQg3jHMrsBz+U0FLON5l/jr+sUpcBYI5uOlYC
	PMizRXChmPrPQzCU8NXQYhs+FeK6bNjxd43DluOJHo3MiHQwj96ROTL1otXsilOdqEuCI7f+iyN9N
	PnX1C+lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPd-0000000HKOK-44OR;
	Fri, 04 Dec 2026 09:17:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPb-0000000HKNF-0uEZ
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 09:17:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=; b=NAcHZK8xFEb5VRlftTIy4C9+ka
	oFxW0X/tuJ6OILa7JiEaCcGnN4SsrKDIPiHuTisJyPvlhy1geUjImuLKe5eyc4+l2kQWck1wKmfg2
	JjK+O9KlnN/c4slarH4uwajphoi66M3bYauFKI072j4+/tksu/Mg1T6COkxYP+Y+w5/MNNwXDHgfj
	iZVSPkbFov0UoJTmjPijqClmVTGlHkG842TOXVzFYRYGWIbaJ4Hq2xS4AFbPYuTOOM/QJLAKwXldg
	OFbOYmrkjr1M27pM3shFYjyWlWt4R+s07Jv5p1zFKb/7qdgUcdSUp3vvYIQ3dOwxgA2ZhebC2XQpJ
	8ORnrL+Q==;
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPY-0000000ECqe-1VUU
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:17:02 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so369084b3a.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 01:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375818; x=1796980618; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=ifN9MaEiujvpofLxgOM7dIsAruKwK9idml241ocIA23nH+ZrXs/YkpoQIV8tZk5oxb
         ThvL0NtsL+sqii7eB3qBOlwxl2QX6rO4UUYRRJYCa+B3m/xTA/czYxfHWJ4Z/nPpIZZ8
         3gknMBzMC9K80eqnuqnqy0LzE8Btskq6a5bFImeZZgWuutq6D4vQgjcpqJrRzaFrpN1O
         9bpI7nbVFyI0hbbkUwo4qBlHWTsy6tf02L4HmOXNXftA1jFWBN41DqUKf2qojLLlp/hs
         Sxm2dT3rBa4fCS4HTRIa4nkESlmxk09RenEhmlNqTG7yKE6yV7USsny1zf8M630RCPCz
         GQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375818; x=1796980618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=KwsJJF4NBwwebzM1wuf+Yw31yBasvKuI09/eX4TJbM7Uk05O8WfYDXSJS4zPCqsbrW
         I6Gp/ILrB8QBeUONKaJJNhFyOEcEhNks0VaZMe3pHe9ca/suNl4prZZsNzz49DYZcX4w
         fXbCgkmEFBCSFUgew1REvOq1a+UBkROI+Dxpx3RJ+jBB5B6URWG6DhesDInjELbeVZQ8
         V0XTiZcdI+wlb9CHTDla5Fu8bDkJ76nAggkobc48YIJt9agry+b/nMmgvG9u+NPTiGUQ
         RUx4XRN4qGsTqiVcBVIRu1Tv1VtWsyeb+zXCk3YGmdOme5i20SwZ3ZB9mN1RJ9I0Btke
         PPsg==
X-Forwarded-Encrypted: i=1; AL+hErFi16w83GEBmiZ0c1Kv4L/sRaPm0hsvkE4sBDw26et5XTxkqcF39BumgArQ5Z9AIEYMN7IALYARhec=@lists.infradead.org
X-Gm-Message-State: APuU4Z8UsODruU8in6DmdysO4mt3RJf39RpFdnIoaYH8sSgJN5Z5NRoC
	MVbshRGkFk0FH0+5H3HMEXfIpez0HWZxHbuLzRk2LLVxj3eXNUFJwbtN
X-Gm-Gg: AZFdTZeO/XYMayyvwLcPQOOjjTpZ0nShJB6o4XA4bODR8wayFHjoz5cRs9e2UlKOw6c
	KcGoBV+KPIS+64PF+XsW6n0BBxIO+3GBGcsqDbL6NKFI2Yw0IafhuI0T11hPeoMl4vOAahPkOlC
	A39D1T3+onjxFuLtkr1p3mEGvb15OSepxnicnHpBoFCN+qtrPr0gSsfJTqe1FAp27MLE41mPURV
	QHVHGeni23Hb+9c1a/8Sial/uSBrPR/cVVVc+m4nPhIYQpCK/CCvgadjKTUjaXn7UXPulJ+bkdS
	sJx0Qgi2tZjITPDYdHfeWAoyt3oT9JxmoKyNxfXxd4VRpdB3StITXVTMPuuBVlHP8yA6I0UTHuv
	1+jW/vuxnwslcq8jBmTt5kVos6CKSyhAjSrNTRD1ZQil3cPXZx0fuG34eS9IAHHc8KsiHUhmGgp
	kiec3QCtVXVnkQ6Zq/AxJ092d2WHRPOZhcm5baATqriVX3WJWvc3BItbsiWFEJqPPYGabIfvJUF
	MkK1J5cKUSnXIkYElUiP8JGbpos+IIGubtFIJITZ88ar52gfgcfz8gI3L7VNmCUK1xrwbS5/1Il
	C0viIkYRQK6qmCMjjAFSC3ZRMNzHd8BCJfQ=
X-Received: by 2002:a17:90b:3886:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b5e0622c70mr1012784a91.29.1796375817809;
        Fri, 04 Dec 2026 01:16:57 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:57 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v4 4/4] mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers
Date: Fri,  4 Dec 2026 17:16:40 +0800
Message-Id: <20261204091640.444442-5-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091700_309543_33F9E8AA 
X-CRM114-Status: GOOD (  15.65  )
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

rpc-if copies data with the CPU only: bulk reads end up in
memcpy_fromio() (rpcif_dirmap_read()), and writes go through
write16()/manual transfers, so vmalloc'd bounce buffers are
safe to hand over.  Opt in to keep large read()/write()
transfers in one piece under fragmentation.

Only rpc-if opts in; am654-hbmc has a DMA fast path which a
vmalloc'd buffer would bypass, so it keeps the default behaviour.

The flag is set on the hyperbus device before registration and
copied to the mtd_info before mtd_device_register(): partitions
are parsed inside that call and inherit the flag from their
master at allocation time, so setting it on the registered
master would come too late for them.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/hyperbus/hyperbus-core.c | 1 +
 drivers/mtd/hyperbus/rpc-if.c        | 1 +
 include/linux/mtd/hyperbus.h         | 2 ++
 3 files changed, 4 insertions(+)

diff --git a/drivers/mtd/hyperbus/hyperbus-core.c b/drivers/mtd/hyperbus/hyperbus-core.c
index 4d8047d43e48e..be6dbed113385 100644
--- a/drivers/mtd/hyperbus/hyperbus-core.c
+++ b/drivers/mtd/hyperbus/hyperbus-core.c
@@ -114,6 +114,7 @@ int hyperbus_register_device(struct hyperbus_device *hbdev)
 
 	hbdev->mtd->dev.parent = dev;
 	mtd_set_of_node(hbdev->mtd, np);
+	hbdev->mtd->allows_vmalloc_bufs = hbdev->allows_vmalloc_bufs;
 
 	ret = mtd_device_register(hbdev->mtd, NULL, 0);
 	if (ret) {
diff --git a/drivers/mtd/hyperbus/rpc-if.c b/drivers/mtd/hyperbus/rpc-if.c
index 9eacc9ec7382d..dc172709d1267 100644
--- a/drivers/mtd/hyperbus/rpc-if.c
+++ b/drivers/mtd/hyperbus/rpc-if.c
@@ -142,6 +142,7 @@ static int rpcif_hb_probe(struct platform_device *pdev)
 	hyperbus->ctlr.dev = dev;
 	hyperbus->ctlr.ops = &rpcif_hb_ops;
 	hyperbus->hbdev.ctlr = &hyperbus->ctlr;
+	hyperbus->hbdev.allows_vmalloc_bufs = true;
 	hyperbus->hbdev.np = of_get_next_child(pdev->dev.parent->of_node, NULL);
 	error = hyperbus_register_device(&hyperbus->hbdev);
 	if (error)
diff --git a/include/linux/mtd/hyperbus.h b/include/linux/mtd/hyperbus.h
index bb6b7121a5427..c753cade9d82f 100644
--- a/include/linux/mtd/hyperbus.h
+++ b/include/linux/mtd/hyperbus.h
@@ -32,6 +32,7 @@ enum hyperbus_memtype {
  * @ctlr: pointer to HyperBus controller struct
  * @memtype: type of memory device: HyperFlash or HyperRAM
  * @priv: pointer to controller specific per device private data
+ * @allows_vmalloc_bufs: whether the device may receive vmalloc'd buffers
  */
 
 struct hyperbus_device {
@@ -41,6 +42,7 @@ struct hyperbus_device {
 	struct hyperbus_ctlr *ctlr;
 	enum hyperbus_memtype memtype;
 	void *priv;
+	bool allows_vmalloc_bufs;
 };
 
 /**
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
