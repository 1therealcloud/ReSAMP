.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__MapVirtualKeyA@8:byte
extern _windowsVersion:byte
public _gtaTranslateKey
public @@VK_SHIFT
public @@VK_RETURN
public loc_74787b
public @@VK_CONTROL
public @@VK_MENU
public @@VK_APPS
public @@VK_PAUSE
public @@VK_CAPITAL
public @@VK_ESCAPE
public @@VK_PRIOR
public @@VK_NEXT
public @@VK_END
public @@VK_HOME
public @@VK_LEFT
public @@VK_UP
public @@VK_RIGHT
public @@VK_DOWN
public @@VK_INSERT
public @@VK_DELETE
public @@VK_LWIN
public @@VK_RWIN
public @@VK_NUMPAD0
public @@VK_NUMPAD1
public @@VK_NUMPAD2
public @@VK_NUMPAD3
public @@VK_NUMPAD4
public @@VK_NUMPAD5
public @@VK_NUMPAD6
public @@VK_NUMPAD7
public @@VK_NUMPAD8
public @@VK_NUMPAD9
public @@VK_MULTIPLY
public @@VK_DIVIDE
public @@VK_ADD
public @@VK_SUBTRACT
public @@VK_DECIMAL
public @@VK_F1
public @@VK_F2
public @@VK_F3
public @@VK_F4
public @@VK_F5
public @@VK_F6
public @@VK_F7
public @@VK_F8
public @@VK_F9
public @@VK_F10
public @@VK_F11
public @@VK_F12
public @@VK_NUMLOCK
public @@VK_SCROLL
public @@VK_BACK
public @@VK_TAB
public loc_747b43
public loc_747b58
public loc_747b64
public loc_747b68
public loc_747c38
.text segment byte public use32 'CODE'
_gtaTranslateKey:
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
lea eax, [ecx - 8]
cmp eax, 089h
mov dword ptr [esi], 0420h
db 0Fh,087h,06h,03h,00h,00h ; ja 0x747b43
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x747c38]
dd offset loc_747c38
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x747b68]
dd offset loc_747b68
@@VK_SHIFT:
cmp dword ptr ds:[_windowsVersion], 1
jne near ptr loc_747b64
mov dword ptr [esi], 0418h
mov al, 1
pop esi
ret
@@VK_RETURN:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 01000000h
neg ecx
sbb ecx, ecx
and ecx, 0FFFFFFFAh
add ecx, 0415h
mov dword ptr [esi], ecx
loc_74787b:
mov al, 1
pop esi
ret
@@VK_CONTROL:
mov edx, dword ptr [esp + 0Ch]
and edx, 01000000h
neg edx
sbb edx, edx
neg edx
add edx, 0419h
mov dword ptr [esi], edx
mov al, 1
pop esi
ret
@@VK_MENU:
mov eax, dword ptr [esp + 0Ch]
and eax, 01000000h
neg eax
sbb eax, eax
neg eax
add eax, 041Bh
mov dword ptr [esi], eax
mov al, 1
pop esi
ret
@@VK_APPS:
mov dword ptr [esi], 041Fh
mov al, 1
pop esi
ret
@@VK_PAUSE:
mov dword ptr [esi], 0411h
mov al, 1
pop esi
ret
@@VK_CAPITAL:
mov dword ptr [esi], 0414h
mov al, 1
pop esi
ret
@@VK_ESCAPE:
mov dword ptr [esi], 03E8h
mov al, 1
pop esi
ret
@@VK_PRIOR:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 01000000h
neg ecx
sbb ecx, ecx
and ecx, 0FFFFFFECh
add ecx, 040Dh
mov dword ptr [esi], ecx
mov al, 1
pop esi
ret
@@VK_NEXT:
mov edx, dword ptr [esp + 0Ch]
and edx, 01000000h
neg edx
sbb edx, edx
and edx, 0FFFFFFF4h
add edx, 0406h
mov dword ptr [esi], edx
mov al, 1
pop esi
ret
@@VK_END:
mov eax, dword ptr [esp + 0Ch]
and eax, 01000000h
neg eax
sbb eax, eax
and eax, 0FFFFFFF4h
add eax, 0404h
mov dword ptr [esi], eax
mov al, 1
pop esi
ret
@@VK_HOME:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 01000000h
neg ecx
sbb ecx, ecx
and ecx, 0FFFFFFECh
add ecx, 040Bh
mov dword ptr [esi], ecx
mov al, 1
pop esi
ret
@@VK_LEFT:
mov edx, dword ptr [esp + 0Ch]
and edx, 01000000h
neg edx
sbb edx, edx
and edx, 0FFFFFFF6h
add edx, 0407h
mov dword ptr [esi], edx
mov al, 1
pop esi
ret
@@VK_UP:
mov eax, dword ptr [esp + 0Ch]
and eax, 01000000h
neg eax
sbb eax, eax
and eax, 0FFFFFFEFh
add eax, 040Ch
mov dword ptr [esi], eax
mov al, 1
pop esi
ret
@@VK_RIGHT:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 01000000h
neg ecx
sbb ecx, ecx
and ecx, 0FFFFFFF4h
add ecx, 040Ah
mov dword ptr [esi], ecx
mov al, 1
pop esi
ret
@@VK_DOWN:
mov edx, dword ptr [esp + 0Ch]
and edx, 01000000h
neg edx
sbb edx, edx
and edx, 0FFFFFFF7h
add edx, 0405h
mov dword ptr [esi], edx
mov al, 1
pop esi
ret
@@VK_INSERT:
mov eax, dword ptr [esp + 0Ch]
and eax, 01000000h
neg eax
sbb eax, eax
and eax, 0FFFFFFE7h
add eax, 040Eh
mov dword ptr [esi], eax
mov al, 1
pop esi
ret
@@VK_DELETE:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 01000000h
neg ecx
sbb ecx, ecx
and ecx, 0FFFFFFF3h
add ecx, 0403h
mov dword ptr [esi], ecx
mov al, 1
pop esi
ret
@@VK_LWIN:
mov dword ptr [esi], 041Dh
mov al, 1
pop esi
ret
@@VK_RWIN:
mov dword ptr [esi], 041Eh
mov al, 1
pop esi
ret
@@VK_NUMPAD0:
mov dword ptr [esi], 040Eh
mov al, 1
pop esi
ret
@@VK_NUMPAD1:
mov dword ptr [esi], 0404h
mov al, 1
pop esi
ret
@@VK_NUMPAD2:
mov dword ptr [esi], 0405h
mov al, 1
pop esi
ret
@@VK_NUMPAD3:
mov dword ptr [esi], 0406h
mov al, 1
pop esi
ret
@@VK_NUMPAD4:
mov dword ptr [esi], 0407h
mov al, 1
pop esi
ret
@@VK_NUMPAD5:
mov dword ptr [esi], 0408h
mov al, 1
pop esi
ret
@@VK_NUMPAD6:
mov dword ptr [esi], 040Ah
mov al, 1
pop esi
ret
@@VK_NUMPAD7:
mov dword ptr [esi], 040Bh
mov al, 1
pop esi
ret
@@VK_NUMPAD8:
mov dword ptr [esi], 040Ch
mov al, 1
pop esi
ret
@@VK_NUMPAD9:
mov dword ptr [esi], 040Dh
mov al, 1
pop esi
ret
@@VK_MULTIPLY:
mov dword ptr [esi], 0400h
mov al, 1
pop esi
ret
@@VK_DIVIDE:
mov dword ptr [esi], 03FFh
mov al, 1
pop esi
ret
@@VK_ADD:
mov dword ptr [esi], 0401h
mov al, 1
pop esi
ret
@@VK_SUBTRACT:
mov dword ptr [esi], 0402h
mov al, 1
pop esi
ret
@@VK_DECIMAL:
mov dword ptr [esi], 0403h
mov al, 1
pop esi
ret
@@VK_F1:
mov dword ptr [esi], 03E9h
mov al, 1
pop esi
ret
@@VK_F2:
mov dword ptr [esi], 03EAh
mov al, 1
pop esi
ret
@@VK_F3:
mov dword ptr [esi], 03EBh
mov al, 1
pop esi
ret
@@VK_F4:
mov dword ptr [esi], 03ECh
mov al, 1
pop esi
ret
@@VK_F5:
mov dword ptr [esi], 03EDh
mov al, 1
pop esi
ret
@@VK_F6:
mov dword ptr [esi], 03EEh
mov al, 1
pop esi
ret
@@VK_F7:
mov dword ptr [esi], 03EFh
mov al, 1
pop esi
ret
@@VK_F8:
mov dword ptr [esi], 03F0h
mov al, 1
pop esi
ret
@@VK_F9:
mov dword ptr [esi], 03F1h
mov al, 1
pop esi
ret
@@VK_F10:
mov dword ptr [esi], 03F2h
mov al, 1
pop esi
ret
@@VK_F11:
mov dword ptr [esi], 03F3h
mov al, 1
pop esi
ret
@@VK_F12:
mov dword ptr [esi], 03F4h
mov al, 1
pop esi
ret
@@VK_NUMLOCK:
mov dword ptr [esi], 0409h
mov al, 1
pop esi
ret
@@VK_SCROLL:
mov dword ptr [esi], 0410h
mov al, 1
pop esi
ret
@@VK_BACK:
mov dword ptr [esi], 0412h
mov al, 1
pop esi
ret
@@VK_TAB:
mov dword ptr [esi], 0413h
mov al, 1
pop esi
ret
loc_747b43:
push 2
push ecx
call dword ptr ds:[__imp__MapVirtualKeyA@8]
movzx eax, ax
cmp eax, 0FFh
jge short loc_747b58
mov dword ptr [esi], eax
loc_747b58:
cmp dword ptr [esi], 0420h
jne near ptr loc_74787b
loc_747b64:
xor al, al
pop esi
ret
loc_747b68:
dd offset @@VK_BACK
dd offset @@VK_TAB
dd offset @@VK_RETURN
dd offset @@VK_SHIFT
dd offset @@VK_CONTROL
dd offset @@VK_MENU
dd offset @@VK_PAUSE
dd offset @@VK_CAPITAL
dd offset @@VK_ESCAPE
dd offset @@VK_PRIOR
dd offset @@VK_NEXT
dd offset @@VK_END
dd offset @@VK_HOME
dd offset @@VK_LEFT
dd offset @@VK_UP
dd offset @@VK_RIGHT
dd offset @@VK_DOWN
dd offset @@VK_INSERT
dd offset @@VK_DELETE
dd offset @@VK_LWIN
dd offset @@VK_RWIN
dd offset @@VK_APPS
dd offset @@VK_NUMPAD0
dd offset @@VK_NUMPAD1
dd offset @@VK_NUMPAD2
dd offset @@VK_NUMPAD3
dd offset @@VK_NUMPAD4
dd offset @@VK_NUMPAD5
dd offset @@VK_NUMPAD6
dd offset @@VK_NUMPAD7
dd offset @@VK_NUMPAD8
dd offset @@VK_NUMPAD9
dd offset @@VK_MULTIPLY
dd offset @@VK_ADD
dd offset @@VK_SUBTRACT
dd offset @@VK_DECIMAL
dd offset @@VK_DIVIDE
dd offset @@VK_F1
dd offset @@VK_F2
dd offset @@VK_F3
dd offset @@VK_F4
dd offset @@VK_F5
dd offset @@VK_F6
dd offset @@VK_F7
dd offset @@VK_F8
dd offset @@VK_F9
dd offset @@VK_F10
dd offset @@VK_F11
dd offset @@VK_F12
dd offset @@VK_NUMLOCK
dd offset @@VK_SCROLL
dd offset loc_747b43
loc_747c38:
db 00h,01h,033h,033h,033h,02h,033h,033h,03h,04h,05h,06h,07h,033h,033h,033h
db 033h,033h,033h,08h,033h,033h,033h,033h,033h,09h,0Ah,0Bh,0Ch,0Dh,0Eh,0Fh
db 010h,033h,033h,033h,033h,011h,012h,033h,033h,033h,033h,033h,033h,033h,033h,033h
db 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h
db 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h
db 033h,033h,033h,013h,014h,015h,033h,033h,016h,017h,018h,019h,01Ah,01Bh,01Ch,01Dh
db 01Eh,01Fh,020h,021h,033h,022h,023h,024h,025h,026h,027h,028h,029h,02Ah,02Bh,02Ch
db 02Dh,02Eh,02Fh,030h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h
db 033h,033h,033h,033h,033h,033h,033h,033h,031h,032h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
