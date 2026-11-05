.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_6a3060:near
extern unk_858b8c:byte
public _ZN11CAutomobile18SetUpWheelColModelEP9CColModel
public loc_6a3264
public loc_6a326a
public loc_6a3292
.text segment byte public use32 'CODE'
_ZN11CAutomobile18SetUpWheelColModelEP9CColModel:
push -1
push offset _eh_handler_6a3060
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 04Ch
push ebx
mov ebx, ecx
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push ebp
mov dword ptr [esp + 8], ecx
push edi
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov cx, word ptr [ebx + 022h]
cmp cx, 0213h
mov edi, dword ptr [esp + 068h]
mov ebp, dword ptr [edi + 02Ch]
je near ptr loc_6a3292
cmp cx, 0214h
je near ptr loc_6a3292
cmp cx, 023Bh
je near ptr loc_6a3292
push esi
lea edx, [eax + 018h]
mov esi, dword ptr [edx]
lea ecx, [edi + 018h]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [edx + 8]
mov dword ptr [ecx + 8], esi
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov ecx, 6
mov esi, eax
rep movsd
xor edi, edi
mov dword ptr [esp + 054h], edi
mov dword ptr [esp + 058h], edi
mov eax, dword ptr [ebx + 065Ch]
push edi
add eax, 010h
push eax
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], edi
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov esi, dword ptr [esp + 010h]
fld dword ptr [esi + 040h]
push 0FFh
fmul dword ptr ds:[unk_858b8c]
push 0Dh
push 043h
lea ecx, [esp + 050h]
push ecx
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov edx, dword ptr [ebx + 0664h]
push edi
add edx, 010h
push edx
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858b8c]
push 0FFh
push 0Fh
push 043h
lea eax, [esp + 050h]
push eax
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
add ecx, 014h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [ebx + 0650h]
add ecx, 010h
push edi
push ecx
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 040h]
fmul dword ptr ds:[unk_858b8c]
push 0FFh
push 0Eh
push 043h
lea edx, [esp + 050h]
push edx
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
add ecx, 028h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov eax, dword ptr [ebx + 0658h]
push edi
add eax, 010h
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
push 0FFh
push 010h
fld dword ptr [esi + 044h]
push 043h
fmul dword ptr ds:[unk_858b8c]
lea ecx, [esp + 050h]
push ecx
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
add ecx, 03Ch
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov eax, dword ptr [ebx + 0660h]
cmp eax, edi
je short loc_6a3264
cmp dword ptr [ebx + 0654h], edi
je short loc_6a3264
push edi
add eax, 010h
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858b8c]
push 0FFh
push 0Fh
push 043h
lea edx, [esp + 050h]
push edx
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
add ecx, 050h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov eax, dword ptr [ebx + 0654h]
push edi
add eax, 010h
push eax
lea ecx, [esp + 01Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_858b8c]
push 0FFh
push 010h
push 043h
lea ecx, [esp + 050h]
push ecx
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
add ecx, 064h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov word ptr [ebp], 6
jmp short loc_6a326a
loc_6a3264:
mov word ptr [ebp], 4
loc_6a326a:
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop esi
pop edi
pop ebp
mov al, 1
pop ebx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr fs:[0], ecx
add esp, 058h
ret 4
loc_6a3292:
mov ecx, dword ptr [esp + 058h]
pop edi
pop ebp
xor al, al
pop ebx
mov dword ptr fs:[0], ecx
add esp, 058h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
