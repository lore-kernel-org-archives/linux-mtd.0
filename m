Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F349606A69E
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 00:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zHMdR5Cr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUAQ6dvb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LuPQ/Tjeyz/8EXLCynbTTx+AGDo02xLkAOwySF+aq3Y=; b=zHMdR5CrWU/J1SQumSxYzavGfp
	MvdcROP4EUQqEF/5b+fVGb9iEVIkNhRG7tsZRivDRUjkbyZzAKYz+L3w7n7VO13G18BqWQGGDHUrC
	6hiPER4Pc0Qd37Sk4KwnJPeVjj/4ypHutq0uZt4L9gBHPuhOOTeav0XTvZpirkjFVWd7mPQGn0FXL
	anP3MiPac68eW4dixOZqQGlBHuuRM/2zQi9T4AaS6wbevSF5h0YNxkK8XTsg8zZ5Wpo0pvYkZyiEC
	kRIMkq4TQthgCTRtzUGdpf45ERlXkxcJXubzy1OwmnA4WURZMKO1WqyPpR6IO3nPRFfF2XsmgpzqW
	zInnqdRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDi-0000000ByIg-2w35;
	Wed, 16 Dec 2026 00:50:14 +0000
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDe-0000000ByGe-0Sn4
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 00:50:11 +0000
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-4877837890fso773955fac.2
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 16:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382209; x=1797987009; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
        b=LUAQ6dvb6V6nHLeBFwadJyZb3kptt63VYUd2sLyYOd6gJXGvTEc2MHmE2csWerLpja
         Nbto/sKqc+BLNSyIPWovalb75XpOp8w1SIy30GVQ2ka1P8lr1/2JXSR3JwOB4OhSAc4D
         BgzhcrGM4/dVXVURLr4QiAJJLpB01Ozr0I2Fdeh1rfwImKZcLbaAWwPgIpiBZ1YuOLie
         rFV7YfKV8YgzqX4S+Q0MfAReFZKiMHCTmtgiap7GqrguaenQAcPxjNfok4TS8u9Wo6AS
         ibWUJpZR5ST1mmZXxvDpUrKefH+Z5evCJO4bf5Dj5a4of9oJ4RXAQJdbAhknVNWhHdT3
         3RUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382209; x=1797987009;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
        b=yfrLCW/VI2x68pqa/iOc1fMzm82GTykvwPBzDq8sdB3XPWrPkzduQ7OqCl9/2oJ88O
         +yLHDGHzGLEwiN7uvlXeCz8tpWhT/7UGwsIMOBSTN8kw8R1JZi03qVsQN+ZMUKp92fYE
         5Oe/I/5s2YpIwlYxA6mS5uXNqVWornEK2mOMd/rmm+3my5dc3wJ6yHkNdJD2O12u9SDh
         wbPDGBOgUr0QLqIl+m3TK6kp9DyfMNAUIqBRmX/KfJzU51IYUXj+c5e52ad5+o+j812V
         3DJstmdi5N1Y9mSF7tWCMbvfd/3+mN56UL0g/UD3sSjnNDzNqteBjtDhdvxzJzSo+uQF
         LHnQ==
X-Forwarded-Encrypted: i=1; AL+hErHUunLLPIEY9P0W0DhIQeM5Y5goWzGFAqtjVHPL0Yn1xpF217d9Mum4DDkUc+pSD62h7IA4hxsK1sg=@lists.infradead.org
X-Gm-Message-State: AB4q+uG3xlAwifatdo5Ryc2ZqasJRdqVhSAazMvXAA6glgAlTQo3XlbG
	WYne/gNkLlveNC9lLn4539VOs+w7C/IVR8b1edfNOikK/ks6YVmWlmYD
X-Gm-Gg: AZFdTZcLvwtEMFvG4paeI8aa8G6M/VFSZuNuNRCXn+g+yILFSIj8WlU9T+psQokP+er
	bCYiQiT0nbzIV89lSqwTzPjYOEqBAZwHAm1slllmMyaBEZQLTtT9efWdvRiarlLWUNiPMwP5jPT
	uZHeHjHfMTpqvlgiqG3tmVd9WlfyIw6qwM4ofBVJ/Jmh5IzSmfTYVoECOVEvECqU6ZarkV4L3zO
	/2eypKoaoXVSQ9J1dQBCqtZRAYv5iaTEMU596l2+sHZnYEmWr386VxQOqQqHM2P+ArlYebbXf3d
	DXoF5pyM3gVCTYY1PYmCaFUAQyCsq1hF5Z9q8I6/btI8qdCuTqbFIpS+XjuhlXEoU3rv0NHRwzT
	f+GKih5vmsRJjehHrMAXXseoI9SwkoW+4OwGS9X3+spalGVIV/wKGKFvTeku5eTxazV47tpqM6j
	qNK7zZPlqOZ5pUwLctBO+8SUc8vie4KD6vBFDeXXrwEnyqs9nwHLB7mqtzqrxJGceijzuxGG1Gq
	qsXNFyJXtPd/XPZx13nRmZCwkH29UjyX218DvqVJtZGp6QUjXnnhZUSLrxbhHPhihwas+p8TYtH
	m7BrMZX7h1UGsBoiSjFz7MPykQPMZkiVkKGKJnFwgvKJLr9ftQ/MQVGX+EBnDBJl8bGxt1aXXxb
	cUbm+SxUgb/DBjAa41Tonjt+WVvXkDKYOPVnMhRwD437tAFIzlq+shQHcaSt+tx5lV1No4Nt/my
	Vz/JcV+W0txK70Uj4eZMVWOQDUzkVpXNzD1PdEJk5uD4B/eSsAJEZLNXtSxrjPAOaNG4fxpFnkP
	vEglriTZxlb/XBjIqDYjm0iQg==
