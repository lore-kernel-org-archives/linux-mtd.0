Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CFE606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=39QePENg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvgHFrcL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zdzi76XPS4TAilL1S4YkNro7SHRVFh9hIVCnEB7HoGs=; b=39QePENggK+Er7Pzdk2UaK3N0h
	Ac4aTrXbb4csZlaHeN2bfFjnYopLTSyg2CznFOInrbVobKRIlykyTJDMNudbJrS8Zcv/12f/F10ZM
	w9j/k1DWcWnH8JhrplArnsqkimxfYyZn+56ZdVU0eLIHhd9g32mfVr5BBnbOoK5siQe3PPyXUhsPj
	dKEpBMHaCHzzCGL2kj4LXKiYsqoCTp+Impyx+lFTyhS769jFYf5t8xDbVI4GKmnQfqgKC0KZmmgnK
	sZ81VG10hRrzEISCFDpU4z4MyAzCZNWeQX/b3WYdpYhS6pGKTtIbD3TlNP90vJEjWnaFq9AJfhNsg
	mDZtQ66A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMf-00000002ABl-41iX;
	Sat, 02 Jan 2027 06:13:17 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMb-00000002A8a-2J6X
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:16 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce486604cdbso188781a12.0
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870392; x=1799475192; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TX8gp8Rv8SbF788l0QkSA5h6epM2sczCcyuO0zwPKdc=;
        b=mvgHFrcL/J53+c0KCtfRA7gVt8Cizko4CwWnV8agi6oENlQyy0D/BPgfLpwj0XGmzX
         phEMwCMhyDMYA1q8mswlqsKpsWtIFzTzYw6fixFOunLBgw0bpjabhiEYojhtosIDVrHO
         4z11vwJ+ja6F76nLTxYQQTaCykTjXjimkodoCfwRN3qoZ7xXPdFqrcNd7HpK+whTSVrp
         LxGMwfwnD2Kqi2IMfvL/VYo/wiR4rPx/6uRzmTvPj5X3+Oi3lHhOJIEb5k4YTFBqSNby
         4HMRlbmscN/pkCQEREAIkZXivIV+2aUJqUr9a1SuY+a2ucNctysjB5etB22QFqn4odLu
         FhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870392; x=1799475192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TX8gp8Rv8SbF788l0QkSA5h6epM2sczCcyuO0zwPKdc=;
        b=cIECNi0DtuiJC+4hWxcoATqh6MCttjKJ31PbI6yczETCLLpOxbKz7Tr2s9eWewZijb
         9pLANIp+qI497KFXXQ3R8DA41fqTx9erd8ctk7qUPDeLb2OyBqtExJKmy9lOG3hDj1sK
         Fazor7jXEwkQgsTxgMMsLR65PsfvtCHCvRHYL55TR3Hi4dwXq6+ySE7nftmU1rKMiUSf
         jGIJrBfENeR0g/uRbNVXSgDyJj+EMVEVcPLVo/AGfju6PCjp7a1dMieyGHNK7MXaIhTk
         0d/0Zw62ijW6CSaGdnqhN+Lt8ej249D8lzxlHa978eX4LpO5XAWyWCK/2x50IZXsvmuk
         ke4w==
X-Forwarded-Encrypted: i=1; AL+hErEwcnB78yAUjboifPOTKTw2MmGt/YNDwd9//OP+GIensPUF6hZL4BKimPavJvy2Vs2LEZHNaaLgG6Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uHun00NJspGxYJtqMhqJeLDo1tt7NkXzGqTFgLKMeeClsUjIj5p
	747PY4vomvRviPZ/FH1oYjKC5GPV8yb5cOczFsEp2z4a/x0TPpG76GxP
