Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8249606A6AC
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PfyymYfj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpDcLujR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jS5TRBQSbpMMr/m1WL+wMmKMACMl+LJ7mkgs8z/PBNw=; b=PfyymYfjHvweHIs0hKcJkKCg8e
	GJlG2NFf7fTNlrCQ+5TeBCo2FRgVVpvP/QkBQaDB3nRe5evj9XO1MAy5FRklcmDtUaiGHJr6wA908
	YmbEXCabi24IrzEPhiUT0pFDfBwZt20iiIntrB8pH5jwjSr5RJG1tkyhat8Y8Y7dnUARNeosTEZl8
	//SsABQ5BtcPtgpTxF9Lhxvp+/UShG8IU+uoSggcTTQ0UTpDNc0OHdn07Jld8wmUzbA2wnd+AK/Yn
	T9C3MOug8DbZjOfZlImllwEUdV8stfrrm6Hpg1Iy0U+AJlEE2NvguGeBDrupslf6nVk8mkG52gZAX
	UuSnEfeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd359-000000074SB-1Je2;
	Mon, 14 Dec 2026 10:14:59 +0000
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd356-000000074QJ-3YIQ
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:14:58 +0000
Received: by mail-oi1-x22d.google.com with SMTP id 5614622812f47-57e4bd7fb1eso1020160b6e.0
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243296; x=1797848096; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
        b=BpDcLujRUrKx64iEEieou15huRgOUzJo8Co94MFIBseXrc9ifs5jgkWqm5isImRSBX
         jXx0aGDsqQkvqDusaCxkD2ocglYftdxqSUDFMJu1HInStvQ4pvUTRN+bLUZR9jHNCfJr
         jNLuIn38VgGG6P/BygxfNEInrJ9EnuoWuZcD2bPORxuCfNvtYZ9qZpSzPM26WrRcr46+
         MmOY2OkOYOWTws/FQ9gjkIB9XIp4KgYVglKhfDBuM0Jyl0sXk5FHYmSyEThXsWBH07id
         5WVh/hijcq1m15R8NzUQOH+uSPHeWOxcq8LmT7WJd8i8eLCjU8ZV1gPEByJnN5RLbvoA
         +ccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243296; x=1797848096;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
        b=fp3OdSY/PTVc2CR3Pu87d57Fj77rUGq6b/towimjlEJvOLuYI3CQlEg0Pxsn7jwC/S
         Wj8n0ID/mIxFezXdNdcZD0H7Ejx+1Uvzwq7bTonsu3xXHqLlsvbDzhwHWQC5f8bf7XmH
         TBzY8+MGs4mWafbkc7lv/J2YdzgDO7BeFRYt5EtXKwjLJ2SigljUR+0RMEIXQoQoFaQz
         LiWPSUcGBSMFfMWInPUOnxe7FlKZNuuJucvG7ZGR2HkCnLUSvl2MKCggcy9GW2XWYBsn
         FxFXPal7aY/n7jEGv1az7/1nnkme1nm53rFd5x2fw3BfPe77EO6WgGFIbH0RmGvQdRNn
         dj3Q==
X-Forwarded-Encrypted: i=1; AL+hErHm14J9qYXt3wO8xF5lJgOzzih+FveZImA3GD4LGmOxo00Ul0Bcn0aa1DAvZgstdC5ysQ7cgfapw9I=@lists.infradead.org
X-Gm-Message-State: APuU4Z/HhfhC1xvRb24KMz9uynnyhat9LFbz4v9JkanIpMd00wPknSTU
	eAqF5Bj5LBbHmEEL0Yy9qfd954J71zDkI6TCK488sRueWM0tLBNks22S
X-Gm-Gg: AZFdTZc7yGzv1A+kPxlL9HG23QfXkJI6+HtGkTt+v45Kjsqi7RJpgRRBp3MJuoIUw/Y
	Xit7uDgbtdUiYgFnkWjWFyWbOVdAYgxljuNGNuVIH6C1GaRkLJ0i5lCZ3P8tKR7jGmTujlzoNbz
	WMaYb2kcFa6Nyx9Nfpz3SSXbdAmIxg4OHPixxpK9jgcKfJUzU1Vfe5pGpEbHpoY7lIgbxapzAKW
	YEQx80/NKQdPa6gShxjhHgT6uZ/JoFMTcUMzmCbat64yuf55BRVH2SjYh65tJiBq571XLL1qq4+
	yzTcK0xunBKrVu1+vU7IKISzCDfQjP/yJFEgpdMznoh1y97uofe4atvo00zYgx4UlhSQgZAF8OZ
	7Z4IsAYPxmfamsQXRcsHqdbkB6+IhOVhcqQ2f8Exsn00/SpgcmWaFsreLfJHcRWsyXS2ZmDAjWp
	3KWZztWEhX0FjP9ApX66JM2nJHuDmCUZiGzoU0S97O7sBDkbcYJTXb7M5aDnyEUsuUrM3WVE34h
	u4i12srIBPKBYbT86UQHWuR7GumLul7iu8hfwL9rL7L6CjzI4YqASTG8hsaPNDrqoUMIDdodNdj
	KisYkHsm5wj+zFsNRCrQChWcxucXLcvTONK4fysDb5YbAaq6KjZJ56zGzMNvz/Oras2iYMTdqnL
	iBmQylSF1p4SWBQvumLIZSeA5eK91qosmglKjUT8zxrnK1nIVVAXY7k+7wwyqKxuIrFo2/1FUvh
	hQxhq8udCIbtFCEfSHxrD/+R6VjCtLqNYaLSIZ/TkuIUm8SxFyk2wJ43qpErtijuytR5yjDhfEF
	Y0=
X-Received: by 2002:a05:6820:f026:b0:71a:de33:922c with SMTP id 006d021491bc7-71c623a884emr6058322eaf.45.1797243295698;
        Mon, 14 Dec 2026 02:14:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/7] nvmem: disconnect layout cells on unbind
Date: Mon, 14 Dec 2026 03:14:47 -0700
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRy27DIBREf8Xyuti8jB+qqvxH1QXgi0PrVwFbq
 aL8e7FTqWlWqcRmxOXMzOWcenAWfNok59TBar2dxijEU5Lqoxw7QLaNOqWYCkJIifyiBhvQuA4
 woNlNq23Bod4aCHYAtBJkFFWsJTU1WqaRMzsw9rR7vL5ddYS8gw4b+GfCwecSzcN1LFXSAwoOo
 EmOIcy+yfPOhuwD3Ah9NrkunxeVez3kvR2XU3692GZy7+xo8z1fFnViJodGOIXNaADv5d6pSZ7
 3ShQzjBmnVUYrUeKaIIK89EfZH37NXra3eyQ9DbF9kzDJNZMSlAGOta5aUZBSlbyuKcaiMrKUd
 VtLnG6Fj9aHyX3tO17J3u8f64wHI6aNanlVEaqKQzdI22cxyk5f6S2xfoRII7GKv8NAF4ZU+p7
 IbogUP0JkkVhQJggWBeWY3hP5L5Hih1rzSKxLUxbGSADR3hOLGyJ5KGMRiUKb+NttyQ37s8fL5
 fINhzJU1gsDAAA=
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
X-CRM114-CacheID: sfid-20261214_021456_903336_57713C36 
X-CRM114-Status: GOOD (  11.27  )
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
James Hilliard (7):
      nvmem: disconnect published devices before registration rollback
      nvmem: core: bound sysfs reads to the cell contents
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 380 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 284 insertions(+), 174 deletions(-)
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
