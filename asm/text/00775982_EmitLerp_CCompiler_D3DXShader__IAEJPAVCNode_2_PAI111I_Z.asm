.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z:near
extern ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z:near
extern _ZdlPv:near
extern _Znwj:near
public ?EmitLerp@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI111I@Z
public loc_7759aa
public loc_7759be
public loc_7759ea
public loc_775a12
public loc_775a28
public loc_775a9b
public loc_775ac9
public loc_775ba0
public loc_775ba6
public loc_775bb8
public loc_775bca
public loc_775bde
public loc_775be5
public loc_775bef
public loc_775c01
public loc_775c0f
.text segment byte public use32 'CODE'
?EmitLerp@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI111I@Z:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [eax + 090h]
test dl, dl
push esi
push edi
mov edi, dword ptr [ebp + 01Ch]
jns near ptr loc_775a9b
xor ecx, ecx
test edi, edi
jbe short loc_7759be
mov eax, dword ptr [eax + 014h]
loc_7759aa:
mov esi, dword ptr [ebp + 018h]
mov esi, dword ptr [esi + ecx*4]
mov esi, dword ptr [eax + esi*4]
test byte ptr [esi + 018h], 1
je short loc_7759be
inc ecx
cmp ecx, edi
jb short loc_7759aa
loc_7759be:
cmp ecx, edi
jne near ptr loc_775a9b
lea eax, [edi + edi*2]
shl eax, 2
push eax
call near ptr _Znwj
pop ecx
mov ecx, eax
test ecx, ecx
mov dword ptr [ebp - 4], ecx
je near ptr loc_775bde
mov edx, edi
xor eax, eax
shl edx, 2
mov dword ptr [ebp + 01Ch], edx
loc_7759ea:
mov dword ptr [ebp + eax*4 - 010h], ecx
inc eax
add ecx, edx
cmp eax, 3
jb short loc_7759ea
test edi, edi
jbe short loc_775a28
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 010h]
sub edx, eax
mov dword ptr [ebp + 014h], edx
mov edx, dword ptr [ebp - 8]
sub ecx, eax
sub edx, eax
mov dword ptr [ebp + 010h], edi
loc_775a12:
mov esi, dword ptr [ecx + eax*1]
mov dword ptr [eax], esi
mov esi, dword ptr [ebp + 014h]
mov esi, dword ptr [esi + eax*1]
mov dword ptr [edx + eax*1], esi
add eax, 4
dec dword ptr [ebp + 010h]
jne short loc_775a12
loc_775a28:
push edi
push dword ptr [ebp - 010h]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push edi
push dword ptr [ebp + 0Ch]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 01Ah
push 0
push dword ptr [ebp + 018h]
and edi, 0FFFFFFh
push dword ptr [ebp - 010h]
mov eax, edi
or eax, 011000000h
push eax
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp - 4]
push 0
add eax, ecx
push eax
push dword ptr [ebp - 010h]
or edi, 050000000h
push dword ptr [ebp + 0Ch]
push edi
jmp near ptr loc_775ba6
loc_775a9b:
test edx, 01000000h
jne near ptr loc_775bca
lea eax, [edi + edi*2]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 4], eax
je near ptr loc_775bde
mov ecx, dword ptr [ebp - 4]
mov edx, edi
xor eax, eax
shl edx, 2
loc_775ac9:
mov dword ptr [ebp + eax*4 - 010h], ecx
inc eax
add ecx, edx
cmp eax, 3
jb short loc_775ac9
push edi
push dword ptr [ebp - 010h]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push edi
push dword ptr [ebp - 0Ch]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push edi
push dword ptr [ebp - 8]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push edi
push dword ptr [ebp + 0Ch]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 0
push 0
push dword ptr [ebp + 010h]
and edi, 0FFFFFFh
push dword ptr [ebp - 010h]
mov eax, edi
or eax, 011000000h
push eax
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl short loc_775bb8
push 0
push dword ptr [ebp - 010h]
mov dword ptr [ebp + 01Ch], edi
push dword ptr [ebp + 014h]
or byte ptr [ebp + 01Fh], 024h
push dword ptr [ebp - 0Ch]
mov ecx, ebx
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl short loc_775bb8
push 0
push dword ptr [ebp - 0Ch]
or edi, 025000000h
push dword ptr [ebp + 018h]
mov ecx, ebx
push dword ptr [ebp - 8]
push edi
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl short loc_775bb8
push 0
push dword ptr [ebp - 8]
push dword ptr [ebp + 010h]
loc_775ba0:
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 01Ch]
loc_775ba6:
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl short loc_775bb8
xor esi, esi
loc_775bb8:
push dword ptr [ebp - 4]
call near ptr _ZdlPv
pop ecx
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 018h
loc_775bca:
lea eax, [edi + edi*4]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 4], eax
jne short loc_775be5
loc_775bde:
mov esi, 08007000Eh
jmp short loc_775bb8
loc_775be5:
mov edx, dword ptr [ebp - 4]
mov ecx, edi
xor eax, eax
shl ecx, 2
loc_775bef:
mov dword ptr [ebp + eax*4 - 018h], edx
inc eax
add edx, ecx
cmp eax, 5
jb short loc_775bef
xor eax, eax
test edi, edi
jbe short loc_775c0f
loc_775c01:
mov ecx, dword ptr [ebx + 020h]
mov edx, dword ptr [ebp - 8]
mov dword ptr [edx + eax*4], ecx
inc eax
cmp eax, edi
jb short loc_775c01
loc_775c0f:
push edi
push dword ptr [ebp - 018h]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl short loc_775bb8
push edi
push dword ptr [ebp - 014h]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl short loc_775bb8
push edi
push dword ptr [ebp - 010h]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push edi
push dword ptr [ebp - 0Ch]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push edi
push dword ptr [ebp + 0Ch]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 0
push 0
push dword ptr [ebp + 018h]
and edi, 0FFFFFFh
push dword ptr [ebp - 018h]
mov eax, edi
or eax, 011000000h
push eax
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 0
push dword ptr [ebp - 8]
mov dword ptr [ebp + 01Ch], edi
push dword ptr [ebp - 018h]
or byte ptr [ebp + 01Fh], 024h
push dword ptr [ebp - 014h]
mov ecx, ebx
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 0
push dword ptr [ebp + 010h]
or edi, 025000000h
push dword ptr [ebp - 014h]
mov ecx, ebx
push dword ptr [ebp - 010h]
push edi
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 0
push dword ptr [ebp + 014h]
mov ecx, ebx
push dword ptr [ebp + 018h]
push dword ptr [ebp - 0Ch]
push edi
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_775bb8
push 0
push dword ptr [ebp - 0Ch]
push dword ptr [ebp - 010h]
jmp near ptr loc_775ba0
.text ends
end
