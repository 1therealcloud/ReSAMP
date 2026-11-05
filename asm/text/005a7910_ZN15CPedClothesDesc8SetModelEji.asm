.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CPedClothesDesc8SetModelEji
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc8SetModelEji:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4], edx
ret 8
db 090h,090h
.text ends
end
