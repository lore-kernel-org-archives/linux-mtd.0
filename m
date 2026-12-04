Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0754606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 22:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AgUznvHR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByuzwkjS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BBMnsu8HLLU4l3gBXzF/lJwCB36UCU20Asx4wpRBpeE=; b=AgUznvHRTHOXRxoYhdRLhOHNyd
	6bzyqf9YgN4P3P2n84C81Zn5xDHriv9l5G1ucS7pm10dvgUNB1Vlrcx90r1O1McZk51NT/QfQeAA/
	aqy9CrL1LUGSIQ+/ENidFRUG5liDTnep03bSe1b8cUaMaywo6ksFMYQw1+WkZHNKm9UgUyHmgdlRb
	T8lWsO9tW7lfURY2d1TilIHRHzbyexJ16xHgYl/vf24cCgnnYykB59++KUZAxseYigkCQW0+WHWUl
	eIyRZZN+jHBQvJFMteHwtNXhzPaBJt9t0PF/qXafcvHKTScTWbdtQZ5H9I7b09K457dazT1LyyRUO
	fgw6HrQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbmv-00000001fpP-1JU8;
	Fri, 04 Dec 2026 22:29:57 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbmp-00000001foH-1kB6
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 22:29:53 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-4adf4431ca0so422535fac.2
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 14:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423390; x=1797028190; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
        b=ByuzwkjSW1U6sWF+/Sge0CNzv1xQ4Gj0fKSyEReokzUwqqVbEQ92ITRpfyhI7HwWaf
         QfP4e0rVxWubOHfbvWzw+eTCgZUJiJcDWmZwiPNEir/3ezp+Ih4WMjjP9FUqND79ZK6p
         2to2+YkEUAmXiR2Wz0hnzZUFb33rV6XO0mOpAGngMHTw3TSfk5vmXYb/WjBeUWPPAtPH
         TL4AzEojygsbyH2HMwUYqUaDwQZ01OOjIrbdxftLtMxNMxBADYlDX026qLQcxGGbU4Y/
         eSow70RjAp5nrZz0rJqHblDE9l0crv6Jv23fgatpZMAq6eO945nAP4VX20PqwsJnOQKt
         IRGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423390; x=1797028190;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HIv0A2Wg2s1Q85IJ++4vHmP54K5CL/ZuBXnm7eDuSs=;
        b=Y2gLfwsPDpJJBoxkbOdGUBTm5bfSw8sqL1SZ2IPncpL43grHeSY+wDZl5YBkJU/sb8
         gI3QVnbqxQjLM93zXUCgvo8Jkh/hc6N+vtgkvJVVc3xpicsGtIEhJtfOXzHDlmMPzL0G
         ZIjDeqfSBmqWHth0neQGAt/U2HZOy+231l7kr9ALd5ujg1gx4eYc8hEy9+KzVNc9Qb/d
         le4MgGDJHUbcgDz96gIawIbloSLSE2yV4Z8mLEIXrUWiAJNDThym/KhCRci5igdO2NeR
         7Ein4KCmchdqNnTWZ1th2FG/HzvULNdSAAjUFLGpydtsOf7Ou6yVCF51LyWH++6zZeCI
         xKOA==
X-Gm-Message-State: AB4q+uEumPKkP7yOeiEmJ6/4vZe8mLICCcwpX72UnGwyRSCxpkPoNlzx
	XzsxfSaeuiS0onIPEbftCwkpQY2xM0i6MofFqrjlNaaleEKEwrgWEEGj
X-Gm-Gg: AZFdTZeOtOqyd1vKpZWlxDAgLJzYGC6SWyjoBWYemeQHiu0WGyKB9KnWppxb4/79Cdb
	WsjPEHLsLD2MK9giX6s7EM3uNkd39r1E9uRGM1+sB4Ks5ps8Ck0yTvqvMILNZOwEKg9Q8tsykkY
	BM3F5PMonZTKWxXnOrp2O8Fm+UHyysnSKih1DFQuF+5W7sByCRPqZH9XisN68fQ+Am4Hv54p3Mx
	iGzpYGp7bQtOaGTlOj4QOjdLlo7dwRQnlOkvmcudxe6xT9hNTasVw+dbHlzEIkDZe0VuqxPM+eT
	200i7pMTjsIMHKOSZKdCVat83tsDTqaezRjied5uPnmlNTqrzrEjF2OyNzLdEmrZHoU/kKkUPas
	li/ag8t9pXsQPOkl6nw7zGJwl4Oyoz6AFfze7Bl6onf/q95eSFFx093pwwZ8sk7ZwxblBduKwRL
	RwonjQbTEFXxoFBY/e8RLCxYzb+7GcS/g/7Kn807tSFc3Qc1TkAp2x2+yfBvR/eluPDyMujS0UU
	KKD/zrNyAf6LARRereI+erQQSFUA7CQnfTSDMqsgvavFV/WOU0A0ipaHrsPwRkW0Or3xelH1tOH
	3ONPe4FzFsxHGin4uLqqgc/G+Tt/gqbE5c1jInfaMFYg72DDm4raYl3itymp8sjp4uiHnka1Umc
	Qy44I9TOKC2kV0Ji0L1XlOEfWG0GeEl+olwCckMNPQ9gbb3nrUOviqKnEp9uhCNb8areCnT20+P
	KG/o5Byw3PVG5Fw+gjZrFw92UAU1+AOq4eGOvKaxZ8YBuk0WTMJNnTOg==
