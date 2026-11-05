.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_420FF0
public loc_42100a
public loc_421036
.text segment byte public use32 'CODE'
_sub_420FF0:
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_421036
mov al, byte ptr [ecx + 0Dh]
test al, al
je short loc_42100a
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 4], eax
mov byte ptr [ecx + 0Dh], 0
loc_42100a:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [ecx + 8]
add eax, edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, eax
sbb al, al
inc al
test al, al
je short loc_421036
mov dword ptr [ecx + 4], edx
mov dl, byte ptr [esp + 4]
mov dword ptr [ecx + 8], 0BB8h
mov byte ptr [ecx + 0Ch], 1
add byte ptr [ecx], dl
loc_421036:
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
