Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772343;
	b=Uo6qIMDKYsZAyIegoyauajiyS5iwVtz+5BzLjSWjLK684lbIADesN0KllxkJQnfPNiNt
	 7/UunBREFyyio1dAj+eHEN2irLs5Q1NRhe2WoDuasOH/OFEneGTHFYjCCpDQzGYbBU6g6
	 LuQIzc3hfRmps6WtN1e0z86PLefqGpRE2Bc+88aF3/IluKBOtgy8d3g9vOMkQq83ponsV
	 DgludYfSw6id57XSuHUGsS6YUBJ2WC596I+OSuGA2/NWucKh8TF4nZX227Y8RNl///KsN
	 nB45RHofkj+dGikuFm2GZ69JJ455k++WZTXjABNbmK8QZUt3t02SyA4BVoB+6GuR3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772343;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=xav0hXWa2SGK9ctH9o+lvdPVyNc7CJN8g14rCxHZEao=;
	b=bMuiE7gN1+25dz07aMSp5jVIggpwFqqePS4Y441SGKrlbtAo48OFAFf6PO/hV0LqKAJk
	 ZGGG5vb+dCmOAxANu+t+t9mH6vRDzn9saoadofsQh7HGxteycsLoKdK779qqDLl/mc6Rv
	 UeHexs7VdUOjO4wjURA5KUetBOy3LVk/+wVAFGIfVMGFfLSwXAudLKfQc8bEoJt/D004z
	 lBqlcmhp9i4ndJ0u2pLOj1yLTlS9qdwbIQ3YjnlA/M5Lipyfr5FbEg6wve0GxerbX/ZCV
	 wm0ZMijPf0/uKACmnGa0Px1T+48oNyi25m8uWVVKyaOyDvPJvvKDZIS2GXkluB56J0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=themaw.net;
	spf=pass smtp.mailfrom=themaw.net;
	dkim=pass header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=X4Nrd92T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GwWl6Cej;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926A2606A32D
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 23:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=themaw.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=themaw.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=X4Nrd92T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GwWl6Cej
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id E73A91D002BB
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 18:25:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 18:25:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=themaw.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1796772341; x=1796858741; bh=xa
	v0hXWa2SGK9ctH9o+lvdPVyNc7CJN8g14rCxHZEao=; b=X4Nrd92TW8ZwbMZFCN
	FavYnd6KqFkchIWpXN86OwZRKWoki047b0PATf8pOPg5mHt0cnAq4Gr53ZeJVpNr
	PQkyUTJPwOlfmWKrfsz8aMJvmeYbjjZgj0sRq6fCMI1J82auuk8B8mDobAbr5Uj2
	s//TDVerg5ymmTFA6r4MQ6MCDnxbKA+MO3M+Frdspw6nPrXXHhdN5TEqTD8nBa6D
	GtNgPk1ISh1QzPTwjq62QW4AgjVlzjXHYEZ0vF60P4iLqfPGppZneboFw3jEtIxR
	bmSPhuOgSvb60Y7wZbYiDhRX9i8KZw/0hSkMTZz2bMKQNPfPWmmde9IGDMAHZnoV
	0fjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796772341; x=1796858741; bh=xav0hXWa2SGK9ctH9o+lvdPVyNc7
	CJN8g14rCxHZEao=; b=GwWl6CejLKYgu5pH99dBkjEhxmSyGGamlBj9YdUzDRbh
	ms9OWpu7M86tTnSt6/yTFFcPQDyFA0AEwcYAhZXwonTSouNNdu1ZjcrLvMGr+X+W
	IP95dcDLv7aoJg6TLweDdyI0QLbmG48Ss5KGsv0OqnuR+53/ArvBtmVgGrPZJZRd
	YC28TY0tQj80aSS/2ulUz4c9XijVaY1LKSa8r0SRF3Bt8X8ym7JAPcL9an/8R7Cu
	zwuwUdwVUOYaILnqnY7OMs1klmakFYRYBAZn1MEaqe0sCD5e9TPHbjgvBumnXyLi
	98DQVM7xLtR9A7vCV+z553zCIbPRAWK35eoMHnhc6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=themaw.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796772341; d=themaw.net;
	mf=PHJhdmVuQHRoZW1hdy5uZXQ+;
	rt=PGF1dG9mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nIa+JX6QcRRy80ho//Kxz7z8kD+ZftqZWKyBQkR9HQez9d/
	0mnXzkC83OtFMzggS8l0xOlqf00/zVXwRdLJKjQNfZV7Qrc5S3ZuYdkw8HEp3IK/
	WC9KvA3YZwr55L1ArusCtCsTfrtTg6LD/c4gwpD62ssbM/BmrQBS2QetCa1Sheko
	shf+fn11HH+fAn6JXzeEF67ib2n8eqtPRkPHCSrt5XpelLnm91yxK3V2mv8n4NAF
	RYW93HIzlmU2ScCDyNWOoWGiRVEcjJusGul+bXAYa55w1RhD9j9qCRW723dGvEY+
	Tfaj1zH9g04Mps9s5nwbGymfnxN4HeZGeFkQ/BQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=autocrypt,cc,content-transfer-encoding,content-type,date,
	feedback-id,from,message-id,mime-version,subject,to,user-agent;
