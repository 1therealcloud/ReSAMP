.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RtlUnwind:near
public unknown_libname_30
public unknown_libname_31
.text segment byte public use32 'CODE'
unknown_libname_30:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
push edi
mov esi, dword ptr fs:[0]
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 8], offset unknown_libname_31
push 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 8]
push dword ptr [ebp + 8]
call near ptr RtlUnwind
unknown_libname_31:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 4]
and eax, 0FFFFFFFDh
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx + 4], eax
mov edi, dword ptr fs:[0]
mov ebx, dword ptr [ebp - 4]
mov dword ptr [ebx], edi
mov dword ptr fs:[0], ebx
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
