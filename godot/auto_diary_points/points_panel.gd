extends VBoxContainer
## ポイントの紐づけ画面(部品)。設定画面などに、この名前のスクリプトを付けた
## VBoxContainer を置くだけで使える。画面の部品は、コードで作る(シーンの作成は不要)。
## 文言とボタンは、auto_diary アプリの「ポイント・トークン」画面と同じ。
##
## 前提: Autoload に PointsClient を「Points」という名前で登録している。

# 画面の文言(日本語と英語)。使うのは Points.language の言葉
const TEXTS := {
	"description": [
		"ポイントのページでポイントをトークンに交換すると、AIが日記を書いてくれるアプリ「あなたの軌跡」で、AIを使える量が増えます。アカウントの作成と交換は、ポイントのページで行います。アカウントがなくても、アプリは毎月の枠の中で使えます。",
		"Exchange points for tokens on the points page to use more AI in \"Your Trail\", a diary app where AI writes your diary. You create an account and exchange points on that page. The app also works without an account, within its monthly allowance.",
	],
	"steps": [
		"1. 下のボタンで、6桁のコードを発行します\n2. ポイントのページにログインして、コードを入力します\n3. 確認画面で、この端末であることを確かめて、紐づけます",
		"1. Get a 6-digit code with the button below\n2. Log in to the points page and enter the code\n3. Check that it is this device, then link",
	],
	"start": ["コードを発行する", "Get a code"],
	"open_page": ["ポイントのページを開く", "Open the points page"],
	"copy": ["コードをコピー", "Copy code"],
	"pair_page": ["ページを開いて紐づける", "Open the page and link"],
	"cancel": ["キャンセル", "Cancel"],
	"exchange": ["ポイントを交換する", "Exchange points"],
	"unlink": ["この端末の紐づけを解除", "Unlink this device"],
	"unlink_title": ["紐づけを解除しますか？", "Unlink this device?"],
	"unlink_text": [
		"この端末では、アカウントのトークンを使えなくなります。トークンの残高は、アカウントに残ります。ポイントのページの端末一覧からも、この端末が消えます。",
		"This device will no longer be able to use the account's tokens. Your token balance stays in the account. This device is also removed from the list on the points page.",
	],
	"unlink_ok": ["解除する", "Unlink"],
	"unlink_no": ["やめる", "Keep"],
	"link_title": ["アカウントと紐づける", "Link your account"],
	"enter_code": ["ポイントのページにログインして、このコードを入力してください。", "Log in to the points page and enter this code."],
	"code_note": [
		"有効期限は10分です。紐づけると、この画面が自動で切り替わります。自分で発行したコード以外は、入力しないでください。",
		"The code expires in 10 minutes. This screen changes automatically once linked. Never enter a code you did not get yourself.",
	],
	"linked_title": ["アカウントと紐づけ済み", "Account linked"],
	"linked_status": ["遊ぶとポイントが貯まります。", "Play to earn points."],
	"linked_note": ["ポイントの確認とトークンへの交換は、ポイントのページで行います。", "Check your points and exchange them for tokens on the points page."],
	"expired": ["コードの有効期限が切れました。もう一度発行してください。", "The code has expired. Please get a new one."],
	"invalid_app": ["このゲームの設定が正しくありません。", "This game is not set up correctly."],
	"failed": ["コードを発行できませんでした。通信を確認して、もう一度お試しください。", "Could not get a code. Check your connection and try again."],
}

var _description: Label
var _title: Label
var _error: Label
var _status: Label
var _steps: Label
var _code: Label
var _note: Label
var _start_button: Button
var _open_web_button: Button
var _copy_button: Button
var _pair_web_button: Button
var _cancel_button: Button
var _exchange_button: Button
var _unlink_button: Button
var _unlink_dialog: ConfirmationDialog
var _current_code: String = ""
var _error_key: String = ""