X-Received: by 2002:a05:6870:1430:b0:4ad:95cd:49c9 with SMTP id 586e51a60fabf-508c41e9c73mr1496908fac.25.1797382209056;
        Tue, 15 Dec 2026 16:50:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/6] nvmem: disconnect layout cells on unbind
Date: Tue, 15 Dec 2026 17:50:01 -0700
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRyW7DIBAG4FexOJeY3cup71H1YGBIaL2kQKxUV
 d692KlUK724EpcRo29+hi8UIXiIqC2+UIDZRz+NuaieCmRO3XgE7G2uESNMUUorHC968AmP8wA
 DPodp9hYC7r2D5AfAM8VOM80tbZgzHcrOOYDz13XGy+u9zsgbmLTAPx0BPi55eLq3Id1FwCkAt
 MUppXNsy/Lo0+Edwgj9YQrH8nzRZTRD2fvxci3vF0tPGYMffbnmO+S6cFPAI1zTMmhlzTTkF7S
 F4pqpupNCV0wJTrSivFPUWSprZmvNCFgH3KIl9MnHNIXPdU8zXTP+YyX5EMyN01bUNWVaPh+Hz
 veHHGXVZ7YVmz0iy2KdN8zBSEdr8yjyjcjIHpFnUTKuKFGSCcIeRfErMrLr1SKLTeUq6VwHoOy
 jKDci3ZVRZlEZR7iwlXD8zx7VVhR7RLWINn++cKapqNuKt9vtG4VkkbIhAwAA
X-Change-ID: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_165010_196538_6D786B11 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A layout can be unbound while a consumer still holds one of its cells.
Remove the layout's cells from lookup and drain accesses before its
callbacks go away. Existing handles then return -ENODEV, provider cells
remain accessible, and the layout can bind again.

Patch 1 drains provider I/O if registration fails after the device is
published. It can be applied independently. Patches 2-5 track cell
ownership and lifetime so the core can remove just the layout's cells
on unbind or probe failure. Patch 6 relies on that cleanup to propagate
cell registration errors from the U-Boot environment parser.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Rebase on nvmem/for-next, which no longer needs Sasha's build fix.
- Drop the sysfs read bounds fix, now covered by 2bdbc3500fe9.
- Recheck the provider for lookup-table cells and defer missing cells
  while initial registration is incomplete.
- Link to v6: https://patch.msgid.link/20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com

Changes in v6:
- Defer OF cell lookup if the provider disconnects between matching
  the provider and looking up the cell.
- Document the layout helper's node reference ownership and context.
- Pack the cell reference count and disconnect flag into existing
  padding on 64-bit systems.
- Link to v5: https://patch.msgid.link/20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com

Changes in v5:
- Remove layout cells without another SRCU grace period once the
  provider's disconnection has drained all readers.
- Remove nvmem_add_cells_from_dt(), whose only external user now calls
  the layout helper, and a redundant forward declaration.
- Link to v4: https://patch.msgid.link/20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com

Changes in v4:
- Rebase on nvmem/for-next and drop the four applied provider fixes.
- Build the per-cell sysfs files on Bartosz's devres removal [0]; each
  cell now owns its attribute instead of the provider's arrays.
- Depend on Sasha's removal of the leftover kfree(ops) [1], which
  nvmem/for-next needs to build.
- Put the independent registration fix first and mark fixes for stable.
- Remove only the layout's files on unbind or failed probe; keep provider
  files in place. Propagate U-Boot environment parser errors after adding
  partial-probe cleanup.
- Bound sysfs reads before publishing late provider cells. Leave the
  explicit module-owner override with its MTD consumer.
- Link to v3: https://patch.msgid.link/20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com

[0] https://lore.kernel.org/all/20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com/
[1] https://lore.kernel.org/all/20261203003428.2867091-1-sashal@kernel.org/

Changes in v3:
- Correct the Fixes tag in patch 4 to point to the commit that
  disconnected provider writes but kept the write-protect GPIO held.
- Link to v2: https://patch.msgid.link/20261119-submit-nvmem-provider-lifetime-v1-v2-0-8fca3ec5f18c@gmail.com

Changes in v2:
- Use one SRCU read-side section per register or cell access, including
  keepout traversal, partial-byte writes and cell post-processing.
- Use device_set_of_node_from_dev() when inheriting the provider's OF
  node, following Bartosz's review.
- Use an SRCU notifier chain so listeners can register another provider
  while a cell notification is in progress.
- Check cell publication against disconnection under the list lock and
  drain cell-add notifications before reporting provider removal.
- Simplify error unwinding in sysfs cell creation and layout registration.
- Link to v1: https://patch.msgid.link/20261117-submit-nvmem-provider-lifetime-v1-v1-0-3cfbd48812b5@gmail.com

---
James Hilliard (6):
      nvmem: disconnect published devices before registration rollback
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 397 ++++++++++++++++++++++-------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 298 insertions(+), 177 deletions(-)
---
base-commit: 63b268a54b726430b613a61fd1582d8b20edfe3d
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
