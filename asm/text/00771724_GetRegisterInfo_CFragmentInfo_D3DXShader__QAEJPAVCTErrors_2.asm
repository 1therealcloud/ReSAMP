.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z:near
extern ?GetUsageAndIndex@D3DXShader@@YGJPBDPAE1@Z:near
extern aAddressingOp_0:byte
extern aAddressingOper:byte
extern aB_:byte
extern aC_:byte
extern aConstantRegi_0:byte
extern aConstantRegist:byte
extern aI_:byte
extern aInvalidInputRe:byte
extern aInvalidRegiste:byte
extern aR_:byte
extern aSIsNotAValidRe:byte
extern aV_:byte
extern sub_783cf8:near
public ?GetRegisterInfo@CFragmentInfo@D3DXShader@@QAEJPAVCTErrors@2@PAVCFragmentConstants@2@PAUD3DXTOKEN@2@PBDPAVCNode@2@PAK55@Z
public loc_771733
public loc_771764
public loc_77179d
public loc_7717b8
public loc_7717cb
public loc_7717d5
public loc_7717eb
public loc_7717fd
public loc_771821
public loc_771837
public loc_77184c
public loc_771878
public loc_77188d
public loc_7718a5
public loc_7718be
public loc_7718fa
public loc_771916
public loc_771944
public loc_771946
public loc_771948
public loc_771949
.text segment byte public use32 'CODE'
?GetRegisterInfo@CFragmentInfo@D3DXShader@@QAEJPAVCTErrors@2@PAVCFragmentConstants@2@PAUD3DXTOKEN@2@PBDPAVCNode@2@PAK55@Z:
push ebp
mov ebp, esp
push esi
push edi
mov edi, dword ptr [ebp + 014h]
mov eax, edi
mov esi, ecx
lea edx, [eax + 1]
loc_771733:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_771733
sub eax, edx
cmp eax, 2
ja short loc_771764
push edi
push offset aInvalidRegiste
push 07D5h
push dword ptr [ebp + 010h]
push dword ptr [ebp + 8]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov eax, 080004005h
jmp near ptr loc_771949
loc_771764:
mov eax, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 020h]
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [edx], ecx
push ebx
mov ebx, dword ptr [ebp + 024h]
mov dword ptr [ebx], ecx
mov dx, word ptr [edi]
mov ecx, offset aV_
cmp dx, word ptr [ecx]
jne short loc_7717fd
lea ecx, [esi + 01Ch]
push edi
mov dword ptr [eax], 1
call near ptr ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z
test eax, eax
je short loc_77179d
mov eax, dword ptr [eax + 4]
mov dword ptr [ebx], eax
jmp short loc_7717eb
loc_77179d:
lea eax, [ebp + 017h]
push eax
lea eax, [ebp + 01Fh]
push eax
lea eax, [edi + 2]
push eax
call near ptr ?GetUsageAndIndex@D3DXShader@@YGJPBDPAE1@Z
test eax, eax
jge short loc_7717d5
push edi
push offset aInvalidInputRe
loc_7717b8:
push 07D5h
push dword ptr [ebp + 010h]
push dword ptr [ebp + 8]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_7717cb:
mov eax, 080004005h
jmp near ptr loc_771948
loc_7717d5:
mov eax, dword ptr [esi + 058h]
push 1
mov dword ptr [ebx], eax
push dword ptr [esi + 058h]
lea ecx, [esi + 01Ch]
push edi
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
inc dword ptr [esi + 058h]
loc_7717eb:
cmp dword ptr [ebp + 018h], 0
je near ptr loc_771946
push edi
push offset aAddressingOper
jmp short loc_7717b8
loc_7717fd:
mov dx, word ptr [edi]
mov ecx, offset aR_
cmp dx, word ptr [ecx]
jne short loc_77184c
and dword ptr [eax], 0
lea ecx, [esi + 038h]
push edi
call near ptr ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z
test eax, eax
je short loc_771821
mov eax, dword ptr [eax + 4]
mov dword ptr [ebx], eax
jmp short loc_771837
loc_771821:
mov eax, dword ptr [esi + 05Ch]
push 1
mov dword ptr [ebx], eax
push dword ptr [esi + 05Ch]
lea ecx, [esi + 038h]
push edi
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
inc dword ptr [esi + 05Ch]
loc_771837:
cmp dword ptr [ebp + 018h], 0
je near ptr loc_771946
push edi
push offset aAddressingOp_0
jmp near ptr loc_7717b8
loc_77184c:
mov dx, word ptr [edi]
mov ecx, offset aC_
cmp dx, word ptr [ecx]
je short loc_771878
mov ecx, offset aB_
cmp dx, word ptr [ecx]
je short loc_771878
mov ecx, offset aI_
cmp dx, word ptr [ecx]
je short loc_771878
push edi
push offset aSIsNotAValidRe
jmp near ptr loc_7717b8
loc_771878:
mov dx, word ptr [edi]
mov ecx, offset aB_
cmp dx, word ptr [ecx]
jne short loc_77188d
mov dword ptr [eax], 0Eh
jmp short loc_7718a5
loc_77188d:
mov dx, word ptr [edi]
mov ecx, offset aI_
sub dx, word ptr [ecx]
neg dx
sbb edx, edx
and edx, 0FFFFFFFBh
add edx, 7
mov dword ptr [eax], edx
loc_7718a5:
push edi
mov ecx, esi
call near ptr ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z
test eax, eax
je short loc_7718be
mov ecx, dword ptr [eax + 4]
mov dword ptr [ebx], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp + 020h], eax
jmp short loc_771916
loc_7718be:
mov ecx, dword ptr [ebp + 0Ch]
lea eax, [ebp + 020h]
push eax
push edi
push dword ptr [ebp + 010h]
call near ptr sub_783cf8
test eax, eax
jl short loc_771948
cmp dword ptr [ebp + 020h], 0
jne short loc_7718fa
lea eax, [edi + 2]
push eax
push edi
push offset aConstantRegist
push 07D5h
push dword ptr [ebp + 010h]
push dword ptr [ebp + 8]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 018h
jmp near ptr loc_7717cb
loc_7718fa:
push dword ptr [ebp + 020h]
mov eax, dword ptr [esi + 054h]
mov dword ptr [ebx], eax
push dword ptr [esi + 054h]
mov ecx, esi
push edi
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
mov eax, dword ptr [ebp + 020h]
add dword ptr [esi + 054h], eax
inc dword ptr [esi + 060h]
loc_771916:
mov ecx, dword ptr [ebp + 018h]
test ecx, ecx
je short loc_771946
mov ecx, dword ptr [ecx + 018h]
cmp ecx, eax
jbe short loc_771944
push ecx
push eax
push edi
push offset aConstantRegi_0
push 07D5h
push dword ptr [ebp + 010h]
push dword ptr [ebp + 8]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 01Ch
jmp near ptr loc_7717cb
loc_771944:
add dword ptr [ebx], ecx
loc_771946:
xor eax, eax
loc_771948:
pop ebx
loc_771949:
pop edi
pop esi
pop ebp
ret 020h
.text ends
end
