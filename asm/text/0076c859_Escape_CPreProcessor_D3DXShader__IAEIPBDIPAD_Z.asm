.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?Escape@CPreProcessor@D3DXShader@@IAEIPBDIPAD@Z
public loc_76c875
public loc_76c882
public loc_76c890
public loc_76c8a3
public loc_76c8a7
public loc_76c8b0
public loc_76c8b9
.text segment byte public use32 'CODE'
?Escape@CPreProcessor@D3DXShader@@IAEIPBDIPAD@Z:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
push edi
xor eax, eax
xor edi, edi
xor edx, edx
test ecx, ecx
je short loc_76c8b9
push ebx
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [ebp + 010h]
loc_76c875:
cmp byte ptr [esi], 022h
jne short loc_76c890
test ecx, ecx
je short loc_76c882
mov byte ptr [eax + ecx*1], 05Ch
loc_76c882:
inc eax
test edi, edi
jne short loc_76c890
xor ebx, ebx
test edx, edx
sete bl
mov edx, ebx
loc_76c890:
xor edi, edi
test edx, edx
je short loc_76c8a7
cmp byte ptr [esi], 05Ch
jne short loc_76c8a7
test ecx, ecx
je short loc_76c8a3
mov byte ptr [eax + ecx*1], 05Ch
loc_76c8a3:
xor edi, edi
inc eax
inc edi
loc_76c8a7:
test ecx, ecx
je short loc_76c8b0
mov bl, byte ptr [esi]
mov byte ptr [eax + ecx*1], bl
loc_76c8b0:
inc eax
inc esi
dec dword ptr [ebp + 0Ch]
jne short loc_76c875
pop esi
pop ebx
loc_76c8b9:
pop edi
pop ebp
ret 0Ch
.text ends
end
