Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FD2606A32D
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 03:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uvqn1b2v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjX7EBye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xsxp7AWUPJbXFdLl8OIZ0/jLROjLcdp/JN8y7UOF21g=; b=Uvqn1b2vb9Jhqas++6I6hagEhN
	cKYZy0MCja5MkAsXoI2c1g55owVFpbPeyD6U3D7IrnWEKqacPdIR4FvUlA6iXXWIex8x3hN6jLytq
	RF4bRpvJCopCFEC2PkO8Feb/0FYUrGMDHQSL7XY5utM2JeodfP6H7xwLaurvrXO5vwuciKQx45zrH
	DfdfgPPlKKHe62DteD/Txx4V1yS2t7FrBAqd4zQ+XOWS3Zll+gjDZJ+MGbpKMvcyUdP9hUDGo9Fl8
	NOkYmwg6Zh+huUaO7skxHIpvpJtRbsBSUavEH2p+m2gqh29/IoqE+ErgVW4PPaKkpnQB9hHJGHnuQ
	c9wZzArQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx6X-0000000DIqs-2elR;
	Thu, 03 Dec 2026 03:03:29 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx6U-0000000DIq2-2Ybm
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 03:03:27 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38644aedba1so23290905eec.0
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 19:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267006; x=1796871806; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
        b=rjX7EByeLalCF1ioSBJDsSTu0HqBJePKxI0gEuoqZ9Rzcx1i4VYGUCEm6ErDM/wkmG
         msNgWlkW5NWo3qmCQw1yOnVS9MpysZGzZlk0LfX2j2wAoJQZU4U6ej1W83Ypqjbqj8z5
         0x1VYeYaBbaz88VuhwqsYzGHWGBHA5BDjlWLdv0whtkY5AAAdnd1JU3CciXVwIrWAY5E
         HgG1rX55zYbXYW2/E1TvrHQPKd1l7vVXqiJx397vbv0N3hNCEbbVkb2CdnHT87g3LoXm
         W1Pbsj0IcBjinanmFqjASRGXm2gSpeM3D6R9SJucVcUWj3hDG2H0X+r1QjVMXgLBJR2t
         irFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267006; x=1796871806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
        b=aw9VMoeeqNQ0IuEMJmg/tLg4sjpStlrfKhxjJjfKDlyWmgEnA6fEi0aoZ+BuzNBBbT
         2mkZ0UN2T4etV/4auQNeaFboxowHuM+u6nlGWx8gYjEFqFbOBcMXcm/AF/gAtwphPRRL
         ypj3V11+Bmr+3Uvnhn7M9yaeby6Dgr5/sn1pztf8hzKTGp5aw0uKuTyIUjVceO7jrSNY
         v848M+f9cMg3WqdJsaWaGfxTanjLdFuXbQN/wl+4JrmarcpJSpdmU9F63gpkL6x8vjJB
         9DkbUKWLjqjggE28i2d+hCItwoH8FiCy8AbU4w0glBdWaYouXDdxdtxA5jJs0u66H/93
         cgfg==
X-Gm-Message-State: APuU4Z+jwj5VoetF5Kk6tGnci9t6QPJ1UNU6ly+EP1a3ymoELXE+mLRE
	K54Vv9Extq72TZubqQMMRE2sNQvXpAHv77cQ73cG1qPdH/+ieBTAjRdD
