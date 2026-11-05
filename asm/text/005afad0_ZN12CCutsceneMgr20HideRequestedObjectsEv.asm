.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern sub_564c70:near
extern unk_bc20d0:byte
extern unk_bc2968:byte
extern unk_bc3ff8:byte
public _ZN12CCutsceneMgr20HideRequestedObjectsEv
public loc_5afb00
public loc_5afb65
public loc_5afb9d
public loc_5afba7
public loc_5afbb5
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr20HideRequestedObjectsEv:
mov eax, dword ptr ds:[unk_bc3ff8]
sub esp, 094h
test eax, eax
mov dword ptr ds:[unk_bc3ff8], 0
jle near ptr loc_5afbb5
push ebx
push ebp
push esi
push edi
mov edi, offset unk_bc20d0
mov ebp, eax
mov ebx, 0FFFFFF7Fh
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5afb00:
lea eax, [esp + 014h]
push eax
lea ecx, [edi + 0Ch]
push ecx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
je near ptr loc_5afba7
fld dword ptr [edi + 4]
mov edx, dword ptr [edi]
push 1
push 1
push 0
push 0
push 1
lea eax, [esp + 038h]
push eax
mov eax, dword ptr [esp + 02Ch]
push 020h
lea ecx, [esp + 02Ch]
push ecx
push 1
mov dword ptr [esp + 03Ch], edx
push 03FC00000h
lea edx, [esp + 040h]
fstp dword ptr [esp + 044h]
fld dword ptr [edi + 8]
push edx
fstp dword ptr [esp + 04Ch]
push eax
call near ptr sub_564c70
xor esi, esi
add esp, 030h
cmp word ptr [esp + 010h], si
jle short loc_5afba7
loc_5afb65:
mov ecx, dword ptr [esp + esi*4 + 024h]
mov edx, dword ptr [ecx + 01Ch]
shr edx, 7
test dl, 1
je short loc_5afb9d
mov eax, dword ptr ds:[unk_bc3ff8]
lea eax, [eax*4 + unk_bc2968]
push eax
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr ds:[unk_bc3ff8]
mov eax, dword ptr [eax*4 + unk_bc2968]
and dword ptr [eax + 01Ch], ebx
inc dword ptr ds:[unk_bc3ff8]
loc_5afb9d:
movsx ecx, word ptr [esp + 010h]
inc esi
cmp esi, ecx
jl short loc_5afb65
loc_5afba7:
add edi, 02Ch
dec ebp
jne near ptr loc_5afb00
pop edi
pop esi
pop ebp
pop ebx
loc_5afbb5:
add esp, 094h
ret
db 090h,090h,090h,090h
.text ends
end
