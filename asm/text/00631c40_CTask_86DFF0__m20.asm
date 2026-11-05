.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_631B60:near
public CTask_86DFF0__m20
public loc_631c72
public loc_631c88
.text segment byte public use32 'CODE'
CTask_86DFF0__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0190h
je short loc_631c72
cmp eax, 0386h
jne short loc_631c88
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0190h
mov ecx, esi
call near ptr dummy_631B60
pop edi
pop esi
ret 4
loc_631c72:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr dummy_631B60
pop edi
pop esi
ret 4
loc_631c88:
mov eax, edi
pop edi
pop esi
ret 4
db 090h
.text ends
end
