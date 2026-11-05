.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_5e1950
public loc_5e1960
public loc_5e19a2
public loc_5e19b1
public loc_5e19c3
public loc_5e19d5
public loc_5e19e5
public loc_5e19f2
.text segment byte public use32 'CODE'
sub_5e1950:
test byte ptr [ecx + 046Ch], 4
je near ptr loc_5e19f2
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5e1960:
mov edx, dword ptr [ecx + 0470h]
mov eax, dword ptr [ecx + 046Ch]
and edx, 0FFFFF7FFh
and eax, 0FFFFFFFBh
mov dword ptr [ecx + 0470h], edx
mov edx, dword ptr [ecx + 0530h]
or eax, 8
cmp edx, 032h
mov dword ptr [ecx + 046Ch], eax
je short loc_5e19a2
cmp edx, 03Ah
je short loc_5e19a2
test eax, 04000000h
jne short loc_5e19a2
and dword ptr [ecx + 0528h], 0FFFFFFFDh
loc_5e19a2:
mov eax, dword ptr [ecx + 0598h]
test eax, eax
je short loc_5e19b1
cmp eax, 1
jne short loc_5e19c3
loc_5e19b1:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 07D0h
mov dword ptr [ecx + 0748h], eax
jmp short loc_5e19d5
loc_5e19c3:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 0FA0h
mov dword ptr [ecx + 0748h], edx
loc_5e19d5:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 3
je short loc_5e19e5
cmp eax, 2
jne short loc_5e19f2
loc_5e19e5:
test byte ptr [ecx + 046Ch], 4
jne near ptr loc_5e1960
loc_5e19f2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
