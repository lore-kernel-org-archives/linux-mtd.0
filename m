Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC47606A68E
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q392vcHt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9rHzGJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RVbpGfFh+RojI23W988t3L/BNgPbr6z64WwNUsAthEg=; b=q392vcHt5esRJaAnMw/bbgPu2z
	VoV0fy/LO0TqkXJv2oaDzVNfDwVJ8DddqT4SSyk3l/Ewr0t0G6a+YShgAo+S0OkS2vDvpk3lDgoeu
	P1emdsC/RxaahJkqVM2ZQGvPhWEKfhCvElfDA/QqtZEE5IbSQ+gQpTGr47pzb2Nkr8ohFCSYJBJHb
	3CVJwKS43h+XDM7944+oa8qZF9FrDyrRtkG7JyRS+8O3LhuBMPXID48NOu9m+XGxwNKRMVco4wgD2
	XbquyWYM7T7AZ+xtfSFeg15y5LKMnoTheVxSxSpUm85pahncasEla7Ck77ceaa9L5uhwrEAOVVvgj
	qBMIE7qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD7v-0000000Fuuo-1ENx;
	Thu, 03 Dec 2026 20:09:59 +0000
Received: from mail-ua1-x936.google.com ([2607:f8b0:4864:20::936])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD7q-0000000Fut8-2lJV
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 20:09:56 +0000
Received: by mail-ua1-x936.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso40190241.3
        for <linux-mtd@lists.infradead.org>; Thu, 03 Dec 2026 12:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=RZUMDIuA371tHBhV8GrKcxXpN1MmS/x8FRLcVSIMjd2irDoXUdkxwV0t59dTU6cJiZ
         5GHzBtP9fJcW8JENrFiWhBE/yq3Ba8fykd+eNyZldgwcpyCBNbrhNnvULCo3tRyhz3qJ
         rvxUs4HlciyPF2dV8gemjORjtR06CpkKcqQnHBH97OeTgMXmi5Qx+II8512N3P2AbZ9F
         S2g2OHbnVP37gdWmoiMwFlzDMwkOEdi2IvhD19e+SmWiLqnQhCVzb8GukqhgFqb8MRUI
         tpigl6T9WpzjlWS0luOLfSc+VYGVFsMPDkXvIOqayu2Wy8MDQjKGUn1Kb3nBuJQAdlVS
         Zh3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=/rIsChxInHP7Je0/EiHwk9zORfQj6pMQ74T3xZOWcy0=;
        b=fXKkZoYA7hAxJMmucX4OHqIG8DbVJOY1bjJK+wZxRG2mF1U+eHuZG1OKsGKWg2dWX1
         GYgwFk0HWBIXuSFyqjVbVb+wHCnmUz73JI3hrjIoAYwPQUlq/sOjMTDNs6Rxs7WQ4On3
         EBY/uqj0uO6+Itqdfqq+jPFbzFbaTsBwOvCl1MWeAz/qxlkxHcqHRRxydWxVHfqmUAOL
         nnhTKv/pQf5NN9U4sShQ8X+i6+EK7Pw/tM2s4bYUWCDbBbrsOt/GwCu6h1cVbvoG/6bn
         XkmZs4yY0bu9e3y6SyVhOnMlJg4+2Vidu6Kppe3eZ1o8FuQiPH3wOXCg0KMqaGYIcOE1
         wdvw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=A9rHzGJG0R0mOFhDxG+s9UsZ1RiPDE3wi3VMzUHYiG+5Q4bFAxUJN6rKgE9E8EbMaQ
         8mk+9/UYbLO9cDR6uIcwu636+6n0FhVmyJhYU1hwKGWtGofTGufUA/r0udOBRyoLZ6Ty
         P5wXAxHPXA+Qt9Xe7WhU7eNrZhZ4jx7ctdpBrh+DzgkreYpxx+66+ieeNXo+z06ZRubo
         LpzeXFGrWY1wG7yW5KFWhvAy5Ityqi1DL+6BvVED3INaevV+z2vE/1Ig+tIi7wCdh23x
         j4jNZLTJW9frFABLxDpvLVuJSfGY585MikmK6Wg2XjJrcotw8NysnqvL3uhZV4NE9GQV
         hdNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=JgealL4P139xoas6o7650ezCfWia21P8FsTKkScyS7czy+s6kHUMJcqy7L6nR481Je
         syYkYgLPfZVbLLzMq6yIiP7B3Cl9lOpCoqhgu9EmxhpbPzNnKjOWWKdcOBulSdNbfSa+
         DXasBnMyEN/KnhgLl974y55uDtvqfewyLUAFJ1IFNiJ5rY9hjXvTE49qvsnHC9PCz6wr
         JzJBM9DZKC729ph6gJIKCtIrXkQrtJN2okatlJi+Rr4Iu5vUof8Pb7QfMyzr5O7SJcK1
         Ns5CcommZ0q70yMvlTkHw8LC00XGRcO5MS4oaUayuBHZbYhLc8X6QZ4k9FyjZI01p4y2
         bODw==
