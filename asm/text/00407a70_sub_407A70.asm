.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_533050:near
public _sub_407A70
public loc_407a86
public loc_407a9c
public loc_407aab
public loc_407ab2
.text segment byte public use32 'CODE'
_sub_407A70:
mov eax, dword ptr [esp + 4]
push edi
mov edi, dword ptr [eax]
test edi, edi
je short loc_407ab2
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
loc_407a86:
test ebx, ebx
mov esi, dword ptr [edi]
mov edi, dword ptr [edi + 4]
jl short loc_407a9c
push ebp
push ebx
mov ecx, esi
call near ptr _sub_533050
test al, al
je short loc_407aab
loc_407a9c:
mov eax, dword ptr [esi + 01Ch]
test ah, 024h
jne short loc_407aab
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
loc_407aab:
test edi, edi
jne short loc_407a86
pop esi
pop ebp
pop ebx
loc_407ab2:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
