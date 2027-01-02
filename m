Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E44606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vwbUTe+p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAFbkpZH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+5w3+/51N1AqVC+kfVdPXLGBDQc1P1dLd8N9Sq6xqYE=; b=vwbUTe+pZimuYO98kAGIwBSEwc
	N0obf+iHe21ufPJaSUbx4O8PTuLzlyFfwktwxEowkyJAOe7vStENfrCNQhAEH0ap7ORNIgcAy0pr+
	ucw66dzGgk2aG5Rtv7kcENOutHY5+o25sBKnqFTUNofBrtOASaDK/QS37WZUWqIdBx9P0sXyK71m1
	e/FKEQQM85dolokuxsmwu36K1S5ztRaQC6GJCd/gG6gzZArQlikcknJqCd30Bn2te0jycoCdRdJP/
	z7eNhnSDWuCcn2ykO2ifJdKqihcndjtfW9JKfKtzcIs/P+JmmlQK1Z8UlRT2P2pnhMZVWVfu30cio
	0Dq1ELPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMM-00000002A0L-0LNx;
	Sat, 02 Jan 2027 06:12:58 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsMJ-000000029zi-1wEB
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:12:56 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce476c706a9so279190a12.2
        for <linux-mtd@lists.infradead.org>; Fri, 01 Jan 2027 22:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870374; x=1799475174; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGaHKCrm0+tc5ooQUca0UafDoB0ok9UDedevzRcS/1U=;
        b=cAFbkpZHp7Nt1jspgu74KmGGz0M12Lpx12XE7IPkW8rOa1QErWV6/XSSgEJ428CTBk
         r/2ASA/9b1TudGtIsHgPO9pdevHbqL9nL/hc2aGw3ZX8wuXRiLYJTODvtKqdeOFA3BB5
         jRWUAUOzASeXrISXmMK40NjKHUeSrbGQnoo9WDAsKEMGBWBkdela1nPVSPFXm7lnY/1r
         SEt1TbXJ9X53zpAigvSltCwNODnLopfFMvpZ+zJLXwnuW5WhXKL25/QIwntFvUU97ngH
         QgSpDkWA45r39XVIyzi57EOo0g7MyfoIycFFqqnAxJE7QdhWYhm1otJtIsrH78M+1LBv
         mRow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870374; x=1799475174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGaHKCrm0+tc5ooQUca0UafDoB0ok9UDedevzRcS/1U=;
        b=ev/V+iXW+P6TDzX0pcG/tuMdQOORn4BPkhPTmd5V0Cjnqb6k6KCMzoV1mZc55JIKwP
         bcPcXwEQgYfeY7hduA2qIJTuRHATrL8InezvrnX3cr8FU0u/ts4oqI0jpRT97t53lUo+
         V8D4jxmC3y2PbDp35NVHsfwhgfQmGx07MeV7sI33AgGdGD7yTBYW+SaoL0r3PEmoUPTW
         IP77WBCiLb0F4AHTIP6Meu8uTdw25vNqPZNPtmaR37xVD30FTaAEFlBAsf+Yk618HY/Y
         q8jrePUE9ZAZfWEfUnwlEzqIJSBt/U1DaYM//EzIFnyyKYPoud0GDTh4iDa0KUuSTetx
         5rPg==
X-Forwarded-Encrypted: i=1; AL+hErEn/MldxqB1VlNV5zWCLfV+8aGqCsT46vdfsui2hR3WmCAAqbxmIeQYdy3xiDySjNhE9zW3P3erdys=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYRMolSstpfnweI7s4wi9JXZ1KBA66yn7xQUgmCsvN42jRHsz5
	N8fmWUwOcW1ssb/2FKrwRPDOw5wewLDogm1CUhcRXeQ1gg7HziRqnLcO
X-Gm-Gg: AZFdTZcsItSOXS1msGpoJlLX4i/vy2K1gzpeT9QiI4fGActAyHSAJD6Bv6YxoWFZme5
	3p4eiGmbNPW4IoEwjKYjFOZ6ilvkJbQUibHZAc4pmNw6fBhKnHj3lehrm53VDJ9ixlqo3yqu3xA
	2Hz6I7Z903+Qoj5PwVCOBfXsze4h5ieNFkb6lfc3X0cTN/YOVQ+loJ40nkQ41CXdFUJ6bvhJqld
	zPdZxSxINWS1d4q0R6rBJHFbZJZo1WX3YYaN8HJCEk/Kof4ISFv+iHQ/2uXmNRMblllF06vhJZD
	AlSk/YmwNcY2N24+LVv4yAe2qlD9NIh5mYlTryGsZ8vItMzFKQVhBc4uUd6ag/Hxzni4h70nhhz
	lwGbEJviVQ0RfOx3pqWIFVWw8yBSI039Age/PGyQ1kKc5J7ryIjzoB0jc1+tK2hEVCUcE/WCPlt
	nLGPxpt3PPR/FuvrG8BEDvDnA/g1Ix/61r73wyKHM2G5rzgxeDNyl0PGltUQ8DqebhXTxrSXj2v
	1lluaIwrK1bgpsERYm/nlvIgn52drcRpwK/2eKROtRH6iHS6a9DLyi6UD4QIGU7H1NknXLxKD7L
	73pL8+SQHU8fl9nc3PedKWP/LfNgGUOvgXkk9Mc4YA5jaIOC5W4/sPdcIUniM5eOhKfleWfUjjG
	EAzHUpOXoJZhwYq9NHYZr3s1pN02a
