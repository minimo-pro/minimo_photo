import 'package:package_info_plus/package_info_plus.dart';
import 'package:pub_semver/pub_semver.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'first_launch_service.dart';

enum Language {
  en('en'),
  de('de'),
  es('es'),
  fr('fr'),
  hi('hi'),
  it('it'),
  ja('ja'),
  ko('ko'),
  nl('nl'),
  pt('pt'),
  ru('ru'),
  tr('tr'),
  zh('zh');

  final String code;

  const Language(this.code);

  static Language fromCode(String? code) {
    for (final language in values) {
      if (language.code == code) return language;
    }
    return Language.en;
  }
}

typedef Changelog = Map<String, Map<Language, List<String>>>;

const Changelog _changelog = {
  '1.2.2': {
    Language.en: [
      'tap the info icon next to the file size to see why it can change after cropping or editing a photo.',
    ],
    Language.de: [
      'tippe auf das Infosymbol neben der Dateigröße, um zu erfahren, warum sie sich nach dem Zuschneiden oder Bearbeiten ändern kann.',
    ],
    Language.es: [
      'toca el icono de información junto al tamaño del archivo para saber por qué puede cambiar al recortar o editar una foto.',
    ],
    Language.fr: [
      'touchez l’icône d’information à côté de la taille du fichier pour savoir pourquoi elle peut changer après un recadrage ou une retouche.',
    ],
    Language.hi: [
      'फ़ोटो क्रॉप या एडिट करने के बाद फ़ाइल का आकार क्यों बदल सकता है, यह जानने के लिए आकार के पास दिए गए जानकारी के आइकन पर टैप करें।',
    ],
    Language.it: [
      'tocca l’icona delle informazioni accanto alle dimensioni del file per scoprire perché possono cambiare dopo un ritaglio o una modifica.',
    ],
    Language.ja: ['ファイルサイズの横にある情報アイコンをタップすると、切り取りや編集で写真のファイルサイズが変わる理由を確認できます。'],
    Language.ko: [
      '파일 크기 옆의 정보 아이콘을 탭하면 사진을 자르거나 편집한 후 파일 크기가 달라질 수 있는 이유를 확인할 수 있어요.',
    ],
    Language.nl: [
      'tik op het info-icoon naast de bestandsgrootte om te zien waarom die na het bijsnijden of bewerken van een foto kan veranderen.',
    ],
    Language.pt: [
      'toque no ícone de informações ao lado do tamanho do arquivo para saber por que ele pode mudar ao recortar ou editar uma foto.',
    ],
    Language.ru: [
      'нажмите на значок рядом с размером файла, чтобы узнать, почему размер может измениться после обрезки или других правок.',
    ],
    Language.tr: [
      'fotoğrafı kırptıktan veya düzenledikten sonra dosya boyutunun neden değişebileceğini öğrenmek için boyutun yanındaki bilgi simgesine dokunun.',
    ],
    Language.zh: ['轻点文件大小旁的信息图标，了解裁剪或编辑照片后文件大小可能发生变化的原因。'],
  },
  '1.2.1': {
    Language.en: [
      'we updated how minimo handles temporary files and requests app ratings.',
    ],
    Language.de: [
      'wir haben die Verwaltung temporärer Dateien und die Bewertungsanfrage aktualisiert.',
    ],
    Language.es: [
      'actualizamos cómo minimo gestiona los archivos temporales y solicita valoraciones.',
    ],
    Language.fr: [
      'nous avons mis à jour la gestion des fichiers temporaires et la demande de notation de l’application.',
    ],
    Language.hi: [
      'हमने अस्थायी फ़ाइलों को संभालने और ऐप की रेटिंग माँगने का तरीका अपडेट किया है।',
    ],
    Language.it: [
      'abbiamo aggiornato la gestione dei file temporanei e la richiesta di valutazione dell’app.',
    ],
    Language.ja: ['一時ファイルの管理とアプリの評価をお願いする仕組みを更新しました。'],
    Language.ko: ['임시 파일 관리와 앱 평가 요청 방식을 업데이트했어요.'],
    Language.nl: [
      'we hebben bijgewerkt hoe minimo tijdelijke bestanden beheert en om een beoordeling vraagt.',
    ],
    Language.pt: [
      'atualizamos como o minimo gerencia arquivos temporários e solicita avaliações.',
    ],
    Language.ru: [
      'обновили компоненты для работы с временными файлами и запроса оценки приложения.',
    ],
    Language.tr: [
      'geçici dosya yönetimini ve uygulama değerlendirme isteğini güncelledik.',
    ],
    Language.zh: ['更新了临时文件管理和应用评分请求机制。'],
  },
  '1.2.0': {
    Language.en: [
      'set a size limit in MB per photo. minimo skips photos already within the limit.',
      'minimo remembers your quality preset and whether to keep EXIF data, even when you share photos to the app.',
    ],
    Language.de: [
      'lege eine maximale Dateigröße in MB pro Foto fest. minimo überspringt Fotos, die das Limit bereits einhalten.',
      'minimo merkt sich die Qualitätsstufe und ob du EXIF-Daten behalten möchtest, auch wenn du Fotos mit der App teilst.',
    ],
    Language.es: [
      'elige un tamaño máximo en MB por foto. minimo omite las fotos que ya cumplen el límite.',
      'minimo recuerda la calidad elegida y si quieres conservar los datos EXIF, incluso cuando compartes fotos con la app.',
    ],
    Language.fr: [
      'fixe une taille maximale en Mo par photo. minimo ignore les photos qui respectent déjà la limite.',
      'minimo mémorise la qualité choisie et ton choix de conserver ou non les données EXIF, même quand tu partages des photos avec l’app.',
    ],
    Language.hi: [
      'हर फ़ोटो के लिए अधिकतम आकार MB में तय करें। जो फ़ोटो पहले से इस सीमा में हैं, उन्हें minimo छोड़ देगा।',
      'minimo आपकी चुनी हुई क्वालिटी और EXIF डेटा रखने की सेटिंग याद रखता है। ऐप में फ़ोटो शेयर करते समय भी ये सेटिंग लागू होती हैं।',
    ],
    Language.it: [
      'scegli la dimensione massima in MB per foto. minimo salta le foto che rientrano già nel limite.',
      'minimo ricorda la qualità scelta e se vuoi conservare i dati EXIF, anche quando condividi foto con l’app.',
    ],
    Language.ja: [
      '写真1枚あたりのサイズ上限をMB単位で設定できます。上限以下の写真は自動でスキップします。',
      'minimo は選択した画質と EXIF データの保持設定を記憶します。共有メニューから写真を読み込んだときも同じ設定が適用されます。',
    ],
    Language.ko: [
      '사진 한 장당 최대 용량을 MB 단위로 설정하세요. 이미 제한 용량 이내인 사진은 건너뛰어요.',
      'minimo가 선택한 화질과 EXIF 데이터 유지 설정을 기억해요. 공유 메뉴에서 사진을 가져올 때도 같은 설정이 적용돼요.',
    ],
    Language.nl: [
      'stel per foto een maximale bestandsgrootte in MB in. minimo slaat foto’s over die al binnen de limiet vallen.',
      'minimo onthoudt de gekozen kwaliteit en of je EXIF-gegevens wilt behouden, ook als je foto’s met de app deelt.',
    ],
    Language.pt: [
      'defina um tamanho máximo em MB por foto. o minimo pula as fotos que já estão dentro do limite.',
      'o minimo lembra a qualidade escolhida e se você quer manter os dados EXIF, mesmo quando compartilha fotos com o app.',
    ],
    Language.ru: [
      'выберите «до размера» и укажите лимит в МБ для каждого фото. снимки, которые уже укладываются в лимит, minimo пропустит.',
      'minimo запоминает выбранное качество сжатия и настройку сохранения EXIF. они действуют и при импорте фото через меню «Поделиться».',
    ],
    Language.tr: [
      'her fotoğraf için MB cinsinden bir boyut sınırı belirle. minimo sınırı aşmayan fotoğrafları atlar.',
      'minimo seçtiğin kaliteyi ve EXIF verilerini saklama tercihini hatırlar. uygulamayla fotoğraf paylaştığında da bu ayarlar geçerli olur.',
    ],
    Language.zh: [
      '可以用 MB 设置每张照片的大小上限。minimo 会自动跳过已符合限制的照片。',
      'minimo 会记住你选择的画质和保留 EXIF 数据的设置。通过“分享”菜单导入照片时也会使用这些设置。',
    ],
  },
  '1.1.6': {
    Language.en: ['we updated the app’s internal components.'],
    Language.de: ['wir haben die internen komponenten der app aktualisiert.'],
    Language.es: ['actualizamos los componentes internos de la aplicación.'],
    Language.fr: [
      'nous avons mis à jour les composants internes de l’application.',
    ],
    Language.hi: ['हमने ऐप के आंतरिक घटकों को अपडेट किया है।'],
    Language.it: ['abbiamo aggiornato i componenti interni dell’app.'],
    Language.ja: ['アプリの内部コンポーネントを更新しました。'],
    Language.ko: ['앱의 내부 구성 요소를 업데이트했습니다.'],
    Language.nl: ['we hebben de interne onderdelen van de app bijgewerkt.'],
    Language.pt: ['atualizamos os componentes internos do aplicativo.'],
    Language.ru: ['обновили внутренние компоненты приложения.'],
    Language.tr: ['uygulamanın dahili bileşenlerini güncelledik.'],
    Language.zh: ['已更新应用的内部组件。'],
  },
  '1.1.5': {
    Language.en: [
      'on ios, you can now send photos to minimo from the actions list in the share menu.',
    ],
    Language.de: [
      'unter ios kannst du fotos jetzt über die aktionsliste im teilen-menü an minimo senden.',
    ],
    Language.es: [
      'en ios, ya puedes enviar fotos a minimo desde la lista de acciones del menú compartir.',
    ],
    Language.fr: [
      'sur ios, vous pouvez désormais envoyer des photos à minimo depuis la liste d’actions du menu de partage.',
    ],
    Language.hi: [
      'ios पर अब आप शेयर मेन्यू की कार्रवाइयों की सूची से फ़ोटो minimo में भेज सकते हैं।',
    ],
    Language.it: [
      'su ios ora puoi inviare foto a minimo dall’elenco delle azioni nel menu di condivisione.',
    ],
    Language.ja: ['ios の共有メニューのアクション一覧から写真を minimo に送れるようになりました。'],
    Language.ko: ['이제 ios의 공유 메뉴에 있는 동작 목록에서 사진을 minimo로 보낼 수 있어요.'],
    Language.nl: [
      'op ios kun je nu foto’s naar minimo sturen via de lijst met acties in het deelmenu.',
    ],
    Language.pt: [
      'no ios, agora você pode enviar fotos para o minimo pela lista de ações no menu de compartilhamento.',
    ],
    Language.ru: [
      'на ios фото теперь можно отправить в minimo из списка действий в меню «поделиться».',
    ],
    Language.tr: [
      'ios’te artık paylaşım menüsündeki eylem listesinden minimo’ya fotoğraf gönderebilirsiniz.',
    ],
    Language.zh: ['现在可以从 ios 分享菜单的操作列表将照片发送到 minimo。'],
  },
  '1.1.4': {
    Language.en: [
      'feedback and bug-report emails now include app and device details.',
    ],
    Language.de: [
      'e-mails für feedback und fehlerberichte enthalten jetzt app- und gerätedetails.',
    ],
    Language.es: [
      'los correos de comentarios e informes de errores ahora incluyen datos de la app y del dispositivo.',
    ],
    Language.fr: [
      'les e-mails de commentaires et de signalement de bugs incluent désormais les informations sur l’application et l’appareil.',
    ],
    Language.hi: [
      'सुझाव और समस्या की रिपोर्ट वाले ईमेल में अब ऐप और डिवाइस की जानकारी शामिल है।',
    ],
    Language.it: [
      'le email di feedback e segnalazione dei problemi ora includono i dettagli dell’app e del dispositivo.',
    ],
    Language.ja: ['フィードバックや不具合報告のメールに、アプリと端末の情報が含まれるようになりました。'],
    Language.ko: ['피드백 및 버그 신고 이메일에 앱과 기기 정보가 포함됩니다.'],
    Language.nl: [
      'e-mails met feedback en foutmeldingen bevatten nu app- en apparaatgegevens.',
    ],
    Language.pt: [
      'os e-mails de feedback e relatos de erros agora incluem dados do app e do dispositivo.',
    ],
    Language.ru: [
      'письма с отзывами и сообщениями об ошибках теперь содержат данные приложения и устройства.',
    ],
    Language.tr: [
      'geri bildirim ve hata bildirme e-postaları artık uygulama ve cihaz bilgilerini içeriyor.',
    ],
    Language.zh: ['反馈和问题报告邮件现在会包含应用和设备信息。'],
  },
  '1.1.3': {
    Language.en: [
      'after several compressions, you can open github from the results screen to star minimo.',
    ],
    Language.de: [
      'nach mehreren komprimierungen kannst du vom ergebnisbildschirm aus minimo auf github einen stern geben.',
    ],
    Language.es: [
      'tras varias compresiones, puedes abrir github desde los resultados para darle una estrella a minimo.',
    ],
    Language.fr: [
      'après plusieurs compressions, vous pouvez ouvrir github depuis les résultats pour donner une étoile à minimo.',
    ],
    Language.hi: [
      'कई बार फ़ोटो कंप्रेस करने के बाद आप नतीजों की स्क्रीन से github खोलकर minimo को स्टार दे सकते हैं।',
    ],
    Language.it: [
      'dopo alcune compressioni puoi aprire github dalla schermata dei risultati per dare una stella a minimo.',
    ],
    Language.ja: ['何度か圧縮すると、結果画面から github を開いて minimo にスターを付けられます。'],
    Language.ko: ['사진을 여러 번 압축하면 결과 화면에서 github를 열어 minimo에 스타를 줄 수 있어요.'],
    Language.nl: [
      'na een paar compressies kun je vanuit het resultatenscherm github openen om minimo een ster te geven.',
    ],
    Language.pt: [
      'depois de algumas compressões, você pode abrir o github pela tela de resultados e dar uma estrela ao minimo.',
    ],
    Language.ru: [
      'после нескольких сжатий на экране результатов появится предложение поддержать minimo звездой на github.',
    ],
    Language.tr: [
      'birkaç sıkıştırmadan sonra sonuç ekranından github’a gidip minimo’ya yıldız verebilirsiniz.',
    ],
    Language.zh: ['完成几次压缩后，可以从结果页打开 github，为 minimo 点颗星。'],
  },
  '1.1.2': {
    Language.en: ['report a bug from the about screen.'],
    Language.de: ['fehler lassen sich über den infobereich melden.'],
    Language.es: ['informa de un error desde la pantalla de información.'],
    Language.fr: ['signalez un bug depuis l’écran à propos.'],
    Language.hi: [
      'ऐप के बारे में बताने वाली स्क्रीन से समस्या की रिपोर्ट करें।',
    ],
    Language.it: ['segnala un problema dalla schermata delle informazioni.'],
    Language.ja: ['アプリ情報画面から不具合を報告できます。'],
    Language.ko: ['앱 정보 화면에서 버그를 신고할 수 있습니다.'],
    Language.nl: ['meld een fout via het infoscherm.'],
    Language.pt: ['relate um erro na tela sobre o app.'],
    Language.ru: ['сообщить об ошибке можно с экрана «о приложении».'],
    Language.tr: ['hakkında ekranından hata bildirin.'],
    Language.zh: ['可以在关于页面报告问题。'],
  },
  '1.1.1': {
    Language.en: [
      'the update dialog follows your app theme and language.',
      'website and contact links are easier to find on the about screen.',
    ],
    Language.de: [
      'der aktualisierungsdialog verwendet das design und die sprache der app.',
      'website und kontaktlinks sind im infobereich leichter zu finden.',
    ],
    Language.es: [
      'el aviso de actualización usa el tema y el idioma de la app.',
      'el sitio web y los enlaces de contacto son más fáciles de encontrar en la pantalla de información.',
    ],
    Language.fr: [
      'la fenêtre de mise à jour utilise le thème et la langue de l’application.',
      'le site web et les liens de contact sont plus faciles à trouver dans l’écran à propos.',
    ],
    Language.hi: [
      'अपडेट का संदेश ऐप की थीम और भाषा में दिखता है।',
      'ऐप के बारे में बताने वाली स्क्रीन पर वेबसाइट और संपर्क लिंक ढूँढना आसान है।',
    ],
    Language.it: [
      'l’avviso di aggiornamento usa il tema e la lingua dell’app.',
      'il sito web e i link di contatto sono più facili da trovare nella schermata delle informazioni.',
    ],
    Language.ja: [
      'アップデートの案内にアプリのテーマと言語が反映されます。',
      'アプリ情報画面でウェブサイトや連絡先のリンクを見つけやすくなりました。',
    ],
    Language.ko: [
      '업데이트 안내에 앱의 테마와 언어가 적용됩니다.',
      '앱 정보 화면에서 웹사이트와 연락처 링크를 더 쉽게 찾을 수 있습니다.',
    ],
    Language.nl: [
      'het updatevenster gebruikt het thema en de taal van de app.',
      'de website en contactlinks zijn makkelijker te vinden op het infoscherm.',
    ],
    Language.pt: [
      'o aviso de atualização usa o tema e o idioma do app.',
      'o site e os links de contato estão mais fáceis de encontrar na tela sobre o app.',
    ],
    Language.ru: [
      'окно обновления учитывает тему и язык приложения.',
      'вебсайт и ссылки для связи проще найти на экране «о приложении».',
    ],
    Language.tr: [
      'güncelleme penceresi uygulamanın temasını ve dilini kullanır.',
      'web sitesi ve iletişim bağlantılarını hakkında ekranında bulmak artık daha kolay.',
    ],
    Language.zh: ['更新提示会使用应用的主题和语言。', '在关于页面更容易找到网站和联系链接。'],
  },
  '1.1.0': {
    Language.en: [
      'on supported devices, photos selected from the gallery or files can continue importing in the background with system progress and cancellation.',
      'on supported devices, photo compression can continue in the background with system progress and cancellation.',
      'a refreshed introduction with animated cards makes getting started easier.',
    ],
    Language.de: [
      'auf unterstützten geräten können fotos aus der galerie oder aus dateien im hintergrund weiter importiert werden, mit systemfortschritt und abbruchmöglichkeit.',
      'auf unterstützten geräten können fotos im hintergrund weiter komprimiert werden, mit systemfortschritt und abbruchmöglichkeit.',
      'eine überarbeitete einführung mit animierten karten erleichtert den einstieg.',
    ],
    Language.es: [
      'en dispositivos compatibles, las fotos seleccionadas de la galería o de archivos pueden seguir importándose en segundo plano, con progreso del sistema y opción de cancelar.',
      'en dispositivos compatibles, la compresión de fotos puede continuar en segundo plano, con progreso del sistema y opción de cancelar.',
      'una introducción renovada con tarjetas animadas facilita los primeros pasos.',
    ],
    Language.fr: [
      'sur les appareils compatibles, les photos sélectionnées dans la galerie ou les fichiers peuvent continuer à être importées en arrière-plan, avec progression système et annulation.',
      'sur les appareils compatibles, la compression des photos peut continuer en arrière-plan, avec progression système et annulation.',
      'une présentation repensée avec des cartes animées facilite la prise en main.',
    ],
    Language.hi: [
      'समर्थित डिवाइस पर गैलरी या फ़ाइलों से चुनी गई फ़ोटो का आयात पृष्ठभूमि में जारी रह सकता है, जिसमें सिस्टम की प्रगति और रद्द करने का विकल्प मिलता है।',
      'समर्थित डिवाइस पर फ़ोटो का संपीड़न पृष्ठभूमि में जारी रह सकता है, जिसमें सिस्टम की प्रगति और रद्द करने का विकल्प मिलता है।',
      'एनिमेटेड कार्ड के साथ नया परिचय शुरुआत करना आसान बनाता है।',
    ],
    Language.it: [
      'sui dispositivi compatibili, le foto selezionate dalla galleria o dai file possono continuare a essere importate in background, con avanzamento di sistema e possibilità di annullamento.',
      'sui dispositivi compatibili, la compressione delle foto può continuare in background, con avanzamento di sistema e possibilità di annullamento.',
      'una nuova introduzione con schede animate facilita i primi passi.',
    ],
    Language.ja: [
      '対応デバイスでは、ギャラリーやファイルから選択した写真の読み込みをバックグラウンドで続行でき、システムの進行状況表示やキャンセルに対応しています。',
      '対応デバイスでは、写真の圧縮をバックグラウンドで続行でき、システムの進行状況表示やキャンセルに対応しています。',
      'アニメーション付きカードの新しい入門ガイドで、より簡単に始められるようになりました。',
    ],
    Language.ko: [
      '지원되는 기기에서는 갤러리나 파일에서 선택한 사진을 백그라운드에서 계속 가져올 수 있으며, 시스템 진행 상황 표시와 취소 기능을 제공합니다.',
      '지원되는 기기에서는 사진 압축을 백그라운드에서 계속할 수 있으며, 시스템 진행 상황 표시와 취소 기능을 제공합니다.',
      '애니메이션 카드가 있는 새로운 시작 안내로 더 쉽게 시작할 수 있습니다.',
    ],
    Language.nl: [
      'op ondersteunde apparaten kunnen foto’s uit de galerij of bestanden op de achtergrond verder worden geïmporteerd, met systeemvoortgang en de mogelijkheid om te annuleren.',
      'op ondersteunde apparaten kunnen foto’s op de achtergrond verder worden gecomprimeerd, met systeemvoortgang en de mogelijkheid om te annuleren.',
      'een vernieuwde introductie met geanimeerde kaarten helpt u op weg.',
    ],
    Language.pt: [
      'em dispositivos compatíveis, as fotos selecionadas da galeria ou dos arquivos podem continuar sendo importadas em segundo plano, com progresso do sistema e opção de cancelar.',
      'em dispositivos compatíveis, a compressão de fotos pode continuar em segundo plano, com progresso do sistema e opção de cancelar.',
      'uma apresentação renovada com cartões animados facilita os primeiros passos.',
    ],
    Language.ru: [
      'на поддерживаемых устройствах импорт фото из галереи и файлов продолжается в фоне, с системным прогрессом и возможностью отмены.',
      'на поддерживаемых устройствах сжатие фото продолжается в фоне, с системным прогрессом и возможностью отмены.',
      'обновлённое знакомство с приложением с анимированными карточками поможет быстрее начать работу.',
    ],
    Language.tr: [
      'desteklenen cihazlarda galeriden veya dosyalardan seçilen fotoğraflar, sistem ilerleme göstergesi ve iptal seçeneğiyle arka planda içe aktarılmaya devam edebilir.',
      'desteklenen cihazlarda fotoğraf sıkıştırma, sistem ilerleme göstergesi ve iptal seçeneğiyle arka planda devam edebilir.',
      'animasyonlu kartlarla yenilenen tanıtım, başlamayı kolaylaştırır.',
    ],
    Language.zh: [
      '在支持的设备上，从图库或文件中选择的照片可继续在后台导入，并支持系统进度显示和取消操作。',
      '在支持的设备上，照片压缩可继续在后台进行，并支持系统进度显示和取消操作。',
      '全新动画卡片入门引导，让您更轻松地开始使用。',
    ],
  },
  '1.0.8': {
    Language.en: ['share your photo compression statistics and space saved.'],
    Language.de: [
      'teile deine fotokomprimierungsstatistik und den gesparten speicherplatz.',
    ],
    Language.es: [
      'comparte tus estadísticas de compresión de fotos y el espacio ahorrado.',
    ],
    Language.fr: [
      'partagez vos statistiques de compression de photos et l’espace économisé.',
    ],
    Language.hi: ['फ़ोटो संपीड़न के आँकड़े और बचाई गई जगह साझा करें।'],
    Language.it: [
      'condividi le statistiche di compressione delle foto e lo spazio risparmiato.',
    ],
    Language.ja: ['写真の圧縮枚数と節約した容量を共有できるようになりました。'],
    Language.ko: ['사진 압축 통계와 절약한 공간을 공유하세요.'],
    Language.nl: [
      'deel je fotocompressiestatistieken en bespaarde opslagruimte.',
    ],
    Language.pt: [
      'compartilhe suas estatísticas de compressão de fotos e o espaço economizado.',
    ],
    Language.ru: ['делитесь статистикой сжатия фото и сэкономленного места.'],
    Language.tr: [
      'fotoğraf sıkıştırma istatistiklerini ve kazanılan alanı paylaş.',
    ],
    Language.zh: ['分享照片压缩数量和节省的空间。'],
  },
  '1.0.7': {
    Language.en: ['fixed bugs when saving photos.'],
    Language.de: ['fehler beim speichern von fotos behoben.'],
    Language.es: ['corregidos errores al guardar fotos.'],
    Language.fr: ['correction de bugs lors de l’enregistrement des photos.'],
    Language.hi: ['फ़ोटो सहेजते समय होने वाली समस्याएँ ठीक की गईं।'],
    Language.it: ['corretti errori nel salvataggio delle foto.'],
    Language.ja: ['写真の保存時に発生する不具合を修正しました。'],
    Language.ko: ['사진 저장 시 발생하는 오류를 수정했습니다.'],
    Language.nl: ['fouten bij het opslaan van foto’s opgelost.'],
    Language.pt: ['corrigidos erros ao salvar fotos.'],
    Language.ru: ['исправлены ошибки при сохранении фото.'],
    Language.tr: ['fotoğraf kaydederken oluşan hatalar düzeltildi.'],
    Language.zh: ['修复了保存照片时出现的问题。'],
  },
  '1.0.6': {
    Language.en: [
      'save compressed photos even when some originals cannot be deleted.',
      'secondary text is easier to read in the light theme.',
    ],
    Language.de: [
      'komprimierte fotos speichern, auch wenn einige originale nicht gelöscht werden können.',
      'zweitrangiger text ist im hellen design besser lesbar.',
    ],
    Language.es: [
      'guarda las fotos comprimidas aunque no se puedan eliminar algunos originales.',
      'el texto secundario se lee mejor en el tema claro.',
    ],
    Language.fr: [
      'enregistrez les photos compressées même si certains originaux ne peuvent pas être supprimés.',
      'le texte secondaire est plus lisible en mode clair.',
    ],
    Language.hi: [
      'कुछ मूल फ़ोटो न हटने पर भी संपीड़ित फ़ोटो सहेजें।',
      'हल्की थीम में सहायक पाठ पढ़ना आसान है।',
    ],
    Language.it: [
      'salva le foto compresse anche se alcuni originali non possono essere eliminati.',
      'il testo secondario è più leggibile nel tema chiaro.',
    ],
    Language.ja: [
      '一部の元の写真を削除できない場合も、圧縮した写真を保存します。',
      'ライトテーマの補助テキストが読みやすくなりました。',
    ],
    Language.ko: [
      '일부 원본을 삭제할 수 없어도 압축한 사진을 저장합니다.',
      '라이트 테마에서 보조 텍스트를 더 쉽게 읽을 수 있습니다.',
    ],
    Language.nl: [
      'sla gecomprimeerde foto’s op, ook als sommige originelen niet kunnen worden verwijderd.',
      'secundaire tekst is beter leesbaar in het lichte thema.',
    ],
    Language.pt: [
      'salve as fotos comprimidas mesmo que alguns originais não possam ser excluídos.',
      'o texto secundário está mais legível no tema claro.',
    ],
    Language.ru: [
      'сжатые фото сохраняются, даже если некоторые оригиналы не удалось удалить.',
      'в светлой теме вспомогательный текст стал читабельнее.',
    ],
    Language.tr: [
      'bazı orijinaller silinemese bile sıkıştırılmış fotoğrafları kaydet.',
      'açık temada ikincil metin daha kolay okunuyor.',
    ],
    Language.zh: ['即使部分原照片无法删除，也会保存压缩后的照片。', '浅色模式中的辅助文字更易阅读。'],
  },
  '1.0.5': {
    Language.en: [
      'discover minimo for videos after compressing photos.',
      'clearer confirmation before leaving while photos are loading or results are unsaved.',
    ],
    Language.de: [
      'entdecke minimo für videos nach dem komprimieren von fotos.',
      'klarere bestätigung beim verlassen, während fotos laden oder ergebnisse ungespeichert sind.',
    ],
    Language.es: [
      'descubre minimo para vídeos después de comprimir fotos.',
      'confirmación más clara al salir mientras se cargan fotos o hay resultados sin guardar.',
    ],
    Language.fr: [
      'découvrez minimo pour les vidéos après la compression de photos.',
      'confirmation plus claire avant de quitter pendant le chargement ou avec des résultats non enregistrés.',
    ],
    Language.hi: [
      'फ़ोटो संपीड़ित करने के बाद वीडियो के लिए minimo खोजें।',
      'फ़ोटो लोड होते समय या परिणाम सहेजे बिना बाहर निकलने से पहले स्पष्ट पुष्टि।',
    ],
    Language.it: [
      'scopri minimo per i video dopo aver compresso le foto.',
      'conferma più chiara prima di uscire mentre le foto si caricano o i risultati non sono salvati.',
    ],
    Language.ja: [
      '写真の圧縮後に動画用のminimoを見つけられます。',
      '写真の読み込み中や結果の未保存時に、終了の確認がより分かりやすくなりました。',
    ],
    Language.ko: [
      '사진 압축 후 동영상용 minimo를 만나보세요.',
      '사진을 불러오는 중이거나 결과를 저장하지 않았을 때 종료 확인이 더 명확해졌습니다.',
    ],
    Language.nl: [
      'ontdek minimo voor video’s na het comprimeren van foto’s.',
      'duidelijkere bevestiging bij afsluiten terwijl foto’s laden of resultaten niet zijn opgeslagen.',
    ],
    Language.pt: [
      'conheça o minimo para vídeos após comprimir fotos.',
      'confirmação mais clara ao sair enquanto as fotos carregam ou há resultados não salvos.',
    ],
    Language.ru: [
      'после сжатия фото узнайте о minimo для видео.',
      'подтверждение выхода стало понятнее, когда фото загружаются или результат не сохранён.',
    ],
    Language.tr: [
      'fotoğrafları sıkıştırdıktan sonra videolar için minimo’yu keşfedin.',
      'fotoğraflar yüklenirken veya sonuçlar kaydedilmemişken çıkış onayı daha anlaşılır.',
    ],
    Language.zh: ['压缩照片后，了解视频版 minimo。', '照片加载中或结果尚未保存时，退出确认更加清晰。'],
  },
  '1.0.4': {
    Language.en: [
      "remove photo location while keeping other metadata. fixed minor bugs.",
    ],
    Language.de: [
      "entferne den standort aus fotos und behalte andere metadaten. kleinere fehler wurden behoben.",
    ],
    Language.es: [
      "elimina la ubicación de las fotos y conserva otros metadatos. se corrigieron errores menores.",
    ],
    Language.fr: [
      "supprimez la localisation des photos en conservant les autres métadonnées. des erreurs mineures ont été corrigées.",
    ],
    Language.hi: [
      "अन्य मेटाडेटा रखते हुए फ़ोटो की लोकेशन हटाएं। छोटी समस्याएं ठीक की गई हैं।",
    ],
    Language.it: [
      "rimuovi la posizione dalle foto e conserva gli altri metadati. corretti piccoli errori.",
    ],
    Language.ja: ["他のメタデータを残して写真の位置情報を削除できます。軽微な不具合を修正しました。"],
    Language.ko: ["다른 메타데이터는 유지하고 사진의 위치 정보를 제거할 수 있습니다. 사소한 오류를 수정했습니다."],
    Language.nl: [
      "verwijder de locatie uit foto's en behoud andere metagegevens. kleine fouten zijn verholpen.",
    ],
    Language.pt: [
      "remova a localização das fotos e mantenha os outros metadados. pequenos erros foram corrigidos.",
    ],
    Language.ru: [
      "удаляйте геолокацию фото, сохраняя остальные метаданные. исправлены небольшие ошибки.",
    ],
    Language.tr: [
      "diğer meta verileri koruyarak fotoğrafların konumunu kaldırın. küçük hatalar düzeltildi.",
    ],
    Language.zh: ["保留其他元数据的同时移除照片位置。修复了一些小问题。"],
  },
  '1.0.3': {
    Language.en: [
      'minimo now supports 13 languages. choose yours in settings or use your device language.',
    ],
    Language.de: [
      'minimo unterstützt jetzt 13 sprachen. wähle deine sprache in den einstellungen oder nutze die gerätesprache.',
    ],
    Language.es: [
      'minimo ya está disponible en 13 idiomas. elige el tuyo en ajustes o usa el idioma del dispositivo.',
    ],
    Language.fr: [
      'minimo est désormais disponible en 13 langues. choisissez la vôtre dans les réglages ou utilisez celle de votre appareil.',
    ],
    Language.hi: [
      'minimo अब 13 भाषाओं में उपलब्ध है। सेटिंग में अपनी भाषा चुनें या फ़ोन की भाषा का उपयोग करें।',
    ],
    Language.it: [
      'minimo ora supporta 13 lingue. scegli la tua nelle impostazioni o usa quella del dispositivo.',
    ],
    Language.ja: ['minimoが13言語に対応しました。設定で言語を選ぶか、端末の言語を使用できます。'],
    Language.ko: ['이제 minimo를 13개 언어로 사용할 수 있습니다. 설정에서 언어를 선택하거나 기기 언어를 따르세요.'],
    Language.nl: [
      'minimo ondersteunt nu 13 talen. kies je taal in de instellingen of gebruik de taal van je apparaat.',
    ],
    Language.pt: [
      'o minimo agora está disponível em 13 idiomas. escolha o seu nas configurações ou use o idioma do aparelho.',
    ],
    Language.ru: [
      'minimo теперь доступен на 13 языках. выберите язык в настройках или используйте язык устройства.',
    ],
    Language.tr: [
      'minimo artık 13 dili destekliyor. ayarlardan dilinizi seçin veya cihaz dilini kullanın.',
    ],
    Language.zh: ['minimo 现已支持 13 种语言。可在设置中选择语言，也可使用设备语言。'],
  },
  '1.0.2': {
    Language.en: [
      'adjust photo quality and maximum dimension with sliders in advanced mode.',
      'see a reminder to keep minimo open while compressing photos.',
      'select more photos at once from the gallery or files.',
    ],
    Language.ru: [
      'в продвинутом режиме качество и максимальный размер фото теперь настраиваются слайдерами.',
      'во время сжатия показывается напоминание не сворачивать minimo.',
      'выбирайте больше фото за раз из галереи или файлов.',
    ],
  },
  '1.0.1': {
    Language.en: [
      'share minimo with friends from the about screen.',
      'save compressed photos as new gallery items more reliably.',
    ],
    Language.ru: [
      'делитесь minimo с друзьями через экран «о приложении».',
      'улучшено сохранение сжатых фото как новых снимков в галерее.',
    ],
  },
};

