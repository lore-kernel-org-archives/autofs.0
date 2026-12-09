Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784088;
	b=o/FXDwn1Hluc7YjsQtf5QuxOWTsoyCp8WRoTOeSKwaaAnY2973zo5YZpDLmXiujWk29Q
	 d9E5qJBzF6VN3+w8FtO1J8VnNT/xZLxNckVV5EOhmQIjv6xCV+/kPnWvdu3XrQIaY3HJy
	 gcNSz2ySl84TZ+JpDFgRFHGkt0F8UvzmYfoxPl2ASBQUUJz1uqy0Pu68cGwa+qxQVdI4x
	 +gBowutXLpeyRiOMBHX5eeniQGfZAVeHBnXavVCc8Q6piqjMpGwbN9eVoAo5HRobgZGIB
	 CLt7ybO/mbhHklieeZhCpl89jBM/6NjzjfABPFJ5srm1vYS9YQneS3xwWJDQeIWj7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=WVKYmVnjZWEapy86DU5TKQjBsJg5Cu+J+fuuz0+jC+8=;
	b=UCeGNmii68JlRdgJnyXe1dXKGeGLetWw1vAoOQVz8TtblP4YLc2fbUWiT2IiFgdlXgQt
	 mpcsNy6V+Tzinu15cm6nmYwyT/3VAy2QJpwGSMZnHZF0AE0xK+tJUCSq2aaCA/EIls15Y
	 /fEwxu5UL77jUjF6S6ywM5Va4/yoqWakv5HEYGWCoqgsLyxnrQhXnapK/kKSWG8YvB4lP
	 yiVultUg+DhsLOXPZuZQbVrds9XHtkO12DmoIIAuhxKvMNT6cmJ35qhqnrfIOuUEvNId1
	 IsMETgv3CNYSxiO1Ta9L1YjeabqDOAsraz2nkA8lgfzysItskVsA1Xpo08dBhwscOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=themaw.net;
	spf=pass smtp.mailfrom=themaw.net;
	dkim=pass header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=uhOWWi2l;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c6IYx5EJ;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D45606A31D
	for <autofs@vger.kernel.org>; Wed,  9 Dec 2026 02:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=themaw.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=themaw.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=uhOWWi2l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c6IYx5EJ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 5F4481D00248
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 21:41:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 21:41:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=themaw.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796784086;
	 x=1796870486; bh=WVKYmVnjZWEapy86DU5TKQjBsJg5Cu+J+fuuz0+jC+8=; b=
	uhOWWi2lxc+G8AMJV/VCa+S/8ml9KOexTXzldFXJZ1IWUu614yQbmoDNActb8HO0
	eg6+U4DpY329xkBybcE+EGo/S6xPLWjwOmyi3QyDo1grhDQaDdWPyPpLDr3auf/P
	XEW0fYbmGn1HgvnBGBs7GutsWCLzTuiAvnpS0X7gTT72s2BvgNt9gIHVsGSkESaa
	Z1n/SVlooIKdPTi2y8V8vf+Dlgs5x8sbMHLsjAQsfk7H3cwNHxgqtNGJI+sIqSlG
	uIJxadMRPny6Hhy/HKWuQCHT+4twLbLCKWDwb5+BhEf34goOy8mW/Y0/AHbqsimk
	yVioDWUFoxkOeCBIjP5R+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796784086; x=
	1796870486; bh=WVKYmVnjZWEapy86DU5TKQjBsJg5Cu+J+fuuz0+jC+8=; b=c
	6IYx5EJxxsfkCdqSEQOAt8c12g3PKDSgZ/cv83HhFk4PSdK8w14cdDE4CRoh/PP/
	MnwpHhFM9/AfL3OQQ/hy6eTu6ZHZJXqgh75bN/52nNX0QUOu357t94U+TKbW2m7n
	EQTOGW/jiOlloiWLy6kgjTU8rh97w2fqUsKuKX+/Ihok6wFfVRm303qdQKvHS5Ey
	qudgXF4HgijSQflC9OKvBoaHtfAH/CRAU4sOmKcVvAkWj81ltvE+P+WVaJ5mQ6gA
	IYnolzbaSqC5L+ShjeR2C0Itfgy3mflbEsEwtT6PkQQBR5xp9EeEfJ5g/hrEtIEX
	6LOMsbdlQ3TfZievWszJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=themaw.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796784086; d=themaw.net;
	mf=PHJhdmVuQHRoZW1hdy5uZXQ+;
	rt=PGF1dG9mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Qj60pA2Mfuo9YYAsyYtFTXZdXao58rmrYC8nKpJ5e8nX/br
	zKTmr+FBX++AQ/coEUWlXSvAJCrqzoO7XQlZofBC3cjw9v2npJE20lOu0Bi99e6t
	C65mHBgu9RQMfMv7oT8cZhw39gW3myEMHd6X/5PWpwInaebonL5GubXONYm389em
	Hzzu+fstVaju8Rf3Zf1C47zAiCkVZVbT5HqGS8WLBAnMcbuDdQtqsiz72/yfI80I
	YXacos9XULU+fFUN0xdic7N34Twq0u1cegn6SvJkaZy0hhF1tD/dFG5qlgjeqg03
	BR37cD+0uo6znan4fhgcz9fYX9QGvUzYgYdYjyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=autocrypt,cc,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:9HLMszKLGexV8XlG+P4rp9WolaAjQJfev6vgQ+qRQiI=:WVKYmVnjZWEapy86DU5TKQjBsJg5Cu+J+fuuz0+jC+8=;
