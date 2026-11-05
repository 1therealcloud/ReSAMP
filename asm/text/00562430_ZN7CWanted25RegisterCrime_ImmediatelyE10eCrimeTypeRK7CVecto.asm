.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted11AddCrimeToQE10eCrimeTypeiRK7CVectorbb:near
extern _ZN7CWanted14ReportCrimeNowE10eCrimeTypeRK7CVectorb:near
public _ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb
public loc_56245f
.text segment byte public use32 'CODE'
_ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb:
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr [esp + 020h]
push edi
push 1
push ebx
push eax
push ebp
mov esi, ecx
call near ptr _ZN7CWanted11AddCrimeToQE10eCrimeTypeiRK7CVectorbb
test al, al
jne short loc_56245f
push edi
push ebx
push ebp
mov ecx, esi
call near ptr _ZN7CWanted14ReportCrimeNowE10eCrimeTypeRK7CVectorb
loc_56245f:
pop edi
pop esi
pop ebp
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
