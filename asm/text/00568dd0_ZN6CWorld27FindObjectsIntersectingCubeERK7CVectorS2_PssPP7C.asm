.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern sub_5650e0:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld27FindObjectsIntersectingCubeERK7CVectorS2_PssPP7CEntitybbbbb
public loc_568e76
public loc_568e84
public loc_568ea0
public loc_568ed0
public loc_568ed4
public loc_568ee8
public loc_568ef6
public loc_568f35
public loc_568f53
public loc_568f74
public loc_568f95
public loc_568fba
public loc_568fd3
public loc_568fe4
.text segment byte public use32 'CODE'
_ZN6CWorld27FindObjectsIntersectingCubeERK7CVectorS2_PssPP7CEntitybbbbb:
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 028h]
fld dword ptr [edi]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 01Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
mov ebp, dword ptr [esp + 034h]
fld dword ptr [ebp]
mov esi, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [ebp + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 034h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov dword ptr [esp + 010h], eax
jae short loc_568e76
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_568e84
loc_568e76:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_568e84:
mov ebx, dword ptr [esp + 030h]
cmp esi, dword ptr [esp + 010h]
mov ecx, esi
mov word ptr [ebx], 0
mov dword ptr [esp + 030h], ecx
jg near ptr loc_568fe4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_568ea0:
mov eax, dword ptr [esp + 014h]
cmp eax, dword ptr [esp + 02Ch]
mov edx, eax
mov dword ptr [esp + 028h], edx
jg near ptr loc_568fd3
xor eax, eax
test ecx, ecx
setle al
mov esi, ecx
and esi, 0Fh
dec eax
and eax, ecx
shl esi, 4
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], esi
jmp short loc_568ed4
loc_568ed0:
mov esi, dword ptr [esp + 018h]
loc_568ed4:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_568ee8
mov ecx, 077h
loc_568ee8:
mov eax, dword ptr [esp + 01Ch]
cmp eax, 077h
jl short loc_568ef6
mov eax, 077h
loc_568ef6:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
and eax, 0Fh
add eax, esi
lea esi, [eax + eax*2]
mov al, byte ptr [esp + 03Ch]
test al, al
mov dword ptr [esp + 020h], ecx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_568f35
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
push edx
push eax
push ebx
push ebp
push edi
push ecx
call near ptr sub_5650e0
add esp, 018h
loc_568f35:
mov al, byte ptr [esp + 040h]
test al, al
je short loc_568f53
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 034h]
push ecx
push edx
push ebx
push ebp
push edi
push esi
call near ptr sub_5650e0
add esp, 018h
loc_568f53:
mov al, byte ptr [esp + 044h]
test al, al
je short loc_568f74
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
push eax
push ecx
push ebx
push ebp
lea edx, [esi + 4]
push edi
push edx
call near ptr sub_5650e0
add esp, 018h
loc_568f74:
mov al, byte ptr [esp + 048h]
test al, al
je short loc_568f95
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
push eax
push ecx
push ebx
push ebp
push edi
add esi, 8
push esi
call near ptr sub_5650e0
add esp, 018h
loc_568f95:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_568fba
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ebx
push ebp
add ecx, 4
push edi
push ecx
call near ptr sub_5650e0
add esp, 018h
loc_568fba:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
inc edx
cmp edx, eax
mov dword ptr [esp + 028h], edx
jle near ptr loc_568ed0
mov ecx, dword ptr [esp + 030h]
loc_568fd3:
mov eax, dword ptr [esp + 010h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 030h], ecx
jle near ptr loc_568ea0
loc_568fe4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h
.text ends
end