X-ME-Sender: <xms:1r8YawIqTGLKmUZVP2Q93fIXQE86kV1Js4oGsFaB8TNtmhYmjCffYQ>
    <xme:1r8Ya3mm1W8n8vk5WkW_inRGul_smDXVcv0m8oOaMXBw7OtG9yIXfxXEKAgiaO83J
    699Zx8cqo-ew4Kpucw5iF3nhCCgT5q3taOspM5oS6gq_fJ8Mw>
X-ME-Received: <xmr:1r8Ya-GfkitTXxssUVpYd8x2P9Z9DA-H5WzTG2Wb5NnZjvUVwbjVJ2fg1QdlOsn06lVfKDnkHpDjQcHeceRySIU402E16pZ89plmmPwPF7IAyeurN4Nskongbg>
X-ME-Proxy-Cause: dmFkZTEWB6q4RyL8BGRh18NWmmhQkGDioqygtR7mXFVUIG6UiLK2Ssp9QOnW8dog6Y1U6i
    sa/0UqksMhzoIMmxwknaNzBP+QNR3an4en1g8LodedPisPzSzziq5czQoDaU2KCEWqc6bz
    dOv4OSbSBdSGviBX0aSBpXkpHMoKxbTQKwNFZuZ7gDrr09ANQqHlluOOpGLUZzqKtReiSR
    OK8q0akMfyzd6UBCGrY5pPYTlBoU3mzxqPigI/WXNe+VdBn9xF2Q1UuUxL82zsxDOgfbFG
    +/aCs8O4E4iXdvazfkPchokkqR/iQqsGO17sBKNiscFxvg9N5llPyEvdWX1+TZffbQ6jIV
    32E5aDNDFjlm5pLhKbq2Sh5gLqukDJbiZ+777XcmhBnRXufS0UiNj+A/CqGyUwXTLcUjJm
    4SxbqlzC9vo6jGrEpiGr0otgzOfvEO7FFPWnBwunRbtb99mmUmAGnLRVVq6YJNeB2dBnVT
    dSbFDps5+AquP/2vqZWNwowvRmcQmB2nRuA8MRZtTWP/wj5snJ21Mef0fFn60CNOAll9+J
    l1RoG/PTASCIp3A9etpwILSs5KicJU3Ke6Bw+SwUxOr9vCzLGPReeI8gyauShp+CbcqR/9
    HAPvHB62Ji0zaA3EdFeoj6WnulDg12GNfHWuS3Ue60QNb5Em0kbymblYgUew
