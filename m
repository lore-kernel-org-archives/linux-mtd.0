Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE44606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 01:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+mDjvVJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:From:Subject:Message-ID:Date:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=UGMG6NWXY77ube2uizNDa2UqqQQuXIoBbmG2bDmccb4=; b=o+mDjvVJ5ZWKpoiTJTcWpM01wL
	1ZlB0r2twPTxBHG9N1ngHuqq0hytQdmhxLqJ0l7NLdzMHuTNFFhgnI5VGGJcdAhjwdB/b2t4SL/6n
	/A4rxoWnLxnNJyRYYXAHJUZzNYl06p8kBq4RBZcP6rJe3vNi4wGKlwHE2YXBy36NknuTd+qdu7Xfw
	bwHoIIjQyBqf5B2yPaMC52oNBSUwZea/PF07K3YAvAc0GdEfcg8MyaXEJ56MBlYg5eigD8yF48aJP
	iLhaxbipiDGE5tsDCdoiXSZH4yLgHU1QNUF5aDnLOCT+4+y+vaWgmt3nOLR7labVJfL6hfMTQhBZu
	OFCwR0LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoSg-00000009Q1d-1Y6Q;
	Tue, 22 Dec 2026 01:14:42 +0000
Received: from mail-oi2-f7.google.com ([74.125.231.199])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoSd-00000009Q1B-2W9U
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 01:14:41 +0000
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so99760b6e.1
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 17:14:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902078; x=1798506878;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBKKt5221H7A8aATlBNmu+Jxfz+yRrpYfT7k47mnZY0=;
        b=htLlUAhN7DJyYipvv01yKMYw6GLbKK8C43aa5BWEKi1M41vvoxhsIdVvZtDf6unxkF
         UA36Zm6/CUJmxdvzFqk7sZdjLgW8eokkUJMLDGYqBJzfhyrXI0ZruFtg+FQgLjuuHcPP
         HBH9464S9w4AX/g9pWqs3bhdAsvA4uHi+JLbnHukt+4kk55ryjFyjqAGTXNLk5X4ORFG
         0u0sd/CcMj0BnBznAjgxkudKzEyk2IsCkCLzaETfVKMnUaVVlZ2dYwH1TTXb2l/BXEEB
         NbhxgkD8jtLtrti6VMLDRZMSvsnny114uPAhMt6lf+lI3/hDLQ9DUrLgTt49D2hvpxwS
         fbBg==
X-Forwarded-Encrypted: i=1; AL+hErG5ts6/IhITtCGomWvWfLtV1EB7w+PFVXVwOnUMyM/VjTo1s6MdVDr6O0+MCyxWNPg5+woU8HgIGIY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGxk8QZ/XkwzT8GuMKyOoVTlJmMULVJh0a7onjGEoAeimqJuUvP
	6fNF6JeRSddjOqNJDVTF0YDIh1Q0Ka4HB5nc+qD1r/m22DCJiU+EK0aopUVa4NaKWKVOTEItjT7
	09WVuiASrotBjQE/btts77/fdGfQPZtKKV6cBG1HcgRaggyS58j4xODYbD/Q=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2cc:b0:588:de96:3b6b with SMTP id
 5614622812f47-589a4f9eb34mr451378b6e.61.1797902078158; Mon, 21 Dec 2026
 17:14:38 -0800 (PST)
Date: Mon, 21 Dec 2026 17:14:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b29cefe.649a30c8.2d8e6e.02d4.GAE@google.com>
Subject: [syzbot] [jffs2?] kernel BUG in jffs2_garbage_collect_pass (2)
From: syzbot <syzbot+064495543f10f50179e6@syzkaller.appspotmail.com>
To: dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, richard@nod.at, 
	syzkaller-bugs@googlegroups.com, tglx@linutronix.de
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_171439_673665_4C60C1EA 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    14f0bcf3021b Merge tag 'hardening-v7.4-rc8' of git://git.k..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12033323580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
dashboard link: https://syzkaller.appspot.com/bug?extid=064495543f10f50179e6
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16e0576d580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-14f0bcf3.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/c0c511bea9b7/vmlinux-14f0bcf3.xz
kernel image: https://storage.googleapis.com/syzbot-assets/0595767e9b54/bzImage-14f0bcf3.xz

