.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera19TakeControlNoEntityERK7CVectorsi
public loc_50c8c7
public loc_50c908
.text segment byte public use32 'CODE'
_ZN7CCamera19TakeControlNoEntityERK7CVectorsi:
mov eax, dword ptr [esp + 0Ch]
cmp eax, 2
push esi
mov edx, 1
jne short loc_50c8c7
cmp dword ptr [ecx + 0B0h], edx
je short loc_50c908
loc_50c8c7:
mov esi, dword ptr [esp + 8]
mov dword ptr [ecx + 0B0h], eax
push edi
mov byte ptr [ecx + 02Ch], dl
mov word ptr [ecx + 0C38h], 0Fh
mov byte ptr [ecx + 02Bh], 0
mov edi, dword ptr [esi]
lea eax, [ecx + 0860h]
mov dword ptr [eax], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [eax + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [eax + 8], esi
mov ax, word ptr [esp + 010h]
mov word ptr [ecx + 0C3Ch], ax
mov byte ptr [ecx + 032h], dl
pop edi
loc_50c908:
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
