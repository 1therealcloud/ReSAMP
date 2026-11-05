.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleJumpLaunch:byte
public CTaskSimpleJumpLaunch__ctor
.text segment byte public use32 'CODE'
CTaskSimpleJumpLaunch__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esp + 8]
xor eax, eax
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 020h], al
mov byte ptr [esi + 021h], al
mov byte ptr [esi + 022h], al
mov byte ptr [esi + 023h], al
mov byte ptr [esi + 025h], al
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleJumpLaunch
mov byte ptr [esi + 024h], cl
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
