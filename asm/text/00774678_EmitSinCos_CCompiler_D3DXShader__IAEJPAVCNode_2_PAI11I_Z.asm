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
extern unk_859060:byte
extern unk_862e38:byte
extern unk_87a868:byte
extern unk_87a870:byte
extern unk_87a878:byte
extern unk_87a880:byte
extern unk_87a888:byte
extern unk_87a890:byte
extern unk_87a898:byte
extern unk_87a8a0:byte
public ?EmitSinCos@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI11I@Z
public loc_7746cc
public loc_774705
public loc_77484c
public loc_774854
public loc_774862
public loc_774912
public loc_77491f
public loc_774928
public loc_77493e
public loc_774999
public loc_77499e
public loc_7749ba
public loc_774c1a
public loc_774c1d
.text segment byte public use32 'CODE'
?EmitSinCos@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI11I@Z:
push ebp
lea ebp, [esp - 064h]
sub esp, 0D8h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
xor ebx, ebx
test byte ptr [ecx + 091h], 1
push edi
mov dword ptr [ebp + 058h], ebx
je short loc_774705
cmp dword ptr [ebp + 074h], ebx
mov edi, dword ptr [ebp + 07Ch]
je short loc_7746cc
push 010h
push ebx
push dword ptr [ebp + 070h]
mov eax, edi
push dword ptr [ebp + 074h]
and eax, 0FFFFFFh
or eax, 017000000h
push eax
push dword ptr [ebp + 06Ch]
mov ecx, esi
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
loc_7746cc:
cmp dword ptr [ebp + 078h], ebx
je near ptr loc_774c1a
push 010h
push ebx
push dword ptr [ebp + 070h]
and edi, 0FFFFFFh
push dword ptr [ebp + 078h]
or edi, 018000000h
push edi
push dword ptr [ebp + 06Ch]
mov ecx, esi
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jge near ptr loc_774c1a
jmp near ptr loc_774c1d
loc_774705:
mov edi, dword ptr [ebp + 074h]
fld qword ptr ds:[unk_87a8a0]
mov eax, dword ptr [ebp + 078h]
neg edi
sbb edi, edi
and edi, dword ptr [ebp + 07Ch]
push ecx
neg eax
push ecx
fstp qword ptr [esp]
sbb eax, eax
and eax, dword ptr [ebp + 07Ch]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 06Ch], eax
add eax, edi
mov dword ptr [ebp + 060h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_862e38]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 020h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_859060]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 028h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a898]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 050h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a890]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 070h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a888]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 058h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a880]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 068h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [esi + 8]
mov dword ptr [ebp - 01Ch], eax
fld qword ptr ds:[unk_87a878]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a870]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 02Ch], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_87a868]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebx
push ebx
push dword ptr [ecx + 050h]
mov dword ptr [ebp - 03Ch], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov dword ptr [ebp - 04Ch], eax
mov eax, dword ptr [ebp + 060h]
imul eax, eax, 06Ch
push eax
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [ebp + 058h], eax
jne short loc_77484c
mov dword ptr [ebp + 07Ch], 08007000Eh
jmp near ptr loc_774c1d
loc_77484c:
mov edx, dword ptr [ebp + 060h]
xor ecx, ecx
shl edx, 2
loc_774854:
mov dword ptr [ebp + ecx*4 - 014h], eax
inc ecx
add eax, edx
cmp ecx, 01Bh
jb short loc_774854
xor edx, edx
loc_774862:
push dword ptr [ebp + 060h]
mov ecx, esi
push dword ptr [ebp + edx*4 - 014h]
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
inc edx
cmp edx, 0Fh
jb short loc_774862
cmp dword ptr [ebp + 060h], ebx
mov dword ptr [ebp + 07Ch], ebx
jbe near ptr loc_7749ba
mov eax, dword ptr [ebp + 028h]
mov ecx, edi
shl ecx, 2
mov edx, ecx
mov ecx, dword ptr [ebp + 070h]
sub ecx, edx
mov edx, dword ptr [ebp + 074h]
mov dword ptr [ebp + 05Ch], ecx
mov ecx, dword ptr [ebp + 078h]
sub ecx, dword ptr [ebp + 070h]
mov dword ptr [ebp - 074h], ecx
mov ecx, eax
sub edx, ecx
mov dword ptr [ebp - 040h], edx
mov edx, dword ptr [ebp + 02Ch]
sub edx, ecx
mov dword ptr [ebp - 060h], edx
mov edx, dword ptr [ebp + 030h]
sub edx, ecx
mov dword ptr [ebp - 030h], edx
mov edx, dword ptr [ebp + 034h]
sub edx, ecx
mov dword ptr [ebp - 038h], edx
mov edx, dword ptr [ebp + 038h]
sub edx, ecx
mov dword ptr [ebp - 018h], edx
mov edx, dword ptr [ebp + 03Ch]
sub edx, ecx
mov dword ptr [ebp - 048h], edx
mov edx, dword ptr [ebp + 040h]
sub edx, ecx
mov dword ptr [ebp - 024h], edx
mov edx, dword ptr [ebp + 044h]
sub edx, ecx
mov dword ptr [ebp - 034h], edx
mov edx, dword ptr [ebp + 048h]
sub edx, ecx
mov dword ptr [ebp - 044h], edx
mov edx, dword ptr [ebp + 04Ch]
sub edx, ecx
mov dword ptr [ebp - 054h], edx
mov edx, dword ptr [ebp + 050h]
sub edx, ecx
mov dword ptr [ebp - 05Ch], edx
mov edx, dword ptr [ebp + 070h]
sub edx, ecx
mov dword ptr [ebp + 070h], edx
mov edx, dword ptr [ebp + 054h]
sub edx, ecx
mov dword ptr [ebp - 064h], edx
loc_774912:
cmp dword ptr [ebp + 07Ch], edi
jae short loc_77491f
mov ecx, dword ptr [ebp - 040h]
mov ecx, dword ptr [eax + ecx*1]
jmp short loc_774928
loc_77491f:
mov ecx, dword ptr [ebp - 074h]
mov edx, dword ptr [ebp + 05Ch]
mov ecx, dword ptr [ecx + edx*1]
loc_774928:
cmp dword ptr [ebp + 07Ch], edi
mov edx, dword ptr [ebp - 060h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [ebp - 020h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 028h]
jb short loc_77493e
mov ecx, dword ptr [ebp - 050h]
loc_77493e:
cmp dword ptr [ebp + 07Ch], edi
mov edx, dword ptr [ebp - 030h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 070h]
mov edx, dword ptr [ebp - 038h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 058h]
mov edx, dword ptr [ebp - 018h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 068h]
mov edx, dword ptr [ebp - 048h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebp - 024h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 02Ch]
mov edx, dword ptr [ebp - 034h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 03Ch]
mov edx, dword ptr [ebp - 044h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp - 054h]
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [ebp - 05Ch]
mov dword ptr [eax + edx*1], ecx
jae short loc_774999
mov ecx, dword ptr [ebp + 070h]
mov ecx, dword ptr [eax + ecx*1]
jmp short loc_77499e
loc_774999:
mov ecx, dword ptr [ebp + 05Ch]
mov ecx, dword ptr [ecx]
loc_77499e:
mov edx, dword ptr [ebp - 064h]
inc dword ptr [ebp + 07Ch]
add dword ptr [ebp + 05Ch], 4
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebp + 07Ch]
add eax, 4
cmp ecx, dword ptr [ebp + 060h]
jb near ptr loc_774912
loc_7749ba:
mov eax, dword ptr [ebp + 060h]
push ebx
push dword ptr [ebp + 02Ch]
and eax, 0FFFFFFh
push dword ptr [ebp + 054h]
mov dword ptr [ebp + 070h], eax
push dword ptr [ebp - 014h]
or byte ptr [ebp + 073h], 025h
push dword ptr [ebp + 070h]
mov ecx, esi
push dword ptr [ebp + 06Ch]
mov dword ptr [ebp + 05Ch], eax
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
mov eax, dword ptr [ebp + 05Ch]
push ebx
push dword ptr [ebp + 030h]
or eax, 024000000h
push dword ptr [ebp - 014h]
mov ecx, esi
push dword ptr [ebp - 010h]
mov dword ptr [ebp + 060h], eax
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
mov eax, dword ptr [ebp + 05Ch]
push 014h
push ebx
push dword ptr [ebp - 010h]
or eax, 013000000h
push dword ptr [ebp - 0Ch]
mov ecx, esi
push eax
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push 4
push dword ptr [ebp + 034h]
mov ecx, esi
push dword ptr [ebp - 0Ch]
push dword ptr [ebp - 8]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 038h]
mov ecx, esi
push dword ptr [ebp - 8]
push dword ptr [ebp - 4]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push 4
push dword ptr [ebp - 4]
mov ecx, esi
push dword ptr [ebp - 4]
push dword ptr [ebp]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 03Ch]
mov ecx, esi
push dword ptr [ebp]
push dword ptr [ebp + 4]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 040h]
mov ecx, esi
push dword ptr [ebp + 4]
push dword ptr [ebp + 8]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 8]
mov ecx, esi
push dword ptr [ebp]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 044h]
mov ecx, esi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 010h]
mov ecx, esi
push dword ptr [ebp]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 048h]
mov ecx, esi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 018h]
mov ecx, esi
push dword ptr [ebp]
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl near ptr loc_774c1d
push ebx
push dword ptr [ebp + 04Ch]
mov ecx, esi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 020h]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl short loc_774c1d
push ebx
push dword ptr [ebp + 020h]
mov ecx, esi
push dword ptr [ebp]
push dword ptr [ebp + 024h]
push dword ptr [ebp + 070h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl short loc_774c1d
push 010h
push dword ptr [ebp + 050h]
mov ecx, esi
push dword ptr [ebp + 024h]
push dword ptr [ebp + 028h]
push dword ptr [ebp + 060h]
push dword ptr [ebp + 06Ch]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, ebx
mov dword ptr [ebp + 07Ch], eax
jl short loc_774c1d
mov esi, dword ptr [ebp + 028h]
mov eax, edi
mov edi, dword ptr [ebp + 074h]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 028h]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp - 06Ch]
mov edi, dword ptr [ebp + 078h]
lea esi, [eax + edx*1]
rep movsd
loc_774c1a:
mov dword ptr [ebp + 07Ch], ebx
loc_774c1d:
push dword ptr [ebp + 058h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp + 07Ch]
pop ecx
pop edi
pop esi
pop ebx
add ebp, 064h
leave
ret 014h
.text ends
end
