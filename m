Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B86606A32F
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 09:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUQZiH7d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=G2+RFGV8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/EBtlAqw+B+vUgnzR3fiS6Bano1uPzwXRhGW6V5KP1w=; b=OUQZiH7d4Ol/ehFUoOvO8VZyNc
	DwUBLT0RFhBUeCjf8txJWT199tIN5c8guf/XEACCltGf/uQ0ZoK7kgx7vX2l6ZQWVKa+VPaSNqcjO
	uh+OuuAMHvLDTEGkP5kT82kZqlRkceGzBJ2N5GVJoSjcm7Gfn2V2SUMzw2vEj5IFlPUuSMX0nHWHG
	Y1xVUfkreeZ2x3A5EjHqgXqvTJzAxidXRuryHZUMNYjvyiKg+HSBLKwHbf45utzhubRYqRAThM6jG
	/TU+BX3sG2Ex+yGGMMhqepAs9h6GRB415RfwZ7nEvm7G/IkiH96PKt2m/4gLQDGwwauRm7SEza6l/
	zSuA+8Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUfO-00000001tvu-49UM;
	Fri, 18 Dec 2026 09:54:22 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUfA-00000001tsb-1heH
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 09:54:10 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f554371927so2107745ad.1
        for <linux-mtd@lists.infradead.org>; Fri, 18 Dec 2026 01:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587647; x=1798192447; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXgOfRGmwx9ZQTEVIg5tTg7VIP5MvGnzdcDWt8u89xA=;
        b=G2+RFGV8p+pQlYz2ElfIFHMA5H/p8JIcGQFaLB9ArKmdKUrgfszr5DhunsMZVF8fHA
         JVb8pPmJuX6D/cpDPKY5tt03qGIJtbr36//niyzKGD8zKUyKnWg+Rucg0mqUq9GU7OKt
         G7HWepEk5H5/sbsgfuECMdBiUg2Z70Ge6ItBjUfsIfunnbtjMCJkZ+lt3BW5BRttd3P1
         kaBgTcvlQ3oQ5AeL/Rku+4eg9cG4QCEKoq5OLYeqxFdufX/PBAsTV3qEFnthz79fWnLG
         j5yJ2gccLtH65qzTgYKCN0oGTG21qqxtTR5NRfSCg0Z/ez7h8Jlf+hpAfkfLzcX3wJ3w
         WuAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587647; x=1798192447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXgOfRGmwx9ZQTEVIg5tTg7VIP5MvGnzdcDWt8u89xA=;
        b=1xUM5VsB02q1sOPCOzxymYn0QniToLUesTBLcbh70BbS1+xh1lAcvLvPwIUOx7vCs9
         +nk9dMHPCdc0GoAo1N0YpFpZkzBTlPakRbo5beARX7DrLQMCd6ZE80ENz2XW7sKNYIr9
         m3i0/SOBAeiVpUvu6YAgoKDxOghV7MPQ9GpLCcwJf1kF3zlFCgBjyic36g1i4GeJh86V
         IEMi/6vhbpGY9LITJHDv+5WcDcPYuF0ASVVDz0hnIQcCl6saaZDAVXY8nCJV6kKFTS3i
         mHsNfSD8YSV0ZWKf+XhNgw5g0kjbdq45FInmFTXSZL39OK4r0P0rDbvvNLh/JeuTKPAC
         55+Q==
X-Forwarded-Encrypted: i=1; AL+hErEgyIG2imoFYTLQDM53+aOBAHP9WRUyFR1RIxiImCfd7+XfeuGJ0RZEi4FPw/bX58fsqg67MvzLfsU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEAoKAw0zA7PyxZLkPxE5UuBe6bqd1+dC1/UniCjExQpL0NYlOV
	61fNlxs6QvGzAGRD+rHUMKMOvcZTIGhJ6KEygexjwrLV9B68/Jfa5HgYsat7rhdygsE=
X-Gm-Gg: AZFdTZfHRi5URWdiUeib2e2b3+92+0n8atZYv3z5e3QwW599kNTaLgZWF+YMqECdSZ/
	F4FoMS4aqoCSOzePRN8JLQXJ32eLjWyzuk+HNCXCQQWtMj8su0yF3x1fuq9hoZN/k3VMEnGqME6
	wy/+LcTtF/RabnQJ2ogbPHgzorylrg59/1jlZatGobF6NMFR4XFISHiWhGvLYAkN7S5Vve0LBpE
	rF8EYy6sgskNyNEkq0tMi2rZ4rtkGECj1g2vc7wT6NyP/jEIW9/GrN/ZZ4VUdjOL7KlFdADwezb
	LkgYLYCIA/ntv/1aT5McMAe0vgooLX8koHTi/4sWT6GNluy49cADO2weIHOx4pt91U7/wKYfoIz
	w9ZgjtgSVnNxneWK/h6jVvAQ0YXEXs/trJ/lSuZg8dQvOR4y3jIBItnoUFlt7yxZJc6bTJMxhmV
	7YaUNmp84c0yfoEU/0IqzqdlC2YjvqNE0j0fvbBCgAgnjuJ9ib0vHmaQVa5a7Z+O1NjJsOXI/xz
	6Dt8xPpXTY6IF7rUFndYJ+POfhMVTE/MfYMEDcQyE6ncsIc1FbTiKoDhRHFt+U074g9TNazC/WB
	t/zfMEj1gf93KjrIR1hu29+r9xeKxvYdFuGQomYoJJoKcuh548Kcioq1Jzq6LGkBSfaGvbgXhQH
	CL1vS/wI0qYVUjwaPc6Kww8DO25cTjnak9uA=
