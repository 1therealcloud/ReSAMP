.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera13SetMotionBlurEiiiii
.text segment byte public use32 'CODE'
_ZN7CCamera13SetMotionBlurEiiiii:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 08Ch], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 088h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 084h], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 090h], edx
mov dword ptr [ecx + 0A0h], eax
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
