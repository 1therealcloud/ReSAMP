.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleStandStill@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
public _ZN21CTaskSimpleStandStillC2Eibbf
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleStandStillC2Eibbf:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov dl, byte ptr [esp + 010h]
mov dword ptr [esi + 8], eax
xor eax, eax
mov dword ptr [esi], offset ??_7CTaskSimpleStandStill@@6B@
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 014h], al
mov byte ptr [esi + 015h], al
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 018h], cl
mov byte ptr [esi + 019h], dl
mov eax, esi
pop esi
ret 010h
db 090h,090h
.text ends
end
