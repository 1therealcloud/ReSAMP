.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_85a310:byte
extern unk_86f988:byte
extern unk_86f990:byte
public sub_65ef80
public loc_65f017
public loc_65f04d
public loc_65f063
public loc_65f070
public loc_65f07d
public loc_65f084
public loc_65f0ba
public loc_65f0c7
public loc_65f0d3
public loc_65f0df
public loc_65f0fb
public loc_65f10c
public loc_65f119
public loc_65f123
public loc_65f138
public loc_65f174
public loc_65f192
public loc_65f19e
public loc_65f1a8
public loc_65f1e4
public loc_65f228
public loc_65f24f
public loc_65f259
public loc_65f27a
public loc_65f2a3
public loc_65f2ec
public loc_65f30c
public loc_65f321
.text segment byte public use32 'CODE'
sub_65ef80:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 018h]
push edi
push 3
push eax
mov dword ptr [esp + 018h], ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 0
push ecx
mov dword ptr [esp + 030h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
push 1
push edx
mov ebp, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edi, eax
mov eax, dword ptr [esi + 018h]
push 2
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 0Ah
push ecx
mov ebx, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 046Ch]
add esp, 028h
test eax, 04000000h
je short loc_65f04d
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_65f04d
mov edx, dword ptr [esp + 010h]
fld dword ptr [edx + 020h]
fmul dword ptr ds:[unk_858b8c]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_65f017
fstp st(0)
fld dword ptr ds:[fOne]
loc_65f017:
mov ecx, dword ptr [esi + 047Ch]
fchs
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
push edx
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
loc_65f04d:
test byte ptr [esi + 0470h], 1
je short loc_65f084
test ebp, ebp
je short loc_65f063
push 0
mov ecx, ebp
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_65f063:
test edi, edi
je short loc_65f070
push 0
mov ecx, edi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_65f070:
test ebx, ebx
je short loc_65f07d
push 0
mov ecx, ebx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_65f07d:
and dword ptr [esi + 0470h], 0FFFFFFFEh
loc_65f084:
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
mov eax, dword ptr [esp + 020h]
jp short loc_65f0fb
test eax, eax
jne short loc_65f0ba
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push 040800000h
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_65f0ba:
test ebp, ebp
je short loc_65f0c7
mov eax, dword ptr [ebp]
push 1
mov ecx, ebp
call dword ptr [eax]
loc_65f0c7:
test edi, edi
je short loc_65f0d3
mov edx, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [edx]
loc_65f0d3:
test ebx, ebx
je short loc_65f0df
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_65f0df:
mov ecx, dword ptr [esp + 010h]
mov eax, 1
pop edi
mov dword ptr [esi + 0534h], eax
pop esi
pop ebp
mov dword ptr [ecx + 8], eax
pop ebx
add esp, 0Ch
ret 4
loc_65f0fb:
test eax, eax
je short loc_65f123
test ebp, ebp
je short loc_65f10c
push 0
mov ecx, ebp
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_65f10c:
test edi, edi
je short loc_65f119
push 0
mov ecx, edi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_65f119:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_65f123:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je short loc_65f138
mov dword ptr [ecx + 01Ch], 0C0800000h
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_65f138:
mov ecx, dword ptr [esp + 010h]
fld dword ptr [ecx + 020h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jp short loc_65f1a8
test ebp, ebp
jne short loc_65f174
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push ebp
push ecx
push edx
call near ptr CAnimManager__AddAnimation
mov ebp, eax
add esp, 0Ch
mov dword ptr [ebp + 018h], 0
mov dword ptr [ebp + 024h], 03F800000h
loc_65f174:
or byte ptr [ebp + 02Eh], 1
test edi, edi
mov dword ptr [ebp + 018h], 03F800000h
mov dword ptr [ebp + 01Ch], 0
je short loc_65f192
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
loc_65f192:
test ebx, ebx
je short loc_65f19e
mov edx, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [edx]
loc_65f19e:
mov edi, 4
jmp near ptr loc_65f30c
loc_65f1a8:
fld dword ptr [ecx + 020h]
fcomp qword ptr ds:[unk_86f990]
fnstsw ax
test ah, 041h
jp near ptr loc_65f259
test ebp, ebp
jne short loc_65f1e4
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push ebp
push ecx
push edx
call near ptr CAnimManager__AddAnimation
mov ebp, eax
add esp, 0Ch
mov dword ptr [ebp + 018h], 0
mov dword ptr [ebp + 024h], 03F800000h
loc_65f1e4:
or byte ptr [ebp + 02Eh], 1
fld dword ptr ds:[unk_858ca0]
test edi, edi
mov eax, dword ptr [esp + 010h]
fsub dword ptr [eax + 020h]
mov dword ptr [ebp + 01Ch], 0
fstp dword ptr [ebp + 018h]
jne short loc_65f228
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push 1
push ecx
push edx
call near ptr CAnimManager__AddAnimation
mov edi, eax
add esp, 0Ch
mov dword ptr [edi + 018h], 0
mov dword ptr [edi + 024h], 03F800000h
loc_65f228:
or byte ptr [edi + 02Eh], 1
test ebx, ebx
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax + 020h]
mov dword ptr [edi + 01Ch], 0
fsub dword ptr ds:[fOne]
fstp dword ptr [edi + 018h]
je short loc_65f24f
mov edx, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [edx]
loc_65f24f:
mov edi, 6
jmp near ptr loc_65f30c
loc_65f259:
fld dword ptr [ecx + 020h]
fcomp qword ptr ds:[unk_86f988]
fnstsw ax
test ah, 041h
jp near ptr loc_65f321
test ebp, ebp
je short loc_65f27a
mov edx, dword ptr [ebp]
push 1
mov ecx, ebp
call dword ptr [edx]
loc_65f27a:
test edi, edi
jne short loc_65f2a3
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 1
push eax
push ecx
call near ptr CAnimManager__AddAnimation
mov edi, eax
add esp, 0Ch
mov dword ptr [edi + 018h], 0
mov dword ptr [edi + 024h], 03F800000h
loc_65f2a3:
fld dword ptr ds:[unk_858b3c]
mov edx, dword ptr [esp + 010h]
mov ebp, 1
or word ptr [edi + 02Eh], bp
fsub dword ptr [edx + 020h]
test ebx, ebx
mov dword ptr [edi + 01Ch], 0
fstp dword ptr [edi + 018h]
jne short loc_65f2ec
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 2
push eax
push ecx
call near ptr CAnimManager__AddAnimation
mov ebx, eax
add esp, 0Ch
mov dword ptr [ebx + 018h], 0
mov dword ptr [ebx + 024h], 03F800000h
loc_65f2ec:
mov edx, dword ptr [esp + 010h]
or word ptr [ebx + 02Eh], bp
fld dword ptr [edx + 020h]
fsub dword ptr ds:[unk_858ca0]
mov dword ptr [ebx + 01Ch], 0
mov edi, 7
fstp dword ptr [ebx + 018h]
loc_65f30c:
mov ecx, esi
push edi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 0538h], edi
mov dword ptr [eax + 8], edi
loc_65f321:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
