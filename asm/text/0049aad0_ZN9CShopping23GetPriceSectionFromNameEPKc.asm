.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
extern unk_8a61d8:byte
public _ZN9CShopping23GetPriceSectionFromNameEPKc
public loc_49aae0
public loc_49ab01
.text segment byte public use32 'CODE'
_ZN9CShopping23GetPriceSectionFromNameEPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
xor esi, esi
jmp short loc_49aae0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_49aae0:
mov eax, dword ptr [esi*4 + unk_8a61d8]
push eax
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_49ab01
inc esi
cmp esi, 0Bh
jl short loc_49aae0
pop edi
or eax, 0FFFFFFFFh
pop esi
ret
loc_49ab01:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