List<String> unseenChanges({
  required String lastSeen,
  required String current,
  required Language language,
  Changelog changelog = _changelog,
}) {
  final lastSeenVersion = _tryParseVersion(lastSeen) ?? Version(0, 0, 0);
  final currentVersion = _tryParseVersion(current);
  if (currentVersion == null) return const [];

  final result = <String>[];
  final entries = <({Version version, Map<Language, List<String>> texts})>[];
  for (final entry in changelog.entries) {
    final entryVersion = _tryParseVersion(entry.key);
    if (entryVersion == null) continue;
    entries.add((version: entryVersion, texts: entry.value));
  }
  entries.sort((a, b) => a.version.compareTo(b.version));

  for (final entry in entries) {
    if (entry.version > lastSeenVersion && entry.version <= currentVersion) {
      result.addAll(entry.texts[language] ?? entry.texts[Language.en] ?? []);
    }
  }

  return result;
}

Version? _tryParseVersion(String value) {
  try {
    return Version.parse(value);
  } on FormatException {
    return null;
  }
}

class ChangelogUpdate {
  final String version;
  final List<String> changes;

  const ChangelogUpdate({required this.version, required this.changes});
}

class ChangelogService {
  static const _lastSeenVersionKey = 'last_seen_version';
  static final instance = ChangelogService();

