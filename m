Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C786606A6A6
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8zPko9d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAp9ynZv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k5CAmZUeOwRddqbluasHVEbC49Vr+6Iam1QSco3ec5c=; b=O8zPko9dvO1W7usIUwvZ8dGu+Y
	eGSMrU3KTuleEd6Sd54pWuyO8eerkj0uKWPDZChpQ5DEzrar6lf8A/ofLv+fzd9sjYiQaAOqFb90+
	TosktBpRu4WEYutheCosSmYB7Zjqp6UugT+QtjGI/kFFTkt+L5SETN/m8a58Bk/vrJByk7wu4XWim
	8F8GHadn0oHo2ONr90ikbYXysvzd0JkvLDpUtYqt2/umTPGn1UIuP7zx1YG8VS1FJr71eNEGVtBPu
	Qb5t25HTYnv5iXQ7Stht15eJrxQKT/MFZK85rAH8aD3SNR4atuS+tKiyTupfJ/Me9Ej1ZCg5ypzx6
	ylNkkjdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8M-0000000Ckxc-0Ysw;
	Wed, 02 Dec 2026 20:40:58 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8I-0000000CkuC-3dYt
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:40:56 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3094395e9.1
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244051; x=1796848851; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
        b=fAp9ynZvOFsw+KcVAoYZ7V9jGUJ7NbZV7RmL4AGo0Ipy2vEeTxwqAqiDUTUUCSamah
         y5Iv9m10p8nPIRLPB84VhqtBHu1eBfY+F7GZgNqHcIdD74tMZd4Rb3aBXq3+c7SKhHGy
         /SDLB3BUpzqkBqcZwBVgFzZtLaQv41F5t6l34w0g3eCqUb6hZhPcrPDxYNSy1UP8JScb
         ZRhfe2FuT/DgmWPtWoXUB5jNQGNGVkcUTrc++U5TQH/oOSNfffv+vSuJjgyf1CJV6OvQ
         FyHHqJAOpZdG0TTaAODz9agTZSnsubgwwbAbVGjYvOqwDifOmm+z5ZNqX/5uYymPRSg8
         I24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244051; x=1796848851;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
        b=jKLQz5UuR2z/s7NEZIcXFDwu6euG+Xy0pCLzw8dV0iIk9Y9UQlCLuVFG7ZvcSuEM45
         DdiVnWQU0d/P+gayBASxAxmVKvIcLnscRQJPTEu2Hjw2quMoVf0ILKhGzy5RWfwuvi/h
         5S2+0N1TC1GPZYOdDpTQ/ZSkLw5ffwVQV1jujJBS2uO8+z4bwglkPAKTm7eoGR7im43x
         kZ6sI/K20qTzjHcY5HP1OAHfB7PxeBxR5m2zjbkh3dtwq8yS2Z5Y8PiykRwHMFSHZrIU
         ZHPMC4sjRTTwedFBkxR4IZFUzFWF9WrcatUyvnwBoJw9+Dd4CzmaIiYjipAFsBu/y8KQ
         Lkhw==
X-Forwarded-Encrypted: i=1; AL+hErE0JH+KkAkL6/FxG1eTTjcE0C/JbpXYNlkfYmhx+ldWQfKxvUEy85aFXiK7BdbakHFgr9c1SdW8B3g=@lists.infradead.org
X-Gm-Message-State: APuU4Z9dNxTwWiMu4MTiGkD0IDHW5/5++utKpNimG0NKCughWvtBaOK0
	UG5g/XxlK5Ydkqh8BRkqRBr7aOZDfFicIMBb1rs3VdTcs3KsUrXkXY0j
