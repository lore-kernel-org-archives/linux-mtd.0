Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716F2606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 04:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smllxL8Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/hBwHIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eAds0QfwUs3m6IIsmJMr90gSB4XVoxZ9y1nKVQr+1fE=; b=smllxL8YRcUp0j4D9/bpgWsge7
	A30IqJZQofEDAgozLlUfmOape+F0zn5rDkGHy40Fqv8GUxiN1eV9NlIHbRTmuTDXJb/aTwwuDcEdS
	MDeTbCYly8POMpWwu5hPkhn1Shas0wQBbBDbFC1/LYft+xojBBmmBqArVtstXt1bxRIzgDdxZB8f6
	rTMLI1K7J4+rhvwYsy2TLkHYASkDsuOITBi4eOs4/PnHaFugsYlHOY77VtiRouYg061lmRyKL5P2g
	RhwOz9946cLqsHLRHV4eWUS4V3FX5EKqVRwp+Bmc3kqDGSgBllT3ZV0IAs+fo6bvFL0ePu8YaLb2h
	r2Re0wzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9Un-0000000AqLW-0aOf;
	Wed, 09 Dec 2026 04:41:37 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UK-0000000AqFT-29Yu
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 04:41:21 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-6df5e315bd1so468366eaf.2
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 20:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791267; x=1797396067; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWpj95dZPHhPvS4Wzl9KPf+KsScatzGKQhjcYdd5zMM=;
        b=Z/hBwHIv+s+mul/4i/YBUKB2nftJD6+bWy0hJpGXsZL6eXEcdH3JHAfOa0+yx0SVF5
         zbxWy0YHNYar27LMelkDjmb4auq8f/VcOrjmSFzIsn/3rructFStZNZNY5pytBAirdkX
         6xLgUMPUP4cCZDoC9LpWKOPHOGdf6YsTn6piApxxr8wWrhXyC+GqWpPJzxw0jiCHRht7
         nfq52ox4HriBQgebev4sjBo79axYi/7zXy0iqZDMoLv2Bikib2GhsAv7r/0e6xSI8frp
         j/FCws1CrMwavMuk4ACCBqvo8kgl/lX4XlHlJnelwVYYSqUvUji71o4cZxZtA3ktsdS2
         5TGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791267; x=1797396067;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SWpj95dZPHhPvS4Wzl9KPf+KsScatzGKQhjcYdd5zMM=;
        b=GtYp4ulKUkEIIjQU5d9/KTSmgEJOzXutaQmrIwbRIorGQP2Vxi1I1vrHnCqi1MbrK9
         /j3NVsSpFe+xGlNftba+rlckSdFH/0rWRBJeGetM81pGPACf/CBqzGInP+GOq6yKoVjL
         sJxUgN+GESbO6S2biujUH3X4jVtLE6xqB0J8zCcVEf2NPmFH7XOiv4X44MD0WN0RMEvq
         qCoFCFvPtmmTRxNrCTkcj26vv4aIMcvElyIa8yJXgG5pSoq/Ht/AmC3YbXOSAKxB3k0W
         H/IWLQHFDOaaLLUB95M4wRgVPrCHX5tiop8sJEeVjarLrme9T0RwJ3/GRbc8VqfBGwVq
         Y3hw==
X-Forwarded-Encrypted: i=1; AL+hErETTRZvT8obUbZqiQsosv8WBQbe7+MAcxZuNqxDJH6aftf10J0wk/OvrelBJPE8ivO8+hxbQBsWW1o=@lists.infradead.org
X-Gm-Message-State: APuU4Z8meWSBfiFX+2ydRt7OMqQyEHm1xlpSyyPjnbF3Q6Im4/7vaMgb
	vg7OayToBK10C2wTrLVyhGJtR/yuIh8GGRYaSJmUdRLA2A+kkx/G1/ke3ncImNvI
X-Gm-Gg: AZFdTZd6Cgfuyk4obvHyKkOfm9Nrl+rXDSKtlyJ/gzTK9mCGYYP0jJ+oxRJRalWzDZ7
	TjvCavDquWaAtM+NBGsJiG4UEaqZ4kk7flyZXIuJqdN8Z9ZPQ6kOOUp7KoA9OxOO5afXVMuEXEF
	ATQOMq60ZBgLLpc3376VC6x8aNIjG6eoXb9eCKkT1UK1MnIScJ+ApkoPb8zf1pjlXqXFBWik7Ia
	b9TUOu/RBjFEpaYlpAKgRXNrYtDKFhx8PVBOWJ+d39W+cydMIBcS3sybHuS4zeeOnqPlvKPUb+u
	QHPXwSHm/DxaLl1f9fBfoQ//SMujC8HkoLLsz/JCH/pVNI7D0w80YIwwyCL2j5+9BdIbV1knsj9
	qsKoh4vNvFe1q7Sz18JZfLBakAfZ6/8bW3mG4aB+NkWEIRkMoid5fEelABAZ/SK7N6ZMUkTWCrn
	jLTyPskw4lBHdtEAXJBJspWtVAsv8Whw3mgYL9GwFnUYVa873NVvoKz0TCNRzPzUCBXwNc+SOmu
	tGE3rmxXnRITLYEV1XCK3Zgor0Dae8UYsmkMqwReutrO+fpsHVeMFURYHYaCHZ/8+Avl1pEjHJi
	xZfEAU2BRz2U+Tpm8oVh3JKcLUXFpM893fjL0HWUA/bKPyeI0d/6VIpKuICXqlLOncPlYZvbNao
	SR2Y+cxs90QQZlGS8Q2W7FF4d0oFmVYkZSRJiE++cAZ0ScLnIMBAGVSKz9zD3iHz/lFi1NHlK3m
	2S2nJIWa+etDX5c9GMsiWktUPn7Kl1hdyNG+54jHKz8cRrT2jEjuhVbmI=
