.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033F5:near
public _sub_403D07
public loc_403d37
.text segment byte public use32 'CODE'
_sub_403D07:
push ebp
mov ebp, esp
push eax
push ebx
push ecx
push edx
push edi
push esi
mov esi, dword ptr [ebp + 01Ch]
mov edi, dword ptr [esi]
mov ebx, 0
mov ebx, dword ptr [ebp + 8]
mov bh, bl
mov bl, 0
add ebx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 014h]
mov edx, dword ptr [ebp + 018h]
cmp bh, 032h
jb short loc_403d37
mov esi, dword ptr [ebp + 028h]
mov eax, dword ptr [esi]
loc_403d37:
mov esi, dword ptr [ebp + 020h]
mov esi, dword ptr [esi]
push ebp
call near ptr _sub_4033F5
pop ebp
mov edi, dword ptr [ebp + 01Ch]
mov dword ptr [edi], eax
mov edi, dword ptr [ebp + 020h]
mov dword ptr [edi], ebx
mov edi, dword ptr [ebp + 024h]
mov dword ptr [edi], ecx
mov edi, dword ptr [ebp + 028h]
mov dword ptr [edi], edx
pop esi
pop edi
pop edx
pop ecx
pop ebx
pop eax
pop ebp
ret
db 0CCh
.text ends
end
