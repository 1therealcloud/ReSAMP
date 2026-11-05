.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleSitIdle:byte
public CTaskSimpleSitIdle__ctor
.text segment byte public use32 'CODE'
CTaskSimpleSitIdle__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov byte ptr [esi + 8], al
xor eax, eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleSitIdle
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 01Dh], al
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
