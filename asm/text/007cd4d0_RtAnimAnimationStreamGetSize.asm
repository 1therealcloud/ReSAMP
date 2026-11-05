.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimAnimationStreamGetSize
.text segment byte public use32 'CODE'
_RtAnimAnimationStreamGetSize:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 028h]
add esp, 4
add eax, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
