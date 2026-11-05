.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinAtomicGetHAnimHierarchy:near
extern _Z20FindAtomicFromNameCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern aNormal_0:byte
extern unk_bbc8c8:byte
public _ZN15CClothesBuilder14StoreBoneArrayEP7RpClumpi
public loc_5a4900
public loc_5a491e
public loc_5a492d
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder14StoreBoneArrayEP7RpClumpi:
sub esp, 8
mov ecx, dword ptr [esp + 0Ch]
push esi
push edi
lea eax, [esp + 8]
push eax
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
xor esi, esi
push ecx
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 014h], offset aNormal_0
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov edx, dword ptr [esp + 018h]
push edx
call near ptr RpSkinAtomicGetHAnimHierarchy
mov ecx, dword ptr [eax + 4]
mov edi, dword ptr [esp + 028h]
add esp, 010h
xor edx, edx
cmp ecx, esi
jle short loc_5a491e
mov ecx, edi
shl ecx, 7
add ecx, offset unk_bbc8c8
push ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a4900:
mov ebx, dword ptr [eax + 010h]
mov bx, word ptr [esi + ebx*1]
mov word ptr [ecx], bx
mov ebx, dword ptr [eax + 4]
inc edx
add ecx, 2
add esi, 010h
cmp edx, ebx
jl short loc_5a4900
cmp edx, 040h
pop ebx
jge short loc_5a492d
loc_5a491e:
shl edi, 6
add edi, edx
mov word ptr [edi*2 + unk_bbc8c8], 0FFFFh
loc_5a492d:
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
