.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c17Shop_FurnishEdgesEv:near
extern _ZN10Interior_c18Shop_FurnishAislesEv:near
extern _ZN10Interior_c20Shop_PlaceFixedUnitsEv:near
public _ZN10Interior_c11FurnishShopEi
public loc_59a7b7
public loc_59a831
.text segment byte public use32 'CODE'
_ZN10Interior_c11FurnishShopEi:
mov al, byte ptr [esp + 4]
push esi
mov esi, ecx
mov byte ptr [esi + 0790h], al
mov eax, dword ptr [esi + 014h]
movsx ecx, byte ptr [eax + 5]
lea edx, [ecx - 1]
cmp edx, 6
jge short loc_59a7b7
movzx eax, byte ptr [eax + 2]
sub eax, ecx
cmp eax, 6
jl short loc_59a831
loc_59a7b7:
push 0
push 2
push 1
push 1
push 0
push 0
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov ecx, dword ptr [esi + 014h]
movzx edx, byte ptr [ecx + 3]
push 0
push 2
push 1
push 1
dec edx
push edx
push 0
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 2]
push 0
push 2
push 1
push 1
dec ecx
push 0
push ecx
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov eax, dword ptr [esi + 014h]
movzx edx, byte ptr [eax + 3]
movzx eax, byte ptr [eax + 2]
push 0
push 2
push 1
push 1
dec edx
push edx
dec eax
push eax
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov ecx, esi
call near ptr _ZN10Interior_c20Shop_PlaceFixedUnitsEv
mov ecx, esi
call near ptr _ZN10Interior_c17Shop_FurnishEdgesEv
mov ecx, esi
call near ptr _ZN10Interior_c18Shop_FurnishAislesEv
loc_59a831:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
