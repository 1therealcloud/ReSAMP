.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CUpsideDownCarCheck4InitEv
public loc_463820
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck4InitEv:
mov eax, 6
xor edx, edx
jmp short loc_463820
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_463820:
mov dword ptr [ecx], 0FFFFFFFFh
mov dword ptr [ecx + 4], edx
add ecx, 8
dec eax
jne short loc_463820
ret
.text ends
end
