.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN6CWorld25ProcessVerticalLineSectorER7CSectorR13CRepeatSectorRK8CColLineR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_b7cd60:byte
public _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
public loc_5674f7
public loc_567505
public loc_567590
public loc_5675a4
.text segment byte public use32 'CODE'
_ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:
sub esp, 02Ch
nop
cmp word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], -1
jae short loc_5674f7
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_567505
loc_5674f7:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_567505:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
mov dword ptr ds:[unk_b7cd60], 0
fld dword ptr [edi]
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 018h], ecx
xor ecx, ecx
mov ebp, ebx
and ebp, 0Fh
mov esi, eax
and esi, 0Fh
test ebx, ebx
setle cl
mov dword ptr [esp + 014h], edx
dec ecx
and ecx, ebx
cmp ecx, 077h
mov dword ptr [esp + 040h], ecx
jl short loc_567590
mov dword ptr [esp + 040h], 077h
loc_567590:
xor ebx, ebx
test eax, eax
setle bl
dec ebx
and ebx, eax
cmp ebx, 077h
jl short loc_5675a4
mov ebx, 077h
loc_5675a4:
mov edx, dword ptr [esp + 068h]
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 060h]
push edx
mov edx, dword ptr [esp + 060h]
push eax
mov eax, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 060h]
push edx
mov edx, dword ptr [esp + 060h]
push eax
mov eax, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 060h]
push edx
push eax
push ecx
lea edx, [esp + 034h]
push edx
push edi
lea ecx, [esp + 048h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebx, ebx, 078h
mov edi, dword ptr [esp + 064h]
push eax
shl esi, 4
add esi, ebp
lea eax, [esi + esi*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebx, edi
push ecx
lea edx, [ebx*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr _ZN6CWorld25ProcessVerticalLineSectorER7CSectorR13CRepeatSectorRK8CColLineR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 030h
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
