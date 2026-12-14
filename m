Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE80606A68F
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amKUtgB1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ext3iArg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ORQhHfCKTksy1GXR/4H5AD5EpvwHPliVuSd9+jJEvR4=; b=amKUtgB1WjnpaPAUhLXpqfL6Q4
	a0+nsHOPR7j48/hnJbgIEHR60+scHAfKWUzHA8/35tV7QoBtK2a07Oh8c5+zPiN2xrLLvuimPChLa
	cUFxF+9JFKz/AfEfqXdX7JM858f4RJOv5DX1tAjUnW3CbGuZcw2iDhgvYwZ3YRnI38JAvaTrgzxl/
	ZMz57cbv5IfoaA+tEivk+nYAlZCW8GscNigGE+Ruk7uvLJvlzwN6/IgpCgSKVmOdC0JjvJFOGDTgb
	qDZGUii/ilA0RfzVKkEkXZtlH9am+0+NpJNGIyXFhVRXaeOpNMTIUMCu/uhNSjI6d96P+HBXmlVBN
	Hdqp8WAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35K-000000074eY-1QPq;
	Mon, 14 Dec 2026 10:15:10 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd35F-000000074Xc-3imW
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:15:07 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-847ac7ccd85so2923031a34.3
        for <linux-mtd@lists.infradead.org>; Mon, 14 Dec 2026 02:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243305; x=1797848105; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=Ext3iArg/kz1/Q4dV0X323fUxelOMP36kGnefmbwd+ruS1iBdRsEsc5HPM4Z+V96nP
         PaFKsl0t91fTlnIM0KxqCx703L1JzlUYHn16Lar9vbe4AI8i1jLJdcWSCaFcEnt9ViQ6
         s+GVw3KbL+w58M+nfxk4cqyVmDIjunhSgUdSXtvsxwl7oFvxHNrY9hNbIhZJPKb5QsgF
         NKl+GRTEq26viP5BijtIeJoHfo9K/ApiPBeL+8tW99Ea4/gpbml6iIDFp2h/JldnRr+U
         uiG2SofVqrEOsUy0P+ojLggxntPFwuAnhdAmLTtnaooZLS/TPKf/X6vRQyJcRkGVkahR
         1Img==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243305; x=1797848105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=1sq1KMH+tNP7rKuiPmXtfvy80XcP2DMb0VGPhw8y5ecOr+bhxdtjCe3nzTUjC8wHiu
         d6sdlwFQcSn/vXUVPHZM87rP8Li2i1lJwjgPi+PXsj/zk5wUKYPsa7+j3Oq8uYLt1orX
         X7ThOW7m4W1Gb7EduHOuASp7+JJqwqJcZc7VWIJMeRbu4kzhCP+T57bREMEt7iQaYAhC
         qqILF5Y14w+pLzsO8AJd9bZ8cZWIDNxO7AL9C7Mc5cbHV+CBn8hvbbGZTlhTuV1TbjpU
         P56MupgbkotCU2y9qt7Ie4WEhx+/n9UznYu3J0u3EqBD0ZNPVFJBTTjl4pCeQD5/xiXj
         NmvA==
X-Forwarded-Encrypted: i=1; AL+hErEKtxnGrRY+axmehtSFk8iZWNQpmleBpw0evZPjazkc28zq2TCeXHpseFrFCNsicKsYVvW8JDo+wuk=@lists.infradead.org
X-Gm-Message-State: APuU4Z9+USDOpELbAVsuuK31uR3QTzTYDFPqfaffnlqs0HmhorXnDJpP
	+OZlMW071VeLj1QphK6BuRBy2uw0tVw/1wTipNYc2cJ+4MwVMl4zT7+B
X-Gm-Gg: AZFdTZfMjt4XOHX2vdeLTHvEu96IF5z9PT72VYK3QjSMno3wOC3uDL7eDTShnoEq8wZ
	GsoJ5rwhZLyMywySmz9NlyREE5OC6+73AV8lCMF1HscE8f2yxBb3NsvfqnefHocCFKAjTO4SWJj
	MyxzUemBmCuftFbmcPQ9PXaiPqzCWXnrtmNYZMZdr1TqP2AtU4ZHqjkN6YfLMgeRhdhLGrsfaS8
	hu39Ner9eiLkb5p/IZ3hcX7tuUfmHo3sHQdyMh9zEeAMCUIal3hinDUjNpwYBbHF21+TTsJEfcx
	4kqSv16fOSit6+sToryEmsDsx8yal7aqkuAHP2WGeCnuNO29fZltgskIGgFedyPk5qxOiF5yXtx
	xtCP8dE+GJU5PotfncX064gyvCeDf8Vgk5r99SuZo12JekuCDhiuzvwOtrXs11Ot3TzusRZyh8J
	G6Sfbvx5/yOH5tJSjABfxzkiFh+7EJDNiP3rfG/3h0nFsLmggk/FOfUiLcK9QMqbQlrnTV9Tzcz
	vx75fgwTNSIxiFqcO5P2b9aL4qtXBuc8h1/WJ+fqnBoYIuOb/MUqPpFwZZLM/wl9XM+AaqKMo1M
	vNd4heT4dOS1SbM8qfo/pHLhiMIEVYOnMA8McLKxaaAzlXtJdeQEmEa3sMWwTbKQ0Sqkvu9KorX
	f+PL27+ecFsy6IKNlR+HoU379/Yj8C54rkLnE+NZxTtnE7XTnXzmbn69DR/notrMNSQJA4gYVRl
	EQj+R04q44o1nBQHZHBzAVhe/foT1GqOsChWKx42J42BjGr54fX2igKlhRQtkdU/JHhFqXuqIPY
	HOCwBL/pIuN7k6+wl0J8fhV
X-Received: by 2002:a05:6830:82f5:b0:863:43a6:24e7 with SMTP id 46e09a7af769-8646f77066bmr8603081a34.23.1797243304796;
        Mon, 14 Dec 2026 02:15:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:54 -0700
Subject: [PATCH v6 7/7] nvmem: u-boot-env: propagate cell registration
 errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-7-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_021505_934823_0A3AFB85 
X-CRM114-Status: UNSURE (   9.74  )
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
