Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E806C606A689
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 14:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=byw/TzQH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGos87gB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=96dKT0pxLU+gYtRdVEINCr4CtIcNksEuaM/Etnx74cM=; b=byw/TzQHHBYgO4tXyyv7H8jOkq
	O7J3BCMP8AHAG5mRzX1AdAASpQhPLoyMXdCEcGP42x4KR9qLKK9laJ51Vee9qP03ruwi4fMEtqekh
	Nh22N4dCoCMOpry4woJDeiCXfyPW8p7FtJOL8D4S79snosdHGDsTxJ6B2zz/7q0kAgZYQYcgX1FYk
	aj8eo5L9eJX8djX7RwWANaoxrFUSursE/sY4/Fdw7nIB8UKT9TtkefNE6+CGMCXrmHLL67jMSZmEJ
	O5hPgJkC5ydyHi+gb/qWnjnK8ecHS2M0gRIwBL8lBm6k61cNlHoIrt+rFeEYNarjaHSx+PTg88jkI
	dH0CF/aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtT-00000000WOa-2g9v;
	Fri, 04 Dec 2026 14:04:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtQ-00000000WN3-145j
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 14:04:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0570D44752;
	Fri,  4 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393047;
	b=gBgJi5jp3mW9yRbs76KOWZdqVJbAQeXKXyxTwRtpv0o8fRDlsyVKpVmrb+F2RgizCA5V
	 2c3PsxoAsJRBzEJPq8ApycvKIQIbdzdmvsrCWhPmuC0a3Jtx0C+iIKALnbOTUx+7M2AfG
	 VU0IdSwlabJ4N2ckASwAcPICQL9lnom6D6sPTS7KFoMb9n9WWsPxRjHa8lNiObXwgBur2
	 RUFcZP9xkvCZD7aZtkDsGFFiuIMmxJz8nN2QLeFDuEDR+vJIaCaHohtMFeHOdALrplMPU
	 Oxat7PiTeeysGO4Og2yNn8oZOmJETR7EmcrGAjBPY4nHbbL9VYYlZZHjXBql0kJ+Ydg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCpO8stXqY/xd+5ooUl72dMcM9eFKYNAeAV3XumQYJc=;
	b=TJDkf+s8ZuQ7snhNcibMdZQXnxFz4W8LeNEkLpNklamKi48bICrzOEQhGT/h3s8O8/MC
	 N+Qt45CVrMkeAVrcuHKtXSPbCniW6yYMKUwX71vHdaeH6XWRnNMUw8PlDT5M36TW0b+Ww
	 8Sx0k0yqPKHF/9tdJkumJbu4dFa+Cv9dkgu6xreQrdsWrKdET6D4c4H+GH9DIxNjVqmxf
	 xTomwldYwJt6Uo2uSNEy2IZwQOQn7ZljdV4nqAQrNd5Q2xx5BigDYGRvmNu8ojG3v0HoO
	 WHzR+AxYwM2hMsrE/w0HaoEqo0Ukm7CDaEnF44rT4MfRsyOHe1jGDOHMbNELZQ6uepQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB5E41F00937;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393047;
	bh=cCpO8stXqY/xd+5ooUl72dMcM9eFKYNAeAV3XumQYJc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YGos87gBKTdpBBlyoLsQ/4TgTBiQztk4BK04AqZ3zuE86Dl4UG1ayfLH3OuNDwCOi
	 C0P2HwyBY6i2Y+wyH8maH1qfxA7xDWTKYlGQVKG47Du8+k5YxihvyYaJJ7+bTkbp93
	 Kg6fAE7ehJvYwDL0TZ7Tilm+QKxkmdFMZKLUoCIphh6uwOEKUwU6rU5fjBeAcomdUG
	 NpTq1HluI9xfG4GH18LduHMUotPDdzknIEUhxgfGzEu03Ty/qte2O0j2BpFmuEkqs4
	 67SjGjVEiV6VsQbYJ0PREc3zuZMCz9uWzV/0pJjoYLtQzqLIrx/hxfCYk7JgXOmOOD
	 ezL9bLVVo2QRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B6714DB2C;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:55 +0300
Subject: [PATCH v8 3/4] mtd: rawnand: Add Cortina CS7542 controller support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
In-Reply-To: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393032; l=26483;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=qlT/sMRs/VrkH1sXTLDZaTabWuR0UOa5gLE001cvlBo=;
 b=16rdSvhmJtiB50WBxPS7Ct4OIGof9QZ2m1ji02UIzhGBv4fR1t7Dy4G43bwHeJ2sZB0/t5BxP
 QvX4Q77q5aNBQKaGHxbt7MOZ0zwEa127N25YUNHcrZ7N4n8xm3Om2nN
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add programmed-I/O support for the CS7542 NAND controller. Use the
NAND operation parser to validate complete instructions and populate
the native command, address and data registers. Transfer the requested
bytes directly between the controller and the NAND core's buffer.

Reset the controller at probe and program its default asynchronous bus
timing. Keep the AXI clock rate fixed while the timing is in use.
Poll the controller and the NAND R/B pin with distinct timeouts.

