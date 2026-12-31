Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B52606A31F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 20:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFTSX4uc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S//8rLyc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TvmXp4Say0AZyjI/uu50c4SMyrL1lkJzRZbHHNEKm6c=; b=sFTSX4ucOPyg1FKHE+4rCs+Z0D
	XqrjnvV3Vw+WYgSG19wclIwurb6EEgiBXoN8pCDxxX78KECw6v9+7kKsxDn+A9lrBh4afJuHVtL5u
	nCcG03db6S5jpD2Otoe2JSeExsuNw0gogCq9R2MMS6iOH+Dsaz5oEyO1f5sw9I2oKeDjCVElVZR9u
	2ZkV75X21MdsFdrR4h/7+pilZKXKlnm1baeYhUZ8HTrwIFYWpsj5cQZBQuuS3UwIux+hXqZ2qCBC5
	uQsfbrGQyHQQZlESRlNRlood6FA3gcnlfOqHuFDluPdR66wnpRN2KDWCorK9uYqtE9I0BRz4BZAfd
	uVE7WhPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMmt-00000000VVa-3QKE;
	Thu, 31 Dec 2026 20:30:15 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMmr-00000000VUw-2udX
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 20:30:14 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a2a394335so11130539eec.1
        for <linux-mtd@lists.infradead.org>; Thu, 31 Dec 2026 12:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749013; x=1799353813; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mMH9DkcrCItBX+a9AupW6kWgXvSOmAPYyf7KGmYOfUw=;
        b=S//8rLycv7yNWrMVcjXnON1zwngkklwdGolkARN9TQ+tdpwdRRDtfPfLNtPjiY5bAi
         VgvMZXWFv8ew5EyknlQws1HVdX0EZsl21irpOB8HMINIYAoq9ykoFz03bPqaVEMVIUdK
         Z93h8hBPIC/GBkh7NARotPcfZcApDsAwCnUYQMxqDDOAepQ4c3Je8mxAb/DG8yVxOhTq
         AjD8I3XQ3I9uNQDqS7lwMz7iwXUEBH+ajYaVJVM2Csx36pxb7WDX8svpudon4fnq6MmO
         M2AoW16PGRLxtaeU+gkjXrQK6eRH4evyOf9g19aFibYOe5x8GeMOhNUZLGUlxjSzeXwN
         t5cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749013; x=1799353813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMH9DkcrCItBX+a9AupW6kWgXvSOmAPYyf7KGmYOfUw=;
        b=GN6ftTLny3N1kYUu/pB59kvJXUEOgmrKc57Vr0H3ZhmxAthfKhVjoowGfNM3tlTR1u
         uFGMALjWqMRcVKxQd9JjhAi9il1epdu0kbfyl4Y/pZjIKhx8I4eZLL7njlNN/G+3+CQs
         re/YrqcHgPhb8TAa6RgEAJe+SdadtHHt2Rb8A5wx2KfafDH2IRA1RXTlchI7TDZRGXll
         F/RzhwQxgafdB7RCASbKMh4Uf8rFjyINWf+SHUZN2XWefvHwdFapx7mT3UXgYeb0aYd3
         A2fKrEEa4tBEikWEtPX6pBBJgrySNTrab3aBfM4vW5Lp8dZzYZCseH3Q2i2kMfbMrhw7
         TVug==
X-Gm-Message-State: AB4q+uFLGcTVetuFy6x9MCdoHW7BcM5xCwIPBWu6Ftdd7llizCxMeNqL
	waMC1i0fBqB5kEcf4s9t1fR5ggwLB7x5F8psbVgexUHT24MkZbDMTbvg
X-Gm-Gg: AZFdTZcqUdjOGVwb0v0CNvRPiFGtO1efB7BJntatTJMWeooZUCTlqm872Zr8nEZMyHL
	Mi/jq3ZTXc50KytiMgXH9+TU6jlGAm9cvCseL7XT5m7De9EsXbu/nip2wRGQZ9PqXCRa5CLfTX1
	g0JclsHCG971Fp2LRTmuW9RGVPJOxI1DQ6QJ3gABIMtMS0MT/eGZ3v/iiPjgXXVaKTlluAUqype
	/8ghti9csp4u0ZGnyZMQrUNMPOU4yXbRXmF6hHKX74UwnAr0spc4ja9hpFLENHnhO65QQwaIRv4
	860iyz8WNFebvVrnH0CBUppLlE9dAo2oIPLEEDyG/99EeW/2lKDTaaSqdzqVvQvCCBG5sMRNfB3
	G/srJ0sEeQcAOnREgf2AnnGG8WHu2myzak24Ui56Dr0dbpitLXSvO80T4ylSqD6DH4LS3ksbh3z
	fu95gxASketkjm1lpjKYYxCOYwvio3s61V6duQfswmLQo09yaWpXLuaZ/bM6JNZHaYacR7QuzqX
	I+uP1ZcCiwOiQm9rTVj78/1iJYQOnnWkRIKNX+KFT4oklY/cZGoEdWKPiq33ta9fcOWFFCDyI5O
	Opb8xrWCtmFof5TDwSm3LQQyIlsAiHRA80c=
X-Received: by 2002:a05:693c:2d82:b0:38d:5ce7:e0a1 with SMTP id 5a478bee46e88-38d5ce804cemr18332300eec.1.1798749012591;
        Thu, 31 Dec 2026 12:30:12 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm95710174eec.0.2026.12.31.12.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:12 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] jffs2: cancel wbuf delayed work on unmount
Date: Fri,  1 Jan 2027 04:30:08 +0800
Message-ID: <20261231203008.3227053-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_123013_733984_400E678A 
X-CRM114-Status: UNSURE (   9.63  )
X-CRM114-Notice: Please train this message.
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

jffs2_kill_sb() frees the jffs2_sb_info after put_super(), but a queued
wbuf_dwork is only cancelled by jffs2_sync_fs().  A read-only unmount
does not call sync_fs, so a write-buffer delayed work queued just before
the filesystem became read-only remains armed after the superblock
information is freed.  It later runs delayed_wbuf_sync() on freed
memory.

Cancel wbuf_dwork in jffs2_kill_sb() before freeing c, after stopping
the GC thread.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 fs/jffs2/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/super.c b/fs/jffs2/super.c
index 81396a0..63a01a1 100644
--- a/fs/jffs2/super.c
+++ b/fs/jffs2/super.c
@@ -347,6 +347,8 @@ static void jffs2_kill_sb(struct super_block *sb)
 	struct jffs2_sb_info *c = JFFS2_SB_INFO(sb);
 	if (c && !sb_rdonly(sb))
 		jffs2_stop_garbage_collect_thread(c);
+	if (c && jffs2_is_writebuffered(c))
+		cancel_delayed_work_sync(&c->wbuf_dwork);
 	kill_mtd_super(sb);
 	kfree(c);
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
