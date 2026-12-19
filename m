Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7913A606A68B
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 22:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKRMpfYW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He0+sQkB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ytJ5o7YKm4HyamJ7+ylPsv9CjaedCwcTWs6Glu2Shuo=; b=jKRMpfYWk4MClUEzIIfpA9pDGD
	xzniCXozvEFdIQn6ZL7Lh9JukiqkqCDQVLudImpvaBMv+KWgK8XVdt/cv/uytM0tgqYn0ik1CtidJ
	QkxTpkkU76hUntyoU/ah3JSkFOPH/YO1eD1qBL5P5LtwlN9k4fqglYmAVAZZ06t08lnitClfcfRbH
	QedBnsZkiBYtSSz4zbIVkuQdGoong0edjuC5RcYEm8UqxkeqUs986AZaXR0iVgcbmDLwTpJPDOJkF
	hPznqvth9hOjEal6+p98wpSdv51ri0fURaYTdVXbWWpywXIdHvjxbZ9AJ528ygZFQfKyGbnnFPFNv
	BJyPm09Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KG-00000005PTT-3hcw;
	Sat, 19 Dec 2026 22:54:52 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KD-00000005PST-3HU1
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 22:54:51 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-8664d69383eso444286a34.3
        for <linux-mtd@lists.infradead.org>; Sat, 19 Dec 2026 14:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720888; x=1798325688; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5d57Al9+LJjXhzQ9Nb6cLfEIgzFr8mbmA204kc2Qp4E=;
        b=He0+sQkB1NZ911kalOXV8t7O9Qr8ZKFAFqWFdqvJdOHCyRx5GpW/K9Q3+RFmzhkpi9
         ydh+adm9Zm1TRZs4ISuha12/vMn6eVuQMHOTXTfGsJCG+M/PtOr8q8pMWTDKuhyAaM1C
         MmDFuLzaQYKEqtXHuN+sh+TBW68MsFcvH0Qp7ioJXUSSwADXwpBkdn4+LArY9hGbUQWz
         9TW7zvQDM8UIra7yZTzu/C52jycjEc4S7zifD3dqKOU9Mj14duukt59M6Ex2CslERJF2
         t8b46z71EFmdly5XC170rVqEs4RA3B5iW2wk8XiKWQ1TMkETyC3tIogBObUwuIU2rSk/
         4HuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720888; x=1798325688;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5d57Al9+LJjXhzQ9Nb6cLfEIgzFr8mbmA204kc2Qp4E=;
        b=TGErx/+zQjW2NSX33hedHiKj4MIHAFdGM8uJPEJpHn4RA9v4Q3EdMU1ettkm/OWXIF
         v296vZzdKnTc0tPVf72jP3y8/y6XF4MvY5AV9kv8vLqeIMo3R3HZOS1ze3c2lrfLEALw
         Z6t6+aVYE69KeWi100ZUAkZwm3F+Usn7CxdNdI32hSON+hDG+lQJPwlLZVlotQGKCaBR
         OtHQvd+wzBfs/KsQSSFkmR9squLUGKEslyiXtiRbhBy6ELTZ2FLOkXPEACxQHN7Jbmr5
         RHZj7B78dSMII3vekbzpeBM5z1eb0tUNQDa7ccfYhfln9TE/wGgHDtdd4WMDi2iCUTUi
         +qdg==
X-Forwarded-Encrypted: i=1; AL+hErFdCcR05atXHo7kpqbVDI6CDxPxKLNUw0/2M8pf6rLyMJLliC7EB+3IELAAl/ceq5EDrKCH0XoAmr8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGMpVAOPxyY7fhJidN8gn50/3xjY1PWIXGbO9HE+rVs+eec+OjM
	bXADrjGn5q1BC8axB5tc2+Q45EKX8eOjl5t/d2204Apm04qSHXp2Ywtc
