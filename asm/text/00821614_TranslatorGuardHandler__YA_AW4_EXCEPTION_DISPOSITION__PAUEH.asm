.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___InternalCxxFrameHandler:near
extern unknown_libname_30:near
public ?TranslatorGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUTranslatorGuardRN@@PAX2@Z
public loc_821635
public loc_821673
public loc_821682
.text segment byte public use32 'CODE'
?TranslatorGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUTranslatorGuardRN@@PAX2@Z:
push ebp
mov ebp, esp
push ebx
cld
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
and eax, 066h
test eax, eax
je short loc_821635
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 024h], 1
xor eax, eax
inc eax
jmp short loc_821682
loc_821635:
push 1
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 014h]
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 010h]
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 8]
push 0
push dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 0Ch]
push dword ptr [ebp + 8]
call near ptr ___InternalCxxFrameHandler
add esp, 020h
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [eax + 024h], 0
jne short loc_821673
push dword ptr [ebp + 8]
push dword ptr [ebp + 0Ch]
call near ptr unknown_libname_30
loc_821673:
mov ebx, dword ptr [ebp + 0Ch]
mov esp, dword ptr [ebx + 01Ch]
mov ebp, dword ptr [ebx + 020h]
jmp dword ptr [ebx + 018h]
xor eax, eax
inc eax
loc_821682:
pop ebx
pop ebp
ret
.text ends
end
