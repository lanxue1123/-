import { StoryNode } from '../model/StoryTypes';

export const GAME_TITLE: string = '亿万负翁';
export const SAVE_VERSION: number = 1;

export const STORY_NODES: StoryNode[] = [
  {
    id: 'start',
    chapter: '第一章 · 这一个亿不太对劲',
    title: '深夜到账的“遗产”',
    image: 'cover',
    texts: [
      '晚上十一点，你正准备为期末作业献祭睡眠，手机突然弹出来一条金光闪闪的通知。',
      '【查尔斯遗产管理中心】您的远方叔父查尔斯·金为您留下现金遗产100,000,000元。请在24小时内点击链接完成继承，逾期将由“神秘亲属团”瓜分。',
      '你盯着那一串零，数了三遍，确认自己的生活费余额还是四位数以下。',
      '通知下面还配了个歪歪扭扭的皇冠表情。它很像诈骗，但它叫你“继承人”哎。'
    ],
    choices: [
      {
        id: 'start_link',
        text: '点进去看看，万一呢？',
        next: 'phish_form',
        effect: { risk: 18, guard: -4 }
      },
      {
        id: 'start_friend',
        text: '截图发给闺蜜林晓雨',
        next: 'friend_warn',
        effect: { evidence: 1, guard: 10, trust: 8 }
      },
      {
        id: 'start_delete',
        text: '删除短信，贫穷使我理智',
        next: 'ignore_start',
        effect: { guard: 6 }
      },
      {
        id: 'start_ng_remember',
        text: '【二周目】这套开场我上周刚经历过',
        next: 'ng_questions',
        requiredLoop: 2,
        hiddenUntilMet: true,
        effect: { guard: 18, evidence: 2, trust: 5 }
      }
    ]
  },
  {
    id: 'ignore_start',
    chapter: '第一章 · 这一个亿不太对劲',
    title: '霸总管家来电',
    image: 'lawyer',
    texts: [
      '你删掉短信，以为骗子会去寻找下一个“天选冤种”。',
      '第二天，一个自称顾夜城的男人打来电话。背景音里有整齐的键盘声，他的声音低沉得像把台词本贴在话筒上。',
      '“女人，你成功引起了遗产系统的注意。”',
      '你沉默两秒：“你先别女人女人的，我怕我室友以为我在看土味短剧。”',
      '顾夜城无视你的吐槽，熟练地报出你叔父的名字、老家地址和你最近的选课信息，然后说继承名额下午五点锁定。'
    ],
    choices: [
      {
        id: 'ignore_accept',
        text: '听听他还能演多久',
        next: 'lawyer_offer',
        effect: { risk: 12 }
      },
      {
        id: 'ignore_police',
        text: '挂断并咨询96110',
        next: 'police_report',
        effect: { guard: 12, evidence: 1 }
      }
    ]
  },
  {
    id: 'phish_form',
    chapter: '第一章 · 这一个亿不太对劲',
    title: '皇冠、徽章和输入框',
    image: 'lawyer',
    texts: [
      '链接打开后，页面金碧辉煌，皇冠动画卡得像十年前的网页小游戏。',
      '“遗产核验系统”要求你填写身份证号、银行卡号、预留手机号和短信验证码，理由是确认你不是冒领巨额遗产的小猫咪。',
      '页面还弹出倒计时：00:59、00:58、00:57……你严重怀疑它每次刷新都会重新从一分钟开始。',
      '手机很快收到一条验证码。页面提示：输入后立即解锁一个亿。'
    ],
    choices: [
      {
        id: 'phish_fill_code',
        text: '把验证码填进去',
        next: 'code_stolen',
        effect: { risk: 35, guard: -12 }
      },
      {
        id: 'phish_check_domain',
        text: '先看网址和备案信息',
        next: 'domain_check',
        effect: { guard: 12, evidence: 1 }
      },
      {
        id: 'phish_exit',
        text: '关闭页面并呼叫晓雨',
        next: 'friend_warn',
        effect: { guard: 8, evidence: 1 }
      }
    ]
  },
  {
    id: 'code_stolen',
    chapter: '结局 · 第一笔学费',
    title: '验证码不是遗产密码',
    image: 'shield',
    texts: [
      '验证码输入后，一个亿没有出现，银行扣款通知先出现了。',
      '页面还在转圈：“正在核验继承人身份……”',
      '你盯着余额从8000变成三位数，突然明白：刚才的验证码不是领取密码，而是转账授权。',
      '顾夜城的电话变成空号，皇冠页面也无法打开。你的第一笔“遗产税”，是自己的生活费。',
      '【搞笑结局：继承人体验卡限时结束】'
    ],
    ending: {
      id: 'ending_fee',
      title: '继承人体验卡限时结束',
      tone: 'bad',
      summary: '你在仿冒页面填写银行卡信息和短信验证码，被转走了账户资金。所谓遗产核验，本质是盗取支付授权。',
      lesson: '短信验证码等于支付授权。任何“遗产客服”“资金监管”都无权索要验证码；发现异常要立刻联系银行冻结账户并报警。'
    }
  },
  {
    id: 'domain_check',
    chapter: '第一章 · 这一个亿不太对劲',
    title: '域名里的拼音破绽',
    texts: [
      '你把网址放大，发现域名里塞着“yichan-hecha-666”和一串无意义数字，备案信息也查不到。',
      '所谓银行密码输入框，连银行官方安全控件都没有，甚至把“银行卡号”写成了“银航卡号”。',
      '你截图发给林晓雨。她秒回三个问号和一句：“别动，我来。”'
    ],
    choices: [
      {
        id: 'domain_to_friend',
        text: '等晓雨在线破案',
        next: 'friend_warn',
        effect: { evidence: 1, guard: 8 }
      }
    ]
  },
  {
    id: 'friend_warn',
    chapter: '第一章 · 这一个亿不太对劲',
    title: '闺蜜反诈小课堂',
    image: 'friend',
    texts: [
      '林晓雨的电话打进来，背景里还有她敲键盘的声音。',
      '“金岚同学，正常遗产继承不会让你点短信链接交公证费，更不会用倒计时逼你。骗子这是把‘巨额遗产’和‘马上失去’缝在一起，专门攻击你的情绪。”',
      '她给你发来官方公证处电话查询页面和96110提示，还补了一句：“你可以想钱，但不能把验证码也想出去。”',
      '就在这时，顾夜城又打来电话，语气从霸总切换成了“财务王老师”。'
    ],
    choices: [
      {
        id: 'friend_verify',
        text: '和晓雨一起联系官方渠道核实',
        next: 'verify_official',
        effect: { guard: 14, evidence: 2, trust: 8 }
      },
      {
        id: 'friend_still_lawyer',
        text: '可他说今天截止，我再问最后一句',
        next: 'lawyer_offer',
        effect: { risk: 10 }
      }
    ]
  },
  {
    id: 'verify_official',
    chapter: '第一章 · 这一个亿不太对劲',
    title: '官方答复：没有这个遗产',
    texts: [
      '公证处工作人员查询后答复：没有以你为继承人的待办公证，也不存在“先向个人账户转账验资”的流程。',
      '对方还提醒：逝者信息可能在殡葬、房产、债务等环节被非法收集，骗子能说出家庭细节，不代表遗产是真的。',
      '你刚挂电话，顾夜城的消息又弹出来：“女人，你在查我？”',
      '你差点被他气笑。'
    ],
    choices: [
      {
        id: 'verify_report',
        text: '保留证据并咨询96110',
        next: 'police_report',
        effect: { evidence: 2, guard: 10 }
      },
      {
        id: 'verify_listen',
        text: '看看他下一步怎么编',
        next: 'lawyer_offer',
        effect: { risk: 8, evidence: 1 }
      }
    ]
  },
  {
    id: 'lawyer_offer',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '八千元“公证验资款”',
    image: 'lawyer',
    texts: [
      '顾夜城发来一份PDF，印章红得像贴纸，标题写着“遗产继承核查通知书（加急版）”。',
      '“先交八千元公证验资款，半小时内连同一个亿一起退回。这是为了证明你的账户能接收大额资金。”',
      '收款账户是一个个人账户，头像还是一只招财猫。',
      '见你不说话，他发来一段语音：“今天不完成，名额就转给你二舅家的表哥。”',
      '这句话精准击中了你对亲戚争产剧的童年记忆。'
    ],
    choices: [
      {
        id: 'lawyer_pay',
        text: '转八千元，赌他半小时退款',
        next: 'fee_paid',
        effect: { money: -8000, risk: 30, guard: -10 }
      },
      {
        id: 'lawyer_negotiate',
        text: '说自己没钱，问有没有“学生优惠通道”',
        next: 'fee_negotiate',
        effect: { risk: 12 }
      },
      {
        id: 'lawyer_docs',
        text: '要求对公账户、正式合同和执业信息',
        next: 'request_docs',
        effect: { guard: 12, evidence: 2 }
      },
      {
        id: 'lawyer_police',
        text: '带着聊天记录咨询96110',
        next: 'police_report',
        effect: { guard: 14, evidence: 1 }
      }
    ]
  },
  {
    id: 'fee_paid',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '第二笔费用叫“意外所得税”',
    texts: [
      '八千元转过去后，退款没有来，“财务人员”反而发来新通知：因你首次接收巨额遗产，需缴纳五万元税费和反洗钱保证金。',
      '通知最后还写着：“这是最后一笔。”',
      '你问他上一笔为什么也是这么说的。对方回复了一个微笑表情，然后推荐你下载“盛盈通”贷款APP。',
      '“遗产到账自动结清，学生也能秒批。”'
    ],
    choices: [
      {
        id: 'fee_loan_app',
        text: '按指引下载APP',
        next: 'app_install',
        effect: { risk: 28 }
      },
      {
        id: 'fee_report',
        text: '停止转账并报警',
        next: 'police_report',
        effect: { evidence: 2, guard: 10 }
      }
    ]
  },
  {
    id: 'fee_negotiate',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '“监管版”安装包',
    texts: [
      '顾夜城沉默了一会儿，似乎没想到你真的在砍价。',
      '“学生手头紧可以理解。我们有资金监管平台，先做额度认证，公证费从遗产里代扣。”',
      '他发来一个手机应用商店搜不到的安装包：“盛盈通监管版.apk”。',
      '文件名后面还跟着三个感叹号，看起来一点也不官方，甚至有点着急。'
    ],
    choices: [
      {
        id: 'negotiate_install',
        text: '安装看看',
        next: 'app_install',
        effect: { risk: 22 }
      },
      {
        id: 'negotiate_friend',
        text: '把安装包发给晓雨',
        next: 'friend_app',
        effect: { evidence: 1, guard: 8 }
      }
    ]
  },
  {
    id: 'request_docs',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '查无此律师',
    texts: [
      '你要求对方提供律师执业信息、公证处对公账户和正式合同。',
      '顾夜城发来的图片模糊得像用座机拍的，编号查询不到；合同里写着“最终解释权归平台所有”“争议由平台指定仲裁机构处理”。',
      '他很快失去霸总耐心：“所有客户都走这个流程，你不配合就视为放弃。”',
      '紧接着，他又发来“盛盈通”链接，说完成资金监管认证才能证明你不是恶意放弃一个亿。'
    ],
    choices: [
      {
        id: 'docs_install',
        text: '继续认证',
        next: 'app_install',
        effect: { risk: 18 }
      },
      {
        id: 'docs_friend',
        text: '把合同交给晓雨',
        next: 'friend_app',
        effect: { evidence: 2, trust: 6 }
      },
      {
        id: 'docs_police',
        text: '向96110和平台举报',
        next: 'police_report',
        effect: { evidence: 2, guard: 10 }
      }
    ]
  },
  {
    id: 'app_install',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '未知来源风险提示',
    texts: [
      '手机弹出警告：该应用来自未知来源，可能读取短信、通讯录并诱导支付。',
      '顾夜城在语音里说：“这是内部版本，应用商店不懂我们的业务。”',
      '你心想：应用商店可能不是不懂，是不敢让它上架。',
      'APP打开后，金色盾牌图标闪得像廉价页游，第一步就是实名、刷脸和授权全部权限。'
    ],
    choices: [
      {
        id: 'install_open',
        text: '同意权限并继续',
        next: 'app_eula',
        effect: { risk: 20, guard: -6 }
      },
      {
        id: 'install_friend',
        text: '先问晓雨',
        next: 'friend_app',
        effect: { evidence: 1, guard: 6 }
      },
      {
        id: 'install_cancel',
        text: '取消安装并拉黑',
        next: 'pause_hub',
        effect: { guard: 8 }
      }
    ]
  },
  {
    id: 'friend_app',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '权限列表比剧本还长',
    image: 'friend',
    texts: [
      '晓雨看到安装包后，直接打来了视频电话。',
      '“正规金融应用不会通过个人发APK，更不会一上来就要短信、通讯录、麦克风、屏幕共享和无障碍权限。它要验证码，是为了替你‘主动’转账和贷款。”',
      '她让你立刻断开屏幕共享，保留安装包和聊天记录。',
      '顾夜城还在语音里倒数：“十、九、八……”你怀疑他下一句就要喊“上链接”。'
    ],
    choices: [
      {
        id: 'friend_app_continue',
        text: '“就认证一下，应该不会真扣钱”',
        next: 'app_eula',
        effect: { risk: 16, guard: -6 }
      },
      {
        id: 'friend_app_report',
        text: '听晓雨的，保留证据报警',
        next: 'police_report',
        effect: { evidence: 3, guard: 12, trust: 8 }
      }
    ]
  },
  {
    id: 'app_eula',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '默认打勾的用户协议',
    texts: [
      '注册页底部有一行小灰字：《用户服务协议》《个人信息授权书》《委托扣款协议》《征信查询授权书》。',
      '勾选框已经提前打勾，仿佛它比你更懂你同意了什么。',
      '顾夜城催促：“快点刷脸，额度马上锁定。”',
      '你看着几十页协议，想起自己平时连外卖会员协议都不读。但这一次，协议标题里出现了“扣款”和“贷款”。'
    ],
    choices: [
      {
        id: 'eula_sign_fast',
        text: '不看了，直接同意并刷脸',
        next: 'app_signed',
        effect: { risk: 32, guard: -14 }
      },
      {
        id: 'eula_read',
        text: '先搜索“扣款”“贷款”“通讯录”',
        next: 'eula_read_detail',
        effect: { guard: 10 }
      },
      {
        id: 'eula_refuse',
        text: '取消勾选并卸载',
        next: 'app_refuse',
        effect: { guard: 8 }
      }
    ]
  },
  {
    id: 'eula_read_detail',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '灰色小字在背刺你',
    texts: [
      '你把协议拉到底，又用关键词搜索。几行字瞬间让你清醒。',
      '协议写明：平台可以查询征信、开立电子账户、发放贷款，并从绑定银行卡自动扣划欠款；还可以读取短信、通话记录、通讯录和设备信息。',
      '另有一条写着：用户已充分阅读并理解全部条款。你很想告诉它：不，我没有，是你默认替我理解的。',
      '所谓“遗产监管认证”，很可能是贷款、自动扣款和信息授权的组合大礼包。'
    ],
    choices: [
      {
        id: 'read_sign_anyway',
        text: '也许只是格式条款，继续刷脸',
        next: 'app_signed',
        effect: { risk: 24, guard: -8 }
      },
      {
        id: 'read_evidence_report',
        text: '录屏保存协议并报警',
        next: 'police_report',
        effect: { evidence: 4, guard: 14 }
      }
    ]
  },
  {
    id: 'app_signed',
    chapter: '结局 · 协议里的打工合同',
    title: '刷脸之后，贷款到账又飞走',
    image: 'shield',
    texts: [
      '人脸识别成功的瞬间，APP弹出“借款成功”。五万元刚进入你的银行卡，又以“验资冻结”“安全账户对接”的名义被转走。',
      '你想解绑银行卡，系统提示存在未结清贷款和连续扣款授权；想找客服，对方只会重复“请完成下一笔验证”。',
      '顾夜城的头像灰了下去。你没拿到一个亿，却拿到了一份“负债体验卡”。',
      '更麻烦的是，对方还有你的通讯录和人脸视频，可能继续冒充你联系同学。',
      '【搞笑但真实的结局：你没签遗产，签了贷款授权】'
    ],
    ending: {
      id: 'ending_loan',
      title: '协议里的“终身打工”',
      tone: 'bad',
      summary: '你未阅读协议便授权刷脸、自动扣款和贷款查询，被诱导贷款并转账，导致资金损失和债务风险。',
      lesson: '陌生APP中的人脸识别可能是借款确认，自动扣款和征信授权不能随便开。发现被贷款后，应立即报警、联系金融机构异议申诉并冻结银行卡。'
    }
  },
  {
    id: 'app_refuse',
    chapter: '第二章 · 没读的协议和消失的钱',
    title: '“你已经违约了！”',
    texts: [
      '你取消授权并开始卸载。顾夜城的声音瞬间从低音炮变成高音喇叭。',
      '“你已经提交身份信息，现在退出属于恶意放弃继承，违约金会从你账户、你担保人、你未来的奖学金里扣除！”',
      '他甚至报出你的学校和宿舍区域。虽然你知道这是信息泄露后的恐吓，但手还是有点凉。',
      '晓雨在电话那头说：“别慌，正规违约要走合同和法院，不是靠语音倒数。保留录音。”'
    ],
    choices: [
      {
        id: 'refuse_block',
        text: '拉黑并暂时不处理',
        next: 'pause_hub',
        effect: { guard: 6, risk: 6 }
      },
      {
        id: 'refuse_police',
        text: '保留威胁录音并报警',
        next: 'police_report',
        effect: { evidence: 3, guard: 10 }
      }
    ]
  },
  {
    id: 'pause_hub',
    chapter: '第三章 · 熟人福利局',
    title: '骗子换了个皮肤',
    texts: [
      '几天后，顾夜城的电话少了。你刚觉得生活恢复平静，班级群和私信又热闹起来。',
      '主播K哥发来“粉丝回馈”：只要共享屏幕参与抽奖，就能获得双倍返利；学长陈砚则在推广“内部投资群”，说小额充值已经有人提现。',
      '晓雨总结：“遗产剧本没攻下你，他们可能换了直播剧本、理财剧本和熟人剧本。”',
      '你看着两条消息，决定先处理哪一个。'
    ],
    choices: [
      {
        id: 'pause_stream',
        text: '看看K哥的粉丝福利',
        next: 'stream_offer',
        effect: { risk: 10 }
      },
      {
        id: 'pause_invest',
        text: '了解学长的投资群',
        next: 'senior_offer',
        effect: { risk: 10 }
      },
      {
        id: 'pause_report',
        text: '先整理证据报警',
        next: 'police_report',
        effect: { evidence: 2, guard: 8 }
      },
      {
        id: 'pause_block_ending',
        text: '全部已读不回',
        next: 'ending_block',
        effect: { guard: 6 }
      }
    ]
  },
  {
    id: 'stream_offer',
    chapter: '第三章 · 熟人福利局',
    title: '家人们，屏幕共享走一波',
    texts: [
      'K哥的头像金光闪闪，朋友圈全是“中奖截图”。他发来语音：“家人，你是本轮幸运锦鲤，只需共享屏幕并输入验证码，奖金马上到账。”',
      '他还说共享屏幕是为了“指导你操作”，不会看你的短信和密码。',
      '你想起晓雨说过，屏幕共享时，验证码、密码和人脸操作都可能被对方看到。',
      'K哥开始倒数：“名额只剩最后一个，三、二……”'
    ],
    choices: [
      {
        id: 'stream_share',
        text: '开启屏幕共享并输入验证码',
        next: 'ending_stream',
        effect: { risk: 32, money: -3000, guard: -12 }
      },
      {
        id: 'stream_friend',
        text: '把情况告诉晓雨',
        next: 'friend_stream',
        effect: { evidence: 1, guard: 10 }
      },
      {
        id: 'stream_report',
        text: '举报账号并报警',
        next: 'police_report',
        effect: { evidence: 2, guard: 8 }
      }
    ]
  },
  {
    id: 'friend_stream',
    chapter: '第三章 · 熟人福利局',
    title: '锦鲤不会要验证码',
    image: 'friend',
    texts: [
      '晓雨听完直接说：“他不是要给你发奖金，他是要看着你把钱转出去。”',
      '她让你用另一个手机录下对方要求共享屏幕和索取验证码的过程，然后举报拉黑。',
      'K哥发现你迟迟不操作，立刻改口说你违反活动规则，要把你列入“失信粉丝名单”。',
      '你回了一句：“那你把我移出中奖名单吧，谢谢。”'
    ],
    choices: [
      {
        id: 'friend_stream_report',
        text: '保留记录并咨询96110',
        next: 'police_report',
        effect: { evidence: 3, guard: 12, trust: 6 }
      },
      {
        id: 'friend_stream_continue',
        text: '万一活动是真的呢？继续共享',
        next: 'ending_stream',
        effect: { risk: 28, money: -3000 }
      }
    ]
  },
  {
    id: 'ending_stream',
    chapter: '结局 · 榜一大冤种',
    title: '奖金没到，存款先没',
    image: 'shield',
    texts: [
      '屏幕共享开始后，对方“指导”你打开银行APP、输入验证码并完成人脸验证。',
      '你以为是在领取奖金，实际上每一步都在被对方实时观察和诱导确认。',
      '三千元被转走后，K哥的直播间消失，所谓中奖截图也无法打开。',
      '【搞笑结局：你没成为榜一大哥，成了榜一大冤种】'
    ],
    ending: {
      id: 'ending_stream',
      title: '榜一大冤种',
      tone: 'bad',
      summary: '你在屏幕共享中暴露验证码和支付操作，被骗子诱导转账。所谓粉丝福利和中奖返利只是引流话术。',
      lesson: '不要与陌生人共享银行、支付和验证码页面；官方抽奖不会要求屏幕共享、转账验资或提供短信验证码。'
    }
  },
  {
    id: 'senior_offer',
    chapter: '第三章 · 熟人福利局',
    title: '学长的内部理财群',
    texts: [
      '学长陈砚发来一张收益截图，说自己在做“数字资产套利”，有导师带单，小额可以先体验。',
      '群里所有人都在刷“提现到账”“感谢导师”，整齐得像提前排练过。',
      '陈砚说：“先充五百，亏了算我的。”',
      '你后来才知道，“亏了算我的”通常只是一句不需要写进合同的气氛组台词。'
    ],
    choices: [
      {
        id: 'senior_group',
        text: '进群充五百试试',
        next: 'group_hype',
        effect: { money: -500, risk: 18 }
      },
      {
        id: 'senior_friend',
        text: '发给晓雨分析',
        next: 'friend_invest',
        effect: { evidence: 1, guard: 10 }
      },
      {
        id: 'senior_refuse',
        text: '拒绝并提醒同学',
        next: 'ending_block',
        effect: { guard: 8, trust: 4 }
      }
    ]
  },
  {
    id: 'friend_invest',
    chapter: '第三章 · 熟人福利局',
    title: '返利是鱼饵，不是收益',
    image: 'friend',
    texts: [
      '晓雨看完群聊截图后说：“小额返利、导师带单、群友晒单、提现前缴税，这是虚假投资诈骗的经典套餐。”',
      '她还提醒，陈砚可能是受害者，也可能账号被盗，先不要替他担保或拉同学进群。',
      '陈砚又发来消息：“名额只剩最后一个。”你怀疑所有骗子共用一个倒计时批发链接。'
    ],
    choices: [
      {
        id: 'friend_invest_listen',
        text: '不投，并和晓雨提醒陈砚核实',
        next: 'police_report',
        effect: { evidence: 2, guard: 12, trust: 8 }
      },
      {
        id: 'friend_invest_continue',
        text: '就投五百，能提现就撤',
        next: 'group_hype',
        effect: { money: -500, risk: 16 }
      }
    ]
  },
  {
    id: 'group_hype',
    chapter: '第三章 · 熟人福利局',
    title: '账户里的数字魔术',
    texts: [
      '五百元充值后，账户显示五百六十八元，而且真的能提现。你甚至收到了银行到账通知。',
      '群友立刻开始刷屏：“新人福利真实有效！”导师宣布你获得“万元专属仓位”。',
      '陈砚私信你：“我昨天提了三千，机会难得，没钱可以用合作信用额度。”',
      '屏幕上的盈利数字不断跳动，但在真正提现前，它只是后台可以随便修改的字符串。'
    ],
    choices: [
      {
        id: 'group_small',
        text: '再投两千元',
        next: 'invest_small',
        effect: { money: -2000, risk: 22 }
      },
      {
        id: 'group_big_loan',
        text: '开通信用额度投一万元',
        next: 'invest_big',
        effect: { money: -10000, risk: 34 }
      },
      {
        id: 'group_report',
        text: '停止投入并报警',
        next: 'police_report',
        effect: { evidence: 3, guard: 12 }
      }
    ]
  },
  {
    id: 'invest_small',
    chapter: '第三章 · 熟人福利局',
    title: '提现前的“解冻金”',
    texts: [
      '两千元投入后，账户显示三千二。你点击提现，页面提示银行卡异常，需要缴纳五千元解冻金。',
      '客服说这是“银监会要求”，但通知格式粗糙得连机构名称都写错了。',
      '你终于确认：之前的小额返利只是为了让你相信后面的大额陷阱。'
    ],
    choices: [
      {
        id: 'small_pay_margin',
        text: '交解冻金拿回本金',
        next: 'invest_trap',
        effect: { money: -5000, risk: 28 }
      },
      {
        id: 'small_report',
        text: '立即报警',
        next: 'police_report',
        effect: { evidence: 3, guard: 12 }
      }
    ]
  },
  {
    id: 'invest_big',
    chapter: '第三章 · 熟人福利局',
    title: '盈利没提现，贷款先到账',
    texts: [
      '一万元额度投入后，平台显示盈利三千。可提现时，税费、保证金、刷流水费一个接一个弹出。',
      '你没有拿到收益，反而多了一笔贷款记录。陈砚的账号不再回复，群聊也被禁言。',
      '客服仍机械地重复：“完成最后一笔验证即可提现。”这句话通常意味着还有下一笔。'
    ],
    choices: [
      {
        id: 'big_pay_margin',
        text: '借钱缴纳保证金',
        next: 'invest_trap',
        effect: { money: -8000, risk: 32 }
      },
      {
        id: 'big_report',
        text: '报警并申诉贷款',
        next: 'police_report',
        effect: { evidence: 4, guard: 12 }
      }
    ]
  },
  {
    id: 'invest_trap',
    chapter: '结局 · 韭菜成精',
    title: '最后一笔永远是下一笔',
    image: 'shield',
    texts: [
      '解冻金、税费、保证金、流水费……每交一笔，系统都会解锁一个新的收费名目。',
      '最终你被移出群聊，APP无法登录，“导师”和学长账号一起消失。',
      '如果第一笔异常时就停止转账并报警，资金还有紧急止付的机会；继续充钱回本，只会让损失扩大。',
      '【结局：韭菜没有觉醒，但你可以止损】'
    ],
    ending: {
      id: 'ending_margin',
      title: '韭菜成精失败',
      tone: 'bad',
      summary: '你被小额返利和虚假盈利诱导，不断缴纳保证金，最终无法提现并被拉黑。',
      lesson: '要求先缴税、解冻金、保证金才能提现的投资平台都是诈骗。不要为了回本继续转账，应立即报警并联系支付机构。'
    }
  },
  {
    id: 'police_report',
    chapter: '终章 · 96110来电',
    title: '把剧本交给警察',
    image: 'shield',
    texts: [
      '你拨通96110，按照民警指引整理聊天记录、转账凭证、APP安装包、协议截图、对方账户和屏幕共享记录。',
      '民警说，紧急止付越早越好；即使钱不能全部追回，完整证据也能帮助串并案件。',
      '电话那头问：“是否还有索取验证码、诱导贷款、屏幕共享或要求继续转账的记录？”',
      '你看着文件夹里越来越多的截图，第一次觉得自己不是在回忆社死，而是在整理证据链。'
    ],
    choices: [
      {
        id: 'report_submit',
        text: '提交证据并配合笔录',
        next: 'rule:reportResult',
        effect: { guard: 10, evidence: 1 }
      },
      {
        id: 'report_later',
        text: '先不报警，再自己联系对方',
        next: 'ending_block',
        effect: { risk: 12, guard: -6 }
      }
    ]
  },
  {
    id: 'ending_block',
    chapter: '结局 · 已读不回',
    title: '拉黑但没完全安全',
    texts: [
      '你删掉聊天框，以为一切结束。可陌生电话仍会打来，对方能说出你的借款信息和学校名称。',
      '你没有检查APP授权、自动扣款和征信记录，也没有保留转账证据。',
      '生活表面恢复平静，但风险还藏在手机权限里。',
      '【普通结局：拉黑只是第一步】'
    ],
    ending: {
      id: 'ending_block',
      title: '拉黑但没完全安全',
      tone: 'neutral',
      summary: '你停止联系骗子，但没有报警、固定证据或检查账户授权，个人信息和支付风险仍可能存在。',
      lesson: '拉黑后还要保留证据、报警、冻结账户、检查自动扣款和陌生APP权限，必要时查询征信异常。'
    }
  },
  {
    id: 'ending_neutral',
    chapter: '结局 · 迟到的止损',
    title: '笔录、回执和新习惯',
    image: 'shield',
    texts: [
      '因为部分证据不够完整，资金追踪需要时间。民警仍为你做了笔录，并指导你关闭自动扣款、申诉异常贷款、安装反诈应用。',
      '你可能无法立刻追回全部损失，但至少没有再转第二笔、第三笔。',
      '晓雨递给你一杯奶茶：“被骗不代表你笨，骗子本来就会利用紧急、贪婪、恐惧和熟人信任。”',
      '【普通结局：迟到的止损】'
    ],
    ending: {
      id: 'ending_neutral',
      title: '迟到的止损',
      tone: 'neutral',
      summary: '你在损失后报警并完成账户风险排查，但证据有限，资金追回存在不确定性。',
      lesson: '报警时尽量提供对方账号、转账时间、聊天记录、APP和合同。越早报警，紧急止付和冻结的可能性越高。'
    }
  },
  {
    id: 'ending_good',
    chapter: '结局 · 反诈显眼包',
    title: '证据链反杀',
    image: 'shield',
    texts: [
      '完整的聊天记录、转账凭证、协议录屏和APP安装包帮助民警快速梳理资金链路，部分资金被紧急冻结。',
      '你把经历做成匿名避坑清单发到班级群。陈砚看到后联系你，说自己的账号确实被盗，幸好你没有拉更多同学进群。',
      '96110再次提醒：不要相信“付费帮追回损失”的黑客或维权大师，那可能是第二轮诈骗。',
      '【好结局：你成了校园反诈显眼包】'
    ],
    ending: {
      id: 'ending_good',
      title: '校园反诈显眼包',
      tone: 'good',
      summary: '你及时报警并提交完整证据，协助冻结账户、关闭贷款授权，还提醒了身边同学。',
      lesson: '完整证据链和及时报警是止损关键。任何声称付费即可追回资金的人，都可能是新的诈骗。'
    }
  },
  {
    id: 'ending_late',
    chapter: '结局 · 冤种进阶版',
    title: '如果能早一点停下',
    image: 'shield',
    texts: [
      '由于在验证码、屏幕共享、贷款授权和多次转账后才报警，大部分资金已被转移拆分，追回需要更长时间。',
      '民警没有嘲笑你，只是递来受理回执，并提醒你警惕“黑客追回”“律师代理维权”等二次骗局。',
      '你把每一步写进备忘录：陌生链接不点、验证码不给、屏幕不共享、协议先看、转账前核实。',
      '【警示结局：学费很贵，但还能毕业】'
    ],
    ending: {
      id: 'ending_late',
      title: '冤种进阶版',
      tone: 'bad',
      summary: '你在多轮诱导中持续配合，导致损失扩大，后续仍需处理报警、贷款异议和账户安全问题。',
      lesson: '验证码、人脸识别、屏幕共享、自动扣款和继续转账是高危关口。发现异常应立即停止并联系官方渠道。'
    }
  },
  {
    id: 'ng_questions',
    chapter: '二周目 · 骗子怎么又是你',
    title: '这一次，你掏出了小本本',
    image: 'cover',
    texts: [
      '短信亮起的瞬间，你没有点链接，也没有删除，而是熟练截图、记录时间和号码。',
      '你甚至有点想笑：顾夜城的台词还没发过来，你已经能猜出他下一句要喊“女人”。',
      '晓雨收到消息后回复：“可以啊，二周目玩家已经形成肌肉记忆了。”',
      '这一次，你决定顺着线索看看：所谓遗产，到底是怎么被包装出来的。'
    ],
    choices: [
      {
        id: 'ng_verify',
        text: '联系官方渠道、银行和96110，同时固定证据',
        next: 'truth_verify',
        effect: { evidence: 3, guard: 18, trust: 8 }
      }
    ]
  },
  {
    id: 'truth_verify',
    chapter: '二周目 · 真实的信息来源',
    title: '老家铁盒和反诈便签',
    texts: [
      '官方核查仍然显示没有一个亿。但这一次，你和家里人聊起了那位远方叔父。',
      '母亲从老家翻出一个旧铁盒，里面没有巨额存单，只有旧照片、少量存折和一张叔父留下的便签。',
      '便签上写着：如果有人以遗产、销户、退费为名催你转账，先打官方电话，别信主动找上门的“工作人员”。',
      '家人说，叔父去世后，葬礼、房产和债务相关信息曾被多个机构接触，骗子可能正是从非法渠道买到了这些资料。'
    ],
    choices: [
      {
        id: 'truth_link',
        text: '把遗产管家、贷款APP、直播福利和投资群串成时间线',
        next: 'truth_evidence',
        effect: { evidence: 2, guard: 10 }
      }
    ]
  },
  {
    id: 'truth_evidence',
    chapter: '二周目 · 收网之前',
    title: '同一套话术模板',
    image: 'lawyer',
    texts: [
      '你和晓雨发现，顾夜城的合同模板、盛盈通APP的收款商户、K哥的返利群，以及投资平台客服，使用了相似的话术编号和收款通道。',
      '他们可能不是同一个“霸总”，而是一条非法获取个人信息、冒充法务、诱导贷款、直播引流和虚假投资的诈骗链条。',
      '你整理出流程图：信息泄露 → 情绪诱导 → 小额收费 → 贷款APP → 投资/直播返利 → 二次维权诈骗。',
      '96110民警告诉你，这些材料可以并入正在侦办的案件。'
    ],
    choices: [
      {
        id: 'truth_submit',
        text: '提交完整证据链，协助串并案件',
        next: 'police_report',
        requiredEvidence: 5,
        lockedText: '需要至少5项证据',
        effect: { evidence: 2, guard: 12, addFlags: ['truth_ready'] }
      }
    ]
  },
  {
    id: 'ending_truth',
    chapter: '真结局 · 亿万负翁逆袭',
    title: '真正的遗产是反诈意识',
    image: 'shield',
    texts: [
      '一段时间后，警方通报打掉一个冒充遗产继承、诱导贷款并进行虚假投资的诈骗团伙。你的截图、协议和资金记录帮助警方锁定了话术组和收款账户。',
      '部分冻结资金按程序返还。金额远不及一个亿，但足够处理被诱导的贷款，也让更多同学在转账前停下。',
      '你和晓雨、班长一起排了个搞笑短剧：《霸总、主播和我的验证码》。顾夜城的台词被全班模仿，但再也没人照着转账。',
      '二周目真结局：你没有成为亿万富翁，却成了自己钱包的保安。'
    ],
    ending: {
      id: 'ending_truth',
      title: '亿万负翁逆袭成反诈显眼包',
      tone: 'true',
      summary: '你在二周目中提前固定证据，发现个人信息泄露和多类骗局之间的关联，协助警方打击诈骗链条。',
      lesson: '反诈不是嘲笑受害者贪心，而是识别被设计的流程。核实官方渠道、保护验证码和人脸信息、谨慎授权贷款与屏幕共享、及时报警留证，才能真正打断骗局。'
    }
  }
];
