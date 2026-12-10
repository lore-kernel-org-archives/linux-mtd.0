Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DDC606A68A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sH4Yd9/W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PesaoR3X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kDNLfoRTTIqwI0EXYJDpSWNPwPRVV3Oodfo0dVlOmYI=; b=sH4Yd9/WHPQhMrr7Zy2A8jmqUH
	5hXcbKWYljQz8fWit5Avso51spvtaGUIau+oNje2kZlHbiRr/tGVhmrzTVkq6QiGkbpNbxoJJrNnk
	h/uimihQpE2SKbuOMiydDMPWK5wM2bLH5N2ljV8whG1kMDrAGtk9VD+1dFEfr83njm7PLxEmLd+4u
	Zrg+tGFghHo9C3P90vhdUzkJxj4RmrOCyJIyToMYnebNEJ6hWe+nAc3afMIj8Ciw58Td8eKytDlEv
	X1MP3aTtUC9u6wCy8vEpk8ZeSm4zm6pJ6vR0ZDFWElvJ+oaqMU58OYxGCewjDpgHSTkHDXUYydQ3L
	vfEUzjLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX0-0000000EaXV-1u6x;
	Thu, 10 Dec 2026 10:37:46 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbWx-0000000EaVU-0WhA
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:44 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-6d68de53053so1480020eaf.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899062; x=1797503862; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
        b=PesaoR3XgPWzHqTROJ1Us3NQja0pg0BkjC+eehLvJlOHB9mJdJF9C7mJGYc112jllP
         GqOAUH714I1V7A3WbfrGvDedPeZmeTL6ckoC/6bLur0NA16WkcDDN8hrXaQWcM3nPN1P
         RBzGr50MQb5r2RWUPhQgabEEXqcp0ghO0upnLwhxSfxrXf/jkd22N8xGDT/YbRMdA8xD
         prIhxpLpcaFuXSKO7Sc/O7HHgmTbZNOVo76sQKlzE/YeoaqNt3e3OpVC0INcotfd7pEw
         NiLEJ0zNNt+MpALIFEp2rfJQCmAWonOXlbCwzATI5/6jq5wfD/94MBT7sV4EV5IYLsjA
         bJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899062; x=1797503862;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
        b=Seh+D0YItLm7LKRmsjc6gZDzmovbaCGvWKVT9rl0VFkA+pHunf/LNI+gH0LPHBJO5m
         NMFGbP7bxfIavYDn5+XxI4u8U+RRClANfZRB1YKxERlrQjo9pdNdgXupdXdsc4QcJUc9
         n7lDffpcupVjRrbYs8ifJntMuHIre0NO1Zp224D/N/ALXS0hGNyQXKbcs/LDMt0wXzFc
         5KItCEd60pwkqImJ6JdbLuSVnON/TrslCv69gymBgNIV1kghENSImGva3j39mBpI4gGI
         kAh6DMsYdaV0vyVGf5X6h0cXmquEwp3GGnaPRDXmiu9UMmWFyukY+esPqBbUfYwkfa8B
         dyVw==
X-Forwarded-Encrypted: i=1; AL+hErHMV01w93yU8b12Mt5sfT0KiJT0EW4Tu4W3+EZCKc2loDYFbcrMFhZpCzfK7dAqNHWeJK4nde6XwNA=@lists.infradead.org
X-Gm-Message-State: APuU4Z9AnJiXYha/6Pr+dFFET+GQtbQec4wuEo4yPZUakTyVDXJD7JtQ
	/YRmHo6sZicNnkori7+n1RTWfJM6Vlk6dqoK126jNFJ2ZCFSz9Au05+0
