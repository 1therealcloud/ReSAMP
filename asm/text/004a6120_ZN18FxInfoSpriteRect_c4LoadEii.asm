.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN18FxInfoSpriteRect_c4LoadEii
.text segment byte public use32 'CODE'
_ZN18FxInfoSpriteRect_c4LoadEii:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 8]
add ecx, 8
push edx
call dword ptr [eax + 4]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
