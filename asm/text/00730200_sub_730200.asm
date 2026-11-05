.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_730200
public loc_730210
public loc_730224
public loc_730249
.text segment byte public use32 'CODE'
_sub_730200:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
push edi
xor edi, edi
test eax, eax
jle short loc_730224
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_730210:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 010h]
inc edi
cmp edi, eax
jl short loc_730210
loc_730224:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 0Ch], 0
je short loc_730249
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 014h], 0
loc_730249:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
