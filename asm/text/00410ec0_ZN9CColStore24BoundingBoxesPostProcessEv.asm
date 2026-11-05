.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode7AddItemEPvRK5CRect:near
extern _ZN9CColAccel14isCacheLoadingEv:near
extern _ZN9CColAccel9addColDefE6ColDef:near
extern _ZN9CColAccel9getColDefER6ColDef:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern _ZN9CColStore12ms_pQuadTreeE:byte
extern unk_858bb0:byte
public _ZN9CColStore24BoundingBoxesPostProcessEv
public loc_410ee0
public loc_410f0a
public loc_410f4e
public loc_410f60
.text segment byte public use32 'CODE'
_ZN9CColStore24BoundingBoxesPostProcessEv:
push ecx
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 1
mov ebp, 02Ch
jmp short loc_410ee0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_410ee0:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [esp + 010h]
cmp byte ptr [edx + ecx*1], 0
js short loc_410f60
mov ecx, dword ptr [eax]
lea ebx, [ecx + ebp*1]
test ebx, ebx
je short loc_410f60
call near ptr _ZN9CColAccel14isCacheLoadingEv
test al, al
je short loc_410f0a
push ebx
call near ptr _ZN9CColAccel9getColDefER6ColDef
add esp, 4
jmp short loc_410f4e
loc_410f0a:
fld dword ptr [ebx]
sub esp, 02Ch
fsub dword ptr ds:[unk_858bb0]
mov ecx, 0Bh
mov esi, ebx
mov edi, esp
fstp dword ptr [ebx]
fld dword ptr [ebx + 8]
fadd dword ptr ds:[unk_858bb0]
fstp dword ptr [ebx + 8]
fld dword ptr [ebx + 0Ch]
fsub dword ptr ds:[unk_858bb0]
fstp dword ptr [ebx + 0Ch]
fld dword ptr [ebx + 4]
fadd dword ptr ds:[unk_858bb0]
fstp dword ptr [ebx + 4]
rep movsd
call near ptr _ZN9CColAccel9addColDefE6ColDef
add esp, 02Ch
loc_410f4e:
mov ecx, dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE]
push ebx
push ebx
call near ptr _ZN13CQuadTreeNode7AddItemEPvRK5CRect
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
loc_410f60:
mov esi, dword ptr [esp + 010h]
inc esi
add ebp, 02Ch
cmp ebp, 02BD4h
mov dword ptr [esp + 010h], esi
jl near ptr loc_410ee0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end
