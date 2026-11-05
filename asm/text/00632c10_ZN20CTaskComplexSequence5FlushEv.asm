.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CTaskComplexSequence5FlushEv
public loc_632c20
public loc_632c2c
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequence5FlushEv:
push ebx
push esi
mov ebx, ecx
push edi
lea esi, [ebx + 010h]
mov edi, 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_632c20:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_632c2c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_632c2c:
mov dword ptr [esi], 0
add esi, 4
dec edi
jne short loc_632c20
pop edi
pop esi
mov dword ptr [ebx + 0Ch], 0
mov dword ptr [ebx + 030h], 0
mov dword ptr [ebx + 034h], 0
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
