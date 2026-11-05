.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?LexStringChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
public ?LexChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z
public loc_76f4b3
public loc_76f4b5
.text segment byte public use32 'CODE'
?LexChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov ebx, ecx
cmp edi, dword ptr [ebx + 4]
jae short loc_76f4b3
cmp byte ptr [edi], 027h
jne short loc_76f4b3
push dword ptr [esp + 014h]
lea esi, [edi + 1]
push esi
call near ptr ?LexStringChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z
test eax, eax
je short loc_76f4b3
add esi, eax
cmp esi, dword ptr [ebx + 4]
jae short loc_76f4b3
cmp byte ptr [esi], 027h
jne short loc_76f4b3
mov eax, esi
sub eax, edi
inc eax
jmp short loc_76f4b5
loc_76f4b3:
xor eax, eax
loc_76f4b5:
pop edi
pop esi
pop ebx
ret 8
.text ends
end