The issue was bisected by AI to:

commit 67e345d17ff8c2085a54c293001ae548f7be7b21
Author: David Woodhouse <dwmw2@infradead.org>
Date:   Sun Feb 27 23:01:36 2005 +0000

    [JFFS2] Prevent ino cache removal for inodes in use

reasoning:      https://syzkaller.appspot.com/ai_job?id=9aa4fe4e-7036-4ca2-95b8-efbc21578388

AI-generated root cause summary:
During JFFS2's initial CRC-checking phase (`c->unchecked_size != 0`),
`jffs2_garbage_collect_pass()` walks `c->inocache_list` and switches on
`ic->state` (`fs/jffs2/gc.c:198-230`). Concurrently, VFS inode eviction
(`jffs2_evict_inode()` -> `jffs2_do_clear_inode()`) can transition an inode
cache entry's state to `INO_STATE_CLEARING` (6) without holding `c->alloc_sem`
or `c->inocache_lock` while freeing its fragtree/metadata/dirents. Because
`INO_STATE_CLEARING` is not handled in the `switch (ic->state)` statement in
`jffs2_garbage_collect_pass()` (unlike `INO_STATE_READING`, which sleeps on
`c->inocache_wq`), encountering an inode in `INO_STATE_CLEARING` with non-zero
`pino_nlink` hits `default: BUG()` at `fs/jffs2/gc.c:226`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=064495543f10f50179e6

AI patch candidate, your feedback is welcome:
jffs2: handle INO_STATE_CLEARING in GC and inode reading
https://lore.kernel.org/all/3e093b09-af19-465e-b517-1a459f09e30d@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+064495543f10f50179e6@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 67e345d17ff8 ("[JFFS2] Prevent ino cache removal for inodes in use")

------------[ cut here ]------------
kernel BUG at fs/jffs2/gc.c:226!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 1 UID: 0 PID: 13875 Comm: jffs2_gcd_mtd0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:jffs2_garbage_collect_pass+0x18a0/0x1b40 fs/jffs2/gc.c:226
Code: 8b 73 14 0f b7 d5 48 c7 c7 40 28 54 8c e8 28 75 84 fd 48 8b 7c 24 28 e8 fe 04 5b 08 90 0f 0b e8 e6 ea 57 08 e8 11 c4 70 fe 90 <0f> 0b 48 8b 7c 24 58 e8 74 b6 eb fe e9 70 e8 ff ff e8 fa c3 70 fe
RSP: 0018:ffffc900250e7c08 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff888052045580 RCX: 0000000000000001
RDX: ffff88805b10cb00 RSI: ffffffff839dffaf RDI: 0000000000000003
RBP: 0000000000000006 R08: 0000000000000005 R09: 0000000000000006
R10: 0000000000000003 R11: 0000000000000000 R12: ffff888052045594
R13: 0000000000000000 R14: 0000000000000004 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff8880d454e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fffa7ad3028 CR3: 000000003041c000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 jffs2_garbage_collect_thread+0x28d/0x6f0 fs/jffs2/background.c:155
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:jffs2_garbage_collect_pass+0x18a0/0x1b40 fs/jffs2/gc.c:226
Code: 8b 73 14 0f b7 d5 48 c7 c7 40 28 54 8c e8 28 75 84 fd 48 8b 7c 24 28 e8 fe 04 5b 08 90 0f 0b e8 e6 ea 57 08 e8 11 c4 70 fe 90 <0f> 0b 48 8b 7c 24 58 e8 74 b6 eb fe e9 70 e8 ff ff e8 fa c3 70 fe
RSP: 0018:ffffc900250e7c08 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff888052045580 RCX: 0000000000000001
RDX: ffff88805b10cb00 RSI: ffffffff839dffaf RDI: 0000000000000003
RBP: 0000000000000006 R08: 0000000000000005 R09: 0000000000000006
R10: 0000000000000003 R11: 0000000000000000 R12: ffff888052045594
R13: 0000000000000000 R14: 0000000000000004 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff8880d454e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fffa7ad3028 CR3: 000000003041c000 CR4: 0000000000352ef0


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
