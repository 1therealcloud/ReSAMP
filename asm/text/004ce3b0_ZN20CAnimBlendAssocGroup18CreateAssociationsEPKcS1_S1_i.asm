.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _85C6CC__constructor:near
extern _85C6CC__destructor:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z20RpAnimBlendClumpInitP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:near
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN20CAnimBlendAssocGroup18CreateAssociationsEPKc:near
extern _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _Znwj:near
extern __vector_constructor:near
extern _eh_handler_4ce3b0:near
extern sub_4cdff0:near
extern unk_aae948:byte
public _ZN20CAnimBlendAssocGroup18CreateAssociationsEPKcS1_S1_i
public loc_4ce3f3
public loc_4ce3ff
public loc_4ce449
public loc_4ce44b
public loc_4ce470
public loc_4ce4a0
public loc_4ce4bd
public loc_4ce557
public loc_4ce590
public loc_4ce5a6
.text segment byte public use32 'CODE'
_ZN20CAnimBlendAssocGroup18CreateAssociationsEPKcS1_S1_i:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ce3b0
push eax
mov eax, dword ptr [esp + 018h]
mov dword ptr fs:[0], esp
sub esp, 8
push ebp
xor ebp, ebp
cmp eax, ebp
push esi
mov esi, ecx
jne short loc_4ce3f3
mov eax, dword ptr [esp + 020h]
push eax
call near ptr _ZN20CAnimBlendAssocGroup18CreateAssociationsEPKc
pop esi
pop ebp
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 010h
loc_4ce3f3:
cmp dword ptr [esi + 4], ebp
je short loc_4ce3ff
mov ecx, esi
call near ptr sub_4cdff0
loc_4ce3ff:
mov ecx, dword ptr [esp + 020h]
push ebx
push edi
push ecx
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov dword ptr [esi], eax
mov edi, dword ptr [eax + 018h]
lea edx, [edi + edi*4]
lea eax, [edx*4 + 4]
push eax
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 028h], eax
cmp eax, ebp
mov dword ptr [esp + 020h], ebp
je short loc_4ce449
push offset _85C6CC__destructor
push offset _85C6CC__constructor
push edi
lea ebx, [eax + 4]
push 014h
push ebx
mov dword ptr [eax], edi
call near ptr __vector_constructor
jmp short loc_4ce44b
loc_4ce449:
xor ebx, ebx
loc_4ce44b:
mov ecx, dword ptr [esi]
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebp
mov eax, dword ptr [ecx + 018h]
xor edx, edx
cmp eax, ebp
mov dword ptr [esp + 020h], 0FFFFFFFFh
mov dword ptr [esp + 028h], edx
jle near ptr loc_4ce5a6
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4ce470:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 014h]
mov ebx, dword ptr [esp + 02Ch]
add eax, edx
lea edx, [eax + eax*2]
lea eax, [edx*8 + _ZN12CAnimManager14ms_aAnimationsE]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 018h]
or edi, 0FFFFFFFFh
xor ebp, ebp
test eax, eax
jle near ptr loc_4ce590
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4ce4a0:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ecx]
push ebx
mov dword ptr [esp + 018h], edx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 018h]
add esp, 4
cmp eax, ecx
jne short loc_4ce4bd
mov edi, ebp
loc_4ce4bd:
add ebx, dword ptr [esp + 034h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 018h]
inc ebp
cmp ebp, ecx
jl short loc_4ce4a0
cmp edi, -1
je near ptr loc_4ce590
imul edi, dword ptr [esp + 034h]
mov ebp, dword ptr [esp + 030h]
push 0
add edi, ebp
push edi
mov dword ptr ds:[unk_aae948], 0
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
je near ptr loc_4ce590
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 02Ch]
mov edi, eax
push edi
call near ptr _Z20RpAnimBlendClumpInitP7RpClump
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esi + 4]
add esp, 4
push eax
mov eax, dword ptr [esi + 8]
lea ecx, [eax + eax*4]
push edi
lea ecx, [edx + ecx*4]
call near ptr _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy
push edi
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4ce557
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_4ce557
push 0
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push edi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_4ce557:
push edi
call near ptr _Z14RpClumpDestroyP7RpClump
mov eax, dword ptr [esi + 8]
mov cx, word ptr [esi + 0Ch]
add cx, word ptr [esp + 02Ch]
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 4]
mov word ptr [eax + edx*4 + 6], cx
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
lea ecx, [eax + eax*4]
mov ax, word ptr [esi + 010h]
mov word ptr [edx + ecx*4 + 8], ax
mov eax, dword ptr [esi + 8]
add esp, 4
inc eax
mov dword ptr [esi + 8], eax
loc_4ce590:
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 018h]
inc edx
cmp edx, eax
mov dword ptr [esp + 028h], edx
jl near ptr loc_4ce470
loc_4ce5a6:
mov ecx, dword ptr [esp + 018h]
pop edi
pop ebx
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 014h
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end
