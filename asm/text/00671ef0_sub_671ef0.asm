.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZNK11CPedScanner20GetClosestPedInRangeEv:near
extern dummy_5FFEE0:near
extern fOne:byte
extern sub_4509a0:near
extern sub_66f4c0:near
extern unk_86fcbc:byte
public sub_671ef0
public loc_671f46
public loc_671f49
public loc_671fbd
public loc_671fc7
.text segment byte public use32 'CODE'
sub_671ef0:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
xor eax, eax
mov ax, word ptr [esi + 020h]
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [ecx]
mov ecx, offset ThePaths
push eax
push edx
lea eax, [esp + 01Ch]
push eax
call near ptr sub_4509a0
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 8], ecx
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], edx
je short loc_671f46
add eax, 030h
jmp short loc_671f49
loc_671f46:
lea eax, [esi + 4]
loc_671f49:
fld dword ptr [esp + 8]
fsub dword ptr [eax]
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_86fcbc]
fmul dword ptr ds:[unk_86fcbc]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_671fbd
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 0124h]
call near ptr _ZNK11CPedScanner20GetClosestPedInRangeEv
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, edi
call near ptr sub_66f4c0
test al, al
jne short loc_671fc7
mov esi, dword ptr [esi + 047Ch]
lea ecx, [esi + 0D4h]
call near ptr dummy_5FFEE0
push eax
lea edx, [esp + 0Ch]
push edx
mov ecx, edi
call near ptr sub_66f4c0
test al, al
jne short loc_671fc7
loc_671fbd:
pop edi
xor al, al
pop esi
add esp, 018h
ret 8
loc_671fc7:
pop edi
mov al, 1
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
