.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_669fb0
public loc_669fca
public loc_669fe3
.text segment byte public use32 'CODE'
sub_669fb0:
mov al, byte ptr [ecx + 030h]
test al, al
je short loc_669fe3
mov al, byte ptr [ecx + 031h]
test al, al
je short loc_669fca
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 028h], eax
mov byte ptr [ecx + 031h], 0
loc_669fca:
mov eax, dword ptr [ecx + 028h]
mov edx, dword ptr [ecx + 02Ch]
add edx, eax
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], edx
sbb al, al
inc al
test al, al
je short loc_669fe3
mov al, 1
ret
loc_669fe3:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
