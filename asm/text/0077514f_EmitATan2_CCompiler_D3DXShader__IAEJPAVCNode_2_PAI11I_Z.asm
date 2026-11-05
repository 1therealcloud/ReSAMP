.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z:near
extern ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern unk_86f418:byte
extern unk_87a890:byte
extern unk_87a8a8:byte
extern unk_87a8d0:byte
extern unk_87a8d8:byte
extern unk_87a8e0:byte
extern unk_87a8e8:byte
extern unk_87a8f0:byte
public ?EmitATan2@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI11I@Z
public loc_775188
public loc_77518e
public loc_77519a
public loc_7752a1
public loc_7752a8
public loc_7752bb
public loc_7752be
public loc_77533d
public loc_775340
public loc_7753ad
public loc_7753b8
public loc_775960
public loc_775970
.text segment byte public use32 'CODE'
?EmitATan2@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI11I@Z:
push ebp
mov ebp, esp
sub esp, 0104h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
xor ebx, ebx
test byte ptr [ecx + 091h], 1
push edi
mov dword ptr [ebp - 01Ch], ebx
je short loc_77519a
mov eax, dword ptr [ebp + 018h]
and eax, 0FFFFFFh
cmp dword ptr [ebp + 010h], ebx
mov ecx, esi
push ebx
je short loc_775188
push dword ptr [ebp + 010h]
or eax, 026000000h
jmp short loc_77518e
loc_775188:
push ebx
or eax, 01B000000h
loc_77518e:
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 014h]
push eax
jmp near ptr loc_775960
loc_77519a:
fld qword ptr ds:[unk_87a8f0]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8e8]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 0Ch], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8e0]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 8], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8d8]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 4], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8d0]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 0104h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8a8]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 0E0h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_86f418]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 0F8h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a890]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 0100h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov edi, dword ptr [ebp + 018h]
mov dword ptr [ebp - 0ECh], eax
lea eax, [edi + edi*2]
shl eax, 6
push eax
call near ptr _Znwj
mov edx, eax
cmp edx, ebx
pop ecx
mov dword ptr [ebp - 01Ch], edx
jne short loc_7752a1
mov edi, 08007000Eh
jmp near ptr loc_775970
loc_7752a1:
mov ecx, edi
xor eax, eax
shl ecx, 2
loc_7752a8:
mov dword ptr [ebp + eax*4 - 0DCh], edx
inc eax
add edx, ecx
cmp eax, 030h
jb short loc_7752a8
xor edx, edx
jmp short loc_7752be
loc_7752bb:
mov edi, dword ptr [ebp + 018h]
loc_7752be:
push edi
push dword ptr [ebp + edx*4 - 0DCh]
mov ecx, esi
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
inc edx
cmp edx, 027h
jb short loc_7752bb
cmp dword ptr [ebp + 018h], ebx
jbe near ptr loc_7753ad
mov eax, dword ptr [ebp - 03Ch]
mov edi, dword ptr [ebp - 034h]
sub edi, eax
mov ecx, dword ptr [ebp - 040h]
mov edx, dword ptr [ebp - 038h]
mov dword ptr [ebp - 0FCh], edi
mov edi, dword ptr [ebp - 030h]
sub edi, eax
mov dword ptr [ebp - 0E8h], edi
mov edi, dword ptr [ebp - 02Ch]
sub edi, eax
mov dword ptr [ebp - 0F0h], edi
mov edi, dword ptr [ebp - 028h]
sub edi, eax
mov dword ptr [ebp - 0E4h], edi
mov edi, dword ptr [ebp - 024h]
sub edi, eax
mov dword ptr [ebp - 0F4h], edi
mov edi, dword ptr [ebp - 020h]
sub edx, eax
sub ecx, eax
sub edi, eax
mov dword ptr [ebp - 018h], edi
mov edi, dword ptr [ebp + 018h]
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 010h], edi
jmp short loc_775340
loc_77533d:
mov edx, dword ptr [ebp - 014h]
loc_775340:
mov edi, dword ptr [ebp - 0Ch]
mov dword ptr [ecx + eax*1], edi
mov edi, dword ptr [ebp - 8]
mov dword ptr [eax], edi
mov edi, dword ptr [ebp - 4]
mov dword ptr [edx + eax*1], edi
mov edx, dword ptr [ebp - 0104h]
mov edi, dword ptr [ebp - 0FCh]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [ebp - 0E0h]
mov edi, dword ptr [ebp - 0E8h]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [ebp - 0F8h]
mov edi, dword ptr [ebp - 0F0h]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [ebp - 0100h]
mov edi, dword ptr [ebp - 0E4h]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [ebp - 0ECh]
mov edi, dword ptr [ebp - 0F4h]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [esi + 020h]
mov edi, dword ptr [ebp - 018h]
mov dword ptr [edi + eax*1], edx
add eax, 4
dec dword ptr [ebp - 010h]
jne short loc_77533d
loc_7753ad:
cmp dword ptr [ebp + 010h], ebx
jne short loc_7753b8
mov eax, dword ptr [ebp - 020h]
mov dword ptr [ebp + 010h], eax
loc_7753b8:
mov eax, dword ptr [ebp + 018h]
push ebx
push ebx
push dword ptr [ebp + 0Ch]
and eax, 0FFFFFFh
push dword ptr [ebp - 0DCh]
mov dword ptr [ebp - 0Ch], eax
or byte ptr [ebp - 9], 011h
push dword ptr [ebp - 0Ch]
mov ecx, esi
push dword ptr [ebp + 8]
mov dword ptr [ebp - 8], eax
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push 4
push dword ptr [ebp - 0DCh]
or eax, 021000000h
push dword ptr [ebp + 0Ch]
mov ecx, esi
push dword ptr [ebp - 0D8h]
mov dword ptr [ebp - 010h], eax
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push ebx
push dword ptr [ebp + 010h]
mov ecx, esi
push dword ptr [ebp - 0D4h]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push 4
push dword ptr [ebp - 0D4h]
mov ecx, esi
push dword ptr [ebp + 010h]
push dword ptr [ebp - 0D0h]
push dword ptr [ebp - 010h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push 4
push dword ptr [ebp - 0D0h]
or eax, 020000000h
push dword ptr [ebp - 0D8h]
mov ecx, esi
push dword ptr [ebp - 0CCh]
mov dword ptr [ebp - 018h], eax
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push 4
push dword ptr [ebp - 0D0h]
mov ecx, esi
push dword ptr [ebp - 0D8h]
push dword ptr [ebp - 0C8h]
push dword ptr [ebp - 010h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push 4
push ebx
push dword ptr [ebp - 0C8h]
or eax, 012000000h
push dword ptr [ebp - 0C4h]
mov ecx, esi
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push 014h
push dword ptr [ebp - 0C4h]
or eax, 025000000h
push dword ptr [ebp - 0CCh]
mov ecx, esi
push dword ptr [ebp - 0C0h]
mov dword ptr [ebp + 018h], eax
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push 014h
push dword ptr [ebp - 0C0h]
mov ecx, esi
push dword ptr [ebp - 0C0h]
push dword ptr [ebp - 0BCh]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 040h]
mov ecx, esi
push dword ptr [ebp - 0BCh]
push dword ptr [ebp - 0B8h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push ebx
push dword ptr [ebp - 03Ch]
or eax, 024000000h
push dword ptr [ebp - 0B8h]
mov ecx, esi
push dword ptr [ebp - 0B4h]
mov dword ptr [ebp - 4], eax
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 0B4h]
mov ecx, esi
push dword ptr [ebp - 0BCh]
push dword ptr [ebp - 0B0h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 038h]
mov ecx, esi
push dword ptr [ebp - 0B0h]
push dword ptr [ebp - 0ACh]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 0ACh]
mov ecx, esi
push dword ptr [ebp - 0BCh]
push dword ptr [ebp - 0A8h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 034h]
mov ecx, esi
push dword ptr [ebp - 0A8h]
push dword ptr [ebp - 0A4h]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 0A4h]
mov ecx, esi
push dword ptr [ebp - 0BCh]
push dword ptr [ebp - 0A0h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 030h]
mov ecx, esi
push dword ptr [ebp - 0A0h]
push dword ptr [ebp - 09Ch]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 09Ch]
mov ecx, esi
push dword ptr [ebp - 0C0h]
push dword ptr [ebp - 098h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push 02000017h
push dword ptr [ebp - 0D8h]
or eax, 022000000h
push dword ptr [ebp - 0D0h]
mov ecx, esi
push dword ptr [ebp - 094h]
mov dword ptr [ebp - 014h], eax
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 02Ch]
mov ecx, esi
push dword ptr [ebp - 098h]
push dword ptr [ebp - 090h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 028h]
mov ecx, esi
push dword ptr [ebp - 090h]
push dword ptr [ebp - 08Ch]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 094h]
mov ecx, esi
push dword ptr [ebp - 08Ch]
push dword ptr [ebp - 088h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 098h]
mov ecx, esi
push dword ptr [ebp - 088h]
push dword ptr [ebp - 084h]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push 02000017h
push dword ptr [ebp - 0D4h]
mov ecx, esi
push dword ptr [ebp + 010h]
push dword ptr [ebp - 074h]
push dword ptr [ebp - 014h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 024h]
mov ecx, esi
push dword ptr [ebp - 074h]
push dword ptr [ebp - 070h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp - 070h]
mov ecx, esi
push dword ptr [ebp - 084h]
push dword ptr [ebp - 06Ch]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp + 010h]
mov ecx, esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 068h]
push dword ptr [ebp - 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push dword ptr [ebp + 010h]
mov ecx, esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 064h]
push dword ptr [ebp - 010h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push ebx
push dword ptr [ebp - 068h]
mov ecx, esi
push dword ptr [ebp - 060h]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push 02000017h
push dword ptr [ebp - 060h]
mov ecx, esi
push dword ptr [ebp - 068h]
push dword ptr [ebp - 05Ch]
push dword ptr [ebp - 014h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push ebx
push ebx
push dword ptr [ebp - 064h]
mov ecx, esi
push dword ptr [ebp - 058h]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
mov eax, dword ptr [ebp - 8]
push 02000017h
push dword ptr [ebp - 058h]
or eax, 023000000h
push dword ptr [ebp - 064h]
mov ecx, esi
push dword ptr [ebp - 054h]
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_775970
push 02000017h
push dword ptr [ebp - 054h]
mov ecx, esi
push dword ptr [ebp - 05Ch]
push dword ptr [ebp - 050h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl short loc_775970
push ebx
push dword ptr [ebp - 06Ch]
mov ecx, esi
push dword ptr [ebp - 06Ch]
push dword ptr [ebp - 04Ch]
push dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl short loc_775970
push ebx
push ebx
push dword ptr [ebp - 04Ch]
mov ecx, esi
push dword ptr [ebp - 048h]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl short loc_775970
push ebx
push dword ptr [ebp - 048h]
mov ecx, esi
push dword ptr [ebp - 050h]
push dword ptr [ebp - 044h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl short loc_775970
push ebx
push dword ptr [ebp - 044h]
mov ecx, esi
push dword ptr [ebp - 06Ch]
push dword ptr [ebp + 014h]
push dword ptr [ebp - 4]
loc_775960:
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov edi, eax
cmp edi, ebx
jl short loc_775970
xor edi, edi
loc_775970:
push dword ptr [ebp - 01Ch]
call near ptr _ZdlPv
pop ecx
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret 014h
.text ends
end
