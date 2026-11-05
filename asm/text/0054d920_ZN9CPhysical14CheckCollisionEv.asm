.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN9CPhysical26ProcessCollisionSectorListEii:near
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _floor:near
extern sub_601180:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN9CPhysical14CheckCollisionEv
public loc_54d973
public loc_54d9af
public loc_54d9b6
public loc_54d9ca
public loc_54d9d8
public loc_54da70
public loc_54da80
public loc_54da96
public loc_54da9b
public loc_54daa5
.text segment byte public use32 'CODE'
_ZN9CPhysical14CheckCollisionEv:
sub esp, 018h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
push edi
mov edi, dword ptr [esi + 01Ch]
and edi, 0FFFFFFFDh
and al, 7
cmp al, 3
mov dword ptr [esi + 01Ch], edi
jne short loc_54d9b6
mov ecx, dword ptr [esi + 0FCh]
test ecx, ecx
jne short loc_54d973
test dword ptr [esi + 040h], 019000h
jne short loc_54d973
test byte ptr [esi + 046Ch], 1
mov dword ptr [esi + 0568h], 0
je short loc_54d973
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFFFEh
or ecx, 2
mov dword ptr [esi + 046Ch], ecx
loc_54d973:
cmp al, 3
jne short loc_54d9b6
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_54d9b6
mov ecx, dword ptr [esi + 047Ch]
call near ptr sub_601180
test eax, eax
je short loc_54d9b6
mov ecx, dword ptr [esi + 047Ch]
call near ptr sub_601180
mov al, byte ptr [eax + 0Eh]
cmp al, 1
je short loc_54d9af
cmp al, 2
je short loc_54d9af
cmp al, 3
je short loc_54d9af
cmp al, 5
jne short loc_54d9b6
loc_54d9af:
or dword ptr [esi + 040h], 01000h
loc_54d9b6:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_54d9ca
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_54d9d8
loc_54d9ca:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_54d9d8:
mov edx, dword ptr [esi]
lea eax, [esp + 018h]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 018h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b38]
mov ebp, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebp, eax
mov dword ptr [esp + 014h], eax
jg short loc_54da9b
mov edi, edi
loc_54da70:
mov edi, dword ptr [esp + 010h]
mov ecx, edi
cmp ecx, ebx
jg short loc_54da96
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_54da80:
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical26ProcessCollisionSectorListEii
test al, al
jne short loc_54daa5
inc edi
cmp edi, ebx
jle short loc_54da80
mov eax, dword ptr [esp + 014h]
loc_54da96:
inc ebp
cmp ebp, eax
jle short loc_54da70
loc_54da9b:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 018h
ret
loc_54daa5:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 018h
ret
db 090h
.text ends
end
