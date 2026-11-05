.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorCreate:near
public _RtAnimInterpolatorCreateSubInterpolator
public loc_7cdcc1
.text segment byte public use32 'CODE'
_RtAnimInterpolatorCreateSubInterpolator:
mov eax, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 8]
cmp eax, -1
jne short loc_7cdcc1
mov eax, dword ptr [esi + 020h]
loc_7cdcc1:
push eax
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _RtAnimInterpolatorCreate
mov ecx, dword ptr [esp + 014h]
add esp, 8
mov dword ptr [eax + 038h], esi
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 030h], 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
