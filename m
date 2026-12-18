Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBB7606A332
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 12:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yvsThP82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:From:Subject:Message-ID:Date:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=zvUNpqJxj7Cr9K8byyawQ24gZQtly0qZc3nrneuvyPU=; b=yvsThP82rpVciIWZ6/hmjBGyg1
	7UPuvW3Nw60ftOjpu/Cly5IpmKnyCZEEZG8XzKPVC+EqI0m3Np5bM6fXp/biZc+vAyq1NExy2nAoa
	ahbSH+MqqTkqDUilhi424D7sclZrxZjB8yQ9+XgrI7Tp7z2JVrN1Wxv9w6X4zPxjvNUT43+wyAWXf
	PVj5JDcevThk+pPwuHr470t3HMTFFt4VwvYuba63KElD0BE9WcBYN9Tb1Jo34zYZPDSIn3nfcMcil
	nq+Ha/sUt0aPxUthY6G6AdNZHkryabDNt2fLNmzqdmcnLl0ir5SlTVgQ7zxxr4Dp4yfnfzAHE6DI8
	qXRZ/luw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX9X-00000002QEN-1XK7;
	Fri, 18 Dec 2026 12:33:39 +0000
Received: from mail-oi1-f199.google.com ([209.85.167.199])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeX9S-00000002QCe-28NA
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 12:33:37 +0000
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57fbeb95fe9so2526285b6e.3
        for <linux-mtd@lists.infradead.org>; Fri, 18 Dec 2026 04:33:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597212; x=1798202012;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sn1j35Yl9ypmjAcEpuA6HJlxcRzjMega0q2DD0tMTnw=;
        b=S/6sxtUFRHI4gLgvdEGMPjZZjJOM1m4Dzgm/bYbr5WOenXc24LCN/t6c1ssXblo0qI
         Kp1ljZzbeFvDyArtsDYiz5FeovZnPLwf/o5ql7auh/XhHevogkrmNF1PffhPQ3YSa4lw
         n2mVpGA7XcF49PNnWA+44zWULzgwk93HHkF1gthRe3J1ZEDmw0E4xrkHAxQ/Q5ePUz3Y
         7lvzE3fA1QjytuNFCTsQDOGxZ5p9YHogM6utepu7sKTdadpf4S4758P/w1yJ9NnNnGTa
         KGopQk5voKzHM8VibBgwGyLwb8haGVwDv7cc17ZJZ9RskN+hqRcspK0B3fZ0lZWfPAP1
         5lhQ==
X-Forwarded-Encrypted: i=1; AL+hErHIVZ4p7vxMbhhymGMXBPmftQ4yineBjyMQvo5gmVz2PX4yp00NIxfki8q0DdrNrb2BBnwWrlSyaTI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEX7dNwWhzWS6TlKbw8mvRpjobBw+h8AYmwX+T0ZLflFkmoE1z3
	DWkqLYQer3WuUNTJ/T2OlRqk1L3lmhs2n3xhFmWCvRq2Txnrr+lJsPBrZV/m749H7qbcgKZLy92
	W2tjCgku7CNS3+MKh3E14YYQ706WAnPgV1l3vVqE+NhaXr3dJUY/z/PmpMcU=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:319a:b0:55c:844:98ff with SMTP id
 5614622812f47-582716ce735mr3883901b6e.34.1797597212765; Fri, 18 Dec 2026
 04:33:32 -0800 (PST)
Date: Fri, 18 Dec 2026 04:33:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b25281c.aecb4db3.1d7cd8.0001.GAE@google.com>
Subject: [syzbot] Monthly jffs2 report (Dec 2026)
From: syzbot <syzbot+list36de621cdfd297d4c229@syzkaller.appspotmail.com>
To: dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, richard@nod.at, 
	syzkaller-bugs@googlegroups.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043336_192741_5E885A5F 
X-CRM114-Status: UNSURE (   4.38  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello jffs2 maintainers/developers,

This is a 31-day syzbot report for the jffs2 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/jffs2

During the period, 3 new issues were detected and 0 were fixed.
In total, 13 issues are still open and 1 has already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 59      Yes   KASAN: slab-use-after-free Read in jffs2_xattr_delete_inode
                  https://syzkaller.appspot.com/bug?extid=3a8099322b09d8d073d1
<2> 12      Yes   kernel BUG in jffs2_sum_write_sumnode (2)
                  https://syzkaller.appspot.com/bug?extid=0727f46a0571de01bf93
<3> 10      Yes   KASAN: invalid-free in jffs2_free_inode
                  https://syzkaller.appspot.com/bug?extid=675e84fdf3dde67b4946
<4> 4       Yes   WARNING: bad unlock balance in jffs2_do_create
                  https://syzkaller.appspot.com/bug?extid=250fde257a3eebba4426
<5> 19156   Yes   kernel BUG in jffs2_del_ino_cache
                  https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
<6> 32      Yes   KASAN: slab-use-after-free Read in jffs2_garbage_collect_pass
                  https://syzkaller.appspot.com/bug?extid=e84662c5f30b8c401437
<7> 12      Yes   kernel BUG in jffs2_start_garbage_collect_thread
                  https://syzkaller.appspot.com/bug?extid=61a9d95630970eece39d

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
