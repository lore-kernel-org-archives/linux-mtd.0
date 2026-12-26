Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2B1606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 26 Dec 2026 22:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xekWP3sm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=WQZ4MBZu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TwUYbjWmowNnIsXJmgjpjYS3vhyt2SJPTyyxutArasA=; b=xekWP3smphOOF8YS1JTH+c7plW
	/oFH1ON0h+gNMd/RdZIVp8VcaYpEeRHv3oi4Hp3K9EyEcRJ6Wu0qXYetnNdBMTk2NYlPrmpnAnQaE
	SK3NnGIrIljlfi7oTKgsQnp+6OBrnwNuVIorSTfG0gKSadehpbGop0szVXdNqac4FYeX/OK0G6ZUn
	jcDiVqnRTj9l2dP6yXvkVKZuo71wK4neh2iZd1N1grS/dc4qm8em87yWsnmqW8w8b7XxHiDeM8Bra
	EzNy3yTV8Rt8pG0+ffFmrvqHeAVVJ1M2YYuwSh33R69DCqLZLKu+tGpaE92wMK9S1v/TdtiyZ91e+
	PBt7QW6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhabF-00000000HpU-3uhG;
	Sat, 26 Dec 2026 22:50:53 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhabB-00000000Hp2-0tLU
	for linux-mtd@lists.infradead.org;
	Sat, 26 Dec 2026 22:50:51 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c566cf8359cso661316766b.0
        for <linux-mtd@lists.infradead.org>; Sat, 26 Dec 2026 14:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798325447; x=1798930247; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9sooJuR1hZA7MqKEZxRyNCgezsBqwGvdaMdT7uGWJA=;
        b=WQZ4MBZu/60LM/DEc8JQUeAeVdCUqekTzKMHnA9h8dzWb2faVCn9d4gmHip/UhnRoG
         IcfeTUmrAtqT3DzhuRZeJsa5lb5z3pVdYxeymYG6H/gzZCg2oHJH4k+Fu9lxonjPrnbo
         IGVM9MT0xE4EiNUp8X78ueRKckb8mhxGxe8aL+etnQF4o95NMlUD6VYTq/6myPYzmht3
         vWsPOOh8zO3DiD1etNkvI2L9P5Ktragp33VQ21FjBMrZWH3RaCLyim9p80691qwptttO
         rOiHaCbd6zdXqFMwqiwkmabwz5G2ORhU+yT/U3jjDtJ3EgRGfWOUHJjDLrlbiQVkHbg8
         howw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798325447; x=1798930247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9sooJuR1hZA7MqKEZxRyNCgezsBqwGvdaMdT7uGWJA=;
        b=DMcnCVI4XTpZR6bAq8nHlUnp5eWst7XkwVZSvvdt/AKiY843UsHibXPdpOWQGucTpH
         PYNceFQy5WCo0REsE0kTktt+VeEpPDHBkKJMhf1bHlCuoB/4O7Tvyn0ASv8GR8uXsUHy
         I31itbHmoZmSvaM9hhYJsNxqwHyYktp7VUi0+FYfi6vukYXOgyPDZVQn1ITlBT8uT+mS
         hNaMEiBRGQx/82i3rPdIte9Hzy4cYKLKcJSTy91sACuPGCSKBgiKQzkskFsnX0cHAwIj
         DvzIRLGy1IaVe89SYS+wYAGt2cgJOCp99XG23T9J3GnuoWEs3dII9OsVZbgE8WP0e1JC
         xLew==
X-Gm-Message-State: AB4q+uGwGloNrR/DSPYBRNwpvqi5503GSPO1+e4BeITPkzHKN6//FxPE
	I2gxlu/oRJIJxpakSFd420FWyQeuyYF5ywPfjzw1jEYQLCklATDU1iM5dTMHLw==
X-Gm-Gg: AZFdTZf1kQunieQ4SzNQ4wE1L0gjV/Ml2O59ZzRNwB+lu11Xgkz80jWeR5LI7hxZnag
	Qo4QlCbSPhFEMqCy/Ai3iFZXzeAAJTNxCfCFB3mhCHw4UOou/Qb0fJ6yz514HifWOq6r+bvzogM
	g82Ft5JIFApYmsU6vSNIkZA3CkckSnoUgvVxN4w0dp3Lo3mqq81nZaki6zLQnoqmchGEWIZoI+C
	AfJbDNbkRGyFxM9m0i6oA47lF3drsZKTCjj+FfdZORPC1HKf/Et621gW5A0EpLCoipyJFZMR10a
	jyC7D7pZEg6jzSHGzpxl5CfzULMM8In85+lsvZFoet10yMRW6jS2GRFwFwFcMJlngJpT5TLlyKh
	hbMaIFqDNEeKQFQ+g0ivIEQqnphBn39RI6pnTJbdfTK13inTCsM6iBiK5Y9MqseHX70RshqdWMD
	1WjeJUzMhHp0B4vkufXbVNLZJCn2idwCa1KG846osQu+UragBuXSsg/9Y3IiLuDiZ8X7u9ELVB0
	1u5aCb8X6y88l7fbV4mZUCbBVcZ7dOGddysFmgM5lII2J3zNy9+PcUhKZ+Dwx17iNXAmPlgJGOR
	xVSp3YKUduhBG2tdBVf2jXJQotraqfQldYURMTYwkzwtzo6xOGkkfMnGJ0fFITZblaYEdH564VD
	n03VFPVz69FQSfXAFn//Ngz9Ns51SmS0=
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id a640c23a62f3a-c59ea7c064dmr1028929466b.8.1798325446400;
        Sat, 26 Dec 2026 14:50:46 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm626811266b.86.2026.12.26.14.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:50:45 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: linux-mtd@lists.infradead.org,
	David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH mtd-utils v2] ubifs-utils: rename __unused to ubifs_unused
Date: Sat, 26 Dec 2026 23:50:45 +0100
Message-Id: <20261226225045.782244-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_145049_488214_E0676262 
X-CRM114-Status: GOOD (  19.88  )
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

