
{*******************************************************}
{                                                       }
{       Borland Delphi Visual Component Library         }
{                                                       }
{       Copyright (c) 1995,99 Inprise Corporation       }
{                                                       }
{*******************************************************}

unit Consts;

interface

resourcestring
  SOpenFileTitle = '打开';
  SAssignError = '不能把类型 %s 赋值给类型 %s';
  SFCreateError = '不能创建文件 %s';
  SFOpenError = '不能打开文件 %s';
  SReadError = '读文件时出错';
  SWriteError = '写文件时出错';
  SMemoryStreamError = '内存溢出';
  SCantWriteResourceStreamError = '不能写入一只读文件';
  SDuplicateReference = '写入的对象同时被两个例和访问';
  SClassNotFound = '没有发现类 %s ';
  SInvalidImage = '无效的流格式';
  SResNotFound = '未发现资源 %s ';
  SClassMismatch = '资源 %s 出于错误的类中';
  SListIndexError = '列表索引超出带区(%d)';
  SListCapacityError = '带区(%d) 超出列表最大容量';
  SListCountError = '带区(%d) 超出列表最大数目';
  SSortedListError = '不允许在已排序的字符串列表进行此类操作';
  SDuplicateString = '字符串列表不允许有重复';
  SInvalidTabIndex = 'Tab键索引号超出范围';
  SInvalidTabPosition = 'Tab键位置与当前Tab键类型不兼营';
  SInvalidTabStyle = 'Tab键类型与当前Tab键位置不兼营';
  SDuplicateName = '已经有一个命名为 %s 的控件存在';
  SInvalidName = '''''%s'''' 不是一个有效的控件名称';
  SDuplicateClass = '已经有一个命名为 %s 的类存在';
  SNoComSupport = '%s 没有作为一 COM 类注册过';
  SInvalidInteger = '''''%s'''' 不是一有效的整型变量';
  SLineTooLong = '行太长,不能处理';
  SInvalidPropertyValue = '无效的属性变量';
  SInvalidPropertyPath = '无效的属性路径';
  SInvalidPropertyType = '无效的属性类型: %s';
  SInvalidPropertyElement = '无效的属性元素: %s';
  SUnknownProperty = '属性不存在';
  SReadOnlyProperty = '属性是只读的';
  SPropertyException = '读 %s%s%s: %s 时出错';
  SAncestorNotFound = '没有发现 ''%s'' 的父类';
  SInvalidBitmap = '位图格式无效';
  SInvalidIcon = '图票格式无效';
  SInvalidMetafile = '图元文件格式无效';
  SInvalidPixelFormat = '无效的象素格式';
  SBitmapEmpty = '位图是空的';
  SScanLine = '扫描线的索引超出范围';
  SChangeIconSize = '不能改变一图标的大小';
  SOleGraphic = '对一个 TOleGraphic 实施无效的操作';
  SUnknownExtension = '未知的图片文件扩展 (.%s)';
  SUnknownClipboardFormat = '剪切板不支持此种格式';
  SOutOfResources = '系统资源溢出';
  SNoCanvasHandle = 'Canvas 不允许重绘';
  SInvalidImageSize = '无效的图象格式';
  STooManyImages = '太多的图象';
  SDimsDoNotMatch = '图象尺寸与列表的图象尺寸不匹配';
  SInvalidImageList = '无效的 ImageList';
  SReplaceImage = '不能替换图象';
  SImageIndexError = '无效的ImageList 索引';
  SImageReadFail = '从文件流读取ImageList的数据时出错';
  SImageWriteFail = '从ImageList的数据写入文件流时出错';
  SWindowDCError = '创建WINDWOS设备时出错';
  SClientNotSet = 'TDrag 的客户区未被初始化';
  SWindowClass = '创建一窗口类时出错';
  SWindowCreate = '创建一窗口时出错';
  SCannotFocus = '不能在一个无效的或禁止的窗体上设置焦点';
  SParentRequired = '控件 ''%s'' 没有父窗体';
  SMDIChildNotVisible = '不能隐藏一 MDI 子窗体';
  SVisibleChanged = '不能在OnShow 或 OnHide 时改变 Visible 属性';
  SCannotShowModal = '不能模式化一个可视的窗体';
  SScrollBarRange = '滚动条的值超出范围';
  SPropertyOutOfRange = '%s 属性值超出范围';
  SMenuIndexError = '菜单索引超出范围';
  SMenuReinserted = '菜单被插入两次';
  SMenuNotFound = '子菜单没有位开菜单中';
  SNoTimers = '不允许有太多的timers控件或事件';
  SNotPrinting = '打印机没有准备好';
  SPrinting = '正在进行打印';
  SPrinterIndexError = '打印机索引超出范围';
  SInvalidPrinter = '选择的打印机无效';
  SDeviceOnPort = '%s on %s';
  SGroupIndexTooLow = '组索引不能小于上级菜单的组索引';
  STwoMDIForms = '一个应用程序不能有超出一个 MDI 窗体';
  SNoMDIForm = '不能创建窗体.因为没有 MDI 窗体被激活';
  SRegisterError = '控件注册无效';
  SImageCanvasNeedsBitmap = '如果包含图象有您只能修改一位图';
  SControlParentSetToSelf = '不能把一个控件本身作为它的父属性';
  SOKButton = '确认';
  SCancelButton = '取消';
  SYesButton = '是(&Y)';
  SNoButton = '&No';
  SHelpButton = '帮助(&H)';
  SCloseButton = '关闭(&C)';
  SIgnoreButton = '忽略(&I)';
  SRetryButton = '重试(&R)';
  SAbortButton = '中止';
  SAllButton = '全部(&A)';

  SCannotDragForm = '不能拖动窗体';
  SPutObjectError = '放置对象于一个未知的目标';
  SCardDLLNotLoaded = '不能装入 CARDS.DLL';
  SDuplicateCardId = '发现两次 CardId ';

  SDdeErr = '一个错误返回从 DDE  ($0%x)';
  SDdeConvErr = 'DDE 错误 - 不能确认的对话 ($0%x)';
  SDdeMemErr = '当 DDE 运行完毕后出现错误 内存溢出 ($0%x)';
  SDdeNoConnect = '不能与 DDE 会话联系';

  SFB = 'FB';
  SFG = 'FG';
  SBG = 'BG';
  SOldTShape = '不能装入一个太旧的 TShape 版本';
  SVMetafiles = '图元文件';
  SVEnhMetafiles = '增强的图元文件';
  SVIcons = '图标';
  SVBitmaps = '位图';
  SGridTooLarge = '表格太大';
  STooManyDeleted = '不允许有太多的行或列被删除';
  SIndexOutOfRange = '表格索引超出范围';
  SFixedColTooBig = '固定的列数目必须小于全部列的数目';
  SFixedRowTooBig = '固定的行数目必须小于全部行的数目';
  SInvalidStringGridOp = '表格不能删除或插入行';
  SParseError = '%s 在行号 %d';
  SIdentifierExpected = '期望的标志符';
  SStringExpected = '期望的字符串';
  SNumberExpected = '期望的数字';
  SCharExpected = '''''%s'''' 期望';
  SSymbolExpected = '期望 %s ';
  SInvalidNumber = '无效的数字值';
  SInvalidString = '无效的字符串常量';
  SInvalidProperty = '无效的属性值';
  SInvalidBinary = '无效的逻辑值';
  SOutlineIndexError = 'Outline 索引未发现';
  SOutlineExpandError = '必须有父类';
  SInvalidCurrentItem = '无效的值赋给当前项目';
  SMaskErr = '输入值无效';
  SMaskEditErr = '输入值无效.  用 ESC 键取消您的输入';
  SOutlineError = 'outline 有无效的索引';
  SOutlineBadLevel = '无效的level 容器';
  SOutlineSelection = '无效的选择';
  SOutlineFileLoad = '文件装入时出错';
  SOutlineLongLine = '行太长';
  SOutlineMaxLevels = '超出 outline 深度的最大值';

  SMsgDlgWarning = '警告';
  SMsgDlgError = '错误';
  SMsgDlgInformation = '信息';
  SMsgDlgConfirm = '确认';
  SMsgDlgYes = '是(&Y)';
  SMsgDlgNo = '否(&N)';
  SMsgDlgOK = '确认';
  SMsgDlgCancel = '取消';
  SMsgDlgHelp = '帮助(&H)';
  SMsgDlgHelpNone = '没有帮助关联';
  SMsgDlgHelpHelp = '帮助';
  SMsgDlgAbort = '中止(&A)';
  SMsgDlgRetry = '重试(&R)';
  SMsgDlgIgnore = '忽略(&I)';
  SMsgDlgAll = '全部(&A)';
  SMsgDlgNoToAll = '全部否(&o)';
  SMsgDlgYesToAll = '全部是(&A)';

  SmkcBkSp = 'BkSp';
  SmkcTab = 'Tab';
  SmkcEsc = 'Esc';
  SmkcEnter = 'Enter';
  SmkcSpace = 'Space';
  SmkcPgUp = 'PgUp';
  SmkcPgDn = 'PgDn';
  SmkcEnd = 'End';
  SmkcHome = 'Home';
  SmkcLeft = 'Left';
  SmkcUp = 'Up';
  SmkcRight = 'Right';
  SmkcDown = 'Down';
  SmkcIns = 'Ins';
  SmkcDel = 'Del';
  SmkcShift = 'Shift+';
  SmkcCtrl = 'Ctrl+';
  SmkcAlt = 'Alt+';

  srUnknown = '(未知的)';
  srNone = '(无)';
  SOutOfRange = '变量值在 %d 和 %d 之间';
  SCannotCreateName = '不能在一未知的控件中创建一默认的方法';

  SDateEncodeError = '无效的日期格式';
  STimeEncodeError = '无效的时间格式';
  SInvalidDate = '''''%s'''' 是一个无效的日期格式';
  SInvalidTime = '''''%s'''' 是一个无效的时间格式';
  SInvalidDateTime = '''''%s'''' 是一个无效的日期时间格式';
  SInvalidFileName = '无效的文件 - %s';
  SDefaultFilter = '全部文件 (*.*)|*.*';
  sAllFilter = '全部';
  SNoVolumeLabel = ': [ - 没有卷标 - ]';
  SInsertLineError = '不能插入一行';

  SConfirmCreateDir = '指定的目录不存在. 您想创建吗?';
  SSelectDirCap = '选择目录';
  SCannotCreateDir = '不能创建子目录';
  SDirNameCap = '目录名(&N):';
  SDrivesCap = '驱动器(&R):';
  SDirsCap = '目录(&D):';
  SFilesCap = '文件(&F): (*.*)';
  SNetworkCap = '网络(&T)...';

  SColorPrefix = '颜色';               //!! obsolete - delete in 5.0
  SColorTags = 'ABCDEFGHIJKLMNOP';      //!! obsolete - delete in 5.0

  SInvalidClipFmt = '无效的粘贴板格式';
  SIconToClipboard = '剪切板不支持图标文件';
  SCannotOpenClipboard = '不能打开剪切板';

  SDefault = '默认值';

  SInvalidMemoSize = '文本超出备注的容量';
  SCustomColors = '自定义颜色';
  SInvalidPrinterOp = '在所选择的打印上此操作不允许';
  SNoDefaultPrinter = '没有选择默认的打印机';

  SIniFileWriteError = '不能写入 %s';

  SBitsIndexError = '字节数超出范围';

  SUntitled = '(新文件)';

  SInvalidRegType = '''%s''是无效的数据类型';
  SRegCreateFailed = '创建主键 %s 时出错';
  SRegSetDataFailed = '定入数据时到''%s''时出出错';
  SRegGetDataFailed = '从''%s''读取数据时出错';

  SUnknownConversion = '未知的超文本文件转换(.%s)';
  SDuplicateMenus = '菜单 ''%s'' 已经被另外的窗体占用';

  SPictureLabel = '图片:';
  SPictureDesc = ' (%dx%d)';
  SPreviewLabel = '预览';

  SCannotOpenAVI = '不能打开 AVI';

  SNotOpenErr = '没有打开 MCI 设置';
  SMPOpenFilter = '全部文件 (*.*)|*.*|Wave 文件 (*.wav)|*.wav|Midi 文件 (*.mid)|*.mid|Windows 视频文件 (*.avi)|*.avi';
  SMCINil = '';
  SMCIAVIVideo = 'AVI视频';
  SMCICDAudio = 'CD音频';
  SMCIDAT = 'DAT';
  SMCIDigitalVideo = '数字视频';
  SMCIMMMovie = '电影';
  SMCIOther = '其他';
  SMCIOverlay = '覆盖';
  SMCIScanner = '扫描';
  SMCISequencer = '音序器';
  SMCIVCR = 'VCR';
  SMCIVideodisc = '电视唱片';
  SMCIWaveAudio = '声音音频';
  SMCIUnknownError = '未知的错误代码';

  SBoldItalicFont = '粗斜体';
  SBoldFont = '粗体';
  SItalicFont = '斜体';
  SRegularFont = '标准体';

  SPropertiesVerb = '属性';

  sWindowsSocketError = 'Windows socket error: %s (%d), on API ''%s''';
  sAsyncSocketError = '异步的 socket error %d';
  sNoAddress = '未指定详细的地址';
  sCannotListenOnOpen = '不能访问一个已经打开的 Socket';
  sCannotCreateSocket = '不能创建一新的 socket';
  sSocketAlreadyOpen = 'Socket 已经打开';
  sCantChangeWhileActive = '当 socket 被激活时不能改变值';
  sSocketMustBeBlocking = 'Socket 必须处于一模块化模式';
  sSocketIOError = '%s 错误 %d, %s';
  sSocketRead = '读';
  sSocketWrite = '写';

  SServiceFailed = '服务器失败 %s: %s';
  SExecute = '运行';
  SStart = '开始';
  SStop = '停止';
  SPause = '暂停';
  SContinue = '继续';
  SInterrogate = '询问';
  SShutdown = '关闭';
  SCustomError = '服务停止在特定的信息(%d): %s';
  SServiceInstallOK = '服务安装成功';
  SServiceInstallFailed = '服务 "%s" 安装失败,错误在: "%s"';
  SServiceUninstallOK = '服务卸载成功';
  SServiceUninstallFailed = '服务 "%s" 卸载失败,错误在: "%s"';

  SInvalidActionRegistration = '注册了无效的标准动作';
  SInvalidActionUnregistration = '禁止注册一个无效的标准动作';
  SInvalidActionEnumeration = '列举了一个无效的标准动作';
  SInvalidActionCreation = '创建了一个无效的标准动作';

  SDockedCtlNeedsName = '放置的控件必须有名称';
  SDockTreeRemoveError = '从放置的树中删除一控件时出错';
  SDockZoneNotFound = ' - 未发现可放置的地带';
  SDockZoneHasNoCtl = ' - 可放置的地带没有任何控件';

  SAllCommands = '所有的命令';

  SDuplicateItem = '列表不能有重复 ($0%x)';

  SDuplicatePropertyCategory = '所引用属性类 %s 已经存在';
  SUnknownPropertyCategory = '不存在属性类 (%s)';

  SActionCategoryName = 'Action';
  SActionCategoryDesc = '动作属性 和/或 事件';
  SDataCategoryName = 'Data';
  SDataCategoryDesc = '数据属性 和/或 事件';
  SDatabaseCategoryName = '数据库';
  SDatabaseCategoryDesc = '数据库 和 数据 属性 和/或 事件';
  SDragNDropCategoryName = 'Drag, Drop and Docking';
  SDragNDropCategoryDesc = 'Drag, Drop and Docking properties and/or events';
  SHelpCategoryName = '帮助和提示';
  SHelpCategoryDesc = '帮助和提示的属性或过程';
  SLayoutCategoryName = '排版';
  SLayoutCategoryDesc = '排版的属性或过程';
  SLegacyCategoryName = '继承';
  SLegacyCategoryDesc = '继承的属性或过程';
  SLinkageCategoryName = '链接';
  SLinkageCategoryDesc = '链接的属性或过程';
  SLocaleCategoryName = '本地';
  SLocaleCategoryDesc = '本地化的属性或过程';
  SLocalizableCategoryName = '可本地化';
  SLocalizableCategoryDesc = '可本地化的属性或过程';
  SMiscellaneousCategoryName = '混合化';
  SMiscellaneousCategoryDesc = '混合化的属性或过程';
  SVisualCategoryName = '可视化';
  SVisualCategoryDesc = '可视化的属性或过程';
  SInputCategoryName = '输入';
  SInputCategoryDesc = '可输入的属性或过程';

  SInvalidMask = '''%s'' is an invalid mask at (%d)';
  SInvalidFilter = 'Property filters may only be name, class or type based (%d:%d)';
  SInvalidCategory = 'Categories must define their own name and description';

  sOperationNotAllowed = 'Operation not allowed while dispatching application events';

implementation

end.
