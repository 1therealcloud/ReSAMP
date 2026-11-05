.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_86DB48__m18
public loc_63945c
public loc_639470
public loc_639484
.text segment byte public use32 'CODE'
CTask_86DB48__m18:
cmp dword ptr [esp + 8], 2
jne short loc_63945c
mov al, 1
ret 0Ch
loc_63945c:
mov eax, dword ptr [ecx + 054h]
test eax, eax
jne short loc_639484
cmp dword ptr [ecx + 8], -1
jne short loc_639470
mov dword ptr [ecx + 8], 0
loc_639470:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0FAh
mov dword ptr [ecx + 048h], eax
mov dword ptr [ecx + 054h], 1
loc_639484:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
