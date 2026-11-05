.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CBugstarPC4InitEv
.text segment byte public use32 'CODE'
_ZN10CBugstarPC4InitEv:
mov eax, dword ptr [ecx]
mov dword ptr [ecx + 8], 0DA2h
jmp dword ptr [eax + 0Ch]
db 090h,090h,090h,090h
.text ends
end