Keep the existing 256-byte Hamming step and OOB layout used by Almond+.
Disable the on-host Hamming and BCH engines for software ECC and for
raw NAND operations. The initial driver supports one 8-bit target on
either of the two hardware chip selects.

The flash controller is fixed. An open MTD device pins its module, but
sysfs unbind bypasses that reference and can release the live
controller state. Suppress manual bind/unbind until the MTD devices
can be detached safely.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/Kconfig       |  11 +
 drivers/mtd/nand/raw/Makefile      |   1 +
 drivers/mtd/nand/raw/cs752x_nand.c | 756 +++++++++++++++++++++++++++++++++++++
 3 files changed, 768 insertions(+)

diff --git a/drivers/mtd/nand/raw/Kconfig b/drivers/mtd/nand/raw/Kconfig
index 1f4053e53..d4796a7f1 100644
--- a/drivers/mtd/nand/raw/Kconfig
+++ b/drivers/mtd/nand/raw/Kconfig
@@ -12,6 +12,17 @@ if MTD_RAW_NAND
 
 comment "Raw/parallel NAND flash controllers"
 
+config MTD_NAND_CS752X
+	tristate "Cortina Systems CS7542 NAND controller"
+	depends on OF && HAS_IOMEM
+	help
+	  Support the CS7542 controller with programmed I/O, software ECC, and
+	  hardware Hamming ECC compatible with existing Almond+ firmware.
+	  Transfers use bounded polling and the native command sequencer.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called cs752x_nand.
+
 config MTD_NAND_DENALI
 	tristate
 
diff --git a/drivers/mtd/nand/raw/Makefile b/drivers/mtd/nand/raw/Makefile
index 619760138..3562f8940 100644
--- a/drivers/mtd/nand/raw/Makefile
+++ b/drivers/mtd/nand/raw/Makefile
@@ -71,3 +71,4 @@ nand-objs += nand_micron.o
 nand-objs += nand_sandisk.o
 nand-objs += nand_samsung.o
 nand-objs += nand_toshiba.o
