.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager20UpdateJoyButtonStateEi
public loc_52f530
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager20UpdateJoyButtonStateEi:
lea eax, [ecx + 0B5Ch]
xor ecx, ecx
mov edx, eax
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], ecx
mov dword ptr [edx + 0Ch], ecx
mov byte ptr [edx + 010h], cl
mov ecx, 011h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_52f530:
mov dl, byte ptr [eax - 0A18h]
shr dl, 7
mov byte ptr [eax], dl
inc eax
dec ecx
jne short loc_52f530
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
