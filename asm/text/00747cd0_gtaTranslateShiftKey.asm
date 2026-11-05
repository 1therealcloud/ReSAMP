.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22RsKeyboardEventHandler7RsEventPv:near
extern __imp__GetKeyState@4:byte
extern _windowsVersion:byte
public _gtaTranslateShiftKey
public loc_747d02
public loc_747d0a
public loc_747d15
public loc_747d2e
public loc_747d36
public loc_747d41
public loc_747d5a
public loc_747d62
public loc_747d6d
public loc_747d92
public loc_747da5
public loc_747da7
.text segment byte public use32 'CODE'
_gtaTranslateShiftKey:
cmp dword ptr ds:[_windowsVersion], 1
je near ptr loc_747da7
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr ds:[__imp__GetKeyState@4]
push 0A0h
mov dword ptr [esi], 0420h
call edi
test ah, ah
jns short loc_747d02
mov dword ptr [esi], 0416h
jmp short loc_747d0a
loc_747d02:
cmp dword ptr [esi], 0420h
je short loc_747d15
loc_747d0a:
push esi
push 01Ch
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
loc_747d15:
push 0A1h
mov dword ptr [esi], 0420h
call edi
test ah, ah
jns short loc_747d2e
mov dword ptr [esi], 0417h
jmp short loc_747d36
loc_747d2e:
cmp dword ptr [esi], 0420h
je short loc_747d41
loc_747d36:
push esi
push 01Ch
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
loc_747d41:
push 0A0h
mov dword ptr [esi], 0420h
call edi
test ah, ah
js short loc_747d5a
mov dword ptr [esi], 0416h
jmp short loc_747d62
loc_747d5a:
cmp dword ptr [esi], 0420h
je short loc_747d6d
loc_747d62:
push esi
push 01Dh
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
loc_747d6d:
push 0A1h
mov dword ptr [esi], 0420h
call edi
test ah, ah
js short loc_747d92
push esi
push 01Dh
mov dword ptr [esi], 0417h
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
pop edi
pop esi
ret
loc_747d92:
cmp dword ptr [esi], 0420h
je short loc_747da5
push esi
push 01Dh
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
loc_747da5:
pop edi
pop esi
loc_747da7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
