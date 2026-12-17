Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465763;
	b=eQZDtSfaRmerUjPE0PvtoNVwSjwjzeUoADAWlpXR9aQWbB92DzvTqiMb8hQqIq8H0ozd
	 lC+FzNk4TkWewFGl7DtA1qds9IYYuQvkhunfxv19x8C+sOvwcsFuFzpelIHueWSUFG2C4
	 bPa98XDFW9EJa6hN7tNrFcT6RWRN7aDdZ7lP30boMuegy/eEeN+Z7Tc4U/SxnR2x3FjsO
	 DqnWhwrgZhExLkznCJL7fZ5IwSiK1AGReBz4QLqYrMtq7DKC9FdFCRxqoPNzyYUn6xI4K
	 DhC97vv8v3mk/RyJORtgfje+4yoe6u6bi0v8KWmwVPSQOphivhHSl68hviTGa/GbFMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465763;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vSgkrBuIXDK41oMSYv1GF/dV3y+8F9FIuliJNYHWRc0=;
	b=U+zu88EXqsgliDNjp2/+uoXw1fqr/kJ9SQ3MC8h+EaXKDClfJI45NTbQgWQLEwIg+bj4
	 6JU7zpZnhgdxbjFlF8j6N9GPv67fGRRblsm9DP+0CTgRRkJNlT7iEiC0UiX94nQNOTnXG
	 IceAJTeULQM3Yhhzn/JUUeX7t9nT2S07v1qQ5HukPAy7irxmFqU9Xe5rhsve5u6x5aujJ
	 vAnvkilNv/ozuPikRHDqsblwRYp3QUHxEUwQozZI3+P+SZZfWQlVmxlWjZ89mkK4B6N3q
	 F62YgmAni+XeOxHbXTcC20Mn7ZO0l8BKEuYsgGl/0y5ukrnjo7UdZGDDjtm24WCw8/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=JXrCj8sd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.90
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021090.outbound.protection.outlook.com [52.101.52.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99728606A32E
	for <iwd@lists.linux.dev>; Thu, 17 Dec 2026 00:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99728606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=JXrCj8sd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HAJ2gytDynbd3+Xlqg3FtQIIL1Lf36hVQ+ykflbNfAFtRzpZ65ONGoeUVw0xT0K9PgQ/sfts9Cqp+mlirD93IFbBRTftxohIzb36wI2ceZDZBRmbyrhQHdFSVdYZUoV02t8SOOn5QjyOekq0XmGw1prS56PU6e0nbYBX3f2sKlkw/u1uz59rXoq0gT53+tSaEhnjiTeAg5j1vIDBGll9iBZZ4eWbE2BGEJueHwKkqa07RLXefyIxf4CdEgKKYkByjxEocxB1ReK+s5ulPVTYXFjoDIJfVIVHAXQWzNojG8MB4pU0yiaAzhSap9EjmMjGt7Ea39teMZs9t1x9IaB/RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=vSgkrBuIXDK41oMSYv1GF/dV3y+8F9FIuliJNYHWRc0=;
 b=fCy5VV07jYPq/vbO8gqbj5OI/8j8fXe1U8MB/VPq0v0OD7JUxK9LTiLYRzjbbe9bwMJgtW6d6YfXA3xXVjTl6mpEOZCvyeWiXHm2vCt6lZ1a3UHgFTEg9kCPWtK2WhibSNPmGeGRQYWmxdmDRJJ+gvEUA2i6nttfZbE0H6rqQqNLRPZv04uyx6CMldQZw2VOxeXqYOyzeJVkN2L6WPPMqD9/pLEp4ciRxtc19n6IlaTZV7e2q+/jty3k1KrZXfD3rwHmENg42OrEZTx/mOS9FHNivHv/iC3/BWRALrU3WPRhJqSVzotc6QtavkjCZCvZ4/kKlLfpmfPgjyn7iYUp6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vSgkrBuIXDK41oMSYv1GF/dV3y+8F9FIuliJNYHWRc0=;
 b=JXrCj8sd+8JIFFP0XgLtDZV6H8cjR7VHMqOnB91LFYlg1q9BLee5mHxQqR6k6DReEJIE6fFD1Yu/wqT5EZM9ECuATNbJkcMPgaSewVKYkP8swNZBLSuatSJp75/dSuq+skjuVh3zHaafdXF/ptD4Drmr1txjxi7BFyukyPPzkdg=
Received: from BY3PR05MB8050.namprd05.prod.outlook.com (2603:10b6:a03:36c::17)
 by DS0PR05MB9744.namprd05.prod.outlook.com (2603:10b6:8:14c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 00:02:37 +0000
Received: from BY3PR05MB8050.namprd05.prod.outlook.com
 ([fe80::e320:abb9:b701:a340]) by BY3PR05MB8050.namprd05.prod.outlook.com
 ([fe80::e320:abb9:b701:a340%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 00:02:37 +0000
From: "Waldrep, Jonathan" <waldrep@vt.edu>
To: "iwd@lists.linux.dev" <iwd@lists.linux.dev>
Subject: ECC certificate support
Thread-Topic: ECC certificate support
Thread-Index: AQHdjbiXo1vjfhjOv0m7+ehERBYvrw==
Date: Thu, 17 Dec 2026 00:02:37 +0000
Message-ID:
 <BY3PR05MB80505FAD93C61CF47ADB3C51DB5E2@BY3PR05MB8050.namprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY3PR05MB8050:EE_|DS0PR05MB9744:EE_
x-ms-office365-filtering-correlation-id: c5b27f25-5574-4ec9-1f17-08df5bd10f93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|10070799003|786006|376014|1800799024|56012099006|11063799006|261009223027099003|261009221727099003|261009223327099003|6133799003|261009221227099003|4133799003|261009220027099003|38070700021|18002099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021135927099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 nU/9gUExEioJE9n5dbj9l5TFh1YQVMTq+NujYXjIz3uYhZbNEk9aIXRifilGCRyKBIbv90b/GYuQVgv8bSHqHV1GB2YPZN4JfQYqXEkMzwcXXoVnUTtSirQV8Ar95aiEldDLqydD7XPMD1koKJJOvbDUrRwRcIancAi7LtzbUvFdvB4gjStn4R8xUMjJTVTRlSFnLKyqLCQJVSiyIlCXseZsTu/ITkmNPq6SOH1HSnztl5beumQh94NSLG/oDd/4BmWkoLCUyIgv7RgPxmd5BmxAJl4WCa87gaeEboPLs7PT572o7Gx0FguidsDuimA1UMy76XpopZ3L1LFsXeHd19LSwa4aXefKS75n5pQFyjV1LA0s3wjxDu/zzU08hskvLO3JRYPcrq7fOr4lfODS/duE2tPZ9+mL1QlzyYsLDOxRwN+kAp4kq9GwUZ5OIcRFX4hiz0pp+r6iA61cGm5IKo+zI25n7WT35i60BzvXZEw+xVe58r2cm8IJyBHowc6F9qHbnwpK6fbpo1ejWztJqZdI4rHP4GP9cBhTgoMOdra5MhTofyRgCcyqdfFBFa5CUVOVndNMhr/kRzPotAxi6OL+CxZ0qF0kpA9bn8WmZggA/3dUzNSfalGprsumpWEnUI+K1iyRplSQjLf3wEEg0YOGbTuO1X8jcgneiIp5wJtBgGXa7DFsQ0VtHAyvsmS69u/Y22UUWzoj9Qhqck0x2g==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY3PR05MB8050.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(786006)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(261009221727099003)(261009223327099003)(6133799003)(261009221227099003)(4133799003)(261009220027099003)(38070700021)(18002099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FAMDKGWzp+iUi7vvR0q/D8rIkKgFqDVjXnspNHof1GC2t1lc5pA2WlgnR4?=
 =?iso-8859-1?Q?dsCnyd2p4ODMbTK4xWUGO+b3DJnxOfAvSy6GeqJXjzoEN8Wu6++Ib24hfY?=
 =?iso-8859-1?Q?LSweABw8TSe/11sfWCnN98W4FobYcWzMJk8xPSY9Cnt91cZKSsiQMDRhAy?=
 =?iso-8859-1?Q?bVzy7q5rX5EyCbTQemA5DAtTNcuICT3Ao4WM2J2EvrBoHb0c44Nmre1ltm?=
 =?iso-8859-1?Q?38Ttz8+8zWvUZCDrIN4CeCeYYAXvD2wkJvSqV9ArNn0V0hdZJ7ysHpd1P7?=
 =?iso-8859-1?Q?gULnPiC0EuYdNCZr7YASWr+dsSniTf2GSGHizTQ5e+CxEr7G2Dr7e6M0yN?=
 =?iso-8859-1?Q?sH6MoLv3wClyZ8q3oP/zbPCVgi77DF10VyLiSY7V3dRENUJAqWLFn/dCt5?=
 =?iso-8859-1?Q?qIj/KR1LYKnFwrR8Oc6DEpBu1fWb7DloUxP+EqWwlAYBCYlMUOarZS/je3?=
 =?iso-8859-1?Q?kMLJve4VfGfCl4OwzTtrdHZc+U5meYaU1vdmkyzTqugma9G4LhghttvaFJ?=
 =?iso-8859-1?Q?E+jWOeW4uajVeIq53aOGYiOCOzcpAnVpKDobnDXIxtTbPoExFWj9IZvbOs?=
 =?iso-8859-1?Q?06ixks018O+kYYkgw/x2XQZURmhtZ2nny3KGHC3NtWS3Sa6pJ2n4U8VAYk?=
 =?iso-8859-1?Q?F2jeoXCM5S91TxBlm32XYVs+SDTxOUYFo6+ohF6OLb9gxy750jj5RMPhha?=
 =?iso-8859-1?Q?a6CCbn/g5uHshtmdLMBpDxtfxlSJQdCLh1dCllhu9NRsMknRqcmRa3b9gH?=
 =?iso-8859-1?Q?06ACxR1KmhnQzcG31CBgAI9fOLAPpLF0THR/H622eLV4ZZPBJY0VqikoeU?=
 =?iso-8859-1?Q?A0dy31y6qQ8SFn8dFi+HyITTQKY3BS/+RJEN4R60rV49qDDBsuMt75jJta?=
 =?iso-8859-1?Q?wiBp1fgDaHcBXWdZKIiNWHj/w1K35CVckOVYvg24NRtRlD9WyFT0+UuFFk?=
 =?iso-8859-1?Q?mTjJNA91xZ1vAyHGZlNQQ+GO3+6TqAN2bKqt8IDYo7o/B2c1ypJ19SIgbH?=
 =?iso-8859-1?Q?rHVwnb1UbC48CTcKxz2UqrwQdtquCH1ZWqrakPGCIG1vNSOt7cS7bfVYi+?=
 =?iso-8859-1?Q?+7n0dLG1sGPM/Ej/3YuKTUF3gdCRysl0o7/awvfKzlLPy/uBn0JlLUU6Le?=
 =?iso-8859-1?Q?kan2W5/xsIW348io7wGAqWIkWnYEVu/gtGLncZr9Wm7wZ3d53A5UjxUGCO?=
 =?iso-8859-1?Q?BGxfkzqIvBE82GAc4QaFJz0NXv94VRPng+urqEvtFGzA31GYoRE24uL6rb?=
 =?iso-8859-1?Q?Yo1OPfeZ8sfIRUkHH66dUZhKpQqliwYashy52xc+XkfbtORz9RNatfs1Ba?=
 =?iso-8859-1?Q?l9IG2gSt4m7BD7tQhusH1bKI8qJiPTweRqKlrCdGh2dgZSXLr7lZXkvAlH?=
 =?iso-8859-1?Q?Maod4A+9MVU8ogzHHR1KBFZsLXsBtZ7ZGrS8JaIbmq0fZT8h+H+ncY7Rf0?=
 =?iso-8859-1?Q?CQqp8yVVLXSinxCeGhx4dfrXRUBRk8k5oqD3kYWbDSiD8kFtDi1tbJZ8Wo?=
 =?iso-8859-1?Q?riFnuUCZ0iGFXiE1lY6F4vMIgE9wgBR+OdZ0Xj9nUoT8sD3ctlpYf4/Rls?=
 =?iso-8859-1?Q?ZK181lHot6RUjDSWj2t4IiPmEy8/OlJeX4BvgeeoTmz6oAx9QSbRSE1lsb?=
 =?iso-8859-1?Q?I5rMvTF63E5SK45d1hQfaxTH7RVCbGxkhtYy3MBqeNVj79QMmrbooZkVvG?=
 =?iso-8859-1?Q?X76TegXyev688tJ1WEcjmx3r2z/kN3hPVttrgz2/fLnHAgN73DM1Sam6H4?=
 =?iso-8859-1?Q?O+rDLA2AbOTI0OT9Txy9Vn7q8M6EFVgaWLbnIAezQYOxt20EoUaT2yQN2E?=
 =?iso-8859-1?Q?BNx6qZrOnhFqYEFGFqorz8o8o1IQlFY=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: iwd@lists.linux.dev
List-Id: <iwd.lists.linux.dev>
List-Post: <mailto:iwd@lists.linux.dev>
List-Help: <mailto:iwd+help@lists.linux.dev>
List-Subscribe: <mailto:iwd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iwd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iwd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY3PR05MB8050.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5b27f25-5574-4ec9-1f17-08df5bd10f93
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 00:02:37.6889
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zcYARQ+JBXKe6EWn764ckl1gEDIhM0qmjtbyzZoD0sdjuVHHbQFtZnFAqqZRkhyK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR05MB9744

First, if this is the wrong place to report a bug without a corresponding p=
atch, please let me know and point me in the right direction.=0A=
=0A=
I'm a network administrator and iwd user. We are in the process of switchin=
g from PEAP-MSCHAPv2 to EAP-TLS, and with that change we are also moving to=
 certificates that use ECC keys. I have been unable to get iwd to use any s=
uch certs for the client or the server.=0A=
=0A=
Using ECC client certificates, the daemon refuses to load the key from the =
configuration. When using ECC server certificates, the client and server ca=
nnot agree on a cipher suite.=0A=
=0A=
I've tested iwd on Debian and Arch Linux with the similar results, so I don=
't think it is an issue with the packaging messing something up with linkin=
g to ell. Our RADIUS/wireless setup is working for all other clients that I=
've thrown at it (wpa_supplicant, mobile devices, and non-linux desktop OSe=
s), so I have a high level of confidence in our infrastructure configuratio=
n (at least for this problem).=0A=
=0A=
I'm going to be out of the office from now until about 2027-01-11. Feel fre=
e to ask for more info, but a (useful) response may be delayed until then. =
Also, yes, I know, ECC is (probably?) not as strong as we thought it was a =
week ago. The irony is not lost on me.=0A=
=0A=
Config using ECC for the client and server:=0A=
[Security]=0A=
EAP-Method =3D TLS=0A=
EAP-Identity =3D anonymous@vt.edu=0A=
EAP-TLS-ClientCert =3D embed:waldrep.crt=0A=
EAP-TLS-ClientKey =3D embed:waldrep.p384=0A=
EAP-TLS-CACert =3D embed:eduroam.nis.vt.edu_R_1_0=0A=
EAP-TLS-ServerDomainMask =3D eduroam.vt.edu=0A=
[@pem@waldrep.crt]=0A=
-----BEGIN CERTIFICATE-----=0A=
MIICxjCCAkygAwIBAgIQfPeFjCCzpqdy6dOEGitkajAKBggqhkjOPQQDAzAxMQ8w=0A=
DQYDVQQKDAZ2dC5lZHUxHjAcBgNVBAMMFWVkdXJvYW0gQ2xpZW50cyBJOjI6MDAe=0A=
Fw0yNjEyMTAyMDA5MDBaFw0zNjEyMTAyMDE5MjVaMCcxDzANBgNVBAoMBnZ0LmVk=0A=
dTEUMBIGA1UEAwwLdWlkOjE4Mzg1OTcwdjAQBgcqhkjOPQIBBgUrgQQAIgNiAATk=0A=
XQzhNDjV3AlnyWffIhefAL0+RgZinKI2bmyPMh/jkKjx4aobFg+2OPGBKDVZlnVz=0A=
xjNQjQ6RU+hOklOBUWJCffUm7dCMIW5VO81shG88jBLvVdMgOFLYg9wiDiv3EYKj=0A=
ggExMIIBLTBoBgNVHSMEYTBfgBRvrlgpD2Wc44E19Xx4xyXUlLQ7NaE1pDMwMTEP=0A=
MA0GA1UECgwGdnQuZWR1MR4wHAYDVQQDDBVlZHVyb2FtIENsaWVudHMgUjoyOjCC=0A=
EGYHQkJ0CM+xjI4lYIhVdgQwHQYDVR0OBBYEFDETySrKL2Vtiyvz+r7psnpRICJv=0A=
MAwGA1UdEwEB/wQCMAAwDgYDVR0PAQH/BAQDAgWgMBMGA1UdJQQMMAoGCCsGAQUF=0A=
BwMCMG8GA1UdHwRoMGYwZKBioGCGXmh0dHA6Ly9jcmwuc2VjdXJldzIuY29tL2Ny=0A=
bC80M2Y4YmI5Yy03NzYyLTRjY2MtOTY5My1jMTM4NmJiZjY1NDUvZWR1cm9hbSUy=0A=
MENsaWVudHMlMjBJOjI6MC5jcmwwCgYIKoZIzj0EAwMDaAAwZQIwU4u3i7Nzn2Wh=0A=
hGB4GRUDYa5lM/fXeRkXu/yRM3IZGQLWVRZ/IG3c+XRgTq+cV5EkAjEAniJWwcIZ=0A=
ORXguX2GMEECwVVWxE9eZQEgqaLNnKjDGuQiQ7BJc6gPZX3KG3bYdgor=0A=
-----END CERTIFICATE-----=0A=
[@pem@waldrep.p384]=0A=
-----BEGIN PRIVATE KEY-----=0A=
(snip)=0A=
-----END PRIVATE KEY-----=0A=
[@pem@eduroam.nis.vt.edu_R_1_0]=0A=
-----BEGIN CERTIFICATE-----=0A=
MIICUTCCAbKgAwIBAgIUG/xg5XVtpMENnvDQBdnoLyu55CowCgYIKoZIzj0EAwQw=0A=
HzEdMBsGA1UEAwwUZWR1cm9hbS52dC5lZHUgUjoxOjAwIBcNMjYxMjE1MDAwMDAw=0A=
WhgPMjA3NjEyMTUyMzU5NTlaMB8xHTAbBgNVBAMMFGVkdXJvYW0udnQuZWR1IFI6=0A=
MTowMIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQAeaHS4kQOmylfVggD5TKGrMNh=0A=
LUPjkVy5l9OISe6ZhNyWUym9SqxnwF67wyXuPAI99TTQmdThFmyGoE/y3AtldB8B=0A=
CFrrCMWfhg6bi05m0YqxSSv/ArWVgUJUFNHyEkD70dW6zoeQMsV7M8z6P/H2lytw=0A=
frgwdG8yV8ucJpSA/UBT15KjgYYwgYMwDgYDVR0PAQH/BAQDAgIEMA8GA1UdEwEB=0A=
/wQFMAMBAf8wHQYDVR0OBBYEFGr8T/p4yo/rw3YLpK5p4bxQEkR1MB8GA1UdIwQY=0A=
MBaAFGr8T/p4yo/rw3YLpK5p4bxQEkR1MCAGA1UdHgEB/wQWMBSgEjAQgg5lZHVy=0A=
b2FtLnZ0LmVkdTAKBggqhkjOPQQDBAOBjAAwgYgCQgD06oaWq6bcIQ716lzMj8GH=0A=
281E8GBRDGCMG0IQLjI0IuFeejkSRvEM7XlCIaP18b/Wqbj6hV7zu/vWXLhDgZbs=0A=
FgJCAXUJP7VK+jhLCvVQ3VtM5NpRyx8/BgUKCRj2rZ+45+TlicMNP5LV3yJ2iUGZ=0A=
tKjXtedv4VfR9V2dK4pPzF/m8SfE=0A=
-----END CERTIFICATE-----=0A=
=0A=
The logs produced look something like (trimmed to the part that seems relev=
ant and some context):=0A=
src/wiphy.c:wiphy_radio_work_done() Work item 3 done=0A=
src/agent.c:agent_register() agent register called=0A=
src/agent.c:agent_register() agent :1.5539 path /agent/435041=0A=
src/network.c:network_connect()=0A=
src/network.c:network_connect_8021x()=0A=
Error loading client private key embed:waldrep.p384=0A=
src/agent.c:agent_disconnect() agent :1.5539 disconnected=0A=
src/agent.c:agent_free() agent free 0x559cae3f79a0=0A=
=0A=
=0A=
Config using an ECC server root cert and a client RSA cert:=0A=
[Security]=0A=
EAP-Method =3D TLS=0A=
EAP-Identity =3D anonymous@vt.edu=0A=
EAP-TLS-ClientCert =3D embed:waldrep.crt=0A=
EAP-TLS-ClientKey =3D embed:waldrep.rsa=0A=
EAP-TLS-CACert =3D embed:eduroam.nis.vt.edu_R_1_0=0A=
EAP-TLS-ServerDomainMask =3D eduroam.vt.edu=0A=
[@pem@waldrep.crt]=0A=
-----BEGIN CERTIFICATE-----=0A=
MIIEFTCCAv2gAwIBAgIQIazL4zijrtrWx71LGJHaqTANBgkqhkiG9w0BAQsFADAx=0A=
MQ8wDQYDVQQKDAZ2dC5lZHUxHjAcBgNVBAMMFWVkdXJvYW0gQ2xpZW50cyBJOjE6=0A=
MDAeFw0yNjEwMjExOTAxMDBaFw0zNjEwMjExOTExMjVaMCcxDzANBgNVBAoMBnZ0=0A=
LmVkdTEUMBIGA1UEAwwLdWlkOjE4Mzg1OTcwggEiMA0GCSqGSIb3DQEBAQUAA4IB=0A=
DwAwggEKAoIBAQDAyxnQZp03JJwb6a8tO11QKdf2uyGSirHdY7rWLqtJKmbj57J8=0A=
Lpg0kFa9HNDTCM5zXQ7wjJVl+NaR0SMF8eLcs6VBD8DdgTI6LlBRxKTrc1nQnWZq=0A=
+eSYZ0cY/SUdtzi/7u104CDrLHy/6XWGnenNgj1w4sHBrauq9VaXh1DmqgOzWj0Q=0A=
RSxrWAeWk9GeFPoX0Fnw0CsJ9Nf0uhoe0IPxbXlMulC8pXnkuAz4dVqX54IXCWWH=0A=
f54HhJ51G4i1TH7RFXLFqc87D3W7zJU2mquMZOovsqfATeSPsXQ1wAHy1d98BTPe=0A=
+mj/fYyZTOlwZw6HMIzQX96vmSUMccYT1TzZAgMBAAGjggExMIIBLTBoBgNVHSME=0A=
YTBfgBRhML3LjLVTmqjS919SkkfrTDWg36E1pDMwMTEPMA0GA1UECgwGdnQuZWR1=0A=
MR4wHAYDVQQDDBVlZHVyb2FtIENsaWVudHMgUjoxOjCCEDLO/tL2Uj1IThcexckS=0A=
sOMwHQYDVR0OBBYEFEQVSCJL+T0G1wrn3T2de8oIUvT4MAwGA1UdEwEB/wQCMAAw=0A=
DgYDVR0PAQH/BAQDAgWgMBMGA1UdJQQMMAoGCCsGAQUFBwMCMG8GA1UdHwRoMGYw=0A=
ZKBioGCGXmh0dHA6Ly9jcmwuc2VjdXJldzIuY29tL2NybC8yMTQ2Nzk1NS0yY2Yy=0A=
LTQ2OGUtOTU4NS1kNzI1YmYyMTg3MGYvZWR1cm9hbSUyMENsaWVudHMlMjBJOjE6=0A=
MC5jcmwwDQYJKoZIhvcNAQELBQADggEBADa+AcWuZb7HvD0VPEBa1QHXo5nWVA/+=0A=
wvPE+4SXOd2zamk376OCm6QM5tEd2KCnXjFGpeNrAkrxnVAt9J1MNUMH2+tdhKen=0A=
W3dpnLLuMx48q358TLaDrUijk9fLhJgHzTgkSjlTVHH/SP7uaGUmScv6ELfiupvY=0A=
nYTpJvUFWbjHyi5m/a4fyNpKn4SJSTNPwLtOuHL1umoR5AXsJA1EvshnCkGLM/Yd=0A=
oU/tVvgvd6gHTTissw2i06r58QHYswmLeXiuJQGflFKCaFXRlYQiZwr4MHaFRfb7=0A=
1xyuL9khg/+gUMIfxBTA4XRXJni2PnqRoN/Axv9IkaXD4xtM+bZt87g=3D=0A=
-----END CERTIFICATE-----=0A=
[@pem@waldrep.rsa]=0A=
-----BEGIN PRIVATE KEY-----=0A=
(snip)=0A=
-----END PRIVATE KEY-----=0A=
[@pem@eduroam.nis.vt.edu_R_1_0]=0A=
-----BEGIN CERTIFICATE-----=0A=
MIICUTCCAbKgAwIBAgIUG/xg5XVtpMENnvDQBdnoLyu55CowCgYIKoZIzj0EAwQw=0A=
HzEdMBsGA1UEAwwUZWR1cm9hbS52dC5lZHUgUjoxOjAwIBcNMjYxMjE1MDAwMDAw=0A=
WhgPMjA3NjEyMTUyMzU5NTlaMB8xHTAbBgNVBAMMFGVkdXJvYW0udnQuZWR1IFI6=0A=
MTowMIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQAeaHS4kQOmylfVggD5TKGrMNh=0A=
LUPjkVy5l9OISe6ZhNyWUym9SqxnwF67wyXuPAI99TTQmdThFmyGoE/y3AtldB8B=0A=
CFrrCMWfhg6bi05m0YqxSSv/ArWVgUJUFNHyEkD70dW6zoeQMsV7M8z6P/H2lytw=0A=
frgwdG8yV8ucJpSA/UBT15KjgYYwgYMwDgYDVR0PAQH/BAQDAgIEMA8GA1UdEwEB=0A=
/wQFMAMBAf8wHQYDVR0OBBYEFGr8T/p4yo/rw3YLpK5p4bxQEkR1MB8GA1UdIwQY=0A=
MBaAFGr8T/p4yo/rw3YLpK5p4bxQEkR1MCAGA1UdHgEB/wQWMBSgEjAQgg5lZHVy=0A=
b2FtLnZ0LmVkdTAKBggqhkjOPQQDBAOBjAAwgYgCQgD06oaWq6bcIQ716lzMj8GH=0A=
281E8GBRDGCMG0IQLjI0IuFeejkSRvEM7XlCIaP18b/Wqbj6hV7zu/vWXLhDgZbs=0A=
FgJCAXUJP7VK+jhLCvVQ3VtM5NpRyx8/BgUKCRj2rZ+45+TlicMNP5LV3yJ2iUGZ=0A=
tKjXtedv4VfR9V2dK4pPzF/m8SfE=0A=
-----END CERTIFICATE-----=0A=
=0A=
And associated logs:=0A=
src/eapol.c:eapol_start()=0A=
src/station.c:station_handshake_event() Handshaking=0A=
src/station.c:station_debug_event() StationDebug.Event(handshake-started)=
=0A=
src/netdev.c:netdev_link_notify() event 16 on ifindex 12=0A=
src/netdev.c:netdev_mlme_notify() MLME notification Control Port TX Status(=
139)=0A=
src/netdev.c:netdev_unicast_notify() Unicast notification Control Port Fram=
e(129)=0A=
src/netdev.c:netdev_control_port_frame_event()=0A=
EAP server tried method 25 while client was configured for method 13=0A=
src/netdev.c:netdev_mlme_notify() MLME notification Control Port TX Status(=
139)=0A=
src/netdev.c:netdev_unicast_notify() Unicast notification Control Port Fram=
e(129)=0A=
src/netdev.c:netdev_control_port_frame_event()=0A=
TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type i=
ncompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA's signat=
ure algorithm=0A=
TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type i=
ncompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA's signat=
ure algorithm=0A=
TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type i=
ncompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384's sig=
nature algorithm=0A=
TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type i=
ncompatible with cipher suite TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256's sig=
nature algorithm=0A=
TLS: tls_send_client_hello:1381 non-fatal: Local certificate has key type i=
ncompatible with cipher suite TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA's signa=
ture algorithm=0A=
TLS: tls_tx_handshake:1244 Sending a TLS_CLIENT_HELLO of 122 bytes=0A=
TLS: l_tls_start:3610 New state TLS_HANDSHAKE_WAIT_HELLO=0A=
src/netdev.c:netdev_mlme_notify() MLME notification Control Port TX Status(=
139)=0A=
src/netdev.c:netdev_unicast_notify() Unicast notification Control Port Fram=
e(129)=0A=
src/netdev.c:netdev_control_port_frame_event()=0A=
EAP completed with eapFail=0A=
TLS: tls_reset_handshake:195 New state TLS_HANDSHAKE_WAIT_START=0A=
TLS: tls_reset_handshake:195 New state TLS_HANDSHAKE_WAIT_START=0A=
4-Way handshake failed for ifindex: 12, reason: 23=0A=
src/wiphy.c:wiphy_radio_work_done() Work item 6 done=0A=
=0A=
--=A0=0A=
Jonathan Waldrep=0A=
Network Engineer=0A=
Network Infrastructure and Services=0A=
Virginia Tech=
