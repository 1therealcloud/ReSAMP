.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted11AddCrimeToQE10eCrimeTypeiRK7CVectorbb:near
public _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb
.text segment byte public use32 'CODE'
_ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
push eax
mov eax, dword ptr [esp + 010h]
push 0
push edx
mov edx, dword ptr [esp + 010h]
push eax
push edx
call near ptr _ZN7CWanted11AddCrimeToQE10eCrimeTypeiRK7CVectorbb
ret 010h
db 090h,090h
.text ends
end