X-Gm-Gg: AZFdTZd3ksU+ovdqtzX23K/XyIbF0WRGEApMO9xqbrmmqNuwkOUgn28OidwLae7B5fl
	XcpOOKW66j1ce2+HfigrH3XEyL8l+HbYS1OSP5f0qLDU2BCVBWKcdGNWYwsYGrELZR/RbPoGpxv
	ouSf2JKLeFHLfpzjTR4redwbXpJekJOT59Ym79iTTSJlNMvwlFq0d9LWfjpT9iOS3fehK8pPsfw
	XUyd5nGcsHeq2Gf0d6r6o7br6zQ+P+7CRRPntlEJ+HFrdL2+3MLP8NzxICgU5PvXTSPkrhz5gH5
	diyMvOYpwW25cFOObnW0enjf7Bdf4v02ouerDNvC6OVQAuakVgSQlzDHn0Vc8lqGdQNCWtfBToe
	P8SLDvePyq8Ku3teDkvXivI6Q282DVwmgEc/lWgUaoQYCAmnc5XvbOqsHLP1p+EaDUDuf5VH1t7
	XTz7iFyzkh6UXed3QEzU+EAkVrfY86+XvcSNHzEmV8Wom6apIn7QbVmR2ylPhX8vbb3D2yEJaCY
	Yl8Dl4L1nPq/zD9cvRbKrl2ZGVfdwAxn69NONMNLoQ98GVieaIMSwrO0owNm4PKdioBOhEbuWTA
	N9nKGLbgSD0DLZl2ZzZub13xTZuM4XvHdfuyob1A2umSrVsXpp2nrBtytnc=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr43140275e9.14.1796244051205;
        Wed, 02 Dec 2026 12:40:51 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:50 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Subject: [PATCH v2 0/7] spi: spi-qpic-snand: use generic code from the
 'qpic_common' module
Date: Wed, 02 Dec 2026 21:40:35 +0100
Message-Id: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOS27DMAxEr2JwHRUi/amcVe9RZEFJdCIglhPJN
 loEvnsUp/suh+C8eQ/IkoJkOFYPSLKGHKZYAh0qcBeOZ1HBlwykqUNNRt1vwakcOXq1ZFFuGsc
 pqmGJbi7VrJAsmsF9MkoLhXJLMoSffeH79M5J7ksZmt9HsPzHCfOxQie9FaqdloZt5532g2HHx
 C11tmfxTd3qmuDFuoQ8T+l3l19xh+2eqPt/PVdUWqGYTqOQt6b5Oo8crh/lEU7btj0BCv9ASho
 BAAA=
X-Change-ID: 20261028-qpic-snand-use-common-functions-12b18fc7a1e5
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124054_992951_C858F87D 
X-CRM114-Status: GOOD (  10.18  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit cfae2182fa7b ("mtd: rawnand: qcom: move common code to the
'qpic_common' module"), the 'qpic_common' module provides several generic
functions which can be utilized from the 'spi-qpic-snand' driver instead
of the locally implemented code.

This series converts the driver to use the common code to reduce code
duplication.

In order to make review easier, there are separate patches for each
functions and another one for reusing the 'qcom_nandc_read_stats'
structure.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- rebase on tip of spi/for-7.5
- rework patch 2/7 to remove dependency of change-id:
  '20260922-qpic-snand-fix-singlecw-readloc-c4c89b4369f5:v2', so the series
  can be applied without that specific change
- Link to v1: https://lore.kernel.org/r/20261109-qpic-snand-use-common-functions-v1-0-1e8601e2db84@gmail.com

---
Gabor Juhos (7):
      spi: spi-qpic-snand: use the common qcom_nandc_check_flash_errors() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_page_read() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_page_write() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_cw_write() function
      spi: spi-qpic-snand: use the common qcom_nandc_set_read_loc_first() function
      spi: spi-qpic-snand: use the common qcom_nandc_set_read_loc_last() function
      spi: spi-qpic-snand: use the common 'qcom_nandc_read_stats' structure

 drivers/spi/spi-qpic-snand.c | 137 ++++++++-----------------------------------
 1 file changed, 24 insertions(+), 113 deletions(-)
---
base-commit: 1ce9be23c0e4ab6dc0df8aca2a526b9aed435032
change-id: 20261028-qpic-snand-use-common-functions-12b18fc7a1e5

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
