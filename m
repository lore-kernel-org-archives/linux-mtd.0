Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4399606A336
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ui745nGf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L80syOvN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U4ovIvaj/yYo/yI7r2HXrx+D2Zt6Z6VQq2OSTeorxc8=; b=Ui745nGfTmvVt6cUvOfFBxez6u
	VBrUMcS5+/02xOUHA38Ytepq4oeLqV8fF6Sha/kN+RFIaDZ8ATULrhL+ExM+mQhVIGdimddLpuxZt
	xsZXUlOn0O7VJFFCeRLlmtaf+22xxt96idoZ3NrbYHqurNdB6njBtUDoeN1Fll0xNpV5QD5iMubxj
	4YJ1LaBj3oa/o4GCE9fQD28lKJjhZwIsByH7S2BR+LNAUhI+KGuQ24DBU2k7RMh4zCoC0+4wBCafk
	d2akgULNiBQYWIj2dgG6hriYuHFvSBm3c0boqqiR/zShKP3BdS8f0fjhGxzcm2jRQZAR0BY4uLxN6
	QPmRcYJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcH-00000004Qyd-0OTi;
	Mon, 07 Dec 2026 02:38:13 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcE-00000004Qwe-15YG
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:11 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f05b465cd1so19020795ad.3
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 18:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611088; x=1797215888; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpLNIOfwu1r/EyeUsOCCua5fCxevhgEoxUaZ7RsqjG8=;
        b=L80syOvNYgMzl75+J+GqmjSB/imtNs9qYAuWhN0xxQHrVMgVJNsKiX8vOp97XrMeyo
         8Nxds4RX92WndfxfrQG872dWUP2ZaGnJYiecS0wyT7nuRin19p5uCfzt4ubOpplFhNFi
         BoGju6HZwtPYRXmu1yddMscMEmn0wnrRi2u1M2k0f/9WsTT3Z1keixBr6EukKUb4ZOFS
         lOFR11gFaj4uMI3LClufTSDC2l+JR1uug66pqm3i0BX3AQ3/J62XmY8GOAdkkcCkYxLE
         STPxpkpLccUDjt0UJefuf/QZXqYTp4/NUrytTnR/IPLnISrUI1wSKObtnQ81TrlwJdqC
         FKFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611088; x=1797215888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpLNIOfwu1r/EyeUsOCCua5fCxevhgEoxUaZ7RsqjG8=;
        b=i852MiGX4bJ10kvQgcOxfQY7GanuvInHr33en4FkQsqbWk/p9J8JMqFHj7jGmmY3cy
         8KVJpH/dnf4YTXLII2AvAgPSIfUgFBfKGyycQwsDCv1dh/QhE41vuojZ0izspQqTiA82
         5B9Bh6vtOeloApus51Hb1N0SRezbXGpZXOVN1LyI+7JEVozB4WsU/2VUIPjLk28kzId+
         L8KJVv7cHk1LYM5zsO2pygh1HSsaNe5MjmM48Tet1lI6kM4QIo0LhqmJOKtpRRTem90Q
         bBjq64kyyDnE1PT9iyFifH82ETRGgYMHvFgtY1OJO8JDfBQfXBrMqrub366whu+iBq+D
         vRgw==
X-Forwarded-Encrypted: i=1; AL+hErEQ5o6naf9Rt5Il9Pv2bzSklvWZOHUyIN6vg5JJuMH2nmKRhujtQ9cEmGOPp5Uj9PJY9MixKruWLVg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYAxwF+OBB4H4gnmVZtiUrPXdsJNdglob3WMOVQRUCglYXi7K+
	OH4LsvG56lpcZcMhP5SwPr4saasUIOEY6oUN9Ij85Xbgfw/jXbN3bIBs
X-Gm-Gg: AZFdTZenSiCMYZ1mXxoh1zdGIHNNYsaOYUlVhZervkzD9RGJ/RU+2C+mY92RoaDZO5u
	jCsUHYLXWpcRgL8sCjmLi4rYgDG7m2r5Gt9fOAPAA9i5M1QfI6CAoZol6IER4H6ABK1KK7hFbeP
	oKIkEuEpmp47kOqWK5VtrN5DP1zW90Ze9Ecjn5AfYtQ6256libPTRkAtiHgrysMNn7qXD89rzaT
	4lIBWFVWNInEdQBvCb5OSf5mKTk2cw+vkwLDuy3TgarGki8KZiFC3RRtot+Nr8nhMee/LpstANW
	IXDSeyBDZyhE3SzuOMRo8rY5UYjWxQ2SpKwPmIsHIy2oOloYRanSxWUubab5t6R+EGi60Qoir4v
	cShqg7eFTxgF1EX8qNp336KH8SVrnS9KWZNKH4bCUUNgb0ks4ItMS/XIoOzS3KVgra5LTqO1hUJ
	8H61NHxEEHG+UpG3lNmaKF5rJsUkO9kSnkB7CNvhnVeHNsgkMPTsq3gHbqo9x/dqBbcJ689qdK4
	6sMyoG2bPXID+lBaOeIHFnKLT7n3r2oZK5d12GcIdFV2QA3BxW4qaUrcYtmrNnWq4vigr7s1618
	lAzeEP/0V34W2pGDxG9oXXZj41OcLy6GjA==
