.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __NLG_Notify1:near
public unknown_libname_41
public unknown_libname_42
public loc_827ddf
.text segment byte public use32 'CODE'
unknown_libname_41:
push ebp
mov ebp, esp
sub esp, 4
push ebx
push ecx
mov eax, dword ptr [ebp + 0Ch]
add eax, 0Ch
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 8]
push ebp
push dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 010h]
mov ebp, dword ptr [ebp - 4]
call near ptr __NLG_Notify1
push esi
push edi
call eax
unknown_libname_42:
pop edi
pop esi
mov ebx, ebp
pop ebp
mov ecx, dword ptr [ebp + 010h]
push ebp
mov ebp, ebx
cmp ecx, 0100h
jne short loc_827ddf
mov ecx, 2
loc_827ddf:
push ecx
call near ptr __NLG_Notify1
pop ebp
pop ecx
pop ebx
leave
ret 0Ch
.text ends
end
