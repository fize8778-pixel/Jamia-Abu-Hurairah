# jamia_website/build.ps1

$config = @{
    title   = "جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ"
    phone   = "03415001703"
    whatsapp= "03015165460"
    email   = "jsh.abu.huraira@gmail.com"
    address = "گلستانِ محمود غرناطہ، مظفرآباد، آزاد کشمیر"
    founder = "حضرت مفتی محمود الحسن شاہ مسعودی صاحب دامت برکاتہم"
}

$pages = @(
    @{ id = "index"; title = "سرورق"; file = "index.html" },
    @{ id = "about"; title = "تعارف"; file = "about.html" },
    @{ id = "founder"; title = "بانی و سرپرست"; file = "founder.html" },
    @{ id = "departments"; title = "شعبہ جات"; file = "departments.html" },
    @{ id = "darul-quran"; title = "دارالقرآن"; file = "darul-quran.html" },
    @{ id = "maktab"; title = "مکتب تعلیم القرآن"; file = "maktab.html" },
    @{ id = "dars-e-nizami"; title = "درس نظامی"; file = "dars-e-nizami.html" },
    @{ id = "khanqah"; title = "خانقاہ"; file = "khanqah.html" },
    @{ id = "admissions"; title = "داخلہ"; file = "admissions.html" },
    @{ id = "residence"; title = "رہائش"; file = "residence.html" },
    @{ id = "gallery"; title = "تصویری جھلکیاں"; file = "gallery.html" },
    @{ id = "contact"; title = "رابطہ کریں"; file = "contact.html" }
)

function Get-Navigation($currentPageId) {
    $navHtml = "<ul>`n"
    foreach ($page in $pages) {
        $activeClass = if ($page.id -eq $currentPageId) { 'class="active"' } else { '' }
        $navHtml += "                <li><a href=`"$($page.file)`" $activeClass>$($page.title)</a></li>`n"
    }
    $navHtml += "            </ul>"
    return $navHtml
}

function Get-Header($pageId, $pageTitle) {
    $isHome = $pageId -eq 'index'
    $dynamicTitle = if ($isHome) { $config.title } else { "$pageTitle | $($config.title)" }
    $nav = Get-Navigation $pageId
    
    return @"
<!DOCTYPE html>
<html lang="ur" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$dynamicTitle</title>
    <meta name="description" content="جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ ایک جامع دینی و تعلیمی مرکز ہے جس کے بانی حضرت مفتی محمود الحسن شاہ مسعودی صاحب دامت برکاتہم ہیں۔">
    <meta name="keywords" content="جامعہ, مدرسہ, تعلیم القرآن, درس نظامی, اسکول سسٹم, مظفرآباد, آزاد کشمیر">
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <div class="top-bar">
        <div class="container">
            <span>ملحق: وفاق المدارس العربیہ پاکستان</span>
            <div style="display: flex; gap: 1rem;">
                <span>فون: $($config.phone)</span>
                <span>ای میل: $($config.email)</span>
            </div>
        </div>
    </div>

    <header>
        <div class="container nav-container">
            <a href="index.html" class="logo">
                <h1>جامعہ سیدنا حضرت ابو ہریرہ</h1>
                <p>رضی اللہ تعالی عنہ</p>
            </a>
            
            <button class="mobile-toggle">☰</button>
            
            <nav class="main-nav">
$nav
            </nav>
        </div>
    </header>

    <main>

"@
}

function Get-Footer() {
    return @"
    </main>

    <footer>
        <div class="container">
            <div class="footer-top">
                <div class="footer-col">
                    <h3>جامعہ سیدنا حضرت ابو ہریرہ</h3>
                    <p>یہ ادارہ ایک جامع دینی و تعلیمی مرکز ہے جو ظاہری تعلیم اور باطنی اصلاح دونوں کا مکمل نظام فراہم کرتا ہے۔</p>
                </div>
                
                <div class="footer-col">
                    <h3>اہم روابط</h3>
                    <ul class="footer-links" style="list-style:none;">
                        <li><a href="index.html">سرورق</a></li>
                        <li><a href="about.html">تعارف</a></li>
                        <li><a href="admissions.html">داخلہ</a></li>
                        <li><a href="contact.html">رابطہ کریں</a></li>
                    </ul>
                </div>
                
                <div class="footer-col">
                    <h3>رابطہ معلومات</h3>
                    <ul class="footer-contact list-styled" style="list-style:none">
                        <li style="padding-right:0">پتہ: $($config.address)</li>
                        <li style="padding-right:0">فون: $($config.phone)</li>
                        <li style="padding-right:0">واٹس ایپ: $($config.whatsapp)</li>
                        <li style="padding-right:0">ای میل: $($config.email)</li>
                    </ul>
                </div>
            </div>
        </div>
        
        <div class="footer-bottom">
            <div class="container">
                <p>جملہ حقوق محفوظ ہیں &copy; 2026 جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ</p>
            </div>
        </div>
    </footer>

    <script src="script.js"></script>
</body>
</html>
"@
}

