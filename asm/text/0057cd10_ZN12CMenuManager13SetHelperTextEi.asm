.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CMenuManager13SetHelperTextEi
.text segment byte public use32 'CODE'
_ZN12CMenuManager13SetHelperTextEi:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 01B18h], eax
mov dword ptr [ecx + 01AECh], 012Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