Message-Instance: m=1; h=sha256:+YJ2pRQi0neYN77ibAcGV9Z5JHwGrExaJhsrqImnaoY=:xav0hXWa2SGK9ctH9o+lvdPVyNc7CJN8g14rCxHZEao=;
X-ME-Sender: <xms:9ZEYa-3q7e7UYdErYy8NCLrt2XJgePd_IJ9ullHKe1n5C_FPazSzoA>
    <xme:9ZEYaxN2a5-i_VyCvdbP4sSMUJEMss2Qg0Nx02CMJHSeQ16fV0i7jGc_HtEZS8l5H
    JHc3iVbtxwyJ4nwMygaL7yzSMdj6TmV33sd5zff_3DKS9ZX>
X-ME-Received: <xmr:9ZEYa-1hLS5evCZtX6q_VgjiTo8cCB1_tss4x19mE_2ZWqTL8wYN3_6qBDeStIcewEFjU55ySxze_YOBtgKItgvS2Mszk1pVGjZC7fWMsu-n5HFW2ma7yFs7Tw>
X-ME-Proxy-Cause: dmFkZTF+FL76Qz7gUZ9Cfb7WIKphRS452k8hiO8+iqU8PVwUYqW4OQ3kCiL5A9noiFM+UD
    vebrWYdIiq/OvE1clxWUa4wem5nNrTaXYL6a02cmEEGPKoBd7wWquQuJxmbzTkM2FxaLmo
    9wB6p3Nky9wlh0/WFOFYt5QTlKzlwrRRaJJSKq1P0ON2K0Nb3BE/k/FK1Js1dS1Q4UyMOF
    av6PKHX8BSeYGEY4j/yCmJ+QtsG3tgUHKIB70DNClyUDie9FcwMwqOUSprxidSedCf1PpY
    HXYSToPk4RpaEPsOT0GZcTl5nU1ZXYixh1pGJ53b4nmfx+Veb6TXQmurWefiABQzJn+7ok
    elVMHFVWhKXOwDGTfqhkTsvwPrcmpW0+2B59r2IET1PXBHwTEFVSlGXnvb2x5SVuG7ZLfi
    ji7XzyRyayj97WjAKzdS2B/MI5Ponah7XcjBcDOXEfBxuKqWsGwpF+iQg1kYpHtNCay0LR
    6KA5zBemSbQ7E4KFKF8ICGAAD9qJd4wIXhsAB3pZGAkS29y6vh+cu36MtuDg2NpPWkmvMx
    HuIEIUpFniTzO/vVoB//uQqC+puNZ+ymWu6BSN19mqhY5t3klCn51lG9P7XTKfMOppYkwm
    FXpSfFjbfb46rt0aN736kcrIYCwjIRTgzw8oC0LjAHiTpZmoVAJxzVn/uyuQ
X-ME-Proxy: <xmx:9ZEYa4Fg-J7cVobJfw1QTc9sDXkCOHRTXeDY-eTu1iV1pGY9OJXINA>
    <xmx:9ZEYa74KSxncfvi_CMckethTyvW4-1QEBuyxAJ1ahudojxYQrLI1-A>
    <xmx:9ZEYa-tU4rR3kqr5diS_9q8NCKg6WN1KlShu4t9VEimZgXFiBH1Gcg>
    <xmx:9ZEYa85_jhz-CaRLx2dC3cw9N2nfc9IMEupgziIGBRQIuY5_Ad19DA>
    <xmx:9ZEYa8IcKlCfwCtAIf0fggVqw4GPi9gbQLuWFQjlq8-VBc0qbYxwZBjU>
Feedback-ID: i31e841b0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 18:25:40 -0500 (EST)
Message-ID: <d2b1e90b7537a679222989add40e0c7190199b80.camel@themaw.net>
Subject: [ANNOUNCE] autofs 5.2.1 release
From: Ian Kent <raven@themaw.net>
To: autofs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 07:25:36 +0800
Autocrypt: addr=raven@themaw.net; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45app1) 
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi all,

Unfortinately release 5.2.0 had a bug that slipped through testing so a
new release (that includes the fix patch) is needed.

No other problems have been reported so far with release 5.2.0 so this
is the only change.

There was also a mistake with the 5.2.0 release message not updating
5.1.9 to 5.2.0 which is also corrected here.

autofs
=3D=3D=3D=3D=3D=3D

The package can be found at:
https://www.kernel.org/pub/linux/daemons/autofs/v5/

It is autofs-5.2.1.tar.[gz|xz]

No source rpm is there as it can be produced by using:

rpmbuild -ts autofs-5.2.1.tar.gz

and the binary rpm can be built by using:

rpmbuild -tb autofs-5.2.1.tar.gz

Note that some of the foreign language descriptions in the spec file
cuase a problem which is easily fixed by removing them:

Here is the entry from the CHANGELOG for the additional fix:

- fix map type check when reading master map.

Ian
