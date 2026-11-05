.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IdentityMatrix:byte
extern unk_c97c70:byte
public _RwD3D9GetTransform
public loc_7fa514
public loc_7fa516
.text segment byte public use32 'CODE'
_RwD3D9GetTransform:
push ebp
mov ebp, esp
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
je short loc_7fa516
mov eax, dword ptr [ebp + 8]
mov ecx, 010h
mov esi, dword ptr [eax*4 + unk_c97c70]
test esi, esi
jne short loc_7fa514
mov esi, offset _IdentityMatrix
loc_7fa514:
rep movsd
loc_7fa516:
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
