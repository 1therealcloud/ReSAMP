.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CPedClothesDescC2Ev
.text segment byte public use32 'CODE'
_ZN15CPedClothesDescC2Ev:
mov edx, ecx
push edi
xor eax, eax
mov ecx, 0Ah
mov edi, edx
rep stosd
lea edi, [edx + 028h]
mov ecx, 012h
rep stosd
mov dword ptr [edx + 070h], eax
mov dword ptr [edx + 074h], eax
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
