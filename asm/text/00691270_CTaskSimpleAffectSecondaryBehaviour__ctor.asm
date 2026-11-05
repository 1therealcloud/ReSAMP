.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleAffectSecondaryBehaviour:byte
public CTaskSimpleAffectSecondaryBehaviour__ctor
.text segment byte public use32 'CODE'
CTaskSimpleAffectSecondaryBehaviour__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov byte ptr [esi + 8], al
mov dword ptr [esi], offset __vt__CTaskSimpleAffectSecondaryBehaviour
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], edx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
