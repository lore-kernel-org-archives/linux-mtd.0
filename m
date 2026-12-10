Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AAC60A2614
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gXspf3K3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6mpTFuZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ORQhHfCKTksy1GXR/4H5AD5EpvwHPliVuSd9+jJEvR4=; b=gXspf3K37CWGgx/A1Za7gzSzqS
	7hAT/tiGlKEuluGqExElFkVzaUQnT3Fllyu4x7AbHzUqYbnFf1lmxJ5OpfK64nDYLemKGQU6PEnXT
	Vfs4dSNQiRsTdmcNKiKXmCQv0bnJtRCKsEZApGxMff5u4+8BisOUqWosqTbjW26EZGZZoh1RChg9Y
	HL7EtAcLNlPuLKhC35HnSgLQE378siUT4UgrmRYeZbjtP6T3xAW/DPcQilwBkBXXlvbOXE8ShgxJc
	UCaepwqMr8sMZ+wd8zXNjdegsuBGlnwzgMXPPrtFZfEiQ7NFOgxB0FoAv7rbHc+Pq6DbCNm09AqZk
	8gZC/E5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX8-0000000EagC-0wNW;
	Thu, 10 Dec 2026 10:37:54 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbX6-0000000EacH-1RCN
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:53 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-71ad099391dso842550eaf.3
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899071; x=1797503871; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=L6mpTFuZFCRGl06VGgYIcJ8EIw80vuIc3HDTrZqw5POsOd3MjEm/eaTrzTJWUUv5uI
         4n5uyQ51HqxuK9FQOVFwI9jhnZBVagVal2s7fQ394Ij2QssD0z4mmpqp66UNpDQEm1qy
         /GSSsw8+kFvlyNXJOugbQZ1RqEdmjyqmZEcElKXbMtMCLl5i3v+eXyy3kvIBEpTCo2f/
         /8HP5c7yZcSd6EtFjoIOn/mmk5k6HPEy9ExuTFU1CVd53T9/Gea7PxTU/HYLMws3s4G6
         ghPNVGAvDI4pJpjkJQwUoDMpXwLu0aUhSNnWDPD9/pp0lapwwaQtbA3VJQq+PLYFJUl5
         EueQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899071; x=1797503871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=NiOVjWf8lLCJTPswxnqoibjhKU/gaP1IV7hrj1q5RgGhdS40+0N0cSlcXUoHl3emBj
         4enMBS/D1kDDpKY91ybhW1BldepDCFg2qePiEUTRiyeEpvkWWANLM/9DaoaYLSInRTg+
         yWj6g0bhCZpyiwjsIZXhc7EUvF8TGpe1LcMc8BRJbxan72h9Z47lg5xI+S+wusL59yaR
         U5y6cMO7Lu2v/wrioe/0PEkAw23xRNsSgtUabyxZWi65HUb0j/0FGcyTAmPNcGQNTfI0
         KxxsHuC+QGsWXJOBpF/jS9g7TiJJ9sIEWHHj/8ZuhcDY4qIWAhbtLFjoa9kAjcLSOtNF
         /ozQ==
X-Forwarded-Encrypted: i=1; AL+hErEx9c+GAnOVmwaDqzsM3/rpmm0s2eUsG6rircTp1ENO+W2bP6SlfmYwTd/IKybyfFFkLrMvXYtpd4g=@lists.infradead.org
X-Gm-Message-State: APuU4Z+3HR6OSvdDoAbqG8t6cECueTvYXGc5JrSclOAp4DN8otfv0rZh
	KIOFmF08N4nXQSKLr7MesJ+HbAjeWCgZQ4qrDWPR2yZvUjEpOsUeXUPo
X-Gm-Gg: AZFdTZcgLdvmMLSFSspohwi+Rj8WBRFBNGsbkBvPpzcx1bKKvTa8fn6+pnPN/Y/I7q7
	kpMVpgJP0LZD0WV9g8mgvuQoK46EmvitV7wL8seXDin3MuQgZ4oAm2wSyX0QGJ2HzGbI66sYjE5
	FySitTNdD7gZCet1R2G+zacbhB8QCotS/P85wscHJVKYk80hKTzrmepNEyAHrGxuew9HEXf/+b5
	IbUfIOHSbjtbkoiDlGHQVn9giwpNEUdN0j+6Ky9taXtotMTRvlA6qW8OX+KVNzZH6gblr9EAHwA
	feUoy5Moa55Wcejk3zZo547T+pgyKvJ/wBv6TnIbEz6W0ll7xyd2x/ZtUXbEA92aP9qTSFeCfFM
	Z1mZOsk9Wkuc+nvsXHUJbeyZw05YWfB89nwijTfdg+5i0cm+M0Qs5FjgQ4Y7n+PoF1DSYey8Gtq
	6++tbdssYVXXQfJu5RKKPbhDZqhYcpMq98Jx4Xt8ar/TbzVWWaI0nQo5h7EZg6bTilTALuzCKrl
	NjsO5cld0gZbgb3zglMHdbUSj0McwWD6PzhcYSn5VjUgRHjcaAgfx2EwfC2dHiHtGV6LZHgW75c
	qZyRPhnN7rWiQTrhSbIbA1pyGISaryDo/jfhqlvpkOlaBpI/Cjs4xsAfFRI9IzXiWGKOAa7MKOG
	6G6zqGkxQtldbX/Yod91pP83AOrEYJqYHWW5MxVfbvdk+98PT/Cuj5v7BD5rFhb1LTeqojFEkJk
	In/8TOWKkkjHLMbSEscQna97nMxzC3bxpcDX4WdgnA5hk4EIxg1QFJN8wTbreKRe0j6Op9oIWSe
	iI=
X-Received: by 2002:a05:6820:858b:20b0:71a:f86d:a44a with SMTP id 006d021491bc7-71c29caba18mr2908198eaf.82.1796899071288;
        Thu, 10 Dec 2026 02:37:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:41 -0700
Subject: [PATCH v5 7/7] nvmem: u-boot-env: propagate cell registration
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-7-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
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
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023752_408203_2101439A 
X-CRM114-Status: UNSURE (   9.73  )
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
