.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN5CBike14ProcessControlEv:near
extern _twoPi:byte
extern unk_858c58:byte
extern unk_858ef0:byte
extern unk_8d328c:byte
extern unk_8d3290:byte
extern unk_8d3294:byte
extern unk_8d3298:byte
extern unk_8d329c:byte
extern unk_c1c820:byte
public _ZN4CBmx14ProcessControlEv
public loc_6bfa9c
public loc_6bfac3
public loc_6bfade
public loc_6bfb35
public loc_6bfb47
.text segment byte public use32 'CODE'
_ZN4CBmx14ProcessControlEv:
push ecx
push esi
mov esi, ecx
call near ptr _ZN5CBike14ProcessControlEv
mov eax, dword ptr [esi + 01Ch]
shr eax, 6
test al, 1
jne near ptr loc_6bfb47
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6bfb47
mov eax, dword ptr [esi + 0460h]
test eax, eax
je near ptr loc_6bfb47
mov ecx, dword ptr [eax + 018h]
push 0D0h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_6bfac3
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6bfac3
cmp word ptr [esi + 022h], 01FEh
fld dword ptr ds:[unk_8d3290]
jne short loc_6bfa9c
fstp st(0)
fld dword ptr ds:[unk_8d3298]
loc_6bfa9c:
fld dword ptr [ecx + 020h]
mov edx, dword ptr [ecx + 014h]
fdiv dword ptr [edx + 010h]
fmul dword ptr ds:[_twoPi]
fadd dword ptr ds:[unk_8d328c]
fsin
fmul dword ptr [ecx + 018h]
fmul st(0), st(1)
fstp dword ptr [esi + 081Ch]
pop esi
fstp st(0)
pop ecx
ret
loc_6bfac3:
cmp word ptr [esi + 022h], 01FEh
mov eax, dword ptr ds:[unk_8d3294]
mov dword ptr [esp + 4], eax
jne short loc_6bfade
mov ecx, dword ptr ds:[unk_8d329c]
mov dword ptr [esp + 4], ecx
loc_6bfade:
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 018h]
push 0CFh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_6bfb35
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6bfb35
fld dword ptr [ecx + 020h]
mov edx, dword ptr [ecx + 014h]
fdiv dword ptr [edx + 010h]
fmul dword ptr ds:[_twoPi]
fadd dword ptr ds:[unk_c1c820]
fsin
fmul dword ptr [ecx + 018h]
fmul dword ptr [esp + 4]
fadd dword ptr [esi + 0648h]
fstp dword ptr [esi + 0648h]
loc_6bfb35:
fld dword ptr [esi + 081Ch]
fmul dword ptr ds:[unk_858ef0]
fstp dword ptr [esi + 081Ch]
loc_6bfb47:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
