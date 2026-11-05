.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CatchGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUCatchGuardRN@@PAX2@Z:near
extern unknown_libname_41:near
public ?_CallCatchBlock2@@YAPAXPAUEHRegistrationNode@@PBU_s_FuncInfo@@PAXHK@Z
.text segment byte public use32 'CODE'
?_CallCatchBlock2@@YAPAXPAUEHRegistrationNode@@PBU_s_FuncInfo@@PAXHK@Z:
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr [ebp + 0Ch]
and dword ptr [ebp - 014h], 0
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 014h]
inc eax
mov dword ptr [ebp - 010h], offset ?CatchGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUCatchGuardRN@@PAX2@Z
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr fs:[0]
mov dword ptr [ebp - 014h], eax
lea eax, [ebp - 014h]
mov dword ptr fs:[0], eax
push dword ptr [ebp + 018h]
push ecx
push dword ptr [ebp + 010h]
call near ptr unknown_libname_41
mov ecx, eax
mov eax, dword ptr [ebp - 014h]
mov dword ptr fs:[0], eax
mov eax, ecx
leave
ret
.text ends
end
