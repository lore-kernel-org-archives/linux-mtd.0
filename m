Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE948606A683
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 00:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ijws9kAB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DQHYzfX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ORQhHfCKTksy1GXR/4H5AD5EpvwHPliVuSd9+jJEvR4=; b=ijws9kAB44cd05SnEjKVJJK62D
	JtFxtgPL1PWqPDbYpG6kCtjzdRREmtnj91Zy2wfCeuugpv3CEKYplJ4/viKjF7u3W5sm+A0mTshf6
	8jC1NYxWlSqmfZyQxjUYJxBFGaw/6HBUvDz0PzZadGkd0Q16RXGvd9J0QZ8DRytTnux8ZwSzIslpk
	AgNfouGY8HxA2FsOOWEoxSHjsokua8OMkcsWZL672zhzqyQVtpqLFIJU9yulA0j5j4Ir7AYuyTEnR
	tXJNpNjt8kYFa2VkQ0LwTlqSpy3RYJ8pTI3pErxt+aTC21J9rVqK380fFyid5Yk6QORlGSSM+OA59
	+WLcf2oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDn-0000000ByMv-2o8H;
	Wed, 16 Dec 2026 00:50:19 +0000
Received: from mail-oo1-xc36.google.com ([2607:f8b0:4864:20::c36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddDk-0000000ByKQ-2qGR
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 00:50:17 +0000
Received: by mail-oo1-xc36.google.com with SMTP id 006d021491bc7-71e022635e7so525497eaf.2
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 16:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382216; x=1797987016; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=0DQHYzfXhTdIEUz7tcqKBQio/h3ax0MUEHy3lb3GN94kL5ycTT2cQZkSDoHAibbeeK
         Eu2s+YUvJEAI4AyQtjMcnzOjVJYr7ntxC/LkXy1VBhqr8iMGXqEXOC0F4KI1j4+7pMXr
         LZEW/glrrEiqWkx1d9SeHM65a71BEwWF8VpJIYWLZt8crXUUjRxojpSVWA0SqlTu8Bvc
         MgFyek5B/tLSxKlErur+MXQWvCLAwI//t+bU0IV6T2sk44asF8bRcAYQtYaWvw6g0ovO
         IwC8KNMaTO2M7eUI83D5UK/Z/7e8T8J1SqdnOcumTn4CwHIMBwLFxeMIztvIWybeVEsG
         QoVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382216; x=1797987016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=bfqsrnxGu1AM0vYNwtYn0mqeggpFGqOS91nrKQ1XGDfzStZ2/+nkpHQAF0pdKpm74w
         6AZGu2k/FjCLmliodVUl1sd0lJUF1C8hEgSYB5ehtYlFNttCzf+VgkKW40YzIU5I7t3g
         4quIT51we+FxnyOsaZepcuEBnXaxhrEaNzE2D3M9tzNmPG46J3VYG7ZfWWkVt90icRYf
         kmM3Lj8xu6wxvR/IDcOLGGofOIzN0bD6L9/zUApkFe8ZadBEN3vABbi8dCqDcvN7U2sl
         JidsT3NIhpNGijXTisIjrBBBlfL988ebEOH73DepWVVB4nCD2Vta2uw/EJIbyNQvm742
         NaNQ==
X-Forwarded-Encrypted: i=1; AL+hErF64FYOG9930YiYjBi2WUvXLiuML5FtPuFbr4m4xfsuG3n4GmPJSv3Dy/RhcMWQ3C4ZQj7HzHMSCbc=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqsYWdsBDJQ50dFUqesZWEy8I24lPr6JCifVoTusgLjioCW/Df
	u10+X/PBwUj6LS9PklXGrqIITWwX2XMQR6OEM1ANcP1LHJWYBEsJFX6I
X-Gm-Gg: AZFdTZetBk33B5uIuLqZF8/fnbzAiCtaf7GNWGoj1E2NfYMTWAv3afunBNcsOJZR8zG
	Frg4bEwPs+0w9RU/qP+xoGv2vUceIjx2Zm81e9ef8oxB5VZvZLHSAsCE8B2qzlG+atF7BitEBQW
	GYImqfpwrLtSKMBJJWM4FqjLOEv/d9VML4jPVyvAkCcXX+ie+47W9gtHcMAdk+edRKShxpD/XhE
	8qFcJyZ/ocdHyR2xURCX2V6pgzAEnjWl/OS8z1sfuoayluoMJmEZv6l5lJ3x2lRdQZXCkH8ptNc
	3x8SmPclq8GCcbcgfl4JmgrYyvNdyBmDvq7vyFOlxL/a6w7mw9T+RoyWpFbnOQCBys+lEbVUGwZ
	xj9LGrAotyrvVGLrbqGPa0tmV9/GPUij0XdRYb9X6wEGpr7NXyiOLLpnWJaru6JVdxUImgV5G0d
	3lnamj9ffLG0DcSUbKxjtMOQPRakvjTIVGFT5zh/Wm4WbiInzw/rGeGStwVPqX8vs1vqJvmOA8F
	AJBDGaGw4CXqWl6Q2bvjAwIoYEek+SBo3RAA4hKSge+DE2GZUBCg4i6hPyox4MXCKNHrsIzIqe0
	kgHMwJcrRkO4pG2ihaD1TM/94rs2tamHG54RopXWh3XcHMMyxX2CKCQWZ7mEgScRwZyYsTXiF7s
	uUqXAA4wtOm035/GpFhibKInU3NLtCEELCzkGRtN/vWtCJjn6PsqvwROsuPEs3qypmjCdtL9bEE
	fxWGbeKoNEKeP7erAfwKVJTnTELNoYKuTyRMjSuDzBD02VC4uI3mX1ukOBetX3WtFgBLbeTy6L1
	bZA
X-Received: by 2002:a05:6820:708c:10b0:71a:e645:ddc3 with SMTP id 006d021491bc7-71ff2303670mr364109eaf.34.1797382215666;
        Tue, 15 Dec 2026 16:50:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:50:07 -0700
Subject: [PATCH v7 6/6] nvmem: u-boot-env: propagate cell registration
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-6-091482ce6831@gmail.com>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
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
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_165016_731910_C5B3D976 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When registration of an environment variable fails, the parser reports
success with an incomplete set of cells. It also leaves the OF node
reference for the rejected cell unclaimed.

Return the error and release that node. The layout core now removes
cells added earlier in a failed probe; the legacy provider already
unregisters its managed NVMEM device when its probe fails.

Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/layouts/u-boot-env.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index f1fb206846ff..96be020f0fbf 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -55,6 +55,7 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 {
 	char *data = buf + data_offset;
 	char *var, *value, *eq;
+	int ret;
 
 	for (var = data;
 	     var < data + data_len && *var;
@@ -80,9 +81,13 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 		}
 
 		if (layout)
-			nvmem_layout_add_cell(layout, &info);
+			ret = nvmem_layout_add_cell(layout, &info);
 		else
-			nvmem_add_one_cell(nvmem, &info);
+			ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
