--!nonstrict
-- RSB 🔶 (fix fling) | v0.5  (new 3D ASCII intro, clear controls, fixes)
local UO,UN,US,V2,M,UD,NK=UDim2.fromOffset,UDim2.new,UDim2.fromScale,Vector2.new,Color3.fromRGB,UDim.new,NumberSequenceKeypoint.new
local mf,mc,mx=math.floor,math.clamp,math.max
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local UserInputService=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local Stats=game:GetService("Stats")
local TeleportService=game:GetService("TeleportService")
local GuiService=game:GetService("GuiService")
local ContentProvider=game:GetService("ContentProvider")
local HttpService=game:GetService("HttpService")
local CollectionService=game:GetService("CollectionService")
local Workspace=game:GetService("Workspace")
local Lighting=game:GetService("Lighting")
local CoreGui=nil
pcall(function() CoreGui=game:GetService("CoreGui") end)
if not game:IsLoaded() then game.Loaded:Wait() end
local player=Players.LocalPlayer
while not player do task.wait() player=Players.LocalPlayer end
local da=player:WaitForChild("PlayerGui")
local eF=(getgenv and getgenv()) or _G
if eF.RSB_Unload then pcall(eF.RSB_Unload) end
local cP="RSB_Hub_v3.json"
local O={}
do
local ok,raw=pcall(function() return isfile and isfile(cP) and readfile(cP) end)
if ok and type(raw)=="string" then
local gc,data=pcall(function() return HttpService:JSONDecode(raw) end)
if gc and type(data)=="table" then O=data end
end
end
local b3=false
local function W()
if b3 or not writefile then return end
b3=true
task.delay(0.6,function()
b3=false
pcall(function() writefile(cP,HttpService:JSONEncode(O)) end)
end)
end
local function dY()
local ok,hui=pcall(function() return gethui and gethui() end)
if ok and typeof(hui)=="Instance" then return hui end
if CoreGui then
local gc=pcall(function()
local t=Instance.new("Folder")
t.Parent=CoreGui
t:Destroy()
end)
if gc then return CoreGui end
end
return da
end
local cq="5.17.0"
local dZ="RSB"
-- [FIX] Logo image changed to the requested asset ID
local fd={"133823543323248"}
local bo=nil
local aW=V2(570,345)
local fe=V2(760,460)
local function ck()
return Workspace.CurrentCamera or Workspace:WaitForChild("Camera",5)
end
local j={
Accent=M(255,128,24),
Text=M(255,255,255),
Sub=M(208,208,222),
Glass=M(30,30,38),
Face=M(66,66,78),
Base=M(16,16,20),
Track=M(70,70,80),
Good=M(52,211,120),
Warn=M(255,196,61),
Bad=M(255,84,84),
White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),
Dark=M(18,18,22),
}
local cv={
Orange=M(255,128,24),
Gold=M(255,205,84),
Cyan=M(64,210,255),
Violet=M(165,125,255),
Rose=M(255,99,146),
Emerald=M(46,213,142),
Ruby=M(235,64,64),
}
local et,N,bN,FONT_M=Enum.Font.GothamMedium,Enum.Font.GothamBold,Enum.Font.Gotham,Enum.Font.RobotoMono
local D={
open=true,maximized=false,reduceMotion=false,notifications=true,notifDuration=3.5,
userScale=1,currentTab=nil,toggleKey=Enum.KeyCode.RightShift,
}
do
if cv[O.accent] then j.Accent=cv[O.accent] end
D.userScale=({Compact=0.8,Normal=0.9,Full=1})[O.size] or 1
if type(O.notifications)=="boolean" then D.notifications=O.notifications end
D.notifDuration=({Short=2.2,Normal=3.5,Long=6})[O.notifLen] or 3.5
if type(O.reduceMotion)=="boolean" then D.reduceMotion=O.reduceMotion end
if type(O.key)=="string" then
local ok,kc=pcall(function() return Enum.KeyCode[O.key] end)
if ok and kc then D.toggleKey=kc end
end
D.lang=(O.lang=="ar") and "ar" or "en"
end
D.minimized,D.portrait=false,nil
D.reg={}

D.TR={
["Home"]="الرئيسية",["Player"]="اللاعب",["Teleport"]="الانتقال",["Auto Kill"]="القتل التلقائي",["Aim"]="التصويب",["Settings"]="الإعدادات",
["Search this page…"]="ابحث في هذه الصفحة…",
["Quick teleport"]="انتقال سريع",["Players"]="اللاعبون",["Auto teleport"]="انتقال تلقائي",["Floating button"]="الزر العائم",["Options"]="خيارات",["Utilities"]="أدوات",
["Auto kill"]="القتل التلقائي",["Targeting"]="الاستهداف",["Attack"]="الهجوم",["Movement"]="الحركة",["Live status"]="الحالة المباشرة",["Character"]="الشخصية",["Fly"]="الطيران",
["Main"]="الرئيسي",["Presets"]="إعدادات جاهزة",["Feel"]="الإحساس",["Visuals"]="المرئيات",["Interface"]="الواجهة",["Actions"]="إجراءات",
["Nearest"]="الأقرب",["Random"]="عشوائي",["Lowest HP"]="أقل صحة",["Low HP"]="صحة منخفضة",["Back"]="رجوع",["Find player"]="ابحث عن لاعب",["name…"]="اسم…",
["Type a name, press Enter to teleport"]="اكتب اسمًا ثم اضغط Enter للانتقال",["No players to teleport to"]="لا يوجد لاعبون للانتقال إليهم",["Refresh list"]="تحديث القائمة",
["Jumps to a target every few seconds"]="ينتقل إلى هدف كل بضع ثوانٍ",["Auto target"]="الهدف التلقائي",["Interval"]="الفاصل",["Follow target"]="تتبع الهدف",
["Stays next to the selected / nearest player"]="يبقى بجانب اللاعب المحدد / الأقرب",["Follow distance"]="مسافة التتبع",["TP button"]="زر الانتقال",
["Tap = teleport  |  Hold = auto teleport"]="اضغط = انتقال  |  اضغط مطولًا = انتقال تلقائي",["Button action"]="إجراء الزر",["Button size"]="حجم الزر",
["Arrive position"]="موضع الوصول",["Behind"]="خلف",["Above"]="فوق",["On target"]="على الهدف",["Skip teammates"]="تجاهل الزملاء",["Include NPCs"]="تضمين الـ NPC",
["Adds humanoid NPCs to targets"]="يضيف الـ NPC للأهداف",["Save spot"]="حفظ الموقع",["Load spot"]="تحميل الموقع",["Spawn"]="نقطة الولادة",["Blink"]="قفزة",
["Blink distance"]="مسافة القفزة",["Tap to teleport"]="اضغط للانتقال",["Tap the world to go there (PC: Ctrl + click)"]="اضغط على العالم للذهاب إليه (الكمبيوتر: Ctrl + نقر)",
["<b>Tips:</b> turn on <b>Auto teleport</b> with <i>Lowest HP</i>, or <b>Follow target</b> after tapping a player in the list. Use <b>Back</b> to return to where you were."]="<b>نصائح:</b> فعّل <b>الانتقال التلقائي</b> مع <i>أقل صحة</i>، أو <b>تتبع الهدف</b> بعد الضغط على لاعب في القائمة. استخدم <b>رجوع</b> للعودة إلى مكانك السابق.",
["Target"]="الهدف",["Kills"]="القتلات",["Priority"]="الأولوية",["Search range"]="نطاق البحث",["Wall check"]="فحص الجدران",["Ignore targets behind walls"]="تجاهل الأهداف خلف الجدران",
["Attack range"]="نطاق الهجوم",["Attack rate"]="معدل الهجوم",["Face target"]="مواجهة الهدف",["Auto equip tool"]="تجهيز الأداة تلقائيًا",
["Equips the first tool in your backpack"]="يجهز أول أداة في حقيبتك",["Touch hits"]="ضربات اللمس",["Registers melee hits (firetouchinterest)"]="يسجل ضربات الاحتكاك (firetouchinterest)",
["Not supported by this executor"]="غير مدعوم في هذا المنفذ",["Hit all in range"]="ضرب الكل في النطاق",["Kill-aura style, every target in reach"]="نمط الهالة، كل هدف في المتناول",
["None"]="بدون",["Stick"]="لصق",["Stick distance"]="مسافة اللصق",["Reset kills"]="إعادة تعيين القتلات",["Attacks the chosen target with your equipped tool"]="يهاجم الهدف المختار بالأداة المجهزة",
["<b>Note:</b> it works with tools that react to <i>Activate</i> or touch. Games that validate damage on the server may ignore it. For guns, use it together with the <b>Aim</b> tab."]="<b>ملاحظة:</b> يعمل مع الأدوات التي تستجيب للتفعيل أو اللمس. الألعاب التي تتحقق من الضرر على السيرفر قد تتجاهله. للأسلحة النارية استخدمه مع تبويب <b>التصويب</b>.",
["Aim assist"]="مساعد التصويب",
["<b>Home</b>"]="<b>الرئيسية</b>",
["Tap the floating <b>AIM</b> button to toggle aim assist. Open the Aim tab for settings."]="اضغط على زر <b>AIM</b> العائم لتشغيل أو إيقاف مساعد التصويب. افتح تبويب التصويب للإعدادات.",
["WalkSpeed"]="سرعة المشي",["JumpPower"]="قوة القفز",["Field of view"]="مجال الرؤية",["Infinite jump"]="قفز لا نهائي",["Fly speed"]="سرعة الطيران",["Up"]="أعلى",["Down"]="أسفل",
["Move with joystick / WASD"]="تحرك بالعصا / WASD",
["Master switch (F6)"]="المفتاح الرئيسي (F6)",["Mode"]="الوضع",["Toggle"]="تبديل",["Hold"]="إمساك",["Always"]="دائمًا",["OnTouch"]="عند اللمس",["Aim part"]="جزء التصويب",
["Head"]="الرأس",["Torso"]="الجذع",["Smart"]="ذكي",["SOFT"]="ناعم",["BALANCED"]="متوازن",["STRONG"]="قوي",["ULTRA"]="فائق",
["FOV radius"]="نصف قطر FOV",["Strength"]="القوة",["Smoothing"]="النعومة",["Max distance"]="أقصى مسافة",["Team check"]="فحص الفريق",["Sticky target"]="هدف ثابت",
["Show FOV circle"]="إظهار دائرة FOV",["Show target marker"]="إظهار علامة الهدف",["Show AIM button"]="إظهار زر AIM",["Debug text"]="نص التصحيح",
["Enable ESP"]="تفعيل ESP",["Boxes"]="مربعات",["Tracers"]="خطوط التتبع",["Highlight (chams)"]="تظليل (Chams)",["Names"]="الأسماء",["Health bar"]="شريط الصحة",["Distance"]="المسافة",
["Visibility colours"]="ألوان الرؤية",["Green = visible, red = behind a wall"]="أخضر = مرئي، أحمر = خلف جدار",["Team colours"]="ألوان الفريق",
["Used when visibility colours are off"]="تُستخدم عند إيقاف ألوان الرؤية",["NPCs"]="الـ NPC",["Show teammates"]="إظهار الزملاء",["Tracer origin"]="أصل الخطوط",
["Bottom"]="أسفل",["Center"]="وسط",["Top"]="أعلى",["ESP distance"]="مسافة ESP",
["Accent colour"]="لون التمييز",["Font"]="الخط",["Window size"]="حجم النافذة",["Compact"]="مضغوط",["Normal"]="عادي",["Full"]="كامل",["Notifications"]="الإشعارات",
["Notification length"]="مدة الإشعار",["Short"]="قصير",["Long"]="طويل",["Reduce motion"]="تقليل الحركة",["Intro animation"]="حركة المقدمة",
["ASCII number portrait intro on load"]="مقدمة ASCII عند التحميل",["Background blur"]="تمويه الخلفية",["Blurs the game behind the window"]="يموّه اللعبة خلف النافذة",
["Toggle key"]="مفتاح الإظهار",["Keyboard shortcut to open / close"]="اختصار لوحة المفاتيح للفتح / الإغلاق",["Respawn"]="إعادة الظهور",["Rejoin"]="إعادة الدخول",
["Unload RSB"]="إلغاء تحميل RSB",["Language"]="اللغة",
["Unload RSB?"]="هل تريد إلغاء تحميل RSB؟",["Everything will be removed and restored."]="سيتم حذف كل شيء واستعادة الإعدادات.",["Unload"]="إلغاء التحميل",["Cancel"]="إلغاء",["Confirm"]="تأكيد",
["No players found"]="لم يتم العثور على لاعبين",["Returned to previous spot"]="عدت إلى الموقع السابق",["No previous position"]="لا يوجد موقع سابق",["Player not found"]="اللاعب غير موجود",
["Stopped"]="توقف",["Position saved"]="تم حفظ الموقع",["Teleported to saved spot"]="تم الانتقال إلى الموقع المحفوظ",["No saved position"]="لا يوجد موقع محفوظ",
["Teleported to spawn"]="تم الانتقال إلى نقطة الولادة",["No spawn found"]="لم يتم العثور على نقطة ولادة",["Following target"]="يتتبع الهدف",["Follow"]="تتبع",["Started"]="بدأ",
["Turned ON"]="تم التشغيل",["Turned OFF"]="تم الإيقاف",["Preset"]="إعداد جاهز",["Unknown key name"]="اسم مفتاح غير معروف",["Tap teleport"]="الانتقال بالضغط",
["Tap the ground to teleport"]="اضغط على الأرض للانتقال",["Off"]="متوقف",["No tool equipped or in backpack"]="لا توجد أداة مجهزة أو في الحقيبة",["Tap the AIM button to turn assist on / off."]="اضغط زر AIM لتشغيل أو إيقاف المساعد.",
["Assist works while you hold AIM (RMB / L2)."]="يعمل المساعد أثناء الضغط على AIM (زر الفأرة الأيمن / L2).",["Always on. Tap AIM to disable."]="يعمل دائمًا. اضغط AIM للإيقاف.",
["Assist works while a finger is on the screen."]="يعمل المساعد أثناء لمس الشاشة.",["Tools"]="الأدوات",["Protection"]="الحماية",["Performance"]="الأداء",["Lighting"]="الإضاءة",["Spectate"]="مراقبة لاعب",["Waypoints"]="نقاط محفوظة",["Server"]="السيرفر",
["Anti-AFK"]="منع الطرد للخمول",["Prevents the idle kick (20 min)"]="يمنع الطرد بسبب الخمول (20 دقيقة)",["FPS boost"]="رفع الأداء",["Disables shadows, particles and post effects"]="يعطل الظلال والجسيمات والتأثيرات",
["FPS cap"]="حد الإطارات",["Fullbright"]="إضاءة كاملة",["Removes darkness"]="يزيل الظلام",["No fog"]="إزالة الضباب",["Time of day"]="وقت اليوم",["Noclip"]="اختراق الجدران",["Walk through walls"]="المشي عبر الجدران",
["Gravity"]="الجاذبية",["Reset gravity"]="إعادة الجاذبية",["Spectating"]="يراقب",["Prev"]="السابق",["Next"]="التالي",["Stop"]="إيقاف",["No other players"]="لا يوجد لاعبون آخرون",
["Waypoint name"]="اسم النقطة",["Save here"]="حفظ هنا",["Clear all"]="مسح الكل",["No waypoints saved"]="لا توجد نقاط محفوظة",["Waypoint saved"]="تم حفظ النقطة",["Limit reached (30)"]="تم الوصول للحد (30)",
["Server players"]="لاعبو السيرفر",["Place ID"]="معرّف المكان",["Server hop"]="تبديل السيرفر",["Low-pop server"]="سيرفر قليل اللاعبين",["Rejoin same server"]="العودة لنفس السيرفر",
["Copy place ID"]="نسخ معرّف المكان",["Copy job ID"]="نسخ معرّف السيرفر",["Searching…"]="جارٍ البحث…",["No server found"]="لم يتم العثور على سيرفر",["Copied"]="تم النسخ",["Clipboard"]="الحافظة",
["Clipboard not supported"]="النسخ غير مدعوم",["Online icons"]="أيقونات الإنترنت",["Loads the icon pack from GitHub. Off = built-in emoji icons"]="يحمّل حزمة الأيقونات من GitHub. إيقافه = أيقونات إيموجي مدمجة",
["Re-execute the script to apply"]="أعد تشغيل السكربت للتطبيق",
["Fly mode"]="وضع الطيران",["Camera"]="الكاميرا",["Level"]="أفقي",["Fly smoothing"]="نعومة الطيران",["Fly tilt"]="ميلان الشخصية",["Leans the character while flying"]="يميل الشخصية أثناء الطيران",
["Fly hotkeys"]="اختصارات الطيران",["F = toggle · E/Space = up · Q/Ctrl = down · Shift = boost"]="F = تشغيل · E/Space = صعود · Q/Ctrl = نزول · Shift = تسريع",
["Fly panel"]="قائمة الطيران",["Small draggable fly menu"]="قائمة طيران صغيرة قابلة للسحب",["No character"]="لا توجد شخصية",
["Search all features…"]="ابحث في كل المميزات…",["No results"]="لا توجد نتائج",
["Use the search box above to find <b>any feature</b> in any tab and jump straight to it. Tabs: Player · Fly · Teleport · Spectate · Aim · ESP · Visuals · Performance · Server · Settings."]="استخدم مربع البحث بالأعلى للعثور على <b>أي ميزة</b> في أي تبويب والانتقال إليها مباشرة. التبويبات: اللاعب · الطيران · الانتقال · المراقبة · التصويب · ESP · المرئيات · الأداء · السيرفر · الإعدادات.",
["Language changed"]="تم تغيير اللغة",
}
D.TR["Fly animation"]="حركة الطيران"
D.TR["Fly style"]="نمط الطيران"
D.TR["Flight status"]="حالة الطيران"
D.TR["Profiles"]="الملفات"
D.TR["Shader"]="الشادر"
D.TR["Extra movement"]="حركة إضافية"
D.TR["Hip height"]="ارتفاع الورك"
D.TR["Bunny hop"]="قفز مستمر"
D.TR["Keeps jumping while you move"]="يقفز باستمرار أثناء الحركة"
D.TR["Auto jump"]="قفز تلقائي"
D.TR["Jumps over obstacles automatically"]="يقفز فوق العوائق تلقائيًا"
D.TR["TP walk"]="مشي بالانتقال"
D.TR["Faster ground movement by small teleports"]="حركة أسرع بانتقالات صغيرة"
D.TR["TP walk speed"]="سرعة مشي الانتقال"
D.TR["Spin"]="دوران"
D.TR["Spin speed"]="سرعة الدوران"
D.TR["Anti-void"]="حماية السقوط"
D.TR["Launches you back up before you fall into the void"]="يرفعك قبل السقوط في الفراغ"
D.TR["Anti-fling"]="مضاد الرمي"
D.TR["Stops other players from flinging you"]="يمنع اللاعبين من رميك"
D.TR["Sit"]="جلوس"
D.TR["Lay down"]="استلقاء"
D.TR["Refresh"]="تحديث في نفس المكان"
D.TR["Tools"]="الأدوات"
D.TR["Equip all"]="تجهيز الكل"
D.TR["Unequip all"]="إزالة الكل"
D.TR["Drop all"]="إسقاط الكل"
D.TR["Extras"]="إضافات"
D.TR["Back to death spot"]="العودة لمكان الموت"
D.TR["To camera"]="إلى الكاميرا"
D.TR["Spawn point"]="نقطة الظهور"
D.TR["Respawn at your saved position"]="تظهر في مكانك المحفوظ"
D.TR["Float platform"]="منصة طفو"
D.TR["Float depth"]="عمق الطفو"
D.TR["Walk on an invisible platform under you"]="امشِ على منصة غير مرئية تحتك"
D.TR["Fly through walls"]="الطيران عبر الجدران"
D.TR["Pass through walls while flying"]="تمر عبر الجدران أثناء الطيران"
D.TR["Freecam"]="كاميرا حرة"
D.TR["Move with the joystick, drag to look"]="تحرك بالعصا واسحب للنظر"
D.TR["Freecam speed"]="سرعة الكاميرا الحرة"
D.TR["Camera"]="الكاميرا"
D.TR["Max zoom"]="أقصى تقريب"
D.TR["First person lock"]="قفل المنظور الأول"
D.TR["Shift lock"]="قفل الشيفت"
D.TR["Fix camera"]="إصلاح الكاميرا"
D.TR["World"]="العالم"
D.TR["X-ray"]="أشعة إكس"
D.TR["See through walls"]="رؤية عبر الجدران"
D.TR["X-ray strength"]="قوة أشعة إكس"
D.TR["Show invisible parts"]="إظهار الأجزاء المخفية"
D.TR["Show hitboxes"]="إظهار صناديق الاصطدام"
D.TR["Day/Night cycle"]="دورة الليل والنهار"
D.TR["Cycle speed"]="سرعة الدورة"
D.TR["Disable 3D rendering"]="إيقاف العرض ثلاثي الأبعاد"
D.TR["Saves battery; the screen turns black"]="يوفر البطارية؛ تصبح الشاشة سوداء"
D.TR["Master volume"]="مستوى الصوت"
D.TR["Graphics quality"]="جودة الرسوميات"
D.TR["Auto rejoin"]="إعادة دخول تلقائي"
D.TR["Rejoins automatically if you get disconnected"]="يعيد الدخول تلقائيًا عند الانقطاع"
D.TR["Join job ID"]="الدخول بمعرّف السيرفر"
D.TR["Paste a JobId and press enter"]="الصق المعرّف ثم اضغط إدخال"
D.TR["Server info"]="معلومات السيرفر"
D.TR["Anti-kick (client)"]="مضاد الطرد (عميل)"
D.TR["Blocks kicks from local scripts"]="يمنع الطرد من السكربتات المحلية"
D.TR["Pro lighting, shadows & motion effects"]="إضاءة وظلال وحركات احترافية داخل اللعبة"
D.TR["Shader preset"]="نمط الشادر"
D.TR["Shader intensity"]="قوة الشادر"
D.TR["Auto focus"]="تركيز تلقائي"
D.TR["Cinematic depth of field that follows what you look at"]="عمق ميدان سينمائي يتبع ما تنظر إليه"
D.TR["Speed blur"]="ضبابية السرعة"
D.TR["Soft blur when the camera turns or moves fast"]="ضبابية ناعمة عند دوران الكاميرا أو الحركة السريعة"
D.TR["Living motion"]="حركة حية"
D.TR["Breathing bloom, drifting haze and pulsing god rays"]="توهج يتنفس وضباب متحرك وأشعة شمس نابضة"
D.TR["Vignette"]="تعتيم الحواف"
D.TR["Dark cinematic edges that tighten with speed"]="حواف سينمائية داكنة تشتد مع السرعة"
D.TR["Profile vault"]="خزنة الملفات"
D.TR["Profile name"]="اسم الملف"
D.TR["Name for the new profile"]="اسم الملف الجديد (نفس الاسم = استبدال)"
D.TR["Save profile"]="حفظ الملف"
D.TR["Saved profiles"]="الملفات المحفوظة"
D.TR["Auto-load last profile"]="تحميل آخر ملف تلقائيًا"
D.TR["Applies it automatically when the hub starts"]="يطبّقه تلقائيًا عند تشغيل السكربت"
D.TR["Load"]="تحميل"
D.TR["No profiles yet. Set up your features, type a name above and press <b>Save profile</b>."]="لا توجد ملفات بعد. اضبط المميزات، اكتب اسمًا بالأعلى ثم اضغط <b>حفظ الملف</b>."
D.TR["Flight controls"]="التحكم بالطيران"
D.TR["Feel & motion"]="الإحساس والحركة"
D.TR["Pose & style"]="الوضعية والنمط"
D.TR["Hotkeys & panel"]="الاختصارات واللوحة"
D.TR["Hold to move vertically"]="اضغط مطولًا للحركة العمودية"
D.TR["Superman"]="سوبرمان"
D.TR["Wings"]="أجنحة"
D.TR["Ninja"]="نينجا"
D.TR["Pro flight pose, wing trails and hover motion"]="وضعية طيران احترافية مع أثر الأجنحة وحركة التحليق"
D.TR["Stability"]="الثبات"
D.TR["Yield to my input"]="التراجع عند تحريكي"
D.TR["Eases the assist while you steer the camera yourself"]="يخفف المساعد عندما تحرّك الكاميرا بنفسك"
D.TR["Deadzone"]="المنطقة الميتة"
D.TR["Engage time"]="زمن الالتحام"
D.TR["Magnetism"]="الجاذبية"
D.TR["Priority"]="الأولوية"
D.TR["Prediction (lead)"]="التنبؤ بالحركة"
D.TR["Leads moving targets"]="يتقدّم على الأهداف المتحركة"
D.TR["Projectile speed"]="سرعة المقذوف"
D.TR["Corner boxes"]="صناديق بزوايا"
D.TR["Cleaner corner-style boxes"]="صناديق أنظف بنمط الزوايا"
D.TR["Skeleton"]="الهيكل العظمي"
D.TR["Head dot"]="نقطة الرأس"
D.TR["Off-screen arrows"]="أسهم خارج الشاشة"
D.TR["Arrow at the screen edge pointing to players outside your view"]="سهم على حافة الشاشة يشير للاعبين خارج مجال رؤيتك"
D.TR["Health number"]="رقم الصحة"
D.TR["Held tool"]="الأداة المحمولة"
D.TR["Ignore dead"]="تجاهل الموتى"
D.TR["Skips players that are dead or respawning"]="يتجاهل اللاعبين الميتين أو الذين يعاودون الظهور"
D.TR["Target"]="استهداف"
D.TR["Players"]="اللاعبون"
D.TR["Selected"]="المحدد"
D.TR["Search player"]="بحث عن لاعب"
D.TR["No other players"]="لا يوجد لاعبون آخرون"
D.TR["Actions"]="الإجراءات"
D.TR["Copy name"]="نسخ الاسم"
D.TR["Copy ID"]="نسخ المعرّف"
D.TR["View player"]="مشاهدة اللاعب"
D.TR["Camera follows the selected player"]="الكاميرا تتبع اللاعب المحدد"
D.TR["Sit on head"]="الجلوس فوق الرأس"
D.TR["Stays seated above the player's head"]="يبقى جالسًا فوق رأس اللاعب"
D.TR["Orbit around"]="الدوران حوله"
D.TR["Circles around the selected player"]="يدور حول اللاعب المحدد"
D.TR["Follow behind"]="ملاحقته من الخلف"
D.TR["Sticks right behind the selected player"]="يلتصق خلف اللاعب المحدد"
D.TR["Head height"]="ارتفاع الرأس"
D.TR["Orbit radius"]="نصف قطر الدوران"
D.TR["Orbit speed"]="سرعة الدوران"
D.TR["Highlight player"]="تمييز اللاعب"
D.TR["Glowing outline through walls"]="حدود مضيئة عبر الجدران"
D.TR["Aim at him only"]="التصويب عليه فقط"
D.TR["Aim assist only locks onto the selected player"]="مساعد التصويب يقفل على اللاعب المحدد فقط"
D.TR["Fling"]="فلنق"
D.TR["Intro style"]="نمط المقدمة"
D.TR["ASCII style"]="نمط الأحرف (ASCII)"
D.TR["Replay intro"]="إعادة تشغيل المقدمة"
D.TR["Fast"]="سريع"
D.TR["Numbers"]="أرقام"
D.TR["Classic"]="كلاسيكي"
D.TR["Pose mode"]="نمط الحركة"
D.TR["Anti-snap"]="منع الإرجاع"
D.TR["Detects a server snap-back or freeze and learns a safe speed per map"]="يكشف إرجاع السيرفر أو تجميده ويتعلّم سرعة آمنة لكل خريطة"
D.TR["0 = let anti-snap decide automatically"]="0 = اترك منع الإرجاع يقرّر تلقائياً"
D.TR["Status"]="الحالة"
D.TR["Known safe range"]="النطاق الآمن المعروف"
D.TR["Mark current speed safe"]="تثبيت السرعة الحالية كآمنة"
D.TR["OFF"]="متوقف"
D.TR["MANUAL"]="يدوي"
D.TR["LIMITED"]="محدود"
D.TR["LEARNING"]="قيد التعلّم"
D.TR["OPEN"]="مفتوح"
D.TR["PANIC STOP"]="إيقاف احترازي"
D.TR["Max speed cap"]="حد السرعة الأقصى (0 = تلقائي)"
D.TR["Safe speed (this map)"]="السرعة الآمنة (هذه الخريطة)"
D.TR["Unlimited"]="غير محدودة"
D.TR["Reset learned caps"]="مسح الحدود المتعلَّمة"
D.TR["Auto"]="تلقائي"
D.TR["Game"]="حركة اللعبة"
D.TR["Default"]="الافتراضية"
D.TR["Custom font"]="خط مخصص"
D.TR["Adapter Arabic"]="Adapter Arabic"
D.TR["Jet"]="نفاث"
D.TR["Flight FX"]="مؤثرات الطيران"
D.TR["Wind streaks, glow and shock rings (only you see them)"]="خطوط رياح وتوهج وحلقات صدمة (تراها أنت فقط)"
D.TR["Speed FOV"]="اتساع الرؤية مع السرعة"
D.TR["Camera widens smoothly with speed and boost"]="تتسع الكاميرا بسلاسة مع السرعة والتعزيز"
D.TR["Everyone sees"]="يراها الجميع"
D.TR["Only me"]="أنا فقط"
D.TR["Pose pack"]="حزمة الحركة"
D.TR["Custom pose ID"]="رقم حركة مخصص"
D.TR["Fly trails"]="آثار الطيران"
D.TR["Soft trails from hands and feet"]="آثار ناعمة من اليدين والقدمين"
D.TR["Superhero"]="بطل خارق"
D.TR["Levitation"]="تحليق"
D.TR["Astronaut"]="رائد فضاء"
D.TR["Binary"]="ثنائي"
D.TR["Hex"]="سداسي"
D.TR["Code"]="كود"
D.TR["Tap player to select"]="اضغط على لاعب لاختياره"
D.TR["Tap or click a player in the world to target him"]="اضغط على لاعب في اللعبة لاستهدافه"
D.TR["Nearest"]="الأقرب"
D.TR["Previous"]="السابق"
D.TR["Next"]="التالي"
D.TR["Server finder"]="باحث السيرفرات"
D.TR["Fullest server"]="أكثر سيرفر ممتلئ"
D.TR["Emptiest server"]="أقل سيرفر لاعبين"
D.TR["Random server"]="سيرفر عشوائي"
D.TR["Refresh list"]="تحديث القائمة"
D.TR["Server list"]="قائمة السيرفرات"
D.TR["Sort by"]="ترتيب حسب"
D.TR["Fullest"]="الأكثر امتلاء"
D.TR["Emptiest"]="الأقل لاعبين"
D.TR["Join"]="دخول"
D.TR["Free slots to keep"]="أماكن فارغة مطلوبة"
D.TR["Server fill"]="امتلاء السيرفر"
D.TR["Tap Refresh to load servers"]="اضغط تحديث لتحميل السيرفرات"
D.TR["Full intro: 3D ASCII ring then logo. Fast: logo only"]="كاملة: حلقة ASCII ثلاثية الأبعاد ثم الشعار. سريعة: الشعار فقط"
D.TR["Characters used by the intro (you can also tap the ASCII button during the intro)"]="الأحرف المستخدمة في المقدمة (يمكنك أيضًا الضغط على زر ASCII أثناء المقدمة)"
D.TRL={}
for k,v in D.TR do D.TRL[k:lower()]=v end
D.trans=function(o)
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
local k=D.TRL[o.Text:lower()]
if k then
o:SetAttribute("EN",o.Text)
if D.lang=="ar" then o.Text=k end
end
if o:IsA("TextBox") then
local pk=D.TRL[o.PlaceholderText:lower()]
if pk then
o:SetAttribute("ENP",o.PlaceholderText)
if D.lang=="ar" then o.PlaceholderText=pk end
end
end
end
end
local fB={}
local function Q(c) table.insert(fB,c) return c end
local function aB(fn,...)
if not fn then return end
local ok,err=pcall(fn,...)
if not ok then
warn("[RSB] "..tostring(err))
if D.onErr then pcall(D.onErr,tostring(err)) end
end
end
local cH={}
local function J(fn)
aB(fn,j.Accent)
table.insert(cH,fn)
end
local function eX(c)
j.Accent=c
for _,fn in cH do aB(fn,c) end
end
local function tw(cR,time,dq,style,dl)
local t=D.reduceMotion and math.min(time,0.08) or time
local fz=TweenService:Create(cR,TweenInfo.new(t,style or Enum.EasingStyle.Quint,dl or Enum.EasingDirection.Out),dq)
fz:Play()
return fz
end
local zA={BT="BackgroundTransparency",BC="BackgroundColor3",AP="AnchorPoint",TC="TextColor3"}
local function z(gs,dq)
local aU=Instance.new(gs)
if aU:IsA("GuiObject") then aU.BorderSizePixel=0 end
for k,v in dq do
if k~="Parent" then aU[zA[k] or k]=v end
end
aU.Parent=dq.Parent
if D.trans then D.trans(aU) end
return aU
end
local function C(G,r)
return z("UICorner",{CornerRadius=UD(0,r),Parent=G})
end
local function stroke(G,L,bM,gx)
return z("UIStroke",{
Color=L,Transparency=bM,Thickness=gx or 1,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=G,
})
end
local function R(G,c0,c1,gX)
return z("UIGradient",{Color=ColorSequence.new(c0,c1),Rotation=gX or 90,Parent=G})
end
local function P(G,fr,size,L,font,gu)
return z("TextLabel",{
BT=1,Text=fr,TextSize=size or 14,
TC=L or j.Text,Font=font or et,
TextXAlignment=gu or Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,Parent=G,
})
end
local function aj(G,size,aQ,radius,bM)
local f=z("Frame",{
Size=size,Position=aQ or UN(),BC=j.Glass,
BT=(bM or 0.5)*0.4,Parent=G,
})
C(f,radius or 14)
local rim=stroke(f,j.White,0.55,1)
z("UIGradient",{Transparency=NumberSequence.new({NK(0,0),NK(0.45,0.7),NK(1,0.35)}),Rotation=55,Parent=rim})
R(f,M(255,255,255),M(190,190,200),90)
local gM=z("Frame",{Name="EdgeLight",Size=UN(1,-24,0,1),Position=UO(12,1),BC=j.White,BT=0.6,Parent=f})
z("UIGradient",{
Transparency=NumberSequence.new({NK(0,1),NK(0.5,0),NK(1,1)}),
Parent=gM,
})
return f
end
local dU={}
dU.M1,dU.TH,dU.MM,dU.EB,dU.XL,dU.XC,dU.XR=Enum.UserInputType.MouseButton1,Enum.UserInputType.Touch,Enum.UserInputType.MouseMovement,Enum.EasingStyle.Back,Enum.TextXAlignment.Left,Enum.TextXAlignment.Center,Enum.TextXAlignment.Right
dU.LI={WalkSpeed="walk",JumpPower="jump",["Field of view"]="camera",["Infinite jump"]="inf",Fly="fly",["Fly speed"]="speed",["Auto teleport"]="tp",["Auto target"]="aim",Interval="clock",["Follow target"]="follow",["Follow distance"]="ruler",["TP button"]="tp",["Button action"]="tap",["Button size"]="scale",["Blink distance"]="ruler",["Tap to teleport"]="tap",["Arrive position"]="pin",["Find player"]="search",["Auto kill"]="kill",Target="aim",Kills="kill",Priority="sliders",["Search range"]="radar",["Skip teammates"]="team",["Include NPCs"]="robot",["Wall check"]="wall",["Attack range"]="ruler",["Attack rate"]="stopwatch",["Face target"]="aim",["Auto equip tool"]="bag",["Touch hits"]="tap",["Hit all in range"]="aoe",Movement="walk",["Stick distance"]="ruler",["Aim assist"]="aim",Mode="sliders",["Aim part"]="part",["FOV radius"]="fov",Strength="strength",Smoothing="smooth",["Max distance"]="ruler",["Team check"]="team",["Sticky target"]="lock",["Show FOV circle"]="circle",["Show target marker"]="pin",["Show AIM button"]="button",["Debug text"]="code",["Enable ESP"]="esp",Boxes="box",Tracers="tracer",["Highlight (chams)"]="chams",Names="tag",["Health bar"]="heart",Distance="ruler",["Visibility colours"]="colors",["Team colours"]="team",NPCs="robot",["Show teammates"]="team",["Tracer origin"]="origin",["ESP distance"]="ruler",["Accent colour"]="colors",Font="text",["Window size"]="scale",Notifications="bell",["Notification length"]="clock",["Reduce motion"]="wind",["Background blur"]="blur",["Toggle key"]="key",["Intro animation"]="play",Language="text",["Fly mode"]="sliders",["Fly smoothing"]="smooth",["Fly tilt"]="tilt",["Fly panel"]="panel",["Fly animation"]="anim",["Fly hotkeys"]="key",["Anti-AFK"]="lock",["FPS boost"]="fps",["FPS cap"]="stopwatch",Fullbright="camera",["No fog"]="wind",["Time of day"]="clock",Noclip="walk",Gravity="jump",Spectate="esp",["Waypoint name"]="pin",["Online icons"]="code"}
dU.LI["Corner boxes"]="box"
dU.LI["Skeleton"]="part"
dU.LI["Head dot"]="fov"
dU.LI["Off-screen arrows"]="radar"
dU.LI["Health number"]="heart"
dU.LI["Held tool"]="bag"
dU.LI["Stability"]="smooth"
dU.LI["Yield to my input"]="tap"
dU.LI["Deadzone"]="circle"
dU.LI["Engage time"]="clock"
dU.LI["Magnetism"]="strength"
dU.LI["Priority"]="sliders"
dU.LI["Prediction (lead)"]="aim"
dU.LI["Intro style"]="anim"
dU.LI["ASCII style"]="code"
dU.LI["Tap player to select"]="aim"
dU.LI["Free slots to keep"]="team"
dU.LI["Sort by"]="sliders"
dU.LI["Projectile speed"]="speed"
dU.IS,dU.TS,dU.RS=UserInputService,TweenService,RunService
dU.e1,dU.e2,dU.e3,dU.e4,dU.e5=Enum.SortOrder.LayoutOrder,Enum.ZIndexBehavior.Sibling,Enum.AutomaticSize.Y,Enum.RaycastFilterType.Exclude,Enum.EasingStyle.Quad
dU.tp,dU.tl=3,"INITIALIZING"
dU.P=function(p,l)
if dU.ig then
dU.tp=mx(dU.tp,p)
dU.tl=l
task.wait()
end
end
dU.intro=function(opts)
opts=opts or {}
local preview=opts.preview==true
local COLS,ROWS,CW=96,25,0.57
local cam=ck()
local scr=cam and cam.ViewportSize or V2(800,600)
if scr.X<50 or scr.Y<50 then scr=V2(800,600) end
local touch=dU.IS.TouchEnabled
local isAr=D.lang=="ar"
local function T(en,ar) return isAr and ar or en end
local fancy=not D.reduceMotion
local fastStyle=(O.introStyle=="Fast")
local useTorus=fancy and not fastStyle
-- [NEW] size is limited by width AND height, so it also fits phones / short screens
local ts=mc(math.min(mf(scr.X*0.94/((COLS+2)*0.6)),mf((scr.Y*0.84-70)/((ROWS+2)*1.05))),4,18)
local rowH=ts*1.05
local pw,ph=(COLS+2)*ts*0.6,(ROWS+2)*rowH
local gap=10
local bw=pw
local sm=mc(mf(ts*1.3),9,14)
local bh=sm*4.8+22
local px=(scr.X-pw)/2
local py=(scr.Y-(ph+gap+bh))/2
local bx=px
local by=py+ph+gap
local function hash(r,c)
local n=math.sin(r*127.1+c*311.7)*43758.5453
return n-mf(n)
end
-- [NEW] switchable ASCII character sets (ordered dark -> bright)
local SETS={
{n="Classic",r={".",":","-","=","+","*","#","%","$","@"}},
{n="Numbers",r={"1","7","4","2","5","3","9","6","8","0"}},
{n="Binary",r={"1","1","1","1","0","1","0","0","0","0"}},
{n="Hex",r={"1","7","4","A","C","3","9","B","8","0"}},
{n="Code",r={"/","|","(",")","{","}","[","]","#","@"}},
}
local setIdx=1
for i=1,#SETS do if SETS[i].n==O.introAscii then setIdx=i end end
local RAMP=SETS[setIdx].r
local SW=0.10
local segs={}
local function addChain(pts,ox)
for i=1,#pts-1 do
local p,q=pts[i],pts[i+1]
local dx,dy=q[1]-p[1],q[2]-p[2]
segs[#segs+1]={p[1]+ox,p[2],dx,dy,dx*dx+dy*dy+1e-9}
end
end
local function arcP(cx,cy,rad,a0,a1,n,into)
for i=0,n do
local an=math.rad(a0+(a1-a0)*i/n)
into[#into+1]={cx+rad*math.cos(an),cy+rad*math.sin(an)}
end
return into
end
do
-- R
addChain({{0.13,0.10},{0.13,0.90}},0)
local p={{0.13,0.10},{0.50,0.10}}
arcP(0.50,0.31,0.21,-90,90,14,p)
p[#p+1]={0.13,0.52}
addChain(p,0)
addChain({{0.40,0.52},{0.68,0.90}},0)
-- S
local s={}
arcP(0.36,0.295,0.195,-40,-270,18,s)
arcP(0.36,0.705,0.195,-90,140,18,s)
addChain(s,0.93)
-- B
addChain({{0.13,0.10},{0.13,0.90}},1.74)
local b1={{0.13,0.10},{0.45,0.10}}
arcP(0.45,0.30,0.20,-90,90,14,b1)
b1[#b1+1]={0.13,0.50}
addChain(b1,1.74)
local b2={{0.13,0.50},{0.47,0.50}}
arcP(0.47,0.70,0.20,-90,90,14,b2)
b2[#b2+1]={0.13,0.90}
addChain(b2,1.74)
end
-- logo is fitted + centred automatically (bigger, perfectly centred)
local umin,umax=1e9,-1e9
for _,sg in ipairs(segs) do
local u1,u2=sg[1],sg[1]+sg[3]
if u1<umin then umin=u1 end
if u2<umin then umin=u2 end
if u1>umax then umax=u1 end
if u2>umax then umax=u2 end
end
umin=umin-SW
umax=umax+SW
local KX=(COLS-14)/(umax-umin)
local KY=ROWS-5
local offC=COLS/2-(umin+umax)/2*KX
local offR=ROWS/2-0.5*KY
local LX,LY,LZ=-0.5,-0.6,0.62
do
local l=math.sqrt(LX*LX+LY*LY+LZ*LZ)
LX,LY,LZ=LX/l,LY/l,LZ/l
end
local function sdf(u,v)
if u<-0.4 or u>3.2 or v<-0.3 or v>1.3 then return 1 end
local best=1e9
for i=1,#segs do
local s=segs[i]
local ax,ay=s[1],s[2]
local t=((u-ax)*s[3]+(v-ay)*s[4])/s[5]
if t<0 then t=0 elseif t>1 then t=1 end
local ex,ey=u-ax-t*s[3],v-ay-t*s[4]
local d2=ex*ex+ey*ey
if d2<best then best=d2 end
end
return math.sqrt(best)-SW
end
-- grid cell = {ri = index in ramp, lv = colour level, h = noise, st = reveal time}
local BAYER={{0,8,2,10},{12,4,14,6},{3,11,1,9},{15,7,13,5}}
local grid={}
for r=1,ROWS do
grid[r]={}
for c=1,COLS do
local u=(c-0.5-offC)/KX
local v=(r-0.5-offR)/KY
local h=hash(r,c)
local d=sdf(u,v)
local b,kind=0,0
if d<0.012 then
local depth=mc(-d/SW,0,1)
local e=0.012
local gx=sdf(u+e,v)-sdf(u-e,v)
local gy=sdf(u,v+e)-sdf(u,v-e)
local gl=math.sqrt(gx*gx+gy*gy)+1e-6
gx,gy=gx/gl,gy/gl
local k=1.3*(1-depth)^1.4
local nl=math.sqrt(k*k*(gx*gx+gy*gy)+1)
local I=mc((gx*k*LX+gy*k*LY+LZ)/nl,0,1)
b=0.3+0.7*I
kind=1
else
for kk=1,5 do
if sdf(u-kk/KX,v-kk*0.6/KY)<0 then
b=0.8-kk*0.1
kind=3
break
end
end
end
-- ordered (Bayer) dithering: clean halftone instead of random speckles
local bb=0
if b>0 then bb=b+(BAYER[(r-1)%4+1][(c-1)%4+1]/16-0.47)*0.05 end
local ri,lv=1,0
if kind==3 then
lv=7+mc(mf(bb*4),0,2)
ri=mc(mf(bb*10)+1,1,10)
elseif bb>=0.035 then
lv=mc(mf(bb*6)+1,1,6)
ri=mc(mf(bb*10)+1,1,10)
end
grid[r][c]={ri=ri,lv=lv,h=h,st=(r/ROWS)*0.72+h*0.18}
end
end
-- [NEW] real-time 3D ASCII torus (rotating, z-buffered, lit)
local tbL,tbZ={},{}
local cpT,spT={},{}
do
local n=0
for ph2=0,6.2832,0.07 do
n+=1
cpT[n],spT[n]=math.cos(ph2),math.sin(ph2)
end
end
local function torus(t)
for k=1,ROWS*COLS do tbL[k]=0 tbZ[k]=0 end
local A,B=t*1.15+0.5,t*0.72
local sA,cA,sB,cB=math.sin(A),math.cos(A),math.sin(B),math.cos(B)
local K2=5
local K1=ROWS*0.70
local ax=K1/CW
local hc,hr=COLS/2+0.5,ROWS/2+0.5
for th=0,6.2832,0.1 do
local ct,st=math.cos(th),math.sin(th)
local cx=2+ct
local cy=st
for i=1,#cpT do
local cp,sp=cpT[i],spT[i]
local x=cx*(cB*cp+sA*sB*sp)-cy*cA*sB
local y=cx*(sB*cp-sA*cB*sp)+cy*cA*cB
local zz=K2+cA*cx*sp+cy*sA
local ooz=1/zz
local xp=mf(hc+ax*ooz*x)
local yp=mf(hr-K1*ooz*y)
if xp>=1 and xp<=COLS and yp>=1 and yp<=ROWS then
local Lm=cp*ct*sB-cA*ct*sp-sA*st+cB*(cA*st-ct*sA*sp)
if Lm>0 then
local k=(yp-1)*COLS+xp
if ooz>tbZ[k] then
tbZ[k]=ooz
tbL[k]=mc(Lm/1.41,0.02,1)
end
end
end
end
end
end
local A=j.Accent
local ah=A:ToHSV()
local EC=Color3.fromHSV((ah+0.5)%1,0.55,1)
local function hex(c)
return string.format("#%02X%02X%02X",mf(c.R*255+0.5),mf(c.G*255+0.5),mf(c.B*255+0.5))
end
local tags={}
local mul={0.2,0.34,0.52,0.74,1}
for i=1,5 do tags[i]='<font color="'..hex(A:Lerp(j.Black,1-mul[i]))..'">' end
tags[6]='<font color="'..hex(A:Lerp(j.White,0.5))..'">'
tags[7]='<font color="'..hex(EC:Lerp(j.Black,0.62))..'">'
tags[8]='<font color="'..hex(EC:Lerp(j.Black,0.42))..'">'
tags[9]='<font color="'..hex(EC:Lerp(j.Black,0.2))..'">'
tags[10]='<font color="'..hex(j.White:Lerp(EC,0.15))..'">'
tags[11]='<font color="'..hex(A:Lerp(j.White,0.85))..'">'
local ig=z("ScreenGui",{Name="RSB_Intro",ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=dU.e2,DisplayOrder=1000,Parent=dY()})
dU.ig=ig
D.intro=true
local ly=z("Frame",{Name="Intro",Size=US(1,1),BC=M(6,6,9),BT=1,ZIndex=200,Active=true,Parent=ig})
tw(ly,0.35,{BackgroundTransparency=0.06})
local fx=z("CanvasGroup",{Name="FX",Size=US(1,1),BT=1,GroupTransparency=1,ZIndex=201,Parent=ly})
tw(fx,0.7,{GroupTransparency=0})
local flash=z("Frame",{Name="Flash",Size=US(1,1),BC=j.White,BT=1,ZIndex=230,Parent=ly})
local rs=mc(mf(scr.Y/27),9,13)
local nR=mf(scr.Y/(rs*1.2))+2
local nC=0
local colW=(nC>0) and (scr.X/nC) or 1
local rtag={
'<font color="#FFFFFF">',
'<font color="'..hex(A:Lerp(j.White,0.55))..'">',
'<font color="'..hex(A)..'">',
'<font color="'..hex(A:Lerp(j.Black,0.45))..'">',
'<font color="'..hex(A:Lerp(j.Black,0.75))..'">',
}
local rain={}
for c=1,nC do
local cx=(c-0.5)*colW
local lb=z("TextLabel",{
Position=UO((c-1)*colW,0),Size=UO(colW,scr.Y),BT=1,Text="",RichText=true,Font=FONT_M,TextSize=rs,TC=j.White,
TextXAlignment=dU.XC,TextYAlignment=Enum.TextYAlignment.Top,
TextTransparency=(cx>px-12 and cx<px+pw+12) and 0.92 or 0.7,ZIndex=201,Parent=fx,
})
rain[c]={lb=lb,hp=-math.random()*nR*1.5,sp=5+math.random()*9,tl=6+math.random(0,10)}
end
local scan=z("Frame",{Name="Scan",Size=UO(scr.X,2),BC=A,BT=0.6,ZIndex=202,Parent=fx})
local shutter=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(0,3),BC=j.White,BT=1,ZIndex=236,Parent=ly})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,1),NK(0.5,0),NK(1,1)}),Parent=scan})
-- cinematic vignette
for _,v in ipairs({
{UO(0,0),UN(1,0,0.24,0),90},
{UN(0,0,0.76,0),UN(1,0,0.24,0),270},
{UO(0,0),UN(0.18,0,1,0),0},
{UN(0.82,0,0,0),UN(0.18,0,1,0),180},
}) do
local vf=z("Frame",{Position=v[1],Size=v[2],BC=j.Black,ZIndex=200,Parent=fx})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,0.2),NK(1,1)}),Rotation=v[3],Parent=vf})
end
local brs={}
local function bracket(x,y,sx,sy)
local hb=z("Frame",{Position=UO(sx>0 and x or x-30,sy>0 and y or y-2),Size=UO(fancy and 6 or 30,2),BC=A,Parent=fx})
local vb=z("Frame",{Position=UO(sx>0 and x or x-2,sy>0 and y or y-30),Size=UO(2,fancy and 6 or 30),BC=A,Parent=fx})
if fancy then
tw(hb,0.3,{Size=UO(30,2)},dU.EB)
tw(vb,0.3,{Size=UO(2,30)},dU.EB)
end
brs[#brs+1]=hb
brs[#brs+1]=vb
end
bracket(14,14,1,1)
bracket(scr.X-14,14,-1,1)
bracket(14,scr.Y-14,1,-1)
bracket(scr.X-14,scr.Y-14,-1,-1)
-- [v0.19] opening signal-lock: a brief chromatic-fringe flicker across the screen, like a display
-- snapping on, before the scene settles into the clean boot sequence
if fancy then
for i=1,3 do
local gy=math.random(40,mf(scr.Y-40))
local gcol=(i%2==0) and j.White:Lerp(Color3.fromRGB(255,80,80),0.5) or j.White:Lerp(Color3.fromRGB(80,220,255),0.5)
local gl=z("Frame",{Position=UO(0,gy),Size=UO(scr.X,math.random(1,3)),BC=gcol,BT=1,ZIndex=234,Parent=ly})
task.spawn(function()
for _=1,3 do
tw(gl,0.03,{BackgroundTransparency=0.35})
task.wait(0.03)
tw(gl,0.05,{BackgroundTransparency=1})
task.wait(0.05+math.random()*0.05)
end
gl:Destroy()
end)
end
end
-- [v0.19] a few dust motes drift up through the scene for depth; purely ambient, loops forever
if fancy then
for i=1,9 do
local mx0=math.random(0,mf(scr.X))
local mt=z("Frame",{Position=UO(mx0,scr.Y+math.random(10,60)),Size=UO(2,2),BC=j.White,BT=0.75,ZIndex=199,Parent=fx})
C(mt,1)
local dur=9+math.random()*7
dU.TS:Create(mt,TweenInfo.new(dur,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1),{Position=UO(mx0+math.random(-40,40),-20)}):Play()
dU.TS:Create(mt,TweenInfo.new(dur*0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.95}):Play()
end
end
-- [v0.19] radar-sweep arc behind the torus while it resolves into the logo
local sweep
if useTorus then
local scx,scy=px+pw/2,py+ph/2
local slen=math.sqrt(pw*pw+ph*ph)/2+16
sweep=z("Frame",{AnchorPoint=V2(0,0.5),Position=UO(scx,scy),Size=UO(slen,2),BC=A,BT=0.4,ZIndex=199,Parent=fx})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,0),NK(1,1)}),Parent=sweep})
end
local function tel(x,y,ax,txt)
return z("TextLabel",{
Position=UO(x,y),Size=UO(scr.X*0.4,14),AP=V2(ax,0),BT=1,Text=txt,RichText=false,Font=FONT_M,TextSize=11,TC=j.Sub,
TextXAlignment=(ax==0) and dU.XL or dU.XR,ZIndex=203,Parent=fx,
})
end
tel(26,24,0,"[ SYS ONLINE ]  [ "..(touch and "MOBILE" or "DESKTOP").." ]")
local telTR=tel(scr.X-26,24,1,"[ T+0.00s ]")
tel(26,scr.Y-30,0,"[ PLACE "..tostring(game.PlaceId).." ]  [ BUILD "..cq.." ]")
local telBR=tel(scr.X-26,scr.Y-30,1,"[ FPS 060  PING 000ms ]")
-- tap anywhere = skip (only a click, never blocks the game underneath for long)
local skip=z("TextButton",{Size=US(1,1),BT=1,Text="",AutoButtonColor=false,ZIndex=240,Parent=ly})
local pt=z("Frame",{Position=UO(px,py),Size=UO(pw+8,ph),BT=1,ZIndex=202,Parent=ly})
local edgeT='<font color="'..hex(A:Lerp(j.Black,0.55))..'">'
local wT='<font color="'..hex(j.White)..'">'
local function framed(l,r)
local fillN=math.max(COLS-#l-#r-10,2)
return edgeT..'+-[ </font>'..wT..l..'</font>'..edgeT..' ]'..string.rep("-",fillN)..'[ </font>'..wT..r..'</font>'..edgeT..' ]-+</font>'
end
local rows={}
for r=1,ROWS do
rows[r]=z("TextLabel",{
Position=UO(0,r*rowH),Size=UO(pw+8,rowH),BT=1,Text="",RichText=true,
Font=FONT_M,TextSize=ts,TC=j.White,TextXAlignment=dU.XC,
TextYAlignment=Enum.TextYAlignment.Center,ZIndex=203,Parent=pt,
})
end
local function mkEdge(y,txt)
local l=z("TextLabel",{
Position=UO(0,y),Size=UO(pw+8,rowH),BT=1,Text=txt,RichText=true,
Font=FONT_M,TextSize=ts,TC=j.White,TextXAlignment=dU.XC,TextTransparency=1,
TextYAlignment=Enum.TextYAlignment.Center,ZIndex=203,Parent=pt,
})
task.delay(0.12,function() if l.Parent then tw(l,0.5,{TextTransparency=0}) end end)
return l
end
local topL=mkEdge(0,framed("RSB // SECURE BOOT","V"..cq))
local botL=mkEdge((ROWS+1)*rowH,framed("BUILD "..cq,"3D ASCII ENGINE"))
local block=z("Frame",{Position=UO(bx,by),Size=UO(bw,bh),BT=1,ZIndex=202,Parent=ly})
local function mk(y,h,size,font)
return z("TextLabel",{
Position=UO(0,y),Size=UO(bw,h),BT=1,Text="",RichText=true,Font=font,TextSize=size,
TC=j.White,TextXAlignment=dU.XC,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=203,Parent=block,
})
end
local l3=mk(0,sm*1.6,sm,FONT_M)
local l4=mk(sm*1.6+8,sm*1.6,sm,FONT_M)
local l5=mk((sm*1.6+8)*2,sm*1.6,sm-1,FONT_M)
local dimB='<font color="'..hex(j.Sub:Lerp(j.Black,0.4))..'">'
local accB='<font color="'..hex(A)..'">'
local barN=mc(mf(bw/(sm*0.6))-24,16,56)
local spinC={"|","/","-","\\"}
for _,l in {l3,l4,l5} do
l.TextTransparency=1
task.delay(0.35,function() if ly.Parent then tw(l,0.4,{TextTransparency=0}) end end)
end
local sideRoom=(scr.X-pw)/2
local sideMode=(scr.X>scr.Y) and sideRoom>=190
local hintY=scr.Y-50
local hint=z("TextLabel",{
Position=UO(scr.X/2,hintY),Size=UO(scr.X*0.9,14),AP=V2(0.5,0),BT=1,Text="",RichText=false,Font=FONT_M,TextSize=11,
TC=j.Sub,TextXAlignment=dU.XC,ZIndex=203,Parent=fx,
})
-- [NEW] boot log (left side, only when there is room)
local logL
if sideMode and sideRoom>=190 then
logL=z("TextLabel",{
Position=UO(26,scr.Y-54-7*13-8),Size=UO(sideRoom-40,7*13),BT=1,Text="",RichText=true,Font=FONT_M,TextSize=10,
TC=j.Sub,TextXAlignment=dU.XL,TextYAlignment=Enum.TextYAlignment.Bottom,ZIndex=203,Parent=fx,
})
end
local logs,prevTl={},nil
local function updLog()
if dU.tl~=prevTl then
if prevTl then
logs[#logs+1]='<font color="'..hex(j.Good)..'">[ OK ]</font> '..tostring(prevTl):gsub("[<>&]","")
if #logs>7 then table.remove(logs,1) end
end
prevTl=dU.tl
if logL then logL.Text=table.concat(logs,"\n") end
end
end
local function hexTick(t)
local n=mc(mf(bw/((sm-1)*0.6)/5)-1,4,24)
local parts={}
for i=1,n do
local v=(math.sin(i*12.9898+mf(t*14)*78.233)*43758.5453)%1
parts[i]=string.format("%04X",mf(v*65535))
end
l5.Text=dimB..table.concat(parts," ")..'</font>'
end
local DEC=fancy and (fastStyle and 0.8 or 1.7) or 0.45
local T0=useTorus and 1.6 or 0
local EXD=D.reduceMotion and 0.3 or 0.8
local HOLD=T0+DEC+(D.reduceMotion and 0.2 or 0.7)
local WATCHDOG=25
local shown,lr=0,os.clock()
if preview then shown=100 end
local ex,sk,fin=false,false,false
local tGrant=nil
local tEx=0
local conn
local conns={}
local function finish()
if fin then return end
fin=true
if conn then pcall(function() conn:Disconnect() end) end
for _,c in conns do pcall(function() c:Disconnect() end) end
pcall(function() ig:Destroy() end)
if dU.ig==ig then dU.ig=nil end
D.intro=false
if not preview then aB(dU.boot) end
end
local function doSkip()
if sk then return end
sk=true
end
skip.Activated:Connect(doSkip)
conns[#conns+1]=Q(dU.IS.InputBegan:Connect(function(i,gp)
local k=i.KeyCode
if k==Enum.KeyCode.Space or k==Enum.KeyCode.Return or k==Enum.KeyCode.KeypadEnter or k==Enum.KeyCode.Escape or k==Enum.KeyCode.ButtonA then
doSkip()
end
end))
local lastHint=nil
local function stat(t,now)
shown=shown+(dU.tp-shown)*math.min(1,(now-lr)*6)
lr=now
local pct=mf(shown+0.5)
local cur=(mf(t*3)%2==0) and "_" or " "
if tGrant then
l3.Text='<font color="'..hex(j.Good)..'">[ OK ]</font> '..wT..T("ACCESS GRANTED","تم السماح بالدخول")..'</font>'
else
local stg=mc(#logs+1,1,8)
l3.Text=dimB..string.format("[%02d/08]",stg)..'</font> <font color="'..hex(EC)..'">&gt;</font> <font color="'..hex(j.Text)..'">'..tostring(dU.tl):gsub("[<>&]","")..'</font>'..cur
end
local bp=mc(shown/100,0,1)
local nf=mc(mf(bp*barN+0.5),0,barN)
local head=(nf>0 and nf<barN) and ">" or ""
local body=string.rep("=",math.max(nf-(head~="" and 1 or 0),0))
l4.Text=dimB..'[</font>'..accB..body..'</font>'..wT..head..'</font>'..dimB..string.rep(".",barN-nf)..']</font>  '..wT..string.format("%03d",pct)..'%</font> '..dimB..spinC[mf(t*8)%4+1]..'</font>'
local ready=dU.rd==true
local h
if sk and not ready then
h=T("FINISHING LOAD "..pct.."%","جارٍ إنهاء التحميل "..pct.."%")
elseif ready then
h=T("TAP ANYWHERE TO ENTER","اضغط في أي مكان للدخول")
else
h=T("TAP ANYWHERE TO SKIP","اضغط في أي مكان للتخطي")
end
if h~=lastHint then lastHint=h hint.Text=h end
updLog()
end
local fpsS=60
local lastFx=os.clock()
local telT,fpsH,pingV,pingT=0,{},0,0
local rev=false
local function fxTick(t,now)
local d2=mc(now-lastFx,0,0.2)
lastFx=now
if nC>0 then
for c=1,nC do
local d=rain[c]
d.hp+=d2*d.sp
if d.hp-d.tl>nR then
d.hp=-math.random(0,10)
d.sp=5+math.random()*9
d.tl=6+math.random(0,10)
end
local head=mf(d.hp)
local parts={}
for r=1,nR do
local dist=head-r
local lvl
if dist==0 then lvl=1
elseif dist<0 or dist>=d.tl then lvl=nil
elseif dist<=2 then lvl=2
elseif dist<d.tl*0.4 then lvl=3
elseif dist<d.tl*0.75 then lvl=4
else lvl=5 end
parts[r]=lvl and (rtag[lvl]..RAMP[math.random(1,10)]..'</font>') or " "
end
d.lb.Text=table.concat(parts,"\n")
end
end
scan.Position=UO(0,((t*0.28)%1)*scr.Y)
local pulse=0.2+0.3*(0.5+0.5*math.sin(t*3))
for _,b in brs do b.BackgroundTransparency=pulse end
if sweep then
sweep.Rotation=(t*85)%360
local rp2=mc((t-T0)/DEC,0,1)
sweep.BackgroundTransparency=0.4+0.6*rp2
if rp2>=1 then sweep.Parent=nil end
end
telT+=d2
if telT>=0.1 then
telT=0
telTR.Text=string.format("[ T+%.2fs ]",t)
fpsH[#fpsH+1]=fpsS
if #fpsH>18 then table.remove(fpsH,1) end
pingT+=0.1
if pingT>=0.5 then
pingT=0
pcall(function() pingV=mf(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()+0.5) end)
end
local spk=""
for _,fv in ipairs(fpsH) do
local ix=mc(mf(fv/120*9)+1,1,10)
spk=spk..(".:-=+*#%@"):sub(ix,ix)
end
telBR.Text=string.format("[ FPS %03d  PING %03dms ]  %s",mf(fpsS+0.5),mc(pingV,0,999),spk)
hexTick(t)
end
end
local fl,last={},{}
local function render(t,now)
local rp=ex and 2 or (t-T0)/DEC
if not rev and not ex and rp>=1 then
rev=true
flash.BackgroundTransparency=0.8
tw(flash,0.45,{BackgroundTransparency=1})
end
local ep=ex and (now-tEx)/EXD or 0
if rev and not ex then
for _=1,7 do
fl[math.random(1,ROWS)*128+math.random(1,COLS)]=now+0.12
end
end
local showTorus=useTorus and rp<0.95
if showTorus then torus(t) end
local shx=((t-T0-DEC)*34)%150-35
for r=1,ROWS do
local row=grid[r]
local ps,open,cur={edgeT,"|","</font>"},false,-1
for c=1,COLS do
local g=row[c]
local ch,lv=" ",0
local glv=g.lv
local L=0
if showTorus then
L=tbL[(r-1)*COLS+c] or 0
if t<0.6 and g.h>t/0.6 then L=0 end
end
if rp<g.st-0.1 then
if L>0 then
lv=mc(mf(L*6)+1,1,6)
ch=RAMP[mc(mf(L*10)+1,1,10)]
end
elseif rp<g.st then
if glv>0 or L>0 then ch,lv=RAMP[math.random(1,10)],11 end
elseif glv>0 then
ch=RAMP[g.ri]
if glv<=6 then
lv=glv
local w=math.sin(c*0.22-r*0.16-t*2.6)
if w>0.82 then lv=math.min(6,lv+2) elseif w>0.6 then lv=math.min(6,lv+1) end
if rev then
local d=math.abs(c*0.55+r-shx)
if d<1.6 then lv=6 elseif d<4 then lv=math.min(6,lv+2) end
end
else
lv=mc(glv+((math.sin(t*4)>0) and 0 or -1),7,9)
end
if (fl[r*128+c] or 0)>now then ch=RAMP[math.random(1,10)] end
if ex then
local es=(1-r/ROWS)*0.6+g.h*0.15
if ep>=es+0.15 then
ch,lv=" ",0
elseif ep>=es then
ch,lv=RAMP[math.random(1,10)],11
end
end
end
if lv~=cur then
if open then ps[#ps+1]="</font>" open=false end
if lv>0 then ps[#ps+1]=tags[lv] open=true end
cur=lv
end
ps[#ps+1]=ch
end
if open then ps[#ps+1]="</font>" end
ps[#ps+1]=edgeT ps[#ps+1]="|" ps[#ps+1]="</font>"
local str=table.concat(ps)
if str~=last[r] then
last[r]=str
rows[r].Text=str
end
end
stat(t,now)
fxTick(t,now)
end
local t0=os.clock()
local ac=1
conn=dU.RS.RenderStepped:Connect(function(dt)
if fin then return end
-- if the intro GUI gets destroyed from outside, never leave the hub hidden forever
if not ly.Parent then finish() return end
local now=os.clock()
local t=now-t0
ac+=dt
fpsS+=(1/mx(dt,0.001)-fpsS)*0.08
local step=((not ex) and t>T0+DEC+0.25) and 0.08 or 0.033
if ac<step then return end
ac=0
if fancy and not ex and math.random()<0.03 then
pt.Position=UO(px+math.random(-3,3),py+math.random(-1,1))
elseif pt.Position.X.Offset~=px then
pt.Position=UO(px,py)
end
local wantExit=(dU.rd and shown>99.4 and t>=HOLD) or (sk and dU.rd) or t>WATCHDOG
if wantExit and not tGrant then
tGrant=now
flash.BackgroundTransparency=0.9
tw(flash,0.4,{BackgroundTransparency=1})
if not D.reduceMotion then
tw(shutter,0.5,{Size=UO(scr.X*1.4,3),BackgroundTransparency=0.15},dU.EB)
task.delay(0.24,function() if shutter.Parent then tw(shutter,0.35,{BackgroundTransparency=1}) end end)
end
end
if not ex and tGrant and (now-tGrant>=((sk or t>WATCHDOG) and 0.12 or 0.55)) then
ex=true
tEx=now
for _,l in {l3,l4,l5,hint} do tw(l,0.45,{TextTransparency=1}) end
if logL then tw(logL,0.3,{TextTransparency=1}) end
tw(ly,EXD+0.2,{BackgroundTransparency=1})
tw(fx,EXD,{GroupTransparency=1})
flash.BackgroundTransparency=0.55
tw(flash,0.5,{BackgroundTransparency=1})
tw(topL,0.45,{TextTransparency=1})
tw(botL,0.45,{TextTransparency=1})
for r2=1,ROWS do tw(rows[r2],EXD+0.1,{TextTransparency=1}) end
end
-- [NEW] fail-safe: a render error ends the intro instead of freezing the loading screen
local ok,err=pcall(render,t,now)
if not ok then
warn("[RSB] intro error: "..tostring(err))
finish()
return
end
if ex and now-tEx>=EXD+0.3 then finish() end
end)
Q(conn)
end
dU.replay=function()
if dU.ig or D.intro then return end
dU.rd=true
dU.tp=100
dU.tl="READY"
dU.intro({preview=true})
end
if O.intro~=false then dU.intro() end
local bC
do
local function fO(de)
local ok,res=pcall(function() return game:HttpGet(de) end)
if ok and type(res)=="string" and #res>0 then return res end
ok,res=pcall(function() return game:HttpGetAsync(de) end)
if ok and type(res)=="string" and #res>0 then return res end
local gD=(syn and syn.request) or http_request or request or (http and http.request)
if gD then
ok,res=pcall(gD,{Url=de,Method="GET"})
if ok and type(res)=="table" and type(res.Body)=="string" and #res.Body>0 then return res.Body end
end
return nil
end
dU.P(8,"FETCHING ICON LIBRARY")
local fc="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
local c4=nil
if O.icons~=false then
local gb=false
task.spawn(function()
local f0=fO(fc)
if f0 then
local ok,lib=pcall(function()
local fn=assert(loadstring(f0))
return fn()
end)
if ok and type(lib)=="table" and type(lib.Image)=="function" then
c4=lib
pcall(function() lib.SetIconsType("solar") end)
end
end
gb=true
end)
local t0=os.clock()
while not gb and os.clock()-t0<6 do task.wait(0.05) end
end
dU.P(30,c4 and "ICON LIBRARY READY" or "ICONS OFFLINE - USING FALLBACK")
local gr={
home="🏠",user="👤",aim="🎯",esp="👁️",settings="⚙️",info="ℹ️",search="🔍",
close="×",minus="–",scale="↔️",respawn="🔄",rejoin="🔁",power="🔌",
success="✅",warning="⚠️",error="❌",up="🔼",down="🔽",fps="📈",ping="📶",
speed="⚡",jump="⬆️",camera="📷",fly="✈️",pick="🧲",tilt="📐",panel="🪟",anim="🎬",tp="🚀",pin="📍",heart="❤️",kill="⚔️",
walk="🚶",inf="♾️",clock="⏱️",stopwatch="⏲️",ruler="📏",radar="📡",team="👥",robot="🤖",wall="🧱",
box="⬜",tracer="📐",chams="✨",tag="🏷️",colors="🎨",text="🔤",bell="🔔",wind="🌀",blur="🌫️",
key="⌨️",play="▶️",sliders="🎚️",circle="⭕",button="🔘",code="🐞",lock="🔒",strength="💪",smooth="〰️",
fov="🔭",part="🧍",origin="🏁",follow="🔗",tap="👆",bag="🎒",aoe="💥",shuffle="🔀",undo="↩️",save="💾",tools="🧰",spectate="🎥",
}
local gy={
home="home-2,home-smile",user="user-rounded,user",aim="target",esp="eye,eye-scan",settings="settings,settings-minimalistic",
info="info-circle",search="magnifer,magnifier",close="close-circle",minus="minus-circle",
scale="maximize-square-minimalistic,full-screen",respawn="refresh",rejoin="restart",power="power",
success="check-circle",warning="danger-triangle",error="close-circle",up="arrow-up",down="arrow-down",
fps="chart-2",ping="wi-fi-router",speed="speedometer-max,speedometer-middle,bolt",jump="double-alt-arrow-up",
camera="camera",fly="plain,plain-2,plain-3,lucide:plane,lucide:send,tabler:plane,material-symbols:flight",pick="user-check-rounded,user-check,lucide:user-search",tilt="refresh-circle,restart-circle,lucide:rotate-3d",panel="widget,widget-2,window-frame,lucide:layout-panel-top",anim="magic-stick-3,stars-minimalistic,star-shine,lucide:sparkles",tp="map-arrow-right,rocket-2",pin="map-point",heart="heart-pulse",kill="sword,skull",
walk="walking,walking-round",inf="infinity",clock="clock-circle",stopwatch="stopwatch",ruler="ruler,ruler-angular",
radar="radar-2,radar,scanner",team="users-group-rounded",robot="bot,ghost",wall="layers-minimalistic,layers",
box="box-minimalistic,box",tracer="routing-2,routing",chams="magic-stick-3,magic-stick",tag="tag",
colors="pallete-2,palette",text="text,text-field",bell="bell",wind="wind",blur="blur",key="keyboard",play="play-circle",
sliders="tuning-2,tuning",circle="record-circle",button="cursor,cursor-square",code="code,code-square",lock="lock",
strength="dumbbell-large-minimalistic,bolt",smooth="soundwave",fov="eye-scan,radar-2",part="accessibility,user-id",
origin="flag",follow="link-round,link",tap="cursor-square,cursor",bag="bag-4,bag-3",aoe="bomb-minimalistic,fire",
shuffle="shuffle",undo="undo-left,undo-left-round",save="diskette",tools="case-round-minimalistic,case-minimalistic",spectate="videocamera-record,videocamera",
}
local function c8(key)
local list={}
for b in (gy[key] or ""):gmatch("[^,]+") do
if b:find(":",1,true) then
table.insert(list,b)
else
for _,style in {"bold","linear","broken"} do table.insert(list,"solar:"..b.."-"..style) end
end
end
return list
end
local aL={}
local function dW(root,c)
local function gC(d)
if d:IsA("ImageLabel") or d:IsA("ImageButton") then d.ImageColor3=c
elseif d:IsA("UIGradient") then d.Color=ColorSequence.new(Color3.new(1,1,1)) end
end
gC(root)
for _,d in root:GetDescendants() do gC(d) end
end
local function fg(res)
if typeof(res)=="Instance" then return res end
if type(res)=="table" then
for _,k in {"IconFrame","Frame","Instance","Image","Icon"} do
if typeof(res[k])=="Instance" then return res[k] end
end
end
return nil
end
local function er(root)
local d3=false
local function gz(d)
if d:IsA("ImageLabel") or d:IsA("ImageButton") then
d3=true
return d.Image~=""
end
return false
end
if gz(root) then return true end
for _,d in root:GetDescendants() do
if gz(d) then return true end
end
return not d3
end
local function cm(name,size,L)
local ok,res=pcall(c4.Image,{Icon=name,Colors={L,L},Size=UO(size,size)})
if not ok then return nil end
local root=fg(res)
if not root then return nil end
if not er(root) then root:Destroy() return nil end
return root
end
function bC(G,key,size,L)
size=size or 18
L=L or j.Text
local root
if c4 and aL[key]~=false then
if aL[key] then root=cm(aL[key],size,L) end
if not root then
for _,name in c8(key) do
root=cm(name,size,L)
if root then aL[key]=name break end
end
if not root then aL[key]=false end
end
end
local ed=root~=nil
if ed then
root.Size=UO(size,size)
root.BackgroundTransparency=1
root.AnchorPoint=V2(0.5,0.5)
root.Position=US(0.5,0.5)
root.Parent=G
dW(root,L)
else
root=z("TextLabel",{
Size=UO(size,size),AP=V2(0.5,0.5),Position=US(0.5,0.5),
BT=1,Text=gr[key] or "•",TextSize=mx(size-3,8),TC=L,Font=N,Parent=G,
})
end
local sc=z("UIScale",{Parent=root})
return {
Root=root,Scale=sc,
SetColor=function(c) if ed then dW(root,c) else root.TextColor3=c end end,
}
end
end
local function fV(G,size,L)
local d=z("Frame",{
Size=UO(size,size),AP=V2(0.5,0.5),Position=US(0.5,0.5),
Rotation=45,BC=L or j.White,Parent=G,
})
C(d,mx(2,size//4))
return d
end
local function dc(G,radius,dz)
local dA=fV(G,dz or 14,j.White)
dA.Visible=false
local img=z("ImageLabel",{
Name="Logo",Size=US(1,1),BT=1,Image="",
ScaleType=Enum.ScaleType.Fit,Parent=G,
})
C(img,radius or 10)
task.spawn(function()
local function gS(de)
local ok=false
img.Image=de
pcall(function()
ContentProvider:PreloadAsync({img},function(_,status)
ok=(status==Enum.AssetFetchStatus.Success)
end)
end)
return ok
end
if bo then img.Image=bo return end
for _,id in fd do
for _,gg in {"rbxassetid://%s","rbxthumb://type=Asset&id=%s&w=150&h=150"} do
local de=string.format(gg,id)
if gS(de) then bo=de dU.lg=true return end
end
end
img.Visible=false
dA.Visible=true
G.BackgroundTransparency=0
dU.lg=true
end)
return img
end
local function fQ(G,aQ,L)
local root=z("Frame",{
Size=UO(16,16),AP=V2(0.5,0.5),Position=aQ,BT=1,Parent=G,
})
for _,s in {-1,1} do
local bar=z("Frame",{
Size=UO(9,2),AP=V2(0.5,0.5),Position=UN(0.5,s*3,0.5,0),
Rotation=-s*45,BC=L or j.Sub,Parent=root,
})
C(bar,1)
end
return {Root=root}
end
local function ag()
local c=player.Character
return c and c:FindFirstChildOfClass("Humanoid")
end
local function aJ()
local c=player.Character
return c and c:FindFirstChild("HumanoidRootPart")
end
local bz=dY()
-- [FIX] "RSB_Intro" removed from this list: it was destroying the intro GUI right after it appeared,
-- which stopped the loading sequence and left the whole hub hidden.
for _,gJ in {da,CoreGui,bz} do
pcall(function()
for _,n in {"AuroraGlassHub","RSB_Hub","RSB_Aim","RSB_Overlay","RSB_TP"} do
local o=gJ:FindFirstChild(n)
if o then o:Destroy() end
end
end)
end
local ek=z("ScreenGui",{
Name="RSB_Hub",ResetOnSpawn=false,IgnoreGuiInset=true,
ZIndexBehavior=dU.e2,DisplayOrder=100,Parent=bz,
})
-- [v0.12] optional custom Arabic font (Adapter Arabic Display, or any family): put the .otf/.ttf files in  workspace/RSB/fonts/
D.fontFam={}
D.loadAdapter=function()
if not (isfolder and isfile and writefile and getcustomasset and makefolder and listfiles) then
D.fontErr="this executor has no file/asset functions"
return false
end
pcall(function()
if not isfolder("RSB") then makefolder("RSB") end
if not isfolder("RSB/fonts") then makefolder("RSB/fonts") end
end)
local keys={{"ExtraLight","extralight",200},{"ExtraBold","extrabold",800},{"SemiBold","semibold",600},{"Thin","thin",100},{"Light","light",300},{"Regular","regular",400},{"Medium","medium",500},{"Bold","bold",700},{"Black","black",900}}
local ok,files=pcall(listfiles,"RSB/fonts")
if not ok or type(files)~="table" then
D.fontErr="cannot read workspace/RSB/fonts"
return false
end
local faces,seen={},{}
for _,path in ipairs(files) do
local low=tostring(path):lower()
local ext=low:sub(-4)
if ext==".otf" or ext==".ttf" then
local base=low:gsub("^.*[/\\]",""):gsub("[%s_%-]","")
for _,k in ipairs(keys) do
if base:find(k[2],1,true) then
if not seen[k[3]] then
local ok2,asset=pcall(getcustomasset,path)
if ok2 and asset then
seen[k[3]]=true
faces[#faces+1]={name=k[1],weight=k[3],style="normal",assetId=asset}
end
end
break
end
end
end
end
if #faces==0 then
D.fontErr="put the .otf files in workspace/RSB/fonts"
return false
end
local okw=pcall(writefile,"RSB/fonts/AdapterArabic.json",HttpService:JSONEncode({name="AdapterArabic",faces=faces}))
if not okw then
D.fontErr="cannot write the font family file"
return false
end
local ok3,fam=pcall(getcustomasset,"RSB/fonts/AdapterArabic.json")
if not ok3 or not fam then
D.fontErr="getcustomasset failed"
return false
end
D.fontFam["Adapter Arabic"]=fam
D.fontN=#faces
return true
end
local aE={
Montserrat="Montserrat",Gotham="GothamSSm",["Builder Sans"]="BuilderSans",
Nunito="Nunito",Ubuntu="Ubuntu",Roboto="Roboto",
}
pcall(function() if D.loadAdapter() then aE["Adapter Arabic"]="AdapterArabic" end end)
local ba=aE[O.font] and O.font or ((D.lang=="ar" and aE["Adapter Arabic"]) and "Adapter Arabic" or "Montserrat")
local dh,fontRoots={},{}
local function fJ(eU)
local key=ba..eU.Value
local f=dh[key]
if not f then
f=Font.new(D.fontFam[ba] or ("rbxasset://fonts/families/"..aE[ba]..".json"),eU,Enum.FontStyle.Normal)
dh[key]=f
end
return f
end
local function cI(d)
if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
pcall(function()
local ff=d.FontFace
if not ff.Family:find("RobotoMono",1,true) then d.FontFace=fJ(ff.Weight) end
end)
end
end
local function co(g)
table.insert(fontRoots,g)
for _,d in g:GetDescendants() do cI(d) end
Q(g.DescendantAdded:Connect(cI))
end
local function fT(name)
if name=="Adapter Arabic" and not aE[name] then
if D.loadAdapter() then aE[name]="AdapterArabic" else return false end
end
if not aE[name] then return end
ba=name
for _,g in fontRoots do
for _,d in g:GetDescendants() do cI(d) end
end
end
co(ek)
dU.P(40,"BUILDING INTERFACE")
local am=z("Frame",{
Name="Window",AP=V2(0.5,0.5),Position=US(0.5,0.5),
Size=UO(aW.X,aW.Y),BT=1,Parent=ek,
})
local bI=z("UIScale",{Parent=am})
for i=1,3 do
local e1=i*7
local s=z("Frame",{
Name="Shadow"..i,Position=UO(-e1,-e1+12),
Size=UN(1,e1*2,1,e1*2),BC=j.Black,
BT=0.55+i*0.12,Parent=am,
})
C(s,22+e1)
end
local bG=z("CanvasGroup",{
Name="Body",Size=US(1,1),BT=1,ClipsDescendants=true,Parent=am,
})
C(bG,22)
local bg=z("Frame",{
Name="Bg",Size=US(1,1),BC=j.White,
BT=0.02,Parent=bG,
})
R(bg,M(16,8,6),M(2,1,1),65)
local fh=z("Frame",{Size=US(1,1),BC=j.White,Parent=bg})
z("UIGradient",{
Transparency=NumberSequence.new({NK(0,0.9),NK(0.45,0.97),NK(1,1)}),
Rotation=35,Parent=fh,
})
do
local grads,spots={},{}
for _,e in ipairs({
{"Top",UN(1,0,0.42,0),UO(0,0),90,5.0},
{"Bottom",UN(1,0,0.42,0),UN(0,0,0.58,0),270,6.5},
{"Left",UN(0.34,0,1,0),UO(0,0),0,7.5},
{"Right",UN(0.34,0,1,0),UN(0.66,0,0,0),180,5.8},
}) do
local f=z("Frame",{Name="Glow"..e[1],Size=e[2],Position=e[3],BC=j.White,Parent=bG})
grads[#grads+1]=z("UIGradient",{
Transparency=NumberSequence.new({NK(0,0.3),NK(0.15,0.5),NK(0.35,0.76),NK(0.6,0.93),NK(1,1)}),
Rotation=e[4],Parent=f,
})
dU.TS:Create(f,TweenInfo.new(e[5],Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.16}):Play()
end
for _,o in ipairs({
{UN(0.64,0,0,0),260,8,UO(34,0)},
{UN(0,0,1,0),290,10,UO(26,-16)},
}) do
local box=z("Frame",{AnchorPoint=V2(0.5,0.5),Size=UO(o[2],o[2]),Position=o[1],BT=1,Parent=bG})
for i=1,6 do
local s=1-(i-1)*0.16
local l=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=US(s,s),BT=0.93,Parent=box})
C(l,2000)
spots[#spots+1]=l
end
dU.TS:Create(box,TweenInfo.new(o[3],Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=o[1]+o[4]}):Play()
end
J(function(c)
local hot=c:Lerp(Color3.fromRGB(255,214,120),0.55)
local deep=c:Lerp(j.Black,0.65)
local cs=ColorSequence.new({ColorSequenceKeypoint.new(0,hot),ColorSequenceKeypoint.new(0.45,c),ColorSequenceKeypoint.new(1,deep)})
for _,g in grads do g.Color=cs end
for _,l in spots do l.BackgroundColor3=hot end
end)
end
local sheen=z("Frame",{Size=US(1,1),BC=j.White,Parent=bG})
local shg=z("UIGradient",{
Transparency=NumberSequence.new({NK(0,1),NK(0.4,1),NK(0.5,0.96),NK(0.6,1),NK(1,1)}),
Rotation=20,Offset=V2(-1,0),Parent=sheen,
})
dU.TS:Create(shg,TweenInfo.new(5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,false,4),{Offset=V2(1,0)}):Play()
local f6=z("Frame",{Name="Glow",Size=US(1,1),BT=1,Parent=am})
C(f6,22)
do
local wst=stroke(f6,j.White,0.5,1.5)
local wgr=z("UIGradient",{Color=ColorSequence.new(j.White,j.White),Transparency=NumberSequence.new({NK(0,0.15),NK(0.22,0.9),NK(0.5,0.55),NK(0.78,0.9),NK(1,0.15)}),Rotation=0,Parent=wst})
J(function(c) wgr.Color=ColorSequence.new(c:Lerp(j.White,0.6),c) end)
if not D.reduceMotion then
dU.TS:Create(wgr,TweenInfo.new(9,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1),{Rotation=360}):Play()
end
end
local F,Confirm,Unload,bR
local bS,bk
local UI,Live,Bound={},{},{}
local ab=1
local function bl()
local ok,i=pcall(function() return GuiService:GetGuiInset() end)
return (ok and i and i.Y>0) and i.Y or 40
end
local function eo()
local vp=ck().ViewportSize
return vp.X<vp.Y
end
local function cC()
if D.portrait then
return D.maximized and V2(430,660) or V2(360,560)
end
return D.maximized and fe or aW
end
local function dT()
local vp=ck().ViewportSize
local size=cC()
local gd=vp.Y-bl()-12
local gR=math.min(vp.X*0.985/size.X,gd*0.985/size.Y)
return mc(gR,0.3,1.6)*D.userScale
end
local function ap(fI)
local portrait=eo()
if portrait~=D.portrait then
D.portrait=portrait
if dU.responsive then dU.responsive(portrait) end
end
local size=cC()
local target=UO(size.X,D.minimized and 56 or size.Y)
ab=dT()
if bk and not D.dockMoved then bk.Position=UN(0.5,0,0,bl()+8) end
if not D.dragged then am.Position=UN(0.5,0,0.5,bl()/2) end
if bS then bS.Scale=mc(ab,0.7,1) end
if not D.open then am.Size=target return end
if fI then
tw(am,0.35,{Size=target})
tw(bI,0.3,{Scale=ab})
else
am.Size=target
bI.Scale=ab
end
end
Q(ek:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() ap(true) end))
local function Button3D(G,o)
local aG=o.Variant or "glass"
local radius=o.Radius or 12
local root=z("Frame",{
Name=o.Name or "Button3D",Size=o.Size or UN(1,0,0,46),Position=o.Position or UN(),
AP=o.AnchorPoint or Vector2.zero,BT=1,LayoutOrder=o.LayoutOrder or 0,Parent=G,
})
local cc=z("Frame",{Size=UN(1,24,1,24),Position=UO(-12,-12),BC=j.Accent,BT=1,Parent=root})
C(cc,radius+12)
local dO=z("Frame",{Size=UN(1,0,1,-4),Position=UO(0,5),BC=j.Black,BT=0.6,Parent=root})
C(dO,radius)
local bj=z("Frame",{Size=UN(1,0,1,-4),Position=UO(0,4),BC=j.Base,Parent=root})
C(bj,radius)
local face=z("Frame",{Size=UN(1,0,1,-4),BC=j.Face,Parent=root})
C(face,radius)
R(face,j.White,M(168,168,178),90)
local gE=stroke(face,j.White,0.75,1)
local gk=stroke(face,j.Accent,1,2)
local fX=z("Frame",{Size=UN(1,-6,0.5,-2),Position=UO(3,2),BC=j.White,Parent=face})
C(fX,mx(radius-3,4))
z("UIGradient",{
Transparency=NumberSequence.new({NK(0,0.82),NK(1,1)}),
Rotation=90,Parent=fX,
})
local dM=(aG=="primary") and j.Dark or j.Text
local aK=z("Frame",{Name="Content",Size=US(1,1),BT=1,Parent=face})
z("UIListLayout",{
FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UD(0,7),SortOrder=dU.e1,Parent=aK,
})
if o.IconKey then
local es=z("Frame",{Size=UO(o.IconSize or 18,o.IconSize or 18),BT=1,LayoutOrder=1,Parent=aK})
bC(es,o.IconKey,o.IconSize or 18,dM)
end
local cG=P(aK,o.Text or "",o.TextSize or 15,dM,N,dU.XC)
cG.AutomaticSize=Enum.AutomaticSize.X
cG.Size=UN(0,0,1,0)
cG.LayoutOrder=2
local ad=false
local function dj() return aG=="danger" and j.Bad or j.Accent end
local function dP()
if aG=="primary" then return j.Accent
elseif aG=="danger" then return j.Bad end
return ad and j.Accent:Lerp(j.Face,0.55) or j.Face
end
local function fM()
if aG=="primary" then return j.Accent:Lerp(j.White,0.28)
elseif aG=="danger" then return j.Bad:Lerp(j.White,0.22) end
return j.Face:Lerp(j.Accent,0.4)
end
local function fq()
face.BackgroundColor3=dP()
if aG=="primary" then bj.BackgroundColor3=j.Accent:Lerp(j.Black,0.6)
elseif aG=="danger" then bj.BackgroundColor3=j.Bad:Lerp(j.Black,0.6)
else bj.BackgroundColor3=ad and j.Accent:Lerp(j.Black,0.7) or j.Base end
cc.BackgroundColor3=dj()
gk.Color=dj()
end
J(fq)
local a9=z("TextButton",{Size=US(1,1),BT=1,Text="",AutoButtonColor=false,ZIndex=5,Parent=root})
local function down()
tw(face,0.05,{Position=UO(0,3),BackgroundColor3=fM()})
tw(dO,0.05,{Position=UO(0,4),BackgroundTransparency=0.8})
tw(cc,0.06,{BackgroundTransparency=0.88})
tw(gk,0.06,{Transparency=0.1})
end
local function up()
tw(face,0.35,{Position=UO(0,0)},dU.EB)
tw(face,0.4,{BackgroundColor3=dP()},dU.e5)
tw(dO,0.2,{Position=UO(0,5),BackgroundTransparency=0.6})
tw(cc,0.6,{BackgroundTransparency=1},dU.e5)
tw(gk,0.5,{Transparency=1},dU.e5)
end
a9.MouseButton1Down:Connect(down)
a9.MouseButton1Up:Connect(up)
a9.MouseLeave:Connect(function() up() tw(gE,0.15,{Transparency=0.75}) end)
a9.MouseEnter:Connect(function() tw(gE,0.15,{Transparency=0.5}) end)
a9.Activated:Connect(function() aB(o.Callback) end)
return {
Root=root,Button=a9,
SetText=function(t) cG.Text=t end,
SetActive=function(v) ad=v fq() end,
}
end
-- Custom pro scrollbar: slim rounded accent thumb, auto-fades, draggable, click-track to page-scroll
local function proScroll(sf,host,thick,inset)
thick=thick or 4
inset=inset or 6
sf.ScrollBarThickness=0
local trk=z("Frame",{Name="RSB_Scrollbar",AnchorPoint=V2(1,0),Position=UN(1,-1,0,inset),Size=UN(0,thick+10,1,-inset*2),BackgroundTransparency=1,ZIndex=20,Visible=false,Parent=host})
local rail=z("Frame",{AnchorPoint=V2(1,0),Position=UN(1,-3,0,0),Size=UN(0,thick,1,0),BackgroundColor3=j.White,BackgroundTransparency=0.95,ZIndex=20,Parent=trk})
C(rail,thick)
local thumb=z("Frame",{AnchorPoint=V2(1,0),Position=UN(1,0,0,0),Size=UN(1,0,0,40),BackgroundTransparency=1,ZIndex=21,Parent=trk})
local pill=z("Frame",{AnchorPoint=V2(1,0.5),Position=UN(1,-3,0.5,0),Size=UN(0,thick,1,0),BackgroundColor3=j.Accent,BackgroundTransparency=0.8,ZIndex=21,Parent=thumb})
C(pill,thick)
J(function(c) pill.BackgroundColor3=c end)
local dragging,dragInput,startY,startCanvas=false,nil,0,0
local hovering=false
local lastAct=0
local function idleLook()
if dragging then return end
tw(pill,0.4,{BackgroundTransparency=hovering and 0.3 or 0.8,Size=UN(0,hovering and thick+2 or thick,1,0)})
end
local awake,idleTok=false,0
local function wake()
lastAct=os.clock()
if not awake then
awake=true
tw(pill,0.12,{BackgroundTransparency=(dragging or hovering) and 0.1 or 0.4})
end
idleTok+=1
local my=idleTok
task.delay(1.2,function()
if my==idleTok then
awake=false
idleLook()
end
end)
end
local function update()
local view=sf.AbsoluteWindowSize.Y
local canvas=sf.AbsoluteCanvasSize.Y
local maxS=canvas-view
if maxS<=1 or view<=0 then
trk.Visible=false
return
end
trk.Visible=true
local th=trk.AbsoluteSize.Y
local h=math.min(th,mx(30,mf(th*view/canvas)))
local frac=mc(sf.CanvasPosition.Y/maxS,0,1)
thumb.Size=UN(1,0,0,h)
thumb.Position=UN(1,0,0,mf((th-h)*frac))
end
sf:GetPropertyChangedSignal("CanvasPosition"):Connect(function() update() wake() end)
sf:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(update)
sf:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(update)
trk:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
trk.MouseEnter:Connect(function() hovering=true wake() end)
trk.MouseLeave:Connect(function() hovering=false if not dragging then wake() end end)
thumb.InputBegan:Connect(function(input)
local t=input.UserInputType
if t==dU.M1 or t==dU.TH then
dragging,dragInput,startY,startCanvas=true,input,input.Position.Y,sf.CanvasPosition.Y
sf.ScrollingEnabled=false
tw(pill,0.12,{BackgroundTransparency=0.05,Size=UN(0,thick+3,1,0)})
end
end)
trk.InputBegan:Connect(function(input)
local t=input.UserInputType
if t~=dU.M1 and t~=dU.TH then return end
local y=input.Position.Y
local ty=thumb.AbsolutePosition.Y
if y>=ty and y<=ty+thumb.AbsoluteSize.Y then return end
local view=sf.AbsoluteWindowSize.Y
local maxS=mx(sf.AbsoluteCanvasSize.Y-view,0)
local go=mc(sf.CanvasPosition.Y+(y<ty and -view or view)*0.9,0,maxS)
tw(sf,0.25,{CanvasPosition=V2(0,go)})
end)
Q(dU.IS.InputChanged:Connect(function(input)
if not dragging then return end
if input.UserInputType==dU.MM or input==dragInput then
local th=trk.AbsoluteSize.Y
local h=thumb.AbsoluteSize.Y
local maxS=mx(sf.AbsoluteCanvasSize.Y-sf.AbsoluteWindowSize.Y,0)
local ratio=maxS/mx(th-h,1)
sf.CanvasPosition=V2(0,mc(startCanvas+(input.Position.Y-startY)*ratio,0,maxS))
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
if dragging and (input.UserInputType==dU.M1 or input==dragInput) then
dragging,dragInput=false,nil
sf.ScrollingEnabled=true
wake()
end
end))
task.defer(update)
return trk
end
local function fL(G)
local canvas=z("CanvasGroup",{Size=US(1,1),BT=1,Visible=false,GroupTransparency=1,Parent=G})
local scroll=z("ScrollingFrame",{
Size=US(1,1),BT=1,ScrollBarThickness=0,
AutomaticCanvasSize=dU.e3,CanvasSize=UN(),ScrollingDirection=Enum.ScrollingDirection.Y,Parent=canvas,
})
proScroll(scroll,canvas,4,6)
z("UIListLayout",{Padding=UD(0,8),SortOrder=dU.e1,Parent=scroll})
z("UIPadding",{PaddingBottom=UD(0,12),PaddingRight=UD(0,8),PaddingTop=UD(0,2),Parent=scroll})
local fy=0
return {canvas=canvas,scroll=scroll,realScroll=scroll,rows={},nextOrder=function() fy+=1 return fy end}
end
local function e3(page,dR,name,bM)
local f=aj(page.scroll,UN(1,0,0,dR),nil,14,bM or 0.5)
f.LayoutOrder=page.nextOrder()
local bj=(bM or 0.5)*0.4
f.MouseEnter:Connect(function() tw(f,0.15,{BackgroundTransparency=mx(bj-0.1,0)}) end)
f.MouseLeave:Connect(function() tw(f,0.25,{BackgroundTransparency=bj}) end)
table.insert(page.rows,{frame=f,name=(name or ""):lower(),title=name})
return f
end
local function eh(r,key)
local h=r.Size.Y.Offset
local y=h>=70 and 4 or mf((h-30)/2)
local eJ=z("Frame",{
Size=UO(30,30),Position=UO(10,y),BC=j.Accent,
BT=0.7,Parent=r,
})
C(eJ,9)
local g=bC(eJ,key,17,j.Accent)
J(function(c) eJ.BackgroundColor3=c g.SetColor(c) end)
return 50
end
local function bx(page,h,text,aS,cS,aH)
local r=e3(page,h,text.." "..(aS or ""))
page.rows[#page.rows].title=text
local ik=dU.LI[text] or aH
local x=ik and eh(r,ik) or 14
local b6=P(r,text,15,j.Text,N)
b6.Position=UO(x,aS and 8 or 0)
b6.Size=UN(cS or 0.6,-x,0,aS and 20 or h)
if aS then
local d=P(r,aS,13,j.Sub,bN)
d.Position=UO(x,28)
d.Size=UN(cS or 0.6,-x,0,16)
end
return r
end
local function H(page,cZ)
local f=z("Frame",{Size=UN(1,0,0,24),BT=1,LayoutOrder=page.nextOrder(),Parent=page.scroll})
local bar=z("Frame",{Size=UO(3,12),Position=UN(0,4,0.5,0),AP=V2(0,0.5),Parent=f})
C(bar,2)
J(function(c) bar.BackgroundColor3=c end)
local l=P(f,cZ:upper(),13,j.Text,N)
l.Position=UO(14,0)
l.Size=UN(1,-14,1,0)
local dv=z("Frame",{Position=UO(120,12),Size=UN(1,-124,0,1),BC=j.White,Parent=f})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,0.65),NK(1,1)}),Parent=dv})
local function dvUpd()
local w=l.TextBounds.X+22
dv.Position=UO(w,12)
dv.Size=UN(1,-(w+4),0,1)
end
l:GetPropertyChangedSignal("TextBounds"):Connect(dvUpd)
task.defer(dvUpd)
table.insert(page.rows,{frame=f,name="",header=true})
end
local function cO(page,fr)
local r=aj(page.scroll,UN(1,0,0,0),nil,14,0.55)
r.AutomaticSize=dU.e3
r.LayoutOrder=page.nextOrder()
z("UIPadding",{PaddingTop=UD(0,12),PaddingBottom=UD(0,12),PaddingLeft=UD(0,14),PaddingRight=UD(0,14),Parent=r})
z("TextLabel",{
BT=1,Size=UN(1,0,0,0),AutomaticSize=dU.e3,Text=fr,TextSize=14,
TC=j.Sub,Font=bN,TextWrapped=true,RichText=true,TextXAlignment=dU.XL,
TextYAlignment=Enum.TextYAlignment.Top,Parent=r,
})
table.insert(page.rows,{frame=r,name=fr:lower(),info=true})
end
local function V(page,c6,dR)
local bA={}
for _,d in c6 do table.insert(bA,d.Text) end
local r=e3(page,dR or 62,table.concat(bA," "))
page.rows[#page.rows].btns=bA
local cd=z("Frame",{Name="Buttons",Size=US(1,1),BT=1,Parent=r})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,10),HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=dU.e1,Parent=cd})
z("UIPadding",{PaddingLeft=UD(0,10),PaddingRight=UD(0,10),Parent=cd})
local n,out=#c6,{}
for i,d in c6 do
d.Size=UN(1/n,-(10*(n-1))/n,0,46)
d.LayoutOrder=i
out[i]=Button3D(cd,d)
end
return out
end
local function a1(page,text,fR,L,aH)
local r=bx(page,46,text,nil,0.5,aH)
local cB=P(r,fR or "—",14,j.Text,et,dU.XR)
cB.AnchorPoint=V2(1,0.5)
cB.Position=UN(1,-38,0.5,0)
cB.Size=UN(0.5,0,1,0)
local cc=z("Frame",{Size=UO(20,20),Position=UN(1,-14,0.5,0),AP=V2(1,0.5),BT=0.8,Parent=r})
C(cc,10)
local gA=z("Frame",{Size=UO(10,10),Position=US(0.5,0.5),AP=V2(0.5,0.5),Parent=cc})
C(gA,5)
local function dH(c) gA.BackgroundColor3=c cc.BackgroundColor3=c end
dH(L or j.Sub)
return {Set=function(t,c) cB.Text=t dH(c or j.Sub) end}
end
local function Toggle(page,text,aa,S,aS,bE)
local r=bx(page,aS and 58 or 52,text,aS,0.68,bE and bE.icon)
local TW,TH,KS=58,32,26
local b1=z("Frame",{
Size=UO(TW+4,TH+4),AP=V2(1,0.5),Position=UN(1,-12,0.5,0),
BC=j.White,Parent=r,
})
C(b1,(TH+4)//2)
local tgl=z("Frame",{Size=UN(1,14,1,14),Position=UO(-7,-7),BC=j.Accent,BT=1,ZIndex=0,Parent=b1})
C(tgl,(TH+18)//2)
z("UIGradient",{Color=ColorSequence.new(M(10,10,14),M(120,120,136)),Rotation=90,Parent=b1})
local bd=z("Frame",{Size=UO(TW,TH),AP=V2(0.5,0.5),Position=US(0.5,0.5),BC=M(22,22,28),Parent=b1})
C(bd,TH//2)
local bF=z("Frame",{Size=US(1,1),BC=j.Accent,BT=1,Parent=bd})
C(bF,TH//2)
R(bF,M(255,255,255),M(170,170,170),90)
local bP=z("Frame",{Size=UO(KS,KS),Position=UO(3,3),BT=1,Parent=bd})
local fN=z("Frame",{Size=US(1,1),Position=UO(0,4),BC=j.Black,BT=0.55,Parent=bP})
C(fN,KS//2)
local b0=z("Frame",{Size=US(1,1),BC=j.White,Parent=bP})
C(b0,KS//2)
R(b0,j.White,M(205,205,216),90)
local fj=stroke(b0,j.Accent,1,2)
local aY=aa and true or false
local function ge(s) return s and (TW-KS-3) or 3 end
local function a7()
tw(bF,0.25,{BackgroundTransparency=aY and 0 or 1})
tw(tgl,0.3,{BackgroundTransparency=aY and 0.82 or 1})
tw(bP,0.3,{Position=UO(ge(aY),3)},dU.EB)
end
J(function(c) bF.BackgroundColor3=c fj.Color=c tgl.BackgroundColor3=c end)
bF.BackgroundTransparency=aY and 0 or 1
tgl.BackgroundTransparency=aY and 0.82 or 1
bP.Position=UO(ge(aY),3)
local a9=z("TextButton",{Size=US(1,1),BT=1,Text="",ZIndex=4,Parent=r})
local ksc=z("UIScale",{Parent=bP})
a9.MouseButton1Down:Connect(function() tw(ksc,0.1,{Scale=1.14}) end)
a9.MouseButton1Up:Connect(function() tw(ksc,0.35,{Scale=1},dU.EB) end)
a9.MouseLeave:Connect(function() tw(ksc,0.2,{Scale=1}) end)
a9.Activated:Connect(function()
aY=not aY
a7()
aB(S,aY)
end)
local cR={}
function cR.Set(v,dG)
aY=v and true or false
a7()
if not dG then aB(S,aY) end
end
function cR.Get() return aY end
if page.tabName then D.reg[page.tabName.."/"..text]={k="t",o=cR} end
return cR
end
local function ah(page,text,min,max,aa,S,bE)
bE=bE or {}
aa=mc(aa,min,max)
local step,dec=bE.step or 1,bE.decimals or 0
local DEFAULT=aa
local sf=page.realScroll or page.scroll
local r=e3(page,92,text)
local ik=dU.LI[text] or bE.icon
local lx=ik and eh(r,ik) or 14
local PW,KS=84,24
local HALF=KS/2
local function gg(v)
local s=dec>0 and string.format("%."..dec.."f",v) or tostring(mf(v+0.5))
return s..(bE.suffix or "")
end
local function raw(v)
return dec>0 and string.format("%."..dec.."f",v) or tostring(mf(v+0.5))
end
-- title
local b6=P(r,text,15,j.Text,N)
b6.Position=UO(lx,10)
b6.Size=UN(1,-(lx+PW+52),0,22)
-- value pill (tap to type an exact value)
local pill=z("Frame",{AnchorPoint=V2(1,0),Position=UN(1,-14,0,8),Size=UO(PW,28),BackgroundColor3=M(16,16,22),BackgroundTransparency=0.1,Parent=r})
C(pill,9)
local pst=stroke(pill,j.Accent,0.6,1)
local box=z("TextBox",{Size=US(1,1),BackgroundTransparency=1,Text="",TextSize=14,TextColor3=j.Accent,Font=N,ClearTextOnFocus=false,TextXAlignment=dU.XC,Parent=pill})
-- reset-to-default button (only visible when the value was changed)
local rst=z("TextButton",{AnchorPoint=V2(1,0),Position=UN(1,-(14+PW+6),0,8),Size=UO(28,28),BackgroundColor3=j.Face,BackgroundTransparency=0.45,Text="",AutoButtonColor=false,Visible=false,Parent=r})
C(rst,9)
bC(rst,"undo",15,j.Sub)
-- fine-tune buttons
local function stepBtn(txt,ax,off)
local b=z("TextButton",{AnchorPoint=V2(ax,0),Position=UN(ax,off,0,46),Size=UO(30,30),BackgroundColor3=j.Face,BackgroundTransparency=0.45,Text=txt,TextSize=20,TextColor3=j.Text,Font=N,AutoButtonColor=false,Parent=r})
C(b,10)
stroke(b,j.White,0.85,1)
b.MouseEnter:Connect(function() tw(b,0.12,{BackgroundTransparency=0.15}) end)
b.MouseLeave:Connect(function() tw(b,0.2,{BackgroundTransparency=0.45}) end)
return b
end
local bMinus=stepBtn("-",0,12)
local bPlus=stepBtn("+",1,-12)
-- rail / bar
local rail=z("Frame",{Position=UN(0,52,0,50),Size=UN(1,-104,0,22),BackgroundTransparency=1,Parent=r})
local bar=z("Frame",{AnchorPoint=V2(0,0.5),Position=UN(0,0,0.5,0),Size=UN(1,0,0,8),BackgroundColor3=M(14,14,20),Parent=rail})
C(bar,4)
stroke(bar,j.White,0.88,1)
local fill=z("Frame",{Size=UN(0,0,1,0),BackgroundColor3=j.Accent,Parent=bar})
C(fill,4)
R(fill,M(175,175,175),j.White,0)
local usable=z("Frame",{Position=UO(HALF,0),Size=UN(1,-KS,1,0),BackgroundTransparency=1,Parent=rail})
if DEFAULT>min and DEFAULT<max then
local tick=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=UN((DEFAULT-min)/(max-min),0,0.5,0),Size=UO(2,12),BackgroundColor3=j.White,BackgroundTransparency=0.6,ZIndex=2,Parent=usable})
C(tick,1)
end
-- thumb
local thumb=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0,0.5),Size=UO(KS,KS),BackgroundTransparency=1,ZIndex=4,Parent=usable})
local halo=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(KS+14,KS+14),BackgroundColor3=j.Accent,BackgroundTransparency=1,ZIndex=3,Parent=thumb})
C(halo,(KS+14)//2)
local knob=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(KS,KS),BackgroundColor3=j.White,ZIndex=5,Parent=thumb})
C(knob,KS//2)
R(knob,j.White,M(205,205,216),90)
local kst=stroke(knob,j.Accent,0,2)
local core=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(8,8),BackgroundColor3=j.Accent,ZIndex=6,Parent=knob})
C(core,4)
-- floating value bubble (shown while dragging)
local bub=z("Frame",{AnchorPoint=V2(0.5,1),Position=UN(0.5,0,0,-10),Size=UO(66,24),BackgroundColor3=j.Accent,BackgroundTransparency=1,ZIndex=8,Parent=thumb})
C(bub,8)
local btx=P(bub,"",13,j.White,N,dU.XC)
btx.Size=US(1,1)
btx.TextTransparency=1
btx.ZIndex=9
-- min / max captions
local mn=P(r,gg(min),11,j.Sub,bN)
mn.Position=UN(0,52,0,76)
mn.Size=UO(90,12)
mn.TextTransparency=0.35
local mxl=P(r,gg(max),11,j.Sub,bN,dU.XR)
mxl.AnchorPoint=V2(1,0)
mxl.Position=UN(1,-52,0,76)
mxl.Size=UO(90,12)
mxl.TextTransparency=0.35
J(function(c)
fill.BackgroundColor3=c
halo.BackgroundColor3=c
kst.Color=c
core.BackgroundColor3=c
bub.BackgroundColor3=c
box.TextColor3=c
pst.Color=c
local lum=0.299*c.R+0.587*c.G+0.114*c.B
btx.TextColor3=lum>0.62 and j.Base or j.White
end)
-- value logic
local fE=aa
local dragging=false
local tA,tB
local function stopT()
if tA then tA:Cancel() tA=nil end
if tB then tB:Cancel() tB=nil end
end
local function snap(v)
v=mc(v,min,max)
if step>0 then v=min+mf((v-min)/step+0.5)*step end
v=mc(v,min,max)
return mf(v*1000000+0.5)/1000000
end
local function render(v,anim)
local a=(max>min) and mc((v-min)/(max-min),0,1) or 0
local fs=UN(a,mf(HALF*(1-2*a)),1,0)
local tp=US(a,0.5)
stopT()
if anim and not dragging then
tA=tw(fill,0.18,{Size=fs})
tB=tw(thumb,0.18,{Position=tp})
else
fill.Size=fs
thumb.Position=tp
end
local t=gg(v)
if not box:IsFocused() then box.Text=t end
btx.Text=t
rst.Visible=math.abs(v-DEFAULT)>0.000001
end
local function commit(v,fire,anim,force)
v=snap(v)
local changed=(v~=fE)
fE=v
render(v,anim)
if fire and (changed or force) then aB(S,v) end
end
render(aa,false)
-- input
local hit=z("Frame",{Position=UN(0,44,0,38),Size=UN(1,-88,0,52),BackgroundTransparency=1,Active=true,ZIndex=7,Parent=r})
local function fromX(x)
local a=mc((x-usable.AbsolutePosition.X)/mx(usable.AbsoluteSize.X,1),0,1)
return min+(max-min)*a
end
local pending,capt,inp,sx,sy=false,false,nil,0,0
local hover=false
local function grab()
capt=true
dragging=true
stopT()
sf.ScrollingEnabled=false
tw(halo,0.15,{BackgroundTransparency=0.72})
tw(knob,0.15,{Size=UO(KS+4,KS+4)})
tw(bub,0.15,{BackgroundTransparency=0})
tw(btx,0.15,{TextTransparency=0})
end
local function release()
pending,capt,dragging,inp=false,false,false,nil
sf.ScrollingEnabled=true
tw(halo,0.25,{BackgroundTransparency=hover and 0.86 or 1})
tw(knob,0.2,{Size=UO(KS,KS)})
tw(bub,0.2,{BackgroundTransparency=1})
tw(btx,0.2,{TextTransparency=1})
end
hit.MouseEnter:Connect(function()
hover=true
if not capt then tw(halo,0.15,{BackgroundTransparency=0.86}) end
end)
hit.MouseLeave:Connect(function()
hover=false
if not capt then tw(halo,0.2,{BackgroundTransparency=1}) end
end)
hit.InputBegan:Connect(function(input)
local t=input.UserInputType
if t==dU.M1 then
inp,sx,sy,pending=input,input.Position.X,input.Position.Y,true
grab()
commit(fromX(sx),true,false)
elseif t==dU.TH then
inp,sx,sy,pending=input,input.Position.X,input.Position.Y,true
end
end)
local rep=0
Q(dU.IS.InputChanged:Connect(function(input)
if not pending then return end
local t=input.UserInputType
if t==dU.MM then
if capt then commit(fromX(input.Position.X),true,false) end
elseif t==dU.TH and input==inp then
if capt then
commit(fromX(input.Position.X),true,false)
else
local dx,dy=math.abs(input.Position.X-sx),math.abs(input.Position.Y-sy)
if dx>=5 and dx>=dy then
grab()
commit(fromX(input.Position.X),true,false)
elseif dy>=8 then
-- vertical swipe: the page scrolls, the slider stays untouched
pending,inp=false,nil
end
end
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
local t=input.UserInputType
if t==dU.M1 or t==dU.TH then rep+=1 end
if not pending then return end
if t==dU.M1 or (t==dU.TH and input==inp) then
if t==dU.TH and not capt then commit(fromX(input.Position.X),true,true) end
release()
end
end))
-- hold-to-repeat fine tune
local function holdRepeat(btn,dir)
btn.MouseButton1Down:Connect(function()
rep+=1
local my=rep
commit(fE+dir*step,true,true)
task.spawn(function()
task.wait(0.4)
local n=0
while rep==my and btn.Parent do
n+=1
commit(fE+dir*step*(n>12 and 5 or 1),true,true)
task.wait(0.06)
end
end)
end)
btn.MouseButton1Up:Connect(function() rep+=1 end)
btn.MouseLeave:Connect(function() rep+=1 end)
end
holdRepeat(bMinus,-1)
holdRepeat(bPlus,1)
-- typed value
box.Focused:Connect(function()
box.Text=raw(fE)
tw(pst,0.15,{Transparency=0})
end)
box.FocusLost:Connect(function()
tw(pst,0.2,{Transparency=0.6})
local n=tonumber((box.Text:gsub("[^%d%.%-]","")))
if n then commit(n,true,true,true) else render(fE,false) end
box.Text=gg(fE)
end)
rst.MouseEnter:Connect(function() tw(rst,0.12,{BackgroundTransparency=0.15}) end)
rst.MouseLeave:Connect(function() tw(rst,0.2,{BackgroundTransparency=0.45}) end)
rst.Activated:Connect(function() commit(DEFAULT,true,true,true) end)
local cR={}
function cR.Set(v,dG) commit(v,not dG,true,true) end
function cR.Get() return fE end
if page.tabName then D.reg[page.tabName.."/"..text]={k="s",o=cR} end
return cR
end
local function dE(page,text,aV,aa,S)
local n=#aV
local r=e3(page,46,text)
r.ClipsDescendants=true
local b6=P(r,text,15,j.Text,N)
local ik=dU.LI[text]
local x=ik and eh(r,ik) or 14
b6.Position=UO(x,0)
b6.Size=UN(0.5,-x,0,46)
local cB=P(r,aa,14,j.Accent,N,dU.XR)
cB.AnchorPoint=V2(1,0)
cB.Position=UN(1,-40,0,0)
cB.Size=UN(0.5,0,0,46)
J(function(c) cB.TextColor3=c end)
local gG=fQ(r,UN(1,-22,0,23),j.Sub)
local gK=z("TextButton",{Size=UN(1,0,0,46),BT=1,Text="",ZIndex=4,Parent=r})
local bJ,selected,isOpen={},aa,false
local function style()
for i,b in bJ do b.TextColor3=(aV[i]==selected) and j.Accent or j.Text end
end
local function aT(v)
isOpen=v
tw(r,0.38,{Size=UN(1,0,0,v and (46+n*42+8) or 46)})
tw(gG.Root,0.35,{Rotation=v and 180 or 0},dU.EB)
for i,ob in bJ do
if v then
ob.TextTransparency=1
ob.BackgroundTransparency=1
task.delay(0.04+(i-1)*0.035,function()
if isOpen then tw(ob,0.28,{TextTransparency=0,BackgroundTransparency=0.6}) end
end)
else
tw(ob,0.12,{TextTransparency=1,BackgroundTransparency=1})
end
end
end
for i,dv in aV do
local b=z("TextButton",{
Position=UN(0,8,0,50+(i-1)*42),Size=UN(1,-16,0,38),BC=j.Face,
BT=0.6,Text=dv,TextSize=14,Font=N,TC=j.Text,
AutoButtonColor=false,Parent=r,
})
C(b,10)
b.Activated:Connect(function()
selected=dv cB.Text=dv style() aT(false)
aB(S,dv)
end)
bJ[i]=b
end
style()
gK.Activated:Connect(function() aT(not isOpen) end)
end
local function U(page,text,aV,aa,S)
local n=#aV
local r=e3(page,78,text)
local b6=P(r,text,15,j.Text,N)
local ik=dU.LI[text]
local x=ik and eh(r,ik) or 14
b6.Position=UO(x,8)
b6.Size=UN(1,-x-14,0,20)
local ez=z("Frame",{Position=UN(0,12,0,38),Size=UN(1,-24,0,32),BC=j.Base,BT=0.35,Parent=r})
C(ez,10)
stroke(ez,j.White,0.9,1)
local bV=z("Frame",{Size=UN(1/n,-4,1,-4),Position=UN(0,2,0,2),BC=j.Accent,Parent=ez})
C(bV,8)
R(bV,j.White,M(196,196,206),90)
J(function(c) bV.BackgroundColor3=c end)
local gj=table.find(aV,aa) or 1
local bJ={}
local function a7()
tw(bV,0.28,{Position=UN((gj-1)/n,2,0,2)},dU.EB)
for i,b in bJ do b.TextColor3=(i==gj) and j.Dark or j.Sub end
end
for i,dv in aV do
local b=z("TextButton",{
Position=UN((i-1)/n,0,0,0),Size=UN(1/n,0,1,0),BT=1,Text=dv,
TextSize=13,Font=N,TC=j.Sub,ZIndex=2,Parent=ez,
})
b.Activated:Connect(function() gj=i a7() aB(S,dv) end)
bJ[i]=b
end
a7()
local cR={Set=function(v) gj=table.find(aV,v) or gj a7() end,
Get=function() return aV[gj] end,
Apply=function(v) local i=table.find(aV,v) if i then gj=i a7() aB(S,aV[i]) end end}
if page.tabName then D.reg[page.tabName.."/"..text]={k="u",o=cR} end
return cR
end
local function dg(page,text,d4,aa,S,aS,aH)
local r=bx(page,aS and 58 or 54,text,aS,0.45,aH)
local box=z("TextBox",{
AP=V2(1,0.5),Position=UN(1,-12,0.5,0),Size=UO(150,36),
BC=j.Base,BT=0.3,Text=aa or "",PlaceholderText=d4,
PlaceholderColor3=j.Sub,TC=j.Text,Font=et,TextSize=14,ClearTextOnFocus=false,Parent=r,
})
C(box,10)
local st=stroke(box,j.White,0.88,1)
box.Focused:Connect(function() tw(st,0.15,{Color=j.Accent,Transparency=0.2}) end)
box.FocusLost:Connect(function(eC)
tw(st,0.15,{Color=j.White,Transparency=0.88})
aB(S,box.Text,eC,box)
end)
return box
end
local header=z("Frame",{Name="Header",Size=UN(1,0,0,56),BT=1,Active=true,Parent=bG})
z("Frame",{Size=UN(1,-24,0,1),Position=UN(0,12,1,-1),BC=j.White,BT=0.9,Parent=header})
local eE=z("Frame",{Size=UO(44,44),Position=UO(14,6),BC=j.White,Parent=header})
C(eE,11)
local fp=R(eE,j.Accent,j.Accent,45)
J(function(c) fp.Color=ColorSequence.new(c:Lerp(j.White,0.3),c:Lerp(j.Black,0.35)) end)
eE.BackgroundTransparency=1
dc(eE,12,16)
local bU=P(header,dZ,19,j.Text,N)
bU.Position=UO(70,9)
bU.Size=UO(120,20)
local bT=P(header,"v"..cq,13,j.Sub,bN)
bT.Position=UO(70,29)
bT.Size=UO(190,16)
local function dI(key,eu,gQ,S)
local b=z("TextButton",{
Size=UO(34,34),AP=V2(1,0.5),Position=UN(1,-eu,0.5,-1),
BC=j.Face,BT=0.45,Text="",AutoButtonColor=false,Parent=header,
})
C(b,17)
stroke(b,j.White,0.85,1)
local g=bC(b,key,16,gQ or j.Sub)
b.MouseEnter:Connect(function() tw(b,0.12,{BackgroundTransparency=0.1}) tw(g.Scale,0.15,{Scale=1.15},dU.EB) end)
b.MouseLeave:Connect(function() tw(b,0.15,{BackgroundTransparency=0.45}) tw(g.Scale,0.15,{Scale=1}) end)
b.MouseButton1Down:Connect(function() tw(g.Scale,0.06,{Scale=0.8}) end)
b.MouseButton1Up:Connect(function() tw(g.Scale,0.25,{Scale=1},dU.EB) end)
b.Activated:Connect(function() aB(S) end)
return b
end
local bV=aj(header,UO(130,36),UN(1,-138,0,10),18,0.5)
bV.AnchorPoint=V2(1,0)
local d2=z("ImageLabel",{Size=UO(28,28),Position=UO(4,4),BC=j.Face,Parent=bV})
C(d2,14)
task.spawn(function()
local ok,img=pcall(function()
return Players:GetUserThumbnailAsync(player.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
end)
if ok and d2.Parent then d2.Image=img end
end)
local b7=P(bV,player.DisplayName,12,j.Text,N)
b7.Position=UO(38,0)
b7.Size=UN(1,-44,1,0)
do
local at,c2,startPos
header.InputBegan:Connect(function(input)
if input.UserInputType==dU.M1 or input.UserInputType==dU.TH then
at,c2,startPos=true,input.Position,am.Position
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then at=false end
end)
end
end)
Q(dU.IS.InputChanged:Connect(function(input)
if at and (input.UserInputType==dU.MM or input.UserInputType==dU.TH) then
local d=input.Position-c2
local vp=ck().ViewportSize
local ox=mc(startPos.X.Offset+d.X,-vp.X/2+80,vp.X/2-80)
local oy=mc(startPos.Y.Offset+d.Y,-vp.Y/2+60,vp.Y/2-48)
D.dragged=true
am.Position=UN(startPos.X.Scale,ox,startPos.Y.Scale,oy)
end
end))
end
local main=z("Frame",{Name="Main",Position=UO(0,56),Size=UN(1,0,1,-56),BT=1,Parent=bG})
local ee=aj(main,UN(0,138,1,-18),UO(10,8),16,0.55)
local dk=z("ScrollingFrame",{
Position=UO(4,4),Size=UN(1,-8,1,-8),BT=1,
ScrollBarThickness=0,CanvasSize=UN(),AutomaticCanvasSize=dU.e3,ScrollingDirection=Enum.ScrollingDirection.Y,Parent=ee,
})
proScroll(dk,ee,3,10)
local aK=z("Frame",{Position=UO(156,8),Size=UN(1,-166,1,-18),BT=1,Parent=main})
local cb=aj(aK,UN(1,0,0,38),nil,12,0.5)
local eA=z("Frame",{Size=UO(34,38),BT=1,Parent=cb})
bC(eA,"search",16,j.Sub)
local a5=z("TextBox",{
Position=UO(34,0),Size=UN(1,-70,1,0),BT=1,Text="",
PlaceholderText="Search all features…",PlaceholderColor3=j.Sub,TC=j.Text,Font=et,TextSize=14,
TextXAlignment=dU.XL,ClearTextOnFocus=false,Parent=cb,
})
local cJ=z("TextButton",{AP=V2(1,0.5),Position=UN(1,-6,0.5,0),Size=UO(28,28),BT=1,Text="",AutoButtonColor=false,Visible=false,Parent=cb})
bC(cJ,"close",14,j.Sub)
cJ.Activated:Connect(function() a5.Text="" end)
local d6=z("Frame",{Position=UO(0,46),Size=UN(1,0,1,-46),BT=1,ClipsDescendants=true,Parent=aK})
local aO={}
local function d8(page,q)
q=q:lower()
for _,e in page.rows do
if e.header then e.frame.Visible=(q=="")
else e.frame.Visible=(q=="" or e.name:find(q,1,true)~=nil) end
end
end
a5:GetPropertyChangedSignal("Text"):Connect(function()
cJ.Visible=#a5.Text>0
if D.runSearch then D.runSearch(a5.Text) end
end)
local bH=z("Frame",{
Name="Notifications",AP=V2(1,0),Position=UN(1,-16,0,bl()+6),
Size=UO(270,400),BT=1,Parent=ek,
})
z("UIListLayout",{Padding=UD(0,8),SortOrder=dU.e1,HorizontalAlignment=Enum.HorizontalAlignment.Right,Parent=bH})
bS=z("UIScale",{Parent=bH})
local cg,toastOrder={},0
D.errs={}
D.onErr=function(e)
if D.errs[e] then return end
D.errs[e]=true
D.errCount=(D.errCount or 0)+1
if dU.booted and D.errCount<=4 and F then F("Script error",tostring(e):sub(1,110),"warn") end
end
F=function(cZ,gT,ex,gw)
if not D.notifications and not gw then return end
ex=ex or "info"
local gh=({info=j.Accent,success=j.Good,warn=j.Warn,error=j.Bad})[ex] or j.Accent
local aH=({info="info",success="success",warn="warning",error="error"})[ex] or "info"
toastOrder-= 1
local dQ=z("Frame",{Size=UO(270,62),BT=1,LayoutOrder=toastOrder,Parent=bH})
local glow=z("Frame",{Size=UN(1,16,1,16),Position=UO(-8,-8),BC=gh,BT=0.88,ZIndex=0,Parent=dQ})
C(glow,20)
local as=z("CanvasGroup",{
Size=US(1,1),Position=UO(300,0),BT=1,
GroupTransparency=1,Parent=dQ,
})
C(as,16)
stroke(as,j.White,0.86,1)
local gU=z("Frame",{Size=US(1,1),BC=M(30,30,38),BT=0.05,Parent=as})
R(gU,M(255,255,255),M(190,190,200),90)
local accentBar=z("Frame",{Size=UO(3,0),Position=UO(0,8),BC=gh,ZIndex=2,Parent=as})
C(accentBar,2)
local ic=z("Frame",{Size=UO(34,34),Position=UO(12,14),BC=gh,BT=0.8,Parent=as})
C(ic,17)
local icSc=z("UIScale",{Scale=0.3,Parent=ic})
bC(ic,aH,18,gh)
local t1=P(as,cZ,15,j.Text,N)
t1.Position=UO(56,9)
t1.Size=UN(1,-66,0,20)
local t2=P(as,gT,13,j.Sub,bN)
t2.Position=UO(56,30)
t2.Size=UN(1,-66,0,18)
local bar=z("Frame",{AP=V2(0,1),Position=US(0,1),Size=UN(1,0,0,3),BC=gh,Parent=as})
local click=z("TextButton",{Size=US(1,1),BT=1,Text="",ZIndex=5,Parent=as})
table.insert(cg,dQ)
if #cg>4 then
local eV=table.remove(cg,1)
if eV then eV:Destroy() end
end
dQ.Size=UO(270,0)
tw(dQ,0.3,{Size=UO(270,62)})
tw(as,0.45,{Position=UO(0,0),GroupTransparency=0},dU.EB)
tw(accentBar,0.35,{Size=UO(3,46)},dU.EB)
task.delay(0.1,function() if icSc.Parent then tw(icSc,0.35,{Scale=1},dU.EB) end end)
if ex=="error" then
task.delay(0.5,function()
if ic.Parent then
dU.TS:Create(ic,TweenInfo.new(0.35,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,2,true),{BackgroundTransparency=0.4}):Play()
end
end)
end
dU.TS:Create(bar,TweenInfo.new(D.notifDuration,Enum.EasingStyle.Linear),{Size=UN(0,0,0,3)}):Play()
local dead=false
local function em()
if dead then return end
dead=true
local i=table.find(cg,dQ)
if i then table.remove(cg,i) end
local t=tw(as,0.3,{Position=UO(300,0),GroupTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
t.Completed:Once(function()
local cl=tw(dQ,0.22,{Size=UO(270,0)})
cl.Completed:Once(function() dQ:Destroy() end)
end)
end
click.Activated:Connect(em)
task.delay(D.notifDuration,function() if dQ.Parent then em() end end)
end
Confirm=function(cZ,fS,d7,eZ,danger,noText)
local bZ=z("Frame",{Name="Overlay",Size=US(1,1),BC=j.Black,BT=1,Active=true,ZIndex=50,Parent=bG})
local as=aj(bZ,UO(310,164),US(0.5,0.5),18,0.1)
as.AnchorPoint=V2(0.5,0.5)
local sc=z("UIScale",{Scale=0.88,Parent=as})
local t1=P(as,cZ,16,j.Text,N)
t1.Position=UO(18,14)
t1.Size=UN(1,-36,0,22)
local t2=P(as,fS,13,j.Sub,bN)
t2.TextWrapped=true
t2.TextYAlignment=Enum.TextYAlignment.Top
t2.Position=UO(18,42)
t2.Size=UN(1,-36,0,54)
local function close()
tw(bZ,0.2,{BackgroundTransparency=1})
tw(sc,0.2,{Scale=0.9})
task.delay(0.22,function() bZ:Destroy() end)
end
Button3D(as,{Text=noText or "Cancel",Position=UO(14,104),Size=UN(0.5,-20,0,46),Callback=close})
Button3D(as,{
Text=d7 or "Confirm",Variant=danger and "danger" or "primary",
Position=UN(0.5,6,0,104),Size=UN(0.5,-20,0,46),
Callback=function() close() aB(eZ) end,
})
tw(bZ,0.25,{BackgroundTransparency=0.45})
tw(sc,0.35,{Scale=1},dU.EB)
end
local fv={infJump=false}
-- [v0.17] anti-snap v2: binary-search calibration (lo=known safe, hi=known unsafe) converges on the
-- real per-map limit in 2-3 snaps instead of creeping down by a flat percentage forever.
if type(O.snap)~="table" then O.snap={} end
if type(O.snap.caps)~="table" then O.snap.caps={} end
local function snapNorm(v)
if type(v)=="table" and v.cap then return v end
if type(v)=="number" and v>0 then return {lo=v*0.45,hi=v/0.72,cap=v,fails=1} end
return nil
end
D.snapCap,D.snapBounds,D.snapState=nil,nil,"off"
D.snapRefresh=function()
local S=O.snap
if S.on==false then
D.snapCap,D.snapBounds,D.snapState=nil,nil,"off"
return
end
local m=tonumber(S.manual)
if m and m>0 then
D.snapCap,D.snapBounds,D.snapState=m,nil,"manual"
return
end
local e=snapNorm(S.caps[tostring(game.PlaceId)])
if e then
S.caps[tostring(game.PlaceId)]=e
D.snapCap=e.cap
D.snapBounds={lo=e.lo,hi=e.hi}
D.snapState=(e.fails or 0)>0 and "limited" or "learning"
else
D.snapCap,D.snapBounds,D.snapState="nil","nil","open"
D.snapCap,D.snapBounds=nil,nil
end
end
D.snapRefresh()
local bi={WalkSpeed=nil,JumpPower=nil}
local al={
FOV=(ck() and ck().FieldOfView) or 70,Gravity=Workspace.Gravity,
}
do
local h=ag()
al.Walk=h and h.WalkSpeed or 16
al.Jump=h and h.JumpPower or 50
end
local function aq()
local hum=ag()
if not hum then return end
if bi.WalkSpeed then hum.WalkSpeed=D.snapCap and math.min(bi.WalkSpeed,math.max(D.snapCap,al.Walk)) or bi.WalkSpeed end
if bi.JumpPower then hum.UseJumpPower=true hum.JumpPower=bi.JumpPower end
end
local Fly={
enabled=false,speed=60,mode="Camera",accel=8,tilt=true,keys=true,boost=false,
up=false,down=false,kUp=false,kDown=false,kBoost=false,vel=Vector3.zero,
}
if type(O.fly)=="table" then
for _,k in {"speed","mode","accel","tilt","keys"} do
if type(O.fly[k])==type(Fly[k]) then Fly[k]=O.fly[k] end
end
end
Fly.speed=mc(Fly.speed,10,300)
Fly.accel=mc(Fly.accel,2,20)
if Fly.mode~="Level" then Fly.mode="Camera" end
Fly.refresh=function() end
Fly.showPanel=function() end
Fly.save=function()
O.fly={speed=Fly.speed,mode=Fly.mode,accel=Fly.accel,tilt=Fly.tilt,keys=Fly.keys}
W()
end

-- [v4.9.1] PRO FLIGHT ANIMATION (procedural, R15 + R6) ---------------------------------------
-- The default Animate script / Animator would overwrite our joint poses every frame, so while flying
-- we pause it, stop its tracks and drive the Motor6D joints ourselves.
local FlyAnim={enabled=O.flyAnim~=false,style=(O.flyStyle=="Wings" or O.flyStyle=="Ninja" or O.flyStyle=="Jet") and O.flyStyle or "Superman",
active=false,frozen=false,w=0,target=0,bobV=0,t0=0,joints=nil,trails=nil,lastVel=Vector3.zero,
P={f=0,b=0,s=0,u=0,d=0,v=0,boost=0,ac=0,c=0,hp=0,hy=0}}
FlyAnim.useRep=O.flyRep~=false
FlyAnim.pack=(O.flyPack=="Superhero" or O.flyPack=="Levitation" or O.flyPack=="Astronaut" or O.flyPack=="Ninja" or O.flyPack=="Game" or O.flyPack=="Default") and O.flyPack or "Auto"
FlyAnim.custom=tostring(O.flyCustom or "")
FlyAnim.trailsOn=O.flyTrails~=false
FlyAnim.fxOn=O.flyFx~=false
FlyAnim.fovOn=O.flyFov~=false
do
local FA_ALIAS={["Left Shoulder"]="LeftShoulder",["Right Shoulder"]="RightShoulder",["Left Hip"]="LeftHip",["Right Hip"]="RightHip",RootJoint="Waist"}
local FA_KEYS={Waist=true,Neck=true,LeftShoulder=true,RightShoulder=true,LeftElbow=true,RightElbow=true,LeftHip=true,RightHip=true,LeftKnee=true,RightKnee=true,LeftAnkle=true,RightAnkle=true}
local function faCollect(char)
local list={}
-- pass 1: exact names (so R15 "Waist" is never replaced by "RootJoint")
for _,m in char:GetDescendants() do
if m:IsA("Motor6D") and FA_KEYS[m.Name] and not list[m.Name] then
local rc=m.C0-m.C0.Position
list[m.Name]={m=m,rc=rc,inv=rc:Inverse()}
end
end
-- pass 2: R6 / alias names, only for joints still missing
for _,m in char:GetDescendants() do
if m:IsA("Motor6D") then
local key=FA_ALIAS[m.Name]
if key and FA_KEYS[key] and not list[key] then
local rc=m.C0-m.C0.Position
list[key]={m=m,rc=rc,inv=rc:Inverse()}
end
end
end
return list
end
local function faStopTracks(char)
local hum=char and char:FindFirstChildOfClass("Humanoid")
if not hum then return end
local an=hum:FindFirstChildOfClass("Animator")
local ok,list=pcall(function() return (an or hum):GetPlayingAnimationTracks() end)
if ok and list then
for _,tr in list do
if not (FlyAnim.repSet and FlyAnim.repSet[tr]) then pcall(function() tr:Stop(0) end) end
end
end
end
local function faFreeze(char)
if FlyAnim.frozen then return end
FlyAnim.frozen=true
local an=char:FindFirstChild("Animate")
if an and (an:IsA("LocalScript") or an:IsA("Script")) then
FlyAnim.animScript=an
FlyAnim.animWas=an.Disabled
an.Disabled=true
end
faStopTracks(char)
local hum=char:FindFirstChildOfClass("Humanoid")
local an2=hum and hum:FindFirstChildOfClass("Animator")
if FlyAnim.apConn then FlyAnim.apConn:Disconnect() FlyAnim.apConn=nil end
if an2 then
FlyAnim.apConn=an2.AnimationPlayed:Connect(function(tr) if FlyAnim.frozen and not (FlyAnim.repSet and FlyAnim.repSet[tr]) then pcall(function() tr:Stop(0) end) end end)
end
end
local function faThaw()
if not FlyAnim.frozen then return end
FlyAnim.frozen=false
if FlyAnim.apConn then FlyAnim.apConn:Disconnect() FlyAnim.apConn=nil end
local an=FlyAnim.animScript
FlyAnim.animScript=nil
if an and an.Parent and FlyAnim.animWas==false then
pcall(function() an.Disabled=false end)
end
end
local function faTrails(char,root)
local out={}
if FlyAnim.trailsOn==false then return out end
local names={"LeftHand","RightHand","LeftFoot","RightFoot"}
local r6={"Left Arm","Right Arm","Left Leg","Right Leg"}
for i=1,4 do
local part=char:FindFirstChild(names[i]) or char:FindFirstChild(r6[i])
if part and part:IsA("BasePart") then
local sz=part.Size
local off=-sz.Y*0.45
local a0=z("Attachment",{Name="RSBTrailA",Position=Vector3.new(-sz.X*0.5,off,0),Parent=part})
local a1=z("Attachment",{Name="RSBTrailB",Position=Vector3.new(sz.X*0.5,off,0),Parent=part})
local tr=z("Trail",{
Name="RSBLimbTrail",Attachment0=a0,Attachment1=a1,Lifetime=0.32,MinLength=0.04,FaceCamera=true,
LightEmission=0.5,Enabled=false,
Color=ColorSequence.new(j.Accent:Lerp(j.White,0.55),j.Accent:Lerp(j.Black,0.2)),
Transparency=NumberSequence.new({NK(0,0.4),NK(0.6,0.78),NK(1,1)}),
WidthScale=NumberSequence.new({NK(0,1),NK(1,0.2)}),Parent=part,
})
out[#out+1]=a0 out[#out+1]=a1 out[#out+1]=tr
end
end
return out
end
-- [v0.8] REAL animation tracks (replicated by Roblox) so every other player sees the flight pose.
-- Joint writes (Motor6D.Transform) only exist on this client, which is why others saw a stiff body before.
local PACKS={
Superhero={hover={"616111295","616113536"},move={"616108001","616115533"},up={"616115533"},down={"616108001"}},
Levitation={hover={"616006778","616008087"},move={"616013216","616005863"},up={"616008936"},down={"616005863"}},
Astronaut={hover={"891621366","891633237"},move={"891617961","891627522"},up={"891627522"},down={"891617961"}},
Ninja={hover={"656117400","656118341"},move={"656115606","656117878"},up={"656117878"},down={"656115606"}},
Default={hover={"507767968"},move={"507767968"},up={"507765000"},down={"507767968"}},
}
local AUTO={"Superhero","Levitation","Astronaut","Ninja","Game","Default"}
local ROLES={"hover","move","up","down"}
local function faLoad(an,ids)
for _,id in ipairs(ids) do
local aid=tostring(id)
if not aid:find("://",1,true) then aid="rbxassetid://"..aid end
local a=Instance.new("Animation")
a.AnimationId=aid
local ok,tr=pcall(function() return an:LoadAnimation(a) end)
if ok and tr then
local w=0
while tr.Length==0 and w<1.2 do
task.wait(0.05)
w+=0.05
end
if tr.Length>0 then
tr.Priority=Enum.AnimationPriority.Action4
tr.Looped=true
return tr
end
pcall(function() tr:Destroy() end)
end
end
return nil
end
-- the game's own Animate script always has playable animations: use them as a guaranteed pack
local function faGamePack(char)
local an=char:FindFirstChild("Animate")
if not an then return nil end
local function g(folder)
local f=an:FindFirstChild(folder)
local a=f and f:FindFirstChildWhichIsA("Animation")
if a and a.AnimationId~="" then return {a.AnimationId} end
return nil
end
local fall,jump,idle=g("fall"),g("jump"),g("idle")
if not (fall or jump or idle) then return nil end
return {hover=idle or fall or jump,move=fall or jump or idle,up=jump or fall or idle,down=fall or jump or idle}
end
local function faLoadPack(an,pack)
local res,pending={},0
for _,role in ipairs(ROLES) do
local ids=pack[role]
if ids then
pending+=1
task.spawn(function()
res[role]=faLoad(an,ids)
pending-=1
end)
end
end
local w=0
while pending>0 and w<5 do
task.wait(0.05)
w+=0.05
end
return res
end
local function faRepStop()
FlyAnim.repGen=(FlyAnim.repGen or 0)+1
local r=FlyAnim.rep
FlyAnim.rep=nil
FlyAnim.repReady=false
if r then
for _,t in ipairs(r.uniq) do pcall(function() t:Stop(0.3) end) end
end
end
local function faRepStart(char)
faRepStop()
if not FlyAnim.useRep then return end
local gen=FlyAnim.repGen
task.spawn(function()
local hum=char:FindFirstChildOfClass("Humanoid")
if not hum then return end
local cid={}
for n in tostring(FlyAnim.custom or ""):gmatch("%d+") do cid[#cid+1]=n end
if hum.RigType==Enum.HumanoidRigType.R6 and #cid==0 then
F("Fly animation","R6 character: set a Custom pose ID so others can see it","warn")
return
end
local an=hum:FindFirstChildOfClass("Animator")
if not an then
an=Instance.new("Animator")
an.Parent=hum
end
local res,picked
if #cid>0 then
local p
if #cid==1 then p={hover={cid[1]},move={cid[1]},up={cid[1]},down={cid[1]}}
elseif #cid==2 then p={hover={cid[1]},move={cid[2]},up={cid[2]},down={cid[2]}}
else p={hover={cid[1]},move={cid[2]},up={cid[3]},down={cid[4] or cid[2]}} end
res=faLoadPack(an,p)
picked="Custom"
else
local order={}
if FlyAnim.pack=="Auto" then
if O.flyAutoOK then order[#order+1]=O.flyAutoOK end
for _,n in ipairs(AUTO) do
if n~=O.flyAutoOK then order[#order+1]=n end
end
else
order[1]=FlyAnim.pack
end
for _,n in ipairs(order) do
if gen~=FlyAnim.repGen then return end
local p=(n=="Game") and faGamePack(char) or PACKS[n]
if p then
local r=faLoadPack(an,p)
if r.hover or r.move then
res,picked=r,n
break
end
end
end
end
if gen~=FlyAnim.repGen or not FlyAnim.active or not char.Parent then
for _,t in pairs(res or {}) do pcall(function() t:Destroy() end) end
return
end
if not res or not (res.hover or res.move) then
F("Fly animation","Pose could not load - try Auto, another pack or a Custom pose ID","warn")
return
end
local tr={hover=res.hover or res.move,move=res.move or res.hover}
tr.up=res.up or tr.move
tr.down=res.down or tr.move
local uniq,seen={},{}
for _,role in ipairs(ROLES) do
local t=tr[role]
if not seen[t] then
seen[t]=true
uniq[#uniq+1]=t
end
end
FlyAnim.repSet={}
for _,t in ipairs(uniq) do FlyAnim.repSet[t]=true end
FlyAnim.rep={tr=tr,uniq=uniq,w={},cur={hover=1,move=0,up=0,down=0},sp=0}
for _,t in ipairs(uniq) do t:Play(0.3,(t==tr.hover) and 1 or 0.001,1) end
FlyAnim.repReady=true
if picked~="Custom" and FlyAnim.pack=="Auto" and O.flyAutoOK~=picked then
O.flyAutoOK=picked
W()
end
if FlyAnim.lastPicked~=picked then
FlyAnim.lastPicked=picked
F("Fly animation","Pose ready: "..picked.." - everyone can see it","success")
end
end)
end
local function faRing(cf,col,s0,s1,dur,tr0)
local ok=pcall(function()
local ring=Instance.new("Part")
ring.Anchored=true
ring.CanCollide=false
ring.CanQuery=false
ring.CanTouch=false
ring.CastShadow=false
ring.Shape=Enum.PartType.Cylinder
ring.Material=Enum.Material.Neon
ring.Color=col
ring.Transparency=tr0 or 0.35
ring.Size=Vector3.new(0.25,s0,s0)
ring.CFrame=cf
ring.Parent=Workspace
dU.TS:Create(ring,TweenInfo.new(dur,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=Vector3.new(0.05,s1,s1),Transparency=1}):Play()
task.delay(dur+0.15,function() pcall(function() ring:Destroy() end) end)
end)
return ok
end
local function faFxStop()
local fx=FlyAnim.fx
FlyAnim.fx=nil
if fx then
for _,o in {fx.em,fx.lt,fx.part} do pcall(function() o:Destroy() end) end
end
local cam=ck()
local base=FlyAnim.fovBase
FlyAnim.fovBase=nil
if base and cam and FlyAnim.fovSet and math.abs(cam.FieldOfView-FlyAnim.fovSet)<1.5 then
pcall(function() dU.TS:Create(cam,TweenInfo.new(0.45,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{FieldOfView=base}):Play() end)
end
FlyAnim.fovSet,FlyAnim.fovAppl,FlyAnim.fovKick,FlyAnim.boostOn=nil,nil,nil,false
end
local function faFxStart(root)
faFxStop()
local tk=FlyAnim.takeoff
FlyAnim.takeoff=false
if FlyAnim.fxOn==false then return end
pcall(function()
local fx={}
local part=Instance.new("Part")
part.Name="RSBFxPart"
part.Anchored=true
part.CanCollide=false
part.CanQuery=false
part.CanTouch=false
part.Transparency=1
part.Size=Vector3.new(8,8,8)
part.CFrame=root.CFrame
part.Parent=Workspace
local att=Instance.new("Attachment")
att.Parent=part
local em=Instance.new("ParticleEmitter")
em.Name="RSBWind"
em.Rate=0
em.Lifetime=NumberRange.new(0.35,0.55)
em.Speed=NumberRange.new(0,3)
em.Shape=Enum.ParticleEmitterShape.Sphere
em.ShapeStyle=Enum.ParticleEmitterShapeStyle.Surface
em.ShapeInOut=Enum.ParticleEmitterShapeInOut.Outward
em.LockedToPart=false
em.Orientation=Enum.ParticleOrientation.VelocityParallel
em.LightEmission=0.6
em.Size=NumberSequence.new({NK(0,0.45),NK(1,0)})
em.Transparency=NumberSequence.new({NK(0,0.75),NK(0.25,0.4),NK(1,1)})
em.Color=ColorSequence.new(j.White,j.Accent:Lerp(j.White,0.55))
em.Parent=att
local lt=Instance.new("PointLight")
lt.Name="RSBGlow"
lt.Range=12
lt.Brightness=0
lt.Shadows=false
lt.Color=j.Accent:Lerp(j.White,0.3)
lt.Parent=root
fx.part,fx.em,fx.lt=part,em,lt
FlyAnim.fx=fx
if tk then
faRing(CFrame.new(root.Position-Vector3.new(0,2.6,0))*CFrame.Angles(0,0,math.pi/2),j.Accent:Lerp(j.White,0.4),2,26,0.6,0.4)
end
end)
end
local function faFxStep(root,dt,P,w)
local fx=FlyAnim.fx
if fx and fx.part.Parent and root then
fx.part.CFrame=root.CFrame
local vel=Fly.vel or Vector3.zero
local sp=vel.Magnitude
local on=P.v>0.4 and w>0.5
fx.em.Rate=on and mc((P.v-0.35)/0.65,0,1)*(70+P.boost*70) or 0
if sp>2 then fx.em.Acceleration=-(vel/sp)*(30+sp*1.2) end
fx.lt.Brightness=(0.5+P.v*1.1+P.boost*0.8)*w
fx.lt.Range=10+P.v*8+P.boost*6
local bo=P.boost>0.55
if bo and not FlyAnim.boostOn and sp>2 then
local d=vel/sp
faRing(CFrame.lookAt(root.Position,root.Position+d)*CFrame.Angles(0,math.pi/2,0),j.White:Lerp(j.Accent,0.5),3,48,0.6,0.25)
end
FlyAnim.boostOn=bo
end
-- speed FOV kick (re-bases itself if the player / game changes the FOV meanwhile)
local cam=ck()
if cam and FlyAnim.fovOn~=false then
local want=(P.v*9+P.boost*7)*w
FlyAnim.fovKick=(FlyAnim.fovKick or 0)+(want-(FlyAnim.fovKick or 0))*(1-math.exp(-4*dt))
local cur=cam.FieldOfView
if FlyAnim.fovBase==nil or (FlyAnim.fovSet and math.abs(cur-FlyAnim.fovSet)>0.6) then
FlyAnim.fovBase=cur-(FlyAnim.fovAppl or 0)
end
local val=mc(FlyAnim.fovBase+FlyAnim.fovKick,30,120)
cam.FieldOfView=val
FlyAnim.fovSet,FlyAnim.fovAppl=val,FlyAnim.fovKick
end
end
local function faSolve(P,t,st)
local hv=mc(1-(P.f+P.b+P.u+P.d),0,1)
local tot=hv+P.f+P.b+P.u+P.d
local function m5(h,f,b,u,d) return (h*hv+f*P.f+b*P.b+u*P.u+d*P.d)/tot end
-- all motion below is slow, low-amplitude sine: no fast flutter, so legs never shake
local bob=math.sin(t*1.9)
local bob2=math.sin(t*1.9+1.3)
local v=P.v
local bst=P.boost
local kw=t*(3+v*2.5)
local kick=math.sin(kw)*(0.02+v*0.035)
local raise=m5(0.22+bob*0.05,2.95-0.12*bst,-0.4,2.45,-0.2)
local spread=m5(0.5+bob*0.04,0.14-0.09*bst,0.38,0.3,0.32)
local elbow=m5(0.5+bob2*0.06,0.06,0.7,0.15,0.8)
local hipL=m5(0.2+bob*0.06,-0.05+kick,0.55,-0.08,0.5)
local hipR=m5(0.12+math.sin(t*1.9+1)*0.06,-0.05-kick,0.55,-0.08,0.5)
local kneeL=m5(0.3+0.06*math.sin(t*1.9+0.5),0.07+0.03*math.sin(kw+0.8),0.5,0.1,0.9)
local kneeR=m5(0.25+0.06*math.sin(t*1.9+1.5),0.07+0.03*math.sin(kw+0.8+math.pi),0.5,0.1,0.9)
local ankle=m5(-0.2,-0.65,-0.1,-0.5,0)
local arch=m5(0,0.18,-0.1,0.12,-0.05)+bst*0.06
if st=="Wings" then
local flap=math.sin(t*(3.2+v*4))
raise=m5(0.05,-0.3,0.2,0.1,0)
spread=1.15+flap*(0.28+0.12*v)
elbow=0.12+(1-flap)*0.1
hipL=m5(0.1+bob*0.05,-0.04,0.3,-0.06,0.3)
hipR=hipL
kneeL=m5(0.15,0.08,0.3,0.06,0.5)
kneeR=kneeL
ankle=-0.3
arch=m5(0,0.12,-0.05,0.1,0)
elseif st=="Ninja" then
raise=m5(-0.25,-1.0,-0.2,-0.7,-0.5)
spread=m5(0.15,0.1,0.2,0.1,0.2)
elbow=m5(0.2,0.05,0.3,0.05,0.3)
hipL=m5(0.08,-0.1,0.3,-0.12,0.3)
hipR=hipL
kneeL=m5(0.1,0.05,0.3,0.05,0.5)
kneeR=kneeL
ankle=m5(-0.2,-0.7,-0.1,-0.5,0)
arch=m5(0,0.24,-0.05,0.16,0)+bst*0.08
elseif st=="Jet" then
-- sleek: arms tucked along the body, legs together, toes pointed
raise=m5(-0.05,-0.55,-0.15,-0.6,-0.3)
spread=m5(0.1,0.08,0.18,0.1,0.18)
elbow=m5(0.05,0.03,0.1,0.03,0.1)
hipL=m5(0.04,-0.03+kick*0.3,0.3,-0.05,0.3)
hipR=hipL
kneeL=m5(0.06,0.03,0.2,0.04,0.4)
kneeR=kneeL
ankle=m5(-0.55,-0.85,-0.2,-0.7,0)
arch=m5(0,0.22,-0.05,0.15,0)+bst*0.1
end
-- anticipation crouch at take-off
local c=P.c
if c>0 then
raise=raise*(1-c)-0.4*c
spread=spread*(1-c)+0.3*c
elbow=elbow*(1-c)+0.5*c
hipL=hipL*(1-c)+0.95*c
hipR=hipR*(1-c)+0.95*c
kneeL=kneeL*(1-c)+1.3*c
kneeR=kneeR*(1-c)+1.3*c
arch=arch*(1-c)-0.25*c
end
-- secondary motion (heavily smoothed, small)
raise=raise-P.ac*0.15
local raiseL=raise+P.s*0.4
local raiseR=raise-P.s*0.4
local roll=-P.s*0.1
-- head looks exactly where the camera looks (P.hp / P.hy are camera angles relative to the torso)
local look=(P.hp or 0)-arch+0.02*bob
local yaw=P.hy or 0
local out={}
out.LeftShoulder=CFrame.Angles(raiseL,0,0)*CFrame.Angles(0,0,-spread)
out.RightShoulder=CFrame.Angles(raiseR,0,0)*CFrame.Angles(0,0,spread)
out.LeftElbow=CFrame.Angles(elbow,0,0)
out.RightElbow=CFrame.Angles(elbow,0,0)
out.LeftHip=CFrame.Angles(hipL,0,0)*CFrame.Angles(0,0,-0.05)
out.RightHip=CFrame.Angles(hipR,0,0)*CFrame.Angles(0,0,0.05)
out.LeftKnee=CFrame.Angles(-kneeL,0,0)
out.RightKnee=CFrame.Angles(-kneeR,0,0)
out.LeftAnkle=CFrame.Angles(ankle,0,0)
out.RightAnkle=CFrame.Angles(ankle,0,0)
out.Neck=CFrame.Angles(look,yaw,0)
out.Waist=CFrame.Angles(arch,0,roll)
return out
end
FlyAnim.start=function()
if not FlyAnim.enabled then return end
local char=player.Character
local root=char and char:FindFirstChild("HumanoidRootPart")
if not root then return end
if FlyAnim.trails then for _,o in FlyAnim.trails do pcall(function() o:Destroy() end) end FlyAnim.trails=nil end
FlyAnim.joints=faCollect(char)
FlyAnim.trails=faTrails(char,root)
faFreeze(char)
if not FlyAnim.active or FlyAnim.target==0 then
FlyAnim.t0=os.clock()
FlyAnim.lastVel=Vector3.zero
FlyAnim.takeoff=true
end
FlyAnim.target=1
FlyAnim.active=true
faRepStart(char)
faFxStart(root)
end
FlyAnim.stop=function()
FlyAnim.target=0
FlyAnim.bobV=0
end
local function faRelease()
faRepStop()
faFxStop()
FlyAnim.active=false
FlyAnim.w=0
FlyAnim.joints=nil
faThaw()
if FlyAnim.trails then for _,o in FlyAnim.trails do pcall(function() o:Destroy() end) end FlyAnim.trails=nil end
for k in FlyAnim.P do FlyAnim.P[k]=0 end
end
FlyAnim.release=faRelease
local function faApply()
local FA=FlyAnim
if not FA.active or not FA.joints or not FA.pose then return end
if FA.useRep and FA.repReady then return end
local w=FA.w
for key,jt in FA.joints do
local m=jt.m
local rb=FA.pose[key]
if rb and m.Parent then
m.Transform=CFrame.identity:Lerp(jt.inv*rb*jt.rc,w)
end
end
end
local function faStep(dt)
local FA=FlyAnim
if not FA.active then return end
local char=player.Character
local root=aJ()
if not root or not char or not FA.joints then faRelease() return end
dt=mc(dt,0.001,0.1)
if FA.frozen then faStopTracks(char) end
FA.w=FA.w+(FA.target-FA.w)*(1-math.exp(-7*dt))
if FA.target==0 and FA.w<0.01 then faRelease() return end
local P=FA.P
local cam=ck()
local tf,tbk,ts,tu,td,tspd,tb,tac,thp,thy=0,0,0,0,0,0,0,0,0,0
if cam and Fly.enabled then
local look=cam.CFrame.LookVector
local flat=Vector3.new(look.X,0,look.Z)
flat=(flat.Magnitude>0.01) and flat.Unit or Vector3.new(0,0,-1)
local right=flat:Cross(Vector3.yAxis)
local ref=mx(Fly.speed,1)
local vel=Fly.vel
local lean=Fly.leanS or 0
local fN=mc(vel:Dot(flat)/ref,-1,1)
local sN=mc(vel:Dot(right)/ref,-1,1)
local uN=mc(vel.Y/ref,-1,1)
tf=mc(lean*1.1,0,1)
tbk=mc((-fN-0.08)/0.5,0,1)*(1-lean)
tu=mc((uN-0.1)/0.5,0,1)*(1-lean)
td=mc((-uN-0.1)/0.5,0,1)*(1-lean)
ts=sN
tspd=mc(vel.Magnitude/ref,0,1)
tb=mc((vel.Magnitude/ref-1)/0.8,0,1)
local a=Fly.aim or flat
tac=mc(((vel-FA.lastVel)/dt):Dot(a)/(ref*8),-1,1)
FA.lastVel=vel
-- head angles that make the face point along the camera look vector
local lv=root.CFrame:VectorToObjectSpace(look)
thy=mc(math.asin(mc(-lv.X,-1,1)),-1.1,1.1)
thp=mc(math.atan2(lv.Y,-lv.Z),-0.7,1.5)
end
local k=1-math.exp(-5*dt)
P.f+=(tf-P.f)*k
P.b+=(tbk-P.b)*k
P.u+=(tu-P.u)*k
P.d+=(td-P.d)*k
P.s+=(ts-P.s)*k
P.v+=(tspd-P.v)*k
P.boost+=(tb-P.boost)*k
P.ac+=(tac-P.ac)*(1-math.exp(-3*dt))
local kh=1-math.exp(-12*dt)
P.hp+=(thp-P.hp)*kh
P.hy+=(thy-P.hy)*kh
local t=os.clock()
P.c=mx(0,1-(t-FA.t0)/0.45)
P.c=P.c*P.c
local pose=faSolve(P,t,FA.style)
local w=FA.w
local hv=mc(1-(P.f+P.b+P.u+P.d),0,1)
FA.bobV=math.sin(t*1.9)*1.2*hv*w
FA.pose=pose
local rp=FA.rep
if rp and FA.repReady then
-- hover / forward / ascend / descend poses blended by the real flight state (all tracks replicate)
local m=mc(P.v*1.5-0.25+P.f*0.2,0,1)
local vy=(Fly.vel or Vector3.zero).Y
local upT=mc(vy/28,0,1)*(1-m*0.5)
local dnT=mc(-vy/28,0,1)*(1-m*0.5)
local mvT=m*(1-mx(upT,dnT)*0.4)
local hvT=mx(1-m-mx(upT,dnT),0)
local tgt={hover=hvT,move=mvT,up=upT,down=dnT}
local sum=hvT+mvT+upT+dnT
if sum<0.001 then
tgt.hover=1
sum=1
end
local k2=1-math.exp(-7*dt)
local per={}
for _,role in ipairs(ROLES) do
rp.cur[role]+=(tgt[role]/sum-rp.cur[role])*k2
local trk=rp.tr[role]
per[trk]=(per[trk] or 0)+rp.cur[role]
end
for trk,wt in pairs(per) do
wt=mx(wt,0.001)
if math.abs(wt-(rp.w[trk] or -1))>0.02 then
rp.w[trk]=wt
pcall(function() trk:AdjustWeight(wt,0.05) end)
end
end
local sp=1+P.boost*0.35
if math.abs(sp-rp.sp)>0.05 then
rp.sp=sp
pcall(function() rp.tr.move:AdjustSpeed(sp) end)
end
end
faApply()
if FA.trails then
local on=P.v>0.4 and w>0.5
for _,o in FA.trails do
if o:IsA("Trail") then o.Enabled=on end
end
end
pcall(faFxStep,root,dt,P,w)
end
Q(dU.RS.RenderStepped:Connect(faStep))
Q(RunService.Stepped:Connect(function(_,dt) if FlyAnim.active and FlyAnim.frozen then faStopTracks(player.Character) end faApply() end))
Q(RunService.Heartbeat:Connect(faApply))
pcall(function() Q(RunService.PreAnimation:Connect(faApply)) end)
pcall(function() Q(RunService.PostSimulation:Connect(faApply)) end)
Q({Disconnect=function() pcall(faThaw) end})
end
-- -------------------------------------------------------------------------------------------
local function cz()
Fly.enabled=false
pcall(FlyAnim.stop)
Fly.vel=Vector3.zero
Fly.inDir,Fly.hd,Fly.pt,Fly.rl=Vector3.zero,nil,0,0
Fly.prevHd=nil
Fly.ori,Fly.leanS,Fly.aim=nil,0,nil
Fly.kUp,Fly.kDown,Fly.kBoost=false,false,false
-- [FIX] restore humanoid + stand the character upright again after flying
local fh,fr=Fly.hum,Fly.root
Fly.hum,Fly.root=nil,nil
if fr and fr.Parent then
pcall(function()
fr.AssemblyLinearVelocity=Vector3.zero
fr.AssemblyAngularVelocity=Vector3.zero
local lk=fr.CFrame.LookVector
local fl=Vector3.new(lk.X,0,lk.Z)
if fl.Magnitude>0.01 then fr.CFrame=CFrame.lookAt(fr.Position,fr.Position+fl.Unit) end
end)
end
if fh and fh.Parent then
pcall(function()
fh.PlatformStand=Fly.wasPS==true
fh.AutoRotate=Fly.wasAR~=false
if Fly.wasPS~=true then fh:ChangeState(Enum.HumanoidStateType.GettingUp) end
end)
end
if Fly.conn then Fly.conn:Disconnect() Fly.conn=nil end
if Fly.lv then Fly.lv:Destroy() Fly.lv=nil end
if Fly.ao then Fly.ao:Destroy() Fly.ao=nil end
if Fly.att then Fly.att:Destroy() Fly.att=nil end
pcall(Fly.refresh)
end
local function fa()
local root,hum=aJ(),ag()
if not (root and hum) then return false end
cz()
Fly.enabled=true
pcall(FlyAnim.start)
-- [FIX] stop the Humanoid from fighting the flight forces (ground snap, auto-rotate, state changes)
Fly.hum,Fly.root=hum,root
Fly.wasPS,Fly.wasAR=hum.PlatformStand,hum.AutoRotate
pcall(function() hum.AutoRotate=false hum.PlatformStand=true end)
Fly.att=z("Attachment",{Name="RSBFlyAtt",Parent=root})
Fly.lv=z("LinearVelocity",{
Attachment0=Fly.att,MaxForce=math.huge,RelativeTo=Enum.ActuatorRelativeTo.World,
VelocityConstraintMode=Enum.VelocityConstraintMode.Vector,VectorVelocity=Vector3.zero,Parent=root,
})
Fly.ao=z("AlignOrientation",{
Mode=Enum.OrientationAlignmentMode.OneAttachment,Attachment0=Fly.att,MaxTorque=math.huge,
Responsiveness=35,Parent=root,
})
pcall(function() hum:ChangeState(Enum.HumanoidStateType.Freefall) end)
Fly.conn=dU.RS.RenderStepped:Connect(function(dt)
if not (Fly.lv and Fly.ao and root.Parent) or hum.Health<=0 then
cz()
if UI.fly then UI.fly.Set(false,true) end
return
end
dt=mc(dt,0.001,0.1)
local cam=ck()
if not cam then return end
local look=cam.CFrame.LookVector
local flat=Vector3.new(look.X,0,look.Z)
flat=(flat.Magnitude>0.01) and flat.Unit or Vector3.new(0,0,-1)
local right=flat:Cross(Vector3.yAxis)
local m=hum.MoveDirection
local f,r=m:Dot(flat),m:Dot(right)
local dir=(Fly.mode=="Camera" and look or flat)*f+right*r
local v=((Fly.up or Fly.kUp) and 1 or 0)-((Fly.down or Fly.kDown) and 1 or 0)
dir+=Vector3.new(0,v,0)
if dir.Magnitude>1 then dir=dir.Unit end
local top=Fly.speed*((Fly.boost or Fly.kBoost) and 1.8 or 1)
if D.snapCap and top>D.snapCap then top=D.snapCap end
-- smooth the input first (no jerks on key / stick changes), then ease the velocity
Fly.inDir=(Fly.inDir or Vector3.zero):Lerp(dir,1-math.exp(-16*dt))
local rate=Fly.accel*((dir.Magnitude<0.01) and 0.85 or 1)
Fly.vel=Fly.vel:Lerp(Fly.inDir*top,1-math.exp(-rate*dt))
Fly.lv.VectorVelocity=Fly.vel+Vector3.new(0,FlyAnim.bobV or 0,0)
-- [FIX] keep the character stable even if the game resets its state / bumps into parts
if not hum.PlatformStand then hum.PlatformStand=true end
if hum.AutoRotate then hum.AutoRotate=false end
root.AssemblyAngularVelocity=Vector3.zero
local ref=mx(top,1)
local aim=(Fly.mode=="Camera") and look or flat
Fly.aim=aim
local hd=(Fly.hd or flat):Lerp(flat,1-math.exp(-14*dt))
hd=(hd.Magnitude>0.01) and hd.Unit or flat
Fly.hd=hd
local maxLean=FlyAnim.enabled and (FlyAnim.style=="Wings" and 0.75 or 1.38) or 0.66
if not Fly.tilt then maxLean=0.3 end
local fwd=mc(Fly.vel:Dot(aim)/ref,0,1)
Fly.leanS=(Fly.leanS or 0)+(fwd-(Fly.leanS or 0))*(1-math.exp(-6*dt))
local frac=mc(Fly.leanS*maxLean/(math.pi/2),0,1)
local sideN=mc(Fly.vel:Dot(right)/ref,-1,1)
local yawRate=0
if Fly.prevHd then yawRate=-(Fly.prevHd:Cross(hd)).Y/dt end
Fly.prevHd=hd
local bankT=mc(yawRate*0.18,-0.55,0.55)*Fly.leanS
Fly.rl=(Fly.rl or 0)+(sideN*0.5+bankT-(Fly.rl or 0))*(1-math.exp(-8*dt))
local upCF=CFrame.lookAt(Vector3.zero,hd)
local sinP=mc(aim.Y,-1,1)
local cosP=math.sqrt(1-sinP*sinP)
local chest=hd*sinP-Vector3.yAxis*cosP
local proneCF=CFrame.fromMatrix(Vector3.zero,aim:Cross(-chest),aim,-chest)
local target=upCF:Lerp(proneCF,frac)*CFrame.Angles(0,Fly.rl*frac,-Fly.rl*(1-frac))
Fly.ori=(Fly.ori or target):Lerp(target,1-math.exp(-11*dt))
Fly.ao.CFrame=Fly.ori
end)
return true
end
Fly.set=function(v)
if v then
if not fa() then
F("Fly","No character","warn")
end
else
cz()
end
if UI.fly then UI.fly.Set(Fly.enabled,true) end
Fly.refresh()
end
Q(dU.IS.InputBegan:Connect(function(input,af)
if af or not Fly.keys then return end
local k=input.KeyCode
if k==Enum.KeyCode.F then Fly.set(not Fly.enabled)
elseif k==Enum.KeyCode.E or k==Enum.KeyCode.Space then Fly.kUp=true
elseif k==Enum.KeyCode.Q or k==Enum.KeyCode.LeftControl then Fly.kDown=true
elseif k==Enum.KeyCode.LeftShift then Fly.kBoost=true end
end))
Q(dU.IS.InputEnded:Connect(function(input)
local k=input.KeyCode
if k==Enum.KeyCode.E or k==Enum.KeyCode.Space then Fly.kUp=false
elseif k==Enum.KeyCode.Q or k==Enum.KeyCode.LeftControl then Fly.kDown=false
elseif k==Enum.KeyCode.LeftShift then Fly.kBoost=false end
end))
Q(dU.IS.JumpRequest:Connect(function()
if fv.infJump then
local hum=ag()
if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end
end))
local function cE(en)
local hum=en:WaitForChild("Humanoid",10)
if not hum then return end
task.wait(0.15)
aq()
cz()
if UI.fly then UI.fly.Set(false,true) end
end
if player.Character then task.spawn(cE,player.Character) end
Q(player.CharacterAdded:Connect(cE))
local B,A,ct,bb,av,ac,aA,an,bn,bt,ay,aC,RENDER_NAME=(function()
local B,A,ct,bb,av,ac,aA,an,bn,bt,ay,aC,RENDER_NAME
local Camera=Workspace.CurrentCamera
Q(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() Camera=Workspace.CurrentCamera end))
local e4=dU.IS.TouchEnabled and not dU.IS.MouseEnabled
RENDER_NAME="RSB_Aim_Step"
pcall(function() dU.RS:UnbindFromRenderStep(RENDER_NAME) end)
B={
Enabled=false,
Mode=e4 and "Toggle" or "Hold",
StartOn=false,
FOV=160,MaxDistance=300,AimPart="Smart",Priority="Smart",
TeamCheck=true,WallCheck=true,IgnoreForceField=true,
IncludeNPCs=true,AllHumanoids=true,TargetTag="AimAssistTarget",
Sticky=true,StickyFOVMultiplier=1.35,SwitchMargin=0.7,
Strength=0.6,Magnetism=0.6,Smoothing=12,MaxTurnRate=300,Deadzone=0.75,EngageTime=0.1,
Prediction=false,ProjectileSpeed=450,PredictionScale=1,
ShowFOV=true,ShowMarker=true,ShowInfo=true,Debug=false,
ShowButton=false,ButtonScale=1,AutoFade=true,
Stability=0.7,YieldInput=true,IgnoreDead=true,
ESPCorners=true,ESPSkeleton=true,ESPHeadDot=true,ESPArrows=true,ESPHealthText=true,ESPTool=true,
ESP=false,ESPHighlight=true,ESPNames=true,ESPHealth=true,ESPDistance=true,
ESPTeamColors=true,ESPShowTeammates=true,ESPMaxDistance=1000,ESPNPCs=true,ESPSelf=false,
ESPBoxes=true,ESPTracers=false,ESPVisible=true,ESPTracerFrom="Bottom",
}
if type(O.aim)=="table" then
for k,v in O.aim do
if B[k]~=nil and type(B[k])==type(v) then B[k]=v end
end
end
-- [v4.9] AIM assist + its floating button always start OFF on every launch (turn them on from the Aim tab)
B.Enabled,B.StartOn,B.ShowButton=false,false,true
function ac()
if not writefile then return end
O.aim=table.clone(B)
W()
end
local eB=Enum.UserInputType.MouseButton2
local e6=Enum.KeyCode.ButtonL2
local ey=Enum.KeyCode.F6
local dm=0.1
ct={
SOFT={Strength=0.35,Magnetism=0.3,Smoothing=8,MaxTurnRate=160,FOV=130,Deadzone=1.5,Prediction=false},
BALANCED={Strength=0.6,Magnetism=0.6,Smoothing=12,MaxTurnRate=300,FOV=160,Deadzone=0.75,Prediction=true},
STRONG={Strength=0.85,Magnetism=0.9,Smoothing=18,MaxTurnRate=560,FOV=220,Deadzone=0.4,Prediction=true},
ULTRA={Strength=1,Magnetism=1.2,Smoothing=30,MaxTurnRate=1100,FOV=280,Deadzone=0.15,Prediction=true},
}
bb={
Toggle="Tap the AIM button to turn assist on / off.",
Hold="Assist works while you hold AIM (RMB / L2).",
Always="Always on. Tap AIM to disable.",
OnTouch="Assist works while a finger is on the screen.",
}
A={
holding=false,toggled=(B.Mode=="Toggle" and B.StartOn),
target=nil,lockedAt=0,lastScan=0,rate=0,yield=0,seenAt=0,
}
local ar,worldTouchCount={},0
function bn()
if not B.Enabled then return false end
local b9=B.Mode
if b9=="Always" then return true
elseif b9=="Toggle" then return A.toggled
elseif b9=="OnTouch" then return worldTouchCount>0 end
return A.holding
end
function av(key)
if Bound[key] then Bound[key].Set(B[key],true) end
end
ay=z("ScreenGui",{
Name="RSB_Overlay",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=98,
ZIndexBehavior=dU.e2,Parent=bz,
})
co(ay)
local br=z("Frame",{
Name="FOV",AP=V2(0.5,0.5),BT=1,
Size=UO(B.FOV*2,B.FOV*2),Visible=false,Parent=ay,
})
z("UICorner",{CornerRadius=UD(1,0),Parent=br})
local a2=stroke(br,j.Sub,0.5,1.5)
local marker=z("Frame",{
Name="Marker",AP=V2(0.5,0.5),BT=1,
Size=UO(34,34),Visible=false,ZIndex=5,Parent=ay,
})
z("UICorner",{CornerRadius=UD(1,0),Parent=marker})
stroke(marker,j.Bad,0.05,2)
local mkSc=z("UIScale",{Parent=marker})
local e2=z("Frame",{
AP=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(4,4),
BC=j.Bad,ZIndex=6,Parent=marker,
})
z("UICorner",{CornerRadius=UD(1,0),Parent=e2})
for i=0,3 do
local a=math.rad(i*90)
local t=z("Frame",{
AP=V2(0.5,0.5),Position=UN(0.5,math.sin(a)*25,0.5,-math.cos(a)*25),
Size=(i%2==0) and UO(2,8) or UO(8,2),
BC=j.Bad,ZIndex=6,Parent=marker,
})
C(t,1)
end
local dK=z("Frame",{
Name="Chip",AP=V2(0.5,0),Position=UN(0.5,0,1,8),Size=UO(140,34),
BC=j.Dark,BT=0.2,ZIndex=6,Parent=marker,
})
C(dK,8)
stroke(dK,j.Bad,0.55,1)
local fl=z("TextLabel",{
BT=1,Position=UO(8,3),Size=UN(1,-16,0,16),Text="",
TC=j.Text,Font=FONT_M,TextSize=11,TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=dU.XL,ZIndex=7,Parent=dK,
})
local d9=z("Frame",{Position=UN(0,8,1,-10),Size=UN(1,-16,0,4),BC=j.Track,ZIndex=7,Parent=dK})
C(d9,2)
local hpFill=z("Frame",{Size=US(1,1),BC=j.Good,ZIndex=8,Parent=d9})
C(hpFill,2)
local cM=z("TextLabel",{
AP=V2(0,1),Position=UN(0,12,1,-12),Size=UO(420,34),
BC=j.Dark,BT=0.3,Text="",TC=j.Accent,Font=FONT_M,
TextSize=11,TextWrapped=true,Visible=false,ZIndex=30,Parent=ay,
})
C(cM,8)
local db={
Head={"Head"},
Torso={"UpperTorso","Torso","HumanoidRootPart"},
Closest={"Head","UpperTorso","Torso","LowerTorso","HumanoidRootPart"},
Smart={"Head","UpperTorso","Torso","LowerTorso","HumanoidRootPart"},
}
local a6=RaycastParams.new()
a6.FilterType=dU.e4
a6.IgnoreWater=true
a6.RespectCanCollide=true
local function bv(origin,target,aD)
local dl=target-origin
for _=1,3 do
a6.FilterDescendantsInstances=aD
local a9=Workspace:Raycast(origin,dl,a6)
if not a9 then return true end
local aU=a9.Instance
if aU.Transparency>=0.9 then
aD[#aD+1]=aU
else
return false
end
end
return false
end
local du,VIS_GRACE=0.07,0.14
local dX=setmetatable({},{__mode="k"})
-- [v0.18] true visual size of the target, from its own geometry - not a guess, not a fixed constant.
-- this is what lets the clamp below work the same on a 4-stud rig, a custom mesh, or a 40-stud boss.
local boxCache=setmetatable({},{__mode="k"})
local function modelRadius(model)
local c=boxCache[model]
local now=os.clock()
if c and now-c.t<0.6 then return c.r end
local r=(c and c.r) or 3.4
local ok,_,size=pcall(function() return model:GetBoundingBox() end)
if ok and size and size.Magnitude>0.5 then r=size.Magnitude*0.42 end
boxCache[model]={t=now,r=r}
return r
end
local function cj(origin,part,model)
local bw=os.clock()
local c=dX[model]
if c and c.part==part and bw-c.t<du then return c.vis end
local aD={model}
local en=player.Character
if en then aD[2]=en end
local aQ=part.Position
local vis=bv(origin,aQ,aD)
if not vis then
local cf,sz=part.CFrame,part.Size
local r,u=cf.RightVector*sz.X*0.42,cf.UpVector*sz.Y*0.42
vis=bv(origin,aQ+u,aD) or bv(origin,aQ+r,aD)
or bv(origin,aQ-r,aD) or bv(origin,aQ-u,aD)
end
if not c then c={} dX[model]=c end
c.t,c.part=bw,part
if vis then c.seen=bw end
c.vis=vis or (c.seen~=nil and bw-c.seen<VIS_GRACE)
return c.vis
end
local function dC(p)
local e5=player.Team
return e5~=nil and p.Team==e5
end
local aZ={seen=0,dead=0,ff=0,off=0,fov=0,dist=0,wall=0}
local function dS(model,a3,origin,fov,ae,gf)
if not model or not model.Parent then return nil end
aZ.seen+=1
local hum=model:FindFirstChildOfClass("Humanoid")
if not hum then return nil end
if B.IgnoreDead and (hum.Health<=0 or hum:GetState()==Enum.HumanoidStateType.Dead) then aZ.dead+=1 return nil end
if B.IgnoreForceField and model:FindFirstChildOfClass("ForceField") then aZ.ff+=1 return nil end
local root=model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
if root and (root.Position-origin).Magnitude>B.MaxDistance+8 then aZ.dist+=1 return nil end
local cp=B.AimPart
local bA=db[cp] or db.Smart
local gt=cp=="Closest" or cp=="Smart"
local gv=cp=="Smart"
local aw,bestPx,bestScore=nil,math.huge,math.huge
local cL,preferScore=nil,nil
for _,name in ipairs(bA) do
local part=model:FindFirstChild(name)
if part and part:IsA("BasePart") then
local vp,onScreen=Camera:WorldToViewportPoint(part.Position)
if onScreen then
local px=(V2(vp.X,vp.Y)-a3).Magnitude
local sc=px
if gv and name=="Head" then
sc+=((part.Position-origin).Magnitude<((ae and ae.Name=="Head") and 140 or 115)) and-14 or 20
end
if sc<bestScore then aw,bestPx,bestScore=part,px,sc end
if part==ae then cL,preferScore=px,sc end
end
if not gt then break end
end
end
if aw and cL and ae~=aw and preferScore<=bestScore+22 then
aw,bestPx=ae,cL
end
if not aw then aZ.off+=1 return nil end
if bestPx>fov and not (A.forced and A.forced.Character==model) then aZ.fov+=1 return nil end
local dist=(aw.Position-origin).Magnitude
if dist>B.MaxDistance then aZ.dist+=1 return nil end
if not gf and B.WallCheck and not cj(origin,aw,model) then
-- [v0.6] head hidden? fall back to any visible body part instead of dropping the target
local alt,apx
for _,name in ipairs(bA) do
local pp=model:FindFirstChild(name)
if pp and pp~=aw and pp:IsA("BasePart") and cj(origin,pp,model) then
local vp2,on2=Camera:WorldToViewportPoint(pp.Position)
if on2 then alt,apx=pp,(V2(vp2.X,vp2.Y)-a3).Magnitude break end
end
end
if not alt or apx>fov then aZ.wall+=1 return nil end
aw,bestPx=alt,apx
dist=(aw.Position-origin).Magnitude
end
local score
local pr=B.Priority
if pr=="Distance" then score=dist
elseif pr=="Health" then score=hum.Health
elseif pr=="Crosshair" then score=bestPx
else
local hp=hum.MaxHealth>0 and mc(hum.Health/hum.MaxHealth,0,1) or 1
score=bestPx+dist*0.1+hp*12
end
return {model=model,player=nil,hum=hum,part=aw,px=bestPx,dist=dist,score=score,vel=nil}
end
local b8,cy,humDirty={},{},true
local function b4(d)
if d:IsA("Humanoid") then
local m=d.Parent
if m and m:IsA("Model") then b8[m]=d humDirty=true end
end
end
for _,d in ipairs(Workspace:GetDescendants()) do b4(d) end
Q(Workspace.DescendantAdded:Connect(b4))
Q(Workspace.DescendantRemoving:Connect(function(d)
if d:IsA("Humanoid") then
for m,h in pairs(b8) do
if h==d then b8[m]=nil humDirty=true break end
end
end
end))
local function a8()
if humDirty then
humDirty=false
table.clear(cy)
for m in pairs(b8) do
if m.Parent then cy[#cy+1]=m else b8[m]=nil end
end
end
return cy
end
local bq=nil
local function d1(model,plr,a3,origin,fov,ae)
local info=dS(model,a3,origin,fov,ae,true)
if info and (bq==nil or info.score<bq.score) then
if B.WallCheck and not cj(origin,info.part,model) then
local alt
for _,name in ipairs(db[B.AimPart] or db.Smart) do
local pp=model:FindFirstChild(name)
if pp and pp~=info.part and pp:IsA("BasePart") and cj(origin,pp,model) then
local vp2,on2=Camera:WorldToViewportPoint(pp.Position)
if on2 then
local px2=(V2(vp2.X,vp2.Y)-a3).Magnitude
if px2<=fov then alt=pp info.px=px2 break end
end
end
end
if not alt then aZ.wall+=1 return end
info.part=alt
info.dist=(alt.Position-origin).Magnitude
end
info.player=plr
bq=info
end
end
local function d5(a3,origin,fov,ae)
bq=nil
for _,plr in ipairs(Players:GetPlayers()) do
if plr~=player and plr.Character and (not A.forced or plr==A.forced) and not (B.TeamCheck and dC(plr) and not A.forced) then
d1(plr.Character,plr,a3,origin,fov,ae)
end
end
if B.IncludeNPCs and not A.forced then
local list=B.AllHumanoids and a8() or CollectionService:GetTagged(B.TargetTag)
for _,aU in ipairs(list) do
if aU:IsA("Model") and aU~=player.Character and not Players:GetPlayerFromCharacter(aU) then
d1(aU,nil,a3,origin,fov,ae)
end
end
end
return bq
end
local function c5(info,origin)
local aQ=info.part.Position
if B.Prediction and B.ProjectileSpeed>0 then
local vel=info.velOK and info.vel or Vector3.zero
local t=info.dist/B.ProjectileSpeed
for _=1,2 do
local p=aQ+vel*t*B.PredictionScale
t=(p-origin).Magnitude/B.ProjectileSpeed
end
local ld=vel*t*B.PredictionScale
local cap=mc(modelRadius(info.model)*0.9,2,14)
if ld.Magnitude>cap then ld=ld.Unit*cap end
aQ+=ld
end
return aQ
end
local function cA()
local ga=dU.IS:GetLastInputType()
local eI=ga==dU.TH or ga.Name:sub(1,7)=="Gamepad"
if not eI and dU.IS.MouseEnabled and dU.IS.MouseBehavior~=Enum.MouseBehavior.LockCenter then
return dU.IS:GetMouseLocation()
end
return Camera.ViewportSize*0.5
end
local function stab(tg,pt,dt)
-- aim point is tracked relative to the target's root: animation jitter / part switching is filtered out,
-- while real movement of the target is followed with zero lag
local model=tg.model
local root=model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
if not root then A.aimModel=nil return pt end
local maxOff=modelRadius(model)
local off=pt-root.Position
if off.Magnitude>maxOff then off=off.Unit*maxOff end
if A.aimModel~=model or not A.aimOff or (off-A.aimOff).Magnitude>8 then
A.aimModel=model
A.aimOff=off
return root.Position+off
end
local rate=6+70*(1-mc(B.Stability,0,1))
A.aimOff=A.aimOff:Lerp(off,1-math.exp(-rate*dt))
if A.aimOff.Magnitude>maxOff then A.aimOff=A.aimOff.Unit*maxOff end
return root.Position+A.aimOff
end
local function eW(a3,f1,dt,e9,px)
local cf=Camera.CFrame
local origin=cf.Position
local fs=f1-origin
if fs.Magnitude<1e-3 then return false end
local ea=Camera:ViewportPointToRay(a3.X,a3.Y).Direction.Unit
local fC=fs.Unit
local fw=math.acos(mc(ea:Dot(fC),-1,1))
local dz=math.rad(B.Deadzone)
-- how fast is the player steering the camera by hand? (assist yields so the two never fight)
local user=0
if A.lastLook then
user=math.acos(mc(A.lastLook:Dot(cf.LookVector),-1,1))/mx(dt,1e-3)
end
local yt=(B.YieldInput and user>math.rad(90)) and 1 or 0
A.yield+=(yt-A.yield)*(1-math.exp(-10*dt))
if fw<=dz*0.4 then
A.rate*=math.exp(-14*dt)
return true
end
local soft=mc((fw-dz*0.4)/mx(dz*1.2,1e-4),0,1)
soft=soft*soft*(3-2*soft)
local f3=ea:Cross(fC)
if f3.Magnitude<1e-5 then return true end
local gp=1+B.Magnetism*(1-mc(px/mx(B.FOV,1),0,1))
local fm=math.min(B.Strength*gp,1)*(1-0.55*A.yield)
local f4=1-math.exp(-B.Smoothing*dt)
local want=math.min(fw*f4*fm*e9*soft,math.rad(B.MaxTurnRate)*dt)
-- angular-velocity smoothing removes frame-to-frame jerk (the "shaking")
-- cascaded (two-stage) low-pass: smooths the turn rate, then smooths that result again.
-- a single stage still lets frame-to-frame noise pass through faintly ("micro-shake"); the second
-- stage removes it without adding real lag, which is what makes high Stability feel rock solid.
local kr=1-math.exp(-(10+30*mc(B.Stability,0,1))*dt)
A.rate=(A.rate or 0)+(want/dt-(A.rate or 0))*kr
local kr2=1-math.exp(-(16+40*mc(B.Stability,0,1))*dt)
A.rate2=(A.rate2 or A.rate)+(A.rate-(A.rate2 or A.rate))*kr2
local turn=math.min(A.rate2*dt,fw*0.92)
if turn<=1e-5 then return true end
local el=CFrame.fromAxisAngle(f3.Unit,turn)*cf.LookVector
if math.abs(el.Unit.Y)>0.999 then return true end
Camera.CFrame=CFrame.lookAt(origin,origin+el)
return true
end
local fb=z("Frame",{Name="ESP",Size=US(1,1),BT=1,Parent=ay})
local au,espAccum={},0
local function df(model)
local it=au[model]
if it then
pcall(function() it.hl:Destroy() end)
pcall(function() it.root:Destroy() end)
pcall(function() it.ar:Destroy() end)
au[model]=nil
end
end
function bt()
for model in pairs(au) do df(model) end
end
local function dL(G,size,f7)
return z("TextLabel",{
BT=1,Size=UO(180,16),AP=f7,Text="",TC=j.White,
TextStrokeTransparency=0.35,TextStrokeColor3=j.Black,Font=N,TextSize=size,Parent=G,
})
end
local ESPX={}
ESPX.SK15={{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}}
ESPX.SK6={{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}
ESPX.pairs=function(model)
local def=model:FindFirstChild("UpperTorso") and ESPX.SK15 or ESPX.SK6
local out={}
for _,pr in def do
local a,b=model:FindFirstChild(pr[1]),model:FindFirstChild(pr[2])
if a and b and a:IsA("BasePart") and b:IsA("BasePart") then out[#out+1]={a,b} end
end
return out
end
ESPX.corners=function(it,on,x0,y0,x1,y1,w,h)
local cn=it.cn
if not on then
if it.cnOn then
for i=1,8 do cn[i].Visible=false end
it.cnOn=false
end
return
end
it.cnOn=true
local th=it.th or 2
local Lw=mc(w*0.3,5,18)
local Lh=mc(h*0.2,5,22)
local function s(i,x,y,sw,sh)
local f=cn[i]
f.Visible=true
f.Position=UO(x,y)
f.Size=UO(sw,sh)
end
s(1,x0,y0,Lw,th) s(2,x0,y0,th,Lh)
s(3,x1-Lw,y0,Lw,th) s(4,x1-th,y0,th,Lh)
s(5,x0,y1-th,Lw,th) s(6,x0,y1-Lh,th,Lh)
s(7,x1-Lw,y1-th,Lw,th) s(8,x1-th,y1-Lh,th,Lh)
end
ESPX.head=function(it,on,h)
local hd=it.hd
local hp=it.headP
if on and hp and hp.Parent then
local v=Camera:WorldToViewportPoint(hp.Position)
if v.Z>0 then
local sz=mc(h*0.11,4,11)
hd.Size=UO(sz,sz)
hd.Position=UO(v.X,v.Y)
hd.Visible=true
return
end
end
hd.Visible=false
end
ESPX.skel=function(it,on)
local sk=it.sk
local prs=it.pairs
local n=0
if on and prs and (it.dist or 0)<450 then
for _,pr in prs do
local a,b=pr[1],pr[2]
if a.Parent and b.Parent then
local va=Camera:WorldToViewportPoint(a.Position)
local vb=Camera:WorldToViewportPoint(b.Position)
if va.Z>0 and vb.Z>0 then
n+=1
local f=sk[n]
if not f then break end
local dx,dy=vb.X-va.X,vb.Y-va.Y
f.Size=UO(math.sqrt(dx*dx+dy*dy),1.5)
f.Position=UO((va.X+vb.X)*0.5,(va.Y+vb.Y)*0.5)
f.Rotation=math.deg(math.atan2(dy,dx))
f.Visible=true
end
end
end
end
for i=n+1,#sk do
if sk[i].Visible then sk[i].Visible=false end
end
end
ESPX.arrow=function(it,vs,cf,pos)
local v=cf:PointToObjectSpace(pos)
local dx,dy=v.X,-v.Y
local m=math.sqrt(dx*dx+dy*dy)
if m<1e-3 then dx,dy,m=0,-1,1 end
dx,dy=dx/m,dy/m
local rx,ry=vs.X*0.5-36,vs.Y*0.5-36
local t=math.min(rx/mx(math.abs(dx),1e-4),ry/mx(math.abs(dy),1e-4))
local px,py=vs.X*0.5+dx*t,vs.Y*0.5+dy*t
local back=math.atan2(dy,dx)+math.pi
for i,off in {-0.62,0.62} do
local a=back+off
local f=(i==1) and it.ab1 or it.ab2
f.Position=UO(px+math.cos(a)*7,py+math.sin(a)*7)
f.Rotation=math.deg(a)
end
it.ad.Position=UO(px-dx*22,py-dy*22)
it.ad.Text=string.format("%d",mf((it.dist or 0)+0.5))
return true
end
local function eO(model)
local hl=z("Highlight",{
Adornee=model,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,
FillTransparency=0.8,OutlineTransparency=0,Parent=model,
})
local root=z("Frame",{Name="T",Size=US(1,1),BT=1,Visible=false,Parent=fb})
local box=z("Frame",{BC=j.White,BT=0.93,Parent=root})
local hpBg=z("Frame",{BC=j.Dark,BT=0.25,Parent=root})
local it={
hl=hl,root=root,box=box,bs=stroke(box,j.White,0,1.5),hpBg=hpBg,frac=1,on=false,
hpFill=z("Frame",{AP=V2(0,1),Position=US(0,1),Size=US(1,1),BC=j.Good,Parent=hpBg}),
nm=dL(root,13,V2(0.5,1)),ds=dL(root,12,V2(0.5,0)),
tr=z("Frame",{AP=V2(0.5,0.5),BC=j.White,Parent=root}),
}
it.cn={}
for i=1,8 do it.cn[i]=z("Frame",{BC=j.White,Visible=false,Parent=root}) end
it.sk={}
for i=1,14 do it.sk[i]=z("Frame",{AP=V2(0.5,0.5),BC=j.White,Visible=false,Parent=root}) end
it.hd=z("Frame",{AP=V2(0.5,0.5),BC=j.White,Visible=false,Parent=root})
C(it.hd,6)
it.hp2=dL(root,11,V2(1,0.5))
it.hp2.TextXAlignment=Enum.TextXAlignment.Right
it.tl=dL(root,11,V2(0.5,0))
it.ar=z("Frame",{Name="Arrow",Size=US(1,1),BT=1,Visible=false,Parent=fb})
it.ab1=z("Frame",{AP=V2(0.5,0.5),Size=UO(14,3),BC=j.White,Parent=it.ar})
it.ab2=z("Frame",{AP=V2(0.5,0.5),Size=UO(14,3),BC=j.White,Parent=it.ar})
it.ad=dL(it.ar,11,V2(0.5,0.5))
au[model]=it
return it
end
local function bD(model,plr,origin,bX)
if not model.Parent or (model==player.Character and not B.ESPSelf) then return end
local hum=model:FindFirstChildOfClass("Humanoid")
local root=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if not hum or not root or (B.IgnoreDead and hum.Health<=0) then return end
if plr and not B.ESPShowTeammates and dC(plr) then return end
local dist=(root.Position-origin).Magnitude
if dist>B.ESPMaxDistance then return end
bX[model]=true
local it=au[model] or eO(model)
local eL=A.target~=nil and A.target.model==model
local L=j.Bad
if B.ESPTeamColors and plr and plr.Team then L=plr.TeamColor.Color end
if B.ESPVisible then
L=cj(origin,model:FindFirstChild("Head") or root,model) and j.Good or j.Bad
end
if eL then L=j.Accent end
it.rp,it.on=root,true
it.frac=hum.MaxHealth>0 and mc(hum.Health/hum.MaxHealth,0,1) or 1
it.hl.Enabled=B.ESPHighlight
it.hl.FillColor,it.hl.OutlineColor=L,L
it.bs.Color,it.bs.Thickness=L,eL and 2.5 or 1.5
it.box.BackgroundColor3,it.tr.BackgroundColor3,it.nm.TextColor3=L,L,L
it.nm.Text=plr and plr.DisplayName or model.Name
it.ds.Text=string.format("%d st",mf(dist+0.5))
it.hpFill.BackgroundColor3=j.Bad:Lerp(j.Good,it.frac)
it.th=eL and 3 or 2
it.dist=dist
if not it.pairs or os.clock()-(it.pairsT or 0)>2 then
it.pairs=ESPX.pairs(model)
it.pairsT=os.clock()
it.headP=model:FindFirstChild("Head")
end
local tool=model:FindFirstChildOfClass("Tool")
it.tl.Text=tool and tool.Name or ""
it.hp2.Text=tostring(mf(hum.Health+0.5))
for _,f in it.cn do f.BackgroundColor3=L end
for _,f in it.sk do f.BackgroundColor3=L end
it.hd.BackgroundColor3=L
it.ab1.BackgroundColor3=L
it.ab2.BackgroundColor3=L
it.ad.TextColor3=L
it.tl.TextColor3=j.Sub
it.hp2.TextColor3=j.White
end
local fK,ESP_BOT=Vector3.new(0,2.8,0),Vector3.new(0,3.1,0)
local function fk()
local vs=Camera.ViewportSize
local dV=B.ESPTracerFrom
local ox,oy=vs.X/2,dV=="Top" and 0 or (dV=="Center" and vs.Y/2 or vs.Y)
local cf=Camera.CFrame
for _,it in pairs(au) do
local gn,arrow=false,false
local r=it.rp
if it.on and r and r.Parent then
local aQ=r.Position
local ej=Camera:WorldToViewportPoint(aQ+fK)
local eb=Camera:WorldToViewportPoint(aQ-ESP_BOT)
local inView=ej.Z>0 and eb.Z>0 and ej.X>-80 and ej.X<vs.X+80 and ej.Y>-120 and ej.Y<vs.Y+120
if inView then
gn=true
local h=mx(eb.Y-ej.Y,6)
local w=h*0.55
local cx=(ej.X+eb.X)*0.5
local top=ej.Y
local x0,x1,y1=cx-w*0.5,cx+w*0.5,top+h
local corners=B.ESPBoxes and B.ESPCorners
it.box.Visible=B.ESPBoxes and not corners
it.box.Position=UO(x0,top)
it.box.Size=UO(w,h)
ESPX.corners(it,corners,x0,top,x1,y1,w,h)
it.hpBg.Visible=B.ESPHealth
it.hpBg.Position=UO(x0-7,top)
it.hpBg.Size=UO(3,h)
it.hpFill.Size=US(1,it.frac)
it.hp2.Visible=B.ESPHealth and B.ESPHealthText
it.hp2.Position=UO(x0-11,top+h*(1-it.frac))
it.nm.Visible=B.ESPNames
it.nm.Position=UO(cx,top-3)
it.ds.Visible=B.ESPDistance
it.ds.Position=UO(cx,y1+3)
it.tl.Visible=B.ESPTool and it.tl.Text~=""
it.tl.Position=UO(cx,y1+(B.ESPDistance and 17 or 3))
it.tr.Visible=B.ESPTracers
if B.ESPTracers then
local dx,dy=cx-ox,y1-oy
it.tr.Size=UO(math.sqrt(dx*dx+dy*dy),1.5)
it.tr.Position=UO((cx+ox)*0.5,(y1+oy)*0.5)
it.tr.Rotation=math.deg(math.atan2(dy,dx))
end
ESPX.head(it,B.ESPHeadDot,h)
ESPX.skel(it,B.ESPSkeleton)
elseif B.ESPArrows then
arrow=ESPX.arrow(it,vs,cf,aQ)
end
end
it.root.Visible=gn
if it.ar then it.ar.Visible=arrow end
end
end
local function eT(dt)
if not B.ESP or not Camera then
if next(au) then bt() end
return
end
espAccum+=dt
if espAccum>=0.1 then
espAccum=0
local origin=Camera.CFrame.Position
local bX={}
for _,plr in ipairs(Players:GetPlayers()) do
if plr~=player and plr.Character then bD(plr.Character,plr,origin,bX) end
end
if player.Character and B.ESPSelf then bD(player.Character,player,origin,bX) end
if B.ESPNPCs then
for _,m in ipairs(a8()) do
if not bX[m] and not Players:GetPlayerFromCharacter(m) then bD(m,nil,origin,bX) end
end
end
for model in pairs(au) do
if not bX[model] then df(model) end
end
end
fk()
end
aC=z("ScreenGui",{
Name="RSB_Aim",ResetOnSpawn=false,DisplayOrder=99,
ZIndexBehavior=dU.e2,Parent=bz,
})
co(aC)
pcall(function() aC.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets end)
local c9={
OFF=M(88,92,112),ON=M(0,170,205),
LOCK=M(228,52,92),HOLD=M(110,120,160),
}
local bc=c9.ON
local ax=V2(tonumber(O.aimX) or-24,tonumber(O.aimY) or-150)
local eM,fadeVal=os.clock(),0
local function ew() eM=os.clock() end
local aP=z("CanvasGroup",{
Name="Cluster",AP=V2(1,1),Size=UO(104,104),
BT=1,Visible=B.ShowButton,Parent=aC,
})
local cY=z("UIScale",{Scale=B.ButtonScale,Parent=aP})
local bL=z("Frame",{Name="AimRoot",Position=UO(10,4),Size=UO(84,92),BT=1,Parent=aP})
local e0=z("Frame",{Size=UO(84,84),Position=UO(0,10),BC=j.Black,BT=0.6,Parent=bL})
C(e0,42)
local eg=z("Frame",{Size=UO(84,84),Position=UO(0,8),BC=bc:Lerp(j.Black,0.5),Parent=bL})
C(eg,42)
local ai=z("Frame",{Size=UO(84,84),BC=bc,Parent=bL})
C(ai,42)
R(ai,M(255,255,255),M(150,150,160),90)
stroke(ai,j.White,0.55,2)
local fU=stroke(ai,bc,1,3)
local ei=z("Frame",{Size=UN(0.72,0,0.4,0),Position=UN(0.14,0,0,3),BC=j.White,Parent=ai})
C(ei,30)
z("UIGradient",{Transparency=NumberSequence.new(0.68,1),Rotation=90,Parent=ei})
local ef=z("Frame",{AP=V2(0.5,0.5),Position=US(0.5,0.5),Size=UN(1,-14,1,-14),BT=1,Parent=ai})
C(ef,40)
stroke(ef,j.White,0.72,1.5)
local bQ=P(ai,"AIM",20,j.White,N,dU.XC)
bQ.Position=US(0,0.14)
bQ.Size=US(1,0.4)
bQ.TextStrokeColor3=j.Black
bQ.TextStrokeTransparency=0.7
local dw=P(ai,"ON",12,j.White,FONT_M,dU.XC)
dw.Position=US(0,0.6)
dw.Size=US(1,0.24)
-- [v5.17] AIM button = the image itself (ID from the user), big, no round button behind it.
-- Falls back to the original round "AIM" button if the image cannot load.
local aimImgOK=false
local aimImg=z("ImageLabel",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.46),Size=UO(80,80),BT=1,ScaleType=Enum.ScaleType.Fit,ZIndex=5,Visible=false,Parent=ai})
task.spawn(function()
for _,fmt in {"rbxassetid://%s","rbxthumb://type=Asset&id=%s&w=420&h=420"} do
aimImg.Image=string.format(fmt,114978967051358)
local ok=false
pcall(function() ContentProvider:PreloadAsync({aimImg},function(_,st) ok=(st==Enum.AssetFetchStatus.Success) end) end)
if ok then
aimImgOK=true
aimImg.Visible=true
bQ.Visible=false
e0.Visible=false eg.Visible=false ei.Visible=false ef.Visible=false
ai.BackgroundTransparency=1
for _,ch in ai:GetChildren() do
if ch:IsA("UIStroke") or ch:IsA("UIGradient") then ch.Enabled=false end
end
dw.AnchorPoint=V2(0.5,0.5) dw.Position=US(0.5,0.93) dw.Size=UO(46,18) dw.ZIndex=8
dw.BackgroundTransparency=0.05 dw.BackgroundColor3=M(88,92,112) dw.TextSize=12
C(dw,9)
return
end
end
aimImg.Image=""
end)
local function dB()
aP.Position=UN(1,ax.X,1,ax.Y)
end
local function cn(off)
local size=aC.AbsoluteSize
local cs=104*B.ButtonScale
ax=V2(
mc(off.X,-mx(size.X-cs,4),-4),
mc(off.Y,-mx(size.Y-cs,4),-4)
)
dB()
end
dB()
function aA()
cY.Scale=B.ButtonScale
aP.Visible=B.ShowButton
cn(ax)
end
local function gi()
pcall(function()
cY.Scale=B.ButtonScale*1.16
tw(cY,0.38,{Scale=B.ButtonScale},dU.EB)
end)
end
local function f5()
ew()
gi()
if not B.Enabled then
B.Enabled=true
if B.Mode=="Toggle" then A.toggled=true end
av("Enabled") ac()
F("Aim assist","Turned ON","success")
return
end
if B.Mode=="Hold" then return end
if B.Mode=="Toggle" then
A.toggled=not A.toggled
F("Aim assist",A.toggled and "Turned ON" or "Turned OFF",A.toggled and "success" or "info")
else
B.Enabled=false
av("Enabled") ac()
F("Aim assist","Turned OFF","info")
end
end
local press={input=nil,startPos=nil,startOffset=nil,moved=false}
local gl=z("TextButton",{Size=UO(84,92),BT=1,Text="",AutoButtonColor=false,ZIndex=10,Parent=bL})
local function eY(input)
return input.UserInputType==dU.TH or input.UserInputType==dU.M1
end
gl.InputBegan:Connect(function(input)
if not eY(input) then return end
ew()
press.input,press.startPos,press.startOffset,press.moved=input,input.Position,ax,false
tw(ai,0.06,{Position=UO(0,5)})
if B.Mode=="Hold" then A.holding=true end
end)
Q(dU.IS.InputChanged:Connect(function(input)
if not press.input then return end
local t=input.UserInputType
if t==dU.MM or (t==dU.TH and input==press.input) then
local d=V2(input.Position.X-press.startPos.X,input.Position.Y-press.startPos.Y)
if not press.moved and d.Magnitude>14 then
press.moved=true
A.holding=false
end
if press.moved then
ew()
cn(press.startOffset+d)
end
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
if not press.input then return end
local t=input.UserInputType
local e7=input==press.input or (t==dU.M1 and press.input.UserInputType==dU.M1)
if not e7 then return end
tw(ai,0.3,{Position=UO(0,0)},dU.EB)
if B.Mode=="Hold" then A.holding=false end
if press.moved then
O.aimX,O.aimY=ax.X,ax.Y
W()
else
f5()
end
press.input=nil
end))
local function cF(input)
return (input.UserInputType==eB) or (input.KeyCode==e6)
end
Q(dU.IS.InputBegan:Connect(function(input,af)
if af then return end
if input.KeyCode==ey then
B.Enabled=not B.Enabled
av("Enabled") ac() ew()
F("Aim assist",B.Enabled and "Turned ON" or "Turned OFF",B.Enabled and "success" or "info")
return
end
if cF(input) then
A.holding=true
if B.Mode=="Toggle" then A.toggled=not A.toggled end
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
if cF(input) then A.holding=false end
end))
Q(dU.IS.TouchStarted:Connect(function(touch,af)
if not af and not ar[touch] then
ar[touch]=true
worldTouchCount+=1
end
end))
Q(dU.IS.TouchEnded:Connect(function(touch)
if ar[touch] then
ar[touch]=nil
worldTouchCount=mx(worldTouchCount-1,0)
end
end))
Q(dU.IS.WindowFocusReleased:Connect(function()
A.holding=false
press.input=nil
ar,worldTouchCount={},0
end))
local dd="ON"
function an(ad)
if not B.Enabled then return "OFF" end
if A.target then return "LOCK" end
if ad then return "ON" end
if B.Mode=="Hold" then return "HOLD" end
return "OFF"
end
local function cQ(a3,ad,dt)
local k=1-math.exp(-16*dt)
local bw=os.clock()
local gI=not D.reduceMotion
local cU=B.Enabled and B.ShowFOV
br.Visible=cU
if cU then
local d=B.FOV*2
br.Size=UO(d,d)
br.Position=UO(a3.X,a3.Y)
local gH=A.target and j.Bad or (ad and j.Accent or j.Sub)
a2.Color=a2.Color:Lerp(gH,k)
local fG=ad and 0.1 or 0.6
if gI and ad and not A.target then fG+=math.sin(bw*3)*0.08 end
a2.Transparency=a2.Transparency+(fG-a2.Transparency)*k
end
local cG=an(ad)
if cG~=dd then
dd=cG
dw.Text=cG
local c=c9[cG] or c9.ON
bc=c
tw(ai,0.2,{BackgroundColor3=c})
tw(eg,0.2,{BackgroundColor3=c:Lerp(j.Black,0.5)})
tw(fU,0.2,{Color=c,Transparency=(cG=="LOCK") and 0.2 or 1})
if aimImgOK then
local pc=(cG=="ON") and j.Good or (cG=="LOCK") and c9.LOCK or (cG=="HOLD") and c9.HOLD or c9.OFF
tw(dw,0.2,{BackgroundColor3=pc})
tw(aimImg,0.2,{ImageTransparency=(cG=="OFF") and 0.55 or 0})
end
end
if B.AutoFade then
local gO=(bw-eM)>3 and not ad and not A.target
fadeVal+=((gO and 0.45 or 0)-fadeVal)*k
else
fadeVal=0
end
aP.GroupTransparency=fadeVal
local t=A.target
if B.ShowMarker and t and t.part and t.part.Parent then
local vp,on=Camera:WorldToViewportPoint(t.part.Position)
if on then
marker.Visible=true
marker.Position=UO(vp.X,vp.Y)
if A.mkm~=t.model then
A.mkm=t.model
if not D.reduceMotion then
mkSc.Scale=2
marker.Rotation=-80
tw(mkSc,0.3,{Scale=1},dU.EB)
tw(marker,0.32,{Rotation=0},dU.EB)
end
end
dK.Visible=B.ShowInfo
if B.ShowInfo then
fl.Text=(t.player and t.player.DisplayName or t.model.Name).."  "..math.floor(t.dist).." st"
local frac=t.hum.MaxHealth>0 and mc(t.hum.Health/t.hum.MaxHealth,0,1) or 1
hpFill.Size=US(frac,1)
hpFill.BackgroundColor3=j.Bad:Lerp(j.Good,frac)
end
else
marker.Visible=false A.mkm=nil
end
else
marker.Visible=false A.mkm=nil
end
cM.Visible=B.Debug
if B.Debug then
cM.Text=string.format("seen %d dead %d off %d fov %d dist %d wall %d",
aZ.seen,aZ.dead,aZ.off,aZ.fov,aZ.dist,aZ.wall)
end
end
local function fW(dt)
Camera=Workspace.CurrentCamera
if not Camera then return end
dt=mc(dt,0.001,0.05)
local a3=cA()
local ad=bn()
local bw=os.clock()
if ad then
local origin=Camera.CFrame.Position
local fov=B.FOV
local fH=A.target
if fH then
local gN=B.Sticky and B.StickyFOVMultiplier or 1
local info=dS(fH.model,a3,origin,fov*gN,fH.part,false)
if info then
info.player=fH.player
A.target=info
A.seenAt=bw
elseif fH.part and fH.part.Parent and fH.hum.Health>0 and bw-A.seenAt<0.22 then
-- brief grace period: a one-frame wall/FOV flicker no longer drops the lock (no stutter)
else
A.target=nil
end
end
if bw-A.lastScan>=dm then
A.lastScan=bw
for key in aZ do aZ[key]=0 end
local aF=d5(a3,origin,fov,A.target and A.target.part)
if aF and (not A.target or aF.model==A.target.model
or aF.score<A.target.score*B.SwitchMargin) then
if not A.target or A.target.model~=aF.model then
A.lockedAt=bw
A.rate=0
A.rate2=0
end
A.target=aF
A.seenAt=bw
end
end
local tg=A.target
if tg then
local e9=B.EngageTime>0 and mc((bw-A.lockedAt)/B.EngageTime,0,1) or 1
-- [v0.9] part-switch hysteresis: no more head <-> torso flip-flop (this was a main source of aim shaking)
if A.curModel==tg.model and A.curPart and A.curPart~=tg.part and A.curPart.Parent and bw<A.partAt then
if not B.WallCheck or cj(origin,A.curPart,tg.model) then
tg.part=A.curPart
tg.dist=(A.curPart.Position-origin).Magnitude
end
end
if A.curModel~=tg.model or A.curPart~=tg.part then
A.curModel,A.curPart,A.partAt=tg.model,tg.part,bw+0.35
end
do
-- [v0.9] target velocity: sampled from the ROOT at fixed 1/30 s steps, low-passed, with a dead-band.
-- (per-frame differences of an animated part are noisy; with prediction on they were multiplied into visible jitter)
local rt=tg.model.PrimaryPart or tg.model:FindFirstChild("HumanoidRootPart") or tg.part
local pos=rt.Position
if A.vm~=tg.model then
A.vm,A.vp,A.vt,A.vv,A.vReady=tg.model,pos,bw,Vector3.zero,false
else
local el=bw-A.vt
if el>=1/30 then
local raw=(pos-A.vp)/el
if raw.Magnitude>200 then raw=A.vv end
A.vv=A.vv:Lerp(raw,1-math.exp(-el/0.12))
A.vp,A.vt=pos,bw
A.vReady=true
end
end
local v=A.vv or Vector3.zero
if v.Magnitude<1.5 then v=Vector3.zero end
tg.vel=Vector3.new(v.X,mc(v.Y,-60,60),v.Z)
tg.velOK=A.vReady==true
end
local pt=stab(tg,c5(tg,origin),dt)
eW(a3,pt,dt,e9,tg.px)
else
A.rate=0
A.rate2=0
A.aimModel=nil
A.vp=nil
A.vm=nil
A.curModel=nil
end
else
A.target=nil
A.rate=0
A.rate2=0
A.aimModel=nil
A.vp=nil
A.vm=nil
A.curModel=nil
end
cQ(a3,ad,dt)
eT(dt)
A.lastLook=Camera.CFrame.LookVector
end
D.getHum=a8
dU.RS:BindToRenderStep(RENDER_NAME,Enum.RenderPriority.Camera.Value+1,function(dt) aB(fW,dt) end)
return B,A,ct,bb,av,ac,aA,an,bn,bt,ay,aC,RENDER_NAME
end)()
local gL={{"Home","home"},{"Player","user"},{"Fly","fly"},{"Teleport","tp"},{"Spectate","spectate"},{"Target","pick"},{"Aim","aim"},{"ESP","esp"},{"Visuals","chams"},{"Performance","fps"},{"Server","ping"},{"Profiles","save"},{"Settings","settings"}}
z("UIListLayout",{Padding=UD(0,4),SortOrder=dU.e1,Parent=dk})
local cW,d0,ec,ci,tabHolders={},{},{},{},{}
local function di(name)
if D.currentTab==name then return end
local gm=aO[D.currentTab]
local prev=D.currentTab
if gm then
local oc=gm.canvas
tw(oc,0.12,{GroupTransparency=1,Position=UO(0,-6)})
task.delay(0.13,function()
if D.currentTab~=prev then oc.Visible=false oc.Position=UO(0,0) end
end)
end
D.currentTab=name
local p=aO[name]
p.canvas.Visible=true
p.canvas.Position=UO(0,16)
p.canvas.GroupTransparency=1
local tsc=p.canvas:FindFirstChild("RSB_TabScale") or z("UIScale",{Name="RSB_TabScale",Parent=p.canvas})
tsc.Scale=0.99
task.delay(0.06,function()
if D.currentTab==name then
tw(p.canvas,0.42,{GroupTransparency=0,Position=UO(0,0)})
tw(tsc,0.5,{Scale=1})
end
end)
-- [v0.6] rows pop in one after another
if not D.reduceMotion then
local n=0
for _,rw in ipairs(p.rows) do
local fr=rw.frame
if fr and fr.Parent and n<14 then
n+=1
local sc=fr:FindFirstChild("RSB_Stag") or z("UIScale",{Name="RSB_Stag",Parent=fr})
sc.Scale=0.92
task.delay(0.05+n*0.035,function()
if sc.Parent then tw(sc,0.5,{Scale=1},dU.EB) end
end)
end
end
end
for n,b in cW do
local on=(n==name)
tw(b,0.2,{BackgroundTransparency=on and 0.5 or 1})
tw(ci[n],0.2,{TextColor3=on and j.Text or j.Sub})
tw(ec[n],0.25,{BackgroundTransparency=on and 0 or 1,Size=UO(3,on and 20 or 6)},dU.EB)
d0[n].SetColor(on and j.Accent or j.Sub)
end
a5.Text=""
end
for i,b5 in ipairs(gL) do
aO[b5[1]]=fL(d6)
aO[b5[1]].tabName=b5[1]
local b=z("TextButton",{
Size=UN(1,0,0,36),BC=j.Accent,BT=1,
Text="",TextSize=14,Font=N,TC=j.Sub,
TextXAlignment=dU.XL,AutoButtonColor=false,LayoutOrder=i,Parent=dk,
})
C(b,10)
local tl=z("TextLabel",{
BT=1,Position=UO(42,0),Size=UN(1,-46,1,0),
Text=b5[1],TextSize=15,Font=N,TC=j.Sub,TextXAlignment=dU.XL,
TextTruncate=Enum.TextTruncate.AtEnd,Parent=b,
})
ci[b5[1]]=tl
local ih=z("Frame",{Size=UO(26,36),Position=UO(8,0),BT=1,Parent=b})
local g=bC(ih,b5[2],18,j.Sub)
local bar=z("Frame",{AP=V2(0,0.5),Position=UN(0,0,0.5,0),Size=UO(3,6),BC=j.Accent,BT=1,Parent=b})
C(bar,2)
J(function(c) bar.BackgroundColor3=c if D.currentTab==b5[1] then g.SetColor(c) end end)
b.MouseEnter:Connect(function() if D.currentTab~=b5[1] then tw(b,0.15,{BackgroundTransparency=0.8}) end end)
b.MouseLeave:Connect(function() if D.currentTab~=b5[1] then tw(b,0.2,{BackgroundTransparency=1}) end end)
d0[b5[1]],ec[b5[1]],tabHolders[b5[1]]=g,bar,ih
cW[b5[1]]=b
b.Activated:Connect(function() di(b5[1]) end)
end
local searchPage=fL(d6)
local searchRows={}
local function flashRow(frame)
local st=z("UIStroke",{Color=j.Accent,Thickness=2.5,Transparency=0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=frame})
tw(st,1.4,{Transparency=1})
task.delay(1.5,function() st:Destroy() end)
end
local function goTo(tab,e)
a5.Text=""
di(tab)
task.spawn(function()
task.wait(0.2)
local pg=aO[tab]
if pg and e.frame and e.frame.Parent then
local y=e.frame.AbsolutePosition.Y-pg.scroll.AbsolutePosition.Y+pg.scroll.CanvasPosition.Y-6
pg.scroll.CanvasPosition=Vector2.new(0,mx(y,0))
flashRow(e.frame)
end
end)
end
D.runSearch=function(q)
q=(q or ""):lower():gsub("^%s+",""):gsub("%s+$","")
local cur=aO[D.currentTab]
for _,r in searchRows do r:Destroy() end
table.clear(searchRows)
if q=="" then
searchPage.canvas.Visible=false
searchPage.canvas.GroupTransparency=1
if cur then
cur.canvas.Visible=true
cur.canvas.GroupTransparency=0
end
return
end
if cur then cur.canvas.Visible=false end
searchPage.canvas.Visible=true
searchPage.canvas.GroupTransparency=0
local n=0
for _,tab in ipairs(gL) do
local pg=aO[tab[1]]
for _,e in ipairs(pg.rows) do
if n<40 and not e.header and not e.info and e.frame and e.frame.Parent then
local title=e.title or e.name
local hay=e.name
local tr=D.TRL[title:lower()]
if tr then hay=hay.." "..tr:lower() end
if e.btns then
local parts={}
for _,b in e.btns do
local t=D.TRL[b:lower()]
if t then hay=hay.." "..t end
parts[#parts+1]=(D.lang=="ar" and t) or b
end
title=table.concat(parts," · ")
end
if hay:find(q,1,true) then
n+=1
local row=z("TextButton",{Size=UN(1,0,0,48),BC=j.Face,BT=0.4,Text="",AutoButtonColor=false,LayoutOrder=n,Parent=searchPage.scroll})
C(row,12)
stroke(row,j.White,0.88,1)
local t1=P(row,title,14,j.Text,N)
t1.Position=UO(14,0)
t1.Size=UN(0.62,-14,1,0)
local t2=P(row,tab[1],12,j.Accent,N,dU.XR)
t2.AnchorPoint=V2(1,0)
t2.Position=UN(1,-14,0,0)
t2.Size=UN(0.38,0,1,0)
row.Activated:Connect(function() goTo(tab[1],e) end)
searchRows[#searchRows+1]=row
end
end
end
end
if n==0 then
local row=z("Frame",{Size=UN(1,0,0,48),BT=1,Parent=searchPage.scroll})
local t=P(row,"No results",14,j.Sub,bN,dU.XC)
t.Size=US(1,1)
searchRows[#searchRows+1]=row
end
end
dU.responsive=function(p)
ee.Size=UN(0,p and 64 or 138,1,-18)
aK.Position=UO(p and 82 or 156,8)
aK.Size=UN(1,p and-92 or-166,1,-18)
for _,l in ci do l.Visible=not p end
for _,h in tabHolders do h.Position=UO(p and 15 or 8,0) end
bU.Text=p and ("RSB  v"..cq) or dZ
bT.Size=UO(p and 104 or 190,16)
b7.Visible=not p
bV.Size=UO(p and 44 or 130,36)
end
local dn=true
local eK=z("Frame",{
Size=UO(70,460),Position=UO(-140,-40),Rotation=18,
BC=j.White,ZIndex=3,Parent=bG,
})
z("UIGradient",{
Transparency=NumberSequence.new({NK(0,1),NK(0.5,0.97),NK(1,1)}),
Parent=eK,
})
task.spawn(function()
while dn do
task.wait(7)
if dn and D.open and not D.reduceMotion then
eK.Position=UO(-140,-40)
tw(eK,1.4,{Position=UO(aW.X+80,-40)},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
end
end
end)
aB(function()
local p=aO.Teleport
dU.P(46,"LOADING TELEPORT MODULE")
local T={skipTeam=true,npcs=false,place="Behind",autoMode="Nearest",interval=3,followDist=5,blink=40,btn=false,btnAction="Nearest",btnScale=1}
if type(O.tp)=="table" then
for k,v in O.tp do
if T[k]~=nil and type(T[k])==type(v) then T[k]=v end
end
end
-- [v4.9] the floating TP button always starts hidden (enable it with "TP button" in the Teleport tab)
T.btn=false
local function aX() O.tp=table.clone(T) W() end
local ca,c7,selected=nil,nil,nil
local I,bh,bf
local function aM()
local out={}
local my=aJ()
if not my then return out end
local origin=my.Position
local function eP(key,name,model,hum,plr)
local r=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if r and hum.Health>0 then
out[#out+1]={key=key,name=name,root=r,hum=hum,plr=plr,dist=(r.Position-origin).Magnitude}
end
end
for _,plr in ipairs(Players:GetPlayers()) do
local ch=plr.Character
if plr~=player and ch and not (T.skipTeam and player.Team~=nil and plr.Team==player.Team) then
local hum=ch:FindFirstChildOfClass("Humanoid")
if hum then eP(plr,plr.DisplayName,ch,hum,plr) end
end
end
if T.npcs and D.getHum then
for _,m in ipairs(D.getHum()) do
local d=m:FindFirstChildOfClass("Humanoid")
if d and m~=player.Character and not Players:GetPlayerFromCharacter(m) then
eP(m,m.Name,m,d,nil)
end
end
end
table.sort(out,function(a,b) return a.dist<b.dist end)
return out
end
local function ep(b9,list)
if #list==0 then return nil end
if b9=="Random" then return list[math.random(#list)] end
if b9=="Lowest HP" then
local aF=list[1]
for _,c in ipairs(list) do
if c.hum.Health<aF.hum.Health then aF=c end
end
return aF
end
return list[1]
end
local function cN(cf)
local ch,my=player.Character,aJ()
if not (ch and my) then return false end
ca=my.CFrame
ch:PivotTo(cf)
my.AssemblyLinearVelocity=Vector3.zero
return true
end
local function ev(c)
if not (c.root and c.root.Parent) then return false end
local bj=c.root.CFrame
local cf=bj
if T.place=="Behind" then cf=bj*CFrame.new(0,0,4)
elseif T.place=="Above" then cf=bj+Vector3.new(0,6,0) end
return cN(cf)
end
local function go(b9,text)
local c=ep(b9,aM())
if not c then F("Teleport","No players found","warn") return end
if ev(c) then
selected=c.key
F("Teleport",text.." → "..c.name,"success")
if I then I() end
end
end
local function eS(key)
local model=nil
if typeof(key)=="Instance" then
model=key:IsA("Player") and key.Character or key
end
if not (model and model.Parent) then return nil end
local h=model:FindFirstChildOfClass("Humanoid")
if not h or h.Health<=0 then return nil end
return model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
end
H(p,"Quick teleport")
V(p,{
{Text="Nearest",IconKey="tp",Callback=function() go("Nearest","Nearest") end},
{Text="Random",IconKey="shuffle",Callback=function() go("Random","Random") end},
})
V(p,{
{Text="Lowest HP",IconKey="heart",Callback=function() go("Lowest HP","Lowest HP") end},
{Text="Back",IconKey="undo",Callback=function()
if ca and cN(ca) then F("Teleport","Returned to previous spot","success")
else F("Teleport","No previous position","warn") end
end},
})
H(p,"Players")
dg(p,"Find player","name…","",function(text,eC)
if not eC or text=="" then return end
local q=text:lower()
for _,plr in ipairs(Players:GetPlayers()) do
if plr~=player and (plr.Name:lower():find(q,1,true) or plr.DisplayName:lower():find(q,1,true)) then
local r=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
if r and ev({root=r}) then
selected=plr
F("Teleport","→ "..plr.DisplayName,"success")
if I then I() end
else
F("Teleport",plr.DisplayName.." has no character","warn")
end
return
end
end
F("Teleport","Player not found","warn")
end,"Type a name, press Enter to teleport")
local a4=aj(p.scroll,UN(1,0,0,0),nil,14,0.55)
a4.AutomaticSize=dU.e3
a4.LayoutOrder=p.nextOrder()
table.insert(p.rows,{frame=a4,name="players list teleport nearest",title="Players"})
z("UIPadding",{PaddingTop=UD(0,8),PaddingBottom=UD(0,8),PaddingLeft=UD(0,8),PaddingRight=UD(0,8),Parent=a4})
local bO=z("Frame",{Size=UN(1,0,0,0),AutomaticSize=dU.e3,BT=1,Parent=a4})
z("UIListLayout",{Padding=UD(0,6),SortOrder=dU.e1,Parent=bO})
local eD=P(bO,"No players to teleport to",13,j.Sub,bN,dU.XC)
eD.Size=UN(1,0,0,36)
eD.LayoutOrder=100000
local bK={}
local function eQ(c)
local b=z("TextButton",{
Size=UN(1,0,0,44),BC=j.Face,BT=0.45,Text="",AutoButtonColor=false,Parent=bO,
})
C(b,10)
local st=stroke(b,j.Accent,1,1.5)
local nm=P(b,c.name,14,j.Text,N)
nm.Position=UO(12,0)
nm.Size=UN(0.62,-12,1,0)
local ds=P(b,"",12,j.Sub,FONT_M,dU.XR)
ds.AnchorPoint=V2(1,0)
ds.Position=UN(1,-12,0,0)
ds.Size=UN(0.38,0,1,0)
local e={btn=b,name=nm,dist=ds,stroke=st,c=c}
b.Activated:Connect(function()
if ev(e.c) then
selected=e.c.key
F("Teleport","→ "..e.c.name,"success")
I()
end
end)
return e
end
I=function()
local list=aM()
local seen={}
for i=1,math.min(#list,30) do
local c=list[i]
seen[c.key]=true
local e=bK[c.key]
if not e then e=eQ(c) bK[c.key]=e end
e.c=c
e.name.Text=c.name
e.dist.Text=mf(c.dist+0.5).." st"
e.btn.LayoutOrder=math.min(mf(c.dist),99999)
e.stroke.Color=j.Accent
e.stroke.Transparency=(selected==c.key) and 0.1 or 1
end
for k,e in bK do
if not seen[k] then e.btn:Destroy() bK[k]=nil end
end
eD.Visible=next(bK)==nil
end
V(p,{{Text="Refresh list",IconKey="respawn",Callback=function() I() end}},58)
I()
Q(Players.PlayerAdded:Connect(function() task.delay(1,I) end))
Q(Players.PlayerRemoving:Connect(function() task.delay(0.2,I) end))
task.spawn(function()
while dn do
task.wait(1.2)
if D.currentTab=="Teleport" and D.open and not D.minimized then aB(I) end
end
end)
local a0,bY,bu,acc,facc=false,false,nil,0,0
local function cV()
if (a0 or bY) and not bu then
bu=Q(dU.RS.Heartbeat:Connect(function(dt)
if a0 then
acc+=dt
if acc>=T.interval then
acc=0
local c=ep(T.autoMode,aM())
if c and ev(c) then selected=c.key end
end
end
if bY then
local r=eS(selected)
if r then
local ch,my=player.Character,aJ()
if ch and my then
ch:PivotTo(r.CFrame*CFrame.new(0,0,T.followDist))
my.AssemblyLinearVelocity=Vector3.zero
end
else
facc+=dt
if facc>0.5 then
facc=0
local c=ep("Nearest",aM())
if c then selected=c.key end
end
end
end
end))
elseif not a0 and not bY and bu then
bu:Disconnect()
bu=nil
end
end
H(p,"Auto teleport")
bf=Toggle(p,"Auto teleport",false,function(v)
a0=v acc=0 cV()
if bh then bh() end
F("Auto teleport",v and ("Every "..T.interval.."s · "..T.autoMode) or "Stopped",v and "success" or "info")
end,"Jumps to a target every few seconds",{icon="tp"})
U(p,"Auto target",{"Nearest","Random","Lowest HP"},T.autoMode,function(v) T.autoMode=v aX() end)
ah(p,"Interval",1,15,T.interval,function(v) T.interval=v aX() end,{suffix=" s",icon="speed"})
Toggle(p,"Follow target",false,function(v)
bY=v facc=0
if v and not eS(selected) then
local c=ep("Nearest",aM())
selected=c and c.key or nil
end
cV()
F("Follow",v and "Following target" or "Stopped",v and "success" or "info")
end,"Stays next to the selected / nearest player",{icon="user"})
ah(p,"Follow distance",2,15,T.followDist,function(v) T.followDist=v aX() end,{suffix=" st",icon="scale"})
H(p,"Floating button")
local bB=V2(tonumber(O.tpX) or-136,tonumber(O.tpY) or-150)
local aI=z("CanvasGroup",{
Name="TPBtn",AP=V2(1,1),Size=UO(92,96),BT=1,
Visible=T.btn,Parent=aC,
})
local fP=z("UIScale",{Scale=T.btnScale,Parent=aI})
local cl=z("Frame",{Position=UO(10,4),Size=UO(72,80),BT=1,Parent=aI})
local fo=z("Frame",{Size=UO(72,72),Position=UO(0,9),BC=j.Black,BT=0.6,Parent=cl})
C(fo,36)
local eN=z("Frame",{Size=UO(72,72),Position=UO(0,7),BC=j.Accent,Parent=cl})
C(eN,36)
local aN=z("Frame",{Size=UO(72,72),BC=j.Accent,Parent=cl})
C(aN,36)
R(aN,M(255,255,255),M(150,150,160),90)
stroke(aN,j.White,0.55,2)
local f2=stroke(aN,j.Good,1,3)
local cw=P(aN,"TP",20,j.White,N,dU.XC)
cw.Position,cw.Size=US(0,0.14),US(1,0.4)
cw.TextStrokeColor3,cw.TextStrokeTransparency=j.Black,0.7
local eG=P(aN,"NEAR",11,j.White,FONT_M,dU.XC)
eG.Position,eG.Size=US(0,0.55),US(1,0.26)
local fD=z("UIScale",{Parent=cl})
local gV={Nearest="NEAR",Random="RAND",["Low HP"]="LOW",Back="BACK"}
bh=function()
local c=a0 and j.Good or j.Accent
tw(aN,0.2,{BackgroundColor3=c})
tw(eN,0.2,{BackgroundColor3=c:Lerp(j.Black,0.5)})
tw(f2,0.2,{Transparency=a0 and 0.2 or 1})
eG.Text=a0 and "AUTO" or (gV[T.btnAction] or "NEAR")
end
J(function() bh() end)
local function cK(off)
local sz=aC.AbsoluteSize
local cs=96*T.btnScale
bB=V2(mc(off.X,-mx(sz.X-cs,4),-4),mc(off.Y,-mx(sz.Y-cs,4),-4))
aI.Position=UN(1,bB.X,1,bB.Y)
end
cK(bB)
local eq=0
local function dF()
eq+=1
local g=eq
tw(aI,0.2,{GroupTransparency=0})
task.delay(3,function()
if g==eq and not a0 then tw(aI,0.6,{GroupTransparency=0.45}) end
end)
end
dF()
local function e8()
local a=T.btnAction
if a=="Back" then
if ca and cN(ca) then F("Teleport","Returned to previous spot","success")
else F("Teleport","No previous position","warn") end
else
go(a=="Low HP" and "Lowest HP" or a,a)
end
end
local pr={input=nil,start=nil,off=nil,moved=false,t0=0}
local gq=z("TextButton",{Size=UO(72,80),BT=1,Text="",AutoButtonColor=false,ZIndex=10,Parent=cl})
gq.InputBegan:Connect(function(input)
if input.UserInputType==dU.TH or input.UserInputType==dU.M1 then
dF()
pr.input,pr.start,pr.off,pr.moved,pr.t0=input,input.Position,bB,false,os.clock()
tw(aN,0.06,{Position=UO(0,5)})
end
end)
Q(dU.IS.InputChanged:Connect(function(input)
if not pr.input then return end
local t=input.UserInputType
if t==dU.MM or (t==dU.TH and input==pr.input) then
local d=V2(input.Position.X-pr.start.X,input.Position.Y-pr.start.Y)
if not pr.moved and d.Magnitude>14 then pr.moved=true end
if pr.moved then dF() cK(pr.off+d) end
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
if not pr.input then return end
local e7=input==pr.input or (input.UserInputType==dU.M1 and pr.input.UserInputType==dU.M1)
if not e7 then return end
tw(aN,0.3,{Position=UO(0,0)},dU.EB)
if pr.moved then
O.tpX,O.tpY=bB.X,bB.Y
W()
elseif os.clock()-pr.t0>0.6 then
if bf then bf.Set(not bf.Get()) end
else
e8()
fD.Scale=1.14
tw(fD,0.35,{Scale=1},dU.EB)
end
pr.input=nil
end))
Toggle(p,"TP button",T.btn,function(v) T.btn=v aX() aI.Visible=v end,"Tap = teleport  |  Hold = auto teleport",{icon="tp"})
U(p,"Button action",{"Nearest","Random","Low HP","Back"},T.btnAction,function(v) T.btnAction=v aX() bh() end)
ah(p,"Button size",0.7,1.5,T.btnScale,function(v) T.btnScale=v fP.Scale=v aX() cK(bB) end,{step=0.05,decimals=2,icon="scale"})
bh()
H(p,"Options")
U(p,"Arrive position",{"Behind","Above","On target"},T.place,function(v) T.place=v aX() end)
Toggle(p,"Skip teammates",T.skipTeam,function(v) T.skipTeam=v aX() I() end)
Toggle(p,"Include NPCs",T.npcs,function(v) T.npcs=v aX() I() end,"Adds humanoid NPCs to targets")
H(p,"Utilities")
V(p,{
{Text="Save spot",IconKey="save",Callback=function()
local my=aJ()
if my then c7=my.CFrame F("Teleport","Position saved","success") end
end},
{Text="Load spot",IconKey="pin",Callback=function()
if c7 and cN(c7) then F("Teleport","Teleported to saved spot","success")
else F("Teleport","No saved position","warn") end
end},
})
V(p,{
{Text="Spawn",IconKey="home",Callback=function()
local sp=player.RespawnLocation
if not sp then
for _,d in ipairs(Workspace:GetDescendants()) do
if d:IsA("SpawnLocation") and d.Enabled then sp=d break end
end
end
if sp and cN(sp.CFrame+Vector3.new(0,5,0)) then F("Teleport","Teleported to spawn","success")
else F("Teleport","No spawn found","warn") end
end},
{Text="Blink",IconKey="speed",Callback=function()
local my,c=aJ(),ck()
if not (my and c) then return end
local dN=c.CFrame.LookVector
local dJ=Vector3.new(dN.X,0,dN.Z)
if dJ.Magnitude>0.01 then cN(my.CFrame+dJ.Unit*T.blink) end
end},
})
ah(p,"Blink distance",5,150,T.blink,function(v) T.blink=v aX() end,{suffix=" st",icon="jump"})
local eH=false
local rp=RaycastParams.new()
rp.FilterType=dU.e4
local function fA(gB)
local ch,my=player.Character,aJ()
if not (ch and my) then return end
rp.FilterDescendantsInstances={ch}
local a9=Workspace:Raycast(gB.Origin,gB.Direction*2000,rp)
if a9 then cN(CFrame.new(a9.Position+Vector3.new(0,3.5,0))*my.CFrame.Rotation) end
end
Q(dU.IS.TouchTapInWorld:Connect(function(aQ,af)
if eH and not af then
local c=ck()
if c then fA(c:ScreenPointToRay(aQ.X,aQ.Y)) end
end
end))
Q(dU.IS.InputBegan:Connect(function(input,af)
if eH and not af and input.UserInputType==dU.M1
and dU.IS:IsKeyDown(Enum.KeyCode.LeftControl) then
local c,m=ck(),dU.IS:GetMouseLocation()
if c then fA(c:ViewportPointToRay(m.X,m.Y)) end
end
end))
Toggle(p,"Tap to teleport",false,function(v)
eH=v
F("Tap teleport",v and "Tap the ground to teleport" or "Off",v and "success" or "info")
end,"Tap the world to go there (PC: Ctrl + click)",{icon="pin"})
end)
local function E(page,key,text,aS,fx)
Bound[key]=Toggle(page,text,B[key],function(v)
B[key]=v
if fx then fx(v) end
ac()
end,aS)
end
local function aR(page,key,text,min,max,step,dec)
Bound[key]=ah(page,text,min,max,B[key],function(v)
B[key]=v ac()
end,{step=step,decimals=dec})
end
aB(function()
local p=aO.Home
dU.P(60,"LOADING HOME MODULE")
for k,v in pairs({["Overview"]="نظرة عامة",["Quick actions"]="إجراءات سريعة",["Performance"]="الأداء",["Tip"]="نصيحة"}) do
D.TR[k]=v
D.TRL[k:lower()]=v
end
local t0=os.time()
-- ===== profile hero =====
H(p,"Overview")
local hero=e3(p,172,"home overview profile session players active")
local strip=z("Frame",{Size=UN(1,-28,0,2),Position=UO(14,0),BC=j.Accent,BT=0.1,Parent=hero})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,1),NK(0.5,0),NK(1,1)}),Parent=strip})
local av=z("ImageLabel",{Size=UO(64,64),Position=UO(16,18),BC=j.Dark,BT=0,Image="rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150",Parent=hero})
C(av,32)
local avs=stroke(av,j.Accent,0.1,2)
local onl=z("Frame",{Size=UO(14,14),Position=UO(64,66),BC=j.Good,Parent=hero})
C(onl,7)
stroke(onl,j.Base,0,2)
local greet=P(hero,"",12,j.Sub,FONT_M)
greet.Position=UO(94,16)
greet.Size=UN(0.62,-94,0,16)
local nameL=P(hero,player.DisplayName,22,j.Text,Enum.Font.GothamBlack)
nameL.Position=UO(94,32)
nameL.Size=UN(1,-110,0,28)
local handle=P(hero,"@"..player.Name,12,j.Sub,bN)
handle.Position=UO(94,61)
handle.Size=UN(1,-110,0,16)
local badge=P(hero,"RSB HUB  v"..cq,10,j.Sub,FONT_M,dU.XR)
badge.AnchorPoint=V2(1,0)
badge.Position=UN(1,-14,0,14)
badge.Size=UO(120,14)
badge.TextTransparency=0.3
local tilesF=z("Frame",{Position=UO(14,102),Size=UN(1,-28,0,56),BT=1,Parent=hero})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,8),SortOrder=dU.e1,Parent=tilesF})
local function tile(order)
local t=z("Frame",{Size=UN(1/3,-6,1,0),BC=j.Base,BT=0.3,LayoutOrder=order,Parent=tilesF})
C(t,10)
stroke(t,j.White,0.92,1)
local cap=P(t,"",10,j.Sub,FONT_M)
cap.Position=UO(10,7)
cap.Size=UN(1,-20,0,12)
local val=P(t,"—",18,j.Text,N)
val.Position=UO(10,22)
val.Size=UN(1,-20,0,26)
return cap,val
end
local capP,valP=tile(1)
local capS,valS=tile(2)
local capA,valA=tile(3)
J(function(c)
strip.BackgroundColor3=c
avs.Color=c
valA.TextColor3=c
end)
-- ===== performance sparklines =====
H(p,"Performance")
local perf=e3(p,150,"performance fps ping graph latency")
local pf=z("Frame",{Position=UO(14,14),Size=UN(1,-28,1,-28),BT=1,Parent=perf})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,8),SortOrder=dU.e1,Parent=pf})
local function sparkPanel(order,title)
local pn=z("Frame",{Size=UN(0.5,-4,1,0),BC=j.Base,BT=0.3,LayoutOrder=order,Parent=pf})
C(pn,12)
stroke(pn,j.White,0.92,1)
local cap=P(pn,title,10,j.Sub,FONT_M)
cap.Position=UO(12,10)
cap.Size=UN(0.5,-12,0,12)
local avg=P(pn,"",10,j.Sub,FONT_M,dU.XR)
avg.Position=UN(0.5,0,0,10)
avg.Size=UN(0.5,-12,0,12)
avg.TextTransparency=0.25
local val=P(pn,"—",22,j.Text,Enum.Font.GothamBlack)
val.Position=UO(12,24)
val.Size=UN(1,-24,0,28)
local area=z("Frame",{Position=UO(12,58),Size=UN(1,-24,1,-70),BT=1,Parent=pn})
local N=24
local bars,vals={},{}
for i=1,N do
local b=z("Frame",{AnchorPoint=V2(0,1),Position=UN((i-1)/N,1,1,0),Size=UN(1/N,-2,0.05,0),BC=j.Sub,BT=0.6,Parent=area})
C(b,2)
bars[i]=b
vals[i]={0.05,j.Sub}
end
local hist={}
return function(text,num,frac,col,unit)
val.Text=text
tw(val,0.25,{TextColor3=col})
table.remove(vals,1)
table.insert(vals,{mx(0.05,mc(frac,0,1)),col})
for i=1,N-1 do
local e=vals[i]
bars[i].Size=UN(1/N,-2,e[1],0)
bars[i].BackgroundColor3=e[2]
bars[i].BackgroundTransparency=0.7-0.35*(i/N)
end
local last=vals[N]
bars[N].BackgroundColor3=last[2]
bars[N].BackgroundTransparency=0.05
tw(bars[N],0.3,{Size=UN(1/N,-2,last[1],0)})
table.insert(hist,num)
if #hist>N then table.remove(hist,1) end
local s=0
for _,v in hist do s+=v end
avg.Text="AVG "..mf(s/#hist+0.5)..unit
end
end
local pushFps=sparkPanel(1,"FPS")
local pushPing=sparkPanel(2,"PING")
Live.fps={Set=function(txt,col)
local n=tonumber(tostring(txt):match("%d+")) or 0
pushFps(tostring(txt),n,n/120,col,"")
end}
Live.ping={Set=function(txt,col)
local n=tonumber(tostring(txt):match("%d+")) or 0
pushPing(tostring(txt),n,n/300,col," ms")
end}
Live.aim=a1(p,"Aim assist","—",j.Sub,"aim")
-- ===== quick actions =====
H(p,"Quick actions")
V(p,{
{Text="Fly",IconKey="fly",Callback=function() di("Fly") end},
{Text="Aim",IconKey="aim",Callback=function() di("Aim") end},
})
V(p,{
{Text="ESP",IconKey="esp",Callback=function() di("ESP") end},
{Text="Teleport",IconKey="tp",Callback=function() di("Teleport") end},
})
V(p,{
{Text="Player",IconKey="user",Callback=function() di("Player") end},
{Text="Settings",IconKey="settings",Callback=function() di("Settings") end},
})
-- ===== rotating tip =====
H(p,"Tip")
local tipRow=e3(p,64,"tip hint help tips")
local tipIcon=eh(tipRow,"info")
local tipL=z("TextLabel",{BT=1,Position=UO(tipIcon,6),Size=UN(1,-(tipIcon+14),1,-12),Text="",TextSize=14,TC=j.Sub,Font=bN,TextWrapped=true,TextXAlignment=dU.XL,TextYAlignment=Enum.TextYAlignment.Center,Parent=tipRow})
local tips={
"Tap the floating AIM button to toggle aim assist quickly.",
"Use the search box above to jump to any feature in any tab.",
"Tap a slider's value to type an exact number.",
"Save every setting as a profile in the Profiles tab.",
"Drag the header to move the window anywhere you like.",
"Turn on Reduce motion in Settings if the UI feels heavy.",
}
local tipIdx=1
tipL.Text=tips[1]
-- ===== live refresh =====
local function two(n) return string.format("%02d",n) end
local function refresh()
local h=tonumber(os.date("%H")) or 12
local ar=D.lang=="ar"
local g
if ar then g=(h<5) and "مرحبًا" or (h<12 and "صباح الخير" or "مساء الخير")
else g=(h<5) and "Good night" or (h<12 and "Good morning" or (h<18 and "Good afternoon" or "Good evening")) end
greet.Text=g
capP.Text=ar and "اللاعبون" or "PLAYERS"
capS.Text=ar and "الجلسة" or "SESSION"
capA.Text=ar and "المفعّل" or "ACTIVE"
valP.Text=#Players:GetPlayers().."/"..Players.MaxPlayers
local el=os.time()-t0
valS.Text=two(mf(el/3600))..":"..two(mf(el%3600/60))..":"..two(el%60)
local n=0
for key,e in D.reg do
local tab=key:match("^([^/]+)/")
if tab and tab~="Settings" and e.k=="t" then
local ok,v=pcall(function() return e.o.Get() end)
if ok and v==true then n+=1 end
end
end
valA.Text=tostring(n)
end
refresh()
local hacc,tacc=0,0
Q(dU.RS.Heartbeat:Connect(function(dt)
hacc+=dt
if hacc<0.5 then return end
tacc+=hacc
hacc=0
refresh()
if tacc>=7 then
tacc=0
tipIdx=tipIdx%#tips+1
local fo=tw(tipL,0.25,{TextTransparency=1})
fo.Completed:Once(function()
tipL.Text=tips[tipIdx]
tw(tipL,0.35,{TextTransparency=0})
end)
end
end))
end)
aB(function()
local p=aO.Player
dU.P(66,"LOADING PLAYER MODULE")
H(p,"Character")
ah(p,"WalkSpeed",16,200,mc(al.Walk,16,200),function(v) bi.WalkSpeed=v aq() end,{icon="speed"})
ah(p,"JumpPower",50,300,mc(al.Jump,50,300),function(v) bi.JumpPower=v aq() end,{icon="jump"})
Toggle(p,"Infinite jump",false,function(v) fv.infJump=v end,nil,{icon="jump"})
do
-- Arabic captions for the new controls
for k,v in pairs({
["Advanced"]="متقدّم",["Intel"]="معلومات",["Movement boost"]="تعزيز الحركة",["Combat"]="القتال",
["Loop fling"]="فلنق متكرر",["Keeps flinging the selected player until you turn it off"]="يستمر بقذف اللاعب المحدد حتى توقفه",
["Stare at"]="التحديق",["Always faces the selected player"]="يواجه اللاعب المحدد دائمًا",
["Bring (client)"]="سحب اللاعب (محلي)",["Pulls the selected player in front of you on your screen"]="يسحب اللاعب المحدد أمامك على شاشتك",
["Expand hitbox"]="تكبير الهيتبوكس",["Enlarges the selected player's hitbox (client side)"]="يكبّر هيتبوكس اللاعب المحدد (من جهتك)",
["Hitbox size"]="حجم الهيتبوكس",["Holding"]="يحمل",["Team"]="الفريق",["Account age"]="عمر الحساب",
["TP walk"]="مشي سريع (TP)",["Moves your character directly, ignores WalkSpeed limits"]="يحرّك شخصيتك مباشرة ويتجاوز حد السرعة",
["TP walk speed"]="سرعة مشي TP",["Bunny hop"]="قفز الأرنب",["Jumps automatically every time you land while moving"]="يقفز تلقائيًا عند كل هبوط أثناء الحركة",
["Spin"]="الدوران",["Spin speed"]="سرعة الدوران",["Swim anywhere"]="سباحة في أي مكان",["Float"]="الطفو",
["Walks on an invisible platform at your current height"]="تمشي على منصة غير مرئية بارتفاعك الحالي",
["Anti-fling"]="مضاد الفلنق",["Other players stop colliding with you and your speed is capped"]="اللاعبون الآخرون لا يصطدمون بك وسرعتك محدودة",
["Walk fling"]="فلنق بالمشي",["Flings anyone you touch"]="يقذف أي لاعب تلمسه",
["Appearance"]="المظهر",["Copy skin"]="نسخ السكن",["Restore look"]="استرجاع مظهري",["Copy clothes"]="نسخ الملابس",
["Copy accessories"]="نسخ الإكسسوارات",["Copy body colors"]="نسخ ألوان الجسم",["Copy face & head"]="نسخ الوجه والرأس",
["Copy body scale"]="نسخ حجم الجسم",["Fly buttons"]="أزرار الطيران",["Floating branch buttons: tap the orb to fly, drag it to move"]="أزرار عائمة متفرعة: اضغط الدائرة للطيران واسحبها لتحريكها",["Copy animations"]="نسخ الحركات",["Walk, run, jump and idle animations"]="حركات المشي والجري والقفز والوقوف",["Keep skin after respawn"]="إبقاء السكن بعد الموت",
["Shirt, pants and graphic tee"]="القميص والبنطلون والتيشيرت",["Hats, hair and layered items"]="القبعات والشعر والعناصر المتعددة الطبقات",
["Skin, torso and limb colours"]="ألوان الرأس والجسم والأطراف",["Face, head and body parts"]="الوجه والرأس وأجزاء الجسم",
["Height, width, depth and head size"]="الطول والعرض والعمق وحجم الرأس",["Applies the look again after you respawn"]="يعيد تطبيق المظهر بعد إعادة الظهور",
["Auto rescue"]="إنقاذ تلقائي",["Spin fling"]="فلنق بالدوران",["Spins your heavy body and flings anyone who touches you"]="يدوّر جسمك الثقيل ويقذف من يلمسك",["Fly fling"]="فلنق بالطيران",["Fly around and fling anyone you touch"]="تطير وتقذف أي لاعب تلمسه",["Teleports you back if you fall into the void or get flung away"]="يعيدك لمكان آمن إن سقطت في الفراغ أو قُذفت بعيدًا",
}) do
if not D.TR[k] then D.TR[k]=v D.TRL[k:lower()]=v end
end
H(p,"Movement boost")
local PX={tp=false,tpSpeed=2,bhop=false,spin=false,spinSpeed=10,float=false,floatY=0,anti=false,wfling=false,swim=false,rescue=true}
local safeCF,safeT,swimBeat,swimDied,swimT=nil,0,nil,nil,nil
local wfTok=0
local fpart,oldGrav
local function humA()
local c=player.Character
return c and c:FindFirstChildOfClass("Humanoid")
end
Toggle(p,"TP walk",false,function(v) PX.tp=v end,"Moves your character directly, ignores WalkSpeed limits",{icon="speed"})
ah(p,"TP walk speed",1,10,PX.tpSpeed,function(v) PX.tpSpeed=v end,{step=0.5,decimals=1,icon="speed"})
Toggle(p,"Bunny hop",false,function(v) PX.bhop=v end,"Jumps automatically every time you land while moving",{icon="jump"})
Toggle(p,"Spin",false,function(v) PX.spin=v end,nil,{icon="origin"})
ah(p,"Spin speed",1,30,PX.spinSpeed,function(v) PX.spinSpeed=v end,{step=1,decimals=0,icon="speed"})
local function swimStop()
PX.swim=false
if swimBeat then swimBeat:Disconnect() swimBeat=nil end
if swimDied then swimDied:Disconnect() swimDied=nil end
if oldGrav then Workspace.Gravity=oldGrav oldGrav=nil end
local h=humA()
if h then
for _,s in ipairs(Enum.HumanoidStateType:GetEnumItems()) do
if s~=Enum.HumanoidStateType.None then pcall(function() h:SetStateEnabled(s,true) end) end
end
pcall(function() h:ChangeState(Enum.HumanoidStateType.GettingUp) end)
end
end
swimT=Toggle(p,"Swim anywhere",false,function(v)
if not v then swimStop() return end
local h=humA()
if not h then swimT.Set(false,true) return end
if PX.swim then return end
PX.swim=true
oldGrav=Workspace.Gravity
Workspace.Gravity=0
for _,s in ipairs(Enum.HumanoidStateType:GetEnumItems()) do
if s~=Enum.HumanoidStateType.None and s~=Enum.HumanoidStateType.Dead then
pcall(function() h:SetStateEnabled(s,false) end)
end
end
pcall(function() h:ChangeState(Enum.HumanoidStateType.Swimming) end)
swimDied=h.Died:Connect(function()
swimStop()
swimT.Set(false,true)
end)
swimBeat=RunService.Heartbeat:Connect(function()
local r=aJ()
local hh=humA()
if r and hh and hh.MoveDirection.Magnitude==0 and not UserInputService:IsKeyDown(Enum.KeyCode.Space) then
r.AssemblyLinearVelocity=Vector3.zero
end
end)
end,"Swim through the air and walk through the sky",{icon="wind"})
Q(player.CharacterAdded:Connect(function()
if PX.swim then swimStop() swimT.Set(false,true) end
end))
local function floatOff()
if fpart then pcall(function() fpart:Destroy() end) fpart=nil end
end
Toggle(p,"Float",false,function(v)
PX.float=v
if v then
local r=aJ()
if not r then return end
PX.floatY=r.Position.Y-3.6
fpart=Instance.new("Part")
fpart.Name="RSB_Float"
fpart.Anchored=true
fpart.CanCollide=true
fpart.Transparency=1
fpart.Size=Vector3.new(7,1,7)
fpart.Parent=Workspace
else
floatOff()
end
end,"Walks on an invisible platform at your current height",{icon="up"})
H(p,"Combat")
Toggle(p,"Anti-fling",false,function(v) PX.anti=v end,"Other players stop colliding with you and your speed is capped",{icon="team"})
local wfT
wfT=Toggle(p,"Walk fling",false,function(v)
PX.wfling=v
wfTok+=1
local my=wfTok
if not v then return end
task.spawn(function()
local nudge=0.1
while PX.wfling and wfTok==my and dn do
RunService.Heartbeat:Wait()
local r=aJ()
local h=humA()
if r and r.Parent and h and h.Health>0 then
local vel=r.AssemblyLinearVelocity
if vel.Magnitude<400 then
r.AssemblyLinearVelocity=vel*10000+Vector3.new(0,10000,0)
RunService.RenderStepped:Wait()
if r.Parent then r.AssemblyLinearVelocity=vel end
RunService.Stepped:Wait()
if r.Parent then
r.AssemblyLinearVelocity=vel+Vector3.new(0,nudge,0)
nudge=-nudge
end
end
end
end
end)
end,"Flings anyone you touch",{icon="aoe"})
-- [v0.5] Spin fling (Infinite Yield "fling"): heavy spinning body, SELF STAYS COLLIDABLE
-- (v0.4 bug: self-noclip meant our body could never physically touch anyone, so nobody got pushed. Fixed.)
local sf={tok=0,saved={},bav=nil,died=nil}
local sfT
local function spinFlingStop()
sf.tok+=1
if sf.died then sf.died:Disconnect() sf.died=nil end
if sf.bav then pcall(function() sf.bav:Destroy() end) sf.bav=nil end
for d,st in pairs(sf.saved) do
if d and d.Parent then
pcall(function()
d.CustomPhysicalProperties=st.cpp
d.Massless=st.massless
d.AssemblyLinearVelocity=Vector3.zero
d.AssemblyAngularVelocity=Vector3.zero
end)
end
end
sf.saved={}
end
local function spinFlingStart()
spinFlingStop()
local ch,r,h=player.Character,aJ(),humA()
if not (ch and r and h) then F("Fling","No character","warn") return false end
local my=sf.tok
for _,d in ipairs(ch:GetDescendants()) do
if d:IsA("BasePart") then
sf.saved[d]={cpp=d.CustomPhysicalProperties,massless=d.Massless}
d.CustomPhysicalProperties=PhysicalProperties.new(100,0.3,0.5)
d.Massless=true
d.CanCollide=true -- must stay collidable or we can never physically push anyone
end
end
local bav=Instance.new("BodyAngularVelocity")
bav.Name="RSB_SpinFling"
bav.MaxTorque=Vector3.new(0,math.huge,0)
bav.P=math.huge
bav.AngularVelocity=Vector3.new(0,99999,0)
bav.Parent=r
sf.bav=bav
sf.died=h.Died:Connect(function()
spinFlingStop()
if sfT then sfT.Set(false,true) end
end)
task.spawn(function()
while PX.sfling and sf.tok==my and dn do
if bav.Parent then bav.AngularVelocity=Vector3.new(0,99999,0) end
task.wait(0.2)
if bav.Parent then bav.AngularVelocity=Vector3.zero end
task.wait(0.1)
end
end)
return true
end
sfT=Toggle(p,"Spin fling",false,function(v)
PX.sfling=v
if v then
if not spinFlingStart() then PX.sfling=false sfT.Set(false,true) end
else
spinFlingStop()
end
end,"Spins your heavy body and flings anyone who touches you",{icon="aoe"})
-- [v0.5] Fly fling (Infinite Yield "flyfling"): fly normally, anyone who touches you gets a push
-- (v0.4 bug: ran Fly + Walk fling's velocity loop at the same time; they fought every frame and
--  cancelled each other out, so the character never actually flew. Fixed: fly alone, and only
--  pulse velocity for 1 frame on actual contact, which doesn't fight the Fly constraint.)
local ffConns,ffCooldown={},{}
local function flyFlingStop()
for _,c in ipairs(ffConns) do pcall(function() c:Disconnect() end) end
ffConns={}
ffCooldown={}
end
local function flyFlingPulse()
local r=aJ()
if not r then return end
local now=os.clock()
if ffCooldown.t and now-ffCooldown.t<0.5 then return end
ffCooldown.t=now
pcall(function()
r.AssemblyLinearVelocity=Vector3.new((math.random()-0.5)*1800,1800,(math.random()-0.5)*1800)
end)
end
local function flyFlingHook(ch)
if not ch then return end
for _,d in ipairs(ch:GetDescendants()) do
if d:IsA("BasePart") then
table.insert(ffConns,d.Touched:Connect(function(hit)
local plr=hit and hit.Parent and Players:GetPlayerFromCharacter(hit.Parent)
if plr and plr~=player then flyFlingPulse() end
end))
end
end
end
local ffT
ffT=Toggle(p,"Fly fling",false,function(v)
PX.ffling=v
if v then
if not aJ() then F("Fling","No character","warn") PX.ffling=false ffT.Set(false,true) return end
Fly.set(true)
flyFlingStop()
flyFlingHook(player.Character)
table.insert(ffConns,player.CharacterAdded:Connect(function(c)
if PX.ffling then task.wait(0.5) flyFlingHook(c) end
end))
else
flyFlingStop()
Fly.set(false)
end
end,"Fly around; anyone who touches you gets pushed away",{icon="fly"})
Toggle(p,"Auto rescue",true,function(v) PX.rescue=v end,"Teleports you back if you fall into the void or get flung away",{icon="team"})
Q(RunService.Heartbeat:Connect(function(dt)
local ch=player.Character
local r=aJ()
local h=humA()
if not (ch and r and h) then return end
if h.Health<=0 then return end
if PX.tp and h.MoveDirection.Magnitude>0 then
local tsp=PX.tpSpeed*10
if D.snapCap and tsp>D.snapCap then tsp=D.snapCap end
ch:TranslateBy(h.MoveDirection*tsp*dt)
end
if PX.bhop and h.MoveDirection.Magnitude>0 and h.FloorMaterial~=Enum.Material.Air then
h.Jump=true
end
if PX.spin and not PX.wfling then
r.CFrame=r.CFrame*CFrame.Angles(0,PX.spinSpeed*dt*2,0)
end
if PX.rescue and not D.busyFling then
local dh=Workspace.FallenPartsDestroyHeight
local pos=r.Position
local sp=r.AssemblyLinearVelocity.Magnitude
if pos.Y<dh+60 or pos.Y>200000 or pos.X~=pos.X or (sp>5000 and not PX.wfling) then
if safeCF then
ch:PivotTo(safeCF)
r.AssemblyLinearVelocity=Vector3.zero
r.AssemblyAngularVelocity=Vector3.zero
end
elseif os.clock()-safeT>0.25 and sp<150 and pos.Y>dh+120 and h.FloorMaterial~=Enum.Material.Air then
safeCF=r.CFrame
safeT=os.clock()
end
end
if fpart then
fpart.CFrame=CFrame.new(r.Position.X,PX.floatY,r.Position.Z)
end
if PX.anti then
if r.AssemblyLinearVelocity.Magnitude>160 and not PX.wfling then
r.AssemblyLinearVelocity=Vector3.zero
r.AssemblyAngularVelocity=Vector3.zero
end
for _,op in ipairs(Players:GetPlayers()) do
if op~=player and op.Character then
for _,d in ipairs(op.Character:GetChildren()) do
if d:IsA("BasePart") and d.CanCollide then d.CanCollide=false end
end
end
end
end
end))
Q({Disconnect=function()
PX.wfling=false
PX.sfling=false
PX.ffling=false
pcall(spinFlingStop)
pcall(flyFlingStop)
floatOff()
swimStop()
end})
end
p=aO.Fly
-- the fly panel is its own draggable widget, visible unless the user closed it
if O.flyPanel==nil then O.flyPanel=false end
H(p,"Flight status")
do
local hero=e3(p,156,"flight status speed altitude mode hud")
local strip=z("Frame",{Size=UN(1,-28,0,2),Position=UO(14,0),BC=j.Accent,BT=0.1,Parent=hero})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,1),NK(0.5,0),NK(1,1)}),Parent=strip})
local halo=z("Frame",{Size=UO(22,22),Position=UO(9,11),BC=j.Sub,BT=0.9,Parent=hero})
C(halo,11)
local dot=z("Frame",{Size=UO(10,10),Position=UO(15,17),BC=j.Sub,Parent=hero})
C(dot,5)
local statusL=P(hero,"STANDBY",12,j.Sub,N)
statusL.Position=UO(36,12)
statusL.Size=UN(0.5,-36,0,20)
local coreL=P(hero,"RSB FLIGHT CORE",10,j.Sub,FONT_M,dU.XR)
coreL.Position=UN(0.5,-16,0,12)
coreL.Size=UN(0.5,0,0,20)
coreL.TextTransparency=0.35
local bigL=P(hero,"000",46,j.Text,Enum.Font.GothamBlack)
bigL.Position=UO(16,32)
bigL.Size=UO(150,50)
local unitL=P(hero,"STUDS / SEC",10,j.Sub,FONT_M)
unitL.Position=UO(18,80)
unitL.Size=UO(120,14)
local art=P(hero,"    /\\    \n  _/  \\_  \n /_ \\/ _\\ \n   \\||/   ",10,j.Accent,FONT_M,dU.XR)
art.TextTruncate=Enum.TextTruncate.None
art.TextYAlignment=Enum.TextYAlignment.Top
art.TextTransparency=0.1
art.Position=UN(1,-96,0,34)
art.Size=UO(80,52)
local img=z("ImageLabel",{BT=1,Image="rbxassetid://96173796005262",ScaleType=Enum.ScaleType.Fit,ImageTransparency=1,AnchorPoint=V2(1,0),Position=UN(1,-14,0,32),Size=UO(84,66),Parent=hero})
art.Visible=false
task.spawn(function()
local st=Enum.AssetFetchStatus.Success
pcall(function() ContentProvider:PreloadAsync({img},function(_,s) st=s end) end)
if st~=Enum.AssetFetchStatus.Success then
img:Destroy()
art.Visible=true
else
tw(img,0.5,{ImageTransparency=0})
dU.TS:Create(img,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UN(1,-14,0,27)}):Play()
end
end)
local track=z("Frame",{Position=UO(16,102),Size=UN(1,-32,0,6),BC=j.Base,BT=0.2,Parent=hero})
C(track,3)
stroke(track,j.White,0.92,1)
local fill=z("Frame",{Size=UN(0,0,1,0),BC=j.Accent,Parent=track})
C(fill,3)
R(fill,M(255,255,255),M(176,176,176),90)
local tiles=z("Frame",{Position=UO(14,116),Size=UN(1,-28,0,30),BT=1,Parent=hero})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,8),SortOrder=dU.e1,Parent=tiles})
local function tile(cap,order)
local t=z("Frame",{Size=UN(1/3,-6,1,0),BC=j.Base,BT=0.3,LayoutOrder=order,Parent=tiles})
C(t,8)
stroke(t,j.White,0.92,1)
local c1=P(t,cap,10,j.Sub,FONT_M)
c1.Position=UO(9,0)
c1.Size=UN(0.4,-9,1,0)
local v1=P(t,"—",13,j.Text,N,dU.XR)
v1.Position=UN(0.4,0,0,0)
v1.Size=UN(0.6,-9,1,0)
return v1
end
local altV=tile("ALT",1)
local modeV=tile("MODE",2)
local topV=tile("TOP",3)
J(function(c)
strip.BackgroundColor3=c
fill.BackgroundColor3=c
art.TextColor3=c
end)
local acc=0
Q(dU.RS.RenderStepped:Connect(function(dt)
acc+=dt
if acc<0.1 then return end
acc=0
if D.currentTab~="Fly" or not hero.Parent then return end
local on=Fly.enabled
local spd=on and Fly.vel.Magnitude or 0
local top=Fly.speed*((Fly.boost or Fly.kBoost) and 1.8 or 1)
if D.snapCap and top>D.snapCap then top=D.snapCap end
bigL.Text=string.format("%03d",mf(spd+0.5))
statusL.Text=on and ((spd>top*0.05) and "AIRBORNE" or "HOVERING") or "STANDBY"
local col=on and j.Good or j.Sub
dot.BackgroundColor3=col
halo.BackgroundColor3=col
statusL.TextColor3=col
halo.BackgroundTransparency=on and (0.74+0.16*math.sin(os.clock()*4)) or 0.92
tw(fill,0.1,{Size=UN(mc(spd/mx(top,1),0,1),0,1,0)})
local rt=aJ()
altV.Text=rt and string.format("%d st",mf(rt.Position.Y+0.5)) or "—"
modeV.Text=(Fly.mode=="Camera") and "CAMERA" or "LEVEL"
topV.Text=tostring(mf(top+0.5))
end))
end
H(p,"Flight controls")
UI.fly=Toggle(p,"Fly",false,function(v) Fly.set(v) end,"Move with joystick / WASD",{icon="fly"})
UI.flySpeed=ah(p,"Fly speed",10,300,Fly.speed,function(v) Fly.speed=v Fly.save() Fly.refresh() end,{icon="speed"})
UI.flyMode=U(p,"Fly mode",{"Camera","Level"},Fly.mode,function(v) Fly.mode=v Fly.save() Fly.refresh() end)
H(p,"Anti-snap")
Toggle(p,"Anti-snap",O.snap.on~=false,function(v)
O.snap.on=v
W()
D.snapRefresh()
if D.snapUpd then D.snapUpd() end
end,"Detects a server snap-back or freeze and learns a safe speed per map",{icon="shield"})
ah(p,"Max speed cap",0,300,mc(tonumber(O.snap.manual) or 0,0,300),function(v)
O.snap.manual=mf(v+0.5)
W()
D.snapRefresh()
if D.snapUpd then D.snapUpd() end
end,"0 = let anti-snap decide automatically",{step=5,decimals=0,icon="speed"})
do
local isAr=D.lang=="ar"
local st,col=(function()
if D.snapState=="off" then return isAr and "متوقف" or "OFF",j.Sub end
if D.snapState=="manual" then return isAr and "يدوي" or "MANUAL",j.Accent end
if D.snapState=="limited" then return isAr and "محدود" or "LIMITED",j.Warn end
if D.snapState=="learning" then return isAr and "قيد التعلّم" or "LEARNING",j.Good end
return isAr and "مفتوح" or "OPEN",j.Sub
end)()
D.snapRow=a1(p,"Status",st..(D.snapCap and (" · "..mf(D.snapCap+0.5)) or ""),col,"speed")
end
D.snapBoundsRow=a1(p,"Known safe range",(D.snapBounds and D.snapBounds.hi) and (mf((D.snapBounds.lo or 0)+0.5).." - "..mf(D.snapBounds.hi+0.5)) or "—",j.Sub,"sliders")
V(p,{
{Text="Mark current speed safe",IconKey="check",Callback=function() if D.snapMarkSafe then D.snapMarkSafe() end end},
{Text="Reset learned caps",IconKey="undo",Callback=function()
O.snap.caps={}
W()
D.snapRefresh()
if D.snapUpd then D.snapUpd() end
F("Anti-snap","Learned caps cleared","info")
end},
})
H(p,"Feel & motion")
ah(p,"Fly smoothing",2,20,Fly.accel,function(v) Fly.accel=v Fly.save() end,{icon="smooth"})
Toggle(p,"Fly tilt",Fly.tilt,function(v) Fly.tilt=v Fly.save() end,"Leans the character while flying",{icon="tilt"})
H(p,"Pose & style")
Toggle(p,"Fly animation",FlyAnim.enabled,function(v)
FlyAnim.enabled=v
O.flyAnim=v
W()
if not v then pcall(FlyAnim.stop) elseif Fly.enabled then pcall(FlyAnim.start) end
end,"Pro flight pose, wing trails and hover motion",{icon="anim"})
U(p,"Fly style",{"Superman","Wings","Ninja","Jet"},FlyAnim.style,function(v)
FlyAnim.style=v
O.flyStyle=v
W()
end)
local function flyAnimRestart() if Fly.enabled and FlyAnim.enabled then pcall(FlyAnim.start) end end
U(p,"Pose mode",{"Everyone sees","Only me"},FlyAnim.useRep and "Everyone sees" or "Only me",function(v)
FlyAnim.useRep=(v=="Everyone sees")
O.flyRep=FlyAnim.useRep
W()
flyAnimRestart()
end)
dE(p,"Pose pack",{"Auto","Superhero","Levitation","Astronaut","Ninja","Game","Default"},FlyAnim.pack,function(v)
FlyAnim.pack=v
O.flyPack=v
W()
flyAnimRestart()
end)
dg(p,"Custom pose ID","ids: hover, forward, up, down",FlyAnim.custom,function(text)
FlyAnim.custom=tostring(text or ""):gsub("[^%d%s,]","")
O.flyCustom=FlyAnim.custom
W()
flyAnimRestart()
end)
Toggle(p,"Flight FX",FlyAnim.fxOn,function(v)
FlyAnim.fxOn=v
O.flyFx=v
W()
flyAnimRestart()
end,"Wind streaks, glow and shock rings (only you see them)",{icon="anim"})
Toggle(p,"Speed FOV",FlyAnim.fovOn,function(v)
FlyAnim.fovOn=v
O.flyFov=v
W()
flyAnimRestart()
end,"Camera widens smoothly with speed and boost",{icon="camera"})
Toggle(p,"Fly trails",FlyAnim.trailsOn,function(v)
FlyAnim.trailsOn=v
O.flyTrails=v
W()
flyAnimRestart()
end,"Soft trails from hands and feet",{icon="anim"})
H(p,"Hotkeys & panel")
Toggle(p,"Fly hotkeys",Fly.keys,function(v) Fly.keys=v Fly.save() end,"F = toggle · E/Space = up · Q/Ctrl = down · Shift = boost",{icon="key"})
UI.flyOrbT=Toggle(p,"Fly buttons",O.flyOrb~=false,function(v) O.flyOrb=v W() if Fly.showOrb then Fly.showOrb(v) end end,"Floating branch buttons: tap the orb to fly, drag it to move",{icon="panel"})
UI.flyPanelT=Toggle(p,"Fly panel",O.flyPanel~=false,function(v) O.flyPanel=v W() Fly.showPanel(v) end,"Small draggable fly menu",{icon="panel"})
local gW=V(p,{{Text="Up",IconKey="up"},{Text="Down",IconKey="down"}})
for i,key in ipairs({"up","down"}) do
local btn=gW[i].Button
btn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then Fly[key]=true end end)
btn.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then Fly[key]=false end end)
btn.MouseLeave:Connect(function() Fly[key]=false end)
end
end)
do
local W_,H_=180,120
local pos=V2(tonumber(O.flyX) or 16,tonumber(O.flyY) or 170)
local panel=aj(aC,UO(W_,H_),UO(pos.X,pos.Y),14,0.35)
panel.Name="FlyPanel"
panel.Active=true
panel.Visible=O.flyPanel~=false
local drag=z("Frame",{Size=UN(1,-110,0,30),BT=1,Active=true,Parent=panel})
local dot=z("Frame",{Size=UO(8,8),Position=UO(12,11),BC=j.Sub,Parent=panel})
C(dot,4)
local title=P(panel,"FLY",13,j.Text,N)
title.Position=UO(26,0)
title.Size=UO(50,30)
local function chip(text,x,w,y,h,size)
local b=z("TextButton",{
Size=UO(w,h),Position=UO(x,y),BC=j.Face,BT=0.25,Text=text,TextSize=size or 16,Font=N,
TC=j.Text,AutoButtonColor=false,Parent=panel,
})
C(b,9)
stroke(b,j.White,0.88,1)
b.MouseEnter:Connect(function() tw(b,0.12,{BackgroundTransparency=0.05}) end)
b.MouseLeave:Connect(function() tw(b,0.15,{BackgroundTransparency=0.25}) end)
return b
end
local modeB=chip("CAM",W_-82,46,5,20,11)
local closeB=chip("×",W_-30,22,5,20,15)
z("Frame",{Size=UN(1,-20,0,1),Position=UO(10,31),BC=j.White,BT=0.9,Parent=panel})
local powerB=chip("OFF",10,54,38,34,14)
local minusB=chip("−",70,30,38,34,18)
local valL=P(panel,"60",15,j.Text,N,dU.XC)
valL.Position=UO(100,38)
valL.Size=UO(40,34)
local plusB=chip("+",140,30,38,34,18)
local upB=chip("▲",10,50,78,34,15)
local downB=chip("▼",65,50,78,34,15)
local boostB=chip("⚡",120,50,78,34,15)
Fly.refresh=function()
local on=Fly.enabled
dot.BackgroundColor3=on and j.Good or j.Sub
powerB.Text=on and "ON" or "OFF"
powerB.TextColor3=on and j.Dark or j.Text
tw(powerB,0.15,{BackgroundColor3=on and j.Good or j.Face})
valL.Text=tostring(mf(Fly.speed+0.5))
modeB.Text=(Fly.mode=="Camera") and "CAM" or "LVL"
modeB.TextColor3=j.Accent
boostB.TextColor3=Fly.boost and j.Accent or j.Text
if UI.flyMode then UI.flyMode.Set(Fly.mode) end
end
J(function() Fly.refresh() end)
Fly.showPanel=function(v) panel.Visible=v end
local function setSpeed(v)
Fly.speed=mc(v,10,300)
Fly.save()
if UI.flySpeed then UI.flySpeed.Set(Fly.speed,true) end
Fly.refresh()
end
powerB.Activated:Connect(function() Fly.set(not Fly.enabled) end)
minusB.Activated:Connect(function() setSpeed(Fly.speed-10) end)
plusB.Activated:Connect(function() setSpeed(Fly.speed+10) end)
modeB.Activated:Connect(function()
Fly.mode=(Fly.mode=="Camera") and "Level" or "Camera"
Fly.save()
Fly.refresh()
end)
boostB.Activated:Connect(function() Fly.boost=not Fly.boost Fly.refresh() end)
closeB.Activated:Connect(function()
panel.Visible=false
O.flyPanel=false
W()
if UI.flyPanelT then UI.flyPanelT.Set(false,true) end
end)
for key,btn in {up=upB,down=downB} do
btn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then Fly[key]=true end end)
btn.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then Fly[key]=false end end)
btn.MouseLeave:Connect(function() Fly[key]=false end)
end
do
local at,s0,p0
drag.InputBegan:Connect(function(input)
if input.UserInputType==dU.M1 or input.UserInputType==dU.TH then
at,s0,p0=input,input.Position,pos
end
end)
Q(dU.IS.InputChanged:Connect(function(input)
if at and (input.UserInputType==dU.MM or (input.UserInputType==dU.TH and input==at)) then
local d=input.Position-s0
local sz=aC.AbsoluteSize
pos=V2(mc(p0.X+d.X,0,mx(sz.X-W_,0)),mc(p0.Y+d.Y,0,mx(sz.Y-H_,0)))
panel.Position=UO(pos.X,pos.Y)
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
if at and (input==at or (input.UserInputType==dU.M1 and at.UserInputType==dU.M1)) then
at=nil
O.flyX,O.flyY=pos.X,pos.Y
W()
end
end))
end
end
aB(function()
local S,BR,RAD=68,52,108
-- [v5.17] image-based fly buttons (IDs supplied by the user)
local IMG={
fly=131318477672556,stop=101672169872098,boost=114277529176758,
plus=135513249596196,minus=113190661474691,up=112149623629143,down=127764686360460,
}
-- try rbxassetid first, then the rbxthumb fallback (works when the ID is a Decal id); returns false if neither loads
local function loadImg(lbl,id,onFail)
task.spawn(function()
for _,fmt in {"rbxassetid://%s","rbxthumb://type=Asset&id=%s&w=150&h=150"} do
local url=string.format(fmt,id)
lbl.Image=url
local ok=false
pcall(function()
ContentProvider:PreloadAsync({lbl},function(_,st) ok=(st==Enum.AssetFetchStatus.Success) end)
end)
if ok then return end
end
lbl.Image=""
if onFail then onFail() end
end)
end
local pos=V2(tonumber(O.flyOrbX) or 24,tonumber(O.flyOrbY) or 260)
local root=z("Frame",{Name="FlyOrb",Size=UO(S,S),Position=UO(pos.X,pos.Y),BT=1,Visible=O.flyOrb~=false,Parent=aC})
local glow=z("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(S+16,S+16),BC=j.Accent,BT=0.9,ZIndex=2,Parent=root})
C(glow,(S+16)//2)
local orb=z("TextButton",{Size=US(1,1),BC=j.Base,BT=0.08,Text="",AutoButtonColor=false,ZIndex=3,Parent=root})
C(orb,S//2)
local ring=stroke(orb,j.Accent,0.05,2)
local osc=z("UIScale",{Parent=orb})
-- orb icon: fly image when idle, stop image while flying
local orbIcon=z("ImageLabel",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=US(0.82,0.82),BT=1,ScaleType=Enum.ScaleType.Fit,ZIndex=5,Parent=orb})
local orbTxt=P(orb,"✈",24,j.Text,N,dU.XC)
orbTxt.Size=US(1,1) orbTxt.ZIndex=5 orbTxt.Visible=false
local orbOK={fly=true,stop=true}
local orbShown
local function setOrbIcon(on,force)
local key=on and "stop" or "fly"
if orbShown==key and not force then return end
orbShown=key
orbTxt.Text=on and "■" or "✈"
orbTxt.Visible=not orbOK[key]
orbIcon.Visible=orbOK[key]
orbIcon.ImageTransparency=1
loadImg(orbIcon,IMG[key],function() orbOK[key]=false if orbShown==key then orbIcon.Visible=false orbTxt.Visible=true end end)
tw(orbIcon,0.2,{ImageTransparency=0})
end
local spd=P(root,"60",11,j.Text,N,dU.XC)
spd.AnchorPoint=V2(0.5,0)
spd.Position=UN(0.5,0,1,3)
spd.Size=UO(46,14)
local pin=z("TextButton",{AnchorPoint=V2(0.5,0.5),Position=UN(1,-4,0,4),Size=UO(20,20),BC=j.Face,BT=0.1,Text="...",TextSize=12,Font=N,TC=j.Text,AutoButtonColor=false,ZIndex=6,Parent=root})
C(pin,10)
stroke(pin,j.White,0.8,1)
local defs={
{key="up",txt="▲",img=IMG.up},{key="down",txt="▼",img=IMG.down},{key="boost",txt="⚡",img=IMG.boost},
{key="plus",txt="+",img=IMG.plus},{key="minus",txt="−",img=IMG.minus},{key="mode",txt="CAM"},
}
local br={}
local closedPos=UO(S/2-BR/2,S/2-BR/2)
for i,d in ipairs(defs) do
local b=z("TextButton",{Size=UO(BR,BR),Position=closedPos,BC=j.Base,BT=0.1,Text="",AutoButtonColor=false,ZIndex=4,Visible=false,Parent=root})
C(b,BR//2)
local bs=stroke(b,j.White,0.8,1)
local sc=z("UIScale",{Scale=0,Parent=b})
local ic
if d.img then
ic=z("ImageLabel",{AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=US(0.8,0.8),BT=1,ScaleType=Enum.ScaleType.Fit,ZIndex=5,Parent=b})
local fb=P(b,d.txt,18,j.Text,N,dU.XC)
fb.Size=US(1,1) fb.ZIndex=5 fb.Visible=false
loadImg(ic,d.img,function() ic.Visible=false fb.Visible=true end)
else
local fb=P(b,d.txt,11,j.Text,N,dU.XC)
fb.Size=US(1,1) fb.ZIndex=5
ic=fb
end
br[i]={b=b,sc=sc,d=d,ic=ic,st=bs}
end
local isOpen,forceOpen=false,false
local function targets()
local sz=aC.AbsoluteSize
local cx,cy=pos.X+S/2,pos.Y+S/2
local base=math.atan2(sz.Y/2-cy,sz.X/2-cx)
local n=#defs
local step=math.rad(150)/(n-1)
local out={}
for i=1,n do
local a=base+(i-(n+1)/2)*step
-- keep every button fully on screen
local x=S/2+math.cos(a)*RAD-BR/2
local y=S/2+math.sin(a)*RAD-BR/2
x=mc(x,-pos.X,sz.X-pos.X-BR)
y=mc(y,-pos.Y,sz.Y-pos.Y-BR)
out[i]=UO(x,y)
end
return out
end
local function layout(open)
local tg=targets()
for i,e in ipairs(br) do
task.delay((i-1)*0.025,function()
if open then
e.b.Visible=true
tw(e.b,0.38,{Position=tg[i]},dU.EB)
tw(e.sc,0.32,{Scale=1},dU.EB)
else
tw(e.b,0.2,{Position=closedPos})
tw(e.sc,0.2,{Scale=0})
task.delay(0.22,function() if not isOpen then e.b.Visible=false end end)
end
end)
end
end
local function setOpen(v)
if v==isOpen then return end
isOpen=v
layout(v)
end
local function tint(e,active)
local col=active and j.Accent or j.White
tw(e.st,0.15,{Color=col,Transparency=active and 0.1 or 0.8})
if e.ic:IsA("ImageLabel") then tw(e.ic,0.15,{ImageColor3=active and j.Accent or Color3.new(1,1,1)}) end
end
local function refresh()
local on=Fly.enabled
local col=on and j.Good or j.Accent
tw(ring,0.2,{Color=col})
tw(glow,0.25,{BackgroundColor3=col,BackgroundTransparency=on and 0.72 or 0.9})
setOrbIcon(on)
spd.Text=tostring(mf(Fly.speed+0.5))
br[6].ic.Text=(Fly.mode=="Camera") and "CAM" or "LVL"
br[6].ic.TextColor3=j.Accent
tint(br[3],Fly.boost)
tint(br[1],Fly.up)
tint(br[2],Fly.down)
pin.TextColor3=forceOpen and j.Accent or j.Text
setOpen(on or forceOpen)
end
local prev=Fly.refresh
Fly.refresh=function()
prev()
refresh()
end
Fly.showOrb=function(v) root.Visible=v end
J(function() refresh() end)
-- branch actions
local function setSpeed(v)
Fly.speed=mc(v,10,300)
Fly.save()
if UI.flySpeed then UI.flySpeed.Set(Fly.speed,true) end
Fly.refresh()
end
local rep=0
for i,e in ipairs(br) do
local b,k=e.b,e.d.key
local function press(input)
local t=input.UserInputType
return t==dU.M1 or t==dU.TH
end
if k=="up" or k=="down" or k=="boost" then
b.InputBegan:Connect(function(input)
if press(input) then
if k=="boost" then Fly.boost=true else Fly[k]=true end
Fly.refresh()
tw(e.sc,0.1,{Scale=0.9})
end
end)
local function release()
if k=="boost" then Fly.boost=false else Fly[k]=false end
Fly.refresh()
tw(e.sc,0.2,{Scale=1},dU.EB)
end
b.InputEnded:Connect(function(input) if press(input) then release() end end)
b.MouseLeave:Connect(function() if (k=="boost" and Fly.boost) or (k~="boost" and Fly[k]) then release() end end)
elseif k=="plus" or k=="minus" then
local dir=(k=="plus") and 10 or -10
b.MouseButton1Down:Connect(function()
rep+=1
local my=rep
setSpeed(Fly.speed+dir)
tw(e.sc,0.1,{Scale=0.9})
task.spawn(function()
task.wait(0.4)
while rep==my and b.Parent do
setSpeed(Fly.speed+dir)
task.wait(0.1)
end
end)
end)
local function stop() rep+=1 tw(e.sc,0.2,{Scale=1},dU.EB) end
b.MouseButton1Up:Connect(stop)
b.MouseLeave:Connect(stop)
else
b.Activated:Connect(function()
Fly.mode=(Fly.mode=="Camera") and "Level" or "Camera"
Fly.save()
Fly.refresh()
end)
end
end
pin.Activated:Connect(function()
forceOpen=not forceOpen
refresh()
end)
-- orb: tap = fly on/off, drag = move
local at,s0,p0,moved
orb.InputBegan:Connect(function(input)
if input.UserInputType==dU.M1 or input.UserInputType==dU.TH then
at,s0,p0,moved=input,input.Position,pos,false
tw(osc,0.1,{Scale=0.92})
end
end)
Q(dU.IS.InputChanged:Connect(function(input)
if at and (input.UserInputType==dU.MM or (input.UserInputType==dU.TH and input==at)) then
local d=input.Position-s0
if not moved and d.Magnitude>8 then moved=true end
if moved then
local sz=aC.AbsoluteSize
pos=V2(mc(p0.X+d.X,0,mx(sz.X-S,0)),mc(p0.Y+d.Y,0,mx(sz.Y-S,0)))
root.Position=UO(pos.X,pos.Y)
end
end
end))
Q(dU.IS.InputEnded:Connect(function(input)
if at and (input==at or (input.UserInputType==dU.M1 and at.UserInputType==dU.M1)) then
local wasMoved=moved
at=nil
tw(osc,0.2,{Scale=1},dU.EB)
if wasMoved then
O.flyOrbX,O.flyOrbY=pos.X,pos.Y
W()
if isOpen then layout(true) end
else
Fly.set(not Fly.enabled)
end
end
end))
Q(dU.RS.Heartbeat:Connect(function()
if Fly.enabled and root.Visible then
local k=math.sin(os.clock()*3)*5
glow.Size=UO(S+16+k,S+16+k)
end
end))
refresh()
end)
aB(function()
local p=aO.Aim
dU.P(72,"LOADING AIM MODULE")
H(p,"Main")
E(p,"Enabled","Aim assist","Master switch (F6)",function(v)
if v and B.Mode=="Toggle" then A.toggled=true end
end)
U(p,"Mode",{"Toggle","Hold","Always","OnTouch"},B.Mode,function(v)
B.Mode=v
A.holding=false
A.toggled=(v=="Toggle" and B.StartOn)
ac()
F("Mode",bb[v],"info")
end)
U(p,"Aim part",{"Head","Torso","Smart"},B.AimPart,function(v) B.AimPart=v ac() end)
H(p,"Presets")
local c6={}
for _,n in ipairs({"SOFT","BALANCED","STRONG","ULTRA"}) do
table.insert(c6,{Text=n,TextSize=11,Callback=function()
for k,v in ct[n] do B[k]=v av(k) end
ac()
F("Preset",n,"success")
end})
end
V(p,c6)
H(p,"Feel")
aR(p,"FOV","FOV radius",40,400,5,0)
aR(p,"Strength","Strength",0.1,1,0.05,2)
aR(p,"Smoothing","Smoothing",2,40,1,0)
aR(p,"Stability","Stability",0,1,0.05,2)
E(p,"YieldInput","Yield to my input","Eases the assist while you steer the camera yourself")
aR(p,"Deadzone","Deadzone",0,5,0.05,2)
aR(p,"EngageTime","Engage time",0,0.6,0.02,2)
aR(p,"Magnetism","Magnetism",0,1.5,0.05,2)
aR(p,"MaxDistance","Max distance",50,1000,10,0)
H(p,"Targeting")
E(p,"TeamCheck","Team check")
E(p,"IgnoreDead","Ignore dead","Skips players that are dead or respawning")
E(p,"WallCheck","Wall check")
E(p,"IncludeNPCs","Include NPCs")
E(p,"Sticky","Sticky target")
U(p,"Priority",{"Smart","Crosshair","Distance","Health"},B.Priority,function(v) B.Priority=v ac() end)
E(p,"Prediction","Prediction (lead)","Leads moving targets")
aR(p,"ProjectileSpeed","Projectile speed",50,2000,10,0)
H(p,"Visuals")
E(p,"ShowFOV","Show FOV circle")
E(p,"ShowMarker","Show target marker")
E(p,"ShowButton","Show AIM button",nil,function() aA() end)
E(p,"Debug","Debug text")
end)
aB(function()
local p=aO.ESP
dU.P(78,"LOADING ESP MODULE")
H(p,"ESP")
E(p,"ESP","Enable ESP")
E(p,"ESPBoxes","Boxes")
E(p,"ESPCorners","Corner boxes","Cleaner corner-style boxes")
E(p,"ESPSkeleton","Skeleton")
E(p,"ESPHeadDot","Head dot")
E(p,"ESPArrows","Off-screen arrows","Arrow at the screen edge pointing to players outside your view")
E(p,"ESPHealthText","Health number")
E(p,"ESPTool","Held tool")
E(p,"ESPTracers","Tracers")
E(p,"ESPHighlight","Highlight (chams)")
E(p,"ESPNames","Names")
E(p,"ESPHealth","Health bar")
E(p,"ESPDistance","Distance")
E(p,"ESPVisible","Visibility colours","Green = visible, red = behind a wall")
E(p,"ESPTeamColors","Team colours","Used when visibility colours are off")
E(p,"ESPNPCs","NPCs")
E(p,"ESPShowTeammates","Show teammates")
U(p,"Tracer origin",{"Bottom","Center","Top"},B.ESPTracerFrom,function(v) B.ESPTracerFrom=v ac() end)
aR(p,"ESPMaxDistance","ESP distance",100,3000,50,0)
end)
aB(function()
local pPlayer,pTele,pSpec,pVis,pPerf,pServer=aO.Player,aO.Teleport,aO.Spectate,aO.Visuals,aO.Performance,aO.Server
local p=pServer
dU.P(54,"LOADING TOOLS MODULE")
local T=(type(O.tools)=="table") and O.tools or {}
O.tools=T
local function sv() W() end
local function none() return D.lang=="ar" and "لا أحد" or "none" end
local function clip(text)
local fn=setclipboard or toclipboard
if fn then
pcall(fn,text)
F("Clipboard","Copied","success")
else
F("Clipboard","Clipboard not supported","warn")
end
end
-- Protection
H(p,"Protection")
local VU=nil
pcall(function() VU=game:GetService("VirtualUser") end)
local afkConn
local function setAfk(v)
if v then
if afkConn then return end
afkConn=Q(player.Idled:Connect(function()
if VU then pcall(function() VU:CaptureController() VU:ClickButton2(Vector2.new()) end) end
end))
elseif afkConn then
afkConn:Disconnect()
afkConn=nil
end
end
Toggle(p,"Anti-AFK",T.afk==true,function(v)
T.afk=v setAfk(v) sv()
F("Anti-AFK",v and "Started" or "Stopped",v and "success" or "info")
end,"Prevents the idle kick (20 min)")
setAfk(T.afk==true)
-- Lighting state
local L0={
Brightness=Lighting.Brightness,GlobalShadows=Lighting.GlobalShadows,Ambient=Lighting.Ambient,
OutdoorAmbient=Lighting.OutdoorAmbient,FogEnd=Lighting.FogEnd,FogStart=Lighting.FogStart,ClockTime=Lighting.ClockTime,
}
local fbOn,nfOn,fxOn=false,false,false
local function applyLight()
if fbOn then
Lighting.Brightness=2
Lighting.Ambient=M(178,178,178)
Lighting.OutdoorAmbient=M(178,178,178)
else
Lighting.Brightness=L0.Brightness
Lighting.Ambient=L0.Ambient
Lighting.OutdoorAmbient=L0.OutdoorAmbient
end
if fbOn or fxOn then Lighting.GlobalShadows=false else Lighting.GlobalShadows=L0.GlobalShadows end
if nfOn then
Lighting.FogEnd=1e6
Lighting.FogStart=1e5
else
Lighting.FogEnd=L0.FogEnd
Lighting.FogStart=L0.FogStart
end
end
-- Performance
p=pPerf
H(p,"Performance")
local saved,fxToken={},0
local q0=nil
pcall(function() q0=settings().Rendering.QualityLevel end)
local function boost(v)
fxOn=v
fxToken+=1
local tk=fxToken
if v then
pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
task.spawn(function()
for _,d in ipairs(Lighting:GetChildren()) do
if d:IsA("PostEffect") and d.Name~="RSB_Blur" and d.Enabled then
saved[#saved+1]={d,true}
d.Enabled=false
end
end
local n=0
for _,d in ipairs(Workspace:GetDescendants()) do
if tk~=fxToken then return end
if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
if d.Enabled then
saved[#saved+1]={d,true}
d.Enabled=false
end
end
n+=1
if n%500==0 then task.wait() end
end
end)
else
for i=#saved,1,-1 do
local e=saved[i]
if e[1].Parent then e[1].Enabled=e[2] end
saved[i]=nil
end
if q0 then pcall(function() settings().Rendering.QualityLevel=q0 end) end
end
applyLight()
end
Toggle(p,"FPS boost",false,function(v)
boost(v)
F("FPS boost",v and "Started" or "Stopped",v and "success" or "info")
end,"Disables shadows, particles and post effects")
if setfpscap then
if tonumber(T.fps) then pcall(setfpscap,T.fps) end
ah(p,"FPS cap",30,240,mc(tonumber(T.fps) or 60,30,240),function(v)
T.fps=v
pcall(setfpscap,v)
sv()
end,{step=10,suffix=" fps",icon="stopwatch"})
end
-- Lighting
p=pVis
H(p,"Lighting")
Toggle(p,"Fullbright",false,function(v) fbOn=v applyLight() end,"Removes darkness")
Toggle(p,"No fog",false,function(v) nfOn=v applyLight() end)
local timeSl=ah(p,"Time of day",0,24,mc(L0.ClockTime,0,24),function(v) Lighting.ClockTime=v end,{step=0.5,decimals=1,suffix=" h",icon="clock"})
ah(p,"Field of view",40,120,mc(al.FOV,40,120),function(v) local c=ck() if c then c.FieldOfView=v end end,{icon="camera"})
-- Movement
p=pPlayer
H(p,"Movement")
local nc,ncOrig,ncConn=false,{},nil
local function noclip(v)
nc=v
if v then
if ncConn then return end
ncConn=Q(dU.RS.Stepped:Connect(function()
local ch=player.Character
if not ch then return end
for _,d in ipairs(ch:GetDescendants()) do
if d:IsA("BasePart") and d.CanCollide then
ncOrig[d]=true
d.CanCollide=false
end
end
end))
else
if ncConn then ncConn:Disconnect() ncConn=nil end
for part in pairs(ncOrig) do
if part.Parent then part.CanCollide=true end
end
table.clear(ncOrig)
end
end
Toggle(p,"Noclip",false,function(v) noclip(v) end,"Walk through walls")
local gravSl=ah(p,"Gravity",20,300,mc(mf(Workspace.Gravity+0.5),20,300),function(v) Workspace.Gravity=v end,{icon="jump"})
V(p,{{Text="Reset gravity",IconKey="undo",Callback=function()
Workspace.Gravity=al.Gravity
gravSl.Set(mc(mf(al.Gravity+0.5),20,300),true)
end}},58)
-- Spectate
p=pSpec
H(p,"Spectate")
local spec=nil
local specLbl=a1(p,"Spectating",none(),j.Sub,"esp")
local function specSet(plr)
local cam=ck()
if not cam then return end
if plr and plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") then
spec=plr
cam.CameraSubject=plr.Character:FindFirstChildOfClass("Humanoid")
specLbl.Set(plr.DisplayName,j.Accent)
else
spec=nil
local h=ag()
if h then cam.CameraSubject=h end
specLbl.Set(none(),j.Sub)
end
end
local function others()
local t={}
for _,pl in ipairs(Players:GetPlayers()) do
if pl~=player then t[#t+1]=pl end
end
table.sort(t,function(x,y) return x.Name<y.Name end)
return t
end
local function cycle(d)
local t=others()
if #t==0 then F("Spectate","No other players","warn") return end
local i=table.find(t,spec) or (d>0 and 0 or 1)
i=((i-1+d)%#t)+1
specSet(t[i])
end
dg(p,"Spectate","name…","",function(text,eC)
if not eC or text=="" then return end
local q=text:lower()
for _,pl in ipairs(Players:GetPlayers()) do
if pl~=player and (pl.Name:lower():find(q,1,true) or pl.DisplayName:lower():find(q,1,true)) then
specSet(pl)
return
end
end
F("Spectate","Player not found","warn")
end)
V(p,{
{Text="Prev",IconKey="undo",Callback=function() cycle(-1) end},
{Text="Next",IconKey="follow",Callback=function() cycle(1) end},
{Text="Stop",IconKey="close",Callback=function() specSet(nil) end},
})
task.spawn(function()
while dn do
task.wait(0.6)
if spec then
local cam=ck()
local h=spec.Character and spec.Character:FindFirstChildOfClass("Humanoid")
if not spec.Parent then specSet(nil)
elseif cam and h and cam.CameraSubject~=h then cam.CameraSubject=h end
end
end
end)
-- Target
aB(function()
local p=aO.Target
H(p,"Target")
local TG={sel=nil,mode=nil,ang=0,height=2.4,radius=8,speed=1.4,filter="",flinging=false,flingStop=false,hl=nil,hlOn=false,view=false,aimOnly=false}
local rowsBy={}
local tg={}
local card=e3(p,240,"target card selected player avatar info health distance")
local lblSel,lblDist,lblHp
local cardUpdate
do
local avt=z("ImageLabel",{Size=UO(76,76),Position=UO(16,16),BC=j.Dark,BT=0,Image="",Parent=card})
C(avt,38)
local avs=stroke(avt,j.Accent,0.4,2)
local nameL=P(card,none(),20,j.Sub,Enum.Font.GothamBlack)
nameL.Position=UO(104,16)
nameL.Size=UN(1,-120,0,26)
local handleL=P(card,"",12,j.Sub,bN)
handleL.Position=UO(104,44)
handleL.Size=UN(1,-120,0,16)
local hbBg=z("Frame",{Position=UO(104,68),Size=UN(1,-120,0,8),BC=M(14,14,20),Parent=card})
C(hbBg,4)
local hbFill=z("Frame",{Size=UN(0,0,1,0),BC=j.Good,Parent=hbBg})
C(hbFill,4)
local hpL=P(card,"—",11,j.Sub,FONT_M)
hpL.Position=UO(104,80)
hpL.Size=UN(1,-120,0,14)
local function tiles(y)
local f=z("Frame",{Position=UO(14,y),Size=UN(1,-28,0,56),BT=1,Parent=card})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,8),SortOrder=dU.e1,Parent=f})
local out={}
for i=1,3 do
local tl=z("Frame",{Size=UN(1/3,-6,1,0),BC=j.Base,BT=0.3,LayoutOrder=i,Parent=f})
C(tl,10)
stroke(tl,j.White,0.92,1)
local cp=P(tl,"",10,j.Sub,FONT_M)
cp.Position=UO(10,7)
cp.Size=UN(1,-20,0,12)
local vl=P(tl,"—",15,j.Text,N)
vl.Position=UO(10,22)
vl.Size=UN(1,-20,0,26)
out[i]={cp,vl}
end
return out
end
local r1=tiles(106)
local r2=tiles(170)
local caps={"DISTANCE","HOLDING","TEAM","SPEED","ACCOUNT AGE","STATE"}
local capsAr={"المسافة","يحمل","الفريق","السرعة","عمر الحساب","الحالة"}
local cells={r1[1],r1[2],r1[3],r2[1],r2[2],r2[3]}
local function setCaps()
local ar=D.lang=="ar"
for i,c in ipairs(cells) do c[1].Text=ar and capsAr[i] or caps[i] end
end
setCaps()
J(function(c) avs.Color=c end)
local lastId
local function cellText(i,txt,col)
cells[i][2].Text=txt
if col then cells[i][2].TextColor3=col end
end
lblSel={Set=function(txt,col)
nameL.Text=txt
nameL.TextColor3=(col==j.Sub) and j.Sub or j.Text
end}
lblDist={Set=function(txt,col) cellText(1,txt,j.Text) end}
lblHp={Set=function(txt,col,frac)
hpL.Text=txt
hpL.TextColor3=col or j.Sub
local f=mc(frac or 0,0,1)
tw(hbFill,0.3,{Size=UN(f,0,1,0),BackgroundColor3=col or j.Sub})
end}
cardUpdate=function()
setCaps()
local pl=TG.sel and TG.sel.Parent and TG.sel or nil
if not pl then
if lastId then
lastId=nil
avt.Image=""
tw(avs,0.2,{Transparency=0.4})
end
handleL.Text=""
for i=2,6 do cellText(i,"—",j.Sub) end
return
end
if lastId~=pl.UserId then
lastId=pl.UserId
avt.Image="rbxthumb://type=AvatarHeadShot&id="..pl.UserId.."&w=150&h=150"
tw(avs,0.2,{Transparency=0})
end
handleL.Text="@"..pl.Name
local ch=pl.Character
local tl=ch and ch:FindFirstChildOfClass("Tool")
cellText(2,tl and tl.Name or "—",tl and j.Text or j.Sub)
cellText(3,pl.Team and pl.Team.Name or "—",pl.Team and pl.TeamColor.Color or j.Sub)
local rt=ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
cellText(4,rt and (mf(rt.AssemblyLinearVelocity.Magnitude+0.5).." st/s") or "—",j.Text)
cellText(5,pl.AccountAge.." d",j.Text)
local hm=ch and ch:FindFirstChildOfClass("Humanoid")
local st="—"
local sc=j.Sub
if hm then
if hm.Health<=0 then st,sc="Dead",j.Bad
elseif hm.Sit then st,sc="Seated",j.Warn
else st,sc="Alive",j.Good end
end
cellText(6,st,sc)
end
end
H(p,"Players")
Toggle(p,"Tap player to select",false,function(v) D.tgPick=v end,"Tap or click a player in the world to target him",{icon="aim"})
V(p,{
{Text="Nearest",IconKey="aim",Callback=function() if D.tg then D.tg.nearest() end end},
{Text="Previous",IconKey="undo",Callback=function() if D.tg then D.tg.step(-1) end end},
{Text="Next",IconKey="shuffle",Callback=function() if D.tg then D.tg.step(1) end end},
})
local searchBox=dg(p,"Search player","name…","",function() end,nil,"search")
local wbox=aj(p.scroll,UN(1,0,0,0),nil,14,0.55)
wbox.AutomaticSize=dU.e3
wbox.LayoutOrder=p.nextOrder()
table.insert(p.rows,{frame=wbox,name="players list target avatar",title="Players"})
z("UIPadding",{PaddingTop=UD(0,8),PaddingBottom=UD(0,8),PaddingLeft=UD(0,8),PaddingRight=UD(0,8),Parent=wbox})
local holder=z("Frame",{Size=UN(1,0,0,0),AutomaticSize=dU.e3,BT=1,Parent=wbox})
z("UIListLayout",{Padding=UD(0,6),SortOrder=dU.e1,Parent=holder})
local empty=P(holder,"No other players",13,j.Sub,bN,dU.XC)
empty.Size=UN(1,0,0,36)
empty.LayoutOrder=100000
local function selPlr()
local pl=TG.sel
if pl and pl.Parent then return pl end
return nil
end
local function needSel()
local pl=selPlr()
if not pl then F("Target","Select a player first","warn") end
return pl
end
local function tgRoot(pl)
local c=pl and pl.Character
return c and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart)
end
local function setMode(m)
if TG.mode=="sit" and m~="sit" then
local h=ag()
if h then h.Sit=false end
end
TG.mode=m
if tg.sit then
tg.sit.Set(m=="sit",true)
tg.orbit.Set(m=="orbit",true)
tg.follow.Set(m=="follow",true)
end
end
local function setView(on)
local was=TG.view
TG.view=on
if on then
local pl=selPlr()
if pl then specSet(pl) else TG.view=false end
elseif was then
specSet(nil)
end
if tg.view then tg.view.Set(TG.view,true) end
end
local function setHl(on)
TG.hlOn=on
if TG.hl then pcall(function() TG.hl:Destroy() end) TG.hl=nil end
local pl=selPlr()
if on and pl and pl.Character then
TG.hl=z("Highlight",{Adornee=pl.Character,FillColor=j.Accent,FillTransparency=0.45,OutlineColor=j.White,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Parent=pl.Character})
end
end
local function syncAim()
A.forced=TG.aimOnly and selPlr() or nil
end
local function refreshSel()
for pl,e in rowsBy do
local on=(pl==TG.sel)
tw(e.st,0.15,{Transparency=on and 0 or 1})
e.row.BackgroundTransparency=on and 0.25 or 0.45
end
local pl=selPlr()
lblSel.Set(pl and pl.DisplayName or none(),pl and j.Accent or j.Sub)
cardUpdate()
if not pl then
lblDist.Set("—",j.Sub)
lblHp.Set("—",j.Sub,0)
end
end
local function choose(pl)
TG.sel=pl
refreshSel()
if TG.view and pl then specSet(pl) end
if TG.view and not pl then setView(false) end
setHl(TG.hlOn)
syncAim()
if not pl then setMode(nil) end
end
local function rebuildList()
for _,e in rowsBy do pcall(function() e.row:Destroy() end) end
table.clear(rowsBy)
local f=TG.filter:lower()
local list={}
for _,pl in ipairs(Players:GetPlayers()) do
if pl~=player and (f=="" or pl.Name:lower():find(f,1,true) or pl.DisplayName:lower():find(f,1,true)) then
list[#list+1]=pl
end
end
table.sort(list,function(a,b) return a.DisplayName:lower()<b.DisplayName:lower() end)
empty.Visible=#list==0
if TG.sel and not TG.sel.Parent then choose(nil) end
for i,pl in ipairs(list) do
local r=z("TextButton",{Size=UN(1,0,0,54),BC=j.Face,BT=0.45,Text="",AutoButtonColor=false,LayoutOrder=i,Parent=holder})
C(r,12)
local st=z("UIStroke",{Color=j.Accent,Thickness=2,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=r})
local av=z("ImageLabel",{Position=UO(8,6),Size=UO(42,42),BC=j.Dark,BT=0,Image="rbxthumb://type=AvatarHeadShot&id="..pl.UserId.."&w=150&h=150",Parent=r})
C(av,21)
local nm=P(r,pl.DisplayName,14,j.Text,N,dU.XL)
nm.Position=UO(60,8)
nm.Size=UN(1,-150,0,18)
local sub=P(r,"@"..pl.Name,12,j.Sub,bN,dU.XL)
sub.Position=UO(60,28)
sub.Size=UN(1,-150,0,16)
local ds=P(r,"",12,j.Sub,FONT_M,dU.XR)
ds.AnchorPoint=V2(1,0.5)
ds.Position=UN(1,-10,0.5,0)
ds.Size=UO(80,16)
r.Activated:Connect(function()
if TG.sel==pl then choose(nil) else choose(pl) end
end)
task.spawn(function()
task.wait(2.5)
if av.Parent and not av.IsLoaded then
local ok,img=pcall(function()
return Players:GetUserThumbnailAsync(pl.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
end)
if ok and av.Parent then av.Image=img end
end
end)
rowsBy[pl]={row=r,st=st,ds=ds}
end
refreshSel()
end
if searchBox then
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
TG.filter=searchBox.Text
rebuildList()
end)
end
rebuildList()
Q(Players.PlayerAdded:Connect(function() task.wait(0.3) rebuildList() end))
Q(Players.PlayerRemoving:Connect(function(pl)
task.defer(function()
if TG.sel==pl then
setMode(nil)
setView(false)
choose(nil)
end
rebuildList()
end)
end))
-- follow / sit / orbit driver
Q(RunService.Heartbeat:Connect(function(dt)
local mode=TG.mode
if not mode then return end
local pl=selPlr()
local tr=tgRoot(pl)
local my=aJ()
local ch=player.Character
if not (tr and my and ch) then return end
local hum=ch:FindFirstChildOfClass("Humanoid")
if hum and hum.Health<=0 then return end
if mode=="sit" then
local head=pl.Character:FindFirstChild("Head") or tr
my.CFrame=CFrame.new(head.Position+Vector3.new(0,TG.height,0))*(tr.CFrame-tr.CFrame.Position)
if hum then hum.Sit=true end
elseif mode=="orbit" then
TG.ang+=dt*TG.speed
local c=tr.Position
local pos=c+Vector3.new(math.cos(TG.ang)*TG.radius,1.5,math.sin(TG.ang)*TG.radius)
my.CFrame=CFrame.lookAt(pos,Vector3.new(c.X,pos.Y,c.Z))
elseif mode=="follow" then
my.CFrame=tr.CFrame*CFrame.new(0,0,TG.radius*0.4+2)
end
my.AssemblyLinearVelocity=Vector3.zero
my.AssemblyAngularVelocity=Vector3.zero
end))
local flOffs={Vector3.new(0,1.5,0),Vector3.new(0,-1.5,0),Vector3.new(0,0,1.5),Vector3.new(0,0,-1.5)}
local function doFling(pl,quiet)
if TG.flinging then return end
local my,ch=aJ(),player.Character
local tr=tgRoot(pl)
if pl==player or not (my and ch and tr) then
if not quiet then F("Target","Player not available","warn") end
return
end
local hum=ch:FindFirstChildOfClass("Humanoid")
setMode(nil)
TG.flinging=true
D.busyFling=true
TG.flingStop=false
local home=TG.loopHome or my.CFrame
local saved={}
for _,d in ch:GetDescendants() do
if d:IsA("BasePart") then
saved[d]=d.CustomPhysicalProperties
d.CustomPhysicalProperties=PhysicalProperties.new(100,0.3,0.5)
end
end
local oldFall=Workspace.FallenPartsDestroyHeight
local oldBreak=hum and hum.BreakJointsOnDeath
if hum then
pcall(function() hum.BreakJointsOnDeath=false end)
pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false) end)
pcall(function() hum.PlatformStand=true end)
end
pcall(function() Workspace.FallenPartsDestroyHeight=-1e9 end)
local bt=Instance.new("BodyThrust")
bt.Force=Vector3.new(9e5,9e5,9e5)
bt.Location=Vector3.zero
bt.Parent=my
local cam=ck()
local hTarget=pl.Character and pl.Character:FindFirstChildOfClass("Humanoid")
if cam and hTarget then cam.CameraSubject=hTarget end
local t0=os.clock()
local k=0
local conn
local finished=false
local function finish()
if finished then return end
finished=true
if conn then conn:Disconnect() conn=nil end
pcall(function() bt:Destroy() end)
for d,pp in saved do pcall(function() d.CustomPhysicalProperties=pp end) end
local c2=ck()
local h2=ag()
if c2 and h2 and not TG.view then c2.CameraSubject=h2 end
local t1=os.clock()
local sc
sc=RunService.Heartbeat:Connect(function()
local myr=aJ()
if myr then
myr.AssemblyLinearVelocity=Vector3.zero
myr.AssemblyAngularVelocity=Vector3.zero
myr.CFrame=home
end
if os.clock()-t1>0.5 then
sc:Disconnect()
if hum and hum.Parent then
pcall(function() hum.PlatformStand=false end)
pcall(function() hum.BreakJointsOnDeath=(oldBreak==nil) and true or oldBreak end)
pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true) end)
pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
end
pcall(function() Workspace.FallenPartsDestroyHeight=oldFall end)
TG.flinging=false
D.busyFling=false
end
end)
end
conn=RunService.Heartbeat:Connect(function()
local myr=aJ()
local tgtR=tgRoot(pl)
if TG.flingStop or not myr or myr~=my or not tgtR or not tgtR.Parent or os.clock()-t0>3.2 then
finish()
return
end
k+=1
local vel=tgtR.AssemblyLinearVelocity
if k>4 and vel.Magnitude>1500 then
finish()
return
end
if vel.Magnitude>80 then vel=vel.Unit*80 end
myr.CFrame=CFrame.new(tgtR.Position+flOffs[k%4+1]+vel*0.12)*CFrame.Angles(math.rad(k*37),0,0)
myr.AssemblyLinearVelocity=Vector3.new(9e7,9e8,9e7)
myr.AssemblyAngularVelocity=Vector3.new(9e8,9e8,9e8)
end)
end
H(p,"Actions")
V(p,{
{Text="Teleport",IconKey="tp",Callback=function()
local pl=needSel()
if not pl then return end
local tr=tgRoot(pl)
local ch,my=player.Character,aJ()
if tr and ch and my then
ch:PivotTo(tr.CFrame*CFrame.new(0,0,3))
my.AssemblyLinearVelocity=Vector3.zero
F("Teleport","→ "..pl.DisplayName,"success")
end
end},
{Text="Copy name",IconKey="code",Callback=function()
local pl=needSel()
if pl then clip(pl.Name) end
end},
{Text="Copy ID",IconKey="code",Callback=function()
local pl=needSel()
if pl then clip(tostring(pl.UserId)) end
end},
})
tg.view=Toggle(p,"View player",false,function(v)
if v then
if not needSel() then tg.view.Set(false,true) return end
setView(true)
else
setView(false)
end
end,"Camera follows the selected player",{icon="spectate"})
tg.sit=Toggle(p,"Sit on head",false,function(v)
if v then
if not needSel() then tg.sit.Set(false,true) return end
setMode("sit")
elseif TG.mode=="sit" then
setMode(nil)
end
end,"Stays seated above the player's head",{icon="fly"})
tg.orbit=Toggle(p,"Orbit around",false,function(v)
if v then
if not needSel() then tg.orbit.Set(false,true) return end
setMode("orbit")
elseif TG.mode=="orbit" then
setMode(nil)
end
end,"Circles around the selected player",{icon="origin"})
tg.follow=Toggle(p,"Follow behind",false,function(v)
if v then
if not needSel() then tg.follow.Set(false,true) return end
setMode("follow")
elseif TG.mode=="follow" then
setMode(nil)
end
end,"Sticks right behind the selected player",{icon="follow"})
ah(p,"Head height",0.5,6,TG.height,function(v) TG.height=v end,{step=0.1,decimals=1,icon="up"})
ah(p,"Orbit radius",3,30,TG.radius,function(v) TG.radius=v end,{step=1,decimals=0,icon="scale"})
ah(p,"Orbit speed",0.2,6,TG.speed,function(v) TG.speed=v end,{step=0.1,decimals=1,icon="speed"})
Toggle(p,"Highlight player",false,function(v)
if v and not needSel() then return end
setHl(v)
end,"Glowing outline through walls",{icon="chams"})
Toggle(p,"Aim at him only",false,function(v)
TG.aimOnly=v
syncAim()
if v and not selPlr() then F("Target","Select a player first","warn") end
end,"Aim assist only locks onto the selected player",{icon="aim"})
V(p,{
{Text="Fling",IconKey="aoe",Variant="danger",Callback=function()
local pl=needSel()
if pl then doFling(pl) end
end},
{Text="Stop",IconKey="close",Callback=function()
TG.flingStop=true
setMode(nil)
setView(false)
for _,k in {"loopFling","stare","bring"} do
if tg[k] then tg[k].Set(false) end
end
end},
})
H(p,"Copy skin")
local CP={clothes=true,acc=true,color=true,face=true,scale=false,anim=true,keep=true,lastPl=nil,busy=false}
local skinCopy,skinRestore
V(p,{
{Text="Copy skin",IconKey="user",Callback=function() if skinCopy then skinCopy() end end},
{Text="Restore look",IconKey="undo",Callback=function() if skinRestore then skinRestore() end end},
})
Toggle(p,"Copy clothes",true,function(v) CP.clothes=v end,"Shirt, pants and graphic tee",{icon="user"})
Toggle(p,"Copy accessories",true,function(v) CP.acc=v end,"Hats, hair and layered items",{icon="user"})
Toggle(p,"Copy body colors",true,function(v) CP.color=v end,"Skin, torso and limb colours",{icon="user"})
Toggle(p,"Copy face & head",true,function(v) CP.face=v end,"Face, head and body parts",{icon="user"})
Toggle(p,"Copy body scale",false,function(v) CP.scale=v end,"Height, width, depth and head size",{icon="scale"})
Toggle(p,"Copy animations",true,function(v) CP.anim=v end,"Walk, run, jump and idle animations",{icon="user"})
Toggle(p,"Keep skin after respawn",true,function(v) CP.keep=v end,"Applies the look again after you respawn",{icon="user"})
H(p,"Advanced")
local lfTok=0
tg.loopFling=Toggle(p,"Loop fling",false,function(v)
lfTok+=1
local my=lfTok
if not v then TG.flingStop=true TG.loopHome=nil return end
if not needSel() then tg.loopFling.Set(false,true) return end
do local r0=aJ() TG.loopHome=r0 and r0.CFrame or nil end
task.spawn(function()
while dn and lfTok==my do
local pl=selPlr()
if not pl then tg.loopFling.Set(false,true) break end
if not TG.flinging then doFling(pl,true) end
task.wait(0.8)
end
end)
end,"Keeps flinging the selected player until you turn it off",{icon="aoe"})
local FX={stare=false,bring=false}
tg.stare=Toggle(p,"Stare at",false,function(v)
if v and not needSel() then tg.stare.Set(false,true) return end
FX.stare=v
end,"Always faces the selected player",{icon="aim"})
tg.bring=Toggle(p,"Bring (client)",false,function(v)
if v and not needSel() then tg.bring.Set(false,true) return end
FX.bring=v
end,"Pulls the selected player in front of you on your screen",{icon="follow"})
Q(RunService.Heartbeat:Connect(function()
if not (FX.stare or FX.bring) then return end
local tr=tgRoot(selPlr())
local my=aJ()
if not (tr and my) then return end
if FX.stare and not TG.mode and not TG.flinging then
my.CFrame=CFrame.lookAt(my.Position,Vector3.new(tr.Position.X,my.Position.Y,tr.Position.Z))
end
if FX.bring then
tr.CFrame=my.CFrame*CFrame.new(0,0,-5)
end
end))
local HB={on=false,size=12}
local function hbRestore()
local o=HB.o
if o and o.part and o.part.Parent then
pcall(function()
o.part.Size=o.size
o.part.Transparency=o.tr
o.part.CanCollide=o.cc
end)
end
HB.o=nil
end
local function hbApply()
local r=tgRoot(selPlr())
if not (HB.on and r) then hbRestore() return end
if HB.o and HB.o.part~=r then hbRestore() end
if not HB.o then HB.o={part=r,size=r.Size,tr=r.Transparency,cc=r.CanCollide} end
r.Size=Vector3.new(HB.size,HB.size,HB.size)
r.Transparency=0.75
r.CanCollide=false
end
tg.hitbox=Toggle(p,"Expand hitbox",false,function(v)
if v and not needSel() then tg.hitbox.Set(false,true) return end
HB.on=v
hbApply()
end,"Enlarges the selected player's hitbox (client side)",{icon="aoe"})
ah(p,"Hitbox size",4,40,HB.size,function(v) HB.size=v hbApply() end,{step=1,decimals=0,icon="scale"})
task.spawn(function()
while dn do
task.wait(0.3)
if HB.on then hbApply() end
end
end)
Q({Disconnect=hbRestore})
local function appliedOf(h)
local ok,d=pcall(function() return h:GetAppliedDescription() end)
if ok and d then return d end
return nil
end
local function applyDesc(d)
local h=ag()
if not h then return false,"character not ready" end
local ok,err=pcall(function() h:ApplyDescription(d) end)
return ok,err
end
local function isCloth(c)
return c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic")
end
-- exact in-game copy: clones what the other player is really wearing right now
local function exactCopy(src,dst,hum)
local sh=src:FindFirstChildOfClass("Humanoid")
if CP.clothes then
for _,c in ipairs(dst:GetChildren()) do if isCloth(c) then c:Destroy() end end
for _,c in ipairs(src:GetChildren()) do if isCloth(c) then c:Clone().Parent=dst end end
end
if CP.color then
local sb=src:FindFirstChildOfClass("BodyColors")
if sb then
local ob=dst:FindFirstChildOfClass("BodyColors")
if ob then ob:Destroy() end
sb:Clone().Parent=dst
end
for _,sp in ipairs(src:GetChildren()) do
if sp:IsA("BasePart") then
local dp=dst:FindFirstChild(sp.Name)
if dp and dp:IsA("BasePart") then pcall(function() dp.Color=sp.Color end) end
end
end
end
if CP.acc then
for _,c in ipairs(dst:GetChildren()) do if c:IsA("Accessory") then c:Destroy() end end
for _,c in ipairs(src:GetChildren()) do
if c:IsA("Accessory") then pcall(function() hum:AddAccessory(c:Clone()) end) end
end
end
if CP.face then
local sHead,dHead=src:FindFirstChild("Head"),dst:FindFirstChild("Head")
if sHead and dHead then
for _,c in ipairs(dHead:GetChildren()) do if c:IsA("Decal") then c:Destroy() end end
for _,c in ipairs(sHead:GetChildren()) do if c:IsA("Decal") then c:Clone().Parent=dHead end end
local sm=sHead:FindFirstChildOfClass("SpecialMesh")
if sm then
local dm=dHead:FindFirstChildOfClass("SpecialMesh")
if dm then dm:Destroy() end
sm:Clone().Parent=dHead
end
end
end
if CP.scale and sh then
for _,nm in {"BodyHeightScale","BodyWidthScale","BodyDepthScale","HeadScale","BodyTypeScale","BodyProportionScale"} do
local sv,dv=sh:FindFirstChild(nm),hum:FindFirstChild(nm)
if sv and dv and sv:IsA("NumberValue") and dv:IsA("NumberValue") then dv.Value=sv.Value end
end
end
if CP.anim then
local sa,da=src:FindFirstChild("Animate"),dst:FindFirstChild("Animate")
if sa and da then
for _,a in ipairs(sa:GetDescendants()) do
if a:IsA("Animation") then
local path,n={},a
while n and n~=sa do
table.insert(path,1,n.Name)
n=n.Parent
end
local cur=da
for _,nm in ipairs(path) do cur=cur and cur:FindFirstChild(nm) end
if cur and cur:IsA("Animation") then cur.AnimationId=a.AnimationId end
end
end
for _,tr in ipairs(hum:GetPlayingAnimationTracks()) do tr:Stop(0.1) end
end
end
end
local function copySkin(plArg)
local pl=plArg or needSel()
if not pl or CP.busy then return end
CP.busy=true
CP.lastPl=pl
task.spawn(function()
local mh=ag()
local c2=pl.Character
if not (mh and player.Character and c2) then
CP.busy=false
F("Skin","Character not ready","warn")
return
end
local th=c2:FindFirstChildOfClass("Humanoid")
local src=th and appliedOf(th)
if not src then
local ok,d=pcall(function() return Players:GetHumanoidDescriptionFromUserId(pl.UserId) end)
src=ok and d or nil
end
local mine=appliedOf(mh)
local okDesc=false
if src and mine then
local d=mine:Clone()
if CP.clothes then
d.Shirt=src.Shirt
d.Pants=src.Pants
d.GraphicTShirt=src.GraphicTShirt
end
if CP.acc then
local okA=pcall(function() d:SetAccessories(src:GetAccessories(true),true) end)
if not okA then
for _,k in {"HatAccessory","HairAccessory","FaceAccessory","NeckAccessory","ShouldersAccessory","FrontAccessory","BackAccessory","WaistAccessory"} do
pcall(function() d[k]=src[k] end)
end
end
end
if CP.color then
for _,k in {"HeadColor","TorsoColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor"} do
pcall(function() d[k]=src[k] end)
end
end
if CP.face then
for _,k in {"Face","Head","Torso","LeftArm","RightArm","LeftLeg","RightLeg"} do
pcall(function() d[k]=src[k] end)
end
end
if CP.scale then
for _,k in {"HeightScale","WidthScale","DepthScale","HeadScale","BodyTypeScale","ProportionScale"} do
pcall(function() d[k]=src[k] end)
end
end
okDesc=applyDesc(d)
end
local c1=player.Character
local okExact,err=false,nil
if c1 and c2.Parent then
local h2=ag()
okExact,err=pcall(exactCopy,c2,c1,h2 or mh)
end
CP.busy=false
if okDesc or okExact then
F("Skin","Copied "..pl.DisplayName,"success")
else
F("Skin","Failed: "..tostring(err):sub(1,60),"warn")
end
end)
end
skinCopy=function() copySkin() end
skinRestore=function()
local ar=D.lang=="ar"
Confirm(
ar and "ستموت!" or "You will die!",
ar and "ستموت وتعود للظهور لاسترجاع مظهرك الأصلي. هل تريد المتابعة؟" or "You will die and respawn to get your original look back. Continue?",
ar and "نعم" or "Yes",
function()
CP.lastPl=nil
local h=ag()
if h then h.Health=0 end
end,
true,
ar and "لا" or "No"
)
end
Q(player.CharacterAdded:Connect(function()
if not (CP.keep and CP.lastPl) then return end
local pl=CP.lastPl
task.wait(1.5)
if pl.Parent and CP.lastPl==pl then copySkin(pl) end
end))
task.spawn(function()
while dn do
task.wait(0.6)
if D.currentTab=="Target" and D.open then pcall(cardUpdate) end
end
end)
task.spawn(function()
while dn do
task.wait(0.6)
local pl=selPlr()
if TG.hl and pl and pl.Character and TG.hl.Adornee~=pl.Character then setHl(true) end
if TG.aimOnly then syncAim() end
if D.currentTab=="Target" and D.open then
local myr=aJ()
local arr={}
for q,e in rowsBy do
local tr=tgRoot(q)
local dd=(myr and tr) and (tr.Position-myr.Position).Magnitude or 1e9
e.ds.Text=dd<1e9 and (mf(dd+0.5).." st") or ""
arr[#arr+1]={e=e,d=dd}
end
if os.clock()-(D.tgSortT or 0)>0.6 then
D.tgSortT=os.clock()
table.sort(arr,function(x,y) return x.d<y.d end)
for i,v in ipairs(arr) do v.e.row.LayoutOrder=i end
end
if pl then
local tr=tgRoot(pl)
local hum=pl.Character and pl.Character:FindFirstChildOfClass("Humanoid")
if tr and myr then lblDist.Set(mf((tr.Position-myr.Position).Magnitude+0.5).." st",j.Sub) end
if hum then
local frac=hum.MaxHealth>0 and mc(hum.Health/hum.MaxHealth,0,1) or 1
lblHp.Set(mf(hum.Health+0.5).." / "..mf(hum.MaxHealth+0.5),j.Bad:Lerp(j.Good,frac),frac)
end
end
end
end
end)
-- [v0.6] public targeting API (quick bar / essentials tiles use it)
D.tg={}
D.tg.alive=function(pl)
local ch=pl and pl.Character
local hm=ch and ch:FindFirstChildOfClass("Humanoid")
return tgRoot(pl)~=nil and hm~=nil and hm.Health>0
end
D.tg.sorted=function()
local out,my={},aJ()
for _,pl in ipairs(Players:GetPlayers()) do
if pl~=player and D.tg.alive(pl) then
local d=my and (tgRoot(pl).Position-my.Position).Magnitude or 0
out[#out+1]={pl=pl,d=d}
end
end
table.sort(out,function(x,y) return x.d<y.d end)
return out
end
D.tg.nearest=function()
local cam=Workspace.CurrentCamera
local best,bs=nil,math.huge
for _,e in ipairs(D.tg.sorted()) do
local sc=e.d*0.05
if cam then
local dir=tgRoot(e.pl).Position-cam.CFrame.Position
if dir.Magnitude>0.01 then sc+=math.acos(mc(dir.Unit:Dot(cam.CFrame.LookVector),-1,1))*100 end
end
if sc<bs then best,bs=e.pl,sc end
end
if best then
choose(best)
F("Target",best.DisplayName,"success")
return best
end
F("Target","No players around","warn")
end
D.tg.step=function(dir)
local l=D.tg.sorted()
if #l==0 then F("Target","No players around","warn") return end
local cur,idx=selPlr(),0
for i,e in ipairs(l) do if e.pl==cur then idx=i end end
if idx==0 then idx=(dir>0) and 1 or #l else idx=((idx-1+dir)%#l)+1 end
choose(l[idx].pl)
F("Target",l[idx].pl.DisplayName.."  ·  "..mf(l[idx].d+0.5).." st","info")
end
D.tg.locked=function() return TG.aimOnly end
D.tg.lock=function(v)
if v==nil then v=not TG.aimOnly end
if v and not selPlr() and not D.tg.nearest() then return end
local e=D.reg["Target/Aim at him only"]
if e then e.o.Set(v) else TG.aimOnly=v syncAim() end
F("Lock target",v and "Locked" or "Released",v and "success" or "info")
end
D.tg.tp=function()
local pl=selPlr() or D.tg.nearest()
local tr,my=tgRoot(pl),aJ()
if tr and my and player.Character then
player.Character:PivotTo(tr.CFrame*CFrame.new(0,0,3))
my.AssemblyLinearVelocity=Vector3.zero
F("Teleport","→ "..pl.DisplayName,"success")
end
end
Q(dU.IS.InputBegan:Connect(function(input,gp)
if gp or not D.tgPick then return end
local ty=input.UserInputType
if ty~=Enum.UserInputType.MouseButton1 and ty~=Enum.UserInputType.Touch then return end
local cam=Workspace.CurrentCamera
if not cam then return end
local pos
if ty==Enum.UserInputType.Touch then
local ins=game:GetService("GuiService"):GetGuiInset()
pos=V2(input.Position.X+ins.X,input.Position.Y+ins.Y)
else
pos=dU.IS:GetMouseLocation()
end
local best,bd=nil,dU.IS.TouchEnabled and 95 or 60
for _,pl in ipairs(Players:GetPlayers()) do
if pl~=player and pl.Character then
local part=pl.Character:FindFirstChild("UpperTorso") or pl.Character:FindFirstChild("Torso") or pl.Character:FindFirstChild("HumanoidRootPart")
if part then
local v,on=cam:WorldToViewportPoint(part.Position)
if on then
local d=(V2(v.X,v.Y)-pos).Magnitude
if d<bd then best,bd=pl,d end
end
end
end
end
if best then choose(best) F("Target",best.DisplayName,"success") end
end))
end)
-- Waypoints
p=pTele
H(p,"Waypoints")
local pid=tostring(game.PlaceId)
if type(O.wp)~="table" then O.wp={} end
if type(O.wp[pid])~="table" then O.wp[pid]={} end
local WP=O.wp[pid]
local wpName=""
dg(p,"Waypoint name","name…","",function(text) wpName=text end)
local wbox=aj(p.scroll,UN(1,0,0,0),nil,14,0.55)
wbox.AutomaticSize=dU.e3
wbox.LayoutOrder=p.nextOrder()
table.insert(p.rows,{frame=wbox,name="waypoints list saved places",title="Waypoints"})
z("UIPadding",{PaddingTop=UD(0,8),PaddingBottom=UD(0,8),PaddingLeft=UD(0,8),PaddingRight=UD(0,8),Parent=wbox})
local holder=z("Frame",{Size=UN(1,0,0,0),AutomaticSize=dU.e3,BT=1,Parent=wbox})
z("UIListLayout",{Padding=UD(0,6),SortOrder=dU.e1,Parent=holder})
local empty=P(holder,"No waypoints saved",13,j.Sub,bN,dU.XC)
empty.Size=UN(1,0,0,36)
empty.LayoutOrder=100000
local wRows={}
local function rebuild()
for _,r in wRows do r:Destroy() end
table.clear(wRows)
empty.Visible=#WP==0
for i,w in ipairs(WP) do
local r=z("Frame",{Size=UN(1,0,0,44),BC=j.Face,BT=0.45,LayoutOrder=i,Parent=holder})
C(r,10)
local go=z("TextButton",{Size=UN(1,-52,1,0),BT=1,Text="",TextSize=14,Font=N,TC=j.Text,TextXAlignment=dU.XL,AutoButtonColor=false,Parent=r})
go.Text=tostring(w.n)
z("UIPadding",{PaddingLeft=UD(0,12),Parent=go})
local del=z("TextButton",{AP=V2(1,0.5),Position=UN(1,-6,0.5,0),Size=UO(36,32),BC=j.Bad,BT=0.6,Text="",TextSize=18,Font=N,TC=j.White,AutoButtonColor=false,Parent=r})
del.Text="×"
C(del,8)
go.Activated:Connect(function()
local ch,my=player.Character,aJ()
if ch and my then
ch:PivotTo(CFrame.new(w.x,w.y,w.z))
my.AssemblyLinearVelocity=Vector3.zero
F("Teleport","→ "..tostring(w.n),"success")
end
end)
del.Activated:Connect(function()
table.remove(WP,i)
sv()
rebuild()
end)
wRows[#wRows+1]=r
end
end
rebuild()
V(p,{
{Text="Save here",IconKey="pin",Callback=function()
local my=aJ()
if not my then return end
if #WP>=30 then F("Waypoints","Limit reached (30)","warn") return end
local pos=my.Position
local name=wpName:sub(1,24)
if name=="" then name="WP "..(#WP+1) end
WP[#WP+1]={n=name,x=pos.X,y=pos.Y+3,z=pos.Z}
sv()
rebuild()
F("Waypoints","Waypoint saved","success")
end},
{Text="Clear all",IconKey="close",Variant="danger",Callback=function()
table.clear(WP)
sv()
rebuild()
end},
})
-- Server
p=pServer
H(p,"Server")
local infoPl=a1(p,"Server players",#Players:GetPlayers().."/"..Players.MaxPlayers,j.Sub,"team")
a1(p,"Place ID",tostring(game.PlaceId),j.Sub,"code")
local infoFill=a1(p,"Server fill",mf(#Players:GetPlayers()/mx(Players.MaxPlayers,1)*100+0.5).."%",j.Sub,"team")
H(p,"Server finder")
local SV={free=1,list={},busy=false,sort="Fullest"}
local function svGet(url)
local ok,body=pcall(function() return game:HttpGet(url) end)
if ok and type(body)=="string" and #body>2 then return body end
local rq=(syn and syn.request) or http_request or request
if rq then
local ok2,res=pcall(rq,{Url=url,Method="GET"})
if ok2 and type(res)=="table" and type(res.Body)=="string" then return res.Body end
end
return nil
end
local function svFetch()
local out,cursor={},""
for _=1,3 do
local url=string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100%s",game.PlaceId,cursor~="" and ("&cursor="..cursor) or "")
local body=svGet(url)
if not body then break end
local ok,res=pcall(function() return HttpService:JSONDecode(body) end)
if not ok or type(res)~="table" or type(res.data)~="table" then break end
for _,x in ipairs(res.data) do
if x.id~=game.JobId and type(x.playing)=="number" and type(x.maxPlayers)=="number" and x.maxPlayers>0 then out[#out+1]=x end
end
if not res.nextPageCursor then break end
cursor=tostring(res.nextPageCursor)
task.wait(0.4)
end
return out
end
local function svFill(x) return x.playing/x.maxPlayers end
local function svJoinable(l)
local out={}
for _,x in ipairs(l) do
if x.maxPlayers-x.playing>=SV.free then out[#out+1]=x end
end
return out
end
local function svSort(l,full)
table.sort(l,function(x,y)
local fx,fy=svFill(x),svFill(y)
if fx~=fy then if full then return fx>fy else return fx<fy end end
if full then return x.playing>y.playing else return x.playing<y.playing end
end)
end
local function svGo(x)
F("Server","Joining "..x.playing.."/"..x.maxPlayers.." ("..mf(svFill(x)*100+0.5).."%)","success")
pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,x.id,player) end)
end
local function svFind(mode)
if SV.busy then return end
SV.busy=true
F("Server","Searching…","info")
task.spawn(function()
local all=svFetch()
SV.busy=false
local l=svJoinable(all)
if #l==0 then
F("Server",#all==0 and "Could not load servers (rate limit?) - try again" or "No joinable server found","warn")
return
end
local pick
if mode=="full" then svSort(l,true) pick=l[1]
elseif mode=="empty" then svSort(l,false) pick=l[1]
else pick=l[math.random(#l)] end
svGo(pick)
end)
end
V(p,{
{Text="Fullest server",IconKey="team",Callback=function() svFind("full") end},
{Text="Emptiest server",IconKey="team",Callback=function() svFind("empty") end},
})
V(p,{
{Text="Random server",IconKey="shuffle",Callback=function() svFind("random") end},
})
ah(p,"Free slots to keep",1,10,1,function(v) SV.free=mx(mf(v+0.5),1) end,{step=1,decimals=0,icon="team"})
H(p,"Server list")
local svBox=aj(p.scroll,UN(1,0,0,0),nil,14,0.55)
svBox.AutomaticSize=dU.e3
svBox.LayoutOrder=p.nextOrder()
table.insert(p.rows,{frame=svBox,name="server list browse players full empty join",title="Server list"})
z("UIPadding",{PaddingTop=UD(0,8),PaddingBottom=UD(0,8),PaddingLeft=UD(0,8),PaddingRight=UD(0,8),Parent=svBox})
local svHold=z("Frame",{Size=UN(1,0,0,0),AutomaticSize=dU.e3,BT=1,Parent=svBox})
z("UIListLayout",{Padding=UD(0,6),SortOrder=dU.e1,Parent=svHold})
local svEmpty=P(svHold,"Tap Refresh to load servers",13,j.Sub,bN,dU.XC)
svEmpty.Size=UN(1,0,0,36)
svEmpty.LayoutOrder=100000
local svRows={}
local function svRender()
for _,r in svRows do r:Destroy() end
table.clear(svRows)
svEmpty.Visible=#SV.list==0
for i=1,math.min(#SV.list,12) do
local x=SV.list[i]
local fill=svFill(x)
local r=z("Frame",{Size=UN(1,0,0,52),BC=j.Face,BT=0.45,LayoutOrder=i,Parent=svHold})
C(r,10)
local info=string.format("%d / %d  ·  %d%%",x.playing,x.maxPlayers,mf(fill*100+0.5))
if type(x.ping)=="number" then info=info.."  ·  "..mf(x.ping+0.5).." ms" end
local lb=P(r,info,14,j.Text,N,dU.XL)
lb.Position=UO(12,7)
lb.Size=UN(1,-110,0,20)
local trk=z("Frame",{Position=UO(12,36),Size=UN(1,-110,0,5),BC=j.Track,Parent=r})
C(trk,3)
local col=fill<0.5 and j.Good:Lerp(j.Warn,fill*2) or j.Warn:Lerp(j.Bad,(fill-0.5)*2)
local fillF=z("Frame",{Size=UN(mc(fill,0.02,1),0,1,0),BC=col,Parent=trk})
C(fillF,3)
local jb=z("TextButton",{AP=V2(1,0.5),Position=UN(1,-8,0.5,0),Size=UO(80,34),BC=j.Accent,BT=0.25,Text="Join",TextSize=14,Font=N,TC=j.White,AutoButtonColor=false,Parent=r})
C(jb,9)
jb.Activated:Connect(function() svGo(x) end)
svRows[#svRows+1]=r
end
end
local function svRefresh()
if SV.busy then return end
SV.busy=true
F("Server","Loading servers…","info")
task.spawn(function()
local all=svFetch()
SV.busy=false
SV.list=svJoinable(all)
svSort(SV.list,SV.sort=="Fullest")
svRender()
F("Server",#SV.list>0 and (#SV.list.." servers loaded") or "No servers loaded - try again",#SV.list>0 and "success" or "warn")
end)
end
U(p,"Sort by",{"Fullest","Emptiest"},"Fullest",function(v)
SV.sort=v
svSort(SV.list,v=="Fullest")
svRender()
end)
V(p,{
{Text="Refresh list",IconKey="rejoin",Callback=svRefresh},
})
H(p,"Server")
V(p,{
{Text="Rejoin same server",IconKey="rejoin",Callback=function()
pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,game.JobId,player) end)
end},
})
V(p,{
{Text="Copy place ID",IconKey="code",Callback=function() clip(tostring(game.PlaceId)) end},
{Text="Copy job ID",IconKey="code",Callback=function() clip(tostring(game.JobId)) end},
})
task.spawn(function()
while dn do
task.wait(2)
if D.currentTab=="Server" and D.open then
infoPl.Set(#Players:GetPlayers().."/"..Players.MaxPlayers,j.Sub)
infoFill.Set(mf(#Players:GetPlayers()/mx(Players.MaxPlayers,1)*100+0.5).."%",j.Sub)
end
end
end)
D.toolsCleanup=function()
pcall(setAfk,false)
pcall(noclip,false)
pcall(boost,false)
fbOn,nfOn,fxOn=false,false,false
pcall(applyLight)
pcall(function() Lighting.ClockTime=L0.ClockTime end)
pcall(specSet,nil)
end
end)
D.applyLang=function()
for _,root in {ek,ay,aC} do
for _,o in root:GetDescendants() do
local en=o:GetAttribute("EN")
if en then o.Text=(D.lang=="ar" and D.TRL[en:lower()]) or en end
local ep=o:GetAttribute("ENP")
if ep then o.PlaceholderText=(D.lang=="ar" and D.TRL[ep:lower()]) or ep end
end
end
end
aB(function()
local pPl,pFl,pTp,pSp,pVs,pPf,pSv=aO.Player,aO.Fly,aO.Teleport,aO.Spectate,aO.Visuals,aO.Performance,aO.Server
dU.P(81,"LOADING EXTRAS MODULE")
local X={c={},undo={}}
local function setc(name,c)
if X.c[name] then X.c[name]:Disconnect() end
X.c[name]=c
end
local function offc(name)
if X.c[name] then X.c[name]:Disconnect() X.c[name]=nil end
end
local function onUndo(f) X.undo[#X.undo+1]=f end
Q({Disconnect=function()
for _,c in X.c do pcall(function() c:Disconnect() end) end
table.clear(X.c)
for _,f in X.undo do pcall(f) end
end})
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
local function isCharPart(v)
local p=v.Parent
if not p then return false end
if p:FindFirstChildWhichIsA("Humanoid") then return true end
return p.Parent~=nil and p.Parent:FindFirstChildWhichIsA("Humanoid")~=nil
end

-- ===== PLAYER =====
H(pPl,"Extra movement")
do
local h0=ag()
ah(pPl,"Hip height",0,12,mc(h0 and h0.HipHeight or 2,0,12),function(v)
local h=ag()
if h then h.HipHeight=v end
end,{step=0.1,decimals=1,icon="up"})
end
Toggle(pPl,"Bunny hop",false,function(v)
if not v then offc("bhop") return end
setc("bhop",RunService.Heartbeat:Connect(function()
local h=ag()
if h and h.Health>0 and h.MoveDirection.Magnitude>0 and h.FloorMaterial~=Enum.Material.Air then
h:ChangeState(Enum.HumanoidStateType.Jumping)
end
end))
end,"Keeps jumping while you move",{icon="jump"})
Toggle(pPl,"Auto jump",false,function(v)
if not v then offc("ajump") return end
setc("ajump",RunService.Heartbeat:Connect(function()
local h,r=ag(),aJ()
if not h or not r or h.MoveDirection.Magnitude==0 then return end
rp.FilterDescendantsInstances={player.Character}
local d=r.CFrame.LookVector*3
if Workspace:Raycast(r.Position-Vector3.new(0,1.5,0),d,rp) or Workspace:Raycast(r.Position+Vector3.new(0,1.5,0),d,rp) then
h.Jump=true
end
end))
end,"Jumps over obstacles automatically",{icon="jump"})
do
local tpw={on=false,speed=3}
local function tpApply()
offc("tpw")
if not tpw.on then return end
setc("tpw",RunService.Heartbeat:Connect(function(dt)
local h,c=ag(),player.Character
if h and c and h.MoveDirection.Magnitude>0 then
c:TranslateBy(h.MoveDirection*tpw.speed*dt*10)
end
end))
end
Toggle(pPl,"TP walk",false,function(v) tpw.on=v tpApply() end,"Faster ground movement by small teleports",{icon="speed"})
ah(pPl,"TP walk speed",1,10,tpw.speed,function(v) tpw.speed=v end,{step=0.5,decimals=1,icon="speed"})
local spin={on=false,speed=20}
local function spinApply()
local r=aJ()
if not r then return end
local old=r:FindFirstChild("RSB_Spin")
if old then old:Destroy() end
if spin.on then
local b=Instance.new("BodyAngularVelocity")
b.Name="RSB_Spin"
b.MaxTorque=Vector3.new(0,math.huge,0)
b.AngularVelocity=Vector3.new(0,spin.speed,0)
b.Parent=r
end
end
Toggle(pPl,"Spin",false,function(v) spin.on=v spinApply() end,nil,{icon="respawn"})
ah(pPl,"Spin speed",1,60,spin.speed,function(v)
spin.speed=v
if spin.on then spinApply() end
end,{icon="respawn"})
setc("spinca",player.CharacterAdded:Connect(function()
task.wait(1)
if spin.on then spinApply() end
end))
onUndo(function() spin.on=false spinApply() end)
end
do
local voidH=Workspace.FallenPartsDestroyHeight
Toggle(pPl,"Anti-void",false,function(v)
if not v then offc("avoid") return end
setc("avoid",RunService.Stepped:Connect(function()
local r=aJ()
if r and r.Position.Y<=voidH+25 then
r.AssemblyLinearVelocity=r.AssemblyLinearVelocity+Vector3.new(0,250,0)
end
end))
end,"Launches you back up before you fall into the void",{icon="up"})
local acc=0
Toggle(pPl,"Anti-fling",false,function(v)
if not v then offc("afling") return end
setc("afling",RunService.Stepped:Connect(function(_,dt)
acc+=dt
if acc<0.1 then return end
acc=0
for _,p in Players:GetPlayers() do
if p~=player and p.Character then
for _,d in p.Character:GetDescendants() do
if d:IsA("BasePart") and d.CanCollide then d.CanCollide=false end
end
end
end
end))
end,"Stops other players from flinging you",{icon="team"})
end
V(pPl,{
{Text="Sit",IconKey="down",Callback=function()
local h=ag()
if h then h.Sit=true end
end},
{Text="Lay down",IconKey="down",Callback=function()
local h,r=ag(),aJ()
if not h or not r then return end
h.Sit=true
task.delay(0.15,function()
if r.Parent then
r.CFrame=r.CFrame*CFrame.Angles(math.pi/2,0,0)
for _,t in h:GetPlayingAnimationTracks() do t:Stop() end
end
end)
end},
{Text="Refresh",IconKey="respawn",Callback=function()
local r=aJ()
local pos=r and r.CFrame
local c
c=player.CharacterAdded:Connect(function(ch)
c:Disconnect()
local nr=ch:WaitForChild("HumanoidRootPart",10)
if nr and pos then
task.wait(0.1)
for _=1,10 do
nr.CFrame=pos
task.wait()
end
end
end)
local h=ag()
if h then h.Health=0 end
end},
})
H(pPl,"Tools")
V(pPl,{
{Text="Equip all",IconKey="up",Callback=function()
local bp,c=player:FindFirstChildOfClass("Backpack"),player.Character
if not bp or not c then return end
for _,t in bp:GetChildren() do
if t:IsA("Tool") then t.Parent=c end
end
end},
{Text="Unequip all",IconKey="down",Callback=function()
local h=ag()
if h then h:UnequipTools() end
end},
{Text="Drop all",IconKey="close",Callback=function()
local bp,c=player:FindFirstChildOfClass("Backpack"),player.Character
if not bp or not c then return end
for _,t in bp:GetChildren() do
if t:IsA("Tool") then t.Parent=c end
end
task.wait()
for _,t in c:GetChildren() do
if t:IsA("Tool") then t.Parent=Workspace end
end
end},
})

-- ===== FLY =====
H(pFl,"Extras")
do
local fp={lvl=-3.1,part=nil}
local function fpStop()
offc("float")
if fp.part then fp.part:Destroy() fp.part=nil end
end
Toggle(pFl,"Float platform",false,function(v)
fpStop()
if not v then return end
local part=Instance.new("Part")
part.Name="RSB_Float"
part.Anchored=true
part.Transparency=1
part.Size=Vector3.new(4,0.2,3)
part.CanTouch=false
part.Parent=Workspace
fp.part=part
setc("float",RunService.Heartbeat:Connect(function()
local r=aJ()
if r and part.Parent then
part.CFrame=CFrame.new(r.Position.X,r.Position.Y+fp.lvl,r.Position.Z)
end
end))
end,"Walk on an invisible platform under you",{icon="up"})
ah(pFl,"Float depth",1,10,3.1,function(v) fp.lvl=-v end,{step=0.1,decimals=1,icon="down"})
onUndo(fpStop)
end
Toggle(pFl,"Fly through walls",false,function(v)
if not v then offc("fnc") return end
setc("fnc",RunService.Stepped:Connect(function()
if not Fly.enabled then return end
local c=player.Character
if not c then return end
for _,p in c:GetDescendants() do
if p:IsA("BasePart") and p.CanCollide then p.CanCollide=false end
end
end))
end,"Pass through walls while flying",{icon="fly"})

-- ===== TELEPORT =====
H(pTp,"Extras")
do
local lastDeath,spawnCF
local function watch(ch)
local h=ch:WaitForChild("Humanoid",10)
if h then
h.Died:Connect(function()
local r=ch:FindFirstChild("HumanoidRootPart")
if r then lastDeath=r.CFrame end
end)
end
end
if player.Character then task.spawn(watch,player.Character) end
setc("deathw",player.CharacterAdded:Connect(watch))
V(pTp,{
{Text="Back to death spot",IconKey="undo",Callback=function()
local r,h=aJ(),ag()
if not r or not lastDeath then
F("Teleport","No death position recorded","warn")
return
end
if h then h.Sit=false end
r.CFrame=lastDeath
end},
{Text="To camera",IconKey="camera",Callback=function()
local r,c=aJ(),ck()
if r and c then r.CFrame=c.CFrame end
end},
})
Toggle(pTp,"Spawn point",false,function(v)
offc("spawnpt")
if not v then return end
local r=aJ()
if not r then return end
spawnCF=r.CFrame
F("Spawn point","Saved your current position","success")
setc("spawnpt",player.CharacterAdded:Connect(function(ch)
local nr=ch:WaitForChild("HumanoidRootPart",10)
if nr and spawnCF then
task.wait(0.15)
nr.CFrame=spawnCF
end
end))
end,"Respawn at your saved position",{icon="pin"})
end

-- ===== SPECTATE / CAMERA =====
H(pSp,"Camera")
do
local fc={on=false,speed=60,yaw=0,pitch=0,pos=Vector3.zero}
local fcT
local function fcStop()
if not fc.on then return end
fc.on=false
offc("fcin")
offc("fcdie")
pcall(function() RunService:UnbindFromRenderStep("RSB_Freecam") end)
local cam=ck()
if cam and fc.saved then
cam.CameraType=fc.saved.type
cam.FieldOfView=fc.saved.fov
end
local r=aJ()
if r then r.Anchored=fc.rootA==true end
end
local function fcStart()
local cam=ck()
if not cam or fc.on then return end
fc.on=true
fc.saved={type=cam.CameraType,fov=cam.FieldOfView}
local look=cam.CFrame.LookVector
fc.pos=cam.CFrame.Position
fc.yaw=math.atan2(-look.X,-look.Z)
fc.pitch=math.asin(mc(look.Y,-1,1))
local r=aJ()
if r then
fc.rootA=r.Anchored
r.Anchored=true
end
cam.CameraType=Enum.CameraType.Scriptable
setc("fcin",UserInputService.InputChanged:Connect(function(i,gp)
if gp then return end
if i.UserInputType==Enum.UserInputType.Touch then
fc.yaw=fc.yaw-i.Delta.X*0.006
fc.pitch=mc(fc.pitch-i.Delta.Y*0.006,-1.5,1.5)
elseif i.UserInputType==Enum.UserInputType.MouseMovement and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
fc.yaw=fc.yaw-i.Delta.X*0.004
fc.pitch=mc(fc.pitch-i.Delta.Y*0.004,-1.5,1.5)
end
end))
setc("fcdie",player.CharacterAdded:Connect(function()
fcStop()
if fcT then fcT.Set(false,true) end
end))
RunService:BindToRenderStep("RSB_Freecam",Enum.RenderPriority.Camera.Value+1,function(dt)
local c=ck()
if not c then return end
c.CameraType=Enum.CameraType.Scriptable
local rot=CFrame.fromOrientation(fc.pitch,fc.yaw,0)
local h=ag()
local mv=h and h.MoveDirection or Vector3.zero
local flat=Vector3.new(rot.LookVector.X,0,rot.LookVector.Z)
local rgt=Vector3.new(rot.RightVector.X,0,rot.RightVector.Z)
local f=flat.Magnitude>0 and mv:Dot(flat.Unit) or 0
local s=rgt.Magnitude>0 and mv:Dot(rgt.Unit) or 0
local up=0
if (h and h.Jump) or UserInputService:IsKeyDown(Enum.KeyCode.E) or UserInputService:IsKeyDown(Enum.KeyCode.Space) then up=1 end
if UserInputService:IsKeyDown(Enum.KeyCode.Q) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then up=-1 end
fc.pos=fc.pos+(rot.LookVector*f+rot.RightVector*s+Vector3.new(0,up,0))*fc.speed*dt
c.CFrame=CFrame.new(fc.pos)*rot
end)
end
fcT=Toggle(pSp,"Freecam",false,function(v)
if v then fcStart() else fcStop() end
end,"Move with the joystick, drag to look",{icon="camera"})
ah(pSp,"Freecam speed",10,250,fc.speed,function(v) fc.speed=v end,{icon="speed"})
onUndo(fcStop)
end
Toggle(pSp,"First person lock",false,function(v)
player.CameraMode=v and Enum.CameraMode.LockFirstPerson or Enum.CameraMode.Classic
end,nil,{icon="camera"})
ah(pSp,"Max zoom",10,1000,mc(mf(player.CameraMaxZoomDistance+0.5),10,1000),function(v)
player.CameraMaxZoomDistance=v
end,{icon="fov"})
V(pSp,{
{Text="Shift lock",IconKey="pin",Callback=function()
pcall(function() player.DevEnableMouseLock=true end)
F("Shift lock","Shift lock should now be available","success")
end},
{Text="Fix camera",IconKey="undo",Callback=function()
local c=ck()
local h=ag()
if c and h then
c.CameraSubject=h
c.CameraType=Enum.CameraType.Custom
end
player.CameraMode=Enum.CameraMode.Classic
player.CameraMinZoomDistance=0.5
end},
})

-- ===== VISUALS =====
H(pVs,"World")
do
local xr={a=0.5}
local function xrayPass(alpha)
for _,v in Workspace:GetDescendants() do
if v:IsA("BasePart") and not isCharPart(v) then
v.LocalTransparencyModifier=alpha
end
end
end
local xon=false
Toggle(pVs,"X-ray",false,function(v)
xon=v
offc("xray")
if v then
xrayPass(xr.a)
local acc=0
setc("xray",RunService.Heartbeat:Connect(function(dt)
acc+=dt
if acc>=2 then
acc=0
xrayPass(xr.a)
end
end))
else
xrayPass(0)
end
end,"See through walls",{icon="chams"})
ah(pVs,"X-ray strength",10,90,50,function(v)
xr.a=v/100
if xon then xrayPass(xr.a) end
end,{suffix="%",icon="sliders"})
onUndo(function() if xon then xon=false xrayPass(0) end end)
local inv={}
local function invOff()
for _,v in inv do
if v.Parent then v.Transparency=1 end
end
table.clear(inv)
end
Toggle(pVs,"Show invisible parts",false,function(v)
invOff()
if not v then return end
for _,d in Workspace:GetDescendants() do
if d:IsA("BasePart") and d.Transparency==1 and d.Name~="HumanoidRootPart" and not isCharPart(d) then
inv[#inv+1]=d
d.Transparency=0.6
end
end
end,nil,{icon="chams"})
onUndo(invOff)
end
Toggle(pVs,"Show hitboxes",false,function(v)
pcall(function() settings():GetService("RenderSettings").ShowBoundingBoxes=v end)
end,nil,{icon="aoe"})
onUndo(function() pcall(function() settings():GetService("RenderSettings").ShowBoundingBoxes=false end) end)
do
local dn={speed=0.3}
Toggle(pVs,"Day/Night cycle",false,function(v)
offc("dn")
if not v then return end
setc("dn",RunService.Heartbeat:Connect(function(dt)
Lighting.ClockTime=(Lighting.ClockTime+dn.speed*dt)%24
end))
end,nil,{icon="clock"})
ah(pVs,"Cycle speed",0.05,2,dn.speed,function(v) dn.speed=v end,{step=0.05,decimals=2,icon="clock"})
end

-- ===== PERFORMANCE =====
H(pPf,"Extras")
Toggle(pPf,"Disable 3D rendering",false,function(v)
pcall(function() RunService:Set3dRenderingEnabled(not v) end)
end,"Saves battery; the screen turns black",{icon="power"})
onUndo(function() pcall(function() RunService:Set3dRenderingEnabled(true) end) end)
do
local ugs
pcall(function() ugs=UserSettings():GetService("UserGameSettings") end)
ah(pPf,"Master volume",0,10,ugs and mc(mf(ugs.MasterVolume*10+0.5),0,10) or 10,function(v)
if ugs then pcall(function() ugs.MasterVolume=v/10 end) end
end,{icon="speed"})
end
ah(pPf,"Graphics quality",1,10,5,function(v)
pcall(function()
for _,it in Enum.QualityLevel:GetEnumItems() do
if it.Value==v then
settings().Rendering.QualityLevel=it
break
end
end
end)
end,{icon="sliders"})

-- ===== SERVER =====
H(pSv,"Extras")
Toggle(pSv,"Auto rejoin",false,function(v)
offc("arj")
if not v then return end
setc("arj",GuiService.ErrorMessageChanged:Connect(function()
if #Players:GetPlayers()<=1 then
TeleportService:Teleport(game.PlaceId,player)
else
TeleportService:TeleportToPlaceInstance(game.PlaceId,game.JobId,player)
end
end))
end,"Rejoins automatically if you get disconnected",{icon="rejoin"})
dg(pSv,"Join job ID","job id…","",function(text,enter)
if enter and text and text~="" then
pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,text,player) end)
end
end,"Paste a JobId and press enter","tp")
V(pSv,{
{Text="Server info",IconKey="stopwatch",Callback=function()
local n=#Players:GetPlayers()
local t=mf(Workspace.DistributedGameTime)
local ping=mf(player:GetNetworkPing()*1000+0.5)
F("Server",n.." players · "..ping.." ms · "..mf(t/3600).."h "..mf(t%3600/60).."m","info")
end},
})
do
local akOn,hooked=false,false
local akT
akT=Toggle(pSv,"Anti-kick (client)",false,function(v)
akOn=v
if v and not hooked then
if not hookmetamethod or not getnamecallmethod then
F("Anti-kick","Your executor does not support hooks","warn")
akOn=false
if akT then akT.Set(false,true) end
return
end
local ok=pcall(function()
local old
old=hookmetamethod(game,"__namecall",(newcclosure or function(f) return f end)(function(self,...)
if akOn and self==player then
local m=getnamecallmethod()
if m=="Kick" or m=="kick" then return nil end
end
return old(self,...)
end))
end)
hooked=ok
if not ok then
F("Anti-kick","Hook failed on this executor","warn")
akOn=false
if akT then akT.Set(false,true) end
end
end
end,"Blocks kicks from local scripts",{icon="power"})
end
end)
do
local pv=aO.Visuals
local SH={on=false,preset="Cinema",power=1,focus=true,mblur=true,motion=true,vig=true}
if type(O.shader)=="table" then
for k,v in O.shader do
if SH[k]~=nil and type(v)==type(SH[k]) then SH[k]=v end
end
end
SH.power=mc(SH.power,0.2,1.5)
local PR={
Cinema={bI=0.60,bS=30,bT=1.00,cb=-0.02,cc=0.22,cs=0.10,tint=M(255,238,222),ry=0.20,rs=0.75,aD=0.35,aO=0.25,aH=1.4,aG=0.25,aC=M(190,172,160),aDc=M(104,88,76),sd=0.35,ex=0.15,sp=1.3,sf=0.20,dF=0.45,dN=0.10,vg=0.55},
Vivid={bI=0.45,bS=24,bT=0.95,cb=0.02,cc=0.18,cs=0.35,tint=M(255,250,244),ry=0.22,rs=0.85,aD=0.25,aO=0.15,aH=0.8,aG=0.10,aC=M(200,215,235),aDc=M(110,120,140),sd=0.25,ex=0.10,sp=1.2,sf=0.25,dF=0.25,dN=0.05,vg=0.35},
Real={bI=0.30,bS=20,bT=1.10,cb=0.00,cc=0.12,cs=0.05,tint=M(255,248,240),ry=0.12,rs=0.70,aD=0.30,aO=0.10,aH=1.0,aG=0.00,aC=M(199,205,215),aDc=M(106,112,124),sd=0.40,ex=0.05,sp=1.4,sf=0.15,dF=0.30,dN=0.08,vg=0.30},
Noir={bI=0.40,bS=26,bT=1.00,cb=-0.04,cc=0.45,cs=-0.85,tint=M(235,240,255),ry=0.10,rs=0.60,aD=0.40,aO=0.00,aH=2.0,aG=0.00,aC=M(120,125,135),aDc=M(70,74,84),sd=0.55,ex=0.00,sp=1.2,sf=0.10,dF=0.50,dN=0.12,vg=0.75},
Neon={bI=0.95,bS=36,bT=0.90,cb=-0.03,cc=0.30,cs=0.30,tint=M(210,225,255),ry=0.28,rs=0.90,aD=0.38,aO=0.20,aH=1.8,aG=0.40,aC=M(120,140,230),aDc=M(60,50,120),sd=0.50,ex=0.10,sp=1.5,sf=0.18,dF=0.40,dN=0.10,vg=0.60},
}
if not PR[SH.preset] then SH.preset="Cinema" end
local fx,base,orig,atm,atOrig,atMade={},{},nil,nil,nil,false
local conn,gui,vigF=nil,nil,{}
local lastCast,focusT,focusD,blurV,prevLook,prevPos,lastKeep=0,100,100,0,nil,nil,0
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
local function lf(a,b,k) return a+(b-a)*k end
local function lget(prop,def)
local ok,v=pcall(function() return Lighting[prop] end)
if ok and v~=nil then return v end
return def
end
local function lset(prop,v) pcall(function() Lighting[prop]=v end) end
local function mkfx(cls,name,props)
local o=Instance.new(cls)
o.Name=name
for k,v in props do o[k]=v end
o.Parent=Lighting
fx[name]=o
return o
end
local function save()
O.shader={on=SH.on,preset=SH.preset,power=SH.power,focus=SH.focus,mblur=SH.mblur,motion=SH.motion,vig=SH.vig}
W()
end
local function ensureGui()
if gui and gui.Parent then return end
gui=z("ScreenGui",{Name="RSB_Shader",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=-5,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=dY()})
local defs={
{UN(0.30,0,1,0),UO(0,0),0},
{UN(0.30,0,1,0),UN(0.70,0,0,0),180},
{UN(1,0,0.34,0),UO(0,0),90},
{UN(1,0,0.34,0),UN(0,0,0.66,0),270},
}
for i,d in defs do
local f=z("Frame",{Size=d[1],Position=d[2],BC=j.Black,BT=1,Active=false,Parent=gui})
z("UIGradient",{Rotation=d[3],Transparency=NumberSequence.new({NK(0,0),NK(1,1)}),Parent=f})
vigF[i]=f
end
end
local function applyStatic()
if not SH.on or not orig then return end
local P=PR[SH.preset] or PR.Cinema
local k=SH.power
local k1=mc(k,0,1)
base.bloom=lf(0,P.bI,k)
base.rays=P.ry*k
base.tint=Color3.new(1,1,1):Lerp(P.tint,k1)
base.tint2=base.tint:Lerp(M(215,232,255),0.5)
base.dF=P.dF*k1
base.dN=P.dN*k1
base.vg=mc(P.vg*k,0,0.95)
fx.RSB_SH_Bloom.Size=P.bS
fx.RSB_SH_Bloom.Threshold=P.bT
fx.RSB_SH_CC.Brightness=P.cb*k
fx.RSB_SH_CC.Contrast=P.cc*k
fx.RSB_SH_CC.Saturation=P.cs*k
fx.RSB_SH_Rays.Spread=P.rs
if atm and atOrig then
base.haze=lf(atOrig.Haze,P.aH,k1)
atm.Density=lf(atOrig.Density,P.aD,k1)
atm.Offset=lf(atOrig.Offset,P.aO,k1)
atm.Color=atOrig.Color:Lerp(P.aC,k1)
atm.Decay=atOrig.Decay:Lerp(P.aDc,k1)
atm.Glare=lf(atOrig.Glare,P.aG,k1)
end
lset("GlobalShadows",true)
lset("Ambient",orig.Ambient:Lerp(j.Black,mc(P.sd*k*0.6,0,0.9)))
lset("OutdoorAmbient",orig.Outdoor:Lerp(j.Black,mc(P.sd*k*0.5,0,0.9)))
lset("ExposureCompensation",orig.Exp+P.ex*k)
lset("EnvironmentSpecularScale",lf(orig.Spec,P.sp,k1))
lset("ShadowSoftness",lf(orig.Soft,P.sf,k1))
end
local function step(dt)
local t=os.clock()
local k=SH.power
local br,rr,hz,dr=1,1,0,0
if SH.motion then
br=1+0.12*math.sin(t*0.9)
rr=1+0.22*math.sin(t*0.6+1)
hz=0.12*math.sin(t*0.25)
dr=(0.5+0.5*math.sin(t*0.15))*0.5
end
fx.RSB_SH_Bloom.Intensity=base.bloom*br
fx.RSB_SH_Rays.Intensity=base.rays*rr
fx.RSB_SH_CC.TintColor=SH.motion and base.tint:Lerp(base.tint2,dr) or base.tint
if atm then atm.Haze=mx(base.haze+hz*k,0) end
local cam=ck()
if cam then
local look,pos=cam.CFrame.LookVector,cam.CFrame.Position
if prevLook and dt>0 then
local ang=math.acos(mc(look:Dot(prevLook),-1,1))/dt
local spd=(pos-prevPos).Magnitude/dt
local target=0
if SH.mblur then
target=mc((ang-1.2)*0.9,0,6)+mc((spd-70)*0.03,0,3)
target=mc(target*mc(k,0.3,1.2),0,7)
end
blurV=blurV+(target-blurV)*(1-math.exp(-(target>blurV and 14 or 6)*dt))
fx.RSB_SH_Blur.Size=(blurV<0.15) and 0 or blurV
end
prevLook,prevPos=look,pos
if SH.focus and t-lastCast>0.08 then
lastCast=t
rp.FilterDescendantsInstances={player.Character}
local res=Workspace:Raycast(pos,look*600,rp)
focusT=res and (res.Position-pos).Magnitude or 600
end
end
focusD=focusD+(focusT-focusD)*(1-math.exp(-5*dt))
local dof=fx.RSB_SH_DoF
dof.FocusDistance=focusD
dof.InFocusRadius=mc(focusD*0.3,6,80)
dof.FarIntensity=SH.focus and base.dF or 0
dof.NearIntensity=SH.focus and base.dN or 0
if gui then
gui.Enabled=SH.vig
if SH.vig then
local root=aJ()
local sp=root and root.AssemblyLinearVelocity.Magnitude or 0
local a=mc(base.vg*(SH.motion and (1+0.06*math.sin(t*0.8)) or 1)+mc(sp/150,0,1)*0.15,0,0.95)
for _,f in vigF do f.BackgroundTransparency=1-a end
end
end
if t-lastKeep>1 then
lastKeep=t
for _,o in fx do if not o.Parent then o.Parent=Lighting end end
if atm and not atm.Parent then atm.Parent=Lighting end
applyStatic()
end
end
local function disable()
if conn then conn:Disconnect() conn=nil end
for _,o in fx do pcall(function() o:Destroy() end) end
table.clear(fx)
if atm then
if atMade then
pcall(function() atm:Destroy() end)
elseif atOrig then
pcall(function()
atm.Density,atm.Offset,atm.Color,atm.Decay,atm.Glare,atm.Haze=atOrig.Density,atOrig.Offset,atOrig.Color,atOrig.Decay,atOrig.Glare,atOrig.Haze
end)
end
end
atm,atOrig,atMade=nil,nil,false
if orig then
lset("Ambient",orig.Ambient)
lset("OutdoorAmbient",orig.Outdoor)
lset("ExposureCompensation",orig.Exp)
lset("EnvironmentSpecularScale",orig.Spec)
lset("ShadowSoftness",orig.Soft)
lset("GlobalShadows",orig.GS)
orig=nil
end
if gui then gui.Enabled=false end
blurV,prevLook,prevPos=0,nil,nil
end
local function enable()
if conn then return end
orig={
Ambient=lget("Ambient",M(70,70,70)),Outdoor=lget("OutdoorAmbient",M(70,70,70)),Exp=lget("ExposureCompensation",0),
Spec=lget("EnvironmentSpecularScale",1),Soft=lget("ShadowSoftness",0.2),GS=lget("GlobalShadows",true),
}
mkfx("BloomEffect","RSB_SH_Bloom",{Intensity=0,Size=24,Threshold=1})
mkfx("ColorCorrectionEffect","RSB_SH_CC",{})
mkfx("SunRaysEffect","RSB_SH_Rays",{Intensity=0,Spread=0.7})
mkfx("DepthOfFieldEffect","RSB_SH_DoF",{FarIntensity=0,NearIntensity=0,FocusDistance=100,InFocusRadius=30})
mkfx("BlurEffect","RSB_SH_Blur",{Size=0})
atm=Lighting:FindFirstChildOfClass("Atmosphere")
if atm then
atMade=false
atOrig={Density=atm.Density,Offset=atm.Offset,Color=atm.Color,Decay=atm.Decay,Glare=atm.Glare,Haze=atm.Haze}
else
atm=Instance.new("Atmosphere")
atm.Name="RSB_SH_Atmosphere"
atm.Density,atm.Offset,atm.Glare,atm.Haze=0,0,0,0
atm.Parent=Lighting
atMade=true
atOrig={Density=0,Offset=0,Color=atm.Color,Decay=atm.Decay,Glare=0,Haze=0}
end
ensureGui()
gui.Enabled=SH.vig
SH.on=true
applyStatic()
lastKeep=os.clock()
conn=RunService.RenderStepped:Connect(step)
end
Q({Disconnect=disable})
local function setOn(v)
SH.on=v and true or false
if SH.on then enable() else disable() end
save()
end
H(pv,"Shader")
Toggle(pv,"Shader",SH.on,function(v) setOn(v) end,"Pro lighting, shadows & motion effects",{icon="chams"})
U(pv,"Shader preset",{"Cinema","Vivid","Real","Noir","Neon"},SH.preset,function(v)
SH.preset=v
applyStatic()
save()
end)
ah(pv,"Shader intensity",20,150,mf(SH.power*100+0.5),function(v)
SH.power=v/100
applyStatic()
save()
end,{icon="sliders",suffix="%"})
Toggle(pv,"Auto focus",SH.focus,function(v) SH.focus=v save() end,"Cinematic depth of field that follows what you look at",{icon="fov"})
Toggle(pv,"Speed blur",SH.mblur,function(v) SH.mblur=v save() end,"Soft blur when the camera turns or moves fast",{icon="wind"})
Toggle(pv,"Living motion",SH.motion,function(v) SH.motion=v save() end,"Breathing bloom, drifting haze and pulsing god rays",{icon="anim"})
Toggle(pv,"Vignette",SH.vig,function(v) SH.vig=v save() end,"Dark cinematic edges that tighten with speed",{icon="circle"})
if SH.on then
SH.on=false
task.spawn(function()
local t=0
while not dU.booted and t<30 do t+=task.wait(0.25) end
task.wait(0.5)
SH.on=true
enable()
end)
end
end
aB(function()
local p=aO.Profiles
dU.P(82,"LOADING PROFILES MODULE")
O.profiles=(type(O.profiles)=="table") and O.profiles or {}
local SKIP={Settings=true,Home=true,Profiles=true}
local function capture()
local out,n={},0
for key,e in D.reg do
local tab=key:match("^([^/]+)/")
if tab and not SKIP[tab] then
local ok,v=pcall(function() return e.o.Get() end)
local tv=type(v)
if ok and (tv=="boolean" or tv=="number" or tv=="string") then
out[key]=v
n+=1
end
end
end
return out,n
end
local function countTracked()
local n=0
for key in D.reg do
local tab=key:match("^([^/]+)/")
if tab and not SKIP[tab] then n+=1 end
end
return n
end
local function countProfiles()
local n=0
for _ in O.profiles do n+=1 end
return n
end
local function apply(vals)
local n=0
for pass=1,2 do
for key,v in vals do
local e=D.reg[key]
if e and ((e.k=="t")==(pass==2)) then
pcall(function()
local cur=e.o.Get()
if cur~=v then
if e.k=="u" then e.o.Apply(v) else e.o.Set(v) end
end
n+=1
end)
end
end
end
return n
end
local function ago(t)
local d=os.time()-(tonumber(t) or 0)
if d<60 then return "just now" end
if d<3600 then return mf(d/60).." min ago" end
if d<86400 then return mf(d/3600).." h ago" end
return mf(d/86400).." d ago"
end
H(p,"Profile vault")
local refreshHero
do
local hero=e3(p,124,"profile vault saved features presets")
local strip=z("Frame",{Size=UN(1,-28,0,2),Position=UO(14,0),BC=j.Accent,BT=0.1,Parent=hero})
z("UIGradient",{Transparency=NumberSequence.new({NK(0,1),NK(0.5,0),NK(1,1)}),Parent=strip})
local dot=z("Frame",{Size=UO(8,8),Position=UO(16,18),BC=j.Sub,Parent=hero})
C(dot,4)
local statusL=P(hero,"VAULT EMPTY",12,j.Sub,N)
statusL.Position=UO(32,12)
statusL.Size=UN(0.6,-32,0,20)
local coreL=P(hero,"RSB PROFILES",10,j.Sub,FONT_M,dU.XR)
coreL.Position=UN(0.5,-16,0,12)
coreL.Size=UN(0.5,0,0,20)
coreL.TextTransparency=0.35
local bigL=P(hero,"00",40,j.Text,Enum.Font.GothamBlack)
bigL.Position=UO(16,30)
bigL.Size=UO(110,44)
local unitL=P(hero,"SAVED PROFILES",10,j.Sub,FONT_M)
unitL.Position=UO(18,72)
unitL.Size=UO(150,14)
local art=P(hero," .------. \n | [==] | \n | |__| | \n '------' ",10,j.Accent,FONT_M,dU.XR)
art.TextTruncate=Enum.TextTruncate.None
art.TextYAlignment=Enum.TextYAlignment.Top
art.Position=UN(1,-96,0,30)
art.Size=UO(80,52)
local img=z("ImageLabel",{BT=1,Image="rbxassetid://88118515677011",ScaleType=Enum.ScaleType.Fit,ImageTransparency=1,AnchorPoint=V2(1,0),Position=UN(1,-14,0,32),Size=UO(52,52),Parent=hero})
art.Visible=false
task.spawn(function()
local st=Enum.AssetFetchStatus.Success
pcall(function() ContentProvider:PreloadAsync({img},function(_,s) st=s end) end)
if st~=Enum.AssetFetchStatus.Success then
img:Destroy()
art.Visible=true
else
tw(img,0.5,{ImageTransparency=0})
dU.TS:Create(img,TweenInfo.new(2.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UN(1,-14,0,28)}):Play()
end
end)
local tiles=z("Frame",{Position=UO(14,88),Size=UN(1,-28,0,28),BT=1,Parent=hero})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,8),SortOrder=dU.e1,Parent=tiles})
local function tile(cap,order,w)
local t=z("Frame",{Size=UN(w,-6,1,0),BC=j.Base,BT=0.3,LayoutOrder=order,Parent=tiles})
C(t,8)
stroke(t,j.White,0.92,1)
local c1=P(t,cap,10,j.Sub,FONT_M)
c1.Position=UO(9,0)
c1.Size=UN(0.45,-9,1,0)
local v1=P(t,"—",13,j.Text,N,dU.XR)
v1.Position=UN(0.45,0,0,0)
v1.Size=UN(0.55,-9,1,0)
return v1
end
local trkV=tile("TRACKED",1,0.3)
local actV=tile("ACTIVE",2,0.4)
local autV=tile("AUTO",3,0.3)
J(function(c) strip.BackgroundColor3=c art.TextColor3=c end)
refreshHero=function()
local n=countProfiles()
bigL.Text=string.format("%02d",n)
statusL.Text=(n>0) and "VAULT READY" or "VAULT EMPTY"
statusL.TextColor3=(n>0) and j.Good or j.Sub
dot.BackgroundColor3=(n>0) and j.Good or j.Sub
trkV.Text=tostring(countTracked())
actV.Text=O.profLast or "—"
autV.Text=O.profAuto and "ON" or "OFF"
autV.TextColor3=O.profAuto and j.Good or j.Text
end
end
H(p,"Save profile")
local nameBox=dg(p,"Profile name","name…",O.profLast or "",function() end,"Name for the new profile","save")
local listFrames={}
local rebuild
local function doSave(name)
local nm=tostring(name or "")
nm=nm:gsub("^%s+","")
nm=nm:gsub("%s+$","")
nm=nm:sub(1,24)
if nm=="" then nm="Profile "..(countProfiles()+1) end
if O.profiles[nm]==nil and countProfiles()>=30 then
F("Profiles","Limit reached (30)","warn")
return
end
local vals,n=capture()
O.profiles[nm]={t=os.time(),n=n,v=vals}
O.profLast=nm
W()
rebuild()
F("Profiles","Saved \""..nm.."\" · "..n.." features","success")
end
local sv=V(p,{{Text="Save profile",IconKey="save"}})
if sv[1] and sv[1].Button then
sv[1].Button.Activated:Connect(function()
doSave(nameBox.Text)
nameBox.Text=""
end)
end
Toggle(p,"Auto-load last profile",O.profAuto==true,function(v)
O.profAuto=v
W()
if refreshHero then refreshHero() end
end,"Applies it automatically when the hub starts",{icon="play"})
H(p,"Saved profiles")
local function chip(parent,text,w,x,col,tcol)
local b=z("TextButton",{
Size=UO(w,34),AP=V2(1,0.5),Position=UN(1,x,0.5,0),BC=col or j.Face,BT=0.25,Text=text,TextSize=13,Font=N,
TC=tcol or j.Text,AutoButtonColor=false,ZIndex=4,Parent=parent,
})
C(b,9)
stroke(b,j.White,0.88,1)
return b
end
rebuild=function()
for _,fr in listFrames do
for i=#p.rows,1,-1 do
if p.rows[i].frame==fr then table.remove(p.rows,i) end
end
fr:Destroy()
end
table.clear(listFrames)
local list={}
for name,pr in O.profiles do
if type(pr)=="table" and type(pr.v)=="table" then list[#list+1]={name=name,pr=pr} end
end
table.sort(list,function(a,b) return (tonumber(a.pr.t) or 0)>(tonumber(b.pr.t) or 0) end)
if #list==0 then
cO(p,"No profiles yet. Set up your features, type a name above and press <b>Save profile</b>.")
listFrames[#listFrames+1]=p.rows[#p.rows].frame
else
for _,it in list do
local nm,pr=it.name,it.pr
local r=e3(p,68,"profile "..nm)
listFrames[#listFrames+1]=r
local x=eh(r,"save")
local active=(O.profLast==nm)
local nl=P(r,nm,15,active and j.Good or j.Text,N)
nl.Position=UO(x,11)
nl.Size=UN(1,-x-150,0,20)
local sl=P(r,(tonumber(pr.n) or 0).." features · "..ago(pr.t)..(active and " · ACTIVE" or ""),12,j.Sub,bN)
sl.Position=UO(x,36)
sl.Size=UN(1,-x-150,0,16)
local del=chip(r,"×",34,-12,nil,j.Bad)
local upd=chip(r,"⟳",34,-52,nil,j.Text)
local ld=chip(r,"Load",56,-92,j.Accent,j.Dark)
J(function(c) ld.BackgroundColor3=c end)
ld.Activated:Connect(function()
local n=apply(pr.v)
O.profLast=nm
W()
rebuild()
F("Profiles","Loaded \""..nm.."\" · "..n.." features","success")
end)
upd.Activated:Connect(function() doSave(nm) end)
del.Activated:Connect(function()
O.profiles[nm]=nil
if O.profLast==nm then O.profLast=nil end
W()
rebuild()
end)
end
end
if refreshHero then refreshHero() end
end
rebuild()
-- auto-load the last used profile once the hub finished booting
if O.profAuto and O.profLast and O.profiles[O.profLast] then
task.spawn(function()
local t=0
while not dU.booted and t<30 do t+=task.wait(0.25) end
task.wait(1)
local pr=O.profiles[O.profLast]
if pr and type(pr.v)=="table" then apply(pr.v) end
end)
end
end)
aB(function()
dU.P(82,"LOADING ANTI-SNAP")
local S=O.snap
local pid=tostring(game.PlaceId)
local hist={}
local lastSnap,calm,sane=0,0,0
local panicLog={}
local frozen=false
local function entry()
local e=snapNorm(S.caps[pid])
if not e then e={lo=0,hi=nil,cap=nil,fails=0} end
return e
end
local function save(e)
S.caps[pid]=e
D.snapRefresh()
W()
if D.snapUpd then D.snapUpd() end
end
local isAr=D.lang=="ar"
local function badge()
if D.snapState=="off" then return isAr and "متوقف" or "OFF",j.Sub end
if D.snapState=="manual" then return isAr and "يدوي" or "MANUAL",j.Accent end
if frozen then return isAr and "إيقاف احترازي" or "PANIC STOP",j.Bad end
if D.snapState=="limited" then return isAr and "محدود" or "LIMITED",j.Warn end
if D.snapState=="learning" then return isAr and "قيد التعلّم" or "LEARNING",j.Good end
return isAr and "مفتوح" or "OPEN",j.Sub
end
local function upd()
if D.snapRow then
local txt,col=badge()
local num=D.snapCap and (" · "..mf(D.snapCap+0.5)) or ""
D.snapRow.Set(txt..num,col)
end
if D.snapBoundsRow then
local e=entry()
if e.hi then
D.snapBoundsRow.Set(mf((e.lo or 0)+0.5).." - "..mf(e.hi+0.5),j.Sub)
elseif e.lo and e.lo>0 then
D.snapBoundsRow.Set(">"..mf(e.lo+0.5),j.Sub)
else
D.snapBoundsRow.Set("—",j.Sub)
end
end
end
D.snapUpd=upd
D.snapMarkSafe=function()
if not D.snapCap then return end
local e=entry()
e.lo=mx(e.lo or 0,D.snapCap)
if e.hi and e.lo>=e.hi*0.98 then e.hi=nil end
save(e)
F("Anti-snap",(isAr and "تم تثبيت " or ("Marked "..mf(D.snapCap+0.5).." as safe"))..": "..mf(D.snapCap+0.5),"success")
end
-- pattern A: position snap-back - a big jump that lands near a place we were at a moment ago
local function checkJump(pos,prev)
local jump=(pos-prev.pos).Magnitude
if jump<14 or #hist<8 then return nil end
local span=prev.t-hist[1].t
if span<0.4 then return nil end
local path=0
for i=2,#hist do path+=(hist[i].pos-hist[i-1].pos).Magnitude end
local spd=path/span
if jump<spd*0.1+12 then return nil end
for i=1,#hist do
local h=hist[i]
if prev.t-h.t>=0.3 and (pos-h.pos).Magnitude<=math.max(8,jump*0.3) then return spd,"jump" end
end
return nil
end
-- pattern B: soft-freeze - we are commanding real speed but the server is not letting us move
local frozenSince,frozenPeakCmd=nil,0
local function checkFreeze(dt,now,cmdSpd,realSpd)
if not Fly.enabled or cmdSpd<25 then frozenSince=nil frozenPeakCmd=0 return nil end
if realSpd>cmdSpd*0.22+3 then frozenSince=nil frozenPeakCmd=0 return nil end
frozenSince=frozenSince or now
frozenPeakCmd=mx(frozenPeakCmd,cmdSpd)
if now-frozenSince>=0.55 then
frozenSince=nil
return mx(sane*0.9,realSpd*3,18),"freeze"
end
return nil
end
local function calibrate(spd,kind)
local e=entry()
e.hi=math.min(e.hi or 1e9,spd)
if e.hi<(e.lo or 0) then e.lo=e.hi*0.5 end
e.cap=mc((e.lo+e.hi)/2*0.9,18,400)
e.fails=(e.fails or 0)+1
save(e)
Fly.vel=Vector3.zero
calm=0
local msg=(kind=="freeze") and (isAr and "تم تجميدك - السرعة محدودة بـ " or "Flight got stuck - speed limited to ") or (isAr and "أرجعك السيرفر - السرعة محدودة بـ " or "Server snapped you back - speed limited to ")
F("Anti-snap",msg..mf(e.cap+0.5).." ("..(kind=="freeze" and (isAr and "تجميد" or "stuck") or (isAr and "إرجاع" or "snap"))..")","warn")
-- panic breaker: too many hits too fast -> stop flying instead of yo-yoing the player
local now=os.clock()
panicLog[#panicLog+1]=now
while #panicLog>0 and now-panicLog[1]>20 do table.remove(panicLog,1) end
if #panicLog>=3 and Fly.enabled then
frozen=true
Fly.set(false)
F("Anti-snap",(isAr and "أوقفت الطيران بعد تكرار الإرجاع - جرّب سرعة أقل وأعد المحاولة" or "Flight paused after repeated snaps - try a lower speed and fly again"),"error")
task.delay(6,function() frozen=false upd() end)
end
upd()
end
Q(player.CharacterAdded:Connect(function() hist={} frozenSince=nil end))
Q(RunService.Heartbeat:Connect(function(dt)
if S.on==false then
if #hist>0 then hist={} end
return
end
local root,hum=aJ(),ag()
if not root or not hum or hum.Health<=0 then
hist={}
frozenSince=nil
return
end
local now=os.clock()
local pos=root.Position
local prev=hist[#hist]
if prev and now-prev.t<0.045 then return end
local realSpd=0
if prev then
realSpd=(pos-prev.pos).Magnitude/mx(now-prev.t,1/120)
local spd,kind=checkJump(pos,prev)
if spd and now-lastSnap>1.5 then
lastSnap=now
calibrate(spd,"jump")
hist={}
return
end
end
local cmdSpd=Fly.enabled and Fly.vel.Magnitude or 0
if cmdSpd>8 then sane=sane*0.96+realSpd*0.04 end
if now-lastSnap>1.0 then
local spd2,kind2=checkFreeze(dt,now,cmdSpd,realSpd)
if spd2 then
lastSnap=now
calibrate(spd2,"freeze")
hist={}
return
end
end
hist[#hist+1]={t=now,pos=pos}
while #hist>0 and now-hist[1].t>2.5 do table.remove(hist,1) end
-- probing: after a long stable stretch at the cap, binary-search toward the unknown ceiling
local manual=tonumber(S.manual) or 0
if D.snapCap and manual<=0 and Fly.enabled and cmdSpd>D.snapCap*0.6 and realSpd>D.snapCap*0.5 then
calm+=dt
if calm>40 then
local e=entry()
e.lo=mx(e.lo or 0,D.snapCap*0.97)
local target=e.hi and ((e.lo+e.hi)/2*0.95) or mc(D.snapCap*1.08,18,400)
if target>D.snapCap+0.5 then
e.cap=mc(target,18,400)
save(e)
end
calm=0
end
else
calm=mx(calm-dt*2,0)
end
end))
end)
aB(function()
local p=aO.Settings
dU.P(83,"LOADING SETTINGS MODULE")
H(p,"Interface")
U(p,"Language",{"English","العربية"},D.lang=="ar" and "العربية" or "English",function(v)
D.lang=(v=="العربية") and "ar" or "en"
O.lang=D.lang W()
D.applyLang()
F("Language",D.lang=="ar" and "تم تغيير اللغة إلى العربية" or "Language set to English","success")
end)
local bA={}
for n in cv do table.insert(bA,n) end
table.sort(bA)
dE(p,"Accent colour",bA,O.accent or "Orange",function(v)
eX(cv[v]) O.accent=v W()
end)
local ce={}
for n in aE do table.insert(ce,n) end
if not aE["Adapter Arabic"] then table.insert(ce,"Adapter Arabic") end
table.sort(ce)
dE(p,"Font",ce,ba,function(v)
if fT(v)==false then
F("Font","Adapter Arabic: "..tostring(D.fontErr or "files not found"),"warn")
return
end
O.font=v
W()
end)
a1(p,"Custom font",aE["Adapter Arabic"] and ("Adapter Arabic ("..tostring(D.fontN or 0).." weights)") or "workspace/RSB/fonts",aE["Adapter Arabic"] and j.Good or j.Sub,"font")
U(p,"Window size",{"Compact","Normal","Full"},
({[0.8]="Compact",[0.9]="Normal",[1]="Full"})[D.userScale] or "Full",function(v)
D.userScale=({Compact=0.8,Normal=0.9,Full=1})[v]
O.size=v W() ap(true)
end)
Toggle(p,"Notifications",D.notifications,function(v) D.notifications=v O.notifications=v W() end)
U(p,"Notification length",{"Short","Normal","Long"},O.notifLen or "Normal",function(v)
D.notifDuration=({Short=2.2,Normal=3.5,Long=6})[v]
O.notifLen=v W()
end)
Toggle(p,"Reduce motion",D.reduceMotion,function(v) D.reduceMotion=v O.reduceMotion=v W() end)
Toggle(p,"Intro animation",O.intro~=false,function(v) O.intro=v W() end,"ASCII number portrait intro on load")
U(p,"Intro style",{"Full","Fast"},O.introStyle=="Fast" and "Fast" or "Full",function(v) O.introStyle=v W() end,"Full intro: 3D ASCII ring then logo. Fast: logo only")
dE(p,"ASCII style",{"Classic","Numbers","Binary","Hex","Code"},O.introAscii or "Classic",function(v) O.introAscii=v W() end,"Characters used by the intro (you can also tap the ASCII button during the intro)")
Toggle(p,"Online icons",O.icons~=false,function(v)
O.icons=v W()
F("Online icons","Re-execute the script to apply","info")
end,"Loads the icon pack from GitHub. Off = built-in emoji icons")
Toggle(p,"Background blur",O.blur~=false,function(v) O.blur=v W() bR() end,"Blurs the game behind the window")
dg(p,"Toggle key","RightShift",D.toggleKey.Name,function(text,_,box)
local ok,kc=pcall(function() return Enum.KeyCode[text] end)
if ok and kc then
D.toggleKey=kc O.key=text W()
F("Toggle key","Set to "..text,"success")
else
box.Text=D.toggleKey.Name
F("Toggle key","Unknown key name","warn")
end
end,"Keyboard shortcut to open / close")
H(p,"About")
cO(p,"<b>RSB Hub</b> v"..cq.."  ·  open / close with <b>"..D.toggleKey.Name.."</b>  ·  tap a slider's value to type an exact number, use  -  /  +  for fine steps, and the arrow button to restore the default.")
H(p,"Actions")
V(p,{
{Text="Reset settings",IconKey="undo",Callback=function()
Confirm("Reset settings?","Interface preferences return to default. Saved profiles are kept. Re-execute the script to apply.","Reset",function()
for _,k in {"accent","size","notifications","notifLen","reduceMotion","intro","introStyle","introAscii","flyRep","flyPack","flyCustom","flyAutoOK","snap","flyTrails","flyFx","flyFov","icons","blur","key","font","lang"} do O[k]=nil end
W()
F("Settings","Preferences cleared - re-execute to apply","success")
end,true)
end},
})
V(p,{
{Text="Replay intro",IconKey="play",Callback=function() if dU.replay then dU.replay() end end},
})
V(p,{
{Text="Respawn",IconKey="respawn",Callback=function()
local h=ag() if h then h.Health=0 end
end},
{Text="Rejoin",IconKey="rejoin",Callback=function()
pcall(function() TeleportService:Teleport(game.PlaceId,player) end)
end},
})
V(p,{
{Text="Unload RSB",Variant="danger",IconKey="power",Callback=function()
Confirm("Unload RSB?","Everything will be removed and restored.","Unload",function() Unload() end,true)
end},
})
end)
local eR=z("BlurEffect",{Name="RSB_Blur",Size=0,Parent=Lighting})
function bR()
local bX=D.open and O.blur~=false
tw(eR,0.4,{Size=bX and 14 or 0})
end
local function aT(v)
if D.intro then return end
D.open=v
bR()
if UI.ring then tw(UI.ring,0.3,{Transparency=v and 0 or 0.4}) end
if v then
am.Visible=true
ap(false)
bI.Scale=ab*0.88
bG.GroupTransparency=1
bG.Position=UO(0,18)
for i=1,3 do
local sh=am:FindFirstChild("Shadow"..i)
if sh then sh.BackgroundTransparency=1 tw(sh,0.5,{BackgroundTransparency=0.55+i*0.12}) end
end
tw(bI,0.5,{Scale=ab},dU.EB)
tw(bG,0.3,{GroupTransparency=0})
tw(bG,0.45,{Position=UO(0,0)})
else
for i=1,3 do
local sh=am:FindFirstChild("Shadow"..i)
if sh then tw(sh,0.2,{BackgroundTransparency=1}) end
end
tw(bG,0.2,{GroupTransparency=1,Position=UO(0,10)},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
tw(bI,0.22,{Scale=ab*0.92},Enum.EasingStyle.Quint,Enum.EasingDirection.In)
task.delay(0.24,function() if not D.open then am.Visible=false bG.Position=UO(0,0) end end)
end
end
dI("close",12,j.Bad,function() aT(false) end)
dI("scale",52,j.Sub,function() D.maximized=not D.maximized ap(true) end)
dI("minus",92,j.Sub,function()
D.minimized=not D.minimized
if not D.minimized then main.Visible=true end
ap(true)
if D.minimized then
task.delay(0.35,function() if D.minimized then main.Visible=false end end)
end
end)
local oh=dU.IS.TouchEnabled and 44 or 38
local ow=mf(oh*2.55)
bk=z("TextButton",{
Name="Orb",AP=V2(0.5,0),Size=UO(ow,oh),
Position=UN(0.5,0,0,bl()+8),BT=1,
Text="",AutoButtonColor=false,Parent=ek,
})
local ou=z("UIScale",{Parent=bk})
C(z("Frame",{Size=UN(1,0,1,0),Position=UO(0,4),BC=j.Black,BT=0.55,Parent=bk}),oh//2)
local obd=z("Frame",{Size=US(1,1),BC=j.White,BT=0.03,Parent=bk})
C(obd,oh//2)
R(obd,M(66,66,80),M(14,14,20),90)
UI.ring=stroke(obd,j.Accent,0,2)
local ocg=R(UI.ring,j.Accent,j.White,0)
J(function(c) ocg.Color=ColorSequence.new(c,c:Lerp(j.White,0.75)) end)
z("Frame",{Size=UN(1,-oh,0,1),Position=UO(oh//2,1),BC=j.White,BT=0.75,Parent=obd})
local oc=z("Frame",{Size=UO(oh-10,oh-10),Position=UO(5,5),BC=j.White,BT=1,Parent=obd})
C(oc,oh//2)
local ofp=R(oc,j.Accent,j.Accent,45)
J(function(c) ofp.Color=ColorSequence.new(c:Lerp(j.White,0.3),c:Lerp(j.Black,0.35)) end)
dc(oc,oh//2,12)
local otx=P(obd,dZ,oh>40 and 17 or 15,j.Text,N,dU.XC)
otx.Position=UO(oh-2,0)
otx.Size=UO(ow-oh-20,oh)
UI.dot=z("Frame",{AP=V2(0.5,0.5),Position=UN(1,-14,0.5,0),Size=UO(10,10),BC=j.Sub,Parent=obd})
C(UI.dot,5)
stroke(UI.dot,j.Black,0.4,1.5)
if not D.reduceMotion then
dU.TS:Create(ocg,TweenInfo.new(4,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360}):Play()
end
bk.MouseEnter:Connect(function() tw(ou,0.15,{Scale=1.06},dU.EB) end)
bk.MouseLeave:Connect(function() tw(ou,0.2,{Scale=1}) end)
bk.MouseButton1Down:Connect(function() tw(ou,0.06,{Scale=0.94}) end)
bk.MouseButton1Up:Connect(function() tw(ou,0.3,{Scale=1},dU.EB) end)
do
local ds,dp,moved
bk.InputBegan:Connect(function(i)
if i.UserInputType==dU.M1 or i.UserInputType==dU.TH then
ds,dp,moved=i.Position,bk.Position,false
i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then ds=nil end end)
end
end)
Q(dU.IS.InputChanged:Connect(function(i)
if ds and (i.UserInputType==dU.MM or i.UserInputType==dU.TH) then
local d=i.Position-ds
if d.Magnitude>8 then moved=true end
if moved then
D.dockMoved=true
bk.Position=UN(dp.X.Scale,dp.X.Offset+d.X,dp.Y.Scale,dp.Y.Offset+d.Y)
end
end
end))
bk.Activated:Connect(function()
if moved then moved=false return end
aT(not D.open)
end)
end
Q(dU.IS.InputBegan:Connect(function(input,af)
if not af and input.KeyCode==D.toggleKey then aT(not D.open) end
end))
aB(function()
local R2=oh//2
local glow=z("Frame",{Name="OrbGlow",AP=V2(0.5,0.5),Position=US(0.5,0.5),Size=UN(1,22,1,22),BC=j.Accent,BT=0.86,ZIndex=0,Parent=bk})
C(glow,R2+11)
J(function(c) glow.BackgroundColor3=c end)
if not D.reduceMotion then
dU.TS:Create(glow,TweenInfo.new(2.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.94,Size=UN(1,32,1,32)}):Play()
end
local gloss=z("Frame",{Size=UN(1,-8,0.5,-2),Position=UO(4,2),BC=j.White,BT=0.86,ZIndex=3,Parent=bk})
C(gloss,mx(R2-3,4))
z("UIGradient",{Transparency=NumberSequence.new({NK(0,0.6),NK(1,1)}),Rotation=90,Parent=gloss})
local ring=z("Frame",{AP=V2(0.5,0.5),Position=UN(1,-14,0.5,0),Size=UO(10,10),BT=1,ZIndex=3,Parent=bk})
C(ring,14)
local rst=stroke(ring,j.Sub,0.3,1.5)
if not D.reduceMotion then
dU.TS:Create(ring,TweenInfo.new(1.6,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,-1),{Size=UO(30,30)}):Play()
dU.TS:Create(rst,TweenInfo.new(1.6,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,-1),{Transparency=1}):Play()
end
local info=z("TextLabel",{AP=V2(0.5,0),Position=UN(0.5,0,1,8),Size=UO(ow+40,16),BT=1,Text="",Font=FONT_M,TextSize=11,TC=j.Sub,TextTransparency=1,ZIndex=3,Parent=bk})
local touchDev=dU.IS.TouchEnabled
local hoverOrb=false
local function infoAlpha() return (hoverOrb or touchDev) and (touchDev and 0.45 or 0.05) or 1 end
bk.MouseEnter:Connect(function() hoverOrb=true tw(info,0.2,{TextTransparency=infoAlpha()}) end)
bk.MouseLeave:Connect(function() hoverOrb=false tw(info,0.25,{TextTransparency=infoAlpha()}) end)
local frames2,acc2=0,0
Q(dU.RS.Heartbeat:Connect(function(dt)
frames2+=1
acc2+=dt
if acc2<0.5 then return end
local fps=mf(frames2/acc2+0.5)
frames2,acc2=0,0
local ping=0
pcall(function() ping=mf(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()+0.5) end)
info.Text=string.format("%d FPS  ·  %d ms",fps,ping)
if UI.dot then rst.Color=UI.dot.BackgroundColor3 end
if touchDev then info.TextTransparency=infoAlpha() end
end))
end)
local acc,frames=0,0
Q(dU.RS.Heartbeat:Connect(function(dt)
frames+=1 acc+=dt
if acc<0.5 then return end
local fps=mf(frames/acc+0.5)
frames,acc=0,0
Live.fps.Set(fps.." FPS",fps>=50 and j.Good or (fps>=30 and j.Warn or j.Bad))
local ping=0
pcall(function() ping=mf(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()+0.5) end)
Live.ping.Set(ping.." ms",ping<120 and j.Good or (ping<250 and j.Warn or j.Bad))
bT.Text=D.portrait and string.format("%d FPS · %d ms",fps,ping) or string.format("v%s · %d FPS · %d ms",cq,fps,ping)
local s=an(bn())
Live.aim.Set(s,s=="LOCK" and j.Bad or (s=="ON" and j.Good or j.Sub))
if UI.dot then UI.dot.BackgroundColor3=s=="LOCK" and j.Bad or (s=="ON" and j.Good or j.Sub) end
end))
Unload=function()
dn=false
if D.toolsCleanup then pcall(D.toolsCleanup) end
pcall(function() dU.RS:UnbindFromRenderStep(RENDER_NAME) end)
for _,c in fB do pcall(function() c:Disconnect() end) end
cz()
bt()
pcall(function()
Workspace.Gravity=al.Gravity
local c=ck() if c then c.FieldOfView=al.FOV end
local h=ag()
if h then h.WalkSpeed=al.Walk h.JumpPower=al.Jump end
end)
pcall(function() eR:Destroy() end)
for _,g in {ek,ay,aC,dU.ig} do pcall(function() g:Destroy() end) end
eF.RSB_Unload=nil
end
eF.RSB_Unload=Unload

di("Home")
D.portrait=nil
D.open=false
ap(false)
dU.boot=function()
-- [FIX] run only once, even if both the intro and the fallback path call it
if dU.booted then return end
dU.booted=true
D.intro=false
if bk then bk.Visible=true end
aT(true)
F("RSB Hub","Loaded v"..cq,"success")
if (D.errCount or 0)>0 then
for e in pairs(D.errs) do
F("Script error",tostring(e):sub(1,110),"warn")
break
end
end
end
if dU.ig then
am.Visible=false
if bk then bk.Visible=false end
dU.P(86,"LOADING LOGO")
local lt=os.clock()
while not dU.lg and os.clock()-lt<4 do task.wait(0.05) end
dU.P(90,"PRELOADING ASSETS")
do
local list=ek:GetDescendants()
local nd,dn2=0,false
task.spawn(function()
pcall(function()
ContentProvider:PreloadAsync(list,function()
nd+=1
dU.tp=mx(dU.tp,90+8*math.min(1,nd/#list))
end)
end)
dn2=true
end)
lt=os.clock()
while not dn2 and os.clock()-lt<4 do task.wait(0.05) end
end
dU.P(100,"READY")
dU.rd=true
else
dU.boot()
end
