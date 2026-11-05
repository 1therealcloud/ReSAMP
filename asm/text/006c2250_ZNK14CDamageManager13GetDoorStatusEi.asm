.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK14CDamageManager13GetDoorStatusEi
public loc_6c2263
public loc_6c226a
public loc_6c2271
public loc_6c2278
public loc_6c227f
public loc_6c2288
.text segment byte public use32 'CODE'
_ZNK14CDamageManager13GetDoorStatusEi:
mov eax, dword ptr [esp + 4]
add eax, -8
cmp eax, 3
db 077h,023h ; ja 0x6c227f
db 0FFh,024h,085h,088h,022h,06Ch,00h ; jmp dword ptr [eax*4 + 0x6c2288]
loc_6c2263:
movzx eax, byte ptr [ecx + 0Bh]
ret 4
loc_6c226a:
movzx eax, byte ptr [ecx + 0Ch]
ret 4
loc_6c2271:
movzx eax, byte ptr [ecx + 0Dh]
ret 4
loc_6c2278:
movzx eax, byte ptr [ecx + 0Eh]
ret 4
loc_6c227f:
mov eax, 4
ret 4
db 090h
loc_6c2288:
dd offset loc_6c226a
db 078h,022h,06Ch,00h,063h,022h,06Ch,00h,071h,022h,06Ch,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
