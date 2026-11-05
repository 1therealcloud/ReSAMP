.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFrameOrthoNormalize:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag:near
extern unk_8ccc78:byte
extern unk_8ccc7c:byte
extern unk_b6ff90:byte
extern unk_b6ff94:byte
extern unk_b6ff98:byte
extern unk_b6ff9c:byte
extern unk_b6ffa0:byte
extern unk_b6ffa4:byte
extern unk_b6ffa8:byte
extern unk_b6ffac:byte
extern unk_b6ffb0:byte
extern unk_b6ffb4:byte
extern unk_b6ffb8:byte
extern unk_b6ffbc:byte
extern unk_b6ffc0:byte
public sub_50afa0
public loc_50afcb
public loc_50b070
public loc_50b09a
public loc_50b0c4
public loc_50b0ee
public loc_50b169
public loc_50b1ea
public loc_50b25b
public loc_50b2cc
public loc_50b372
.text segment byte public use32 'CODE'
sub_50afa0:
sub esp, 014h
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0954h]
mov esi, dword ptr [eax + 4]
mov al, byte ptr [esp + 020h]
mov dword ptr [esp + 0Ch], esi
add esi, 010h
test al, al
jne short loc_50afcb
push esi
lea ecx, [edi + 09BCh]
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
loc_50afcb:
mov edx, dword ptr [edi + 09A4h]
mov dword ptr [esi + 030h], edx
mov eax, dword ptr [edi + 09A8h]
mov dword ptr [esi + 034h], eax
mov edx, dword ptr [edi + 09ACh]
mov dword ptr [esi + 038h], edx
mov eax, dword ptr [edi + 0984h]
lea ecx, [esi + 030h]
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [edi + 0988h]
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [edi + 098Ch]
lea edx, [esi + 020h]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [edi + 0994h]
push ebx
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 0998h]
push ebp
lea ebp, [esi + 010h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [edi + 099Ch]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [edi + 0974h]
mov dword ptr [esi], eax
mov eax, dword ptr [edi + 0978h]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [edi + 097Ch]
mov dword ptr [esi + 8], eax
mov eax, dword ptr ds:[unk_b6ffc0]
test al, 1
jne short loc_50b070
or eax, 1
mov dword ptr ds:[unk_b6ffc0], eax
mov dword ptr ds:[unk_b6ffb4], 0C7C34F80h
mov dword ptr ds:[unk_b6ffb8], 0C7C34F80h
mov dword ptr ds:[unk_b6ffbc], 0C7C34F80h
loc_50b070:
test al, 2
jne short loc_50b09a
or eax, 2
mov dword ptr ds:[unk_b6ffc0], eax
mov dword ptr ds:[unk_b6ffa8], 0C7C34F80h
mov dword ptr ds:[unk_b6ffac], 0C7C34F80h
mov dword ptr ds:[unk_b6ffb0], 0C7C34F80h
loc_50b09a:
test al, 4
jne short loc_50b0c4
or eax, 4
mov dword ptr ds:[unk_b6ffc0], eax
mov dword ptr ds:[unk_b6ff9c], 0C7C34F80h
mov dword ptr ds:[unk_b6ffa0], 0C7C34F80h
mov dword ptr ds:[unk_b6ffa4], 0C7C34F80h
loc_50b0c4:
test al, 8
jne short loc_50b0ee
or eax, 8
mov dword ptr ds:[unk_b6ffc0], eax
mov dword ptr ds:[unk_b6ff90], 0C7C34F80h
mov dword ptr ds:[unk_b6ff94], 0C7C34F80h
mov dword ptr ds:[unk_b6ff98], 0C7C34F80h
loc_50b0ee:
fld dword ptr ds:[unk_b6ffb4]
mov eax, ecx
mov ebx, dword ptr [eax]
mov dword ptr [esp + 018h], ebx
fsub dword ptr [esp + 018h]
mov ebx, dword ptr [eax + 4]
fld dword ptr ds:[unk_b6ffb8]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ebx
fsub dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b6ffbc]
mov dword ptr [esp + 020h], eax
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_8ccc7c]
fmul dword ptr ds:[unk_8ccc7c]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_50b169
mov ebx, dword ptr ds:[unk_b6ffb4]
mov eax, ecx
mov dword ptr [eax], ebx
mov ebx, dword ptr ds:[unk_b6ffb8]
mov dword ptr [eax + 4], ebx
mov ebx, dword ptr ds:[unk_b6ffbc]
mov dword ptr [eax + 8], ebx
loc_50b169:
fld dword ptr ds:[unk_b6ffa8]
mov eax, edx
mov ebx, dword ptr [eax]
mov dword ptr [esp + 018h], ebx
fsub dword ptr [esp + 018h]
mov ebx, dword ptr [eax + 4]
fld dword ptr ds:[unk_b6ffac]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ebx
fsub dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b6ffb0]
mov dword ptr [esp + 020h], eax
fsub dword ptr [esp + 020h]
fld dword ptr ds:[unk_8ccc78]
fmul dword ptr ds:[unk_8ccc78]
fstp dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_50b1ea
mov ebx, dword ptr ds:[unk_b6ffa8]
mov eax, edx
mov dword ptr [eax], ebx
mov ebx, dword ptr ds:[unk_b6ffac]
mov dword ptr [eax + 4], ebx
mov ebx, dword ptr ds:[unk_b6ffb0]
mov dword ptr [eax + 8], ebx
loc_50b1ea:
fld dword ptr ds:[unk_b6ff9c]
mov eax, ebp
mov ebx, dword ptr [eax]
mov dword ptr [esp + 018h], ebx
fsub dword ptr [esp + 018h]
mov ebx, dword ptr [eax + 4]
fld dword ptr ds:[unk_b6ffa0]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ebx
fsub dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b6ffa4]
mov dword ptr [esp + 020h], eax
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_50b25b
mov ebx, dword ptr ds:[unk_b6ff9c]
mov eax, ebp
mov dword ptr [eax], ebx
mov ebx, dword ptr ds:[unk_b6ffa0]
mov dword ptr [eax + 4], ebx
mov ebx, dword ptr ds:[unk_b6ffa4]
mov dword ptr [eax + 8], ebx
loc_50b25b:
fld dword ptr ds:[unk_b6ff90]
mov eax, esi
mov ebx, dword ptr [eax]
mov dword ptr [esp + 018h], ebx
fsub dword ptr [esp + 018h]
mov ebx, dword ptr [eax + 4]
fld dword ptr ds:[unk_b6ff94]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ebx
fsub dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b6ff98]
mov dword ptr [esp + 020h], eax
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_50b2cc
mov ebx, dword ptr ds:[unk_b6ff90]
mov eax, esi
mov dword ptr [eax], ebx
mov ebx, dword ptr ds:[unk_b6ff94]
mov dword ptr [eax + 4], ebx
mov ebx, dword ptr ds:[unk_b6ff98]
mov dword ptr [eax + 8], ebx
loc_50b2cc:
mov eax, dword ptr [ecx]
mov dword ptr ds:[unk_b6ffb4], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr ds:[unk_b6ffb8], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr ds:[unk_b6ffbc], ecx
mov eax, dword ptr [edx]
mov dword ptr ds:[unk_b6ffa8], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr ds:[unk_b6ffac], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr ds:[unk_b6ffb0], edx
mov eax, dword ptr [ebp]
mov dword ptr ds:[unk_b6ff9c], eax
mov ecx, dword ptr [ebp + 4]
mov dword ptr ds:[unk_b6ffa0], ecx
mov edx, dword ptr [ebp + 8]
mov dword ptr ds:[unk_b6ffa4], edx
mov eax, esi
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_b6ff90], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_b6ff94], edx
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr ds:[unk_b6ff98], eax
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov ebx, dword ptr [esp + 018h]
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
push ebx
call near ptr _RwFrameOrthoNormalize
mov al, byte ptr [edi + 0971h]
add esp, 0Ch
test al, al
pop ebp
pop ebx
je short loc_50b372
mov al, byte ptr [esp + 020h]
test al, al
jne short loc_50b372
push esi
lea ecx, [edi + 09BCh]
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
mov byte ptr [edi + 0971h], 0
loc_50b372:
pop edi
pop esi
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
