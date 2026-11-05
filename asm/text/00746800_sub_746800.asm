.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentThread@0:byte
extern _sub_7467D0:near
extern unk_8d6214:byte
public _sub_746800
public loc_746815
public loc_746848
.text segment byte public use32 'CODE'
_sub_746800:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
mov dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 8], 0
loc_746815:
push eax
push ebx
mov eax, offset loc_746815
lea ebx, [ebp - 0Ch]
mov dword ptr [ebx], eax
pop ebx
pop eax
cmp dword ptr ds:[unk_8d6214], 0
je short loc_746848
push eax
push ebx
push ecx
lea ebx, ds:[unk_8d6214]
mov eax, 0937502A4h
mov ecx, 0CC2F0AB3h
call dword ptr ds:[__imp__GetCurrentThread@0]
pop ecx
pop ebx
pop eax
loc_746848:
push eax
push ebx
mov eax, offset loc_746848
lea ebx, [ebp - 8]
mov dword ptr [ebx], eax
pop ebx
pop eax
mov eax, dword ptr [ebp - 8]
push eax
mov ecx, dword ptr [ebp - 0Ch]
push ecx
call near ptr _sub_7467D0
add esp, 8
mov dword ptr [ebp - 4], eax
pop ebx
mov esp, ebp
pop ebp
ret
db 0CCh,0CCh
.text ends
end