X-Gm-Gg: AZFdTZeqzTS/uF4kQnq4N1nFsu3Mx+rwIy5WWDwn/j4oQSVgSjkDvEPSf9en7ZUoPP8
	DaFHOstyLwYI6Sa5rkrzjYxGkqPiPsXtUFZUME6qF+FYupF+Y9O/9O2BbJ6aahAHs7fi0AyNdSp
	eHCgqGPVEP7z+l75Zd0KT4EpjWdibBOPE3H1NKm+gwPjRu0p5DUS9SNZZ8qCJQgcKedbFPgUN28
	5JKyvs8+Bj7V3yF9DyynS9uP3TRoLujDQbgdxBGP4fNHrfBP+vaCH4UqLZVzpcVd+yuWaabuu7m
	BCqqZ8hZtVAyYbtHaMdb+bmYnY1wGuAH+atGO8p3vuOtQKpaWnTVb0Vjha5tugyogb6HTFnF8JD
	tt5zzhZ5zh2AjrfNmDK8J/eDYyc0zcX33jWAfaONmXe5v80hsOboBV4xc3F90+uoTLn70WhufM3
	mWfq+/58Ns/KW1EsU0Q4bFVUe/4RM0EFUoxjFOePbFexfQaH9nlZoz/zJ7mXHHbRxC2rAzQ/772
	wPgUKKX4ylBM2M3BUZ6vMe/Xk6hKkksp9kjc81x/DgCkAsy5TOXN3jQblL7cUXhl74M8Q0nRyI5
	YYFxcjNzy2ecy0y8RlVsw/OfaINiHCXJoBudRObwCckue5IRvWk/7OJcEs6trtpzWY5kqbriU/z
	/FAw9ma/vW4qRYCw1Bb62NN9lFRLfkASJMJHq3xPueFzKMOBD04eP5su/gtY3QGCSgDuqkZnMu7
	RcBUEACjQyv2Ul1XikybTeP4wClNFVKkjDfBpquTKsonGRrSJDzE9bs5doAz4YWvkGYIpTSWq0+
	G4=
X-Received: by 2002:a05:6830:44a8:b0:864:4b22:cfff with SMTP id 46e09a7af769-8664bad3fc7mr2413774a34.30.1797720888462;
        Sat, 19 Dec 2026 14:54:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v8 0/6] nvmem: disconnect layout cells on unbind
Date: Sat, 19 Dec 2026 15:54:40 -0700
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRzY7bIBAH8FexfC4xDB/GOe17rHowMCRsYzsLx
 Eq1yrsXO5VqpRevxGXE6Dd/hq86YQyY6mP1VUecQwrTWAr9o6rtuR9PSIIrdQ0UFGOsJelmhpD
 JOA84kGuc5uAwkkvwmMOAZGbEGzDcsQ687eviXCP6cF9nvP981gX5QJsX+G9HxM9bGZ6fbbXpE
 5IcEY/VOedrOjbNKeTDL4wjXg5TPDXXm2mSHZpLGG/35nmx9DQphjE0a75DqSs/RTLiPS+DVtZ
 OQ3nBsVLcgNK9FKYFJTg1ivFeMe+Y1OC0AYrOI3f1EvocUp7i73VPM1szfmMl5VDCrTdOaM3Ay
 LfT0IfLoURZ9Rm2YrdHhCLqsmGOVnqm7avINyLQPSIvogSuGFUSBIVXUfwTge56tShi1/pWet8
 jKvcqyo3IdmWURVTWUy5cKzz/b49qK4o9olpEVz5feNu1zL+K7VaUe8S2iLRjQoNFpTnbio/H4
 w8TGOgDcwMAAA==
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
X-CRM114-CacheID: sfid-20261219_145449_883127_7CDEFB1A 
X-CRM114-Status: GOOD (  13.49  )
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
Changes in v8:
- Keep the existing CONFIG_NVMEM_SYSFS guard in internals.h.
- Collect Bartosz's Reviewed-by tags on patches 1, 3 and 6.
- Link to v7: https://patch.msgid.link/20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com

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
 drivers/nvmem/internals.h            |   9 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 296 insertions(+), 175 deletions(-)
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