function Get-PageHeader($title) {
    if (-not $title) { return "" }
    return @"
        <section class="page-header">
            <div class="container">
                <h1>$title</h1>
            </div>
        </section>

        <div class="container" style="padding-top: 3rem;">

"@
}

function Get-PageFooter($title) {
    if (-not $title) { return "" }
    return "        </div>`n"
}

$contentGenerators = @{
    'index' = {
        return @"
        <section class="hero" id="home">
            <div class="quran-verse">بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ</div>
            <h2>$($config.title)</h2>
            <p>ایک جامع دینی و تعلیمی مرکز جس میں ظاہری تعلیم اور باطنی اصلاح دونوں کا مکمل نظام موجود ہے</p>
            <div style="display: flex; gap: 1rem; flex-wrap: wrap; justify-content: center;">
                <a href="admissions.html" class="btn">آن لائن داخلہ</a>
                <a href="about.html" class="btn btn-outline">مزید جانیے</a>
            </div>
        </section>

        <section class="container" style="padding: 5rem 1.5rem;">
            <div class="section-title">
                <h2>ہمارے نمایاں شعبہ جات</h2>
            </div>
            
            <div class="grid grid-3">
                <div class="card icon-box">
                    <div class="icon">ﷺ</div>
                    <h3>اسکول سسٹم</h3>
                    <p>الکتاب اسلامک ہائی سکول بمع رہائشی سہولت، جہاں بچوں اور بچیوں کے لیے علیحدہ عمارت کا انتظام ہے۔</p>
                    <a href="departments.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">مزید پڑھیں &larr;</a>
                </div>
                
                <div class="card icon-box">
                    <div class="icon">قرآن</div>
                    <h3>دارالقرآن الکریم</h3>
                    <p>مکمل دینی ماحول میں ناظرہ اور حفظ القرآن کا قیام بمع بہترین رہائشی نظام۔</p>
                    <a href="darul-quran.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">مزید پڑھیں &larr;</a>
                </div>
                
                <div class="card icon-box">
                    <div class="icon">کتاب</div>
                    <h3>درس نظامی</h3>
                    <p>اولیٰ تا دورہ حدیث (ملحق وفاق المدارس العربیہ پاکستان) جس میں ملک بھر سے طلبہ شریک ہوتے ہیں۔</p>
                    <a href="dars-e-nizami.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">مزید پڑھیں &larr;</a>
                </div>
            </div>
        </section>

        <section style="background-color: var(--col-green); color: white; padding: 4rem 1.5rem; text-align: center;">
            <div class="container">
                <h2 style="color: var(--col-gold); font-size: 2rem; margin-bottom: 2rem;">خانقاہ و شعبہ تزکیہ</h2>
                <p style="font-size: 1.2rem; max-width: 800px; margin: 0 auto 2rem;">بانی جامعہ $($config.founder) کی سرپرستی میں انفرادی اصلاح اور روحانی تربیت کا باقاعدہ نظام</p>
                <a href="khanqah.html" class="btn">شامل ہوں</a>
            </div>
        </section>
"@
    }

    'about' = {
        return @"
        <div class="card" style="margin-bottom: 3rem;">
            <p style="font-size: 1.2rem; line-height: 2;">
                <strong>$($config.title)</strong> ایک عظیم دینی اور تعلیمی ادارہ ہے جو $($config.address) میں واقع ہے۔ 
                یہ ادارہ اپنے قیام سے لے کر آج تک مسلسل دینِ اسلام کی ترویج، قرآن مجید کی تعلیم اور معیاری عصری تعلیم کے فروغ میں کوشاں ہے۔
            </p>
            
            <p style="font-size: 1.2rem; line-height: 2; margin-top: 1.5rem;">
                ہمارا بنیادی مقصد ایسی نوجوان نسل تیار کرنا ہے جو نہ صرف جدید عصری علوم سے آراستہ ہو بلکہ ان کے دلوں میں 
                خوفِ خدا، عشقِ رسول ﷺ اور اسلامی اقدار کی پاسداری مکمل طور پر رچی بسی ہو۔
            </p>
        </div>

        <div class="grid grid-2">
            <div class="card">
                <h3 style="color: var(--col-gold); border-bottom: 2px solid var(--col-gray); padding-bottom: 1rem;">ہمارا نصب العین</h3>
                <ul class="list-styled" style="margin-top: 1rem;">
                    <li>قرآن و سنت کی خالص تعلیمات کا فروغ</li>
                    <li>ظاہری تعلیم کے ساتھ باطنی اصلاح کا اہتمام</li>
                    <li>معیاری عصری اور دینی تعلیم کا حسین امتزاج</li>
                    <li>معاشرے کے لیے باعمل اور بااخلاق مسلمان تیار کرنا</li>
                </ul>
            </div>
            
            <div class="card">
                <h3 style="color: var(--col-gold); border-bottom: 2px solid var(--col-gray); padding-bottom: 1rem;">ہماری خصوصیات</h3>
                <ul class="list-styled" style="margin-top: 1rem;">
                    <li>وفاق المدارس العربیہ پاکستان سے الحاق</li>
                    <li>تجربہ کار اور باصلاحیت اساتذہ</li>
                    <li>بہترین رہائشی سہولیات</li>
                    <li>پرامن اور مکمل اسلامی ماحول</li>
                </ul>
            </div>
        </div>
"@
    }

    'founder' = {
        return @"
        <div class="card" style="text-align: center; max-width: 800px; margin: 0 auto;">
            <div style="width: 150px; height: 150px; background-color: var(--col-green-light); border-radius: 50%; margin: 0 auto 2rem; display: flex; align-items: center; justify-content: center; font-size: 3rem; color: var(--col-gold); border: 5px solid var(--col-gray);">
                م
            </div>
            
            <h2 style="color: var(--col-green); font-size: 2rem;">$($config.founder)</h2>
            <h3 style="color: var(--col-text-light); margin-bottom: 2rem; font-family: var(--font-body); font-size: 1.1rem;">بانی و سرپرست، جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ</h3>
            
            <p style="text-align: justify; font-size: 1.1rem; line-height: 2.2;">
                حضرت مفتی محمود الحسن شاہ مسعودی صاحب دامت برکاتہم ایک بلند پایہ عالم دین، مصلح اور روحانی پیشوا ہیں۔
                آپ نے اپنی زندگی دینِ مبین کی خدمت، قرآن مجید کی تعلیم اور عوام الناس کی روحانی و اخلاقی تربیت کے لیے وقف کر رکھی ہے۔
            </p>
            
            <p style="text-align: justify; font-size: 1.1rem; line-height: 2.2; margin-top: 1.5rem;">
                آپ کی سرپرستی میں یہ جامعہ ظاہری اور باطنی دونوں لحاظ سے نمایاں ترقی کر رہا ہے۔ 
                آپ کی خصوصی توجہ اس بات پر مرکوز ہے کہ طلبہ نہ صرف کتابی علم حاصل کریں بلکہ عملی زندگی میں اسلامی اخلاق کا اعلیٰ نمونہ بن کر ابھریں۔
                خانقاہ و شعبہ تزکیہ کے ذریعے آپ انفرادی اور اجتماعی طور پر لوگوں کی اصلاح اور روحانی تربیت کا فریضہ بھی سرانجام دے رہے ہیں۔
            </p>
        </div>
"@
    }

    'departments' = {
        return @"
        <div class="grid grid-2">
            <div class="card">
                <h3 style="font-size: 1.8rem; margin-bottom: 1rem;">الکتاب اسلامک ہائی سکول</h3>
                <p style="margin-bottom: 1.5rem;">نئی نسل کو جدید عصری تعلیم کے ساتھ ساتھ اعلیٰ دینی و اخلاقی تربیت فراہم کرنے کا بہترین مرکز۔</p>
                
                <h4 style="font-size: 1.2rem; color: var(--col-gold); margin-top: 1.5rem;">شعبہ جات</h4>
                <ul class="list-styled">
                    <li>جونیئر سیکشن (ابتدائی)</li>
                    <li>سینئر سیکشن (جماعت ششم تا دہم)</li>
                </ul>
                
                <h4 style="font-size: 1.2rem; color: var(--col-gold); margin-top: 1.5rem;">نمایاں خصوصیات</h4>
                <ul class="list-styled">
                    <li>بچیوں کے لیے علیحدہ عمارت اور معلمات</li>
                    <li>بچوں کے لیے علیحدہ عمارت</li>
                    <li>رہائشی سہولت کی فراہمی</li>
                    <li>جدید تعلیم بمع دینی تربیت</li>
                </ul>
            </div>

            <div class="card">
                <h3 style="font-size: 1.8rem; margin-bottom: 1rem;">دیگر اہم شعبہ جات</h3>
                <p style="margin-bottom: 1.5rem;">جامعہ میں دینی تعلیم کے مندرجہ ذیل باقاعدہ شعبہ جات قائم ہیں:</p>
                
                <ul class="list-styled" style="font-size: 1.1rem;">
                    <li><a href="darul-quran.html"><strong>دارالقرآن الکریم:</strong></a> ناظرہ اور حفظ القرآن کا مکمل نظام۔</li>
                    <li style="margin-top: 1rem;"><a href="maktab.html"><strong>مکتب تعلیم القرآن:</strong></a> اسکول جانے والے طلبہ کے لیے خصوصی 5 سالہ نصاب۔</li>
                    <li style="margin-top: 1rem;"><a href="dars-e-nizami.html"><strong>درس نظامی:</strong></a> اولیٰ تا دورہ حدیث (عالم کورس)۔</li>
                    <li style="margin-top: 1rem;"><a href="khanqah.html"><strong>خانقاہ و شعبہ تزکیہ:</strong></a> روحانی تربیت اور باطنی اصلاح کا مرکز۔</li>
                </ul>
            </div>
        </div>
"@
    }

    'darul-quran' = {
        return @"
        <div class="card" style="margin-bottom: 3rem;">
            <p style="font-size: 1.2rem; line-height: 2;">
                قرآن مجید اللہ تعالیٰ کی آخری کتاب ہے اور اس کی تعلیم و تلاوت ہر مسلمان پر لازم ہے۔ 
                <strong>دارالقرآن الکریم</strong> جامعہ کا ایک اہم شعبہ ہے جہاں نہایت عقیدت اور احترام کے ساتھ قرآن پاک کی تعلیم دی جاتی ہے۔
            </p>
        </div>

        <div class="grid grid-2">
            <div class="card">
                <div class="icon" style="background-color: var(--col-gold); color: var(--col-green);">اقرأ</div>
                <h3 style="text-align: center; font-size: 1.8rem;">ناظرہ و حفظ القرآن</h3>
                <p style="text-align: justify; margin-top: 1rem;">
                    اس شعبے میں ماہر اور تجربہ کار قراء کرام کی زیر نگرانی بچوں کو تجوید کے اصولوں کے مطابق قرآن پاک ناظرہ پڑھایا جاتا ہے 
                    اور حفظ کی تکمیل کروائی جاتی ہے۔ تلفظ کی درستگی پر خاص توجہ دی جاتی ہے۔
                </p>
                <ul class="list-styled" style="margin-top: 1.5rem;">
                    <li>تجوید و قرآت کے ساتھ ناظرہ</li>
                    <li>مستند قراء کرام کی زیرِ نگرانی حفظ</li>
                    <li>روزانہ کی بنیاد پر دہرائی کا نظام</li>
                </ul>
            </div>
            
            <div class="card">
                <div class="icon" style="background-color: var(--col-green-light);">مسجد</div>
                <h3 style="text-align: center; font-size: 1.8rem;">رہائشی نظام و ماحول</h3>
                <p style="text-align: justify; margin-top: 1rem;">
                    دارالقرآن کے طلبہ کے لیے جامعہ میں بہترین رہائشی نظام موجود ہے۔ 
                    یہاں کا ماحول مکمل طور پر دینی ہے جو طلبہ کی اخلاقی اور روحانی تربیت میں اہم کردار ادا کرتا ہے۔
                </p>
                <ul class="list-styled" style="margin-top: 1.5rem;">
                    <li>آرام دہ اور صاف ستھری رہائش</li>
                    <li>صحت بخش خوراک کا اہتمام</li>
                    <li>پابندیِ وقت اور نمازوں کی پابندی</li>
                    <li>سنتوں کے مطابق زندگی گزارنے کی تربیت</li>
                </ul>
            </div>
        </div>
"@
    }

    'maktab' = {
        return @"
        <div class="card" style="margin-bottom: 3rem; border-left: 5px solid var(--col-gold);">
            <h2 style="color: var(--col-green);">مکتب تعلیم القرآن الکریم</h2>
            <p style="font-size: 1.2rem; margin-top: 1rem;">
                یہ شعبہ مدرسہ کے تحت خاص طور پر ان طلبہ کے لیے قائم کیا گیا ہے جو صبح کے اوقات میں اسکول (عصری اداروں) جاتے ہیں۔ 
                یہ جزوقتی نصاب انھیں دین کے بنیادی اور ضروری احکام سے روشناس کرواتا ہے۔
            </p>
            <div style="margin-top: 1.5rem; background-color: var(--col-green-light); color: white; padding: 1rem; border-radius: var(--radius-md); display: inline-block;">
                <strong>روزانہ دورانیہ:</strong> ڈیڑھ گھنٹہ<br>
                <strong>اوقات:</strong> ظہر یا عصر کے بعد
            </div>
        </div>

        <h3 style="text-align: center; margin: 3rem 0 1.5rem; font-size: 2rem;">پانچ سالہ نصاب کی تفصیل</h3>
        
        <div class="grid grid-3">
            <div class="card icon-box">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem;">📖</div>
                <h3>قرآن کریم</h3>
                <p>تجوید کے ساتھ ناظرہ قرآن مجید کی تکمیل۔</p>
            </div>
            
            <div class="card icon-box">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem;">🧠</div>
                <h3>حفظ و ترجمہ</h3>
                <p>نماز میں پڑھی جانے والی منتخب سورتوں کا حفظ اور ان کا بامحاورہ ترجمہ۔</p>
            </div>
            
            <div class="card icon-box">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem;">📜</div>
                <h3>احادیث مبارکہ</h3>
                <p>نبی کریم ﷺ کی منتخب، مختصر اور جامع احادیث کا حفظ بمع ترجمہ و تشریح۔</p>
            </div>
            
            <div class="card icon-box">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem;">🕌</div>
                <h3>سیرت النبی ﷺ</h3>
                <p>رسول اللہ ﷺ کی مبارک زندگی کے بنیادی اور اہم واقعات سے روشناسی۔</p>
            </div>
            
            <div class="card icon-box">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem;">🗣️</div>
                <h3>عربی زبان</h3>
                <p>عربی زبان کی بنیادی تعلیم تاکہ قرآن و حدیث کو سمجھنے میں آسانی ہو۔</p>
            </div>
            
            <div class="card icon-box">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem;">🤲</div>
                <h3>مسنون دعائیں</h3>
                <p>صبح و شام اور روزمرہ زندگی کے مختلف مواقع کی مسنون دعاؤں کا زبانی یاد کروانا۔</p>
            </div>
        </div>
"@
    }

    'dars-e-nizami' = {
        return @"
        <div class="grid grid-2" style="align-items: center; margin-bottom: 3rem;">
            <div>
                <h2 style="font-size: 2.2rem; margin-bottom: 1.5rem;">درس نظامی (عالم کورس)</h2>
                <p style="font-size: 1.2rem; line-height: 2; margin-bottom: 1.5rem;">
                    <strong>درس نظامی</strong> وہ جلیل القدر نصاب ہے جو برصغیر پاک و ہند میں صدیوں سے رائج ہے 
                    اور بے شمار جید علماء، مفسرین اور محدثین اسی نصاب کو پڑھ کر پیدا ہوئے ہیں۔
                </p>
                <div style="background-color: var(--col-gray); padding: 1.5rem; border-radius: var(--radius-md); border: 1px solid #d1d5db;">
                    <p style="font-weight: bold; font-size: 1.1rem; color: var(--col-green); margin-bottom: 0.5rem;">الحاق و منظوری</p>
                    <p>جامعہ ہذا کا شعبہ درس نظامی پاکستان کے سب سے بڑے اور مستند دینی تعلیمی بورڈ <strong>وفاق المدارس العربیہ پاکستان</strong> سے باقاعدہ ملحق ہے۔ 
                    کامیاب طلبہ کو وفاق کی جانب سے مستند اسناد جاری کی جاتی ہیں۔</p>
                </div>
            </div>
            <div class="card" style="background-color: var(--col-green-light); color: white;">
                <h3 style="color: var(--col-gold); border-bottom: 1px solid rgba(255,255,255,0.2); padding-bottom: 1rem; margin-bottom: 1rem;">خصوصیاتِ شعبہ</h3>
                <ul class="list-styled">
                    <li>درجہ اولیٰ تا دورہ حدیث (مکمل ۸ سالہ نصاب)</li>
                    <li>ملک بھر (تمام صوبوں اور علاقوں) سے طلبہ کی شرکت</li>
                    <li>بہترین اور پرسکون تعلیمی ماحول</li>
                    <li>مستند و جید اور تجربہ کار اساتذہ کرام کا پینل</li>
                    <li>تمام طلبہ کے لیے بہترین رہائشی سہولت</li>
                    <li>عربی ادب اور تکلم پر خصوصی توجہ</li>
                </ul>
            </div>
        </div>
"@
    }

    'khanqah' = {
        return @"
        <div class="card" style="text-align: center; margin-bottom: 3rem; background: linear-gradient(to bottom, var(--col-white), var(--col-gray));">
            <h2 style="color: var(--col-green); font-size: 2.5rem; margin-bottom: 1rem;">خانقاہ و شعبہ تزکیہ</h2>
            <p style="font-size: 1.2rem; max-width: 800px; margin: 0 auto; line-height: 2;">
                "قَدْ أَفْلَحَ مَن زَكَّاهَا"<br>
                دین کا ایک بہت بڑا حصہ تزکیہ باطن (دل کی صفائی) ہے۔ صرف ظاہری علم کافی نہیں جب تک اس کے ساتھ عمل اور باطنی پاکیزگی نہ ہو۔
            </p>
            
            <p style="font-size: 1.1rem; max-width: 700px; margin: 1.5rem auto 0; color: var(--col-text-light);">
                یہ شعبہ <strong>بانی جامعہ حضرت مفتی محمود الحسن شاہ مسعودی صاحب دامت برکاتہم</strong> کی براہ راست اور خصوصی سرپرستی میں کام کر رہا ہے۔
            </p>
        </div>

        <div class="grid grid-2">
            <div class="card">
                <div style="font-size: 2rem; margin-bottom: 1rem;">👥</div>
                <h3 style="color: var(--col-gold);">ماہانہ اصلاحی مجلس</h3>
                <p style="margin-top: 1rem; text-align: justify;">
                    ہر ماہ باقاعدگی کے ساتھ ایک عظیم الشان اصلاحی مجلس کا انعقاد کیا جاتا ہے۔ 
                    جس میں ذکر و اذکار، اور بانی جامعہ کا بصیرت افروز اور ایمان افروز بیان ہوتا ہے۔ 
                    اس مجلس میں دور دراز سے عقیدتمند اور عوام الناس شرکت کرکے اپنے قلوب کو منور کرتے ہیں۔
                </p>
            </div>
            
            <div class="card">
                <div style="font-size: 2rem; margin-bottom: 1rem;">👤</div>
                <h3 style="color: var(--col-gold);">انفرادی اصلاح</h3>
                <p style="margin-top: 1rem; text-align: justify;">
                    اجتماعی مجالس کے علاوہ حضرت والا کی طرف سے سالکین اور مریدین کی انفرادی اصلاح کا بھی مکمل نظام موجود ہے۔ 
                    لوگ اپنے روحانی اور باطنی مسائل حضرت کی خدمت میں پیش کرتے ہیں اور حضرت ان کی رہنمائی اور تشخیص فرماتے ہیں۔
                </p>
            </div>
        </div>
"@
    }

    'admissions' = {
        return @"
        <div class="grid grid-2">
            <div>
                <h2 style="margin-bottom: 1.5rem;">داخلہ کا طریقہ کار</h2>
                <p style="margin-bottom: 1.5rem;">
                    جامعہ سیدنا حضرت ابو ہریرہ میں نئے تعلیمی سال کے لیے داخلے جاری ہیں۔ 
                    آپ نیچے دیا گیا آن لائن فارم پُر کر کے بھی داخلہ کی ابتدائی درخواست جمع کروا سکتے ہیں۔
                </p>
                
                <h3 style="font-size: 1.5rem; color: var(--col-gold); margin-bottom: 1rem;">داخلہ کے لیے ضروری شرائط:</h3>
                <ul class="list-styled" style="margin-bottom: 2rem;">
                    <li>طالب علم کا ذہنی اور جسمانی طور پر صحت مند ہونا۔</li>
                    <li>سابقہ ادارے کا سرٹیفکیٹ / مدرسہ کی سند۔</li>
                    <li>والد یا سرپرست کا شناختی کارڈ (کاپی)۔</li>
                    <li>طالب علم کا ب فارم یا شناختی کارڈ (کاپی)۔</li>
                    <li>دو عدد پاسپورٹ سائز تصاویر۔</li>
                </ul>
            </div>
            
            <div class="card">
                <h3 style="text-align: center; margin-bottom: 1.5rem; color: var(--col-green);">آن لائن رجسٹریشن فارم</h3>
                <form id="admission-form">
                    <div class="form-group">
                        <label for="studentName">طالب علم کا مکمل نام <span style="color:red">*</span></label>
                        <input type="text" id="studentName" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="fatherName">والد کا نام <span style="color:red">*</span></label>
                        <input type="text" id="fatherName" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="department">منتخب شعبہ <span style="color:red">*</span></label>
                        <select id="department" class="form-control" required>
                            <option value="">-- منتخب کریں --</option>
                            <option value="الکتاب اسلامک ہائی سکول">الکتاب اسلامک ہائی سکول</option>
                            <option value="دارالقرآن الکریم">دارالقرآن الکریم</option>
                            <option value="مکتب تعلیم القرآن">مکتب تعلیم القرآن</option>
                            <option value="درس نظامی">درس نظامی</option>
                        </select>
                    </div>
                    
                    <div class="form-group" style="display: flex; gap: 1rem; align-items: center; margin: 1.5rem 0;">
                        <input type="radio" id="resident" name="residency" value="رہائشی" required>
                        <label for="resident" style="margin: 0; cursor: pointer;">رہائشی</label>
                        
                        <input type="radio" id="non-resident" name="residency" value="غیر رہائشی" style="margin-right: 1.5rem;">
                        <label for="non-resident" style="margin: 0; cursor: pointer;">غیر رہائشی</label>
                    </div>
                    
                    <div class="grid grid-2" style="gap: 1rem; margin-bottom: 0;">
                        <div class="form-group">
                            <label for="phone">رابطہ نمبر <span style="color:red">*</span></label>
                            <input type="tel" id="phone" class="form-control" dir="ltr" style="text-align: left;" required>
                        </div>
                        <div class="form-group">
                            <label for="whatsapp">واٹس ایپ نمبر</label>
                            <input type="tel" id="whatsapp" class="form-control" dir="ltr" style="text-align: left;">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="previousInstitute">سابقہ ادارہ (اگر کوئی ہے)</label>
                        <input type="text" id="previousInstitute" class="form-control">
                    </div>
                    
                    <div class="form-group">
                        <label for="address">مکمل پتہ <span style="color:red">*</span></label>
                        <textarea id="address" class="form-control" required></textarea>
                    </div>
                    
                    <button type="submit" class="btn" style="width: 100%; font-size: 1.2rem;">درخواست جمع کروائیں</button>
                </form>
            </div>
        </div>
"@
    }

    'residence' = {
        return @"
        <div class="card" style="text-align: center; margin-bottom: 3rem;">
            <h2 style="color: var(--col-green); font-size: 2.2rem; margin-bottom: 1rem;">رہائشی سہولیات (ہاسٹل)</h2>
            <p style="font-size: 1.2rem; max-width: 800px; margin: 0 auto;">
                جامعہ میں دور دراز سے آنے والے طلبہ کے لیے نہایت معیاری، صاف ستھری اور پرسکون رہائش کا انتظام موجود ہے۔
            </p>
        </div>

        <div class="grid grid-3">
            <div class="card">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem; text-align: center;">🛏️</div>
                <h3 style="text-align: center;">آرام دہ اقامت گاہ</h3>
                <p style="margin-top: 1rem; text-align: justify;">ہوادار اور روشن کمرے، جہاں مطالعے اور آرام کے لیے مناسب درجہ حرارت اور ضروریات کا خیال رکھا گیا ہے۔</p>
            </div>
            
            <div class="card">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem; text-align: center;">🍲</div>
                <h3 style="text-align: center;">معیاری طعام</h3>
                <p style="margin-top: 1rem; text-align: justify;">دن میں تین مرتبہ صحت بخش، متوازن اور حفظانِ صحت کے اصولوں کے مطابق تیار کردہ معیاری کھانا فراہم کیا جاتا ہے۔</p>
            </div>
            
            <div class="card">
                <div style="font-size: 2rem; color: var(--col-gold); margin-bottom: 1rem; text-align: center;">🌙</div>
                <h3 style="text-align: center;">اسلامی ماحول</h3>
                <p style="margin-top: 1rem; text-align: justify;">ہاسٹل کا ماحول مکمل طور پر دینی ہے جہاں پنج وقتہ نماز باجماعت، اخلاقی تربیت اور پابندیِ وقت کو یقینی بنایا جاتا ہے۔</p>
            </div>
        </div>
"@
    }

    'gallery' = {
        return @"
        <p style="text-align: center; font-size: 1.2rem; margin-bottom: 3rem;">
            جامعہ کی خوبصورت عمارت، تقریبات اور تعلیمی ماحول کی ایک جھلک۔
        </p>

        <div class="gallery-grid">
            <div class="gallery-item" style="background-color: var(--col-gray); display:flex; align-items:center; justify-content:center; color: var(--col-text-light);">
                تصویر 1 (جامعہ کا بیرونی منظر)
            </div>
            <div class="gallery-item" style="background-color: var(--col-gray); display:flex; align-items:center; justify-content:center; color: var(--col-text-light);">
                تصویر 2 (مسجد جامعہ)
            </div>
            <div class="gallery-item" style="background-color: var(--col-gray); display:flex; align-items:center; justify-content:center; color: var(--col-text-light);">
                تصویر 3 (کلاس روم کا منظر)
            </div>
            <div class="gallery-item" style="background-color: var(--col-gray); display:flex; align-items:center; justify-content:center; color: var(--col-text-light);">
                تصویر 4 (دارالقرآن)
            </div>
            <div class="gallery-item" style="background-color: var(--col-gray); display:flex; align-items:center; justify-content:center; color: var(--col-text-light);">
                تصویر 5 (لائبریری)
            </div>
            <div class="gallery-item" style="background-color: var(--col-gray); display:flex; align-items:center; justify-content:center; color: var(--col-text-light);">
                تصویر 6 (سالانہ تقریبِ انعام)
            </div>
        </div>
"@
    }

    'contact' = {
        return @"
        <div class="grid grid-2">
            <div>
                <h2 style="margin-bottom: 1.5rem;">ہم سے رابطہ کریں</h2>
                <p style="margin-bottom: 2rem;">
                    جامعہ سے متعلق کسی بھی قسم کی معلومات، داخلہ تفصیلات یا اپنے تاثرات سے آگاہ کرنے کے لیے 
                    آپ نیچے دیے گئے ذرائع سے رابطہ کر سکتے ہیں۔
                </p>
                
                <div class="card" style="margin-bottom: 2rem; border-right: 4px solid var(--col-gold);">
                    <ul class="list-styled">
                        <li style="margin-bottom: 1.5rem; font-size: 1.1rem; display:flex; gap:10px;">
                            <strong>فون نمبر:</strong> $($config.phone)
                        </li>
                        <li style="margin-bottom: 1.5rem; font-size: 1.1rem; display:flex; gap:10px;">
                            <strong>واٹس ایپ:</strong> $($config.whatsapp)
                        </li>
                        <li style="margin-bottom: 1.5rem; font-size: 1.1rem; display:flex; gap:10px;">
                            <strong>ای میل:</strong> <a href="mailto:$($config.email)">$($config.email)</a>
                        </li>
                        <li style="font-size: 1.1rem; display:flex; gap:10px;">
                            <strong>پتہ:</strong> $($config.address)
                        </li>
                    </ul>
                </div>
                
                <div class="map-container">
                    <iframe 
                        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d105934.33177695383!2d73.38575971485603!3d34.364402636750346!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x38de311155986955%3A0x67878832a8ffebfa!2sMuzaffarabad%2C%20Azad%20Jammu%20and%20Kashmir!5e0!3m2!1sen!2s!4v1709123456789!5m2!1sen!2s" 
                        allowfullscreen="" 
                        loading="lazy" 
                        referrerpolicy="no-referrer-when-downgrade">
                    </iframe>
                </div>
            </div>
            
            <div class="card">
                <h3 style="margin-bottom: 1.5rem; color: var(--col-green);">آن لائن پیغام بھیجیں</h3>
                <form id="contact-form">
                    <div class="form-group">
                        <label for="name">آپ کا نام <span style="color:red">*</span></label>
                        <input type="text" id="name" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="contactEmail">ای میل (اختیاری)</label>
                        <input type="email" id="contactEmail" class="form-control" dir="ltr" style="text-align: left;">
                    </div>
                    
                    <div class="form-group">
                        <label for="contactPhone">رابطہ نمبر <span style="color:red">*</span></label>
                        <input type="tel" id="contactPhone" class="form-control" dir="ltr" style="text-align: left;" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="subject">موضوع</label>
                        <input type="text" id="subject" class="form-control">
                    </div>
                    
                    <div class="form-group">
                        <label for="message">آپ کا پیغام <span style="color:red">*</span></label>
                        <textarea id="message" class="form-control" required></textarea>
                    </div>
                    
                    <button type="submit" class="btn" style="width: 100%; font-size: 1.2rem;">پیغام بھیجیں</button>
                </form>
            </div>
        </div>
"@
    }
}

Write-Host "Generating HTML files..."

foreach ($page in $pages) {
    if ($page.id -eq 'index') {
        $title = $null
    } else {
        $title = $page.title
    }

    $headerStr = Get-Header -pageId $page.id -pageTitle $page.title
    $pageHeaderStr = Get-PageHeader -title $title
    
    $contentBlock = ""
    if ($contentGenerators.ContainsKey($page.id)) {
        $contentBlock = & $contentGenerators[$page.id]
    } else {
        $contentBlock = "<p>مواد دستیاب نہیں۔</p>"
    }
    
    $pageFooterStr = Get-PageFooter -title $title
    $footerStr = Get-Footer

    $html = $headerStr + $pageHeaderStr + $contentBlock + $pageFooterStr + $footerStr

    [System.IO.File]::WriteAllText(".\$($page.file)", $html, [System.Text.Encoding]::UTF8)
    Write-Host "Created: $($page.file)"
}

Write-Host "Website generation complete!"
