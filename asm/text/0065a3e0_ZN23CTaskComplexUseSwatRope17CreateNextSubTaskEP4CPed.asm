.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed:near
public _ZN23CTaskComplexUseSwatRope17CreateNextSubTaskEP4CPed
public loc_65a417
public loc_65a42d
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRope17CreateNextSubTaskEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0C8h
je short loc_65a417
sub eax, 2
je short loc_65a417
sub eax, 0DDh
jne short loc_65a42d
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0CAh
mov ecx, esi
call near ptr _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65a417:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_65a42d:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
