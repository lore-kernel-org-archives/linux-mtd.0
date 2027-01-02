Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F7D606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nh+fEHEA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmWbS9CD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eM28uwqkUp3ZrkhV4Zcrt77wwwDApAevhAU0KZJJ1ew=; b=Nh+fEHEA5fiNz+V00VpqJul8pV
	2HNglHDtvaePqIGzZGoBbkHnfrz86QmCfVb5+ulSKOlzfgJrY5D+Au+vhX9aHqGhm0SOqWCc6Tcnm
	kb1pzW4epqiauVtbQ2bWwKBLQJv04nFYVG7AIfPlkw6an2EJO7/G/eFNgj5QjVnmbfYlPCk36uagg
	0hMvDb4Bq66jL4dS/A4HVjB357HR0Y6RTkYUe4cT10czqpFTYHt4AjtjzOBFPeCM3l/7ZbThtQUAr
	d+TnlcjeEUszs0z49hqnlzBfZxnn7N+B5wz/yixqi4P8SjQM/zDektcLXOUoG1gQ2hzfbg2GQemvd
	BptndZOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMj-00000002AEO-0Ox9;
	Sat, 02 Jan 2027 06:13:21 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMe-00000002ABD-3r9I
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:13:20 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1dcf62bcbso361852a12.3
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870396; x=1799475196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1d3Si2dubPZmVY9FPX3daYCcEm25g82NOznYLozaQ8=;
        b=bmWbS9CDV2kPH/l/JswokPgoUxYikouW007nwqmWGEFaBHynB+B4UUJvBHlgQ3IOBX
         ourDFBz+Eok7T22WCk/1zanWjfEHmWDecPJP4vAtBf4sdqW9njzXQCEl6sGvZjWf7HGg
         tHMzwQtk2ThllOR+o/QUU799kvzbZjBxPp+dj+FGoCp9BIpT29qcXCpurGr9tsjqQeZX
         IMiPwP5M10Y0LsDfxUIX6CdVphjP6M/0N0SUsyvoUnOoyLM++8GqR7tIzQrY12n6YAK4
         /sur9D5vt0lG86P8q8pBdiN46UqTpqw22Si7HTMcTZCXdanR1U0pE5H35Jq0ePqIJ5Mc
         THxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870396; x=1799475196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d1d3Si2dubPZmVY9FPX3daYCcEm25g82NOznYLozaQ8=;
        b=Yj3Gq6sZP3miJInDCHIr7l4UG99DRvoorcDkPcdXlBpn5KZowwnQaio/XraqFTHs2m
         cQ/2a1a2EbjcHkmId+mZUn/5ovKApyrxEnXsGNT6SLtbAGie1jZVWG5VNINrrus2YhAc
         y/mAnaWgW1iQGEmCY1N5Gg5sfTGj7Sp3CNWNJedUeSSK0zFb8cfVZcV2BqOwp+x73Sid
         cPY9REO4iaJWy3R5DG8i0JNn5pZLkltYP5wwlo4jsrdnAS5T3AEc9jG4FvVcK+FIPkKL
         FYdI1q1+TEssVlgpB7AxySwhlU1PEOik+gegnMl4ZFhCf3fKIvNmApAI+C5F0o2Y6Ol+
         Ktlg==
X-Forwarded-Encrypted: i=1; AL+hErGof5HOan+liQZrig3aef1n4ifrf2nGGRF5DP9dhg8G+AEvRHBDjs+H5WBCo38LiGtP/9Q/c9Wp6rI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFt7R6UV0JZ7r0Q6eVduQ4Cf+Y9Zn6gfzNthJPGyKZgEWyJt4kU
	Rr+7avcmk5xiPHU4GtlacQjFsC4oc9ELdqbBTuFABtXholtVGY2/X23Q
X-Gm-Gg: AZFdTZdNIcgDi8DHywOUL3QwzmMWE7T/40lBr0PUQU9v/mNXahEm8RCVmTUZZi85/hc
	MVqoNRHjKMB9p1x3MuNepXWKM37JguTwQ7Id8nBgoRmbiQ7TTayPqJNb/Cu22qhHUM9MFZ9rdPm
	D6NsbxLYaIuzAJWAo3YHw/l7QHpZNnZNJ2p08/yehDlSP/jQe5BTlApYfHJzDQupRxyYS7uLLSI
	3GEh7R/KncUrvM/NdCa51xf5gVwiMMDObJBbCN+/6pppBpAf0R5wu6g9Huab56Hfba+vTVvN5bs
	w13cm93OpYGL1j76dHXSQr+aCb1VF1DzR0/F6/mdLwntYGeJ7c5qzATGNO2upCMCcVr0gug0weS
	MP7E8vmiY/x3Mp5+0gUaNbP02zkrQ7stUpcv+tMipDFza3AASitz8L/l/a/6/J2uOF8TuHKHX7O
	S8iQXinvRWi/zNhaRNQB91hH8WQmn72T9ZPCVdSde7hqNYXjRP+9k7BWIW+Qbu8kfnUcgAGrgsN
	jAk5wbsShkTIJcuu8me8PGI3REA46ArYWS6N3MRL1hhDmL0xPK9+8G5dhhTMjkE36kRxrVZThrK
	YkqfST24hCUIV+jT3PouVlTVKV9YADPkwcfJEjbGfGLDt3YF+iMvHoFWwBDucRTss5LHIoAKNA5
	HeunjlXITAPeqtEMgTNeycjm5QfI3
