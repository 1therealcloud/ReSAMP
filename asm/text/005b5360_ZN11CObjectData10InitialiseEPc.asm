.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN11CObjectData14ms_aObjectInfoE:byte
extern _ZN11FxManager_c14FindFxSystemBPEPc:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aSFFFFFFFDDDDDF:byte
extern g_fxMan:byte
extern gravity:byte
extern gta_empty_string:byte
extern mode:byte
extern objectInfo:byte
extern sscanf:near
extern unk_858628:byte
extern unk_bb4a94:byte
extern unk_bb4a98:byte
extern unk_bb4a9c:byte
extern unk_bb4aa0:byte
extern unk_bb4aa4:byte
extern unk_bb4aa8:byte
extern unk_bb4aac:byte
extern unk_bb4aad:byte
extern unk_bb4aae:byte
extern unk_bb4ae0:byte
extern unk_bb4afe:byte
extern unk_bb4b30:byte
extern unk_bb4b4d:byte
extern unk_bb4b9d:byte
extern unk_bb4b9e:byte
extern unk_bb4bd0:byte
extern unk_bb4bed:byte
extern unk_bb4c20:byte
public _ZN11CObjectData10InitialiseEPc
public loc_5b5474
public loc_5b5536
public loc_5b55c7
public loc_5b55de
public loc_5b55f5
public loc_5b5610
public loc_5b575e
public loc_5b5762
public loc_5b5774
public loc_5b5793
public loc_5b57aa
public loc_5b57ab
.text segment byte public use32 'CODE'
_ZN11CObjectData10InitialiseEPc:
sub esp, 022Ch
push ebx
push esi
push edi
mov dword ptr ds:[_ZN11CObjectData14ms_aObjectInfoE], 047C34F80h
mov dword ptr ds:[unk_bb4a94], 047C34F80h
mov dword ptr ds:[unk_bb4a98], 03F7D70A4h
mov dword ptr ds:[unk_bb4a9c], 03DCCCCCDh
mov dword ptr ds:[unk_bb4aa0], 044C7FF7Eh
mov dword ptr ds:[unk_bb4aa4], 0
mov dword ptr ds:[unk_bb4aa8], 03F800000h
mov byte ptr ds:[unk_bb4aac], 0
mov byte ptr ds:[unk_bb4aad], 0
mov byte ptr ds:[unk_bb4aae], 2
mov ecx, 014h
mov esi, offset _ZN11CObjectData14ms_aObjectInfoE
mov edi, offset unk_bb4ae0
rep movsd
mov byte ptr ds:[unk_bb4afe], 0
mov ecx, 014h
mov esi, offset _ZN11CObjectData14ms_aObjectInfoE
mov edi, offset unk_bb4b30
rep movsd
mov al, 4
mov byte ptr ds:[unk_bb4b4d], al
mov ecx, 014h
mov esi, offset _ZN11CObjectData14ms_aObjectInfoE
mov edi, offset objectInfo
rep movsd
mov byte ptr ds:[unk_bb4b9d], al
mov byte ptr ds:[unk_bb4b9e], 0
mov ecx, 014h
mov esi, offset _ZN11CObjectData14ms_aObjectInfoE
mov edi, offset unk_bb4bd0
rep movsd
mov ebx, 5
push offset gta_empty_string
mov byte ptr ds:[unk_bb4bed], bl
call near ptr _ZN8CFileMgr6SetDirEPKc
mov eax, dword ptr [esp + 0240h]
push offset mode
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
push edi
mov dword ptr [esp + 03Ch], edi
mov dword ptr [esp + 024h], ebx
call near ptr _ZN11CFileLoader8LoadLineEi
mov edx, eax
add esp, 010h
test edx, edx
je near ptr loc_5b57ab
mov esi, offset unk_bb4c20
mov dword ptr [esp + 018h], 0190h
push ebp
loc_5b5474:
mov al, byte ptr [edx]
cmp al, 03Bh
je near ptr loc_5b5793
test al, al
je near ptr loc_5b5793
cmp al, 02Ah
je near ptr loc_5b57aa
xor eax, eax
lea ebp, [esi + 04Ch]
push ebp
mov ecx, 014h
mov edi, esi
rep stosd
lea ebx, [esi + 048h]
push ebx
lea eax, [esi + 044h]
push eax
lea eax, [esi + 040h]
push eax
lea eax, [esi + 03Ch]
push eax
lea eax, [esi + 038h]
push eax
lea eax, [esi + 034h]
push eax
lea eax, [esp + 058h]
push eax
lea eax, [esi + 02Ch]
push eax
lea eax, [esi + 028h]
push eax
lea eax, [esi + 024h]
push eax
lea eax, [esp + 058h]
push eax
lea eax, [esp + 058h]
push eax
lea eax, [esp + 058h]
push eax
lea eax, [esp + 070h]
push eax
lea eax, [esp + 05Ch]
push eax
lea edi, [esi + 018h]
push edi
lea eax, [esi + 014h]
push eax
lea eax, [esp + 07Ch]
push eax
lea eax, [esi + 0Ch]
push eax
lea eax, [esi + 8]
push eax
lea ecx, [esi + 4]
push ecx
push esi
lea ecx, [esp + 0198h]
push ecx
push offset aSFFFFFFFDDDDDF
push edx
call near ptr sscanf
mov eax, dword ptr [esp + 094h]
add esp, 068h
test eax, eax
mov dword ptr [esi + 030h], 0
mov byte ptr [esi + 020h], al
jle short loc_5b5536
lea edx, [esp + 03Ch]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14FindFxSystemBPEPc
mov dword ptr [esi + 030h], eax
loc_5b5536:
fld dword ptr ds:[unk_858628]
mov cl, byte ptr [esp + 038h]
fdiv dword ptr [esp + 034h]
mov al, byte ptr [esp + 020h]
mov dl, byte ptr [esp + 024h]
mov byte ptr [esi + 01Dh], cl
mov byte ptr [esi + 01Ch], al
mov al, byte ptr [esp + 028h]
lea ecx, [esp + 013Ch]
push 0
push ecx
mov byte ptr [esi + 01Eh], dl
mov byte ptr [esi + 01Fh], al
fmul dword ptr [esi]
fmul dword ptr ds:[gravity]
fstp dword ptr [esi + 010h]
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
mov dword ptr [esp + 014h], eax
je near ptr loc_5b5793
fld dword ptr [esi]
fcomp dword ptr ds:[_ZN11CObjectData14ms_aObjectInfoE]
fnstsw ax
test ah, 044h
jp short loc_5b55f5
fld dword ptr [edi]
fcomp dword ptr ds:[unk_bb4aa8]
fnstsw ax
test ah, 044h
jp short loc_5b55f5
mov dl, byte ptr [esi + 01Ch]
cmp dl, byte ptr ds:[unk_bb4aac]
jne short loc_5b55f5
mov al, byte ptr [esi + 01Dh]
mov cl, byte ptr ds:[unk_bb4aad]
db 03Ah,0C1h ; cmp al, cl
je short loc_5b55c7
cmp al, byte ptr ds:[unk_bb4b4d]
jne short loc_5b55f5
db 03Ah,0C1h ; cmp al, cl
jne short loc_5b55de
loc_5b55c7:
mov cl, byte ptr [esi + 01Eh]
xor eax, eax
test cl, cl
mov ecx, dword ptr [esp + 014h]
sete al
mov word ptr [ecx + 010h], ax
jmp near ptr loc_5b5793
loc_5b55de:
mov dl, byte ptr [esi + 01Eh]
mov eax, dword ptr [esp + 014h]
neg dl
sbb edx, edx
add edx, 3
mov word ptr [eax + 010h], dx
jmp near ptr loc_5b5793
loc_5b55f5:
mov eax, dword ptr [esp + 01Ch]
xor edx, edx
test eax, eax
mov byte ptr [esp + 013h], 0
jbe near ptr loc_5b5774
mov ecx, offset unk_bb4a94
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b5610:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_5b5793
fld dword ptr [esi]
fcomp dword ptr [ecx - 4]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [esi + 4]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [esi + 8]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [esi + 0Ch]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [esi + 010h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [esi + 014h]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [edi]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
mov al, byte ptr [esi + 01Ch]
cmp al, byte ptr [ecx + 018h]
jne near ptr loc_5b575e
mov al, byte ptr [esi + 01Dh]
cmp al, byte ptr [ecx + 019h]
jne near ptr loc_5b575e
mov al, byte ptr [esi + 01Eh]
cmp al, byte ptr [ecx + 01Ah]
jne near ptr loc_5b575e
mov al, byte ptr [esi + 01Fh]
cmp al, byte ptr [ecx + 01Bh]
jne near ptr loc_5b575e
mov al, byte ptr [esi + 020h]
cmp al, byte ptr [ecx + 01Ch]
jne near ptr loc_5b575e
fld dword ptr [esi + 024h]
fcomp dword ptr [ecx + 020h]
fnstsw ax
test ah, 044h
jp near ptr loc_5b575e
fld dword ptr [esi + 028h]
fcomp dword ptr [ecx + 024h]
fnstsw ax
test ah, 044h
jp short loc_5b575e
fld dword ptr [esi + 02Ch]
fcomp dword ptr [ecx + 028h]
fnstsw ax
test ah, 044h
jp short loc_5b575e
mov eax, dword ptr [esi + 030h]
cmp eax, dword ptr [ecx + 02Ch]
jne short loc_5b575e
fld dword ptr [esi + 034h]
fcomp dword ptr [ecx + 030h]
fnstsw ax
test ah, 044h
jp short loc_5b575e
fld dword ptr [esi + 038h]
fcomp dword ptr [ecx + 034h]
fnstsw ax
test ah, 044h
jp short loc_5b575e
fld dword ptr [esi + 03Ch]
fcomp dword ptr [ecx + 038h]
fnstsw ax
test ah, 044h
jp short loc_5b575e
fld dword ptr [esi + 040h]
fcomp dword ptr [ecx + 03Ch]
fnstsw ax
test ah, 044h
jp short loc_5b575e
fld dword ptr [esi + 044h]
fcomp dword ptr [ecx + 040h]
fnstsw ax
test ah, 044h
jp short loc_5b575e
mov eax, dword ptr [ebx]
cmp eax, dword ptr [ecx + 044h]
jne short loc_5b575e
mov al, byte ptr [ebp]
cmp al, byte ptr [ecx + 048h]
jne short loc_5b575e
mov eax, dword ptr [esp + 014h]
mov byte ptr [esp + 013h], 1
mov word ptr [eax + 010h], dx
jmp short loc_5b5762
loc_5b575e:
inc edx
add ecx, 050h
loc_5b5762:
cmp edx, dword ptr [esp + 018h]
jb near ptr loc_5b5610
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_5b5793
loc_5b5774:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
mov word ptr [ecx + 010h], ax
mov ecx, dword ptr [esp + 01Ch]
inc eax
add ecx, 050h
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], ecx
add esi, 050h
loc_5b5793:
mov edi, dword ptr [esp + 030h]
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov edx, eax
add esp, 4
test edx, edx
jne near ptr loc_5b5474
loc_5b57aa:
pop ebp
loc_5b57ab:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebx
add esp, 022Ch
ret
db 090h,090h
.text ends
end
