Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4AA606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 06:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x9PmdymQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NJxSbOsS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pGa7RqjCRTmLuCRG5ZFde5FLKKDtY7WuRi7+OWpj/Dg=; b=x9PmdymQU2ytgCecVmyywjnbwQ
	NYJPgpVNohBq27PhXMagf9O51+OJPCNyVVMdtvPa6PEJttj24C9jes5YAzy7zi44K8bXu5w7REhvW
	JcvE9fdOw4s0kBrjWVNWl35bjL158zEgI60JzDF6a6Tr96hJ8ONY9m2BjqjC/NIC0J4IuNupHzgRX
	pUu2FLeIUF8VbQBFAxdWVWRri8xwrkNqsY+wE9LJy6OSinIXsVwJlo/nf20IL2EjyzLrl6azNOOpN
	AayQp+WCQ9pPxDd/YJaNnRbym/F5CiHtOpuwihEOYLVsbFUSq/Ym0LZDjA4Hxkg9SaneMJ/zcdWck
	IAr1LeMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa67U-00000003LG0-1Lum;
	Sun, 06 Dec 2026 06:53:12 +0000
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa67Q-00000003LFh-0r9f
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 06:53:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796539983; bh=CbUEZIx9IoxO4N/Awtj1cBOdrqSMijbPZY4fFYJX4SE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NJxSbOsSVzpNfWJq4hw/KzQ6CQwCE8wwJwnrLVz/eDvIV2b3r5kEic6vvuL1kxrt2
	 ftP94DJ1T5OjI0ninx1d8xmq4A54d9rJ4r3o6dk5L7tRL6WP7wdkVqtt/FVKsQFv88
	 aNWKHWNSfyPqV3V/GsehYiYZ7x24QAGSSYHTT/08=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id D418B229; Sun, 06 Dec 2026 14:53:01 +0800
X-QQ-mid: xmsmtpt1796539981tu4ksy2w8
Message-ID: <tencent_505EDC72B1A6893A7718E917160F79C8A607@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+FxH1lFEKw2lmBdH60K997acNYo7ofllwx9nGa0XzWBljAD3dy8
	 qiFEn4CsJEqqxtGLC9jgPA9AlPV1xZZbCLCV+IErLhWGjD0k87lXTeJayj1G+P5WnDpwAGc4QS1N
	 u7OJ+Hz7ch3tTXHeVInQ2zqcDcztFk2EXgrXEi2HHfV4wh826sNuF3DR8EOn8xRjDyjV08534iBt
	 aUfswj9vC5m3phJA80gQmu68gkGLkkl+pJ3bRKBPuv8dPBW8Jj99RSfeCRpgYoWNLFA16vszDB5l
	 ymP6dtr8rTX0iigh7AGj4n3IPSbQL5ZS/2wU1DqZ3C7MlMSvHFQUlvcsgMUjbnAi8YrnOwvVCe2E
	 KJFZ5RzQ2RziJIdyno9JgFH+PR6iJJ+5oRIgFJUToUd4gprNG2MtXItlhPdYfPlX5j78vJeftaiY
	 Vw9odelGjl2KRXfI+B8nszMu7DeKxJ1/gLsofP0mwcquPzJUO3vHr21gMzvU2rXN/U1tE/kTVjJu
	 Ht4OP8Xe145PaDdxszu6NM5qGVzRVYuR65aUWNCfuv2O/tCLz6RWQg1iZpffJNpUH06CRY8aMG3j
	 wPah4aVHB4X+1Lw2vsq4f6Ytv5c80L2WX3sMaaIrs7TJGVVnr/tFD7fDXL/CJKHY2FBFY6SonFXS
	 SEJ/YYxKqK26g8E529nar3GPFTRkc92B8CMKCA3BMdKYRpSZ033hlQ1T5jEypLnMHGNoTooFaK0s
	 xP2kamGyCVarVUt07hHP2mIH8pWKQn6ou7lz9oITxXG8Ip5MM4YL0KhIU9matzImzipmyjPfmOos
	 rpF5ZIEDbnFCX6fyBAOLmDXGffj4ZBohHSn2EOpDia+eH20uIpAsoY+EvqnTzSXvVfLsN4bE4sLN
	 7N/uZHN30KcimUNkEgxrI7f6uqVX9J2S57WspYQ+qYRf0v9fL6cRS6SUgJt72ZzF042q5XwKat+g
	 PB0eWzzMWGI6AI9RbfuhpOJ7PDQ76Qf62TlgfFp2TQC2H9en8SiQeb21U9rpby9HkJGPBzvFoXns
	 se/9aTNS1VUwXix3H6pQnQwMfLHP/6Alf11Jynvw==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Shuai Liu <847807867@qq.com>