+obj-$(CONFIG_MTD_NAND_CS752X) += cs752x_nand.o
diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs752x_nand.c
new file mode 100644
index 000000000..690067b9b
--- /dev/null
+++ b/drivers/mtd/nand/raw/cs752x_nand.c
@@ -0,0 +1,756 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/kernel.h>
+#include <linux/slab.h>
+#include <linux/module.h>
+#include <linux/sched.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/mtd/mtd.h>
+#include <linux/mtd/rawnand.h>
+#include <linux/mtd/partitions.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/unaligned.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/of.h>
+
+#define CS75XX_PIO_TIMEOUT_MS	100
+#define CS75XX_NAND_RESET_TIMING	0x00041703
+
+#define FLASH_STATUS		0x08
+#define FLASH_NF_ACCESS		0x28
+#define FLASH_NF_COUNT		0x2c
+#define FLASH_NF_COMMAND	0x30
+#define FLASH_NF_ADDRESS_1	0x34
+#define FLASH_NF_ADDRESS_2	0x38
+#define FLASH_NF_DATA		0x3c
+#define FLASH_NF_TIMING		0x40
+#define FLASH_NF_ECC_STATUS	0x44
+#define FLASH_NF_ECC_CONTROL	0x48
+#define FLASH_NF_ECC_OOB	0x4c
+#define FLASH_NF_ECC_GEN0	0x50
+#define FLASH_FLASH_ACCESS_START 0xa4
+#define FLASH_NF_ECC_RESET	0xa8
+#define FLASH_FLASH_INTERRUPT	0xac
+#define FLASH_NF_BCH_CONTROL	0xd0
+
+#define NF_ACCESS_EXTADDR(x)	((x) & 0xff)
+#define NF_ACCESS_WIDTH8	(0x0 << 10)
+#define NF_ACCESS_WIDTH32	(0x2 << 10)
+#define NF_ACCESS_CE_ALT	BIT(15)
+
+#define NF_CNT_CMD(x)		((x) & 0x3)
+#define NF_CNT_ADDR(x)		(((x) & 0x7) << 4)
+#define NF_CNT_DATA(x)		(((x) & 0x3fff) << 8)
+#define NF_CNT_OOB(x)		(((x) & 0x3ffU) << 22)
+#define NCNT_EMPTY_OOB		0x3ff
+#define NCNT_EMPTY_DATA		0x3fff
+#define NCNT_EMPTY_ADDR		0x7
+#define NCNT_EMPTY_CMD		0x3
+
+#define FLASH_START_REGREQ	BIT(0)
+#define FLASH_START_CMD(x)	(((x) & 0x3) << 12)
+#define FLASH_RD		0x2
+#define FLASH_WT		0x3
+
+#define ECC_RESET_ECC_CLR	BIT(0)
+#define ECC_RESET_FIFO_CLR	BIT(1)
+#define ECC_RESET_NF_RESET	BIT(2)
+
+#define FLASH_INT_REGIRQ	BIT(0)
+
+#define ECC_CTL_CODESEL(x)	(((x) & 0xf) << 4)
+#define ECC_CTL_EN		BIT(8)
+
+#define ECC_STS_STATUS(v)	((v) & 0x3)
+#define ECC_STS_ERRBIT(v)	(((v) >> 3) & 0xf)
+#define ECC_STS_ERRBYTE(v)	(((v) >> 7) & 0x1ff)
+#define ECC_STS_DONE		BIT(31)
+#define ECC_NO_ERR		0x0
+#define ECC_1BIT_DATA_ERR	0x1
+#define ECC_1BIT_ECC_ERR	0x2
+#define ECC_UNCORRECTABLE	0x3
+
+#define FLASH_STATUS_NSTATE_MASK	(0x0f << 8)
+
+struct cs752x_nand_host {
+	struct nand_controller	controller;
+	struct nand_chip	chip;
+	struct device		*dev;
+
+	void __iomem		*iobase_fl;
+	u8			cs;
+	bool			use_hwecc;
+
+	u8			*ecc_calc;
+	u8			*ecc_code;
+};
+
+/* The controller sequences complete transactions; do not split CMD/ADDR. */
+struct cs752x_nand_op {
+	u32 command;
+	u64 address;
+	unsigned int ncmds;
+	unsigned int naddrs;
+	const struct nand_op_instr *data;
+	unsigned int waitrdy_timeout_ms;
+	unsigned int delay_ns;
+	bool wait_ready;
+};
+
+static inline struct cs752x_nand_host *to_host(struct nand_chip *chip)
+{
+	return container_of(chip, struct cs752x_nand_host, chip);
+}
+
+static inline u32 fl_readl(struct cs752x_nand_host *h, u32 reg)
+{
+	return readl(h->iobase_fl + reg);
+}
+
+static inline void fl_writel(struct cs752x_nand_host *h, u32 reg, u32 val)
+{
+	writel(val, h->iobase_fl + reg);
+}
+
+static int check_flash_ctrl_status(struct cs752x_nand_host *h)
+{
+	u32 val;
+	int ret;
+
+	ret = readl_poll_timeout(h->iobase_fl + FLASH_STATUS, val,
+				 !(val & FLASH_STATUS_NSTATE_MASK), 1, 1000000);
+	if (ret)
+		dev_err(h->dev, "FLASH_STATUS busy: 0x%x\n", val);
+	return ret;
+}
+
+static int wait_reg(struct cs752x_nand_host *h, u32 reg, u32 bit, const char *what)
+{
+	u32 val;
+	int ret;
+
+	ret = readl_poll_timeout(h->iobase_fl + reg, val, val & bit, 1, 2000000);
+	if (ret)
+		dev_err(h->dev, "%s timeout\n", what);
+	return ret;
+}
+
+static void reset_ecc_bch_registers(struct cs752x_nand_host *h)
+{
+	fl_writel(h, FLASH_NF_ECC_RESET, ECC_RESET_ECC_CLR | ECC_RESET_FIFO_CLR);
+	fl_writel(h, FLASH_FLASH_INTERRUPT, FLASH_INT_REGIRQ);
+	fl_writel(h, FLASH_NF_ECC_RESET, ECC_RESET_ECC_CLR);
+	fl_writel(h, FLASH_NF_BCH_CONTROL, 0);
+	fl_writel(h, FLASH_NF_ECC_CONTROL, 0);
+}
+
+static int cs752x_page_op_begin(struct cs752x_nand_host *h)
+{
+	int ret = check_flash_ctrl_status(h);
+
+	if (ret) {
+		fl_writel(h, FLASH_NF_ECC_RESET,
+			  ECC_RESET_ECC_CLR | ECC_RESET_FIFO_CLR | ECC_RESET_NF_RESET);
+		return ret;
+	}
+	reset_ecc_bch_registers(h);
+	return 0;
+}
+
+static int cs752x_nand_words(struct cs752x_nand_host *h, u8 *buf,
+			     unsigned int len, bool write, u64 deadline)
+{
+	u32 value;
+	unsigned int i;
+	int ret;
+
+	if (len % sizeof(u32))
+		return -EINVAL;
+	for (i = 0; i < len; i += sizeof(u32)) {
+		if (ktime_get_ns() >= deadline)
+			return -ETIMEDOUT;
+		if (write)
+			fl_writel(h, FLASH_NF_DATA, get_unaligned_le32(buf + i));
+		fl_writel(h, FLASH_FLASH_ACCESS_START,
+			  FLASH_START_REGREQ | FLASH_START_CMD(write ? FLASH_WT : FLASH_RD));
+		ret = readl_poll_timeout_atomic(h->iobase_fl + FLASH_FLASH_ACCESS_START,
+						value, !(value & FLASH_START_REGREQ) ||
+						ktime_get_ns() >= deadline, 1, 10000);
+		if (ret || (value & FLASH_START_REGREQ))
+			return -ETIMEDOUT;
+		if (!write)
+			put_unaligned_le32(fl_readl(h, FLASH_NF_DATA), buf + i);
+	}
+	return 0;
+}
+
+static int fill_hamming_oob_data(struct cs752x_nand_host *h)
+{
+	struct nand_chip *chip = &h->chip;
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	u8 *ecc_calc = h->ecc_calc;
+	int eccsteps = chip->ecc.steps, eccbytes = chip->ecc.bytes;
+	int i, j, ret;
+
+	ret = wait_reg(h, FLASH_NF_ECC_STATUS, ECC_STS_DONE, "ecc gen");
+	if (ret)
+		return ret;
+	fl_writel(h, FLASH_NF_ECC_CONTROL,
+		  fl_readl(h, FLASH_NF_ECC_CONTROL) & ~ECC_CTL_EN);
+
+	for (i = 0, j = 0; eccsteps; eccsteps--, i++, j += eccbytes) {
+		u32 v = fl_readl(h, FLASH_NF_ECC_GEN0 + 4 * i);
+
+		ecc_calc[j]     = v & 0xff;
+		ecc_calc[j + 1] = (v >> 8) & 0xff;
+		ecc_calc[j + 2] = (v >> 16) & 0xff;
+	}
+	return mtd_ooblayout_set_eccbytes(mtd, ecc_calc, chip->oob_poi, 0,
+					  chip->ecc.total);
+}
+
+static int hamming_correct(struct cs752x_nand_host *h, u8 *buf, int page)
+{
+	struct nand_chip *chip = &h->chip;
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	u8 *ecc_code = h->ecc_code;
+	int eccsteps = chip->ecc.steps, eccbytes = chip->ecc.bytes;
+	int eccsize = chip->ecc.size;
+	int i, max_bitflips = 0, ret;
+	u8 *p = buf;
+
+	ret = wait_reg(h, FLASH_NF_ECC_STATUS, ECC_STS_DONE, "ecc gen");
+	if (ret)
+		return ret;
+	fl_writel(h, FLASH_NF_ECC_CONTROL,
+		  fl_readl(h, FLASH_NF_ECC_CONTROL) & ~ECC_CTL_EN);
+
+	ret = mtd_ooblayout_get_eccbytes(mtd, ecc_code, chip->oob_poi, 0, chip->ecc.total);
+	if (ret)
+		return ret;
+
+	for (i = 0; eccsteps; eccsteps--, i += eccbytes, p += eccsize) {
+		u32 sts, ctl;
+		int step = i / eccbytes;
+
+		fl_writel(h, FLASH_NF_ECC_OOB,
+			  ecc_code[i] | (ecc_code[i + 1] << 8) | (ecc_code[i + 2] << 16));
+		ctl = fl_readl(h, FLASH_NF_ECC_CONTROL) & ~ECC_CTL_CODESEL(0xf);
+		fl_writel(h, FLASH_NF_ECC_CONTROL, ctl | ECC_CTL_CODESEL(step));
+
+		sts = fl_readl(h, FLASH_NF_ECC_STATUS);
+		switch (ECC_STS_STATUS(sts)) {
+		case ECC_NO_ERR:
+			break;
+		case ECC_1BIT_DATA_ERR:
+			if (ECC_STS_ERRBYTE(sts) >= eccsize || ECC_STS_ERRBIT(sts) >= 8) {
+				mtd->ecc_stats.failed++;
+				break;
+			}
+			p[ECC_STS_ERRBYTE(sts)] ^= BIT(ECC_STS_ERRBIT(sts));
+			mtd->ecc_stats.corrected++;
+			max_bitflips = max(max_bitflips, 1);
+			dev_dbg(h->dev, "page %d step %d: 1-bit data error corrected\n",
+				page, step);
+			break;
+		case ECC_1BIT_ECC_ERR:
+			mtd->ecc_stats.corrected++;
+			max_bitflips = max(max_bitflips, 1);
+			dev_dbg(h->dev, "page %d step %d: 1-bit ecc error\n", page, step);
+			break;
+		case ECC_UNCORRECTABLE:
+			mtd->ecc_stats.failed++;
+			dev_dbg(h->dev, "page %d step %d: uncorrectable\n", page, step);
+			break;
+		}
+	}
+	return max_bitflips;
+}
+
+static int cs752x_nand_wait_ready(struct cs752x_nand_host *h,
+				  unsigned int timeout_ms)
+{
+	const struct nand_interface_config *conf;
+	u32 value;
+
+	/* R/B can remain high for tWB after a command has been issued. */
+	conf = nand_get_interface_config(&h->chip);
+	ndelay(NAND_COMMON_TIMING_NS(conf, tWB_max));
+
+	/* nflash_rbIn_d is the sampled NAND R/B input, not the FSM state. */
+	return readl_poll_timeout(h->iobase_fl + FLASH_STATUS, value,
+				 value & BIT(26), 1, (u64)timeout_ms * 1000);
+}
+
+static int cs752x_nand_hwecc_op(struct cs752x_nand_host *h,
+				const struct cs752x_nand_op *p)
+{
+	struct nand_chip *chip = &h->chip;
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	bool write = p->data->type == NAND_OP_DATA_OUT_INSTR;
+	u64 deadline;
+	u32 count, access;
+	int ret;
+
+	ret = cs752x_page_op_begin(h);
+	if (ret)
+		return ret;
+	fl_writel(h, FLASH_NF_ECC_CONTROL, ECC_CTL_EN);
+	count = NF_CNT_DATA(mtd->writesize - 1) | NF_CNT_OOB(mtd->oobsize - 1) |
+		NF_CNT_ADDR(p->naddrs - 1) | NF_CNT_CMD(p->ncmds - 1);
+	access = NF_ACCESS_WIDTH32 |
+		 NF_ACCESS_EXTADDR(((p->address >> 16) << chip->page_shift) >> 27);
+	if (h->cs)
+		access |= NF_ACCESS_CE_ALT;
+	fl_writel(h, FLASH_NF_COUNT, count);
+	fl_writel(h, FLASH_NF_COMMAND, p->command);
+	fl_writel(h, FLASH_NF_ADDRESS_1, lower_32_bits(p->address));
+	fl_writel(h, FLASH_NF_ADDRESS_2, upper_32_bits(p->address));
+	fl_writel(h, FLASH_NF_ACCESS, access);
+	/* Data and OOB share one transfer budget. */
+	deadline = ktime_get_ns() + CS75XX_PIO_TIMEOUT_MS * (u64)NSEC_PER_MSEC;
+	ret = cs752x_nand_words(h, write ? (u8 *)p->data->ctx.data.buf.out :
+				       p->data->ctx.data.buf.in,
+			       mtd->writesize, write, deadline);
+	if (!ret && write) {
+		u64 ecc_start = ktime_get_ns();
+
+		ret = fill_hamming_oob_data(h);
+		/* ECC completion has its own timeout. */
+		deadline += ktime_get_ns() - ecc_start;
+	}
+	if (!ret)
+		ret = cs752x_nand_words(h, chip->oob_poi, mtd->oobsize, write, deadline);
+	if (!ret && p->wait_ready)
+		ret = cs752x_nand_wait_ready(h, p->waitrdy_timeout_ms);
+	if (p->delay_ns)
+		ndelay(p->delay_ns);
+	if (ret)
+		fl_writel(h, FLASH_NF_ECC_RESET,
+			  ECC_RESET_ECC_CLR | ECC_RESET_FIFO_CLR | ECC_RESET_NF_RESET);
+	/* Read ECC registers remain live until the caller corrects the data. */
+	return ret;
+}
+
+static int cs752x_nand_pio(struct cs752x_nand_host *h,
+			   const struct cs752x_nand_op *p, u8 *buf,
+			   unsigned int len, bool write)
+{
+	u64 deadline;
+	u32 value;
+	unsigned int i, step = write && len ? sizeof(u32) : 1;
+	int ret;
+
+	ret = check_flash_ctrl_status(h);
+	if (ret)
+		return ret;
+	reset_ecc_bch_registers(h);
+	fl_writel(h, FLASH_NF_COUNT,
+		  NF_CNT_OOB(NCNT_EMPTY_OOB) |
+		  NF_CNT_DATA(len ? len - 1 : NCNT_EMPTY_DATA) |
+		  NF_CNT_ADDR(p->naddrs ? p->naddrs - 1 : NCNT_EMPTY_ADDR) |
+		  NF_CNT_CMD(p->ncmds ? p->ncmds - 1 : NCNT_EMPTY_CMD));
+	fl_writel(h, FLASH_NF_COMMAND, p->command);
+	fl_writel(h, FLASH_NF_ADDRESS_1, lower_32_bits(p->address));
+	fl_writel(h, FLASH_NF_ADDRESS_2, upper_32_bits(p->address));
+	/*
+	 * Explicit row cycles are in ADDRESS_1/_2. Match the vendor erase
+	 * and OOB register-PIO paths, which leave aperture EXTADDR zero.
+	 */
+	fl_writel(h, FLASH_NF_ACCESS,
+		  (write && len ? NF_ACCESS_WIDTH32 : NF_ACCESS_WIDTH8) |
+		  (h->cs ? NF_ACCESS_CE_ALT : 0));
+
+	/* The PIO transfer has one budget, independent of the NAND R/B wait. */
+	deadline = ktime_get_ns() + CS75XX_PIO_TIMEOUT_MS * (u64)NSEC_PER_MSEC;
+	for (i = 0; i < max(len, 1U); i += step) {
+		u64 now = ktime_get_ns();
+
+		if (now >= deadline) {
+			ret = -ETIMEDOUT;
+			goto out;
+		}
+		if (write && len)
+			fl_writel(h, FLASH_NF_DATA, get_unaligned_le32(buf + i));
+		fl_writel(h, FLASH_FLASH_ACCESS_START,
+			  FLASH_START_REGREQ | FLASH_START_CMD(write ? FLASH_WT : FLASH_RD));
+		/* Poll without sleeping and measure the remaining wall-clock time. */
+		ret = readl_poll_timeout(h->iobase_fl + FLASH_FLASH_ACCESS_START,
+					 value, !(value & FLASH_START_REGREQ), 0,
+					 DIV_ROUND_UP_ULL(deadline - now, NSEC_PER_USEC));
+		if (ret)
+			goto out;
+		if (!write && len)
+			buf[i] = fl_readl(h, FLASH_NF_DATA) >> ((i % 4) * 8);
+	}
+	ret = p->wait_ready ? cs752x_nand_wait_ready(h, p->waitrdy_timeout_ms) : 0;
+	if (p->delay_ns)
+		ndelay(p->delay_ns);
+out:
+	fl_writel(h, FLASH_NF_ECC_RESET,
+		  ECC_RESET_ECC_CLR | ECC_RESET_FIFO_CLR | ECC_RESET_NF_RESET);
+	return ret;
+}
+
+static int cs752x_nand_exec_subop(struct nand_chip *chip,
+				  const struct nand_subop *subop)
+{
+	struct cs752x_nand_host *h = to_host(chip);
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	struct cs752x_nand_op p = {};
+	unsigned int len = 0, i;
+	u8 *buf = NULL;
+	bool write = false;
+	int ret;
+
+	for (i = 0; i < subop->ninstrs; i++) {
+		const struct nand_op_instr *instr = &subop->instrs[i];
+		unsigned int off, j;
+
+		p.delay_ns = max(p.delay_ns, instr->delay_ns);
+		switch (instr->type) {
+		case NAND_OP_CMD_INSTR:
+			p.command |= (u32)instr->ctx.cmd.opcode << (p.ncmds * 8);
+			p.ncmds++;
+			break;
+		case NAND_OP_ADDR_INSTR:
+			off = nand_subop_get_addr_start_off(subop, i);
+			p.naddrs = nand_subop_get_num_addr_cyc(subop, i);
+			for (j = 0; j < p.naddrs; j++)
+				p.address |= (u64)instr->ctx.addr.addrs[off + j] << (j * 8);
+			break;
+		case NAND_OP_DATA_IN_INSTR:
+		case NAND_OP_DATA_OUT_INSTR:
+			p.data = instr;
+			write = instr->type == NAND_OP_DATA_OUT_INSTR;
+			off = nand_subop_get_data_start_off(subop, i);
+			len = nand_subop_get_data_len(subop, i);
+			buf = write ? (u8 *)instr->ctx.data.buf.out + off :
+				      instr->ctx.data.buf.in + off;
+			break;
+		case NAND_OP_WAITRDY_INSTR:
+			p.wait_ready = true;
+			p.waitrdy_timeout_ms = instr->ctx.waitrdy.timeout_ms;
+			break;
+		}
+	}
+
+	if (!p.ncmds && !p.data) {
+		ret = cs752x_nand_wait_ready(h, p.waitrdy_timeout_ms);
+		if (p.delay_ns)
+			ndelay(p.delay_ns);
+		return ret;
+	}
+
+	if (h->use_hwecc && p.data && p.ncmds == 2 && p.naddrs >= 4 &&
+	    !(p.address & 0xffff) && len == mtd->writesize)
+		return cs752x_nand_hwecc_op(h, &p);
+
+	/* The register engine starts a reset command in write mode. */
+	if (!p.data && p.ncmds == 1 && p.command == NAND_CMD_RESET)
+		write = true;
+	return cs752x_nand_pio(h, &p, buf, len, write);
+}
+
+static const struct nand_op_parser_pattern cs752x_nand_patterns[] = {
+	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
+			       NAND_OP_PARSER_PAT_CMD_ELEM(false),
+			       NAND_OP_PARSER_PAT_CMD_ELEM(true),
+			       NAND_OP_PARSER_PAT_ADDR_ELEM(false, 5),
+			       NAND_OP_PARSER_PAT_DATA_OUT_ELEM(false, NCNT_EMPTY_DATA),
+			       NAND_OP_PARSER_PAT_CMD_ELEM(true),
+			       NAND_OP_PARSER_PAT_WAITRDY_ELEM(true)),
+	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
+			       NAND_OP_PARSER_PAT_CMD_ELEM(false),
+			       NAND_OP_PARSER_PAT_ADDR_ELEM(true, 5),
+			       NAND_OP_PARSER_PAT_CMD_ELEM(true),
+			       NAND_OP_PARSER_PAT_WAITRDY_ELEM(true),
+			       NAND_OP_PARSER_PAT_DATA_IN_ELEM(false, NCNT_EMPTY_DATA)),
+	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
+			       NAND_OP_PARSER_PAT_CMD_ELEM(false),
+			       NAND_OP_PARSER_PAT_ADDR_ELEM(true, 5),
+			       NAND_OP_PARSER_PAT_CMD_ELEM(true),
+			       NAND_OP_PARSER_PAT_WAITRDY_ELEM(true)),
+	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
+			       NAND_OP_PARSER_PAT_DATA_IN_ELEM(false, NCNT_EMPTY_DATA)),
+	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
+			       NAND_OP_PARSER_PAT_DATA_OUT_ELEM(false, NCNT_EMPTY_DATA)),
+	NAND_OP_PARSER_PATTERN(cs752x_nand_exec_subop,
+			       NAND_OP_PARSER_PAT_WAITRDY_ELEM(false)),
+};
+
+static const struct nand_op_parser cs752x_nand_op_parser = {
+	.patterns = cs752x_nand_patterns,
+	.npatterns = ARRAY_SIZE(cs752x_nand_patterns),
+};
+
+static int cs752x_nand_exec_op(struct nand_chip *chip,
+			       const struct nand_operation *op, bool check_only)
+{
+	unsigned int i;
+	int ret;
+
+	if (op->cs || !op->ninstrs)
+		return -EOPNOTSUPP;
+
+	for (i = 0; i < op->ninstrs; i++) {
+		const struct nand_op_instr *instr = &op->instrs[i];
+
+		switch (instr->type) {
+		case NAND_OP_ADDR_INSTR:
+			if (!instr->ctx.addr.naddrs || instr->ctx.addr.naddrs > 5)
+				return -EOPNOTSUPP;
+			break;
+		case NAND_OP_DATA_OUT_INSTR:
+			if (instr->ctx.data.len % sizeof(u32))
+				return -EOPNOTSUPP;
+			fallthrough;
+		case NAND_OP_DATA_IN_INSTR:
+			if (!instr->ctx.data.len ||
+			    instr->ctx.data.len > NCNT_EMPTY_DATA)
+				return -EOPNOTSUPP;
+			break;
+		case NAND_OP_WAITRDY_INSTR:
+			if (!instr->ctx.waitrdy.timeout_ms)
+				return -EOPNOTSUPP;
+			break;
+		case NAND_OP_CMD_INSTR:
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+	}
+
+	ret = nand_op_parser_exec_op(chip, &cs752x_nand_op_parser, op, true);
+	if (ret || check_only)
+		return ret;
+
+	return nand_op_parser_exec_op(chip, &cs752x_nand_op_parser, op, false);
+}
+
+static int cs752x_nand_read_page_hwecc(struct nand_chip *chip, u8 *buf,
+				       int oob_required, int page)
+{
+	struct cs752x_nand_host *h = to_host(chip);
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	int ret;
+
+	h->use_hwecc = true;
+	ret = nand_read_page_op(chip, page, 0, buf, mtd->writesize);
+	h->use_hwecc = false;
+	if (ret)
+		return ret;
+	return hamming_correct(h, buf, page);
+}
+
+static int cs752x_nand_write_page_hwecc(struct nand_chip *chip, const u8 *buf,
+					int oob_required, int page)
+{
+	struct cs752x_nand_host *h = to_host(chip);
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	int ret;
+
+	h->use_hwecc = true;
+	ret = nand_prog_page_op(chip, page, 0, buf, mtd->writesize);
+	h->use_hwecc = false;
+	return ret;
+}
+
+static int cs752x_nand_attach_chip(struct nand_chip *chip)
+{
+	struct mtd_info *mtd = nand_to_mtd(chip);
+	struct cs752x_nand_host *h = to_host(chip);
+	int ecc_total, ret;
+
+	/* The data port transfers four bytes per register write on an x8 bus. */
+	if (chip->options & NAND_BUSWIDTH_16 ||
+	    mtd->writesize + mtd->oobsize > NCNT_EMPTY_DATA ||
+	    mtd->writesize % sizeof(u32) || mtd->oobsize % sizeof(u32))
+		return -EOPNOTSUPP;
+
+	chip->ecc.read_page_raw = nand_monolithic_read_page_raw;
+	chip->ecc.write_page_raw = nand_monolithic_write_page_raw;
+
+	switch (chip->ecc.engine_type) {
+	case NAND_ECC_ENGINE_TYPE_NONE:
+	case NAND_ECC_ENGINE_TYPE_SOFT:
+		ret = check_flash_ctrl_status(h);
+		if (ret)
+			return ret;
+		reset_ecc_bch_registers(h);
+		return 0;
+	case NAND_ECC_ENGINE_TYPE_ON_HOST:
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	/*
+	 * The hardware also has Hamming-512 and BCH engines. This driver
+	 * implements the Hamming-256 format used by the existing flash.
+	 */
+	if ((mtd->writesize != SZ_2K && mtd->writesize != SZ_4K) ||
+	    (mtd->oobsize != 64 && mtd->oobsize != 128) ||
+	    (chip->ecc.placement != NAND_ECC_PLACEMENT_UNKNOWN &&
+	     chip->ecc.placement != NAND_ECC_PLACEMENT_OOB) ||
+	    (chip->ecc.algo != NAND_ECC_ALGO_UNKNOWN &&
+	     chip->ecc.algo != NAND_ECC_ALGO_HAMMING) ||
+	    (chip->ecc.size && chip->ecc.size != 256) ||
+	    (chip->ecc.strength && chip->ecc.strength != 1))
+		return -EINVAL;
+
+	ecc_total = mtd->writesize / 256 * 3;
+	/* The standard Hamming layout reserves the last 24 or 48 OOB bytes. */
+	if (ecc_total > (mtd->oobsize == 64 ? 24 : 48))
+		return -EINVAL;
+	chip->options |= NAND_NO_SUBPAGE_WRITE;
+	chip->ecc.placement = NAND_ECC_PLACEMENT_OOB;
+	chip->ecc.algo = NAND_ECC_ALGO_HAMMING;
+	chip->ecc.size = 256;
+	chip->ecc.bytes = 3;
+	chip->ecc.strength = 1;
+
+	h->ecc_calc = devm_kzalloc(h->dev, mtd->oobsize, GFP_KERNEL);
+	h->ecc_code = devm_kzalloc(h->dev, mtd->oobsize, GFP_KERNEL);
+	if (!h->ecc_calc || !h->ecc_code)
+		return -ENOMEM;
+
+	mtd_set_ooblayout(mtd, nand_get_large_page_hamming_ooblayout());
+
+	chip->ecc.read_page	 = cs752x_nand_read_page_hwecc;
+	chip->ecc.write_page	 = cs752x_nand_write_page_hwecc;
+
+	return 0;
+}
+
+static const struct nand_controller_ops cs752x_nand_controller_ops = {
+	.attach_chip = cs752x_nand_attach_chip,
+	.exec_op = cs752x_nand_exec_op,
+};
+
+static int cs752x_nand_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cs752x_nand_host *h;
+	struct nand_chip *chip;
+	struct mtd_info *mtd;
+	struct device_node *flash;
+	struct reset_control *reset;
+	struct clk *clk;
+	u32 cs;
+	int err;
+
+	h = devm_kzalloc(dev, sizeof(*h), GFP_KERNEL);
+	if (!h)
+		return -ENOMEM;
+	h->dev = dev;
+
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "AXI clock\n");
+
+	err = devm_clk_rate_exclusive_get(dev, clk);
+	if (err)
+		return dev_err_probe(dev, err, "hold the NAND clock rate\n");
+
+	reset = devm_reset_control_get_optional_exclusive(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "flash reset\n");
+
+	if (reset) {
+		err = reset_control_assert(reset);
+		if (err)
+			return dev_err_probe(dev, err, "assert flash reset\n");
+
+		udelay(2);
+		err = reset_control_deassert(reset);
+		if (err)
+			return dev_err_probe(dev, err, "release flash reset\n");
+	}
+
+	h->iobase_fl = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(h->iobase_fl))
+		return PTR_ERR(h->iobase_fl);
+
+	err = check_flash_ctrl_status(h);
+	if (err)
+		return err;
+
+	/* Use the controller's default asynchronous bus timing. */
+	fl_writel(h, FLASH_NF_TIMING, CS75XX_NAND_RESET_TIMING);
+
+	nand_controller_init(&h->controller);
+	h->controller.ops = &cs752x_nand_controller_ops;
+
+	chip = &h->chip;
+	mtd = nand_to_mtd(chip);
+	chip->controller = &h->controller;
+	if (of_get_available_child_count(dev->of_node) != 1)
+		return dev_err_probe(dev, -EOPNOTSUPP,
+				     "one connected NAND target is supported\n");
+	flash = of_get_next_available_child(dev->of_node, NULL);
+	if (!flash || !of_node_name_eq(flash, "nand")) {
+		of_node_put(flash);
+		return dev_err_probe(dev, -ENODEV, "missing NAND chip node\n");
+	}
+	err = of_property_read_u32(flash, "reg", &cs);
+	if (err || cs > 1) {
+		of_node_put(flash);
+		return dev_err_probe(dev, -EINVAL, "invalid chip select\n");
+	}
+	h->cs = cs;
+	nand_set_flash_node(chip, flash);
+	of_node_put(flash);
+	nand_set_controller_data(chip, h);
+	mtd->dev.parent = dev;
+
+	err = nand_scan(chip, 1);
+	if (err)
+		return dev_err_probe(dev, err, "NAND scan failed\n");
+
+	err = mtd_device_register(mtd, NULL, 0);
+	if (err) {
+		nand_cleanup(chip);
+		return err;
+	}
+
+	platform_set_drvdata(pdev, h);
+	return 0;
+}
+
+static void cs752x_nand_remove(struct platform_device *pdev)
+{
+	struct cs752x_nand_host *h = platform_get_drvdata(pdev);
+	struct nand_chip *chip = &h->chip;
+
+	WARN_ON(mtd_device_unregister(nand_to_mtd(chip)));
+	nand_cleanup(chip);
+}
+
+static const struct of_device_id cs752x_nand_dt_ids[] = {
+	{ .compatible = "cortina,cs7542-nand" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, cs752x_nand_dt_ids);
+
+static struct platform_driver cs752x_nand_driver = {
+	.driver = {
+		.name	= "cs752x_nand",
+		.of_match_table = cs752x_nand_dt_ids,
+		/* Fixed flash has no safe manual detach with active MTD users. */
+		.suppress_bind_attrs = true,
+	},
+	.probe		= cs752x_nand_probe,
+	.remove		= cs752x_nand_remove,
+};
+module_platform_driver(cs752x_nand_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("NAND flash driver for Cortina CS7542");
+MODULE_ALIAS("platform:cs752x_nand");

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