X-Gm-Gg: AZFdTZfoHZjDcM3tr2UOVuA7+QUDes8Ib0yHYVnzM162UbHhFluX2AUaU/EiwfFsauS
	jBZRBhHA9h9SI4UOduyPqpeXGxFxqsjtxv9xcDwV3W5zLI75YJzs+wWfcWn3LJUhkYKuNFMwkR7
	5wenlTkiN/3kqHy4lBzWVQa1gSinZ4wyNi9aSm8IinSxFIFxfzjSc+skIT3Uo9oz0oDL47Cc/nr
	GXYwXZStjZbtxG5Up6eic/2SdSfuv9dAzW+MRXhRClI0UvlOFoKuQY1uVgv8KDtOU9sy/0A9URR
	ejnnDoTd8UGwLnv7gKV6PhBPuMegu6DqwCecHLY9dQhJaLBVRbrvqbZGLl6IQ5pW671zKh+eDJ/
	hRdSXPkx7upx26Ay7A1R/hEBtg0saip5jPXvZFJMvM1u2HbZr4Q213kAzAAk7GDZVqsR9Zg0XUK
	HlslGFjUh8MP5e/c5VA+3B60JICtg/vcqvAtvY13dnB9HMjVg18Pzt/vNoHxe1B9l4H+fC9/Qpd
	cD+I8CrpqyYcUCMXH73DoK2xLzv8dAzCvXWYlYN5ALEbojutVj6FLe3Kl84sbEpgqpyw3Ons+kp
	kBmmT+PY7BV78OpUueqi8QlyUeCNYWydOnDnxxPMF4C/GJ3nPSRuDoyf272wqeBWWvn7xmZQVdy
	CO36KdgXH8CRfYVoJYMmhcr9M1sUxNfApkn7ezwQkUP/dPbeDfrY9R5XeuhSqrknoUenEj4jz5z
	M=
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr29284027eec.5.1796267005361;
        Wed, 02 Dec 2026 19:03:25 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm46555084eec.12.2026.12.02.19.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:03:24 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haris Iqbal <haris.iqbal@linux.dev>,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] jffs2: return -EIO when a decompressor reports failure
