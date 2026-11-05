.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ColBox__copyFrom
.text segment byte public use32 'CODE'
ColBox__copyFrom:
push esi
mov eax, ecx
mov ecx, dword ptr [esp + 8]
push edi
mov edx, ecx
mov edi, dword ptr [edx]
mov esi, eax
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
lea edx, [ecx + 0Ch]
mov edi, dword ptr [edx]
lea esi, [eax + 0Ch]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
add ecx, 018h
mov si, word ptr [ecx]
lea edx, [eax + 018h]
mov word ptr [edx], si
mov cl, byte ptr [ecx + 2]
pop edi
mov byte ptr [edx + 2], cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