X-Received: by 2002:a05:6a00:8895:20b0:8e0:75d3:12b5 with SMTP id d2e1a72fcca58-8f274c092ecmr33635490b3a.1.1798870374391;
        Fri, 01 Jan 2027 22:12:54 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:12:54 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 2/9] ubifs: don't un-map LEBs with nodes of the current log
Date: Sat,  2 Jan 2027 14:11:57 +0800
Message-ID: <20270102061205.4041-3-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_221255_529988_56600227 
X-CRM114-Status: GOOD (  21.30  )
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

Every commit which does not finish makes the log one LEB longer. If it
fills all its LEBs this way, the next mount calls
ubifs_consolidate_log(). It copies the log to fewer LEBs, and un-maps
the ones behind the new log head.

But these LEBs still have nodes of the current log. After a power cut
they may be back, because UBI erases them in the background. Usually
this does no harm, the replay finds the same references twice. But the
next thing which this mount writes to the log is a commit start node, to
the first one of these LEBs. If the power is cut during this write, the
LEB is corrupted. ubifs_recover_log_leb() accepts this only at the end
of the log, but now the LEB behind it has nodes of the current log. So
the mount fails, and so does every later one:

  UBIFS error (ubi0:0 pid 1): ubifs_recover_log_leb: unrecoverable log corruption in LEB 5

With a log of three LEBs this takes three power cuts in a row: two in a
commit, and one in this write.

Atomically replace these LEBs with padding. UBI erases the old PEB only
when the padding is on the flash. So the old nodes can't come back, and
the log ends at the new head.

Start with the last one of these LEBs. Then a power cut in the middle of
this only leaves a longer log. The other way around it leaves a gap in
the log: the replay stops there, and does not see the nodes behind it,
nor their sequence numbers. So the next commit start node may get a
smaller number, and then these old nodes look like the next part of the
new log.

This costs one page write for each of these LEBs, and only in a mount
after commits which did not finish.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/log.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/fs/ubifs/log.c b/fs/ubifs/log.c
index c6edcbf35e..0215392b9c 100644
--- a/fs/ubifs/log.c
+++ b/fs/ubifs/log.c
@@ -702,20 +702,27 @@ int ubifs_consolidate_log(struct ubifs_info *c)
 			goto out_free;
 		offs = ALIGN(offs, c->min_io_size);
 	}
-	destroy_done_tree(&done_tree);
-	vfree(buf);
 	if (write_lnum == c->lhead_lnum) {
 		ubifs_err(c, "log is too full");
-		return -EINVAL;
+		err = -EINVAL;
+		goto out_free;
 	}
-	/* Unmap remaining LEBs */
-	lnum = write_lnum;
+	/*
+	 * The remaining LEBs still have nodes of this log. Atomically replace
+	 * them with padding, so that the log ends at the new head. To un-map
+	 * them is not enough: after an unclean reboot they may be back. Start
+	 * with the last one, so that the log never has a gap.
+	 */
+	ubifs_pad(c, buf, c->min_io_size);
+	lnum = c->lhead_lnum;
 	do {
-		lnum = ubifs_next_log_lnum(c, lnum);
-		err = ubifs_leb_unmap(c, lnum);
+		err = ubifs_leb_change(c, lnum, buf, c->min_io_size);
 		if (err)
-			return err;
-	} while (lnum != c->lhead_lnum);
+			goto out_free;
+		lnum = lnum == UBIFS_LOG_LNUM ? c->log_last : lnum - 1;
+	} while (lnum != write_lnum);
+	destroy_done_tree(&done_tree);
+	vfree(buf);
 	c->lhead_lnum = write_lnum;
 	c->lhead_offs = offs;
 	dbg_rcvry("new log head at %d:%d", c->lhead_lnum, c->lhead_offs);
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
