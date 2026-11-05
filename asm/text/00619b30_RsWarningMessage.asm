.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psWarningMessage:near
extern unk_c1705c:byte
extern unk_c17060:byte
public _RsWarningMessage
public loc_619b52
.text segment byte public use32 'CODE'
_RsWarningMessage:
push ecx
mov eax, dword ptr ds:[unk_c1705c]
test eax, eax
db 0C7h,044h,024h,00h,020h,04h,00h,00h ; mov dword ptr [esp], 0x420
je short loc_619b52
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push 01Dh
call dword ptr ds:[unk_c17060]
add esp, 8
loc_619b52:
mov ecx, dword ptr [esp + 8]
push ecx
call near ptr _psWarningMessage
add esp, 8
ret
.text ends
end
