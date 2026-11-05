.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleSetCharIgnoreWeaponRangeFlag@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
public ??0CTaskSimpleSetCharIgnoreWeaponRangeFlag@@QAE@_N@Z
.text segment byte public use32 'CODE'
??0CTaskSimpleSetCharIgnoreWeaponRangeFlag@@QAE@_N@Z:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 8]
mov byte ptr [esi + 8], al
mov dword ptr [esi], offset ??_7CTaskSimpleSetCharIgnoreWeaponRangeFlag@@6B@
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
