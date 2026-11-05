.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_858fc4:byte
public _ZN10FxSystem_c4PlayEv
public loc_4aa310
public loc_4aa327
.text segment byte public use32 'CODE'
_ZN10FxSystem_c4PlayEv:
push ecx
push esi
mov esi, ecx
cmp byte ptr [esi + 050h], 2
push edi
je short loc_4aa327
mov eax, dword ptr [esi + 8]
mov dword ptr [esi + 054h], 0
mov cl, byte ptr [eax + 01Bh]
xor edi, edi
test cl, cl
jle short loc_4aa327
mov edi, edi
loc_4aa310:
mov ecx, dword ptr [esi + 078h]
mov ecx, dword ptr [ecx + edi*4]
mov edx, dword ptr [ecx]
call dword ptr [edx + 0Ch]
mov eax, dword ptr [esi + 8]
movsx ecx, byte ptr [eax + 01Bh]
inc edi
cmp edi, ecx
jl short loc_4aa310
loc_4aa327:
mov edi, dword ptr [esi + 8]
mov byte ptr [esi + 051h], 0
mov byte ptr [esi + 050h], 0
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov al, byte ptr [esi + 062h]
and al, 0E7h
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [edi + 014h]
fsub dword ptr [edi + 010h]
fmulp st(1), st(0)
fadd dword ptr [edi + 010h]
pop edi
mov byte ptr [esi + 062h], al
fstp dword ptr [esi + 064h]
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
