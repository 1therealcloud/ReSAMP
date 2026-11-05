.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCPPDefine@D3DXShader@@QAEPAXI@Z:near
extern ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z:near
public ?DoUndef@CPreProcessor@D3DXShader@@IAEJPBD@Z
public loc_76cb74
public loc_76cb7c
public loc_76cb9a
public loc_76cb9e
public loc_76cba3
public loc_76cbb3
public loc_76cbc5
public loc_76cbc8
.text segment byte public use32 'CODE'
?DoUndef@CPreProcessor@D3DXShader@@IAEJPBD@Z:
push dword ptr [esp + 4]
call near ptr ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z
lea eax, [ecx + eax*4 + 04Ch]
cmp dword ptr [eax], 0
je short loc_76cbc8
push ebx
push esi
push edi
loc_76cb74:
mov ecx, dword ptr [eax]
mov esi, dword ptr [ecx]
mov edi, dword ptr [esp + 010h]
loc_76cb7c:
mov bl, byte ptr [edi]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_76cb9e
test dl, dl
je short loc_76cb9a
mov bl, byte ptr [edi + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_76cb9e
inc edi
inc edi
inc esi
inc esi
test dl, dl
jne short loc_76cb7c
loc_76cb9a:
xor edx, edx
jmp short loc_76cba3
loc_76cb9e:
sbb edx, edx
sbb edx, -1
loc_76cba3:
test edx, edx
jl short loc_76cbc5
je short loc_76cbb3
lea eax, [ecx + 0Ch]
cmp dword ptr [eax], 0
jne short loc_76cb74
jmp short loc_76cbc5
loc_76cbb3:
mov ecx, dword ptr [eax]
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax], edx
and dword ptr [ecx + 0Ch], 0
push 1
call near ptr ??_GCPPDefine@D3DXShader@@QAEPAXI@Z
loc_76cbc5:
pop edi
pop esi
pop ebx
loc_76cbc8:
xor eax, eax
ret 4
.text ends
end
