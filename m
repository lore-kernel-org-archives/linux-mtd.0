Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B8A606A325
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 11:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aD1oqG/6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuVrXzwI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HVwpo5XjAmboZmsYG+t4lVZgI35hh2O27bUnNqeCjkI=; b=aD1oqG/6uSyojO1glshEqgm+4j
	wPYjcbzL8UsDEL4wLzDtLCAfqbJPnAuhLEFzgWlwOa/G2YSHx9C1vCPuB7hZTzvIspmpqeSXymOlE
	Jxz+xBBKWHZQzj4XQJsVoFu/SDim2kTRFXYGOmDh9V1sh7ayeQBWms7bmOHbv6hAOgsbkpEHBY4Jn
	nQNdOsJhCTj3OizmD9KWnGwjKmnqjIRy52lsillMDLlg8+rziD1KuP2iBRnc/0qw/fYOesoBfWb4g
	ZJgUSRKXdAA5HZWsuiRB2sMH/L8N+4vSsGWqdGDUwNAfG/AtRk7VksdKdEL8jVZUn2EDCzmunDDsb
	6LyAyuwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz7U-00000000bVq-0OnH;
	Fri, 11 Dec 2026 11:49:00 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz7Q-00000000bUz-1Z1x
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 11:48:57 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-49412eb1474so433099f8f.3
        for <linux-mtd@lists.infradead.org>; Fri, 11 Dec 2026 03:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989734; x=1797594534; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=arWsuOROKbX7m8rXUofw2bVqmOivYDvj2+lsBPeD7oo=;
        b=LuVrXzwIi9TzyKeIPBzQV+qRyzy23neGcBipeWax2fpgRi4q+RcLN82JIbIEuPmkvF
         xmVkuOXGPMUYYmxjsrOCbe1RL3KSFeNu5S+60akeYbUdqOFN5zP+J3B1SBcJc5Mnc/Xu
         1is1BQMV14lYTHapFmvE1/f0B79vKNAkzA37r7xPonyFt4isqVtqvAmJuRecZzCL2IbH
         WJIX+GEU7dpnhLvuthvz6yap4YLui4AeCXZLSR2AbI7tOi+Ne42QmSfpm7L/ozW3VrFr
         iMgZNfK+iepPlxgGFAWkzKpafr1BVpHS5j2dXWVLBGjLe3XM0zczS+uG+C8DQc/65QZY
         ETwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989734; x=1797594534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=arWsuOROKbX7m8rXUofw2bVqmOivYDvj2+lsBPeD7oo=;
        b=kEHp5wskaOyN9SYY0EIKBOAaM55lpFIptNzADe5nrHoOn+HPzrqT3L8sGaB0CNOrCB
         RryIMQeib71ctJZKeZ6/Jj0MwNj2GJdoHA1bVzwVd7uIDH0kUn+hh4PiFoDHtCE4Qrao
         li3IOljsVqk4tIIA7HgHq/0TpuWfO9FASpBElg3LVlPHUZab4UAL9C9DOKe8JtsJXMJM
         e/iHcUfWJ8HwZJyiarQP/dJG8UwY8ZKMO45q9HYR4qQno6lFLpmpxQZhPxlfVcbq1ZA6
         gvhPYCPuUpFygtg/BisD1MpjzFBJDrWfZBwK33AHuDXNAWVdkI9DTtaYoy6OJTi1hj5Y
         S4Tw==
X-Gm-Message-State: AB4q+uGi4kDdV6Rfscn55odgXx+pIYeM8Dm6mSui2R5WJXxejj6u7tlD
	WFxcdHv89QRAVVMLBPjdS6Di8azQkZ3whSb7k7PM879xCHh3Bz6E+E8z
X-Gm-Gg: AZFdTZcgfIPzB8wKdpSWFUVad9yz8NJbOyvZBQQHeypAOt2GmTZnDjlyzRSs/SutyCW
	TUumxJUyQ6WeKAC6aty6KMEE6An1SDH90/zNVL9IQPoiJJ72d/mH1jQ5924MWKbQ1hmyLg0815B
	UXFJCYMG7iqcd6FhzGT4vBjVBxvaz61DiH9u0LAHG2YUXjlqS8NUVb2XYyMDR8Zo4iuOYX7uKyd
	eknEF7dtBa6LD++pnaWMGg4NCRaXADli56iuyGawVlZlFniO7tOtNQO86F5VgrYrMnsBzl4CHxm
	bLEM3fiogwN/mqI1yeNqampqwN90aSxmQfC5gDjzLTmkGPTn0a65yt4WzAQVtUOiIyBXvcSMa6Q
	spcxPdQuWVMJNtdRBhN8HXy/IIRzo5tTVQCF4emPeUlYvYihBRHm5ruifqwJdVnww2s6dqVQDKC
	pAmISHPuETQHQfZt/IWxA/v7+EebFywH+FAXYb9gmMwQv8xBwHbrg4C15ZFPVT2hyO4aUz0tGGs
	9f1gQ5y55Dkb4nXxKYohgasJFvYRZJ+YiQE4FuLr8CPQJrvEKLor0qWQvwJVZZHbMvoP5eo96or
	N6gTXxnwuzVPYQaqYL7fBZ0UYAdKk1EpEMFG186l2QLNx6SeQZ9Mpw==
X-Received: by 2002:a05:6000:420c:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4e33ea6c37dmr3556337f8f.27.1796989734199;
        Fri, 11 Dec 2026 03:48:54 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm4809992f8f.2.2026.12.11.03.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:48:53 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] jffs2: reschedule between the data CRC checks of an inode
Date: Fri, 11 Dec 2026 11:48:52 +0000
Message-ID: <20261211114852.3803169-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034856_447613_304272BE 
X-CRM114-Status: GOOD (  11.84  )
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

The first read of an inode checks the data CRC of each of its unchecked
nodes, all in one call. On an Octeon board with an 8-bit NOR, a
46.6 MB file takes 13.8 s of kernel time there. Without kernel
preemption, nothing else ran on that CPU in the meantime: an RT
watchdog thread missed its deadline and the board rebooted. With
this, the lookup takes as long, but the watchdog, the per-CPU
workqueue and the other tasks of that CPU keep running.

The data checks used to run in a loop of jffs2_do_read_inode_internal()
that called cond_resched() per node; commit df8e96f39103 moved them into
jffs2_build_inode_fragtree() without it. jffs2_get_inode_nodes() still
reschedules per node while it reads the headers. Reschedule before each
data check again.

Fixes: df8e96f39103 ("[JFFS2] Improve read_inode memory usage, v2.")
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: Fixes tag; the message names the commit that dropped the per-node
    cond_resched() (sashiko). Sent on its own: it does not depend on
    "jffs2: check the data CRC of a node in RAM, not through point()",
    the former 1/2.
v1: https://lore.kernel.org/all/20261118214045.107562-2-orgads@gmail.com/

 fs/jffs2/readinode.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9d..724b3a585 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -39,6 +39,13 @@ static int check_node_data(struct jffs2_sb_info *c, struct jffs2_tmp_dnode_info
 
 	BUG_ON(tn->csize == 0);
 
+	/*
+	 * A large inode has thousands of data nodes to check on its first
+	 * read, and a slow flash takes seconds over them; give the CPU
+	 * away between nodes.
+	 */
+	cond_resched();
+
 	/* Calculate how many bytes were already checked */
 	ofs = ref_offset(ref) + sizeof(struct jffs2_raw_inode);
 	len = tn->csize;
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
