.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_421050
public loc_421076
public loc_4210b5
.text segment byte public use32 'CODE'
sub_421050:
mov al, byte ptr [ecx + 0180h]
test al, al
je short loc_4210b5
mov al, byte ptr [ecx + 0181h]
test al, al
je short loc_421076
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 0178h], eax
mov byte ptr [ecx + 0181h], 0
loc_421076:
mov edx, dword ptr [ecx + 0178h]
mov eax, dword ptr [ecx + 017Ch]
add eax, edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, eax
sbb al, al
inc al
test al, al
je short loc_4210b5
mov dword ptr [ecx + 0178h], edx
mov dl, byte ptr [esp + 4]
mov dword ptr [ecx + 017Ch], 0BB8h
mov byte ptr [ecx + 0180h], 1
add byte ptr [ecx + 0174h], dl
loc_4210b5:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
