.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CTaskComplexSequence18CreateFirstSubTaskEP4CPed
public loc_638a70
.text segment byte public use32 'CODE'
_ZN20CTaskComplexSequence18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx + eax*4 + 010h]
test ecx, ecx
jne short loc_638a70
xor eax, eax
ret 4
loc_638a70:
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