X-ME-Proxy: <xmx:1r8Ya3G8SLNhuapJ4MU24EjvSb1inxwpq_glHvscm1_0KZ-1PslOBg>
    <xmx:1r8Ya7M9089SzDwdPfY9STxtEvMZjCDEQB9yRH-Z2G0r4RBnaYBZDg>
    <xmx:1r8Ya2GY9WssO8TdnsG_UNhFHirQDXkG63qokV431hCqGHCeT1RLag>
    <xmx:1r8YayMRuKPYXYUb4T1zUa30_B6VzB_kGDjZ5Bla76qi-ox9IULPXQ>
    <xmx:1r8Ya1BVuFr_iyFsVKUJtRILclcLFxQHyYcSDbR1KOoJGmhYmJXfn7Ip>
Feedback-ID: i31e841b0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 21:41:24 -0500 (EST)
Message-ID: <9ff64e23021fec93cd9b0a296fda7e012d82a1c9.camel@themaw.net>
Subject: Re: [PATCH] autofs: use a generation counter for expiry waiters
From: Ian Kent <raven@themaw.net>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>, autofs@vger.kernel.org
Date: Wed, 09 Dec 2026 10:41:20 +0800
In-Reply-To: <179672146095.665346.14858370948429504702@skku.edu>
References: <179614474316.1073622.11322846050700317549@skku.edu>
	 <32310399d247d46ba7e431989af5517135a602ef.camel@themaw.net>
	 <5579fd16bb285fcc0a038c92614215e99c1e6a9a.camel@themaw.net>
	 <179672146095.665346.14858370948429504702@skku.edu>