X-Received: by 2002:a05:6a00:c1d3:10b0:8e9:3457:4b33 with SMTP id d2e1a72fcca58-8f274c09ba1mr33446091b3a.1.1798870395887;
        Fri, 01 Jan 2027 22:13:15 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:15 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 7/9] ubifs: recovery: don't un-map a journal LEB
Date: Sat,  2 Jan 2027 14:12:02 +0800
Message-ID: <20270102061205.4041-8-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221316_962430_4675FA5C 
X-CRM114-Status: GOOD (  21.04  )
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

If the power is cut when only a part of the first node group in a
journal LEB is on the flash, the recovery finds no node that it can
keep, and un-maps the LEB. But the log still refers to this LEB, so the
next replay reads it again. If the power is cut a second time, shortly
after UBI has started to erase the LEB, UBI may map it again, but with
garbage in it. The recovery accepts garbage only in the last write. So
the mount fails, and so does every later one:

  UBIFS error (ubi0:0 pid 1): ubifs_recover_leb: corruption -3
  UBIFS error (ubi0:0 pid 1): ubifs_check_node: bad node at LEB 14:0
  UBIFS error (ubi0:0 pid 1): ubifs_recover_leb: LEB 14 scanning failed

Don't un-map the LEB, but atomically replace its contents with padding.
The journal goes on behind it. This costs one page in a recovery which
finds nothing in the last LEB of a journal head.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/recovery.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/fs/ubifs/recovery.c b/fs/ubifs/recovery.c
index 5c9dbf0a08..dc4aad3c05 100644
--- a/fs/ubifs/recovery.c
+++ b/fs/ubifs/recovery.c
@@ -482,6 +482,25 @@ static int no_more_nodes(const struct ubifs_info *c, void *buf, int len,
 	return 0;
 }
 
+/**
+ * drop_leb_contents - replace everything in an LEB with padding.
+ * @c: UBIFS file-system description object
+ * @lnum: LEB number
+ * @buf: buffer to use
+ *
+ * This function is used if recovery does not keep any node of an LEB. The LEB
+ * is not un-mapped, because the next replay will read it again. If the power
+ * was cut while UBI erases it, UBI could map it again, but with corrupted data,
+ * and then the replay would fail.
+ *
+ * This function returns %0 on success and a negative error code on failure.
+ */
+static int drop_leb_contents(struct ubifs_info *c, int lnum, void *buf)
+{
+	ubifs_pad(c, buf, c->min_io_size);
+	return ubifs_leb_change(c, lnum, buf, c->min_io_size);
+}
+
 /**
  * fix_unclean_leb - fix an unclean LEB.
  * @c: UBIFS file-system description object
@@ -502,6 +521,10 @@ static int fix_unclean_leb(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
 		endpt = snod->offs + snod->len;
 	}
 
+	/* See 'drop_leb_contents()' */
+	if (endpt == 0)
+		sleb->endpt = c->min_io_size;
+
 	if (c->ro_mount && !c->remounting_rw) {
 		/* Add to recovery list */
 		struct ubifs_unclean_leb *ucleb;
@@ -521,7 +544,7 @@ static int fix_unclean_leb(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
 		dbg_rcvry("fixing LEB %d start %d endpt %d",
 			  lnum, start, sleb->endpt);
 		if (endpt == 0) {
-			err = ubifs_leb_unmap(c, lnum);
+			err = drop_leb_contents(c, lnum, sleb->buf);
 			if (err)
 				return err;
 		} else {
@@ -988,8 +1011,8 @@ static int clean_an_unclean_leb(struct ubifs_info *c,
 	dbg_rcvry("LEB %d len %d", lnum, len);
 
 	if (len == 0) {
-		/* Nothing to read, just unmap it */
-		return ubifs_leb_unmap(c, lnum);
+		/* Nothing to read */
+		return drop_leb_contents(c, lnum, sbuf);
 	}
 
 	err = ubifs_leb_read(c, lnum, buf, offs, len, 0);
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
