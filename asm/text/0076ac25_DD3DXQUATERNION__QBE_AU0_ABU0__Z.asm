.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXQuaternionMultiply@12:near
public ??DD3DXQUATERNION@@QBE?AU0@ABU0@@Z
.text segment byte public use32 'CODE'
??DD3DXQUATERNION@@QBE?AU0@ABU0@@Z:
push ebp
mov ebp, esp
sub esp, 010h
push esi
push edi
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 010h]
push ecx
push eax
call near ptr _D3DXQuaternionMultiply@12
mov eax, dword ptr [ebp + 8]
lea esi, [ebp - 010h]
mov edi, eax
movsd
movsd
movsd
movsd
pop edi
pop esi
leave
ret 8
.text ends
end