X-Gm-Gg: AZFdTZex5is5ow348TOwCHhOmI8URQnKi13T654jYPJ3ly9KLXvmFxR92ZOz1puN0qs
	Lg8T4XBEjVX9J01iOaKXrs8+CXmKmWYiWcIwfvtpEAsu8ZfXCDFca4U3CsBskJg0SAkp69fPVFh
	HeMBrRqleAQLGXe3N4Mecx+fP6zfbUJF+S4hZ9+LZYVAHCHTXGpcCDPKy8P6nppDTvid5dasY5y
	6UMG37cKXQIdrSupmfO3aZDsHCkpcqcOx05Bt7RlRVWEmRINqdiPiBQdMAV4Im1YsCg2V6i4gPL
	2uon8GkgT/kSdN0iDTqo7YfVCvL+o3uhcSvUJ4YVTppLejc6nN0Xw3XlIr9h6XwwdStMeie9gPR
	MJZILPrpjOPTYJ8BXqE4aRZzpUxHT+N+oYU7G2rsDYb7EqYr9DJ5xG9AC7LpmwMtv1fYJ7v8tMF
	CmdEQalnwJ82hUi22Ql8H2ke360Ia5IvRRapkGuX4dahrBAkjK3Irj7a9saDKGwtbBAOvZ7/xVb
	AaAvMT2Ah/z+jEYc94LLnhUwdDnPEnqR99mhBXhj4d9/2wjnqE/E2YDKZqq+8M7LgWF3cyT/fJB
	oo30IOegRCm6Ooagz4m5PAIyMt/w+I9gh3nk7Famc4i5+/cvHcSqG3xeHMBhq1O25M4cRblbdp5
	27i/ihJEpcZBKIcKJJcck8H3uUW9T
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr44219721b3a.3.1798870392500;
        Fri, 01 Jan 2027 22:13:12 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:12 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 6/9] ubifs: don't un-map the master node LEBs
Date: Sat,  2 Jan 2027 14:12:01 +0800
Message-ID: <20270102061205.4041-7-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221314_634376_5DD93A4C 
X-CRM114-Status: GOOD (  17.60  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the two master node LEBs are full, ubifs_write_master() un-maps the
first one, writes the master node to its beginning, and then does the
same with the second one. The background thread of UBI may start to
erase the old PEB before the new one has got its VID header. If the
power is cut shortly after the start of this erase, UBI may map the old
PEB again, but with garbage in all its pages. The recovery accepts only
one corrupted page. So the mount fails, although the other LEB has a
good master node, and so does every later mount:

  ubi0 error: ubi_io_read: error -74 (ECC error) while reading 129024 bytes from PEB 29:2048, read 129024 bytes
  UBIFS error (ubi0:0 pid 18292): ubifs_recover_master_node: failed to recover master node

Don't un-map the LEBs. ubifs_write_node_hmac() atomically replaces the
old master nodes when it writes to the beginning of the LEB.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/master.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/fs/ubifs/master.c b/fs/ubifs/master.c
index a148760fa4..352a64bfc8 100644
--- a/fs/ubifs/master.c
+++ b/fs/ubifs/master.c
@@ -446,12 +446,13 @@ int ubifs_write_master(struct ubifs_info *c)
 	offs = c->mst_offs + c->mst_node_alsz;
 	len = UBIFS_MST_NODE_SZ;
 
-	if (offs + UBIFS_MST_NODE_SZ > c->leb_size) {
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			return err;
+	/*
+	 * If there is no space left, start from the beginning. The first node
+	 * atomically replaces all the old ones, so at any time there is a
+	 * valid master node in both LEBs.
+	 */
+	if (offs + UBIFS_MST_NODE_SZ > c->leb_size)
 		offs = 0;
-	}
 
 	c->mst_offs = offs;
 	c->mst_node->highest_inum = cpu_to_le64(c->highest_inum);
@@ -464,11 +465,6 @@ int ubifs_write_master(struct ubifs_info *c)
 
 	lnum += 1;
 
-	if (offs == 0) {
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			return err;
-	}
 	err = ubifs_write_node_hmac(c, c->mst_node, len, lnum, offs,
 				    offsetof(struct ubifs_mst_node, hmac));
 
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