X-Forwarded-Encrypted: i=1; AL+hErGb+gsSY1ReFAl960S7xrusY758DyfQ7AZ+dpyTwHXY3qG4cO0+xZ/x58Pq7B4mqAN13q+l81/bnoQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z+lXUjhyOH3V0W5PWtMZUJ9wu7GdaI0gi436VaVRl61oVBuTnlU
	u9k7TGUyditFBNQ+k05SheMH6y8rP3qHH1AR+/RlH8i/CJk7JVaprYG1bbN6NJCOGe8HOQ3Wl6Z
	wetF52DGyWxUjbDojbKj7+a8tQvdmn64=
X-Gm-Gg: AZFdTZcKM0EUbnQg6EATCAEm9Fhb72e/8tNbE6XKTNcRreFaO4zV40fNWKNfCLqXbSy
	NRSyVbeE4PCGXtM4lZQj8z9fUnAje9bsBb+/TEylS45gCgg+sGzjU7k6kO6oxHOOz49IrVlN9P/
	YsbeKBncIHfTKoWD1t6ajDDjrxVzYNnq1LgYI3DvsvfeyKz40IVCKnvSjOqLZE3UUTWPk6oixon
	CLN1oSO+ulWu0lYcId/eWai8oWMWXJcwbLoH1Ll0K/P1L9Pzb2iPCx+n6r+bMmrKVXriuqP1jAb
	57KCUSZ/pPyU1pPX+4CjI2ZuCHfYOkUDJG0VeH59yZx0vT5wBPawdQovh3nTIkiJa2kPxYg+hj8
	lyEbl+9a4LMhneKNUMuLfYslTgK3RCMnRNx5RyEAfCiEz3i+DeQ6R/eQ/LHLFnKK/+b1wBL1hZc
	oEexSqRG5qhcehjfFXhHGrvF72w7DLLT6qvG4sDVZ/gtv5AxiYHqv1Y/bAXBFO60+YfYxsUL/fK
	zeOtJfApvt8oL7EfXEY/YXDOD4repbSflmHpbTJl2mraAMD4dXc
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_120954_725174_4CE80B2D 
X-CRM114-Status: GOOD (  39.68  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAzOjQ24oCvQU0gTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJh
eW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBIaSwKPgo+ID4+IE1heWJlIHRoZSBwcm9ibGVt
IGlzIE1URCByZWZjb3VudGluZz8gTWF5YmUgdGhlIHByb2JsZW0gaXMgdGhlIGRldm1fCj4gPj4g
b3JkZXJnaW5nPyBJIGRvbid0IGtub3csIEkgaGF2ZW4ndCBsb29rZWQgaW4gZGVwdGggYXQgYWxs
IHRoZQo+ID4+IHBhdGNoZXMuIEJ1dCB0aGUgY3VycmVudCBhcHByb2FjaCBpcyBjbGVhcmx5IG5v
dCBhY2NlcHRhYmxlLgo+ID4KPiA+IFRoZSBpc3N1ZSBpcyB3aGF0IHRoZSBNVEQgcmVmZXJlbmNl
IG93bnMuIFRoZSBjaGFuZ2UgaW4gWzFdIGRlZmVycyBNVEQKPiA+IGNvcmUgY2xlYW51cCB1bnRp
bCB0aGUgbGFzdCByZWZlcmVuY2UgaXMgZHJvcHBlZC4gSW4gcmF3IE5BTkQsIHRob3VnaCwKPiA+
IHRoZSBtdGRfaW5mbyBpcyBlbWJlZGRlZCBpbiB0aGUgbmFuZF9jaGlwLiBBbiBNVEQgcmVmZXJl
bmNlIGRvZXNuJ3QKPiA+IGtlZXAgdGhlIGRyaXZlcidzIGFsbG9jYXRpb24gY29udGFpbmluZyB0
aGF0IGNoaXAgYWxpdmUuIFJlb3JkZXJpbmcKPiA+IGRldnJlcyBjbGVhbnVwIGNhbid0IHByb3Rl
Y3QgYSBjbG9zZSB0aGF0IGhhcHBlbnMgYWZ0ZXIgZGV0YWNoLgo+ID4KPiA+IE9uZSB3YXkgdG8g
a2VlcCB0aGUgZml4IGluIHRoZSBjb3JlIHdvdWxkIGJlIHRvIGdpdmUgY29uc3VtZXJzIGFuIE1U
RAo+ID4gb2JqZWN0IHdob3NlIHN0b3JhZ2UgaXMgc2VwYXJhdGUgZnJvbSB0aGUgY2hpcC4gQXQg
dW5yZWdpc3RlciwgdGhlIGNvcmUKPiA+IGNvdWxkIGRpc2Nvbm5lY3QgdGhhdCBvYmplY3QgZnJv
bSB0aGUgZHJpdmVyIGFuZCBkcmFpbiBvcGVyYXRpb25zIHRoYXQKPiA+IGFscmVhZHkgaGF2ZSBh
Y2Nlc3MgdG8gaXQsIG11Y2ggbGlrZSBOVk1FTSBkb2VzIGZvciBwcm92aWRlciBvcGVyYXRpb25z
Cj4gPiBbMl0uIFRoZSBkcml2ZXIgY291bGQgdGhlbiBmcmVlIGl0cyBwcml2YXRlIHN0YXRlLiBS
ZWFkcyBhbmQgd3JpdGVzIG9uCj4gPiB0aGUgb2xkIGZpbGUgd291bGQgcmV0dXJuIC1FTk9ERVYs
IGFuZCBjbG9zZSB3b3VsZCBkcm9wIHRoZSByZWZlcmVuY2UKPiA+IHdpdGhvdXQgY2FsbGluZyB0
aGUgZHJpdmVyLiBUaGUgbWFpbiBjaGFuZ2UgZm9yIHJhdyBOQU5EIGlzIHRoYXQgaXQKPiA+IGNv
dWxkIG5vIGxvbmdlciByZWNvdmVyIHRoZSBjaGlwIGZyb20gdGhlIGNvbnN1bWVyJ3MgbXRkX2lu
Zm8gYnkKPiA+IGFzc3VtaW5nIG9uZSBpcyBlbWJlZGRlZCBpbiB0aGUgb3RoZXIuCj4KPiBXZSBh
bHJlYWR5IGhhdmUgaGVscGVycyAobmFuZF90b19tdGQsIG10ZF90b19uYW5kKSBkb2luZyB0aGF0
LCBzbyB0aGUKPiB0cmFuc2l0aW9uIGNvdWxkIGJlIHJhdGhlciBzbW9vdGguIEJ1dCBzdG9yaW5n
IHRoZSBmcmFtZXdvcmsgZGV2aWNlIGluCj4gdGhlIGRyaXZlciBkYXRhIGlzIHZlcnkgY29tbW9u
IHByYWN0aWNlLCBzbyB0aGVyZSBtdXN0IGJlIGFub3RoZXIgd2F5IHRvCj4gaGFuZGxlIHRoZSBw
cm9ibGVtLgoKVGhvc2UgaGVscGVycyBnaXZlIHVzIGEgcGxhY2UgdG8gY2hhbmdlIHRoZSBsYXlv
dXQgaWYgbmVlZGVkLiBFbWJlZGRpbmcKbXRkX2luZm8gaXMgZmluZSBhcyBsb25nIGFzIGFuIE1U
RCByZWZlcmVuY2Uga2VlcHMgdGhlIGVuY2xvc2luZwphbGxvY2F0aW9uIGFsaXZlLiBXaXRoIGEg
ZGV2bS1hbGxvY2F0ZWQgbmFuZF9jaGlwLCB1bmJpbmQgY2FuIGZyZWUgdGhlCmNoaXAgd2hpbGUg
YW4gb3BlbiBmaWxlIHN0aWxsIGhvbGRzIGEgcmVmZXJlbmNlIHRvIGl0cyBtdGRfaW5mby4KCj4g
PiBUaGUgb3RoZXIgd2F5IHRvIGZyZWUgdGhlIGNoaXAgYXQgcmVtb3ZhbCBpcyB0byBrZWVwIHRo
ZSBjdXJyZW50IGxheW91dAo+ID4gYW5kIGhhdmUgZXZlcnkgY29uc3VtZXIgZHJvcCBpdHMgTVRE
IHBvaW50ZXIgYXQgdW5yZWdpc3Rlci4KPgo+IFRoZXJlIGlzIGFscmVhZHkgYW4gbXRkX3VucmVn
aXN0ZXIqIGNhbGwsIHNvIHRoYXQgd291bGQgYmUgcHJldHR5IHNlbGYKPiBjb250YWluZWQuCgpV
bnJlZ2lzdGVyIGFscmVhZHkgbm90aWZpZXMgTVREIHVzZXJzLCBidXQgaXQgZG9lc24ndCBkaXNj
b25uZWN0IHRoZQpwb2ludGVyIHNhdmVkIGJ5IG10ZGNoYXJfb3BlbigpLiBFdmVuIGEgd3JpdGFi
bGUgZmQgdGhhdCBuZXZlciBpc3N1ZWQgYQp3cml0ZSBjYWxscyBtdGRfc3luYygpIG9uIGNsb3Nl
LiBPbiByYXcgTkFORCB0aGF0IHRha2VzIHRoZSBjaGlwIGFuZApjb250cm9sbGVyIGxvY2tzLiBT
a2lwcGluZyB0aGUgc3luYyBhbG9uZSB3b3VsZG4ndCBmaXggaXQgZWl0aGVyOgpwdXRfbXRkX2Rl
dmljZSgpIHN0aWxsIG5lZWRzIGEgdmFsaWQgTVREIG9iamVjdC4KCj4gPiBUaGF0IGNvdWxkCj4g
PiB3b3JrIGZvciBtdGRjaGFyLCBidXQgaXQgd291bGQgYWxzbyBoYXZlIHRvIGNvdmVyIGluLWtl
cm5lbCBjb25zdW1lcnMKPiA+IHN1Y2ggYXMgVUJJLiBGaXhpbmcgdGhlIGNsb3NlIHBhdGggYWxv
bmUgd291bGRuJ3QgYmUgZW5vdWdoLgo+ID4KPiA+IEEgc2hhcmVkIGFsbG9jYXRpb24gaGVscGVy
IG9yIGEgcGVyLXByb3ZpZGVyIHJlZmVyZW5jZSwgYXMgcHJvcG9zZWQgZm9yCj4gPiBTUEkgTk9S
IFszXSwgd291bGQga2VlcCB0aGUgYWxsb2NhdGlvbiB1bnRpbCB0aGUgbGFzdCBwdXQuIFRoYXQn
cyBub3QgYQo+ID4gcGVybWFuZW50IGxlYWssIGJ1dCBhbiBpZGxlIGZpbGUgY291bGQgc3RpbGwg
cGluIGRyaXZlci1wcml2YXRlIG1lbW9yeQo+ID4gaW5kZWZpbml0ZWx5Lgo+Cj4gV2hhdCdzIHRo
ZSBwcm9ibGVtPyBJc24ndCB0aGF0IG5vcm1hbCBiZWhhdmlvcj8gSWYgdGhlcmUgaXMgYW4gdXNl
ciwKPiB0aGVyZSBpcyBhbiB1c2VyLiBJIGRvbid0IGdldCB3aHkgdGhhdCdzIGEgcHJvYmxlbS4K
Ckl0IGlzIG5vcm1hbC4gQnkgImluZGVmaW5pdGVseSIgSSBtZWFudCB0aGF0IHVzZXJzcGFjZSBk
ZWNpZGVzIHdoZW4gdG8KY2xvc2UgdGhlIGZkLCBub3QgdGhhdCByZXRhaW5pbmcgdGhlIG1lbW9y
eSBpcyBhIGxlYWsuIEZvciByODUyLCBpdCdzCmZpbmUgZm9yIGFuIGZkIHRvIGtlZXAgc29tZSBt
ZW1vcnkgZm9yIGFuIGVqZWN0ZWQgY2FyZC4gV2hhdCBtYXR0ZXJzIGlzCnRoYXQgaXQgY2FuIGJl
IGNsb3NlZCBzYWZlbHkgYW5kIGNhbid0IHJlYWQgb3Igd3JpdGUgYSByZXBsYWNlbWVudCBjYXJk
LgoKPiA+IFdhaXRpbmcgZm9yIHRoZSBsYXN0IHB1dCBkdXJpbmcgcmVtb3ZhbCB3b3VsZCBpbnN0
ZWFkIGxldAo+ID4gdGhlIHNhbWUgZmlsZSBibG9jayByZW1vdmFsIGluZGVmaW5pdGVseS4KPiA+
Cj4gPiBXb3VsZCBpdCBtYWtlIHNlbnNlIHRvIHB1cnN1ZSB0aGUgY29yZS1vd25lZCBNVEQgb2Jq
ZWN0LCBzbyBhbiBvcGVuCj4gPiBmaWxlIGNhbiBzdXJ2aXZlIHJlbW92YWwgd2l0aG91dCBrZWVw
aW5nIGFueSBkcml2ZXItcHJpdmF0ZSBtZW1vcnkKPiA+IGFsaXZlPwo+Cj4gWW91IGNhbiB0cnks
IGJ1dCBJIHdpbGwgZGVmaW5pdGVseSBkaXNjYXJkIHYxJ3MgaWRlYS4KClRoZSByZWFzb24gdG8g
dHJ5IGEgY29yZS1vd25lZCBNVEQgb2JqZWN0IGlzIHRvIGtlZXAgdGhlIGNvbnRyb2xsZXIKZHJp
dmVycycgZXhpc3RpbmcgZGV2bV8gY2xlYW51cC4gVW5yZWdpc3RlciBjb3VsZCBzdG9wIG5ldyBv
cGVyYXRpb25zCmZyb20gcmVhY2hpbmcgdGhlIGRyaXZlciBhbmQgZHJhaW4gdGhvc2UgYWxyZWFk
eSBpbiBwcm9ncmVzcy4gVGhlIG9sZApmZCBjb3VsZCB0aGVuIGtlZXAgdGhlIGRpc2Nvbm5lY3Rl
ZCBvYmplY3QgdW50aWwgY2xvc2UsIHdpdGhvdXQgbWFraW5nCnJlbW92YWwgd2FpdCBmb3IgdGhh
dCBjbG9zZS4KCj4KPiBUaGFua3MsCj4gTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxp
bmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LW10ZC8K
