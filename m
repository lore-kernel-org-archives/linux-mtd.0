Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F9660A262D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sASY1muv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD5FGevy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LH8SMizrRvZKR5p8aMGLoDP+rskDXI9DbtcGe1cQ8k8=; b=sASY1muvc0Ux2RFvLOwQW834k+
	otDRW4KkWb3Him4OW/7VjVTbzPy00MpLRZNk9I7FO+S6EFBsMZYvSEvqi7TPdGwXOphgHujVCwB5V
	Hh83erTl0lXYgySmaY9p6LtrogSbtRyC9yMM/zt4E2jWOqKZts4TA5Uug08yEVbLZBzHn3Ca4QR/V
	vcF9EN/Rvoerrz2wEmIQYi6umFKiqwiV9IqB8YyUPxWouW4MfksRS+SZeqLpjOBHLCmwNzK+rsULr
	ikM1eUZkXi5cNt2yYKmM4mz4bdoc4jenPwZGnC3I16nCglsLpB6cSvctNLrlpzat0RxpKrz2TVijm
	wiQ41sIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvW-00000007bQV-3TGf;
	Mon, 07 Dec 2026 22:11:18 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvS-00000007bOd-1wU3
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:17 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-86298f9267fso2301404a34.0
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681473; x=1797286273; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
        b=LD5FGevyR+G4KWB2rdkkcNgCFGI0xDYHC9pxgth7svnghwPbYUSZ0+6tGe9S9VheDl
         Q4VnmlGZVvC1lE0m41cQ7G++1ga2qpweTuJkG+AQALHS2ocOyt9WwE9AXzVMcShegafD
         kF4AQDQUuh4qbv9zlWkpV6eiKKOWU/7lGq15ffVY8trXAHFeWxa4xBtZUQrq154vAuKB
         jdGcL9TGfhuitvmF1pCBluSaqeGQMRsLdB5pajxuFljqi+a3gQ2+sOyp7EEL/g3KY/kf
         okh1iqxFbefDcLETRCUt7SlQntmHpv2SR8icAHyG+fIgDRlReiPkIRXPCaSN6CB74EAO
         Btbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681473; x=1797286273;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
        b=gLOs0qdDk5W0vJM3ltLzNKMFj29OFGkJemz0G7wG4tMdrXPeXHqNFv5wp1sBNvDUmX
         OIwRPCDr67TJeChO+wH8m4FvMF1y8OMa2y/QBy40JaP6hBTLstkkRrYBh9dWfDtTEjPf
         Dbspm7GmWWXxhJ3VuEXZ7YpM6IhsqwyMnR0f5NxkpHbuyFduUb+n4an7COJxFS+JK8RF
         WF9L6NMDJR5tSzqE2IA9ahxe+EXYhZ127WsfqckPOJU5Hi8gGCuAmxBE0xl6B9VSqkTz
         XXlO82fDHBNVgVmH++PPfILYfblW4kDKg7EBvqPnmGkIFC3HjtoURQEll18U8J/03Sk3
         wuHw==
X-Forwarded-Encrypted: i=1; AL+hErFUNqbI+UFQZukHBORXExC5v6Mungc5CTUXbkaqq4/0ZkwllC/QTMjPdn2fVxREHiokVksmwmYIDzo=@lists.infradead.org
X-Gm-Message-State: APuU4Z+BolLbZyvYMHPvHMWB1gWvj9NkAH4Vb4inVooKZle74E9UmeXn
	Jb37E3h7ucoGFTDvLbPhe5K3zYL/Tw2IyYH1VrKJKpDk/KSX+Bj1T5bdsBAAbRkLUa8=
X-Gm-Gg: AZFdTZdfRJJixGMbAKT6uvkEjy3mixTEb1O3GINynUeB9JuyqUegt+GPSPOFmxZbgRj
	zd4BvvHWQ+Hf1Kl9sJIHVhnYlq0MNDfNWlwAABmcsdDJwf4m90HmZn40KLL5yoBnqwoR3Ski+1K
	lt4vhY0lBc+qigwESADXE6+U2xjq5EbNubh4GjsTUhZbrY2ovS6wiPpYsyuRIrMd00ys1veBFj0
	V775maDUdDHZXEeyZY/nlQIcB5YDvV85WhALndTFuMHPbW4JHIzlXQ9x6Wszu/aUTmCNiLgnKlc
	OvFGxnYIRBo9l2A8oWYMNiviJDhnib136hFGbNPpytaclpb8U+Fkn1c2IwQI37ewvFxRdy0oTWL
	fTofJZ73j21IP84qovSs5Vtwp0bWcLAqe3ql4ZeXIIZdOtKufR0vKDcveEhCoK58MTExRVxnRWY
	BvTzBy2cuAEhtTA1pMgd8EF+8BCaD+XyndtypO4fqgNed/akFtTvjlJUUDSi2J2D/zCGQqWWX52
	JAXOyNRIBimwgX6qd3POQeogxIUwdMfHh9grZkY/gwyIx64xlJtxSvtaqbNb9kvGR8N3kK4Oq+D
	8GDbMtPbfW4yEyojph2rhG2inLxFdWzpLPmUWQRzjpoyghZYdWNeZ8NTgeoUmO03aqkl8MTKF9k
	6Pitbbpa8EiBVW5H8xODtYcx1iL5pRNUWaK3hLsnItIxi0OgQeNly5P2IXTt7shBzPUz1jirVK9
	NAJK/h9jPHDqaiQRf6Bn5vxFK5Dhqz4cjaJW89qd9NOTepHJUUjwm88/0=
X-Received: by 2002:a05:6830:71aa:b0:862:9239:b5f4 with SMTP id 46e09a7af769-863f8a468e5mr11545861a34.28.1796681473017;
        Mon, 07 Dec 2026 14:11:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/7] nvmem: disconnect layout cells on unbind
Date: Mon, 07 Dec 2026 15:11:00 -0700
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRzW6EIBSFX8W4LvLnf5pm3qPpAvCitKIW0Ewzm
 XcvOk066WqasDnh8p1zLpfUgzPg0za5pA424808RZE/JakaxNQDMl3UKSOspJRWyK/SmoCmzYJ
 Fi5s304FDo9EQjAW0UaQlk7yjDdNKpJGzONDmfHi8vt10hLyDCjv4Z8LB5xrNw20slcIDCg6gT
 YYQFt9i3JuQfYCbYMxm1+Nlldgri0czrWd8u9hnsHdmMvjIl0Wd6NmhCc5hN7LgvTg6tcnzUYk
 RTgjPWZ2xuqxIQxFFXvhBjKdfs5f97RFJzTa2bxMucsWFAKkhJ0rVXVnQSlZ50zBCylqLSjRdI
 0i6Fx6MD7P7Ona80aPfP9YZD0FcadnldU2ZLE69FWbMYpSDvrF7YvMIkUViHX+Hgyo0rdVfIr8
 jMvIIkUdiwXhJSVmwnLB74vV6/QZ6QfzSZwIAAA==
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
X-CRM114-CacheID: sfid-20261207_141115_368231_E338E2AD 
X-CRM114-Status: UNSURE (   9.97  )
X-CRM114-Notice: Please train this message.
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

The registration rollback and sysfs read bounds fixes can each be picked
independently. The remaining patches keep provider cell files available
across layout changes and retire cells published by a failed layout
probe. The U-Boot environment parser can then propagate a cell
registration error safely.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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

 drivers/nvmem/core.c                 | 362 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  11 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  13 +-
 8 files changed, 275 insertions(+), 165 deletions(-)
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
