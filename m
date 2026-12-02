Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03BF606A323
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 14:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X778aVZT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRy2v5bA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ezsNSAie5WeJ+HAyEFBZQxZzvaRhXKQfsx+8gQw6KMc=; b=X778aVZTZnmT2OsbxoiY0mQ3vW
	OM5vdes+b1Mj5iEb/Cj3lEKXCYyD8Z+6lKLCzjyMeNnW3xrC9BY7TNrGdM/WbtjGPpPwB6FJCpIwh
	L5XYT8A1KxIsxsI4AqlFzaAWilb7mcJjf9W5/hKIoc8udnd4FnzkWxjLoqoxMomLzOuxUNTl3XIaC
	qpuSzgYDEhy5K194UHrQSX31Z7ERE9x8JP6C494Qll0khsRx5hUYYYMH8FR9aFwu8VQ3o0wbmCYEe
	hkwAyb+qXebfL9lNVwa34ErT6JNzuOZj8Lyx+l7WG3AJZgOSlIYCDpIy9mkUe1k5NvCbx4Yfz1lqR
	3mpPM76Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlDb-0000000BjhT-04ck;
	Wed, 02 Dec 2026 14:21:59 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlDX-0000000Bjgm-1uM5
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 14:21:56 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-170135e43c7so6978982c88.0
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 06:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221314; x=1796826114; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yv3Yr0rQM0l8ZplRUdspU9Bm4d2hNfGKgDqqaScli9I=;
        b=BRy2v5bAoDCQZY0BBh7/7lLFLlpK3Bg/C0nE6nwthclnuJxAl8BlGnCQWTThpuAXqj
         jrM/rDuypz57Rv2xTJSfvE4dc93jpQ8pcDCuVF9gd69Hn2ZlS/dODHcC7r01Gb3SNv0M
         gk676EkID9hwrVHzH7A1c6wIv8WWPON/maFI1xX4Ia7KEjYD11st1TFNjbta2g7OgzQI
         HQo1tOyGV7SjqTCiezgMa/Zhi8QKHp3a54JO+Eapd3O9UNmevVaMZM6thPvLxIXCTRoo
         DSLhw3onVsEf/Kdsu1d1H1g6ugo7BX0umD/0V1T/EFoW4iOb8FDkLAre1fCkBCWs94J6
         MoSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221314; x=1796826114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yv3Yr0rQM0l8ZplRUdspU9Bm4d2hNfGKgDqqaScli9I=;
        b=LOpvegfF761ZEprVzOKwDCjyA4GSIiLooTF6hFdb4r41Ux2/oJYnW8YlMI6z50tfaI
         5mLtZQ556Piya8tHvVWX2WxbqAJtA0QIoht80tYNvoOuaG8UBR+rRox2MCT1L77tHSGI
         M/8tNZ1ZNFj66KZt+HuhZU/fCD1ZPN6Xh2hFySGXDX1g6h/o8kLTV8xfJ8TdEd62/CNX
         nEMvgX3Nxr6eKTOWz0elVw+f+steAKT7zF0Rg5WKudau9Txr8s8CN8/8Kn+urcTMYWsZ
         4RD87fDG7gwzJLPFDxxe4ITHRENdLBpF2Y0W3bz9674NFIV811p0wu4AcmncjUQQ9+2e
         oLTQ==
X-Gm-Message-State: APuU4Z/JAdRNM19NM6L0/m0pt0Z7cy90UjvxL7L0GeUA0cGEZUh+K5je
	9p1OAXyt3DkUgs/VKFbJycfvRhT7HC6ai7MR3aNHKADgdLPpTQRRkEQB