X-Received: by 2002:a05:6871:3312:b0:49e:59ea:71f3 with SMTP id 586e51a60fabf-4e3d70f07c6mr2741778fac.40.1796423390214;
        Fri, 04 Dec 2026 14:29:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm2161356fac.12.2026.12.04.14.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:29:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:29:36 -0700
Subject: [PATCH v3] mtd: take a reference when opening an unpartitioned
 master
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPTW7DIBAF4KtErDuNofWPuuo9qi7G49eYqOAIq
 JUq8t07JJssUwkWj0Efj4vJSB7ZvO0uJmH12S9Rw8vTzsjM8QDyk2bjGtdZ2wyUf8bgC4UyUeB
 ckGg5IVLCFxKigFZLbMe+7SaZ8NoblU469efrKx+ft6zMEVIqXW+MnEFj4ihzPVJ9X3fEudTx7
 HNZ0u+15Wor879CuiwNvWWWQTo07fshsP9+liWYWmh1d6ZrHjOdmq04OOg/wf29uW3bH3VaH4d
 bAQAA
X-Change-ID: 20261108-submit-mtd-master-open-reference-v1-a1b756dcde47
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_142951_480070_9F9F7AA8 
X-CRM114-Status: GOOD (  15.92  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_MTD_PARTITIONED_MASTER disabled, a flash device with no
partitions still gets a /dev/mtdX node. Opening that node does not take
a reference on the master MTD. If the driver unregisters the flash
before the file is closed, the core can unregister the MTD device and
its NVMEM provider while the file is still open.

Take a master reference for a handle on the master and drop it when the
handle is released. A handle on a partition still takes a master
reference only when CONFIG_MTD_PARTITIONED_MASTER is enabled.

Fixes: 264725e35fbc ("mtd: Clean refcounting with MTD_PARTITIONED_MASTER")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on mtd/next after the module-reference ordering change in
  __put_mtd_device().
- Link to v2: https://patch.msgid.link/20261120-submit-mtd-master-open-reference-v1-v2-1-5c2e2ede4ea7@gmail.com

Changes in v2:
- Clarify which handles take a master reference and what is released early.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-master-open-reference-v1-v1-1-871aac8c6e05@gmail.com
---
 drivers/mtd/mtdcore.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 0d041892e173..7d3215e44671 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1321,6 +1321,7 @@ EXPORT_SYMBOL_GPL(get_mtd_device);
 int __get_mtd_device(struct mtd_info *mtd)
 {
 	struct mtd_info *master = mtd_get_master(mtd);
+	bool master_ref = mtd == master || IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER);
 	int err;
 
 	if (master->_get_device) {
@@ -1341,7 +1342,7 @@ int __get_mtd_device(struct mtd_info *mtd)
 		mtd = mtd->parent;
 	}
 
-	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
+	if (master_ref)
 		kref_get(&master->refcnt);
 
 	return 0;
@@ -1428,6 +1429,7 @@ void __put_mtd_device(struct mtd_info *mtd)
 	struct mtd_info *master = mtd_get_master(mtd);
 	/* master can be freed in _put_device */
 	struct module *owner = master->owner;
+	bool master_ref = mtd == master || IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER);
 
 	while (mtd) {
 		/* kref_put() can relese mtd, so keep a reference mtd->parent */
@@ -1438,7 +1440,7 @@ void __put_mtd_device(struct mtd_info *mtd)
 		mtd = parent;
 	}
 
-	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER))
+	if (master_ref)
 		kref_put(&master->refcnt, mtd_device_release);
 
 	/* must be the last use of master */

---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261108-submit-mtd-master-open-reference-v1-a1b756dcde47

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
