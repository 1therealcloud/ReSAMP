.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z:near
public ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z
public loc_76c7f9
public loc_76c7ff
public loc_76c81d
public loc_76c821
public loc_76c826
public loc_76c82f
public loc_76c833
public loc_76c835
public loc_76c83a
public loc_76c847
public loc_76c854
.text segment byte public use32 'CODE'
?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z:
push esi
push edi
push dword ptr [esp + 0Ch]
call near ptr ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z
mov esi, dword ptr [ecx + eax*4 + 04Ch]
jmp short loc_76c82f
loc_76c7f9:
mov ecx, dword ptr [esi]
mov edi, dword ptr [esp + 0Ch]
loc_76c7ff:
mov dl, byte ptr [edi]
mov al, dl
cmp dl, byte ptr [ecx]
jne short loc_76c821
test al, al
je short loc_76c81d
mov dl, byte ptr [edi + 1]
mov al, dl
cmp dl, byte ptr [ecx + 1]
jne short loc_76c821
inc edi
inc edi
inc ecx
inc ecx
test al, al
jne short loc_76c7ff
loc_76c81d:
xor eax, eax
jmp short loc_76c826
loc_76c821:
sbb eax, eax
sbb eax, -1
loc_76c826:
test eax, eax
jl short loc_76c833
je short loc_76c83a
mov esi, dword ptr [esi + 0Ch]
loc_76c82f:
test esi, esi
jne short loc_76c7f9
loc_76c833:
xor eax, eax
loc_76c835:
pop edi
pop esi
ret 0Ch
loc_76c83a:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_76c847
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax], ecx
loc_76c847:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_76c854
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax], ecx
loc_76c854:
xor eax, eax
inc eax
jmp short loc_76c835
.text ends
end