X-Received: by 2002:a17:90b:134f:b0:3b4:2eb:d9cf with SMTP id 98e67ed59e1d1-3b5e063da1emr7652326a91.19.1796611088144;
        Sun, 06 Dec 2026 18:38:08 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:07 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 0/4] mtdchar: per-device bounce buffer policy
Date: Mon,  7 Dec 2026 10:37:57 +0800
Message-Id: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183810_314198_2F2E66EA 
X-CRM114-Status: GOOD (  13.13  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements a per-device bounce buffer allocation policy:
low-level drivers decide whether they may receive non-linear-map
buffers, and a helper applies the allocation policy accordingly.
The design follows the discussion with Miquel [1][2], and the
previous revision of this series is at [3].

Patch 1 introduces mtd->allows_vmalloc_bufs (defaults to false,
partitions inherit it from their master) and mtd_alloc_buf()/
mtd_free_buf().  By default buffers come from mtd_kmalloc_up_to(),
which shrinks the size under fragmentation.  Drivers that can
handle non-linear-map buffers may set the flag to get
kvmalloc()'s vmalloc fallback instead, so a large read()/write()
no longer degrades into many small mtd_read()/mtd_write() calls.

Patch 2 fixes a pre-existing bug found while re-reviewing v3:
the bounce buffer size is taken from the unclamped count, so a
read() near the end of a device allocates far more than the
actual transfer.

Patch 3 converts mtdchar_read()/mtdchar_write() to the helper.

Patch 4 is the first user: rpc-if copies data with the CPU
(memcpy_fromio), so vmalloc'd buffers are safe to hand over;
am654-hbmc, whose DMA fast path a vmalloc'd buffer would
bypass, keeps the default behaviour.  This conversion is
compile-tested only.

Changes in v5 (from the sashiko-bot review of v4):
- Add __GFP_NOWARN to the kvmalloc() call so an expected
  -ENOMEM does not splatter the log.
- Route !CONFIG_MMU systems through mtd_kmalloc_up_to():
  without an MMU the vmalloc fallback is just another
  contiguous allocation, so the opt-in would only lose the
  shrinking backoff there.
- Drop the KMALLOC_MAX_SIZE clamp: it silently shrank large
  requests, contradicting the no-degradation contract, and
  scaled up to 512 MiB on 64 KiB page systems.  Requests are
  already bounded by what the device has left, and kvmalloc()
  refuses crazy sizes on its own.
- Correct the Fixes tag of the clamp patch (the bug dates
  back to 3e45cf5e85a4, not to 2.6.12) and drop the inaccurate
  vmalloc space mention from its commit message.
- Fix the kernel-doc "Return:" section marker.

Changes in v4:
- Add __GFP_NORETRY to the kvmalloc() call to avoid the OOM
  killer.
- Fix the unclamped bounce buffer size as a separate patch.
- Restrict the hyperbus opt-in to rpc-if only, instead of opting
  in both controllers from the core.
- Drop the onenand samsung opt-in (its DMA path only serves
  aligned, single-page accesses, so a vmalloc'd buffer would
  hurt performance for unaligned transfers).
- Re-run the platform tests on v4: the opt-in still delivers
  the full-size transfer in one piece under heavy
  fragmentation, matching the v3 numbers.

[1] https://lore.kernel.org/linux-mtd/875wxtf8uy.fsf@bootlin.com/
[2] https://lore.kernel.org/linux-mtd/87ecbyk5wo.fsf@bootlin.com/
[3] https://lore.kernel.org/linux-mtd/20261204091640.444442-1-leeonion.muyu@gmail.com/

Ping Li (4):
  mtd: core: add per-device bounce buffer allocation helper
  mtd: mtdchar: clamp bounce buffer size to the remaining transfer
  mtd: mtdchar: use mtd_alloc_buf() for the read/write bounce buffers
  mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers

 drivers/mtd/hyperbus/hyperbus-core.c |  1 +
 drivers/mtd/hyperbus/rpc-if.c        |  1 +
 drivers/mtd/mtdchar.c                | 30 +++++++++---------
 drivers/mtd/mtdcore.c               | 47 ++++++++++++++++++++++++++++
 drivers/mtd/mtdpart.c               |  1 +
 include/linux/mtd/hyperbus.h         |  2 ++
 include/linux/mtd/mtd.h              |  9 ++++++
 7 files changed, 77 insertions(+), 14 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
