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
extern unk_866b80:byte
extern unk_86f418:byte
extern unk_87a8a8:byte
extern unk_87a8b0:byte
extern unk_87a8b8:byte
extern unk_87a8c0:byte
extern unk_87a8c8:byte
public ?EmitASinACos@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI11I@Z
public loc_774c7f
public loc_774c97
public loc_774cab
public loc_774cad
public loc_774cc2
public loc_774d9c
public loc_774da3
public loc_774db1
public loc_774e16
public loc_774e5f
public loc_775133
.text segment byte public use32 'CODE'
?EmitASinACos@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI11I@Z:
push ebp
lea ebp, [esp - 064h]
sub esp, 0A8h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
push edi
xor edi, edi
test byte ptr [ecx + 091h], 1
mov dword ptr [ebp + 054h], edi
je short loc_774cc2
cmp dword ptr [ebp + 074h], edi
je short loc_774c7f
mov eax, dword ptr [ebp + 07Ch]
push edi
push edi
push dword ptr [ebp + 070h]
and eax, 0FFFFFFh
push dword ptr [ebp + 074h]
or eax, 019000000h
push eax
push dword ptr [ebp + 06Ch]
mov ecx, esi
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl short loc_774cad
loc_774c7f:
cmp dword ptr [ebp + 078h], edi
je short loc_774cab
mov eax, dword ptr [ebp + 07Ch]
push 4
push edi
push dword ptr [ebp + 070h]
and eax, 0FFFFFFh
or eax, 01A000000h
loc_774c97:
push dword ptr [ebp + 078h]
mov ecx, esi
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl short loc_774cad
loc_774cab:
xor ebx, ebx
loc_774cad:
push dword ptr [ebp + 054h]
call near ptr _ZdlPv
pop ecx
pop edi
pop esi
mov eax, ebx
pop ebx
add ebp, 064h
leave
ret 014h
loc_774cc2:
fld qword ptr ds:[unk_87a8c8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8c0]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
mov dword ptr [ebp + 058h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8b8]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
mov dword ptr [ebp + 05Ch], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8b0]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 044h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a8a8]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 01Ch], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_866b80]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 030h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_86f418]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edi
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 024h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ebx, dword ptr [ebp + 07Ch]
mov dword ptr [ebp - 034h], eax
mov eax, ebx
imul eax, eax, 06Ch
push eax
call near ptr _Znwj
cmp eax, edi
pop ecx
mov dword ptr [ebp + 054h], eax
jne short loc_774d9c
mov ebx, 08007000Eh
jmp near ptr loc_774cad
loc_774d9c:
mov edx, ebx
xor ecx, ecx
shl edx, 2
loc_774da3:
mov dword ptr [ebp + ecx*4 - 018h], eax
inc ecx
add eax, edx
cmp ecx, 01Bh
jb short loc_774da3
xor edx, edx
loc_774db1:
push dword ptr [ebp + 07Ch]
mov ecx, esi
push dword ptr [ebp + edx*4 - 018h]
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
inc edx
cmp edx, 013h
jb short loc_774db1
cmp dword ptr [ebp + 07Ch], edi
jbe near ptr loc_774e5f
mov eax, dword ptr [ebp + 038h]
mov edx, dword ptr [ebp + 03Ch]
sub edx, eax
mov ecx, dword ptr [ebp + 034h]
mov dword ptr [ebp - 028h], edx
mov edx, dword ptr [ebp + 040h]
sub edx, eax
mov dword ptr [ebp - 040h], edx
mov edx, dword ptr [ebp + 044h]
sub edx, eax
mov dword ptr [ebp - 038h], edx
mov edx, dword ptr [ebp + 048h]
sub edx, eax
mov dword ptr [ebp - 020h], edx
mov edx, dword ptr [ebp + 04Ch]
sub edx, eax
mov dword ptr [ebp - 02Ch], edx
mov edx, dword ptr [ebp + 050h]
sub ecx, eax
sub edx, eax
mov dword ptr [ebp - 03Ch], edx
mov edx, dword ptr [ebp + 07Ch]
mov dword ptr [ebp + 060h], edx
loc_774e16:
mov edx, dword ptr [esi + 020h]
mov ebx, dword ptr [ebp - 028h]
mov dword ptr [ecx + eax*1], edx
mov edx, dword ptr [ebp + 058h]
mov dword ptr [eax], edx
mov edx, dword ptr [ebp + 05Ch]
mov dword ptr [ebx + eax*1], edx
mov edx, dword ptr [ebp - 044h]
mov ebx, dword ptr [ebp - 040h]
mov dword ptr [ebx + eax*1], edx
mov edx, dword ptr [ebp - 01Ch]
mov ebx, dword ptr [ebp - 038h]
mov dword ptr [ebx + eax*1], edx
mov edx, dword ptr [ebp - 030h]
mov ebx, dword ptr [ebp - 020h]
mov dword ptr [ebx + eax*1], edx
mov edx, dword ptr [ebp - 024h]
mov ebx, dword ptr [ebp - 02Ch]
mov dword ptr [ebx + eax*1], edx
mov edx, dword ptr [ebp - 034h]
mov ebx, dword ptr [ebp - 03Ch]
mov dword ptr [ebx + eax*1], edx
add eax, 4
dec dword ptr [ebp + 060h]
jne short loc_774e16
loc_774e5f:
mov eax, dword ptr [ebp + 07Ch]
push edi
push edi
push dword ptr [ebp + 070h]
and eax, 0FFFFFFh
push dword ptr [ebp - 018h]
mov dword ptr [ebp + 060h], eax
or byte ptr [ebp + 063h], 011h
push dword ptr [ebp + 060h]
mov ecx, esi
push dword ptr [ebp + 06Ch]
mov dword ptr [ebp + 07Ch], eax
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
mov eax, dword ptr [ebp + 07Ch]
push 4
push dword ptr [ebp - 018h]
or eax, 021000000h
push dword ptr [ebp + 070h]
mov ecx, esi
push dword ptr [ebp - 014h]
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push 8
push edi
push dword ptr [ebp - 014h]
mov ecx, esi
push dword ptr [ebp - 010h]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
mov eax, dword ptr [ebp + 07Ch]
push edi
push dword ptr [ebp + 034h]
or eax, 024000000h
push dword ptr [ebp - 010h]
mov ecx, esi
push dword ptr [ebp - 0Ch]
mov dword ptr [ebp + 05Ch], eax
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
mov eax, dword ptr [ebp + 07Ch]
push 4
push edi
push dword ptr [ebp - 0Ch]
or eax, 016000000h
push dword ptr [ebp - 8]
mov ecx, esi
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
mov eax, dword ptr [ebp + 07Ch]
push edi
push dword ptr [ebp - 014h]
or eax, 025000000h
push dword ptr [ebp + 038h]
mov ecx, esi
push dword ptr [ebp - 4]
mov dword ptr [ebp + 058h], eax
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 03Ch]
mov ecx, esi
push dword ptr [ebp - 4]
push dword ptr [ebp]
push dword ptr [ebp + 05Ch]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp - 014h]
mov ecx, esi
push dword ptr [ebp]
push dword ptr [ebp + 4]
push dword ptr [ebp + 058h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 040h]
mov ecx, esi
push dword ptr [ebp + 4]
push dword ptr [ebp + 8]
push dword ptr [ebp + 05Ch]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp - 014h]
mov ecx, esi
push dword ptr [ebp + 8]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 058h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 044h]
mov ecx, esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 05Ch]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [ebp + 010h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 058h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 048h]
mov ecx, esi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 058h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 04Ch]
mov ecx, esi
push dword ptr [ebp + 018h]
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 05Ch]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
mov eax, dword ptr [ebp + 07Ch]
push 02000017h
push dword ptr [ebp - 018h]
or eax, 022000000h
push dword ptr [ebp + 070h]
mov ecx, esi
push dword ptr [ebp + 020h]
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 020h]
mov ecx, esi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 024h]
push dword ptr [ebp + 058h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push 4
push dword ptr [ebp + 024h]
mov ecx, esi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 028h]
push dword ptr [ebp + 05Ch]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push 8
push edi
push dword ptr [ebp + 028h]
mov ecx, esi
push dword ptr [ebp + 02Ch]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
push edi
push dword ptr [ebp + 050h]
mov ecx, esi
push dword ptr [ebp + 02Ch]
push dword ptr [ebp + 030h]
push dword ptr [ebp + 05Ch]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
cmp dword ptr [ebp + 074h], edi
je short loc_775133
mov eax, dword ptr [ebp + 07Ch]
push edi
push edi
push dword ptr [ebp + 030h]
or eax, 010000000h
push dword ptr [ebp + 074h]
mov ecx, esi
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov ebx, eax
cmp ebx, edi
jl near ptr loc_774cad
loc_775133:
cmp dword ptr [ebp + 078h], edi
je near ptr loc_774cab
mov eax, dword ptr [ebp + 07Ch]
push 4
push edi
push dword ptr [ebp + 028h]
or eax, 010000000h
jmp near ptr loc_774c97
.text ends
end
