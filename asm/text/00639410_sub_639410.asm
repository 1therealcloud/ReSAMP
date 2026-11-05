.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_639410
public loc_63942c
public loc_639442
.text segment byte public use32 'CODE'
sub_639410:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [ecx + eax*4 + 8]
mov ecx, dword ptr [eax + 054h]
test ecx, ecx
jne short loc_639442
cmp dword ptr [eax + 8], -1
jne short loc_63942c
mov dword ptr [eax + 8], 0
loc_63942c:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 8]
add edx, ecx
mov dword ptr [eax + 048h], edx
mov dword ptr [eax + 054h], 1
loc_639442:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