X-Gm-Gg: AZFdTZexaA27SrwKJ/RJ7FK0Q5HD1BSBO2L2ImmpNsr3jeINX3rEj8Jli1+Znz7z4Kw
	yYFqjSLnUpjP502eqhLPxRowcYjDacbDtA341oexT3SJA0/UbYXbJw5CcDWzekeecpgh1OGXDI3
	jkM1KtD6EsoaI8qB8njFbUdumkfozZ/Vl6P1e8sn9p+IvUI2WaWMYrM4KugshxVQjFRa0yPFCOJ
	mbyhbos4YaJbMdNZRgm7++feiHZ7zaijYG8GOLT8PNwU07wDsqcjJkLLQq+C6DgdS5Dfo8TDNf7
	Nq2UnM5o2l7+6I8SFO3gwA7v7fT7L5ziQW6RbS6Emcm12817SYXke5Z95CrGO0r9kX3nmSVnzIe
	RW76c5JINiULobOzKTNjzoNqWsr+DpYPZ+rI1EEaG+dUA0ozbrkd8tFuwn+jaBkoO07yGnmzXzH
	uodYwW6A4U31tW3B6PuAUQDvVeJyyi/ikjP+YF5E/RSQoeXo/GrHwGac0eaYmkYPlV6LYPbACbY
	PeIO9AMYImn7q/W4aT5XrVJBa15GBhTaQkdHNAx5gJetKstEdlGpxO/t49ktUKOPRQj0UuMRTFW
	0gskxYt2FQzowhQLpnSu1SowHFZ3/+08XB2NYE9PzJCiiB945GFKqzqSVv/RHiG2sggvCVmodlN
	WKukNwLqv5zWB4rA1LoJfSwR/wWA7KYNrC0DLY4/DGZGCWnvdSsklF1V1vbeQMZZGUJOLFRUlrM
	AKXfPeK+iXUGDNjhvEaE//j6Xkt8InCeytD3UMJ1tZyScyrSnG+fv3EGkWIdUJKEudWkwBDgWv2
	0tTP+ODj8VjSSS+fCG/CHE+
X-Received: by 2002:a05:6820:161f:b0:70d:9063:1ff3 with SMTP id 006d021491bc7-71c2928d7eamr4378071eaf.0.1796899062029;
        Thu, 10 Dec 2026 02:37:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/7] nvmem: disconnect layout cells on unbind
Date: Thu, 10 Dec 2026 03:37:34 -0700
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRy27DIBREf8ViXWxefqqq8h9VF4AvDq1fBWyli
 vLvxU6lRFmlEpsRlzMzlzPy4Cx41CRn5GC13k5jFPlLgvRRjh1g20aNGGEFpbTEflGDDXhcBxj
 w7KbVtuBwbw0EOwBeKTaKKd7SmhktUeTMDow97R7vH1cdIZ+gwwb+m3DwvUTzcB1DSnrAwQE0y
 TGE2TdZ1tmQfoEboU8n12XzojKvh6y343LKrhfbTOadHW2250ujTszk8AinsBkN4L3cOzXJ616
 JEU4IF6xKWVWUpKaYYi/9UfaHm9nb9naPpKchtm8SLoXmUoIyIIjWVVvktFSlqGtGSFEZWcq6r
 SVBW+Gj9WFyP/uOV7r3+8c64yGYa6NaUVWUqfzQDdL2aYyy01d2T6yfIbJIrOLvcNC5oZV+JPI
 7IiPPEHkk5owXlBQ5E4Q9EsWNyMhTrUUk1qUpc2MkQNHeEy+Xyy96HhgcuQIAAA==
X-Change-ID: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023743_178172_CA5CD84B 
X-CRM114-Status: GOOD (  10.40  )
X-Spam-Score: -1.9 (-)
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

The first two fixes can be picked independently: one drains provider I/O
on registration failure, and the other bounds sysfs reads to the cell
length. The later patches handle cells retained across layout unbind,
keep provider cell files available, and retire cells published by a
failed layout probe. The U-Boot environment parser can then propagate a
cell registration error safely.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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
James Hilliard (7):
      nvmem: disconnect published devices before registration rollback
      nvmem: core: bound sysfs reads to the cell contents
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 366 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 274 insertions(+), 170 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
