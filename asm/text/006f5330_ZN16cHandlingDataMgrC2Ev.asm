.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13cTransmissionC2Ev:near
public _ZN16cHandlingDataMgrC2Ev
public loc_6f5340
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgrC2Ev:
push ebx
push esi
mov ebx, ecx
push edi
lea esi, [ebx + 040h]
mov edi, 0D2h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6f5340:
mov ecx, esi
call near ptr _ZN13cTransmissionC2Ev
add esi, 0E0h
dec edi
jne short loc_6f5340
xor eax, eax
mov edi, ebx
mov ecx, 03189h
rep stosd
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