X-Received: by 2002:a05:6820:a65e:20b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71c29a1cdb1mr819978eaf.41.1796791267294;
        Tue, 08 Dec 2026 20:41:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/3] mtd: serialize dynamic partition registration with
 removal
Date: Tue, 08 Dec 2026 21:40:58 -0700
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOyW7EIAwG4FcZcS4tJktDT32PqgcWZ+JqsgiYq
 NUo716TuUQ9TSWQ+A3+8E0kjIRJvJ1uIuJKieaJQ/10En6w0xklBc5CK90CqE6mqxspyzEHudi
 YKXODXK7uQt7u5xVk3Wrj0NThFVvB0hKxp+/9l4/Pe2bmC30udHnhbELpop38UEqsv5R97+L7g
 VKe488+5grF+d9EvEB61/daOagawPfzaOny7OdRlIlWfTC1eszUbHbKdD6gAtPCX7M6muYxs2L
 ThqBCaJre+e5obtv2C5xyFTGwAQAA
X-Change-ID: 20261108-submit-mtd-partition-publication-v1-4629be94d7e6
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_204114_222085_687C11E3 
X-CRM114-Status: GOOD (  12.79  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A BLKPG partition update that runs while the flash driver is being
removed can leave a new partition registered after the driver frees the
master, or removal can free the partition while the ioctl is still
adding its sysfs files. Patch 1 accepts BLKPG updates only after
mtd_device_parse_register() has succeeded and until
mtd_device_unregister() starts. It does not depend on the other two
patches.

Virtual concat devices are registered without going through
mtd_device_parse_register(), so their partition list and locks are never
initialized, and every ioctl on them locks an uninitialized chrdev_lock.
Patch 2 moves that initialization into mtd_init_master() without
functional change, and patch 3 calls it for virtual concat devices.

Patch 3 conflicts with Yuqiang Sun's pending rework of
mtd_virt_concat_create_join() [1]. On top of that rework, the
mtd_init_master() call goes right before add_mtd_device(mtd).

[1] https://lore.kernel.org/r/20261103143953.69642-1-izaiahsun@gmail.com

---
Changes in v4:
- Split into three patches, with the BLKPG fix first
- Check the gate in the BLKPG ioctl, which already holds chrdev_lock,
  rather than in locked variants of mtd_add_partition() and
  mtd_del_partition()
- Keep add_mtd_device() and del_mtd_device() as they are. Initialize
  virtual concat devices with the new mtd_init_master() instead, and
  keep BLKPG disabled on them
- Leave plat-ram registration unchanged
- Shorten the commit message of the BLKPG fix
- Link to v3: https://patch.msgid.link/20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com

Changes in v3:
- Use chrdev_lock to serialize BLKPG and direct partition updates with
  unregister. Keep the existing partition-list lock scopes.
- Open dynamic updates only after registration succeeds, including on
  masters exposed before parsing. Preserve the locks on a second call.
- Handle the virtual concat master's direct registration and teardown
  through the shared MTD publication paths.
- Link to v2: https://patch.msgid.link/20261120-submit-mtd-partition-publication-v1-v2-1-8098cde01961@gmail.com

Changes in v2:
- Use mutex guards to keep publication and teardown lock scopes explicit.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-partition-publication-v1-v1-1-cbff20b1351e@gmail.com

---
James Hilliard (3):
      mtd: serialize dynamic partition registration with removal
      mtd: core: initialize master partition state in a helper
      mtd: virt_concat: initialize the master state of the concatenated device

 drivers/mtd/mtd_virt_concat.c |  1 +
 drivers/mtd/mtdchar.c         |  5 +++++
 drivers/mtd/mtdcore.c         | 20 ++++++++++++++++++++
 drivers/mtd/mtdcore.h         |  1 +
 include/linux/mtd/mtd.h       |  4 ++++
 5 files changed, 31 insertions(+)
---
base-commit: 14b6830335eb6d70dec7a235094d66c22d38eb07
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/fixes
change-id: 20261108-submit-mtd-partition-publication-v1-4629be94d7e6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
