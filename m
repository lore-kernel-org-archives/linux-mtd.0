Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E691F606A32F
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 22:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4u3Gw7oR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZf8kII
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LASDrG0kvoWuS7eb6VfzpidsDAtuCy9ZjHbvidPsDPs=; b=4u3Gw7oR7ZSTux6/AXBj7rzP76
	dIA/PsaVs3ab/apPr+nJsJGwpYwyrcO0OIGp/DQlwCF5ZIcftvf0n1R/N0K1k+lyFL+WPFm02gYjE
	rDqpRjGs7Bw0e6z7T6OvKRRs+xK33UsghLXX7XmD89b+0XlzESU9hocIXLMoRCQRuIYTZL0ztAM2u
	LzJ92lQcC40BB6MQtZTt8MuBsN08KDgtodsal1+QDJim9av/5N445ItfiAgp+qkQqyLLmYUO93tZh
	J/UiEWN3jeZHR8ELtRFxn2ea0H84WvGIXfl3zUyi+kX95acj/Ohx7tUEyjVtXf6h5A4ApcjJoo+Yt
	qUsHwnVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KQ-00000005PZJ-2V0P;
	Sat, 19 Dec 2026 22:55:02 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf3KM-00000005PVu-06ry
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 22:54:59 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-50bc4276797so1228321fac.1
        for <linux-mtd@lists.infradead.org>; Sat, 19 Dec 2026 14:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720897; x=1798325697; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBNK594yB4fZWJXMTEwGbiqbdcq/eg1lC+La0gh+FM=;
        b=rKZf8kIIwPK9mdh/q9hW62KjT/UpDcaWeIrVJdey0j0ZlB6huWsMx5aAYnerhPVZ7R
         Xv6isdNq0rzxv85gprCxS25B2OkLDKtZzYxnzaiGX0Q/h2fSLrEcXwuE91R+60cG6Tym
         FCbVtowVyvxNRytpB5+nAcs71VHqVKR53xOl2gNqN5F9ZVgEgBqHcGUcqyV0sPqY+X6z
         csepfAf06kKWSWupusafXfsA6qmym+ucF9+Ph+HwJUJar5UA2zYVdgReTJkhTqhO+wPi
         CYNEQ22u+qVt7mjFBjk7uegEx0RTlnEKGeBONHOFChydMSI3o9NgEOa82b9Ia9KJPQRs
         XZeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720897; x=1798325697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBNK594yB4fZWJXMTEwGbiqbdcq/eg1lC+La0gh+FM=;
        b=y1/Rwpgqm2Fum3Hh22hYw65w/jmia++OuoCA+FWrQGtsIeY3bQYHeiqMVD6rtULIal
         axakA9xFpOEDwR7n0EFrcsFJLP5lycRWwFr7sU2JPlQbTRRRuAKuDWLS1CddmZoSbXG4
         y5DqcauvHvOwEvuaS0RwOohpYdgvm9qsVLzvS4EWFZRWCDKVpWDCEh5YfKMQw78ywupj
         oIlXjwCjW/wcsxFB/msa2uAae8dbzHVPjP/Bs8Agq3Ae/lxC+tjdMZLueTbkydXUjXse
         3U9YFloZog3aJ4XJkdAbckSWu334vVRo8782RLKdL/kqDIHSZTitWbHgsedfVfwvavNW
         ZKhQ==
X-Forwarded-Encrypted: i=1; AL+hErHJL3ZwmjOztF70pJgWjoxxDjYOO/Hknyu2lqc+YVuUJz6K+RCRxF8N2R1s2fiKrurgHp3CNq9SKD8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHTYumTUB/LCCp6Z3V0KxjLkAHKKLgl5e9qAE8t5hS7ctcd7UTA
	jBLVhdeWyo+hciyT2aYQYzRx9mG0I0gSalB3CgarsxwC5gwQDXtEOw/9
X-Gm-Gg: AZFdTZcoHqKkCb/VJ2B9WrBiMpuAXKquuGOor+c21AD8mWp7YxEmfYKc8a1TjdUyl/2
	vNI5xG0KsZBZe6m0b6q/aLN1EX3gCgj2B/+q3J1C+fyaQ0YwoQ3v2zo1x+fRDM63sEF3076xsd/
	N14295XcT7qq6LvabqyXVcaljXipLmplvBRsMXDlFqGagIadpi9silvxs2VDlRAxH1Cs6qknE6Y
	dAvjOZ9tkQvqV06ql7bZaEgB/VpBlnKqEVTMtJbuBjbf0wSvKPH7qA+rXHIKZgzJLXKsPpRJzdR
	6DhUWVqm2ds359GXrr23s59TJBkCysrAoRVHdH+dyODqP1VHaa55AfWMZET8k4PIQk8MNbZy2FU
	okzESXT7crBnYBoYiKLBC/ODoYWTfgvU6QADVnbEJbW+LePQrZeHOOHgj95LgQ5zBurHCG+Du5b
	qGBWtDGflJRxJjvqPvEGDEg9X4TK7L/emBK8AVEhuJQOaOwMd2SvKy5drq1Yj+O8ilDZWDFvwSx
	Y7dqo4dteqJnJYdlP6hNcqA9dOdsEcVlUZjbGEqCzWfwD3G/7b96aBvAGZfDgcQaChP8dFx4JFd
	hx5i/PezCqTNAwssU1wZvFp4C68Q1f9ridhEaXS7Gr/QD9UCOlkd+qyxyjEHHGVXHvz0nuFjphZ
	dO8rtpQen2UWyFW9ligNa0rqCQJkGy48tno2TzwHxewqgOtCTqqvEnXzk3XA7696UBLVPPpgKfO
	kyLWf+z0l84jcEI/X4LtkyyePogWsGOzZ1UmIn6cmpIEOdCDT2tyq5w2OAP9+X1VMGt7eaXuB5O
	rUW8CdAJq1rInbgSdWrAZ9A
X-Received: by 2002:a05:6820:c85:b0:6f8:a519:d930 with SMTP id 006d021491bc7-72ee755a5fdmr1637184eaf.34.1797720896955;
        Sat, 19 Dec 2026 14:54:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:46 -0700
Subject: [PATCH v8 6/6] nvmem: u-boot-env: propagate cell registration
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-6-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_145458_076983_CF5E0C8A 
X-CRM114-Status: UNSURE (   9.88  )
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
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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