X-Received: by 2002:a17:903:4b47:b0:2e3:643:279b with SMTP id d9443c01a7336-2f548cc4ce4mr34075855ad.31.1797587647243;
        Fri, 18 Dec 2026 01:54:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm27768795ad.74.2026.12.18.01.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mtd: spi-nor: release read lock and yield between read chunks
Date: Fri, 18 Dec 2026 09:54:06 +0000
Message-ID: <20261218095406.4156626-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015409_401153_D907510A 
X-CRM114-Status: GOOD (  14.98  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-23.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a controller splits a large read into smaller chunks (for example via
spi_controller_mem_ops.adjust_op_size() on a slow SPI-NOR bus),
spi_nor_read() currently holds spi_nor_prep_and_lock_rd() across the entire
while (len) loop. Concurrent flash callers waiting on nor->lock or
nor->rww.wait stay blocked until the whole read completes, and on
non-preemptible polling controllers no scheduling point occurs outside the
flash lock.

Move spi_nor_prep_and_lock_rd() and spi_nor_unlock_and_unprep_rd() inside
the while (len) loop and call cond_resched() outside the lock whenever more
chunks remain. Releasing the lock unconditionally between chunks avoids
depending on need_resched(), which waiting flash callers do not set and
which IRQ-exit preemption or sleeping SPI transfers clear before the loop
continues. For single-chunk reads (ret == len), the loop runs once with no
extra lock/unlock or cond_resched() call.

For RWW flashes, scoping each iteration to the remaining (from, len) range
also narrows the locked bank set as chunks complete and pairs every
spi_nor_prep_and_lock_rd() with its matching unlock.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: mtd/linux.git spi-nor/next (base-commit below; sending as
  RFC for early review ahead of the v7.5 merge window).
- Runtime testing: compile-tested only on spi-nor/next; not yet runtime-
  tested on mainline v7.4-rc7 or on RWW-capable flash. A non-RWW
  equivalent (using spi_nor_unlock_and_unprep() /
  spi_nor_lock_and_prep()) was runtime-tested on a downstream Linux 5.15
  SPI-NOR system.
- Build testing: compiled drivers/mtd/spi-nor/core.o on spi-nor/next
  with ARCH=i386 W=1 KCFLAGS="-Werror" COMPILE_TEST=y CONFIG_MTD_SPI_NOR=y
  under both CONFIG_PM=y and CONFIG_PM=n (0 warnings). Not compiled for
  ARCH=arm, ARCH=arm64, or ARCH=x86_64.
- Tool-assisted preparation: Gemini assisted in porting the downstream
  change, rebasing onto spi-nor/next, drafting the commit message, and
  running checkpatch.pl and the compile checks.

 drivers/mtd/spi-nor/core.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 91e140f4721a..05aad7176d13 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -19,6 +19,7 @@
 #include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/regulator/consumer.h>
+#include <linux/sched.h>
 #include <linux/sched/task_stack.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
@@ -2008,44 +2009,42 @@ static int spi_nor_read(struct mtd_info *mtd, loff_t from, size_t len,
 			size_t *retlen, u_char *buf)
 {
 	struct spi_nor *nor = mtd_to_spi_nor(mtd);
-	loff_t from_lock = from;
-	size_t len_lock = len;
 	ssize_t ret;
 
 	dev_dbg(nor->dev, "from 0x%08x, len %zd\n", (u32)from, len);
 
-	ret = spi_nor_prep_and_lock_rd(nor, from_lock, len_lock);
-	if (ret)
-		return ret;
-
 	while (len) {
 		loff_t addr = from;
 
+		ret = spi_nor_prep_and_lock_rd(nor, from, len);
+		if (ret)
+			return ret;
+
 		if (nor->read_proto == SNOR_PROTO_8_8_8_DTR)
 			ret = spi_nor_octal_dtr_read(nor, addr, len, buf);
 		else
 			ret = spi_nor_read_data(nor, addr, len, buf);
 
+		spi_nor_unlock_and_unprep_rd(nor, from, len);
+
 		if (ret == 0) {
 			/* We shouldn't see 0-length reads */
-			ret = -EIO;
-			goto read_err;
+			return -EIO;
 		}
 		if (ret < 0)
-			goto read_err;
+			return ret;
 
 		WARN_ON(ret > len);
 		*retlen += ret;
 		buf += ret;
 		from += ret;
 		len -= ret;
-	}
-	ret = 0;
 
-read_err:
-	spi_nor_unlock_and_unprep_rd(nor, from_lock, len_lock);
+		if (len)
+			cond_resched();
+	}
 
-	return ret;
+	return 0;
 }
 
 /*

base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
-- 
2.98.0.rc1.299.g237ac43ce3-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