__unused is not a reserved name for the application: C libraries and
kernel headers use it as a struct member name, e.g. uClibc-ng's FILE
structure in <bits/uClibc_stdio.h>, or struct __sysctl_args in
<linux/sysctl.h>. As compiler_attributes.h defines __unused as a macro
before the system headers are included, the build of mkfs.ubifs and
fsck.ubifs fails with uClibc-ng:

  In file included from .../usr/include/stdio.h:71,
                   from ubifs-utils/common/defs.h:10,
                   from ubifs-utils/common/kmem.c:9:
  .../usr/include/bits/uClibc_stdio.h:149:23: error: expected identifier or '(' before ';' token
    149 |         void *__unused;                         /* Placeholder for codeset binding. */

Rename it to ubifs_unused, which is outside the namespace reserved for
the implementation, as ubi-utils did for the same reason in commit
e87f5a127d86 ("ubi-utils: do not interfer with system namespace").

Fixes: 50f9259befe1 ("ubifs-utils: Add compiler attributes implementations")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- use ubifs_unused instead of __always_unused, as names starting with
  a double underscore are reserved too (suggested by Thomas Petazzoni)
- drop Zhihao's Reviewed-by, as the name changed

 ubifs-utils/common/compiler_attributes.h |  2 +-
 ubifs-utils/common/kmem.c                |  2 +-
 ubifs-utils/common/sign.c                |  2 +-
 ubifs-utils/fsck.ubifs/check_files.c     |  2 +-
 ubifs-utils/fsck.ubifs/fsck.ubifs.c      |  2 +-
 ubifs-utils/fsck.ubifs/rebuild_fs.c      |  2 +-
 ubifs-utils/libubifs/auth.c              | 10 +--
 ubifs-utils/libubifs/budget.c            |  2 +-
 ubifs-utils/libubifs/commit.c            |  2 +-
 ubifs-utils/libubifs/debug.c             |  4 +-
 ubifs-utils/libubifs/debug.h             | 78 +++++++++++-----------
 ubifs-utils/libubifs/io.c                |  2 +-
 ubifs-utils/libubifs/key.h               | 42 ++++++------
 ubifs-utils/libubifs/log.c               |  2 +-
 ubifs-utils/libubifs/lprops.c            |  4 +-
 ubifs-utils/libubifs/lpt_commit.c        |  4 +-
 ubifs-utils/libubifs/master.c            |  8 +--
 ubifs-utils/libubifs/misc.h              |  2 +-
 ubifs-utils/libubifs/orphan.c            |  2 +-
 ubifs-utils/libubifs/recovery.c          |  2 +-
 ubifs-utils/libubifs/replay.c            |  4 +-
 ubifs-utils/libubifs/sb.c                |  2 +-
 ubifs-utils/libubifs/ubifs.h             | 84 ++++++++++++------------
 23 files changed, 133 insertions(+), 133 deletions(-)

diff --git a/ubifs-utils/common/compiler_attributes.h b/ubifs-utils/common/compiler_attributes.h
index ebce21d..3941fdb 100644
--- a/ubifs-utils/common/compiler_attributes.h
+++ b/ubifs-utils/common/compiler_attributes.h
@@ -8,7 +8,7 @@
 #endif
 
 #define __packed	__attribute__((__packed__))
-#define __always_unused	__attribute__((__unused__))
+#define ubifs_unused	__attribute__((__unused__))
 #define __const		__attribute__((__const__))
 #define __must_check    __attribute__((__warn_unused_result__))
 #ifndef __force
diff --git a/ubifs-utils/common/kmem.c b/ubifs-utils/common/kmem.c
index dd8fde3..4fbeb0e 100644
--- a/ubifs-utils/common/kmem.c
+++ b/ubifs-utils/common/kmem.c
@@ -35,7 +35,7 @@ void *kmalloc(size_t size, gfp_t flags)
 	return kmem_alloc(size);
 }
 
-void *krealloc(void *ptr, size_t new_size, __always_unused gfp_t flags)
+void *krealloc(void *ptr, size_t new_size, ubifs_unused gfp_t flags)
 {
 	ptr = realloc(ptr, new_size);
 	if (ptr == NULL)
diff --git a/ubifs-utils/common/sign.c b/ubifs-utils/common/sign.c
index d325aca..e0bfaa8 100644
--- a/ubifs-utils/common/sign.c
+++ b/ubifs-utils/common/sign.c
@@ -112,7 +112,7 @@ static void drain_openssl_errors(void)
 
 static const char *key_pass;
 
-static int pem_pw_cb(char *buf, int len, __always_unused int w, __always_unused void *v)
+static int pem_pw_cb(char *buf, int len, ubifs_unused int w, ubifs_unused void *v)
 {
 	int pwlen;
 
diff --git a/ubifs-utils/fsck.ubifs/check_files.c b/ubifs-utils/fsck.ubifs/check_files.c
index 21dcf5a..6833899 100644
--- a/ubifs-utils/fsck.ubifs/check_files.c
+++ b/ubifs-utils/fsck.ubifs/check_files.c
@@ -208,7 +208,7 @@ out:
 }
 
 static int check_znode(struct ubifs_info *c, struct ubifs_znode *znode,
-		       __always_unused void *priv)
+		       ubifs_unused void *priv)
 {
 	int err;
 	const struct ubifs_zbranch *zbr;
diff --git a/ubifs-utils/fsck.ubifs/fsck.ubifs.c b/ubifs-utils/fsck.ubifs/fsck.ubifs.c
index e8299cc..d61aa8c 100644
--- a/ubifs-utils/fsck.ubifs/fsck.ubifs.c
+++ b/ubifs-utils/fsck.ubifs/fsck.ubifs.c
@@ -163,7 +163,7 @@ static void exit_callback(void)
 		log_out(c, "FSCK success!");
 }
 
