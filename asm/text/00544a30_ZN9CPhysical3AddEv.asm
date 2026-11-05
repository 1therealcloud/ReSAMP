.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _EntryInfoNodePool__allocate:near
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN7CEntity3AddEv:near
extern __ftol2:near
extern _eh_handler_544a30:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN9CPhysical3AddEv
public loc_544a68
public loc_544b20
public loc_544b40
public loc_544b6f
public loc_544b74
public loc_544b76
public loc_544ba2
public loc_544ba4
public loc_544bbb
public loc_544bc8
public loc_544bed
public loc_544c14
public loc_544c22
.text segment byte public use32 'CODE'
_ZN9CPhysical3AddEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_544a30
push eax
mov dword ptr fs:[0], esp
sub esp, 02Ch
push edi
mov edi, ecx
mov eax, dword ptr [edi + 01Ch]
test ah, 1
je short loc_544a68
call near ptr _ZN7CEntity3AddEv
pop edi
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr fs:[0], ecx
add esp, 038h
ret
loc_544a68:
mov eax, dword ptr [edi]
push ebx
push esi
lea ecx, [esp + 028h]
push ecx
mov ecx, edi
call dword ptr [eax + 024h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
mov dword ptr [esp + 024h], ebx
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
mov esi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 018h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, eax
cmp esi, ecx
mov eax, esi
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 014h], eax
jg near ptr loc_544c22
push ebp
mov ebp, dword ptr [esp + 024h]
jmp short loc_544b20
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_544b20:
cmp ebx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ebx
jg near ptr loc_544c14
and eax, 0Fh
shl eax, 4
mov dword ptr [esp + 01Ch], eax
jmp short loc_544b40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_544b40:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
and eax, 0Fh
add eax, edx
lea ebx, [eax + eax*2]
xor eax, eax
mov al, byte ptr [edi + 036h]
lea ebx, [ebx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
and eax, 7
sub eax, 2
je short loc_544b74
dec eax
je short loc_544b6f
dec eax
jne short loc_544b76
lea ebp, [ebx + 8]
jmp short loc_544b76
loc_544b6f:
lea ebp, [ebx + 4]
jmp short loc_544b76
loc_544b74:
mov ebp, ebx
loc_544b76:
push 014h
call near ptr _EntryInfoNodePool__allocate
mov esi, eax
add esp, 4
mov dword ptr [esp + 028h], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 044h], eax
je short loc_544bc8
push 0Ch
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_544ba2
mov dword ptr [eax], edi
jmp short loc_544ba4
loc_544ba2:
xor eax, eax
loc_544ba4:
mov dword ptr [eax + 8], 0
mov ecx, dword ptr [ebp]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [ebp]
test ecx, ecx
je short loc_544bbb
mov dword ptr [ecx + 8], eax
loc_544bbb:
mov dword ptr [ebp], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ebx
mov dword ptr [esi], ebp
mov eax, esi
loc_544bc8:
mov dword ptr [eax + 0Ch], 0
mov edx, dword ptr [edi + 0B0h]
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr [edi + 0B0h]
test ecx, ecx
mov dword ptr [esp + 044h], 0FFFFFFFFh
je short loc_544bed
mov dword ptr [ecx + 0Ch], eax
loc_544bed:
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edi + 0B0h], eax
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jle near ptr loc_544b40
mov ebx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 024h]
loc_544c14:
inc eax
cmp eax, ecx
mov dword ptr [esp + 018h], eax
jle near ptr loc_544b20
pop ebp
loc_544c22:
mov ecx, dword ptr [esp + 038h]
pop esi
pop ebx
pop edi
mov dword ptr fs:[0], ecx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
