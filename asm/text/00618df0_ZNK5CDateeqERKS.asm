.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK5CDateeqERKS_
public loc_618e27
.text segment byte public use32 'CODE'
_ZNK5CDateeqERKS_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 014h]
cmp edx, dword ptr [eax + 014h]
jne short loc_618e27
mov edx, dword ptr [ecx + 010h]
cmp edx, dword ptr [eax + 010h]
jne short loc_618e27
mov edx, dword ptr [ecx + 0Ch]
cmp edx, dword ptr [eax + 0Ch]
jne short loc_618e27
mov edx, dword ptr [ecx + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_618e27
mov edx, dword ptr [ecx + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_618e27
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [eax]
jne short loc_618e27
mov al, 1
ret 4
loc_618e27:
xor al, al
ret 4
db 090h,090h,090h,090h
.text ends
end