-static void fsck_assert_failed(__always_unused const struct ubifs_info *c)
+static void fsck_assert_failed(ubifs_unused const struct ubifs_info *c)
 {
 	exit_code |= FSCK_ERROR;
 	exit(exit_code);
diff --git a/ubifs-utils/fsck.ubifs/rebuild_fs.c b/ubifs-utils/fsck.ubifs/rebuild_fs.c
index b3ff893..28caeb2 100644
--- a/ubifs-utils/fsck.ubifs/rebuild_fs.c
+++ b/ubifs-utils/fsck.ubifs/rebuild_fs.c
@@ -1223,7 +1223,7 @@ out_idx_list:
 }
 
 static int calculate_lp(struct ubifs_info *c, int index, int *free, int *dirty,
-			__always_unused int *is_idx)
+			ubifs_unused int *is_idx)
 {
 	if (!test_bit(index, FSCK(c)->used_lebs) ||
 	    c->gc_lnum == index + c->main_first) {
diff --git a/ubifs-utils/libubifs/auth.c b/ubifs-utils/libubifs/auth.c
index 9e322f4..aaf8c45 100644
--- a/ubifs-utils/libubifs/auth.c
+++ b/ubifs-utils/libubifs/auth.c
@@ -15,7 +15,7 @@
 #include "defs.h"
 
 int ubifs_shash_init(const struct ubifs_info *c,
-		     __always_unused struct shash_desc *desc)
+		     ubifs_unused struct shash_desc *desc)
 {
 	if (ubifs_authenticated(c))
 		return hash_digest_init();
@@ -24,7 +24,7 @@ int ubifs_shash_init(const struct ubifs_info *c,
 }
 
 int ubifs_shash_update(const struct ubifs_info *c,
-		       __always_unused struct shash_desc *desc,
+		       ubifs_unused struct shash_desc *desc,
 		       const void *buf, unsigned int len)
 {
 	int err = 0;
@@ -39,7 +39,7 @@ int ubifs_shash_update(const struct ubifs_info *c,
 }
 
 int ubifs_shash_final(const struct ubifs_info *c,
-		      __always_unused struct shash_desc *desc, u8 *out)
+		      ubifs_unused struct shash_desc *desc, u8 *out)
 {
 	return ubifs_authenticated(c) ? hash_digest_final(out) : 0;
 }
@@ -63,7 +63,7 @@ struct shash_desc *ubifs_hash_get_desc(const struct ubifs_info *c)
  *
  * Returns 0 for success or a negative error code otherwise.
  */
-int __ubifs_node_calc_hash(__always_unused const struct ubifs_info *c,
+int __ubifs_node_calc_hash(ubifs_unused const struct ubifs_info *c,
 			   const void *node, u8 *hash)
 {
 	const struct ubifs_ch *ch = node;
@@ -169,7 +169,7 @@ int ubifs_init_authentication(struct ubifs_info *c)
 	return 0;
 }
 
-void __ubifs_exit_authentication(__always_unused struct ubifs_info *c)
+void __ubifs_exit_authentication(ubifs_unused struct ubifs_info *c)
 {
 	exit_authentication();
 }
diff --git a/ubifs-utils/libubifs/budget.c b/ubifs-utils/libubifs/budget.c
index 7e7d851..56f503a 100644
--- a/ubifs-utils/libubifs/budget.c
+++ b/ubifs-utils/libubifs/budget.c
@@ -198,7 +198,7 @@ long long ubifs_calc_available(const struct ubifs_info *c, int min_idx_lebs)
  * This function checks whether current user is allowed to use reserved pool.
  * Returns %1  current user is allowed to use reserved pool and %0 otherwise.
  */
-static int can_use_rp(__always_unused struct ubifs_info *c)
+static int can_use_rp(ubifs_unused struct ubifs_info *c)
 {
 	/* Fsck can always use reserved pool. */
 	return c->program_type == FSCK_PROGRAM_TYPE;
diff --git a/ubifs-utils/libubifs/commit.c b/ubifs-utils/libubifs/commit.c
index 1a3c2cc..16b5ca3 100644
--- a/ubifs-utils/libubifs/commit.c
+++ b/ubifs-utils/libubifs/commit.c
@@ -271,7 +271,7 @@ void ubifs_commit_required(struct ubifs_info *c)
  * This function is called if the journal is full enough to make a commit
  * worthwhile, so background thread is kicked to start it.
  */
-void ubifs_request_bg_commit(__always_unused struct ubifs_info *c)
+void ubifs_request_bg_commit(ubifs_unused struct ubifs_info *c)
 {
 }
 
diff --git a/ubifs-utils/libubifs/debug.c b/ubifs-utils/libubifs/debug.c
index bffa891..c2b86d6 100644
--- a/ubifs-utils/libubifs/debug.c
+++ b/ubifs-utils/libubifs/debug.c
@@ -824,7 +824,7 @@ void ubifs_dump_znode(const struct ubifs_info *c,
 	spin_unlock(&dbg_lock);
 }
 
-void ubifs_dump_heap(__always_unused struct ubifs_info *c, struct ubifs_lpt_heap *heap,
+void ubifs_dump_heap(ubifs_unused struct ubifs_info *c, struct ubifs_lpt_heap *heap,
 		     int cat)
 {
 	int i;
@@ -841,7 +841,7 @@ void ubifs_dump_heap(__always_unused struct ubifs_info *c, struct ubifs_lpt_heap
 	pr_err("(pid %d) finish dumping heap\n", getpid());
 }
 
-void ubifs_dump_pnode(__always_unused struct ubifs_info *c, struct ubifs_pnode *pnode,
+void ubifs_dump_pnode(ubifs_unused struct ubifs_info *c, struct ubifs_pnode *pnode,
 		      struct ubifs_nnode *parent, int iip)
 {
 	int i;
diff --git a/ubifs-utils/libubifs/debug.h b/ubifs-utils/libubifs/debug.h
index b2b66c3..f7bca7f 100644
--- a/ubifs-utils/libubifs/debug.h
+++ b/ubifs-utils/libubifs/debug.h
@@ -80,7 +80,7 @@ void ubifs_assert_failed(struct ubifs_info *c, const char *expr,
 /* Additional fsck messages */
 #define dbg_fsck(fmt, ...) ubifs_dbg_msg("fsck", fmt, ##__VA_ARGS__)
 
-static inline int dbg_is_chk_index(__always_unused const struct ubifs_info *c)
+static inline int dbg_is_chk_index(ubifs_unused const struct ubifs_info *c)
 { return 0; }
 
 /* Dump functions */
@@ -116,53 +116,53 @@ int dbg_walk_index(struct ubifs_info *c, dbg_leaf_callback leaf_cb,
 int add_size(struct ubifs_info *c, struct ubifs_znode *znode, void *priv);
 
 /* Checking functions */
-static inline void dbg_save_space_info(__always_unused struct ubifs_info *c) {}
-static inline int dbg_check_space_info(__always_unused struct ubifs_info *c)
+static inline void dbg_save_space_info(ubifs_unused struct ubifs_info *c) {}
+static inline int dbg_check_space_info(ubifs_unused struct ubifs_info *c)
 { return 0; }
-static inline int dbg_check_lprops(__always_unused struct ubifs_info *c) { return 0; }
-static inline int dbg_old_index_check_init(__always_unused struct ubifs_info *c,
-					   __always_unused struct ubifs_zbranch *zroot)
+static inline int dbg_check_lprops(ubifs_unused struct ubifs_info *c) { return 0; }
+static inline int dbg_old_index_check_init(ubifs_unused struct ubifs_info *c,
+					   ubifs_unused struct ubifs_zbranch *zroot)
 { return 0; }
-static inline int dbg_check_old_index(__always_unused struct ubifs_info *c,
-				      __always_unused struct ubifs_zbranch *zroot)
+static inline int dbg_check_old_index(ubifs_unused struct ubifs_info *c,
+				      ubifs_unused struct ubifs_zbranch *zroot)
 { return 0; }
-static inline int dbg_check_cats(__always_unused struct ubifs_info *c) { return 0; }
-static inline int dbg_check_ltab(__always_unused struct ubifs_info *c) { return 0; }
-static inline int dbg_chk_lpt_free_spc(__always_unused struct ubifs_info *c)
+static inline int dbg_check_cats(ubifs_unused struct ubifs_info *c) { return 0; }
+static inline int dbg_check_ltab(ubifs_unused struct ubifs_info *c) { return 0; }
+static inline int dbg_chk_lpt_free_spc(ubifs_unused struct ubifs_info *c)
 { return 0; }
-static inline int dbg_chk_lpt_sz(__always_unused struct ubifs_info *c,
-				 __always_unused int action, __always_unused int len)
+static inline int dbg_chk_lpt_sz(ubifs_unused struct ubifs_info *c,
+				 ubifs_unused int action, ubifs_unused int len)
 { return 0; }
-static inline int dbg_check_tnc(__always_unused struct ubifs_info *c,
-				__always_unused int extra) { return 0; }
-static inline int dbg_check_idx_size(__always_unused struct ubifs_info *c,
-				     __always_unused long long idx_size) { return 0; }
-static inline int dbg_check_filesystem(__always_unused struct ubifs_info *c)
+static inline int dbg_check_tnc(ubifs_unused struct ubifs_info *c,
+				ubifs_unused int extra) { return 0; }
+static inline int dbg_check_idx_size(ubifs_unused struct ubifs_info *c,
+				     ubifs_unused long long idx_size) { return 0; }
+static inline int dbg_check_filesystem(ubifs_unused struct ubifs_info *c)
 { return 0; }
-static inline void dbg_check_heap(__always_unused struct ubifs_info *c,
-				  __always_unused struct ubifs_lpt_heap *heap,
-				  __always_unused int cat,
-				  __always_unused int add_pos) {}
-static inline int dbg_check_lpt_nodes(__always_unused struct ubifs_info *c,
-				      __always_unused struct ubifs_cnode *cnode,
-				      __always_unused int row,
-				      __always_unused int col) { return 0; }
-static inline int dbg_check_data_nodes_order(__always_unused struct ubifs_info *c,
-					     __always_unused struct list_head *head)
+static inline void dbg_check_heap(ubifs_unused struct ubifs_info *c,
+				  ubifs_unused struct ubifs_lpt_heap *heap,
+				  ubifs_unused int cat,
+				  ubifs_unused int add_pos) {}
+static inline int dbg_check_lpt_nodes(ubifs_unused struct ubifs_info *c,
+				      ubifs_unused struct ubifs_cnode *cnode,
+				      ubifs_unused int row,
+				      ubifs_unused int col) { return 0; }
+static inline int dbg_check_data_nodes_order(ubifs_unused struct ubifs_info *c,
+					     ubifs_unused struct list_head *head)
 { return 0; }
-static inline int dbg_check_nondata_nodes_order(__always_unused struct ubifs_info *c,
-						__always_unused struct list_head *head)
+static inline int dbg_check_nondata_nodes_order(ubifs_unused struct ubifs_info *c,
+						ubifs_unused struct list_head *head)
 { return 0; }
-static inline int dbg_leb_write(__always_unused struct ubifs_info *c,
-				__always_unused int lnum, __always_unused const void *buf,
-				__always_unused int offs, __always_unused int len)
+static inline int dbg_leb_write(ubifs_unused struct ubifs_info *c,
+				ubifs_unused int lnum, ubifs_unused const void *buf,
+				ubifs_unused int offs, ubifs_unused int len)
 { return 0; }
-static inline int dbg_leb_change(__always_unused struct ubifs_info *c,
-				 __always_unused int lnum, __always_unused const void *buf,
-				 __always_unused int len) { return 0; }
-static inline int dbg_leb_unmap(__always_unused struct ubifs_info *c,
-				__always_unused int lnum) { return 0; }
-static inline int dbg_leb_map(__always_unused struct ubifs_info *c, __always_unused int lnum)
+static inline int dbg_leb_change(ubifs_unused struct ubifs_info *c,
+				 ubifs_unused int lnum, ubifs_unused const void *buf,
+				 ubifs_unused int len) { return 0; }
+static inline int dbg_leb_unmap(ubifs_unused struct ubifs_info *c,
+				ubifs_unused int lnum) { return 0; }
+static inline int dbg_leb_map(ubifs_unused struct ubifs_info *c, ubifs_unused int lnum)
 { return 0; }
 
 extern void print_hex_dump(const char *prefix_str,
diff --git a/ubifs-utils/libubifs/io.c b/ubifs-utils/libubifs/io.c
index 84293bc..4ff92d7 100644
--- a/ubifs-utils/libubifs/io.c
+++ b/ubifs-utils/libubifs/io.c
@@ -423,7 +423,7 @@ void ubifs_init_node(struct ubifs_info *c, void *node, int len, int pad)
 	}
 }
 
-void ubifs_crc_node(__always_unused struct ubifs_info *c, void *node, int len)
+void ubifs_crc_node(ubifs_unused struct ubifs_info *c, void *node, int len)
 {
 	struct ubifs_ch *ch = node;
 	uint32_t crc;
diff --git a/ubifs-utils/libubifs/key.h b/ubifs-utils/libubifs/key.h
index ec77ff8..da4c0dd 100644
--- a/ubifs-utils/libubifs/key.h
+++ b/ubifs-utils/libubifs/key.h
@@ -87,7 +87,7 @@ static inline uint32_t key_test_hash(const char *str, int len)
  * @key: key to initialize
  * @inum: inode number
  */
-static inline void ino_key_init(__always_unused const struct ubifs_info *c,
+static inline void ino_key_init(ubifs_unused const struct ubifs_info *c,
 				union ubifs_key *key, ino_t inum)
 {
 	key->u32[0] = inum;
@@ -100,7 +100,7 @@ static inline void ino_key_init(__always_unused const struct ubifs_info *c,
  * @k: key to initialize
  * @inum: inode number
  */
-static inline void ino_key_init_flash(__always_unused const struct ubifs_info *c,
+static inline void ino_key_init_flash(ubifs_unused const struct ubifs_info *c,
 				      void *k, ino_t inum)
 {
 	union ubifs_key *key = k;
@@ -116,7 +116,7 @@ static inline void ino_key_init_flash(__always_unused const struct ubifs_info *c
  * @key: key to initialize
  * @inum: inode number
  */
-static inline void lowest_ino_key(__always_unused const struct ubifs_info *c,
+static inline void lowest_ino_key(ubifs_unused const struct ubifs_info *c,
 				  union ubifs_key *key, ino_t inum)
 {
 	key->u32[0] = inum;
@@ -129,7 +129,7 @@ static inline void lowest_ino_key(__always_unused const struct ubifs_info *c,
  * @key: key to initialize
  * @inum: inode number
  */
-static inline void highest_ino_key(__always_unused const struct ubifs_info *c,
+static inline void highest_ino_key(ubifs_unused const struct ubifs_info *c,
 				   union ubifs_key *key, ino_t inum)
 {
 	key->u32[0] = inum;
@@ -195,7 +195,7 @@ static inline void xent_key_init(const struct ubifs_info *c,
  * @key: where to store the lowest key
  * @inum: host inode number
  */
-static inline void lowest_xent_key(__always_unused const struct ubifs_info *c,
+static inline void lowest_xent_key(ubifs_unused const struct ubifs_info *c,
 				   union ubifs_key *key, ino_t inum)
 {
 	key->u32[0] = inum;
@@ -239,7 +239,7 @@ static inline void highest_data_key(const struct ubifs_info *c,
  * Note, UBIFS does not have truncation keys on the media and this function is
  * only used for purposes of replay.
  */
-static inline void trun_key_init(__always_unused const struct ubifs_info *c,
+static inline void trun_key_init(ubifs_unused const struct ubifs_info *c,
 				 union ubifs_key *key, ino_t inum)
 {
 	key->u32[0] = inum;
@@ -253,7 +253,7 @@ static inline void trun_key_init(__always_unused const struct ubifs_info *c,
  *
  * This is a helper function which marks a @key object as invalid.
  */
-static inline void invalid_key_init(__always_unused const struct ubifs_info *c,
+static inline void invalid_key_init(ubifs_unused const struct ubifs_info *c,
 				    union ubifs_key *key)
 {
 	key->u32[0] = 0xDEADBEAF;
@@ -265,7 +265,7 @@ static inline void invalid_key_init(__always_unused const struct ubifs_info *c,
  * @c: UBIFS file-system description object
  * @key: key to get type of
  */
-static inline int key_type(__always_unused const struct ubifs_info *c,
+static inline int key_type(ubifs_unused const struct ubifs_info *c,
 			   const union ubifs_key *key)
 {
 	return key->u32[1] >> UBIFS_S_KEY_BLOCK_BITS;
@@ -276,7 +276,7 @@ static inline int key_type(__always_unused const struct ubifs_info *c,
  * @c: UBIFS file-system description object
  * @k: key to get type of
  */
-static inline int key_type_flash(__always_unused const struct ubifs_info *c,
+static inline int key_type_flash(ubifs_unused const struct ubifs_info *c,
 				 const void *k)
 {
 	const union ubifs_key *key = k;
@@ -289,7 +289,7 @@ static inline int key_type_flash(__always_unused const struct ubifs_info *c,
  * @c: UBIFS file-system description object
  * @k: key to fetch inode number from
  */
-static inline ino_t key_inum(__always_unused const struct ubifs_info *c, const void *k)
+static inline ino_t key_inum(ubifs_unused const struct ubifs_info *c, const void *k)
 {
 	const union ubifs_key *key = k;
 
@@ -301,7 +301,7 @@ static inline ino_t key_inum(__always_unused const struct ubifs_info *c, const v
  * @c: UBIFS file-system description object
  * @k: key to fetch inode number from
  */
-static inline ino_t key_inum_flash(__always_unused const struct ubifs_info *c,
+static inline ino_t key_inum_flash(ubifs_unused const struct ubifs_info *c,
 				   const void *k)
 {
 	const union ubifs_key *key = k;
@@ -314,7 +314,7 @@ static inline ino_t key_inum_flash(__always_unused const struct ubifs_info *c,
  * @c: UBIFS file-system description object
  * @key: the key to get hash from
  */
-static inline uint32_t key_hash(__always_unused const struct ubifs_info *c,
+static inline uint32_t key_hash(ubifs_unused const struct ubifs_info *c,
 				const union ubifs_key *key)
 {
 	return key->u32[1] & UBIFS_S_KEY_HASH_MASK;
@@ -325,7 +325,7 @@ static inline uint32_t key_hash(__always_unused const struct ubifs_info *c,
  * @c: UBIFS file-system description object
  * @k: the key to get hash from
  */
-static inline uint32_t key_hash_flash(__always_unused const struct ubifs_info *c,
+static inline uint32_t key_hash_flash(ubifs_unused const struct ubifs_info *c,
 				      const void *k)
 {
 	const union ubifs_key *key = k;
@@ -338,7 +338,7 @@ static inline uint32_t key_hash_flash(__always_unused const struct ubifs_info *c
  * @c: UBIFS file-system description object
  * @key: the key to get the block number from
  */
-static inline unsigned int key_block(__always_unused const struct ubifs_info *c,
+static inline unsigned int key_block(ubifs_unused const struct ubifs_info *c,
 				     const union ubifs_key *key)
 {
 	return key->u32[1] & UBIFS_S_KEY_BLOCK_MASK;
@@ -349,7 +349,7 @@ static inline unsigned int key_block(__always_unused const struct ubifs_info *c,
  * @c: UBIFS file-system description object
  * @k: the key to get the block number from
  */
-static inline unsigned int key_block_flash(__always_unused const struct ubifs_info *c,
+static inline unsigned int key_block_flash(ubifs_unused const struct ubifs_info *c,
 					   const void *k)
 {
 	const union ubifs_key *key = k;
@@ -363,7 +363,7 @@ static inline unsigned int key_block_flash(__always_unused const struct ubifs_in
  * @from: the key to transform
  * @to: the key to store the result
  */
-static inline void key_read(__always_unused const struct ubifs_info *c,
+static inline void key_read(ubifs_unused const struct ubifs_info *c,
 			    const void *from, union ubifs_key *to)
 {
 	const union ubifs_key *f = from;
@@ -378,7 +378,7 @@ static inline void key_read(__always_unused const struct ubifs_info *c,
  * @from: the key to transform
  * @to: the key to store the result
  */
-static inline void key_write(__always_unused const struct ubifs_info *c,
+static inline void key_write(ubifs_unused const struct ubifs_info *c,
 			     const union ubifs_key *from, void *to)
 {
 	union ubifs_key *t = to;
@@ -394,7 +394,7 @@ static inline void key_write(__always_unused const struct ubifs_info *c,
  * @from: the key to transform
  * @to: the key to store the result
  */
-static inline void key_write_idx(__always_unused const struct ubifs_info *c,
+static inline void key_write_idx(ubifs_unused const struct ubifs_info *c,
 				 const union ubifs_key *from, void *to)
 {
 	union ubifs_key *t = to;
@@ -409,7 +409,7 @@ static inline void key_write_idx(__always_unused const struct ubifs_info *c,
  * @from: the key to copy from
  * @to: the key to copy to
  */
-static inline void key_copy(__always_unused const struct ubifs_info *c,
+static inline void key_copy(ubifs_unused const struct ubifs_info *c,
 			    const union ubifs_key *from, union ubifs_key *to)
 {
 	to->u64[0] = from->u64[0];
@@ -424,7 +424,7 @@ static inline void key_copy(__always_unused const struct ubifs_info *c,
  * This function compares 2 keys and returns %-1 if @key1 is less than
  * @key2, %0 if the keys are equivalent and %1 if @key1 is greater than @key2.
  */
-static inline int keys_cmp(__always_unused const struct ubifs_info *c,
+static inline int keys_cmp(ubifs_unused const struct ubifs_info *c,
 			   const union ubifs_key *key1,
 			   const union ubifs_key *key2)
 {
@@ -449,7 +449,7 @@ static inline int keys_cmp(__always_unused const struct ubifs_info *c,
  * This function compares 2 keys and returns %1 if @key1 is equal to @key2 and
  * %0 if not.
  */
-static inline int keys_eq(__always_unused const struct ubifs_info *c,
+static inline int keys_eq(ubifs_unused const struct ubifs_info *c,
 			  const union ubifs_key *key1,
 			  const union ubifs_key *key2)
 {
diff --git a/ubifs-utils/libubifs/log.c b/ubifs-utils/libubifs/log.c
index db3086c..3d8c264 100644
--- a/ubifs-utils/libubifs/log.c
+++ b/ubifs-utils/libubifs/log.c
@@ -744,7 +744,7 @@ out_free:
  * ('c->bud_bytes' is correct). Returns zero in case of success and %-EINVAL in
  * case of failure.
  */
-static int dbg_check_bud_bytes(__always_unused struct ubifs_info *c)
+static int dbg_check_bud_bytes(ubifs_unused struct ubifs_info *c)
 {
 	return 0;
 }
diff --git a/ubifs-utils/libubifs/lprops.c b/ubifs-utils/libubifs/lprops.c
index 739ae0b..adcd823 100644
--- a/ubifs-utils/libubifs/lprops.c
+++ b/ubifs-utils/libubifs/lprops.c
@@ -53,7 +53,7 @@ static int get_heap_comp_val(struct ubifs_lprops *lprops, int cat)
  * is either the amount of free space or the amount of dirty space, depending
  * on the category.
  */
-static void move_up_lpt_heap(__always_unused struct ubifs_info *c,
+static void move_up_lpt_heap(ubifs_unused struct ubifs_info *c,
 			     struct ubifs_lpt_heap *heap,
 			     struct ubifs_lprops *lprops, int cat)
 {
@@ -91,7 +91,7 @@ static void move_up_lpt_heap(__always_unused struct ubifs_info *c,
  * greater.  In the case of LPT's category heaps, the value is either the amount
  * of free space or the amount of dirty space, depending on the category.
  */
-static void adjust_lpt_heap(__always_unused struct ubifs_info *c,
+static void adjust_lpt_heap(ubifs_unused struct ubifs_info *c,
 			    struct ubifs_lpt_heap *heap,
 			    struct ubifs_lprops *lprops, int hpos, int cat)
 {
diff --git a/ubifs-utils/libubifs/lpt_commit.c b/ubifs-utils/libubifs/lpt_commit.c
index ff23774..f2fb0a0 100644
--- a/ubifs-utils/libubifs/lpt_commit.c
+++ b/ubifs-utils/libubifs/lpt_commit.c
@@ -1027,7 +1027,7 @@ static int get_lpt_node_len(const struct ubifs_info *c, int node_type)
  * @buf: buffer
  * @len: length of buffer
  */
-static int get_pad_len(const struct ubifs_info *c, __always_unused uint8_t *buf,
+static int get_pad_len(const struct ubifs_info *c, ubifs_unused uint8_t *buf,
 		       int len)
 {
 	int offs, pad_len;
@@ -1806,7 +1806,7 @@ void ubifs_dump_lpt_lebs(const struct ubifs_info *c)
  * Returns zero if lsave has not been populated (this debugging feature is
  * disabled) an non-zero if lsave has been populated.
  */
-static int dbg_populate_lsave(__always_unused struct ubifs_info *c)
+static int dbg_populate_lsave(ubifs_unused struct ubifs_info *c)
 {
 	return 0;
 }
diff --git a/ubifs-utils/libubifs/master.c b/ubifs-utils/libubifs/master.c
index 14bd046..ee75b7b 100644
--- a/ubifs-utils/libubifs/master.c
+++ b/ubifs-utils/libubifs/master.c
@@ -25,7 +25,7 @@
  * This function compares two UBIFS master nodes. Returns 0 if they are equal
  * and nonzero if not.
  */
-int ubifs_compare_master_node(__always_unused struct ubifs_info *c, void *m1, void *m2)
+int ubifs_compare_master_node(ubifs_unused struct ubifs_info *c, void *m1, void *m2)
 {
 	int ret;
 	int behind;
@@ -65,9 +65,9 @@ int ubifs_compare_master_node(__always_unused struct ubifs_info *c, void *m1, vo
  *
  * Returns 0 if the hashes are equal, a negative error code otherwise.
  */
-static int mst_node_check_hash(__always_unused const struct ubifs_info *c,
-			       __always_unused const struct ubifs_mst_node *mst,
-			       __always_unused const u8 *expected)
+static int mst_node_check_hash(ubifs_unused const struct ubifs_info *c,
+			       ubifs_unused const struct ubifs_mst_node *mst,
+			       ubifs_unused const u8 *expected)
 {
 	// To be implemented
 	return 0;
diff --git a/ubifs-utils/libubifs/misc.h b/ubifs-utils/libubifs/misc.h
index 5149e10..a0529f7 100644
--- a/ubifs-utils/libubifs/misc.h
+++ b/ubifs-utils/libubifs/misc.h
@@ -155,7 +155,7 @@ struct ubifs_branch *ubifs_idx_branch(const struct ubifs_info *c,
  * @c: the UBIFS file-system description object
  * @idx: index node
  */
-static inline void *ubifs_idx_key(__always_unused const struct ubifs_info *c,
+static inline void *ubifs_idx_key(ubifs_unused const struct ubifs_info *c,
 				  const struct ubifs_idx_node *idx)
 {
 	return (void *)((struct ubifs_branch *)idx->branches)->key;
diff --git a/ubifs-utils/libubifs/orphan.c b/ubifs-utils/libubifs/orphan.c
index 5b3be28..2e0f686 100644
--- a/ubifs-utils/libubifs/orphan.c
+++ b/ubifs-utils/libubifs/orphan.c
@@ -638,7 +638,7 @@ int ubifs_mount_orphans(struct ubifs_info *c, int unclean, int read_only)
 	return err;
 }
 
-static int dbg_check_orphans(__always_unused struct ubifs_info *c)
+static int dbg_check_orphans(ubifs_unused struct ubifs_info *c)
 {
 	return 0;
 }
diff --git a/ubifs-utils/libubifs/recovery.c b/ubifs-utils/libubifs/recovery.c
index ceb4dc7..dd08473 100644
--- a/ubifs-utils/libubifs/recovery.c
+++ b/ubifs-utils/libubifs/recovery.c
@@ -1312,7 +1312,7 @@ out:
  * @c: UBIFS file-system description object
  * @e: inode size information for recovery
  */
-static int inode_fix_size(struct ubifs_info *c, __always_unused struct size_entry *e)
+static int inode_fix_size(struct ubifs_info *c, ubifs_unused struct size_entry *e)
 {
 	/* Don't remove entry, keep it in the size tree. */
 	/* Remove this assertion after supporting authentication. */
diff --git a/ubifs-utils/libubifs/replay.c b/ubifs-utils/libubifs/replay.c
index 1ec03d3..bbb5974 100644
--- a/ubifs-utils/libubifs/replay.c
+++ b/ubifs-utils/libubifs/replay.c
@@ -593,8 +593,8 @@ static int is_last_bud(struct ubifs_info *c, struct ubifs_bud *bud)
  * that could be authenticated or a negative error code.
  */
 static int authenticate_sleb(struct ubifs_info *c, struct ubifs_scan_leb *sleb,
-			     __always_unused struct shash_desc *log_hash,
-			     __always_unused int is_last)
+			     ubifs_unused struct shash_desc *log_hash,
+			     ubifs_unused int is_last)
 {
 	if (!ubifs_authenticated(c))
 		return sleb->nodes_cnt;
diff --git a/ubifs-utils/libubifs/sb.c b/ubifs-utils/libubifs/sb.c
index 6cc42dc..d9663fd 100644
--- a/ubifs-utils/libubifs/sb.c
+++ b/ubifs-utils/libubifs/sb.c
@@ -197,7 +197,7 @@ static struct ubifs_sb_node *ubifs_read_sb_node(struct ubifs_info *c)
 	return sup;
 }
 
-static int authenticate_sb_node(__always_unused struct ubifs_info *c,
+static int authenticate_sb_node(ubifs_unused struct ubifs_info *c,
 				const struct ubifs_sb_node *sup)
 {
 	unsigned int sup_flags = le32_to_cpu(sup->flags);
diff --git a/ubifs-utils/libubifs/ubifs.h b/ubifs-utils/libubifs/ubifs.h
index 47ae1ff..e8035f6 100644
--- a/ubifs-utils/libubifs/ubifs.h
+++ b/ubifs-utils/libubifs/ubifs.h
@@ -1361,40 +1361,40 @@ void ubifs_bad_hash(const struct ubifs_info *c, const void *node,
 		    const u8 *hash, int lnum, int offs);
 void __ubifs_exit_authentication(struct ubifs_info *c);
 #else
-static inline int ubifs_init_authentication(__always_unused struct ubifs_info *c)
+static inline int ubifs_init_authentication(ubifs_unused struct ubifs_info *c)
 { return 0; }
-static inline int ubifs_shash_init(__always_unused const struct ubifs_info *c,
-				   __always_unused struct shash_desc *desc)
+static inline int ubifs_shash_init(ubifs_unused const struct ubifs_info *c,
+				   ubifs_unused struct shash_desc *desc)
 { return 0; }
-static inline int ubifs_shash_update(__always_unused const struct ubifs_info *c,
-				     __always_unused struct shash_desc *desc,
-				     __always_unused const void *buf,
-				     __always_unused unsigned int len) { return 0; }
-static inline int ubifs_shash_final(__always_unused const struct ubifs_info *c,
-				    __always_unused struct shash_desc *desc,
-				    __always_unused u8 *out) { return 0; }
+static inline int ubifs_shash_update(ubifs_unused const struct ubifs_info *c,
+				     ubifs_unused struct shash_desc *desc,
+				     ubifs_unused const void *buf,
+				     ubifs_unused unsigned int len) { return 0; }
+static inline int ubifs_shash_final(ubifs_unused const struct ubifs_info *c,
+				    ubifs_unused struct shash_desc *desc,
+				    ubifs_unused u8 *out) { return 0; }
 static inline struct shash_desc *
-ubifs_hash_get_desc(__always_unused const struct ubifs_info *c) { return NULL; }
-static inline int __ubifs_node_calc_hash(__always_unused const struct ubifs_info *c,
-					 __always_unused const void *buf,
-					 __always_unused u8 *hash) { return 0; }
+ubifs_hash_get_desc(ubifs_unused const struct ubifs_info *c) { return NULL; }
+static inline int __ubifs_node_calc_hash(ubifs_unused const struct ubifs_info *c,
+					 ubifs_unused const void *buf,
+					 ubifs_unused u8 *hash) { return 0; }
 static inline int
-ubifs_master_node_calc_hash(__always_unused const struct ubifs_info *c,
-			    __always_unused const void *node, __always_unused uint8_t *hash)
+ubifs_master_node_calc_hash(ubifs_unused const struct ubifs_info *c,
+			    ubifs_unused const void *node, ubifs_unused uint8_t *hash)
 { return 0; }
-static inline int ubifs_sign_superblock_node(__always_unused struct ubifs_info *c,
-					     __always_unused void *node)
+static inline int ubifs_sign_superblock_node(ubifs_unused struct ubifs_info *c,
+					     ubifs_unused void *node)
 { return 0; }
-static inline void ubifs_bad_hash(__always_unused const struct ubifs_info *c,
-				  __always_unused const void *node,
-				  __always_unused const u8 *hash, __always_unused int lnum,
-				  __always_unused int offs) {}
-static inline void __ubifs_exit_authentication(__always_unused struct ubifs_info *c) {}
+static inline void ubifs_bad_hash(ubifs_unused const struct ubifs_info *c,
+				  ubifs_unused const void *node,
+				  ubifs_unused const u8 *hash, ubifs_unused int lnum,
+				  ubifs_unused int offs) {}
+static inline void __ubifs_exit_authentication(ubifs_unused struct ubifs_info *c) {}
 #endif
 
-static inline int ubifs_prepare_auth_node(__always_unused struct ubifs_info *c,
-					  __always_unused void *node,
-					  __always_unused struct shash_desc *inhash)
+static inline int ubifs_prepare_auth_node(ubifs_unused struct ubifs_info *c,
+					  ubifs_unused void *node,
+					  ubifs_unused struct shash_desc *inhash)
 {
 	// To be implemented
 	return 0;
@@ -1410,8 +1410,8 @@ ubifs_node_calc_hash(const struct ubifs_info *c, const void *buf, u8 *hash)
 }
 
 static inline int
-ubifs_node_check_hash(__always_unused const struct ubifs_info *c,
-		      __always_unused const void *buf, __always_unused const u8 *expected)
+ubifs_node_check_hash(ubifs_unused const struct ubifs_info *c,
+		      ubifs_unused const void *buf, ubifs_unused const u8 *expected)
 {
 	// To be implemented
 	return 0;
@@ -1427,8 +1427,8 @@ ubifs_node_check_hash(__always_unused const struct ubifs_info *c,
  * negative error code otherwise.
  */
 static inline int
-ubifs_check_hash(__always_unused const struct ubifs_info *c,
-		 __always_unused const u8 *expected, __always_unused const u8 *got)
+ubifs_check_hash(ubifs_unused const struct ubifs_info *c,
+		 ubifs_unused const u8 *expected, ubifs_unused const u8 *got)
 {
 	// To be implemented
 	return 0;
@@ -1444,8 +1444,8 @@ ubifs_check_hash(__always_unused const struct ubifs_info *c,
  * negative error code otherwise.
  */
 static inline int
-ubifs_check_hmac(__always_unused const struct ubifs_info *c,
-		 __always_unused const u8 *expected, __always_unused const u8 *got)
+ubifs_check_hmac(ubifs_unused const struct ubifs_info *c,
+		 ubifs_unused const u8 *expected, ubifs_unused const u8 *got)
 {
 	// To be implemented
 	return 0;
@@ -1481,17 +1481,17 @@ ubifs_copy_hash(const struct ubifs_info *c, const u8 *from, u8 *to)
 }
 
 static inline int
-ubifs_node_insert_hmac(__always_unused const struct ubifs_info *c, __always_unused void *buf,
-		       __always_unused int len, __always_unused int ofs_hmac)
+ubifs_node_insert_hmac(ubifs_unused const struct ubifs_info *c, ubifs_unused void *buf,
+		       ubifs_unused int len, ubifs_unused int ofs_hmac)
 {
 	// To be implemented
 	return 0;
 }
 
 static inline int
-ubifs_node_verify_hmac(__always_unused const struct ubifs_info *c,
-		       __always_unused const void *buf, __always_unused int len,
-		       __always_unused int ofs_hmac)
+ubifs_node_verify_hmac(ubifs_unused const struct ubifs_info *c,
+		       ubifs_unused const void *buf, ubifs_unused int len,
+		       ubifs_unused int ofs_hmac)
 {
 	// To be implemented
 	return 0;
@@ -1506,23 +1506,23 @@ ubifs_node_verify_hmac(__always_unused const struct ubifs_info *c,
  * authentication is enabled.
  */
 static inline int
-ubifs_auth_node_sz(__always_unused const struct ubifs_info *c)
+ubifs_auth_node_sz(ubifs_unused const struct ubifs_info *c)
 {
 	// To be implemented
 	return 0;
 }
 
 static inline bool
-ubifs_hmac_zero(__always_unused struct ubifs_info *c, __always_unused const u8 *hmac)
+ubifs_hmac_zero(ubifs_unused struct ubifs_info *c, ubifs_unused const u8 *hmac)
 {
 	// To be implemented
 	return true;
 }
 
 static inline int
-ubifs_shash_copy_state(__always_unused const struct ubifs_info *c,
-		       __always_unused struct shash_desc *src,
-		       __always_unused struct shash_desc *target)
+ubifs_shash_copy_state(ubifs_unused const struct ubifs_info *c,
+		       ubifs_unused struct shash_desc *src,
+		       ubifs_unused struct shash_desc *target)
 {
 	// To be implemented
 	return 0;
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