func _ready() -> void:
	add_theme_constant_override("separation", 8)

	_description = _add_label("")
	_description.name = "Description"

	_title = _add_label("")
	_title.name = "Title"
	_title.add_theme_font_size_override("font_size", 22)

	_error = _add_label("")
	_error.name = "Error"
	_error.add_theme_color_override("font_color", Color(0.85, 0.2, 0.2))

	_status = _add_label("")
	_status.name = "Status"

	_steps = _add_label("")
	_steps.name = "Steps"

	_code = Label.new()
	_code.name = "Code"
	_code.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_code.add_theme_font_size_override("font_size", 48)
	add_child(_code)

	_note = _add_label("")
	_note.name = "Note"

	_start_button = _add_button("", _on_start)
	_open_web_button = _add_button("", _on_open_web)
	_copy_button = _add_button("", _on_copy)
	_pair_web_button = _add_button("", _on_pair_web)
	_cancel_button = _add_button("", _on_cancel)
	_exchange_button = _add_button("", _on_open_web)
	_unlink_button = _add_button("", _on_unlink)

	_unlink_dialog = ConfirmationDialog.new()
	_unlink_dialog.dialog_autowrap = true
	_unlink_dialog.confirmed.connect(_on_unlink_confirmed)
	add_child(_unlink_dialog)

	Points.pairing_code_ready.connect(_on_code_ready)
	Points.pairing_linked.connect(_on_linked)
	Points.pairing_failed.connect(_on_failed)
	Points.linked_changed.connect(func(_linked: bool) -> void: _refresh())
	Points.language_changed.connect(_apply_texts)

	_apply_texts()


func _t(key: String) -> String:
	return TEXTS[key][0 if Points.language == "ja" else 1]


## 状態で変わらない文言を入れて、表示を作り直す
func _apply_texts() -> void:
	_description.text = _t("description")
	_steps.text = _t("steps")
	_start_button.text = _t("start")
	_open_web_button.text = _t("open_page")
	_copy_button.text = _t("copy")
	_pair_web_button.text = _t("pair_page")
	_cancel_button.text = _t("cancel")
	_exchange_button.text = _t("exchange")
	_unlink_button.text = _t("unlink")
	_unlink_dialog.title = _t("unlink_title")
	_unlink_dialog.dialog_text = _t("unlink_text")
	_unlink_dialog.ok_button_text = _t("unlink_ok")
	_unlink_dialog.cancel_button_text = _t("unlink_no")
	_refresh()


func _add_label(text: String) -> Label:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(label)
	return label


func _add_button(text: String, handler: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.pressed.connect(handler)
	add_child(button)
	return button


## 状態に合わせて、表示を切り替える
func _refresh() -> void:
	var waiting := not _current_code.is_empty()
	var linked: bool = Points.is_linked()
	var idle := not waiting and not linked

	# 未紐づけ(コード発行前)
	_steps.visible = idle
	_start_button.visible = idle
	_open_web_button.visible = idle

	# コード発行中
	_code.text = _current_code
	_code.visible = waiting
	_copy_button.visible = waiting
	_pair_web_button.visible = waiting
	_cancel_button.visible = waiting

	# 紐づけ済み
	_exchange_button.visible = linked and not waiting
	_unlink_button.visible = linked and not waiting

	if waiting:
		_title.text = _t("link_title")
		_status.text = _t("enter_code")
		_note.text = _t("code_note")
	elif linked:
		_title.text = _t("linked_title")
		_status.text = _t("linked_status")
		_note.text = _t("linked_note")
		_error_key = ""
	else:
		_title.text = _t("link_title")
		_status.text = ""
		_note.text = ""

	_error.text = "" if _error_key.is_empty() else _t(_error_key)
	_status.visible = not _status.text.is_empty()
	_note.visible = not _note.text.is_empty()
	_error.visible = not _error.text.is_empty()


func _on_start() -> void:
	_error_key = ""
	_error.text = ""
	_start_button.visible = false
	Points.start_pairing()


func _on_code_ready(code: String, _expires_at: int) -> void:
	_current_code = code
	_refresh()


func _on_linked() -> void:
	_current_code = ""
	_error_key = ""
	_refresh()


func _on_failed(reason: String) -> void:
	_current_code = ""
	match reason:
		"expired", "invalid_app":
			_error_key = reason
		_:
			_error_key = "failed"
	_refresh()


func _on_open_web() -> void:
	Points.open_web()


func _on_pair_web() -> void:
	# 同じ端末なら、コードを入力する手間を省く
	Points.open_web(_current_code)


func _on_copy() -> void:
	DisplayServer.clipboard_set(_current_code)


func _on_cancel() -> void:
	Points.cancel_pairing()
	_current_code = ""
	_refresh()


func _on_unlink() -> void:
	_unlink_dialog.popup_centered(Vector2i(500, 0))


func _on_unlink_confirmed() -> void:
	Points.unlink()
	_refresh()
