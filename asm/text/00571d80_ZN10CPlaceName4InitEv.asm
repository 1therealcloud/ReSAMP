.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPlaceName4InitEv
.text segment byte public use32 'CODE'
_ZN10CPlaceName4InitEv:
mov dword ptr [ecx], 0
mov word ptr [ecx + 4], 0
ret
db 090h,090h,090h
.text ends
end