  final Future<PackageInfo> Function() _packageInfo;
  final Future<SharedPreferences> Function() _preferences;
  final Changelog _changes;

  String? _currentVersion;

  ChangelogService({
    Future<PackageInfo> Function()? packageInfo,
    Future<SharedPreferences> Function()? preferences,
    Changelog changelog = _changelog,
  }) : _packageInfo = packageInfo ?? PackageInfo.fromPlatform,
       _preferences = preferences ?? SharedPreferences.getInstance,
       _changes = changelog;

  Future<ChangelogUpdate?> currentUpdate({required Language language}) async {
    final current = (await _packageInfo()).version;
    _currentVersion = current;
    final texts = _changes[current];
    if (texts == null) return null;

    final changes = texts[language] ?? texts[Language.en] ?? const [];
    if (changes.isEmpty) return null;
    return ChangelogUpdate(version: current, changes: changes);
  }

  Future<ChangelogUpdate?> initialize({required Language language}) async {
    final current = (await _packageInfo()).version;
    _currentVersion = current;

    final prefs = await _preferences();
    final lastSeenRaw = prefs.getString(_lastSeenVersionKey);
    final lastSeen = lastSeenRaw == null
        ? null
        : (_tryParseVersion(lastSeenRaw) == null ? null : lastSeenRaw);

    if (lastSeenRaw != null && lastSeen == null) {
      await prefs.remove(_lastSeenVersionKey);
    }

    if (lastSeen == null && await FirstLaunchService.shouldShowOnboarding()) {
      await prefs.setString(_lastSeenVersionKey, current);
      return null;
    }

    if (lastSeen == current) return null;

    final changes = unseenChanges(
      lastSeen: lastSeen ?? '0.0.0',
      current: current,
      language: language,
      changelog: _changes,
    );

    if (changes.isEmpty) {
      await prefs.setString(_lastSeenVersionKey, current);
      return null;
    }

    return ChangelogUpdate(version: current, changes: changes);
  }

  Future<void> markCurrentVersionSeen() async {
    final version = _currentVersion ?? (await _packageInfo()).version;
    final prefs = await _preferences();
    await prefs.setString(_lastSeenVersionKey, version);
  }

  Future<void> dismiss() async {
    await markCurrentVersionSeen();
  }
}