X-Gm-Gg: AZFdTZc59FMjGiHUivZHBI4lD4rtmALssnhyTnybwLJaAgrkZsWwEK5/mTZQEMQz35d
	Q7KVIljvjatn4OI+TQThZbOVoZZkNBrrCq9QOkGbs3RhC9Hv6oYtERfReeYxiS1xO0/cVAczRJd
	KxxC1T+WDvmeJDyrqixrsxjUmSdy3x4S7UDRYDYd9sxv+th7rLQar2C1qOGDpObC3K5WsgfIeZj
	jnbDFMMh3iNiLT7FQ6X/c+A093uwxOkZIGpnZzK30wCZVDyuNeUy2HfQrYQw1/OUxbK9HNfb72Z
	kQv0wJQD8koIVamNAX0SJodu9FhCJ+9Vi2nGS64i6ituEkmNXlCsS7ZvYVSXwUxmJHHxEU8K+en
	ajpeQbK3ZcsGZql2LZLmpCBkNKwZkYfpjDQ5CcC5Nz5WtocGfrezCzG9pRz3eQU/NU0umrJbxJA
	XeX+gP6Co7BrtdXlGFLxMeCAplxrx2gRdZ3cLyeNzg4Sksnv4aj/mM8a0fyfb1V2kAknqb1x13a
	EbzEUg4/4qDofQOufmZ/qi6WqNdiIvuuGszMftwUGvXK2ot0QLLY+tEcNS13aLeZxZN7TP5fLHy
	6qWZ5fd5oK73rGIxG7W9wsJz5CeDynzHRrIzffRgr/mNZWsxDrrG1v8yHHzTgLsjghgdVQp3HkA
	akbZONt9Y4TUzXp/EOCcIB0+gR/wPE9M47lcIQkrFDYhdXbX8EJySFPh7Vuy7qnJcpzol3fM0dw
	E=
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr38842878eec.33.1796221313730;
        Wed, 02 Dec 2026 06:21:53 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm42506756eec.12.2026.12.02.06.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:21:53 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] jffs2: return -EIO when a decompressor reports failure
Date: Wed,  2 Dec 2026 14:21:44 +0000
Message-ID: <20261202142144.6358-1-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_062155_500484_0220B677 
X-CRM114-Status: GOOD (  18.98  )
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
1. That breaks the kernel's error convention: a function that can fail
returns 0 or a negative errno, and generic code (the page cache, the
write path, IS_ERR()) relies on that, so a positive value is read as
success. JFFS2's own callers only check for non-zero, which hides the
violation: the value travels unchanged through jffs2_read_dnode(),
jffs2_read_inode_range() and jffs2_do_readpage_nolock() to that generic
code.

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

Restore the convention at the one place every decompressor result
passes through: convert any positive return value into -EIO in
jffs2_decompress(), the only caller of the decompressors, so that its
callers get a negative errno. The warning still shows the value the
decompressor returned. Negative return values (lzo returns -1) are not
changed.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: fe051552f507 ("jffs2: Prevent rtime decompress memory corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---

Hi Richard,

Resending the patch I sent on 25 Oct, unchanged, as I have not seen a
reply. It still applies to mainline and to mtd/next and mtd/fixes.

How this was found: we backported fe051552f507 ("jffs2: Prevent rtime
decompress memory corruption") to our kernel without b29bf7119d6b
("jffs2: Fix rtime decompressor"). On an AST2500 SoC, the off-by-one in
the rtime bounds check then rejected a valid node. We reproduced the
resulting failure paths on qemu, using crafted flash images that make an
rtime or zlib node fail to decompress.

Tested on: qemu ast2500-evb (aspeed_g5_defconfig, v7.3-rc7, 32-bit ARM)
with images holding an rtime or zlib node that fails to decompress. With
the patch, read() fails with EIO, a mmap fault raises SIGBUS, pwrite()
fails with EIO, GC logs "read_cache_folio() returned error: -5", and
nothing oopses. Valid rtime, zlib, lzo and uncompressed files read and
write the same as before. We did not test GC with zlib or lzo nodes, or
on real hardware.

 fs/jffs2/compr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/compr.c b/fs/jffs2/compr.c
index 764f19dec3f0..da317ed3ccdb 100644
--- a/fs/jffs2/compr.c
+++ b/fs/jffs2/compr.c
@@ -288,6 +288,8 @@ int jffs2_decompress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 				}
 				this->usecount--;
 				spin_unlock(&jffs2_compressor_list_lock);
+				if (ret > 0)
+					ret = -EIO;
 				return ret;
 			}
 		}
--
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
