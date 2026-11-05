.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CFragmentInfo@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CFragmentInfo@D3DXShader@@QAE@XZ:
push edi
mov edx, ecx
push 7
xor eax, eax
pop ecx
push 7
mov edi, edx
rep stosd
pop ecx
lea edi, [edx + 01Ch]
rep stosd
push 7
pop ecx
lea edi, [edx + 038h]
rep stosd
mov dword ptr [edx + 054h], eax
mov dword ptr [edx + 060h], eax
mov dword ptr [edx + 058h], eax
mov dword ptr [edx + 05Ch], eax
mov eax, edx
pop edi
ret
.text ends
end