Autocrypt: addr=raven@themaw.net; prefer-encrypt=mutual;
 keydata=mQINBE6c/ycBEADdYbAI5BKjE+yw+dOE+xucCEYiGyRhOI9JiZLUBh+PDz8cDnNxcCspH
 44oE7oTH0XPn9f7Zh0TkXWA8G6BZVCNifG7mM9K8Ecp3NheQYCk488ucSV/dz6DJ8BqX4psd4TIgp
 cs2iDQlg5CmuXDhc5z1ztNubv8hElSlFX/4l/U18OfrdTbbcjF/fivBkzkVobtltiL+msNbDq5S0K
 2KOxRxuXGaDShvfbz6DnajoVLEkNgEnGpSLxQNlJXdQBTE509MA30Q2aGk6oqHBQvzxjVyOu+WLGP
 Sj7hF8SdYOjizVKIARGJzDy8qT4v/TLdVqPa2d0rx7DFvBRzOqYQL13/ZviekuGbj3XvFibVt2ecS
 87WCJ/nlQxCa0KjGy0eb3i4XObtcU23fnd0ieZsQs4uDhZgzYB8LNudWXx9/Q0qsWfvZw7hEdPdPR
 BmwRmt2O1fbfk5CQN1EtNgS372PbOjQHaIV6n+QQP2ELIa3X5ZRnyaXyzwaCt6ETUHTslEaR9nOG6
 N3sIohIwlIywGK6WQmRBPyz5X1oF2Ld9E0crlaZYFPMRHhQtFxdycIBpTlc59g7uIXzwRx65HJcyB
 flj72YoTzwchN6Wf2rKq9xmtkV2Eihwo8WH3XkL9cjVKjg8rKRmqIMSRCpqFBWJpT1FzecQ8EMV0f
 k18Q5MLj441yQARAQABtBtJYW4gS2VudCA8cmF2ZW5AdGhlbWF3Lm5ldD6JAjsEEwECACUCGwMGCw
 kIBwMCBhUIAgkKCwQWAgMBAh4BAheABQJOnjOcAhkBAAoJEOdnc4D1T9iphrYQALHK3J5rjzy4qPi
 LJ0EE9eJkyV1rqtzct5Ah9pu6LSkqxgQCfN3NmKOoj+TpbXGagg28qTGjkFvJSlpNY7zAj+fA11UV
 CxERgQBOJcPrbgaeYZuaE4ST+w/inOdatNZRnNWGugqvez80QGuxFRQl1ttMaky7VxgwNTXcFNjCl
 W3ifdD75gHlrU0VZUULa1a0UVip0rNc7mFUKxhEUk+8NhowRZUk0nt1JUwezlyIYPysaN7ToVeYE4
 W0VgpWczmAtHtkRGIAgwL7DCNNJ6a+H50FEsyixmyr/pMuNswWbr3+d2MiJ1IYreZLhkGfNq9nG/+
 YK/0LQ2/OkIsz8bOrkYLTw8WwzfTz2RXV1N2NtsMKB/APMcuuodkSI5bzzgyu1cDrGLz43faFFmB9
 xAmKjibRLk6ChbmrZhuCYL0nn+RkL036jMLw5F1xiu2ltEgK2/gNJhm29iBhvScUKOqUnbPwDSMZ2
 NipMqj7Xy3hjw1CStEy3pCXp8/muaB8KRnf92VvjO79VEls29KuX6rz32bcBM4qxsVncOqyghSE69
 H3q4SY7EbhdIfacUSEUV+m/pZK5gnJIl6n1Rh6u0MFXWttvu0j9JEl92Ayj8u8J/tYvFMpag3nTeC
 3I+arPSKpeWDX08oisrEp0Yw15r+6jbPjZNz7LvrYZ2fa3Am6KRn0tBtJYW4gS2VudCA8aWtlbnRA
 cmVkaGF0LmNvbT6JAjgEEwECACIFAk6eM44CGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJE
 Odnc4D1T9ipMWwP/1FJJWjVYZekg0QOBixULBQ9Gx2TQewOp1DW/BViOMb7uYxrlsnvE7TDyqw5yQ
 z6dfb8/b9dPn68qhDecW9bsu72e9i143Cd4shTlkZfORiZjX70196jr2LiI6L11uSoVhDGeikSdfR
 tNWyEwAx2iLstwi7FccslNE4cWIIH2v0dxDYSpcfMaLmT9a7fxdoMLW58nwIz0GxQs/2OMykn/VIS
 t25wrepmBiacWu6oqQrpIYh3jyvMQYTBtdalUDDJqf+WaUO3+sNFRRysLGcCvEnNuWC3CeTTqU74X
 TUhf4cmAOyk+seA3MkPyzjVFufLipoYcCnjUavsMKBXQ8SCVdDxYxZwS8/FOhB8J2fN8w6gC5uK0Z
 KAzTj2WhJdxGe+hjf7zdyOcxMl5idbOOFu5gIm0Y5Q4mXz4q5vfjRlhQKvcqBc2HBTlI6xKAP/nxC
 AH4VzR5J9fhqxrWfcoREyUFHLMBuJGCRWxN7ZQoTYYPl6uTRVbQMfr/tEck2IWsqsqPZsV63zhGLW
 VufBxg88RD+YHiGCduhcKica8UluTK4aYLt8YadkGKgy812X+zSubS6D7yZELNA+Ge1yesyJOZsbp
 ojdFLAdwVkBa1xXkDhHBK0zUFE08obrnrEUeQDxAhIiN9pctG0nvqyBwTLGFoE5oRXJbtNXcHlEYc
 Uxl8BimQGiBD9WGTURBACdm5r0nReZVq2zFckHVM2Jt+1i7LqAWhtDOsCzQXno2RZrVCDMoAtxXEM
 xqfKf8CPBrWxWhs/9z8BqOKEIG/93mJST+w8XgGsVmDTBlNHxsSA1lfQQSGoRb/qOXQrdnr0SZo7s
 UPRC6Xo5wQl1T3GAEY3PMjGi/LemAHGJBA4crwCguNMo/kaPUjMU060+jSYtpY+oMTsEAJtvUoypr
 i3FY6dTgbdPj3dbCbfvkneDCTVOBAZKHUen1VzYvA6slmu1cY9j1VVZtmVbyZdCzCE+eN2qwj3BN4
 BYbPshytlBCDIc4wHFrSBb+TR/798y1BNC56EcgyPrlDPZMq3Qqm6dNpmqd57bHy/EjW4ohLzjN8F
 jCkdKKD3bA/9cOnH2eLxGXSCkEXN6PIv7F1kb2Jlq+AEktianPIMXAAbgAd/2BkAQQjmfJa16vO1q
 7vfb99YYP6a7X72u81F6CUqyLYbfr6OFibaYlFUFjfFNO+FcFLbeIi33LexDAatkvNWrjas+j4dW+
 QUd3X6clWk++unXopqvuISJ7ymooLQbSWFuIEtlbnQgPGlrZW50QHJlZGhhdC5jb20+iF4EExECAB
 4FAkPp/6sCGyMGCwkIBwMCAxUCAwMWAgECHgECF4AACgkQeWZm7NS+6YnnKgCeIUAAws0mlq171TX
 C4dnson+aVocAn045oaz0INt+kumeXNAWHDkyM8nitBtJYW4gS2VudCA8cmF2ZW5AdGhlbWF3Lm5l
 dD6IXAQTEQIAHAQLBwMCAxUCAwMWAgECHgECF4AFAkO5FgICGQEACgkQeWZm7NS+6YlQKACguFPsv
 2lDpFCd/0x49XjgPp5KhfMAnimiDYk9Va36ZsYXVrM1hVy+wkPhtCBJYW4gS2VudCA8cmF2ZW5AaG
 VyYS5rZXJuZWwub3JnPoheBBMRAgAeBQJDUcoVAhsjBgsJCAcDAgMVAgMDFgIBAh4BAheAAAoJEHl
 mZuzUvumJNNkAni8tvmTwGuLB2QMBY9Hs/hxaeXGsAJ0Ts2f5bmhQ2aEdofUYeuqefzlNLw==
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

