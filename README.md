# CarControl — bir neçə telefon (multi-viewer)

## Problem
CarControl 6.x serveri (port 7000) yalnız bir izləyici saxlayırdı:
yeni telefon qoşulanda köhnə telefonun soketi bağlanırdı (`HostService$1`: `currentClient.close()`).
Üstəlik «Cihazlar» siyahısındakı yoxlama (HELLO göndərmədən sadəcə TCP qoşulma)
da canlı izləyicini kəsdiyi üçün ikinci telefon birinci telefonu daim qoparırdı.

## Həll (6.9)
`HostService` yenidən yazıldı:

- Birdən çox izləyici eyni anda: ilk qoşulan yayımı (encoder) başladır,
  sonrakılar həmin axına qoşulur. Kadr bir dəfə kodlanır, bütün telefonlara yazılır.
- Yeni qoşulan telefona `MAGIC + en + hündürlük` başlığı və saxlanmış
  SPS/PPS (codec config) göndərilir — dekoder dərhal başlayır.
- HELLO göndərməyən yoxlama qoşulmaları heç nəyə toxunmur, dərhal bağlanır.
- Hər qoşulmuş telefon toxunuş əmrlərini göndərə bilər.
- Yayım dayananda (paylaşım söndü) bütün soketlər bağlanır → telefonlar özü yenidən qoşulur.
- `clientConnected`, `mode`, `frames`, `info` sahələri köhnə API ilə eynidir.

Başqa heç bir sinif dəyişməyib. APK köhnə açarla (`cc.jks`, alias `cc`) imzalanır,
ona görə lisenziya və yeniləmə yolu pozulmur.

## Yığma
```
./build.sh 6.9 51
```
Baza: `Desktop\Claude\CarControl\CarControl-6.8.apk`.
Nəticə: `CarControl-6.9.apk` (köhnə `HostService` sinifləri silinir, yenisi `classes4.dex` kimi əlavə olunur).

## Quraşdırma
`Desktop\Claude\CarControl\QUR_6.9.bat` — əvvəlki kimi: APK + icazələr + accessibility + ZeroTier.

## Qeyd
Yayım hansı formatda başlayıbsa (video və ya JPEG), hamı onu alır. Proqram
birinci rəqəmə baxıb rejimi özü seçir (`MAGIC` → video, başqa → JPEG),
ona görə qarışıq rejim də açılır.



## 7.0 — oyanma alarmı
`WakeAlarm` indi tam Java mənbəyidir: `src/az/namazov/carcontrol/WakeAlarm.java`.
Köhnə `setRepeating(ELAPSED_REALTIME, 60s)` alarmı nə oyadırdı, nə də Doze-da işləyirdi.
İndi `setAndAllowWhileIdle(RTC_WAKEUP, now+60s)` — `onReceive` özü `schedule()`
çağırdığı üçün alarm özünü yenidən qurur. Bazadakı `WakeAlarm*.smali` silinir,
sinif HostService ilə birlikdə `classes4.dex`-ə düşür. Smali yamağı yoxdur.

```
./build.sh 7.0 52
```

## 7.3 — cihaz rejimi, icazə məlumatı, sadə yenilənmə

Maşın rejimi (M):
- `HostService` işə düşəndə `PermAsk` yoxlayır: ekran paylaşımı və ya
  accessibility icazəsi yoxdursa ekranda qısa məlumat + «Təsdiq et» düyməsi çıxır
  (üzən pəncərə icazəsi varsa üzən pəncərə, yoxsa bildiriş).
- Düymə lazım olan sistem pəncərəsini açır. Avtomatik təsdiq (`AccFix`,
  `ConsentFix`) əvvəlki kimi ilk cəhddir.

Yuxu və işə düşmə:
- `WakeAlarm` artıq `ELAPSED_REALTIME` + 10 dəqiqədir — dərin yuxuda cihazı
  oyatmır. Bu yalnız qeyddir; məcburi oyanma və enerji sərf edən servis YOXDUR.
- `BOOT_COMPLETED` əvvəlki kimi `BootReceiver` ilə işləyir.
- Şəbəkə gələndə `NetBoot` (`ConnectivityManager` callback) maşın rejimində
  `AutoStart.boot` çağırır — adi qaydada işə düşmə.

Yenilənmə:
- `Upd` yenidən yazıldı: `version.json` (ehtiyat `update.json`) oxunur.
- Yeni versiya varsa tək «Yenilə» düyməsi: APK yüklənir və `PackageInstaller`
  ilə quraşdırılır. Brauzer açılmır.

Cihaz rejimi (C):
- `ViewerActivity` HELLO sətri artıq öz ekran ölçüsünü göndərir:
  `HELLO 2 h264 1440 3120`.
- `HostService` bu ölçüyə baxıb ekranı eninə və ya uzununa çevirir
  (`WRITE_SECURE_SETTINGS`; icazə yoxsa heç nə dəyişmir).
- Yuxarıdakı telefon keçid zolağı bir toxunuşla keçir; köhnə pəncərə bağlanır.
- Pinch/zoom məntiqinə toxunulmadı.

```
./build.sh 7.3 55
```

## 7.4 — qoşulma kəsintisi düzəldildi

7.3-də telefon qoşulan kimi `HostService` maşının ekranını telefonun istiqamətinə
çevirirdi. Bu fırlanma maşında `MediaProjection`-u pozurdu: telefon «qoşuldu»
yazırdı, video gəlmirdi, maşın ekranında isə təsdiq pəncərəsi təkrar-təkrar çıxırdı.

İndi `fitOrientation()` tam silinib — ekran fırladılmır, `WRITE_SECURE_SETTINGS`
ilə heç nə dəyişdirilmir. Qoşulan tərəfin ölçüsü yenə oxunur (`clientW/clientH`),
uyğunlaşdırmanı telefonun özü edir (ViewerActivity-də «Ekran» düyməsi / avto-sığış).

```
./build.sh 7.4 56
```
