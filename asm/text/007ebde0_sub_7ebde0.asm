.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwMatrixQueryRotate:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern unk_858ca0:byte
public sub_7ebde0
public loc_7ebe67
public loc_7ebe75
public loc_7ebe83
public loc_7ebe91
public loc_7ebee9
.text segment byte public use32 'CODE'
sub_7ebde0:
sub esp, 04Ch
mov ecx, dword ptr [esp + 018h]
push ebx
mov ebx, dword ptr [esp + 054h]
or ecx, 020003h
push esi
push edi
mov al, byte ptr [ebx]
mov dword ptr [esp + 040h], 03F800000h
test al, 1
mov dword ptr [esp + 02Ch], 03F800000h
mov dword ptr [esp + 018h], 03F800000h
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 024h], ecx
je short loc_7ebe67
mov eax, dword ptr [esp + 060h]
mov dword ptr [ebx + 4], eax
jmp short loc_7ebe75
loc_7ebe67:
mov esi, dword ptr [esp + 060h]
mov edi, dword ptr [ebx + 4]
mov ecx, 010h
rep movsd
loc_7ebe75:
test byte ptr [ebx], 2
je short loc_7ebe83
mov ecx, dword ptr [esp + 064h]
mov dword ptr [ebx + 8], ecx
jmp short loc_7ebe91
loc_7ebe83:
mov esi, dword ptr [esp + 064h]
mov edi, dword ptr [ebx + 8]
mov ecx, 010h
rep movsd
loc_7ebe91:
mov edx, dword ptr [ebx + 4]
lea eax, [esp + 018h]
push edx
push eax
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov ecx, dword ptr [ebx + 8]
push 2
lea edx, [esp + 024h]
push ecx
push edx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
lea eax, [esp + 020h]
lea esi, [ebx + 018h]
push eax
lea ecx, [ebx + 0Ch]
push esi
lea edx, [esp + 034h]
push ecx
push edx
call near ptr _RwMatrixQueryRotate
fld dword ptr [esi]
fcomp dword ptr ds:[unk_858ca0]
add esp, 024h
fnstsw ax
test ah, 5
jp short loc_7ebee9
mov eax, 1
pop edi
mov dword ptr [ebx + 01Ch], eax
mov eax, ebx
pop esi
pop ebx
add esp, 04Ch
ret
loc_7ebee9:
xor eax, eax
pop edi
mov dword ptr [ebx + 01Ch], eax
mov eax, ebx
pop esi
pop ebx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
