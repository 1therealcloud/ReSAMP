.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCPPDefine@D3DXShader@@QAEPAXI@Z:near
extern ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z:near
public ?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z
public loc_76c782
public loc_76c78c
public loc_76c7aa
public loc_76c7ae
public loc_76c7b3
public loc_76c7c3
public loc_76c7d5
public loc_76c7d7
.text segment byte public use32 'CODE'
?AddDefine@CPreProcessor@D3DXShader@@IAEJPAVCPPDefine@2@@Z:
mov eax, dword ptr [esp + 4]
push esi
push dword ptr [eax]
call near ptr ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z
lea esi, [ecx + eax*4 + 04Ch]
cmp dword ptr [esi], 0
je short loc_76c7d7
push ebx
push edi
loc_76c782:
mov ecx, dword ptr [esi]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
mov edi, dword ptr [edx]
loc_76c78c:
mov bl, byte ptr [edi]
mov dl, bl
cmp bl, byte ptr [eax]
jne short loc_76c7ae
test dl, dl
je short loc_76c7aa
mov bl, byte ptr [edi + 1]
mov dl, bl
cmp bl, byte ptr [eax + 1]
jne short loc_76c7ae
inc edi
inc edi
inc eax
inc eax
test dl, dl
jne short loc_76c78c
loc_76c7aa:
xor eax, eax
jmp short loc_76c7b3
loc_76c7ae:
sbb eax, eax
sbb eax, -1
loc_76c7b3:
test eax, eax
jl short loc_76c7d5
je short loc_76c7c3
lea esi, [ecx + 0Ch]
cmp dword ptr [esi], 0
jne short loc_76c782
jmp short loc_76c7d5
loc_76c7c3:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esi], eax
and dword ptr [ecx + 0Ch], 0
push 1
call near ptr ??_GCPPDefine@D3DXShader@@QAEPAXI@Z
loc_76c7d5:
pop edi
pop ebx
loc_76c7d7:
mov ecx, dword ptr [esi]
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [esi], eax
xor eax, eax
pop esi
ret 4
.text ends
end
