.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK18CTaskComplexOnFire13CreateSubTaskEi:near
public _ZN18CTaskComplexOnFire17CreateNextSubTaskEP4CPed
public loc_6391cc
public loc_6391dd
.text segment byte public use32 'CODE'
_ZN18CTaskComplexOnFire17CreateNextSubTaskEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0D9h
je short loc_6391cc
cmp eax, 038Fh
jne short loc_6391dd
loc_6391cc:
push 0516h
mov ecx, esi
call near ptr _ZNK18CTaskComplexOnFire13CreateSubTaskEi
pop edi
pop esi
ret 4
loc_6391dd:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
