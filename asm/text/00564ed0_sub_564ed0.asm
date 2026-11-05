.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern sub_5635c0:near
extern unk_858b48:byte
extern unk_858b4c:byte
public sub_564ed0
public loc_564f5b
public loc_564f69
public loc_564f97
public loc_564fb0
public loc_564fde
public loc_564ff4
.text segment byte public use32 'CODE'
sub_564ed0:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 018h]
fld dword ptr [ebx]
push ebp
fsub dword ptr [esp + 020h]
push esi
push edi
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
fld dword ptr [ebx + 4]
fsub dword ptr [esp + 028h]
mov dword ptr [esp + 024h], eax
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
fld dword ptr [esp + 028h]
fadd dword ptr [ebx]
mov ebp, eax
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
fld dword ptr [esp + 028h]
fadd dword ptr [ebx + 4]
mov edi, eax
mov dword ptr [esp + 018h], edi
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov esi, eax
jae short loc_564f5b
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_564f69
loc_564f5b:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_564f69:
cmp ebp, esi
mov eax, dword ptr [esp + 030h]
mov word ptr [eax], 0
jg short loc_564ff4
mov edx, dword ptr [esp + 024h]
mov ecx, ebp
imul ecx, ecx, 01Eh
add ecx, edx
sub esi, ebp
mov ebp, dword ptr [esp + 038h]
lea edx, [ecx*4 + _ZN6CWorld15ms_aLodPtrListsE]
inc esi
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], esi
loc_564f97:
mov eax, dword ptr [esp + 024h]
cmp eax, edi
jg short loc_564fde
mov esi, dword ptr [esp + 010h]
mov ecx, eax
sub edi, ecx
inc edi
jmp short loc_564fb0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_564fb0:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
push ebp
push eax
mov eax, dword ptr [esp + 030h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push eax
push ebx
push esi
push ecx
call near ptr sub_5635c0
add esp, 020h
add esi, 4
dec edi
jne short loc_564fb0
mov edi, dword ptr [esp + 018h]
loc_564fde:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add ecx, 078h
dec eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
jne short loc_564f97
loc_564ff4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
