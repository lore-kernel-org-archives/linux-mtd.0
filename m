Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FDE606A324
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pU18+8w/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBE+JwIL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KvuUcFz2I8QnW4sRQ7SiVpizH/oc9FnACFJ62gZ56+Y=; b=pU18+8w/iqlIjbB7z4PjUzmHc0
	8gAYsYkdYYuOVb3PNh9lrHsWTq9Vkd3BFSN9SCJVr2NzRy/yJzFzmSfSuasLK2n3hEcIa2hV9hdFx
	Uz6vcEYA+5Q60m054AD+vaExdW+oO0USxV8TVsKQlSo5CMSDR4pPeE8wiXp9IF3/aqcTUZY73v5eV
	2nFrLfQ8JliPjVQLANYBfS8Pta+tsCqdh6xZcHk4TildYC/PDU4/qzrAa4a4dkH/6MiUsdDsuXJhr
	nlLZ6zlf+btFgt8ocf9am7+cNbHt88vP1L1tceMS929yxd0IyOhAUZgxG6L4PI35HhO/4+LEXTxow
	2UYKhAMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcU-00000004RAC-2vM5;
	Mon, 07 Dec 2026 02:38:26 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcR-00000004R69-3n4v
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:25 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cdab938dc83so1026999a12.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 18:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611102; x=1797215902; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
        b=iBE+JwILa1fLTFRz+3Gdl53buYr+3ZPk68DtHpPt+I0c01b/BJqg0igDjmtcykJq7Q
         ZQ5pGnUomMKdrYHbl30gHkWP7Z/7uWjZKi8LCs85tcHHzIuAOFKHcjzb0u4CSdLnkExt
         eyDNFQ3zSTaxTtGbVfT/nD6+4IVrN02uRw5ZmQOdYrb8vtWu29fTk9M1AiGV6Gwv4YU+
         a7J5PjNdgajEU7sWYgLd5rFW49rwKB4JHDyNRzPf39l+uHT+UsoPuBjFm4jUVRFZcvm0
         Nly4XQgnYHZXNF8ynuUk9Pz1MFdjSst25j3ZbWNChQRv4Lq7dZbrB7RstysGGDktvThi
         esGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611102; x=1797215902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
        b=zlyBw1jJzay/ZzLLPVbv4XS9OhZBAJI2HzwtB8N8vgbN24jYf8mN1Vh7siCDzB7aaR
         t9NfJShOrEze/8ALC6Kc+f/UslAAtHdJnj7XfZyxVhDl4opESJF2TdWWLoH9h+y3p7vU
         BCwIxGEHR/IT9m+RK2vBu94hGOeprqON3o6GVmaCaNSBnyfnSoHJc8qevJNZY6QTgrvS
         GWWsgXBmkjfp3p+KRtwzgysxHvnNzje9PJ4NREJlAECNSrfwgm9ZoILaQN+kk38iOsdq
         aRGAM/al/himwx+9wTRHovp6ncvWaqwYdvqvjQa9HaqtxrW+45VpaEzb4zoMvp1bxzIK
         WJ3A==
X-Forwarded-Encrypted: i=1; AL+hErG7MQHDKlMJxTamRo8SLCw1Y0vZ0WLd4A1eltjJImTeJiHBOFQ9beO64zOmmTOjxwzu9pqvu1vE3rI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFqQZhgO/2sYepY6jvGJmW9wMisYTuWAWiAoYQBqbyvOCvXr6JG
	miIprrlf0+RhJd/RZIXjd2HMZ/Nl0m0SAuS8qjv30sPxPzl2kFkZaH/m
X-Gm-Gg: AZFdTZeDMe/a0ZPQsCqcBQw8WjtmpOJ3+2ZIajzPBjBMT9ufjFqIJHxy+dIAzANV7mH
	BBAlMHEmbHZoDrKb57ogl+JTpmIxZb9aDS7No2QqlEvswbPHm/i40t6v8RbKPVGK8+oXcHUU+hq
	pG3HRjH6NX+3j0BVeVfSkgQguQkahswUJVXqJCd0gJmKYWgwB2IanTW3pN5uVTpiZ6BDpwbTK+E
	q6CULBihyGfjGNc0CXQgNQc1cIQiNT5tTl+0cwOY76WkS2JW/F1Cekzw2x1DAdjP8zDjpikLeGT
	5GI7TbQVdfG2z3U0MNt/Qh/nBhyjzJY5jy/W8+BeOdHRRQXS4scbiQrVUWKRCQlt5BauX14/zI/
	3XF3g/XbtMi0Jwro/UjG89Qy+j0ivaC0E0xRlWKM/vi3hH9a/2VRlnlIakiyCcuHSH+lOpUTihR
	JhHi/nc8nzPWVIbBioEEble20ilUtzfFqC1nmkidyzrGFVMV3d6Xf3fD2aTzekp9h6oJFX7fpNO
	1vxCpoNir2646XP4Hl432PxTci3UTygf1OT8XQ0vaODPSEKhD6yYuGcTiz3MhWBpzt9YGMaE3CJ
	S3hLBPdC5Sm1FSl5iEA/j2EhDT9kSxg5L5s=
X-Received: by 2002:a17:90a:d607:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b5e064a30dmr7726094a91.58.1796611101674;
        Sun, 06 Dec 2026 18:38:21 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:21 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 3/4] mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
Date: Mon,  7 Dec 2026 10:38:00 +0800
Message-Id: <20261207023801.1784434-4-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183823_946856_224BDB61 
X-CRM114-Status: GOOD (  14.86  )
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
 drivers/mtd/mtdchar.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 2b6e70864bfbb..047540e24b01c 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -111,10 +111,10 @@ static int mtdchar_close(struct inode *inode, struct file *file)
  *   FIXME: This _really_ needs to die. In 2.5, we should lock the
  *   userspace buffer down and use it directly with readv/writev.
  *
- * The implementation below, using mtd_kmalloc_up_to, mitigates
- * allocation failures when the system is under low-memory situations
- * or if memory is highly fragmented at the cost of reducing the
- * performance of the requested transfer due to a smaller buffer size.
+ * The implementation below, using mtd_alloc_buf(), mitigates
+ * allocation failures for devices that did not opt into
+ * vmalloc'd buffers by reducing the buffer size, while
+ * vmalloc-safe drivers keep the requested size.
  *
  * A more complex but more memory-efficient implementation based on
  * get_user_pages and iovecs to cover extents of those pages is a
@@ -149,7 +149,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 		return 0;
 
 	size = count;
-	kbuf = mtd_kmalloc_up_to(mtd, &size);
+	kbuf = mtd_alloc_buf(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -193,7 +193,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 		if (!ret || mtd_is_bitflip_or_eccerr(ret)) {
 			*ppos += retlen;
 			if (copy_to_user(buf, kbuf, retlen)) {
-				kfree(kbuf);
+				mtd_free_buf(kbuf);
 				return -EFAULT;
 			}
 			else
@@ -205,13 +205,13 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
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
 
@@ -239,7 +239,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 		return 0;
 
 	size = count;
-	kbuf = mtd_kmalloc_up_to(mtd, &size);
+	kbuf = mtd_alloc_buf(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
 
@@ -247,7 +247,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 		len = min_t(size_t, count, size);
 
 		if (copy_from_user(kbuf, buf, len)) {
-			kfree(kbuf);
+			mtd_free_buf(kbuf);
 			return -EFAULT;
 		}
 
@@ -294,12 +294,12 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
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