To: sashiko-bot@kernel.org
Cc: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com,
	dwmw2@infradead.org
Subject: Re: [PATCH] jffs2: wait for INO_STATE_CLEARING in jffs2_do_read_inode()
Date: Sun,  6 Dec 2026 14:53:01 +0800
X-OQ-MSGID: <20261206-jffs2-clearing-sashiko-reply@847807867.qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-249154@kernel.org>
References: <tencent_874E70B9634A17B0E8C86B351DE39288450A@qq.com> <sashiko-outbox-249154@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_225308_774784_249F1B45 
X-CRM114-Status: UNSURE (   9.04  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replying to the two findings.

[High] "UAF and double-free of inocache on wakeup from INO_STATE_CLEARING"

I traced this carefully. The wait itself cannot produce a
use-after-free: sleep_on_spinunlock() (fs/jffs2/os-linux.h:41) only adds
`current` to the superblock-global c->inocache_wq and schedules -- the
waiter holds no inocache pointer across the sleep. On wakeup it re-takes
c->inocache_lock and re-looks-up the hash at retry_inocache, so a freed
inocache is simply missed and the read fails with -ENOENT.

The interleaving your trace needs is different: the reader must acquire
the inocache inside the window in jffs2_do_clear_inode() between
jffs2_set_inocache_state(INO_STATE_CHECKEDABSENT) (which drops the lock)
and jffs2_del_ino_cache() (which re-takes it), then fail the read with
-EIO (readinode.c:1199-1207, node-less inode with no dirents leaves
f->inocache set) and drive the second jffs2_do_clear_inode() via
iget_failed().

That window predates this patch and is reachable without any
INO_STATE_CLEARING waiter: a fresh jffs2_iget() arriving in the window
finds the inocache INO_STATE_CHECKEDABSENT at the switch, switches it to
INO_STATE_READING and walks the identical trace on its own. The VFS
inode was already unhashed by iget_failed() -> make_bad_inode() on the
creation-failure path, so VFS-level serialization does not prevent this
second iget. Before this patch, an INO_STATE_CLEARING waiter hit BUG()
there -- the bug under fix -- while the fresh-reader window race already
existed; CHECKING/GC waiters wake on the same global waitqueue and retry
into the same window as well.

That said, two concessions. First, the patch does make woken waiters
retry immediately after the wake_up() that happens inside that window,
which raises the probability of hitting the pre-existing race. Second,
the `f->inocache->nodes == (void *)f->inocache` dereference in
jffs2_do_clear_inode() runs without c->inocache_lock and is racy on its
own. So I agree with the direction of the suggested hardening: perform
the state change, the empty-inocache removal and the wake-up under one
c->inocache_lock section in jffs2_do_clear_inode(), which closes the
window for every entrant, waiter or fresh reader. I will post v2 with
that change.

[Low] "commit message misattributes race to normal final iput() eviction"

Agreed. Normal eviction is serialized by the VFS via I_FREEING and
__wait_on_freeing_inode(), as the review says. The reachable entry is an
inode unhashed before eviction, via iget_failed() ->
make_bad_inode() -> remove_inode_hash() -- consistent with the syzbot
crash stack going through exportfs fh_to_dentry. I will reword the
commit message in v2.

Thanks for the review.

Shuai


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
