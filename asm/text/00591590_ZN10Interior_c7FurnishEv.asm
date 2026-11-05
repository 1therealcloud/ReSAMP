.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c11FurnishShopEi:near
extern _ZN10Interior_c13FurnishLoungeEv:near
extern _ZN10Interior_c13FurnishOfficeEv:near
extern _ZN10Interior_c14FurnishBedroomEv:near
extern _ZN10Interior_c14FurnishKitchenEv:near
public _ZN10Interior_c7FurnishEv
public loc_5915a0
public loc_5915a1
public loc_5915ab
public loc_5915b5
public loc_5915bf
.text segment byte public use32 'CODE'
_ZN10Interior_c7FurnishEv:
mov eax, dword ptr [ecx + 014h]
movzx eax, byte ptr [eax]
test eax, eax
jne short loc_5915a1
push eax
call near ptr _ZN10Interior_c11FurnishShopEi
loc_5915a0:
ret
loc_5915a1:
cmp eax, 1
jne short loc_5915ab
jmp near ptr _ZN10Interior_c13FurnishOfficeEv
loc_5915ab:
cmp eax, 2
jne short loc_5915b5
jmp near ptr _ZN10Interior_c13FurnishLoungeEv
loc_5915b5:
cmp eax, 3
jne short loc_5915bf
jmp near ptr _ZN10Interior_c14FurnishBedroomEv
loc_5915bf:
cmp eax, 4
jne short loc_5915a0
jmp near ptr _ZN10Interior_c14FurnishKitchenEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
