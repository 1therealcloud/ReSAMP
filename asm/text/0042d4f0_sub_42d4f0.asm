.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern MI_ROADBLOCKFUCKEDCAR1:byte
extern MI_ROADBLOCKFUCKEDCAR2:byte
extern MI_ROADWORKBARRIER1:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern fZero:byte
extern sub_412a80:near
extern sub_426220:near
extern unk_85862c:byte
extern unk_858b3c:byte
public sub_42d4f0
public loc_42d510
public loc_42d553
public loc_42d5b8
public loc_42d5e3
public loc_42d615
public loc_42d63e
public loc_42d65f
public loc_42d66a
public loc_42d66f
.text segment byte public use32 'CODE'
sub_42d4f0:
mov eax, dword ptr [esp + 4]
sub esp, 018h
push ebp
mov ebp, dword ptr [eax]
test ebp, ebp
je near ptr loc_42d66a
push ebx
push esi
mov esi, dword ptr [esp + 02Ch]
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_42d510:
mov ebx, dword ptr [ebp]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ebx + 02Ch], ax
mov ebp, dword ptr [ebp + 4]
je near ptr loc_42d65f
mov word ptr [ebx + 02Ch], ax
movsx eax, word ptr [ebx + 022h]
movzx ecx, word ptr ds:[MI_ROADWORKBARRIER1]
cmp eax, ecx
je short loc_42d553
movzx edx, word ptr ds:[MI_ROADBLOCKFUCKEDCAR1]
cmp eax, edx
je short loc_42d553
movzx ecx, word ptr ds:[MI_ROADBLOCKFUCKEDCAR2]
cmp eax, ecx
jne near ptr loc_42d65f
loc_42d553:
lea edx, [esp + 010h]
push edx
mov ecx, ebx
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne near ptr loc_42d65f
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp near ptr loc_42d65f
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne near ptr loc_42d65f
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 5
jp near ptr loc_42d65f
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_42d5b8
lea eax, [esi + 4]
loc_42d5b8:
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fabs
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp near ptr loc_42d65f
test ecx, ecx
lea edx, [ecx + 030h]
jne near ptr loc_42d66f
lea edx, [esi + 4]
lea eax, [esi + 4]
loc_42d5e3:
mov edi, dword ptr [esp + 014h]
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push edi
mov edi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 010h]
push edi
push ecx
push edx
push eax
call near ptr sub_412a80
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esi + 014h]
add esp, 018h
test eax, eax
lea edi, [eax + 030h]
jne short loc_42d615
lea edi, [esi + 4]
loc_42d615:
lea ecx, [esp + 01Ch]
push ecx
mov ecx, esi
call near ptr CPlaceable__getTopVector
fld dword ptr [esp + 02Ch]
fmul dword ptr [eax + 8]
fadd dword ptr [edi + 8]
fsubr dword ptr [esp + 018h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42d63e
fchs
loc_42d63e:
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_42d65f
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 044h]
push edx
push eax
push esi
push ebx
call near ptr sub_426220
add esp, 010h
loc_42d65f:
test ebp, ebp
jne near ptr loc_42d510
pop edi
pop esi
pop ebx
loc_42d66a:
pop ebp
add esp, 018h
ret
loc_42d66f:
lea eax, [ecx + 030h]
jmp near ptr loc_42d5e3
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
