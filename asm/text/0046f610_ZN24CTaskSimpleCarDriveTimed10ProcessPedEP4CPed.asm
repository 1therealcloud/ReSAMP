.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDrive10ProcessPedEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN24CTaskSimpleCarDriveTimed10ProcessPedEP4CPed
public loc_46f631
public loc_46f644
public loc_46f65f
.text segment byte public use32 'CODE'
_ZN24CTaskSimpleCarDriveTimed10ProcessPedEP4CPed:
mov al, byte ptr [ecx + 06Ch]
test al, al
jne short loc_46f631
mov eax, dword ptr [ecx + 060h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 064h], edx
mov dword ptr [ecx + 068h], eax
mov byte ptr [ecx + 06Ch], 1
mov al, byte ptr [ecx + 06Ch]
test al, al
je short loc_46f65f
loc_46f631:
mov al, byte ptr [ecx + 06Dh]
test al, al
je short loc_46f644
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 064h], eax
mov byte ptr [ecx + 06Dh], 0
loc_46f644:
mov eax, dword ptr [ecx + 064h]
mov edx, dword ptr [ecx + 068h]
add edx, eax
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], edx
sbb al, al
inc al
test al, al
je short loc_46f65f
mov al, 1
ret 4
loc_46f65f:
jmp near ptr _ZN19CTaskSimpleCarDrive10ProcessPedEP4CPed
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
