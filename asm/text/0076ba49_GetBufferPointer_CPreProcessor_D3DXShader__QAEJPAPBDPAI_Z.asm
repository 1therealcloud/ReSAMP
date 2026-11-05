.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetBufferPointer@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z
public loc_76ba4e
public loc_76ba50
public loc_76ba63
public loc_76ba7a
public loc_76ba7d
.text segment byte public use32 'CODE'
?GetBufferPointer@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z:
mov eax, dword ptr [ecx + 050h]
jmp short loc_76ba50
loc_76ba4e:
mov eax, ecx
loc_76ba50:
mov ecx, dword ptr [eax + 06Ch]
test ecx, ecx
jne short loc_76ba4e
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_76ba63
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
loc_76ba63:
mov edx, dword ptr [esp + 8]
test edx, edx
je short loc_76ba7d
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
cmp ecx, eax
jb short loc_76ba7a
sub ecx, eax
mov dword ptr [edx], ecx
jmp short loc_76ba7d
loc_76ba7a:
and dword ptr [edx], 0
loc_76ba7d:
xor eax, eax
ret 8
.text ends
end