On Tue, 2026-12-08 at 18:17 +0900, Kyuwon Cho wrote:
> On Tue, 2026-12-08 at 16:16 +0800, Ian Kent wrote:
> > I still don't understand the case that's being described but, after
> > re-reading the above paragraph, I will say that expires for a given
> > mount are synchronous as are mounts (because it makes it simpler
> > and
> > it fits in well with expected operation behaviours). I really don't
> > know where these next and last expires are coming from as all
> > waiters
> > for a given expire wait or progress together and should be
> > synchronised
> > under a mutex.
>=20
> The two expires are not concurrent.=C2=A0 They are two consecutive
> AUTOFS_IOC_EXPIRE_MULTI calls on the same dentry; the second starts
> after the first has returned.=C2=A0 What overlaps is the second expire an=
d
> a path walker that is still finishing its wait for the first one.
>=20
> > If you can describe the scenario clearly there maybe
> > races with path walkers (->d_manage()) prior to talking the lock or
> > after the lock is released which may be what I'm missing.
>=20
> Yes, it is a path walker after fs_lock is released.=C2=A0 On an indirect
> mount with a key "key" that has a filesystem mounted on it:

Thanks for the effort explaining the scenario, I appreciate it very
much.
=20
>=20
> 1. The daemon calls AUTOFS_IOC_EXPIRE_MULTI with AUTOFS_EXP_FORCED.
> =C2=A0=C2=A0 autofs_expire_indirect() picks "key", sets AUTOFS_INF_EXPIRI=
NG and
> =C2=A0=C2=A0 calls init_completion(&ino->expire_complete).
> =C2=A0=C2=A0 autofs_do_expire_multi() sends the expire packet and sleeps =
in
> =C2=A0=C2=A0 autofs_wait().
>=20
> 2. A process stats a path below "key".=C2=A0 autofs_d_manage() calls
> =C2=A0=C2=A0 autofs_expire_wait(), which sees AUTOFS_INF_EXPIRING under
> fs_lock,
> =C2=A0=C2=A0 drops fs_lock and sleeps in autofs_wait(sbi, path, NFY_NONE)=
 on
