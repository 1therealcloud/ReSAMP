.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
.text segment byte public use32 'CODE'
_ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 030h], 2
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
