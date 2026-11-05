.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeAsmInstruction@D3DXShader@@QAE@PBUD3DXTOKEN@1@KKK@Z:near
extern ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z:near
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern ?DecodeMask@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z:near
extern ?DecodeRegister@CAssembler@D3DXShader@@IAEPAVCNode@2@PAUD3DXTOKEN@2@PAV32@@Z:near
extern ?DecodeSwizzle@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z:near
extern ?EmitInstruction@CAssembler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z:near
extern _Znwj:near
extern aComplementCann:byte
extern aComplementIsNo:byte
extern aInstructionCoi:byte
extern aInstructionPre:byte
extern aInternalErrorO:byte
extern aInternalErrorS:byte
extern aInvalidComplem:byte
extern aNegateAndDivid:byte
extern aNotCannotBeUse:byte
extern aOnlyOneAddre_0:byte
extern aScalarRegist_0:byte
extern aScalarRegister:byte
extern aStack:byte
extern sub_781f69:near
extern unk_872618:byte
public ?Production@CAssembler@D3DXShader@@IAEXII@Z
public loc_771fbf
public loc_771fea
public loc_772004
public loc_772024
public loc_77202c
public loc_772044
public loc_772052
public loc_772059
public loc_772061
public loc_77207b
public loc_772088
public loc_772092
public loc_77209a
public loc_7720ad
public loc_7720b7
public loc_7720bd
public loc_7720c5
public loc_7720d1
public loc_7720e6
public loc_7720f8
public loc_772118
public loc_772130
public loc_772150
public loc_772186
public loc_77219c
public loc_7721b6
public loc_7721c2
public loc_772209
public loc_772215
public loc_772221
public loc_77222d
public loc_772239
public loc_772245
public loc_772260
public loc_77227c
public loc_77227f
public loc_772296
public loc_7722a2
public loc_7722ae
public loc_7722e4
public loc_7722fa
public loc_7722fb
public loc_77230e
public loc_772313
public loc_772335
public loc_77234d
public loc_77236b
public loc_77236d
public loc_77237a
public loc_7723a0
public loc_7723bb
public loc_7723bd
public loc_7723d8
public loc_7723f3
public loc_7723f5
public loc_77240c
public loc_77241a
public loc_772439
public loc_772458
public loc_772461
public loc_772463
public loc_772468
public loc_772488
public loc_77248c
public loc_7724a5
public loc_7724a7
public loc_7724af
public loc_7724b9
public loc_7724c7
public loc_7724d3
public loc_7724e6
public loc_772504
public loc_772506
public loc_772529
public loc_77252c
public loc_77252d
public loc_772533
public loc_7725a3
.text segment byte public use32 'CODE'
?Production@CAssembler@D3DXShader@@IAEXII@Z:
push ebp
mov ebp, esp
sub esp, 044h
push ebx
push edi
mov edi, ecx
xor ebx, ebx
cmp dword ptr [edi + 050h], ebx
db 0Fh,085h,07Bh,05h,00h,00h ; jne 0x77252d
mov eax, dword ptr [ebp + 0Ch]
push esi
xor esi, esi
cmp eax, ebx
mov dword ptr [ebp - 4], eax
jbe short loc_771fea
loc_771fbf:
mov ecx, dword ptr [edi + 034h]
dec dword ptr [ebp - 4]
cmp ecx, ebx
db 074h,03Bh ; je 0x772004
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ebp + edx*4 - 044h], eax
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [edi + 034h], eax
mov dword ptr [ecx + 8], ebx
mov dword ptr [ecx + 0Ch], ebx
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
cmp dword ptr [ebp - 4], ebx
ja short loc_771fbf
loc_771fea:
mov eax, dword ptr [ebp + 8]
cmp eax, 03Fh
db 0Fh,087h,0B9h,04h,00h,00h ; ja 0x7724af
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x7725a3]
dd offset loc_7725a3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x772533]
dd offset loc_772533
loc_772004:
push offset aInternalErrorS
push ebx
lea eax, [edi + 010h]
push eax
push dword ptr [edi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [edi + 04Ch], 1
jmp near ptr loc_77252c
loc_772024:
mov esi, dword ptr [ebp - 044h]
jmp near ptr loc_7720bd
loc_77202c:
push dword ptr [ebp - 044h]
push dword ptr [ebp - 040h]
call near ptr sub_781f69
mov esi, eax
mov dword ptr [ebp - 044h], ebx
mov dword ptr [ebp - 040h], ebx
jmp near ptr loc_7724af
loc_772044:
cmp dword ptr [edi + 074h], ebx
jne short loc_772052
mov eax, dword ptr [ebp - 044h]
mov eax, dword ptr [eax + 018h]
mov dword ptr [edi + 074h], eax
loc_772052:
xor esi, esi
jmp near ptr loc_7724af
loc_772059:
mov esi, dword ptr [ebp - 044h]
mov dword ptr [ebp - 044h], ebx
jmp short loc_77207b
loc_772061:
mov eax, dword ptr [edi + 038h]
cmp eax, 6
mov esi, dword ptr [ebp - 044h]
mov dword ptr [ebp - 044h], ebx
jl short loc_772088
cmp eax, 9
jg short loc_772088
mov dword ptr [esi + 054h], 1
loc_77207b:
push esi
mov ecx, edi
call near ptr ?EmitInstruction@CAssembler@D3DXShader@@IAEJPAVCNode@2@@Z
jmp near ptr loc_7724af
loc_772088:
push offset aInstructionCoi
push 07EBh
loc_772092:
lea eax, [esi + 010h]
jmp near ptr loc_77227f
loc_77209a:
mov eax, dword ptr [edi + 038h]
cmp eax, 2
mov esi, dword ptr [ebp - 040h]
mov dword ptr [ebp - 040h], ebx
jl short loc_7720ad
cmp eax, 5
jle short loc_7720b7
loc_7720ad:
cmp eax, 0Bh
jl short loc_7720c5
cmp eax, 0Eh
jg short loc_7720c5
loc_7720b7:
mov eax, dword ptr [ebp - 044h]
mov dword ptr [esi + 040h], eax
loc_7720bd:
mov dword ptr [ebp - 044h], ebx
jmp near ptr loc_7724af
loc_7720c5:
push offset aInstructionPre
push 07ECh
jmp short loc_772092
loc_7720d1:
cmp dword ptr [ebp + 0Ch], 1
mov esi, dword ptr [ebp - 044h]
mov dword ptr [ebp - 044h], ebx
jbe short loc_7720e6
mov eax, dword ptr [ebp - 040h]
mov dword ptr [esi + 03Ch], eax
mov dword ptr [ebp - 040h], ebx
loc_7720e6:
push 2
pop eax
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 4], eax
jbe near ptr loc_7724af
lea ecx, [esi + 044h]
loc_7720f8:
mov eax, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
lea eax, [ebp + eax*4 - 044h]
mov edx, dword ptr [eax]
mov dword ptr [eax], ebx
mov eax, dword ptr [ebp - 4]
mov dword ptr [ecx], edx
add ecx, 4
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_7720f8
jmp near ptr loc_7724af
loc_772118:
mov esi, dword ptr [ebp - 044h]
xor eax, eax
inc eax
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 044h], ebx
mov dword ptr [ebp - 4], eax
jbe near ptr loc_7724af
lea ecx, [esi + 044h]
loc_772130:
mov eax, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
lea eax, [ebp + eax*4 - 044h]
mov edx, dword ptr [eax]
mov dword ptr [eax], ebx
mov eax, dword ptr [ebp - 4]
mov dword ptr [ecx], edx
add ecx, 4
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_772130
jmp near ptr loc_7724af
loc_772150:
mov esi, dword ptr [ebp - 044h]
cmp dword ptr [esi + 01Ch], ebx
mov dword ptr [ebp - 044h], ebx
je short loc_772186
push offset aScalarRegister
push 07E6h
lea eax, [edi + 010h]
push eax
push dword ptr [edi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
mov dword ptr [edi + 04Ch], 1
add esp, 010h
mov dword ptr [esi + 020h], 0F0000h
jmp near ptr loc_7724af
loc_772186:
mov eax, dword ptr [ebp - 040h]
add eax, 010h
push eax
mov ecx, edi
call near ptr ?DecodeMask@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z
mov dword ptr [esi + 020h], eax
jmp near ptr loc_7724af
loc_77219c:
mov esi, dword ptr [ebp - 044h]
cmp dword ptr [esi + 014h], ebx
mov dword ptr [ebp - 044h], ebx
je short loc_7721b6
push offset aNotCannotBeUse
push 07E2h
jmp near ptr loc_77227c
loc_7721b6:
mov dword ptr [esi + 014h], 0D000000h
jmp near ptr loc_7724af
loc_7721c2:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
mov dword ptr [ebp - 044h], ebx
je short loc_772239
cmp eax, 02000000h
je short loc_77222d
cmp eax, 04000000h
je short loc_772221
cmp eax, 07000000h
je short loc_772215
cmp eax, 09000000h
je short loc_772209
cmp eax, 0A000000h
je short loc_772209
cmp eax, 0B000000h
jne near ptr loc_7724af
mov dword ptr [esi + 014h], 0C000000h
jmp near ptr loc_7724af
loc_772209:
push offset aNegateAndDivid
push 07DBh
jmp short loc_77227c
loc_772215:
mov dword ptr [esi + 014h], 08000000h
jmp near ptr loc_7724af
loc_772221:
mov dword ptr [esi + 014h], 05000000h
jmp near ptr loc_7724af
loc_77222d:
mov dword ptr [esi + 014h], 03000000h
jmp near ptr loc_7724af
loc_772239:
mov dword ptr [esi + 014h], 01000000h
jmp near ptr loc_7724af
loc_772245:
mov eax, dword ptr [ebp - 044h]
cmp dword ptr [eax + 018h], 1
mov esi, dword ptr [ebp - 040h]
mov dword ptr [ebp - 040h], ebx
je short loc_772260
push offset aInvalidComplem
push 07DAh
jmp short loc_77227c
loc_772260:
mov eax, dword ptr [edi + 038h]
cmp eax, 6
jl short loc_7722a2
cmp eax, 9
jg short loc_7722a2
cmp dword ptr [esi + 014h], ebx
je short loc_772296
push offset aComplementCann
push 07DCh
loc_77227c:
lea eax, [edi + 010h]
loc_77227f:
push eax
push dword ptr [edi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [edi + 04Ch], 1
jmp near ptr loc_7724af
loc_772296:
mov dword ptr [esi + 014h], 06000000h
jmp near ptr loc_7724af
loc_7722a2:
push offset aComplementIsNo
push 07EDh
jmp short loc_77227c
loc_7722ae:
mov esi, dword ptr [ebp - 044h]
cmp dword ptr [esi + 01Ch], ebx
mov dword ptr [ebp - 044h], ebx
je short loc_7722e4
push offset aScalarRegist_0
push 07E6h
lea eax, [edi + 010h]
push eax
push dword ptr [edi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
mov dword ptr [edi + 04Ch], 1
add esp, 010h
mov dword ptr [esi + 024h], 0E40000h
jmp near ptr loc_7724af
loc_7722e4:
mov eax, dword ptr [ebp - 040h]
add eax, 010h
push eax
mov ecx, edi
call near ptr ?DecodeSwizzle@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z
mov dword ptr [esi + 024h], eax
jmp near ptr loc_7724af
loc_7722fa:
push ebx
loc_7722fb:
mov eax, dword ptr [ebp - 044h]
add eax, 010h
push eax
mov ecx, edi
call near ptr ?DecodeRegister@CAssembler@D3DXShader@@IAEPAVCNode@2@PAUD3DXTOKEN@2@PAV32@@Z
jmp near ptr loc_772488
loc_77230e:
push dword ptr [ebp - 040h]
jmp short loc_7722fb
loc_772313:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [ebp - 040h]
mov ecx, dword ptr [eax + 018h]
add dword ptr [esi + 018h], ecx
cmp dword ptr [esi + 028h], ebx
mov dword ptr [ebp - 044h], ebx
jne short loc_772335
mov ecx, dword ptr [eax + 028h]
mov dword ptr [esi + 028h], ecx
mov dword ptr [eax + 028h], ebx
jmp near ptr loc_7724af
loc_772335:
cmp dword ptr [eax + 028h], ebx
je near ptr loc_7724af
push offset aOnlyOneAddre_0
push 07D9h
jmp near ptr loc_77227c
loc_77234d:
push 02Ch
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_77236b
push dword ptr [ebp - 044h]
mov ecx, eax
push ebx
push ebx
push ebx
push ebx
call near ptr ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z
mov esi, eax
jmp short loc_77236d
loc_77236b:
xor esi, esi
loc_77236d:
push esi
mov ecx, edi
call near ptr ?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
jmp near ptr loc_7720bd
loc_77237a:
push 02Ch
call near ptr _Znwj
cmp eax, ebx
pop ecx
je near ptr loc_7724a5
mov ecx, dword ptr [ebp - 044h]
push ebx
push ebx
push dword ptr [ecx + 018h]
mov ecx, eax
push ebx
push ebx
call near ptr ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z
jmp near ptr loc_772488
loc_7723a0:
push 030h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_7723bb
lea ecx, [edi + 010h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
mov esi, eax
jmp short loc_7723bd
loc_7723bb:
xor esi, esi
loc_7723bd:
push esi
mov ecx, edi
call near ptr ?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
mov dword ptr [esi + 010h], 2
mov dword ptr [esi + 018h], 1
jmp near ptr loc_7724af
loc_7723d8:
push 030h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_7723f3
lea ecx, [edi + 010h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
mov esi, eax
jmp short loc_7723f5
loc_7723f3:
xor esi, esi
loc_7723f5:
push esi
mov ecx, edi
call near ptr ?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
mov dword ptr [esi + 010h], 2
mov dword ptr [esi + 018h], ebx
jmp near ptr loc_7724af
loc_77240c:
mov esi, dword ptr [ebp - 044h]
neg dword ptr [esi + 018h]
mov dword ptr [ebp - 044h], ebx
jmp near ptr loc_7724af
loc_77241a:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
fild dword ptr [esi + 018h]
test eax, eax
mov dword ptr [ebp - 044h], ebx
mov dword ptr [esi + 010h], 5
jge short loc_772463
fadd qword ptr ds:[unk_872618]
jmp short loc_772463
loc_772439:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
fild dword ptr [esi + 018h]
test eax, eax
mov dword ptr [ebp - 044h], ebx
mov dword ptr [esi + 010h], 5
jge short loc_772461
fadd qword ptr ds:[unk_872618]
jmp short loc_772461
loc_772458:
mov esi, dword ptr [ebp - 044h]
fld qword ptr [esi + 018h]
mov dword ptr [ebp - 044h], ebx
loc_772461:
fchs
loc_772463:
fstp qword ptr [esi + 018h]
jmp short loc_7724af
loc_772468:
push 060h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_7724a5
push dword ptr [edi + 048h]
lea ecx, [edi + 010h]
push dword ptr [edi + 044h]
push dword ptr [edi + 040h]
push ecx
mov ecx, eax
call near ptr ??0CNodeAsmInstruction@D3DXShader@@QAE@PBUD3DXTOKEN@1@KKK@Z
loc_772488:
mov esi, eax
jmp short loc_7724a7
loc_77248c:
push 030h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_7724a5
lea ecx, [edi + 010h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_772488
loc_7724a5:
xor esi, esi
loc_7724a7:
mov ecx, edi
push esi
call near ptr ?NonNull@CAssembler@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
loc_7724af:
xor eax, eax
cmp dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebp + 8], eax
jbe short loc_7724d3
loc_7724b9:
mov ecx, dword ptr [ebp + eax*4 - 044h]
cmp ecx, ebx
je short loc_7724c7
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7724c7:
mov eax, dword ptr [ebp + 8]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], eax
jb short loc_7724b9
loc_7724d3:
cmp dword ptr [edi + 050h], ebx
je short loc_7724e6
cmp esi, ebx
je short loc_77252c
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
jmp short loc_77252c
loc_7724e6:
push 014h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_772504
push offset aStack
push dword ptr [edi + 034h]
mov ecx, eax
push esi
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_772506
loc_772504:
xor eax, eax
loc_772506:
cmp eax, ebx
jne short loc_772529
push offset aInternalErrorO
push ebx
lea eax, [edi + 010h]
push eax
push dword ptr [edi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
xor eax, eax
add esp, 010h
inc eax
mov dword ptr [edi + 050h], eax
mov dword ptr [edi + 04Ch], eax
jmp short loc_77252c
loc_772529:
mov dword ptr [edi + 034h], eax
loc_77252c:
pop esi
loc_77252d:
pop edi
pop ebx
leave
ret 8
loc_772533:
dd offset loc_772052
dd offset loc_772024
dd offset loc_77202c
dd offset loc_772044
dd offset loc_772059
dd offset loc_772061
dd offset loc_77209a
dd offset loc_7720d1
dd offset loc_772118
dd offset loc_772150
dd offset loc_77219c
dd offset loc_7721c2
dd offset loc_772245
dd offset loc_7722ae
dd offset loc_7722fa
dd offset loc_77230e
dd offset loc_772313
dd offset loc_77234d
dd offset loc_77237a
dd offset loc_7723a0
dd offset loc_7723d8
dd offset loc_77240c
dd offset loc_77241a
dd offset loc_772439
dd offset loc_772458
dd offset loc_772468
dd offset loc_77248c
dd offset loc_7724af
loc_7725a3:
db 00h,01h,01h,02h,01h,01h,00h,03h,04h,05h,01h,06h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,08h,08h,01h,09h,01h,0Ah,0Bh,0Ch,01h,0Dh,01Bh
db 01Bh,0Eh,0Fh,01h,010h,011h,012h,013h,014h,01h,01h,015h,016h,016h,017h,01h
db 01h,018h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,01Ah,01Ah,01Ah
.text ends
end
