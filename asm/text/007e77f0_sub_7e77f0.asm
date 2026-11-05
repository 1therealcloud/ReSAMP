.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e0ed8:byte
extern unk_8e0eec:byte
extern unk_8e0f00:byte
public sub_7e77f0
public loc_7e7857
public loc_7e7867
public loc_7e7877
.text segment byte public use32 'CODE'
sub_7e77f0:
mov eax, dword ptr [esp + 4]
push ebx
push esi
push edi
lea ecx, [eax + 08Ch]
lea esi, [eax + 0980h]
lea ebx, [eax + 0A74h]
xor edi, edi
mov dword ptr [eax + 0B10h], ecx
mov dword ptr [eax + 0B18h], offset unk_8e0ed8
mov dword ptr [eax + 0B1Ch], esi
mov dword ptr [eax + 0B24h], offset unk_8e0eec
mov dword ptr [eax + 0B28h], ebx
mov dword ptr [eax + 0B30h], offset unk_8e0f00
mov word ptr [eax + 016B0h], di
mov dword ptr [eax + 016B4h], edi
mov dword ptr [eax + 016ACh], 8
mov edx, 011Eh
loc_7e7857:
mov word ptr [ecx], di
add ecx, 4
dec edx
jne short loc_7e7857
mov ecx, esi
mov edx, 01Eh
loc_7e7867:
mov word ptr [ecx], di
add ecx, 4
dec edx
jne short loc_7e7867
mov ecx, ebx
mov edx, 013h
loc_7e7877:
mov word ptr [ecx], di
add ecx, 4
dec edx
jne short loc_7e7877
mov dword ptr [eax + 016A4h], edi
mov dword ptr [eax + 016A0h], edi
mov dword ptr [eax + 016A8h], edi
mov dword ptr [eax + 01698h], edi
pop edi
pop esi
mov word ptr [eax + 048Ch], 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
