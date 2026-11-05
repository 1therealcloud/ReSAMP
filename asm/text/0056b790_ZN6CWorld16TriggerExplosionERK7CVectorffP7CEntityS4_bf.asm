.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld26TriggerExplosionSectorListER8CPtrListRK7CVectorffP7CEntityS6_bf:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld16TriggerExplosionERK7CVectorffP7CEntityS4_bf
public loc_56b841
public loc_56b857
public loc_56b860
public loc_56b8f9
public loc_56b907
.text segment byte public use32 'CODE'
_ZN6CWorld16TriggerExplosionERK7CVectorffP7CEntityS4_bf:
sub esp, 010h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 020h]
fld dword ptr [edi]
sub esp, 8
fsub dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fsub dword ptr [esp + 02Ch]
mov ebx, eax
mov dword ptr [esp + 020h], ebx
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fadd dword ptr [edi]
mov esi, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fadd dword ptr [edi + 4]
mov dword ptr [esp + 028h], eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp esi, eax
mov ecx, esi
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 0Ch], ecx
jg near ptr loc_56b907
push ebp
mov ebp, dword ptr [esp + 03Ch]
loc_56b841:
cmp ebx, dword ptr [esp + 024h]
jg near ptr loc_56b8f9
and ecx, 0Fh
shl ecx, 4
mov dword ptr [esp + 014h], ecx
jmp short loc_56b860
loc_56b857:
mov ecx, dword ptr [esp + 014h]
jmp short loc_56b860
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56b860:
mov edx, dword ptr [esp + 030h]
mov eax, ebx
and eax, 0Fh
add eax, ecx
mov ecx, dword ptr [esp + 034h]
push ebp
lea esi, [eax + eax*2]
mov eax, dword ptr [esp + 03Ch]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
push ecx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edi
push esi
call near ptr _ZN6CWorld26TriggerExplosionSectorListER8CPtrListRK7CVectorffP7CEntityS6_bf
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 050h]
push ebp
push edx
mov edx, dword ptr [esp + 054h]
push eax
mov eax, dword ptr [esp + 054h]
push ecx
push edx
push eax
lea ecx, [esi + 4]
push edi
push ecx
call near ptr _ZN6CWorld26TriggerExplosionSectorListER8CPtrListRK7CVectorffP7CEntityS6_bf
mov edx, dword ptr [esp + 078h]
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 070h]
add esp, 040h
push ebp
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
push edx
push eax
push edi
add esi, 8
push esi
call near ptr _ZN6CWorld26TriggerExplosionSectorListER8CPtrListRK7CVectorffP7CEntityS6_bf
mov eax, dword ptr [esp + 044h]
add esp, 020h
inc ebx
cmp ebx, eax
jle near ptr loc_56b857
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
loc_56b8f9:
inc ecx
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
jle near ptr loc_56b841
pop ebp
loc_56b907:
pop edi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h
.text ends
end
