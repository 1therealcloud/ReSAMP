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
extern _ZN10CModelInfo23GetModelInfoFromHashKeyEjPi:near
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy:near
extern _ZdlPv:near
extern _Znwj:near
extern __vector_constructor:near
extern _eh_handler_4ce220:near
public _ZN20CAnimBlendAssocGroup18CreateAssociationsEPKc
public loc_4ce256
public loc_4ce25f
public loc_4ce265
public loc_4ce2ad
public loc_4ce2af
public loc_4ce2d0
public loc_4ce34b
public loc_4ce36f
public loc_4ce38f
.text segment byte public use32 'CODE'
_ZN20CAnimBlendAssocGroup18CreateAssociationsEPKc:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ce220
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
xor ebx, ebx
cmp ecx, ebx
push edi
je short loc_4ce265
mov edx, dword ptr [ecx - 4]
cmp edx, ebx
lea eax, [ecx - 4]
je short loc_4ce256
mov eax, dword ptr [ecx]
push 3
call dword ptr [eax]
jmp short loc_4ce25f
loc_4ce256:
push eax
call near ptr _ZdlPv
add esp, 4
loc_4ce25f:
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
loc_4ce265:
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov dword ptr [esi], eax
mov edi, dword ptr [eax + 018h]
lea edx, [edi + edi*4]
lea eax, [edx*4 + 4]
push eax
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 020h], eax
cmp eax, ebx
mov dword ptr [esp + 018h], ebx
je short loc_4ce2ad
push offset _85C6CC__destructor
push offset _85C6CC__constructor
push edi
lea ebp, [eax + 4]
push 014h
push ebp
mov dword ptr [eax], edi
call near ptr __vector_constructor
jmp short loc_4ce2af
loc_4ce2ad:
xor ebp, ebp
loc_4ce2af:
mov ecx, dword ptr [esi]
mov dword ptr [esi + 4], ebp
mov dword ptr [esi + 8], ebx
cmp dword ptr [ecx + 018h], ebx
mov dword ptr [esp + 018h], 0FFFFFFFFh
jle near ptr loc_4ce38f
mov dword ptr [esp + 020h], ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4ce2d0:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 014h]
add eax, ebx
lea ebp, [eax + eax*2]
mov eax, dword ptr [ebp*8 + _ZN12CAnimManager14ms_aAnimationsE]
lea ebp, [ebp*8 + _ZN12CAnimManager14ms_aAnimationsE]
push 0
push eax
call near ptr _ZN10CModelInfo23GetModelInfoFromHashKeyEjPi
add esp, 8
test eax, eax
je short loc_4ce36f
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 02Ch]
mov edi, eax
push edi
call near ptr _Z20RpAnimBlendClumpInitP7RpClump
mov ecx, dword ptr [esi + 4]
add esp, 4
push ebp
mov ebp, dword ptr [esp + 024h]
push edi
add ecx, ebp
call near ptr _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy
push edi
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4ce34b
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_4ce34b
push 0
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push edi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_4ce34b:
push edi
call near ptr _Z14RpClumpDestroyP7RpClump
mov cx, word ptr [esi + 0Ch]
mov edx, dword ptr [esi + 4]
add esp, 4
add cx, bx
mov word ptr [edx + ebp*1 + 6], cx
mov eax, dword ptr [esi + 4]
mov cx, word ptr [esi + 010h]
mov word ptr [eax + ebp*1 + 8], cx
loc_4ce36f:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
inc eax
mov dword ptr [esi + 8], eax
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 018h]
inc ebx
add ecx, 014h
cmp ebx, eax
mov dword ptr [esp + 020h], ecx
jl near ptr loc_4ce2d0
loc_4ce38f:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 018h]
pop edi
mov dword ptr [esi + 8], ecx
mov ecx, dword ptr [esp + 0Ch]
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
