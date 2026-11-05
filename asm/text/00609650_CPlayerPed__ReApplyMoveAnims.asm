.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern sub_4d3a60:near
public CPlayerPed__ReApplyMoveAnims
public loc_609680
public loc_6096e0
.text segment byte public use32 'CODE'
CPlayerPed__ReApplyMoveAnims:
sub esp, 014h
push ebx
push ebp
push esi
xor ebp, ebp
push edi
mov edi, ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], 1
mov dword ptr [esp + 018h], 2
mov dword ptr [esp + 01Ch], 3
mov dword ptr [esp + 020h], 5
nop
loc_609680:
mov ebx, dword ptr [esp + ebp*4 + 010h]
mov eax, dword ptr [edi + 018h]
push ebx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov esi, eax
add esp, 8
test esi, esi
je short loc_6096e0
mov ecx, dword ptr [edi + 04D4h]
push ebx
push ecx
call near ptr sub_4d3a60
mov edx, dword ptr [eax + 010h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [edx]
add esp, 8
cmp ecx, eax
je short loc_6096e0
mov edx, dword ptr [edi + 04D4h]
mov eax, dword ptr [edi + 018h]
push ebx
push edx
push eax
call near ptr CAnimManager__AddAnimation
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [eax + 01Ch], ecx
fld dword ptr [esi + 018h]
fstp dword ptr [eax + 018h]
add esp, 0Ch
or byte ptr [esi + 02Eh], 4
mov dword ptr [esi + 01Ch], 0C47A0000h
loc_6096e0:
inc ebp
cmp ebp, 5
jl short loc_609680
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h
.text ends
end