Date: Thu,  3 Dec 2026 03:03:09 +0000
Message-ID: <20261203030310.261227-2-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203030310.261227-1-karthiproffesional@gmail.com>
References: <20261203030310.261227-1-karthiproffesional@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_190326_687593_50E05B98 
X-CRM114-Status: GOOD (  21.39  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

jffs2_decompress() passes the decompressor's return value straight up.
The rtime and zlib decompressors report failure by returning a positive
1, and lzo by returning -1, which userspace sees as EPERM. A positive
value breaks the kernel's error convention: a function that can fail
returns 0 or a negative errno, and generic code (the page cache, the
write path, IS_ERR()) relies on that, so a positive value is read as
success. JFFS2's own callers only check for non-zero, which hides the
violation: the value travels unchanged through jffs2_read_dnode(),
jffs2_read_inode_range() and jffs2_do_readpage_nolock() to that generic
code.

That causes a crash in read(), a BUG in jffs2_write_end() on a partial
write, a fault in garbage collection, or a read() that returns 1 on
every retry.

Return -EIO from the failure paths of the rtime, zlib and lzo
decompressors. jffs2_decompress() is their only caller.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: c799aca31bfe ("[JFFS2] Add LZO compression support.")
Fixes: fe051552f507 ("jffs2: Prevent rtime decompress memory corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---
Changes in v2:
- Return -EIO from the rtime, zlib and lzo decompressors instead of
  converting a positive value in jffs2_decompress(). The Sashiko review
  pointed out that lzo's -1 reaches userspace as EPERM and suggested
  converting every non-zero value in jffs2_decompress(); returning -EIO
  from the decompressors fixes that as well.
- Add a Fixes: tag for the lzo return value.
- Describe the read() that returns 1 forever.

v1: https://lore.kernel.org/20261025173152.147123-1-karthiproffesional@gmail.com
resend: https://lore.kernel.org/20261202142144.6358-1-karthiproffesional@gmail.com

Failures seen on qemu without this patch (crafted flash images):

On a read, filemap_get_pages() returns 1 without filling its folio
batch, filemap_read() carries on and dereferences the empty batch:

  jffs2: Decompressor "rtime" returned 1
  jffs2: Error: jffs2_decompress returned 1
  Unhandled fault: page domain fault (0x01b) at 0x00000000
  PC is at filemap_read+0x1d8/0x5b4
  Call trace:
   filemap_read from vfs_read+0x23c/0x318
   vfs_read from ksys_read+0x74/0xf0
   ksys_read from ret_fast_syscall+0x0/0x54
  Kernel panic - not syncing: Fatal exception

If the folio is already in the page cache but not uptodate, for example
after a failed mmap fault, the failed read goes through
filemap_update_page() instead. filemap_get_pages() then returns the 1 as
success, filemap_read() copies no data and returns 1, and read() returns
1 without an error. It returns 1 again on every retry, so a caller that
retries short reads never finishes.

On a partial write, jffs2_write_begin() has to read the old page in.
When that fails it returns 1, generic_perform_write() carries on, and
jffs2_write_end() is called for a folio that is not uptodate:

  jffs2: Error: jffs2_decompress returned 1
  kernel BUG at fs/jffs2/file.c:270!
  PC is at jffs2_write_end+0x50/0x3b4
  Call trace:
   jffs2_write_end from generic_perform_write+0x144/0x280
   generic_perform_write from generic_file_write_iter+0x64/0x10c
   generic_file_write_iter from vfs_write+0x230/0x3e8
   vfs_write from sys_pwrite64+0xa0/0xc8

Garbage collection has the same problem. read_cache_folio() returns
ERR_PTR(1), which IS_ERR() does not treat as an error, and the "folio"
at address 0x1 gets mapped:

  jffs2: Error: jffs2_decompress returned 1
  Unhandled fault: page domain fault (0x01b) at 0x00000001
  PC is at __kmap_local_page_prot+0x8/0x5c
  LR is at jffs2_garbage_collect_dnode+0x1dc/0x518
  Call trace:
   __kmap_local_page_prot from jffs2_garbage_collect_dnode+0x1dc/0x518
   jffs2_garbage_collect_dnode from jffs2_garbage_collect_pass+0xa54/0xec4
   jffs2_garbage_collect_pass from jffs2_reserve_space+0x12c/0x344

 fs/jffs2/compr_lzo.c   | 2 +-
 fs/jffs2/compr_rtime.c | 2 +-
 fs/jffs2/compr_zlib.c  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/compr_lzo.c b/fs/jffs2/compr_lzo.c
index c553bd650..21c625423 100644
--- a/fs/jffs2/compr_lzo.c
+++ b/fs/jffs2/compr_lzo.c
@@ -74,7 +74,7 @@ static int jffs2_lzo_decompress(unsigned char *data_in, unsigned char *cpage_out
 	ret = lzo1x_decompress_safe(data_in, srclen, cpage_out, &dl);
 
 	if (ret != LZO_E_OK || dl != destlen)
-		return -1;
+		return -EIO;
 
 	return 0;
 }
diff --git a/fs/jffs2/compr_rtime.c b/fs/jffs2/compr_rtime.c
index 3bd9d2f3b..b3b5bc5a0 100644
--- a/fs/jffs2/compr_rtime.c
+++ b/fs/jffs2/compr_rtime.c
@@ -96,7 +96,7 @@ static int jffs2_rtime_decompress(unsigned char *data_in,
 		positions[value]=outpos;
 		if (repeat) {
 			if ((outpos + repeat) > destlen) {
-				return 1;
+				return -EIO;
 			}
 			if (backoffs + repeat >= outpos) {
 				while(repeat) {
diff --git a/fs/jffs2/compr_zlib.c b/fs/jffs2/compr_zlib.c
index 5698dae5d..856728ed3 100644
--- a/fs/jffs2/compr_zlib.c
+++ b/fs/jffs2/compr_zlib.c
@@ -174,7 +174,7 @@ static int jffs2_zlib_decompress(unsigned char *data_in,
 	if (Z_OK != zlib_inflateInit2(&inf_strm, wbits)) {
 		pr_warn("inflateInit failed\n");
 		mutex_unlock(&inflate_mutex);
-		return 1;
+		return -EIO;
 	}
 
 	while((ret = zlib_inflate(&inf_strm, Z_FINISH)) == Z_OK)
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
