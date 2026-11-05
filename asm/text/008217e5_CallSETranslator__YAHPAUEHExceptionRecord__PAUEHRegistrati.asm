.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?TranslatorGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUTranslatorGuardRN@@PAX2@Z:near
extern __getptd:near
public ?_CallSETranslator@@YAHPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAX2PBU_s_FuncInfo@@H1@Z
public $ExceptionContinuation$17963
public loc_821885
public loc_82188e
.text segment byte public use32 'CODE'
?_CallSETranslator@@YAHPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAX2PBU_s_FuncInfo@@H1@Z:
push ebp
mov ebp, esp
sub esp, 034h
push ebx
and dword ptr [ebp - 028h], 0
mov dword ptr [ebp - 024h], offset ?TranslatorGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUTranslatorGuardRN@@PAX2@Z
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp + 01Ch]
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [ebp + 020h]
mov dword ptr [ebp - 014h], eax
and dword ptr [ebp - 010h], 0
and dword ptr [ebp - 0Ch], 0
and dword ptr [ebp - 8], 0
and dword ptr [ebp - 4], 0
mov dword ptr [ebp - 010h], offset $ExceptionContinuation$17963
mov dword ptr [ebp - 0Ch], esp
mov dword ptr [ebp - 8], ebp
mov eax, dword ptr fs:[0]
mov dword ptr [ebp - 028h], eax
lea eax, [ebp - 028h]
mov dword ptr fs:[0], eax
mov dword ptr [ebp - 034h], 1
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 02Ch], eax
lea eax, [ebp - 030h]
push eax
mov eax, dword ptr [ebp + 8]
push dword ptr [eax]
call near ptr __getptd
call dword ptr [eax + 074h]
pop ecx
pop ecx
and dword ptr [ebp - 034h], 0
$ExceptionContinuation$17963:
cmp dword ptr [ebp - 4], 0
je short loc_821885
mov ebx, dword ptr fs:[0]
mov eax, dword ptr [ebx]
mov ebx, dword ptr [ebp - 028h]
mov dword ptr [ebx], eax
mov dword ptr fs:[0], ebx
jmp short loc_82188e
loc_821885:
mov eax, dword ptr [ebp - 028h]
mov dword ptr fs:[0], eax
loc_82188e:
mov eax, dword ptr [ebp - 034h]
pop ebx
leave
ret
.text ends
end