> the
> =C2=A0=C2=A0 same wait queue entry.
>=20
> 3. The daemon answers with AUTOFS_IOC_READY and leaves the mount in
> =C2=A0=C2=A0 place.=C2=A0 (The reproducer does not unmount; an expire who=
se umount
> =C2=A0=C2=A0 fails ends the same way on the kernel side.)=C2=A0 Both slee=
pers are
> =C2=A0=C2=A0 woken.
>=20
> 4. The expirer runs first.=C2=A0 It clears the flags, calls
> =C2=A0=C2=A0 complete_all(&ino->expire_complete) and returns to the daemo=
n.=C2=A0
> The
> =C2=A0=C2=A0 path walker has been woken but has not run yet.
>=20
> 5. The daemon calls AUTOFS_IOC_EXPIRE_MULTI again, as the comment
> above
> =C2=A0=C2=A0 autofs_expire_multi() asks ("Call repeatedly until it return=
s
> =C2=A0=C2=A0 -EAGAIN").=C2=A0 The expire is forced, so last_used does not=
 hold it
> =C2=A0=C2=A0 back, and the walker holds no reference inside the mounted
> =C2=A0=C2=A0 filesystem, so the mount is not busy and "key" is picked aga=
in.
> =C2=A0=C2=A0 After synchronize_rcu(), autofs_expire_indirect() sets
> =C2=A0=C2=A0 AUTOFS_INF_EXPIRING and calls init_completion() again, which=
 sets
> =C2=A0=C2=A0 done back to 0.=C2=A0 The second expire packet goes out.

Not actually the way it works in autofs version 5 but I do get the
scenario your describing. And even though it doesn't quite work that
way it sounds like something that could happen.

At least now I can look at the patch with an understanding of the
what's being fixed.

Thanks again,
Ian
>=20
> 6. The path walker now runs.=C2=A0 autofs_wait() returns the status of th=
e
> =C2=A0=C2=A0 first expire, and wait_for_completion() finds done =3D=3D 0.=
=C2=A0 The
> walker
> =C2=A0=C2=A0 sleeps in TASK_UNINTERRUPTIBLE until the second expire compl=
etes,
> =C2=A0=C2=A0 although it never called autofs_wait() for that expire.
>=20
> That is the hung task in the report: the reproducer holds the second
> token for seven seconds, and the walker stays in D state in
> wait_for_completion() for that time.
>=20
> If the walker instead reaches wait_for_completion() before step 4,
> the
> reset in step 5 hits it inside the completion.=C2=A0 complete_all() wakes
> it, it retakes x->wait.lock in do_wait_for_common(), and the second
> init_completion() runs init_swait_queue_head(), which re-initializes
> that raw spinlock while the walker holds it.=C2=A0 init_completion() runs
> under fs_lock only, which the walker does not hold there.=C2=A0 That is
> the
> "spinlock already unlocked" report from wait_for_completion().
>=20
> The commit message described this second case wrongly: complete_all()
> unlinks the waiters, so the problem is the lock being re-initialized
> while it is held, not a waiter left on the list.=C2=A0 I will fix the
> description in v2.
>=20
> > You haven't provided a reproducer that I can look at to understand
> > the cause of the case your describing.
>=20
> It is below.=C2=A0 It needs root and at least two CPUs.=C2=A0 It mounts a=
n
> indirect autofs on /tmp/autofs-race, mounts a tmpfs on "key" and
> plays
> the daemon itself.=C2=A0 A SCHED_FIFO thread on CPU 1 issues the two
> forced
> expires.=C2=A0 The path walker is a nice-19 child pinned to CPU 0, and a
> SCHED_FIFO busy loop on CPU 0 keeps it off the CPU from the first
> AUTOFS_IOC_READY until the second expire packet arrives (steps 3 to
> 5).
> The program then holds the second token for seven seconds with
> hung_task_timeout_secs set to 2.
>=20
> On mainline fe6ff8d5d675 the walker is in state D after the reset and
> the hung-task warning fires.=C2=A0 With the patch the walker returns as
> soon
> as the first expire completes, because it sees expire_seq change.
>=20
> Thanks,
> Kyuwon
>=20
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <linux/auto_fs.h>
> #include <poll.h>
> #include <pthread.h>
> #include <sched.h>
> #include <signal.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/ioctl.h>
> #include <sys/mount.h>
> #include <sys/resource.h>
> #include <sys/stat.h>
> #include <sys/types.h>
> #include <sys/wait.h>
> #include <unistd.h>
>=20
> static int rootfd;
> static int packet_fd;
> static volatile int stop_blocker;
>=20
> static void die(const char *s)
> {
> =09perror(s);
> =09exit(1);
> }
>=20
> static void pin_cpu(int cpu)
> {
> =09cpu_set_t set;
> =09CPU_ZERO(&set);
> =09CPU_SET(cpu, &set);
> =09if (sched_setaffinity(0, sizeof(set), &set))
> =09=09perror("sched_setaffinity");
> }
>=20
> static void set_sysctl(const char *path, const char *value)
> {
> =09int fd =3D open(path, O_WRONLY);
> =09if (fd < 0)
> =09=09return;
> =09(void)write(fd, value, strlen(value));
> =09close(fd);
> }
>=20
> static void *expirer(void *unused)
> {
> =09struct sched_param sp =3D { .sched_priority =3D 80 };
> =09int how =3D AUTOFS_EXP_FORCED;
> =09int i;
>=20
> =09pin_cpu(1);
> =09if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp))
> =09=09perror("pthread_setschedparam");
>=20
> =09/* The second call must reset expire_complete before the low
> priority
> =09 * path walker gets to consume the first call's
> complete_all(). */
> =09for (i =3D 0; i < 2; i++) {
> =09=09int ret =3D ioctl(rootfd, AUTOFS_IOC_EXPIRE_MULTI,
> &how);
> =09=09fprintf(stderr, "expire[%d] returned %d errno=3D%d\n",
> i, ret, errno);
> =09}
> =09return NULL;
> }
>=20
> static void *cpu_blocker(void *unused)
> {
> =09struct sched_param sp =3D { .sched_priority =3D 70 };
> =09pin_cpu(0);
> =09if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp))
> =09=09perror("blocker pthread_setschedparam");
> =09while (!__atomic_load_n(&stop_blocker, __ATOMIC_RELAXED))
> =09=09asm volatile("pause" ::: "memory");
> =09return NULL;
> }
>=20
> static int read_packet(struct autofs_v5_packet *pkt, int timeout_ms)
> {
> =09struct pollfd pfd =3D { .fd =3D packet_fd, .events =3D POLLIN };
> =09char *p =3D (char *)pkt;
> =09size_t left =3D sizeof(*pkt);
>=20
> =09if (poll(&pfd, 1, timeout_ms) <=3D 0)
> =09=09return -1;
> =09while (left) {
> =09=09ssize_t n =3D read(packet_fd, p, left);
> =09=09if (n <=3D 0)
> =09=09=09return -1;
> =09=09p +=3D n;
> =09=09left -=3D n;
> =09}
> =09fprintf(stderr, "packet type=3D%d token=3D%u name=3D'%.*s'\n",
> =09=09pkt->hdr.type, pkt->wait_queue_token, pkt->len, pkt-
> >name);
> =09return 0;
> }
>=20
> static char proc_state(pid_t pid)
> {
> =09char path[64], buf[512], *r;
> =09int fd;
> =09ssize_t n;
> =09snprintf(path, sizeof(path), "/proc/%d/stat", pid);
> =09fd =3D open(path, O_RDONLY);
> =09if (fd < 0)
> =09=09return '?';
> =09n =3D read(fd, buf, sizeof(buf) - 1);
> =09close(fd);
> =09if (n <=3D 0)
> =09=09return '?';
> =09buf[n] =3D 0;
> =09r =3D strrchr(buf, ')');
> =09return r && r[1] =3D=3D ' ' ? r[2] : '?';
> }
>=20
> int main(void)
> {
> =09int p[2], mfd, status;
> =09char opts[160];
> =09pthread_t th, blocker;
> =09struct autofs_v5_packet first, second;
> =09pid_t lookup;
> =09struct stat st;
>=20
> =09setvbuf(stderr, NULL, _IONBF, 0);
> =09(void)setpgid(0, 0);
> =09if (mkdir("/tmp/autofs-race", 0700) && errno !=3D EEXIST)
> =09=09die("mkdir mountpoint");
> =09if (pipe2(p, O_CLOEXEC))
> =09=09die("pipe2");
> =09snprintf(opts, sizeof(opts),
> =09=09"fd=3D%d,pgrp=3D%d,minproto=3D5,maxproto=3D5,indirect",
> p[1], getpgrp());
> =09if (mount("autofs", "/tmp/autofs-race", "autofs", 0, opts))
> =09=09die("mount autofs");
> =09close(p[1]);
> =09packet_fd =3D p[0];
> =09rootfd =3D open("/tmp/autofs-race", O_RDONLY | O_DIRECTORY);
> =09if (rootfd < 0)
> =09=09die("open autofs root");
> =09if (mkdirat(rootfd, "key", 0700) && errno !=3D EEXIST)
> =09=09die("mkdir key");
> =09if (mount("tmpfs", "/tmp/autofs-race/key", "tmpfs", 0,
> "size=3D4m"))
> =09=09die("mount tmpfs");
> =09mfd =3D open("/tmp/autofs-race/key/present", O_CREAT | O_RDWR,
> 0600);
> =09if (mfd >=3D 0)
> =09=09close(mfd);
>=20
> =09if (pthread_create(&th, NULL, expirer, NULL))
> =09=09die("pthread_create");
> =09if (read_packet(&first, 10000))
> =09=09die("first expiry packet");
> =09if (first.hdr.type !=3D autofs_ptype_expire_indirect)
> =09=09die("unexpected first packet");
>=20
> =09lookup =3D fork();
> =09if (lookup < 0)
> =09=09die("fork lookup");
> =09if (lookup =3D=3D 0) {
> =09=09(void)setpgid(0, 0); /* not the autofs daemon's
> process group */
> =09=09pin_cpu(0);
> =09=09(void)setpriority(PRIO_PROCESS, 0, 19);
> =09=09fprintf(stderr, "lookup entering stat\n");
> =09=09_exit(stat("/tmp/autofs-race/key/present", &st) ? 2
> : 0);
> =09}
>=20
> =09/* Allow the lookup to join the first expiry wait queue.=C2=A0 It
> sleeps
> =09 * interruptibly there; after READY it will become
> uninterruptible only
> =09 * if it misses expire_complete's first generation. */
> =09usleep(700000);
> =09fprintf(stderr, "lookup state before READY: %c\n",
> proc_state(lookup));
> =09/* The path walker has joined generation 1.=C2=A0 Keep it off CPU
> 0 across
> =09 * expiry 2's synchronize_rcu(); userspace execution itself
> is an RCU
> =09 * quiescent state, so this does not prevent the grace
> period. */
> =09if (pthread_create(&blocker, NULL, cpu_blocker, NULL))
> =09=09die("pthread_create blocker");
> =09usleep(100000);
> =09pin_cpu(1);
> =09if (ioctl(rootfd, AUTOFS_IOC_READY, first.wait_queue_token))
> =09=09die("ready first");
>=20
> =09if (read_packet(&second, 10000))
> =09=09die("second expiry packet");
> =09__atomic_store_n(&stop_blocker, 1, __ATOMIC_RELAXED);
> =09(void)pthread_join(blocker, NULL);
> =09fprintf(stderr, "lookup state after generation reset: %c\n",
> proc_state(lookup));
>=20
> =09set_sysctl("/proc/sys/kernel/hung_task_timeout_secs",
> "2\n");
> =09set_sysctl("/proc/sys/kernel/hung_task_check_interval_secs",
> "1\n");
> =09/* A genuine miss leaves the lookup in D state in
> =09 * wait_for_completion() until this second token is
> released. */
> =09sleep(7);
> =09fprintf(stderr, "lookup state after 7s: %c\n",
> proc_state(lookup));
>=20
> =09if (ioctl(rootfd, AUTOFS_IOC_READY,
> second.wait_queue_token))
> =09=09perror("ready second");
> =09(void)pthread_join(th, NULL);
> =09if (waitpid(lookup, &status, 0) < 0)
> =09=09die("waitpid");
> =09fprintf(stderr, "lookup exit status=3D%d\n", status);
>=20
> =09(void)umount2("/tmp/autofs-race/key", MNT_DETACH);
> =09(void)ioctl(rootfd, AUTOFS_IOC_CATATONIC, 0);
> =09close(rootfd);
> =09(void)umount2("/tmp/autofs-race", MNT_DETACH);
> =09return 0;
> }
