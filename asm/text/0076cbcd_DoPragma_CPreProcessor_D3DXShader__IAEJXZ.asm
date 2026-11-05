.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?DoPragmaPackMatrix@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?DoPragmaWarning@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern aPack_matrix:byte
extern aWarning:byte
public ?DoPragma@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76cc0e
public loc_76cc28
public loc_76cc3a
public loc_76cc3c
.text segment byte public use32 'CODE'
?DoPragma@CPreProcessor@D3DXShader@@IAEJXZ:
push ebx
push esi
mov ebx, ecx
mov ecx, dword ptr [ebx + 054h]
push edi
lea esi, [ebx + 060h]
push esi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl short loc_76cc3c
mov edx, dword ptr [esi]
cmp edx, 9
jne short loc_76cc28
mov eax, dword ptr [ebx + 068h]
push ebp
push 0Ch
pop ecx
xor ebp, ebp
mov edi, offset aPack_matrix
mov esi, eax
repe cmpsb
pop ebp
jne short loc_76cc0e
pop edi
pop esi
mov ecx, ebx
pop ebx
jmp near ptr ?DoPragmaPackMatrix@CPreProcessor@D3DXShader@@IAEJXZ
loc_76cc0e:
mov esi, eax
push 8
mov edi, offset aWarning
pop ecx
xor eax, eax
repe cmpsb
jne short loc_76cc28
pop edi
pop esi
mov ecx, ebx
pop ebx
jmp near ptr ?DoPragmaWarning@CPreProcessor@D3DXShader@@IAEJXZ
loc_76cc28:
cmp edx, 0Ch
je short loc_76cc3a
cmp edx, 0Dh
je short loc_76cc3a
mov ecx, dword ptr [ebx + 054h]
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
loc_76cc3a:
xor eax, eax
loc_76cc3c:
pop edi
pop esi
mov dword ptr [ebx + 028h], 1
pop ebx
ret
.text ends
end
