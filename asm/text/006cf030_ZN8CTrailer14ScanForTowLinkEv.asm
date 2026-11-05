.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording23IsPlaybackGoingOnForCarEP8CVehicle:near
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern __fabs:near
extern unk_8d3470:byte
extern unk_8d3474:byte
public _ZN8CTrailer14ScanForTowLinkEv
public loc_6cf0e4
public loc_6cf158
public loc_6cf167
public loc_6cf174
public loc_6cf176
.text segment byte public use32 'CODE'
_ZN8CTrailer14ScanForTowLinkEv:
sub esp, 068h
push edi
mov edi, ecx
mov eax, dword ptr [edi + 04C4h]
test eax, eax
jne near ptr loc_6cf176
push edi
call near ptr _ZN17CVehicleRecording23IsPlaybackGoingOnForCarEP8CVehicle
add esp, 4
test al, al
jne near ptr loc_6cf176
cmp word ptr [edi + 022h], 0262h
je near ptr loc_6cf176
mov eax, dword ptr [edi]
push edi
push 0
lea ecx, [esp + 010h]
push ecx
mov ecx, edi
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call dword ptr [eax + 0ECh]
test al, al
je near ptr loc_6cf176
push ebx
push esi
push 0
push 0
push 0
push 1
push 0
lea edx, [esp + 048h]
push edx
push 010h
lea eax, [esp + 028h]
push eax
push 1
lea ecx, [esp + 034h]
push 041200000h
push ecx
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
xor ebx, ebx
add esp, 02Ch
cmp word ptr [esp + 0Ch], bx
jle near ptr loc_6cf174
loc_6cf0e4:
movsx edx, bx
mov esi, dword ptr [esp + edx*4 + 034h]
cmp esi, edi
je short loc_6cf158
mov eax, dword ptr [esi]
push edi
push 0
lea ecx, [esp + 024h]
push ecx
mov ecx, esi
call dword ptr [eax + 0F0h]
test al, al
je short loc_6cf158
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_8d3470]
fnstsw ax
test ah, 5
jp short loc_6cf158
mov edx, dword ptr [esp + 030h]
push edx
call near ptr __fabs
fcomp dword ptr ds:[unk_8d3474]
add esp, 4
fnstsw ax
test ah, 5
jnp short loc_6cf167
loc_6cf158:
inc ebx
cmp bx, word ptr [esp + 0Ch]
jl short loc_6cf0e4
pop esi
pop ebx
pop edi
add esp, 068h
ret
loc_6cf167:
mov eax, dword ptr [edi]
push 0
push esi
mov ecx, edi
call dword ptr [eax + 0F4h]
loc_6cf174:
pop esi
pop ebx
loc_6cf176:
pop edi
add esp, 068h
ret
db 090h,090h,090h,090h,090h
.text ends
end
