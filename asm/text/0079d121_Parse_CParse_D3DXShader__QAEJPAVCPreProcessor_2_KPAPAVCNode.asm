.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z:near
extern ?End@CPreProcessor@D3DXShader@@QAEJXZ:near
extern sub_792302:near
extern sub_79beb0:near
extern unk_c97018:byte
public ?Parse@CParse@D3DXShader@@QAEJPAVCPreProcessor@2@KPAPAVCNode@2@@Z
public loc_79d139
public loc_79d14b
public loc_79d157
public loc_79d1b0
public loc_79d1d3
public loc_79d1df
public loc_79d1e0
.text segment byte public use32 'CODE'
?Parse@CParse@D3DXShader@@QAEJPAVCPreProcessor@2@KPAPAVCNode@2@@Z:
mov eax, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
cmp eax, edi
mov esi, ecx
jne short loc_79d139
mov eax, 08876086Ch
jmp near ptr loc_79d1e0
loc_79d139:
push ebx
xor ebx, ebx
mov dword ptr [eax], edi
mov ecx, dword ptr [esi + 8]
inc ebx
cmp ecx, edi
je short loc_79d14b
mov eax, dword ptr [ecx]
push ebx
call dword ptr [eax]
loc_79d14b:
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, edi
je short loc_79d157
mov eax, dword ptr [ecx]
push ebx
call dword ptr [eax]
loc_79d157:
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 018h], edi
mov dword ptr [esi + 040h], edi
mov dword ptr [esi + 044h], edi
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 04Ch], edi
mov dword ptr [esi + 050h], edi
mov dword ptr [esi + 054h], edi
mov dword ptr [esi + 058h], edi
mov dword ptr ds:[unk_c97018], esi
mov ecx, dword ptr [esi + 4]
push ebx
call near ptr ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z
cmp eax, edi
jl short loc_79d1df
push edi
push edi
mov ecx, esi
call near ptr sub_792302
call near ptr sub_79beb0
test eax, eax
je short loc_79d1b0
mov dword ptr [esi + 040h], ebx
loc_79d1b0:
mov ecx, dword ptr [esi + 4]
call near ptr ?End@CPreProcessor@D3DXShader@@QAEJXZ
cmp eax, edi
jl short loc_79d1df
cmp dword ptr [esi + 040h], edi
jne short loc_79d1d3
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [ecx], eax
mov eax, dword ptr [esi + 8]
mov dword ptr [eax + 8], edi
loc_79d1d3:
mov eax, dword ptr [esi + 040h]
neg eax
sbb eax, eax
and eax, 080004005h
loc_79d1df:
pop ebx
loc_79d1e0:
pop edi
pop esi
ret 0Ch
.text ends
end
