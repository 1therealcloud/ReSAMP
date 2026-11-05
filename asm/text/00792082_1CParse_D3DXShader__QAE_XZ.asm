.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??1CParse@D3DXShader@@QAE@XZ
public loc_792092
public loc_79209f
public loc_7920ad
.text segment byte public use32 'CODE'
??1CParse@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_792092
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_792092:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_79209f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79209f:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
pop esi
je short loc_7920ad
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7920ad:
ret
.text ends
end
