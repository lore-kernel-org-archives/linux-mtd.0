Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759BB606A332
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 05:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fGNl6Mdo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2gHTc+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Mmkr5cGn98OLoTYDZj7xaQ5E2tkwys+FXGEDIsph0U=; b=fGNl6Mdoufx4bstmhfR893n50Z
	Ufa6l9gx6jjeYy8ZRcFZI7T+kVR8edHaelRtDPB2gZvpaNOVSjsCcGsyd1FBpfP9n+DSY5mmIPINV
	BIddJ2q/6VB7M4UYQ0qpdzeZiU6dBGZw6B9m8cmyLg12rZHGav/Pyv/lhQdFx5MFhMiSjLGAFQZ2G
	fq87PzU6GGspq/Ir3NeMsycbhZKPxepG94MnSy2574960TakI2hw1iC/oSb10Pz21SdW4I/tcxS/+
	D1ZiCeHj+08rydTOeIvKlQTZtAXMa1dZ20mhirbUM0nJzD+pxAuXaRuuxfhUV3o8RCUj1z0MVLf1N
	mX7PHvLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM8G-0000000GirO-49nA;
	Fri, 04 Dec 2026 05:46:56 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZM81-0000000GioL-2wNM
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 05:46:56 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so396926b3a.3
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 21:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363201; x=1796968001; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGzjYYK2RrRv1SuL2YUffxkbeCFA16ZG+Je/ZdpQngg=;
        b=S2gHTc+MBQYrNJQccHFKmCmiVsH5D3jH/6Q5gc1djdQIAt12UJQOn1WaHr7pEx+rS0
         q6wX6a2si8kGj86qEcPzRDiBVfMZA51pCM6eDqWaPzcHSi7rIbIF9rYrJNH5XQd8s/yj
         L12dqPLYJGW3BGlf8RqnZXoOg5CeJKGYjYiQMOBirXOP3JtLWuk4grfl7C/MuVwDxITQ
         FZ2tyy7fp8qRhVYr2EvhYMT5ufV5VzNYaLZK8bwXPlfSeKcj2MANuYr1zs9KmukK5lU5
         Cf3FL+EEgOh01/OwiF+JduCtZK0E9gfUEtejeFQj2+fSv0WMoeYxJkoiEIfB5XaSdXJz
         mo+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363201; x=1796968001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iGzjYYK2RrRv1SuL2YUffxkbeCFA16ZG+Je/ZdpQngg=;
        b=q6tbyFjzbSGqb+9N+YtOz+De94aSBpYvEmlFMmm7uv7JMXU6PPOSqHvNzWEnu4XE5k
         kBTyWti+uAk11fcnq3KOhyTAum+0liVofBhrON41vj1eKP7w2pSUwlMY3fouwGUjWLlb
         Ks6v2jSSnrPsGHSWLfEJ5neSFqC+jLubKQ5dqqCOGT6VmUgGEwUqqyrSM5Gr2+pC9ron
         bfFigcA+eUfi+4cCMuXLags/tODJtdGfX42XNcAK7C04fJMdmNNger9ji8HSaj4lZhb6
         0BIpIGggYzN5ox3J/NgwS7I/zsYHuF1JNxf9aP/lpL8EFZpEC767o3mGA4Ae9CnVXfHC
         2obQ==
X-Forwarded-Encrypted: i=1; AL+hErExUE8kh4kvA7jOmksYLVS9Vz/7IR7hORwjwC3hgr0s5d6i2CEPnQ9z7KQnkW7G4YI+2r1B9L420jU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8qs5IMmluLw7Y9GAiiFBtQtG7nApwhIm8jqBrwlR7AfdSa8CMm
	gdAPFoAlnptZyuojgBNuTK6I0OKf8nTzyZ4+zY0NuQLy3rDp26bQnU1J
