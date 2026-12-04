Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993AF606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpGChgbi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=p4BJefXy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0d28e0U+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KvuUcFz2I8QnW4sRQ7SiVpizH/oc9FnACFJ62gZ56+Y=; b=zpGChgbieSdnxVzZoUJKDbSwN7
	fZMXfePOI0naEwemIZJNhEzWOKxGgERoKgwkR8sgdkshDuGAClpgr9WjJzoGvBvJ3rFYY6rEU2sgC
	sJ+1o005sRU+4od0AIEjhvtDKOWYXtC4Jy6Fmn7R380TtyFSLOV86j+/0+Teozal6R+B/ZZKvZnnt
	TOHl3JO/5SWKoBknEmY67hPKAw1JHQsDjyUkmtsIvupPbq2Jvq86LUQ/STYDClyoGlFgysZtTD9qK
	guy0zqm9OW1cbmEZxZdEAFeiKkMtcfLU6NHGKhV/SvNYIKJ85Y320KWmtM0D02TwZiHK5JGt3u4GZ
	3XHmxukA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPd-0000000HKO7-36bF;
	Fri, 04 Dec 2026 09:17:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPX-0000000HKLR-2tFZ
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 09:17:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=; b=p4BJefXyk5RViiSSSS8aMM6ORZ
	cvr2VWs7bF4v22WMwXjeOKMOYu3uA3UDGX56W476VLm2DuXYt4we/cBfw5EmpqyUH5mB/OAjd3CgG
	kriruRZP/FJOw97jw0kO72R7HNsUhFDRCnBJyXesqfcZFMqr+qlEv/tOCW/ZM26yyjzkI7LYzMA/A
	6PYSNZ9ePpfjC8m+aoTjY4aGaeLHArEq1vCBR11IK6uR5FvF2lDTBztncdGSlA1whE1GWQLCrWhoX
	TOej6/byd5INmhKqZHWHq0G4vaz2stA8hRxgZ9wp1+kXKqw9G9gPEsdSvg05c2TtPzYJ89c8NX4Dg
	Gja6CDfg==;
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPPV-0000000ECpq-0zlj
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:16:58 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1069810a91.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 01:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375815; x=1796980615; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
        b=0d28e0U+sMr1U2UJXtuvHQNSZ1BJOWix/jaVpy6aj0w+OGiXt6X+4Z1DKKa+bdfKOw
         KEW/E2AqZTJV6WL4Gh0TuaChWCLpOJlGX2QhSzXv43jjDeeU7KOcFm+s4vRCCQ8vjgdU
         WsxiSajocXT0TmInnIpzERpXDWF8Eh3X81vO1hiitO2R3tvPBsFUQrAxXV1hlnWL+ui/
         N+C84qoVgQqB+fL6whxcPqYKrzluHTwITQn1twSyZmHleW1xSGCEGpCQKdDZ9tfC94MK
         TYdGNBI+Tj5rsPlRym/OwQ1knU6Tanbr0zNCSEBs7EcQl4gw6irMefKqm5gI6F+u2WdB
         egrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375815; x=1796980615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzX3GqdV/kAdUiAXtqS5GKzq+Rx0oLA401Gsd7YChGc=;
        b=22f0DqWE1ks/cnL4yp82eLxWq//LI/hIKef4qIKVPgMzg20oTxeHsTr6E2idU430Ef
         D/0R+K5ay1yBQ2s5nCKRIyT9zGef5KAykwGhJSzTW2OAbk7CeATcWh/JpT6l79XxELl/
         OTj/zpBjuclTSq0XIzdMrqtv6hIIpvidTzD3ZoSYXn+9kUuxoAW56MMqozwSUvk9h4Az
         s/zT04XkEXD+JKOX2TvBV0cOLDa01a7Cw3UBc5L0UYbAkurOFHlSziE+OcBHpmkrTKQi
         07FL5+gqpD/DLIPhCqNCJyVl293r+qg8VbhmTrhBmmQqvB6I17vp3WRemYTMyDEgeTqH
         v9nA==
X-Forwarded-Encrypted: i=1; AL+hErHAOerYHzL98ZCw50TaxlZHjiezlPQVF/c3R/XyOCyJdpAXX7xPyI8o7w342hoZv4eIFJOdDs6A0M8=@lists.infradead.org
X-Gm-Message-State: APuU4Z+Rd/hB7oRqdFihex+yq/29tczLrvQ0+bnMNR28LpzhlEUV40gX
	sWK31XSkLIZVFoajzV78G4B7ab8a80YNvbuFJeVrilyNXhQo9JXOh5OU
X-Gm-Gg: AZFdTZfCHZ7MJxGOGazIClATGtxo4f6gcGerLRgrn5313UN8CWxW/gW0DF6Mgvuoypl
	cpUcuVwianyeSzyIiMtjl0UgDc1Z6xtvuuzY1u2hBegApzslv/hGjuPIJ0PZGnJeoNsKGSrIX+n
	qw1cdnymf+3OmkJAeKNc/2NYfbGzPmaD2/YBIpixV9Mc5ZNCRQajbW1EsbsHhCUxsSvJGnIBzYf
	bwxP8Zei54GrpJL3yfPou7R6oTOjD62pJYC4fl2ijgHhxhId9S08BckH/RrZHxeK8gOquM6nHc6
	tSmj6rYnC+9bVprALaB72dgRizyBIKirpCKd8W2PfGwKN/iK8zFaWYKb3sL9RHOrPE5Jmvqfa++
	r3Q3u1QluElUxUXx08e0avWtAMrp2Sxs7GZBwhNoavX7lZtFB+tEk80mDPLw5d1kiddnVYFp1A7
	wS4AF9eTmbkCNzu6TJjKCLYqyray7HtvTk0L9pThuUQcYMP2c6y6cCk9MC7LhoZCmt5ZTs5f8J8
	Tw4PXaW2uOiMPoFYcHXbsOkls87Kki6swLhjVIgyppAvSsa6lm36IQ3M18xGr1MG3HkIHaaMx4s
	L9Ru1iD5whKD0v15Qj2jZV3ueS4ZzHRTLQ==
X-Received: by 2002:a17:90b:4b87:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b5e0648cd3mr813179a91.25.1796375814946;
        Fri, 04 Dec 2026 01:16:54 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:54 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v4 3/4] mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
Date: Fri,  4 Dec 2026 17:16:39 +0800
Message-Id: <20261204091640.444442-4-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091657_207271_94D3BE65 
X-CRM114-Status: GOOD (  16.44  )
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
