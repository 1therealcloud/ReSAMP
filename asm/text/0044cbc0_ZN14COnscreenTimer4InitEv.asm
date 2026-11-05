.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14COnscreenTimer4InitEv
public loc_44cbd3
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer4InitEv:
push ebp
push esi
xor edx, edx
push edi
mov byte ptr [ecx + 0151h], dl
lea eax, [ecx + 044h]
mov esi, 4
loc_44cbd3:
mov dword ptr [eax - 4], edx
mov dword ptr [eax], edx
xor edi, edi
lea ebp, [eax + 4]
mov dword ptr [ebp], edi
mov dword ptr [ebp + 4], edi
mov word ptr [ebp + 8], di
mov word ptr [eax + 0Eh], dx
mov byte ptr [eax + 03Ah], dl
mov byte ptr [eax + 03Bh], 1
add eax, 044h
dec esi
jne short loc_44cbd3
mov dword ptr [ecx], edx
xor eax, eax
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
pop edi
mov word ptr [ecx + 0Ch], ax
pop esi
mov byte ptr [ecx + 038h], dl
mov byte ptr [ecx + 039h], 1
mov dword ptr [ecx + 03Ch], 0Ch
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