X-Gm-Gg: AZFdTZeoBDXGPwmimPcs4b+NVjgB9GNlzca1uYCeu9Ac6t+Z1iErLlXqFrNbNe8CREO
	N/i0Ckft2fbjWqZ/GwFE0Wr51BE1GvwvtCms+vptsRibSagAcwoN8sOPD6yhIlPZ+wIkN4jeGr+
	IrbufUJ2SKFF1+aGTUi9dwa54C59O4IEF7FUm0MY9vOXnCiXeGo4tlrNw7RiXGwUXK56JAez9JL
	3xhqi8a12nqXS9MZVgjqzLuUoqaGf4SctPZfFUrdGjkLoVV3JR3OOjD1Z8+PmA99b4/F7m9GcfE
	TVwb1dbNzKVaBrj+7Ev2+b+xttC5sfxSl10htzBECa45v5/83rtLZlNYJ9B3vcXK0m13ptM2uVz
	+CCSh+pv45+98auJ5mXMMMXDnnDRnKFpIdgevru8couJTw+042zzHo/dh8z+kiGsp3/bmnPM0MW
	GvSn2VqqBsGh8nvfY70PlauecjcsJBDDyfHAQpZj+dS5Fig2KFXKgMbm/+psm3BzvwK/NnJGgwo
	hoKCFJvJqszkbWOHnCrhI7l7arVXxsmg3CjqrlRwWwOm+KyEBo/Tpuy8xCtN37/Kzs7ipnWnY5Q
	qOuXAPqesNOo7+jiF/EDSEpPBqPTP7MYRQ==
X-Received: by 2002:aa7:8891:0:b0:8a5:a8a2:95a0 with SMTP id d2e1a72fcca58-8de2e0e3863mr1152322b3a.52.1796363200773;
        Thu, 03 Dec 2026 21:46:40 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:40 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 2/4] mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
Date: Fri,  4 Dec 2026 13:46:28 +0800
Message-Id: <20261204054630.3443342-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_214654_813677_8F092E7A 
X-CRM114-Status: GOOD (  16.07  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtdchar_read() and mtdchar_write() so far rely on
mtd_kmalloc_up_to(), which halves the requested size until the
allocation succeeds.  Under heavy memory fragmentation a
multi-megabyte read()/write() thus silently degrades into many
small mtd_read()/mtd_write() calls, which is visible when the
low-level driver cost scales with the number of transactions
(e.g. drivers forwarding each call to a remote controller).

Use mtd_alloc_buf() instead.  Devices whose driver did not opt
into vmalloc'd buffers keep the current behaviour; vmalloc-safe
drivers keep the requested size.  Also update the comment above
mtdchar_read(), which still described the old mitigation.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdchar.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac72931..0142cad65aee3 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -111,10 +111,12 @@ static int mtdchar_close(struct inode *inode, struct file *file)
  *   FIXME: This _really_ needs to die. In 2.5, we should lock the
  *   userspace buffer down and use it directly with readv/writev.
  *
- * The implementation below, using mtd_kmalloc_up_to, mitigates
+ * The implementation below, using mtd_alloc_buf(), mitigates
  * allocation failures when the system is under low-memory situations
- * or if memory is highly fragmented at the cost of reducing the
- * performance of the requested transfer due to a smaller buffer size.
+ * or if memory is highly fragmented.  Devices whose driver did not
+ * opt into vmalloc'd buffers get a reduced buffer size, while
+ * vmalloc-safe drivers keep the requested size, so large transfers
+ * are not degraded into many small ones.
  *
  * A more complex but more memory-efficient implementation based on
  * get_user_pages and iovecs to cover extents of those pages is a
@@ -148,7 +150,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	if (!count)
 		return 0;
 
-	kbuf = mtd_kmalloc_up_to(mtd, &size);
+	kbuf = mtd_alloc_buf(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -192,7 +194,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 		if (!ret || mtd_is_bitflip_or_eccerr(ret)) {
 			*ppos += retlen;
 			if (copy_to_user(buf, kbuf, retlen)) {
-				kfree(kbuf);
+				mtd_free_buf(kbuf);
 				return -EFAULT;
 			}
 			else
@@ -204,13 +206,13 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 				count = 0;
 		}
 		else {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return ret;
 		}
 
 	}
 
-	kfree(kbuf);
+	mtd_free_buf(kbuf);
 	return total_retlen;
 } /* mtdchar_read */
 
@@ -237,7 +239,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 	if (!count)
 		return 0;
 
-	kbuf = mtd_kmalloc_up_to(mtd, &size);
+	kbuf = mtd_alloc_buf(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -245,7 +247,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 		len = min_t(size_t, count, size);
 
 		if (copy_from_user(kbuf, buf, len)) {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return -EFAULT;
 		}
 
@@ -292,12 +294,12 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 			buf += retlen;
 		}
 		else {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return ret;
 		}
 	}
 
-	kfree(kbuf);
+	mtd_free_buf(kbuf);
 	return total_retlen;
 } /* mtdchar_write */
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
