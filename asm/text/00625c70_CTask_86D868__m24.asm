.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern _sub_620C30:near
extern sub_44e480:near
extern unk_858ca4:byte
extern unk_858fc8:byte
public CTask_86D868__m24
public loc_625ce0
public loc_625cf6
public loc_625d35
public loc_625d45
public loc_625d52
public loc_625d5e
public loc_625d61
public loc_625d6b
public loc_625dd9
public loc_625def
public loc_625e07
.text segment byte public use32 'CODE'
CTask_86D868__m24:
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov ebx, ecx
mov ecx, edi
mov byte ptr [ebx + 0Ch], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov ebp, 9
je short loc_625cf6
cmp dword ptr [ebx + 010h], ebp
jle short loc_625cf6
push 0
call near ptr _ZN4CPad6GetPadEi
mov esi, eax
add esp, 4
cmp word ptr [esi + 010Eh], 0
jne short loc_625cf6
mov ecx, esi
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne short loc_625ce0
cmp word ptr [esi], 0
jne short loc_625ce0
cmp word ptr [esi + 2], 0
jne short loc_625ce0
cmp word ptr [esi + 010h], 0
jne short loc_625ce0
cmp word ptr [esi + 012h], 0
jne short loc_625ce0
cmp word ptr [esi + 014h], 0
jne short loc_625ce0
cmp word ptr [esi + 016h], 0
je short loc_625cf6
loc_625ce0:
push 0C8h
mov ecx, ebx
call near ptr _sub_620C30
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
loc_625cf6:
cmp dword ptr [ebx + 020h], 3
jne near ptr loc_625e07
test dword ptr [edi + 0470h], 04000000h
je near ptr loc_625def
mov eax, dword ptr [ebx + 010h]
cmp eax, 01Bh
je short loc_625d35
cmp eax, 019h
je short loc_625d35
cmp eax, 018h
jne near ptr loc_625def
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_625def
loc_625d35:
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea ebp, [ecx + 030h]
jne short loc_625d45
lea ebp, [eax + 4]
loc_625d45:
mov edx, dword ptr [edi + 014h]
test edx, edx
lea esi, [edx + 030h]
jne short loc_625d52
lea esi, [edi + 4]
loc_625d52:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_625d5e
add ecx, 030h
jmp short loc_625d61
loc_625d5e:
lea ecx, [eax + 4]
loc_625d61:
test edx, edx
lea eax, [edx + 030h]
jne short loc_625d6b
lea eax, [edi + 4]
loc_625d6b:
fld dword ptr [ecx]
lea ecx, [esp + 010h]
fsub dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [ebp + 4]
fsub dword ptr [esi + 4]
fstp dword ptr [esp + 014h]
call near ptr sub_44e480
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858fc8]
mov edx, dword ptr [edi + 046Ch]
and edx, 0FFFFFFFEh
sub esp, 0Ch
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
fld dword ptr [esp + 020h]
mov eax, esp
fmul dword ptr ds:[unk_858fc8]
mov dword ptr [eax], ecx
mov dword ptr [edi + 046Ch], edx
mov dword ptr [esp + 02Ch], 040A00000h
mov ecx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_625dd9:
push 0D0h
mov ecx, ebx
call near ptr _sub_620C30
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
loc_625def:
cmp dword ptr [ebx + 010h], ebp
jge short loc_625e07
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 5
jnp short loc_625dd9
loc_625e07:
push 03F0h
mov ecx, ebx
call near ptr _sub_620C30
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h
.text ends
end
