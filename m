Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B30606A336
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YfAbvrFp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXIjosHU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ORQhHfCKTksy1GXR/4H5AD5EpvwHPliVuSd9+jJEvR4=; b=YfAbvrFp1NbRt33ikzwAAhLTU6
	naUdlGHPDzCct0sIihRft3/xEtT8K0AnjjPJCYF384QmT7rlsb3QV2XYOEx/YEPrUINdl8T1YttMU
	OYuMHPXJf22r91QIfbfo0Y5Q7qMHpDSSjGJfn6x99PJxrESqCeATkTPtuHlwBg9NAiqEOAltZG39u
	riTgs44JuyQcbd0Vrk/j7E/Ky7QaZBX97rd03oOv9Av9nMXr4ZC2LwSuCeztNfWD4AbHvf7eLJ7IM
	m11YrfPhPxnfgFnxiP9OG00/E09P3T7Bx2UdwWE62yqlTnLYSePkrPUG0VXvu6iZc8Veu2MhkmrBF
	eBi6qIrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvl-00000007bdF-2wH0;
	Mon, 07 Dec 2026 22:11:33 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagvY-00000007bRx-3foF
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:11:22 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8629fc8ad64so1987926a34.1
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 14:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681480; x=1797286280; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=oXIjosHU8iu31Tir4uVeX5YPbWidsHX9tSv3R+KptKy8PklcCUTfCzv/rX7MTscsl6
         swERRJRj0/+xc0iNq7wsdcQ+HSz/BqERPwYLk7uR2sKxesL8RfDidSyVFDKW7p/bf8nb
         1HY+p8D4mdEJtNZ+VTp37DS4CVKow+iH4lMnJhd8CJjw3z00EGyetexqGkZ7spbK/tKc
         BtpoynlB9ogpcBa8Z5xnLusYxiGF7Nv05hOfbmMfbir+XJebzZ/npb7QzWNqgMXlQ7lI
         tTxoxiiv8Ish2P+F0+M6zZkFZOVBdacTgYnDgkUE9/X/LjnLMXidtpkP5+yxFuuMd4et
         QS3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681480; x=1797286280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=n69i9IXk+CPuWW0s4lrvy88qOuip9oRtIhRfgzqsXH+EVs1DSdoilMcs7oJ7Ar3prC
         3UC5wg6pXAqSzSNgIxbtn0oaPJPi59CGsEa29uObvt3gh4h7yLJmD5Gy0YVvcw0r8/hY
         tjY60PkQiZXOGSApRyKOp5YMHnkdpu7qJggXkNeJQdqQ3FqA44orokNx/dMDXtKDMcOt
         iXaS4ft73xDpTNdktQVFQbaTqQ/yLwDRrsrRsqC1MNdtPoZqMajeQ8i5yEmYi1ZnIO70
         Pz8mUKWm4VzEJgniVF6X0WIi9GzlYWh6LOfryT+kKn/iwtd8tDShMuExTk8DpVUyPtmf
         2FTw==
X-Forwarded-Encrypted: i=1; AL+hErETBmziVG7FTnk9kQ9LZc3dsVcOprctR3fJwAK4hUtUFd36mXUybz4U6T1UF22JO2gH1VD8bqyQ7XY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9+AWTqQ6GrG8nqH5MrkIrFgNkO11G7+ipAxoYcNbM/Zpw1fAYl
	VErAj1VmmbWfri2XiiIrsEkyZ9bJeDV+Sa43lPRTI/hkJ5lmLk43sVq0
X-Gm-Gg: AZFdTZeERuvt2jq7DpDo+7yK7SdJSikccWFi7h8tDPUQqwEOhdzMKZ35HaF5mhbcMBC
	JfnOtKKPh5VdwxD2D3H6YGSoqWWsah/kQ92ixhtYDRNpH1LGjj2yDPFfRLq+2wR/OfdbmdT2w8T
	D7MjlXo2V17uv9cr0PoWrEviFtDpGf9YcTu8JhmTGsqrlcqGR0Wl7R12nVMfSo6JYaLO6Y+I4pM
	wroPhgGCOyrw/k7YVE2hbL8G0IIOnZVmgduPlvjqdEp/dOORvhWOQBOz/15E9AkGpKt1zXRMeeE
	XPmcpWdhzSh6yhTUeFuhgPDOeEK3v8zs0HnlzLhaoZ+DlFsWdpXllL9H98/zNgPCV7s52+IXhvw
	X919eXTz9x/gDJKBDwAAowHNCgYwPYqcY0TuChLXIpNB8HOyVupUPCPM1DVVSxd4ANXLMactHEU
	fbhJz+vOyB1jgmdCp2HDJm+xFbbAkxRgfvjvtEvP298zgqwpEGPVqoKfg/Usttw0KSINsSuoyYs
	fCvDn5tPfN5hISFW7Jwk5gA7vBwmkINNFdJkDs1NZAoVvEP6YuOmXIjOwqiafYtfLCyhmhdC6Wx
	N/81WJKBQZMtDrthZ6LMhJT8b/e1PkbEIPtphXGw/vmMS369xyMfJru7/PeTj/VNSRVvJTcf2I3
	xki7lpOcIV3+NlyuJxm4S1W4sy12Pyp0XQ9yFnwYL8UfQl8xGw9iy5MAOnG5XXqiWArZEZVSmJZ
	HKChT4Kutz+ljyktBDXqw1oeHYbeenlEPunp8qYFXJjG2CJZHSkvTRVE8=
X-Received: by 2002:a05:6830:922:b0:862:c4ae:7fe2 with SMTP id 46e09a7af769-863f895d694mr11087819a34.4.1796681480043;
        Mon, 07 Dec 2026 14:11:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:07 -0700
Subject: [PATCH v4 7/7] nvmem: u-boot-env: propagate cell registration
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-7-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_141120_935841_F93DFBB6 
X-CRM114-Status: UNSURE (   9.91  )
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
