.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree5emptyEv:near
extern _ZN8COctTree8ms_levelE:byte
public _ZN12COctTreeBase4InitEi
.text segment byte public use32 'CODE'
_ZN12COctTreeBase4InitEi:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr ds:[_ZN8COctTree8ms_levelE], eax
mov dword ptr [ecx + 028h], edx
mov dword ptr [ecx + 02Ch], eax
call near ptr _ZN8COctTree5emptyEv
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
