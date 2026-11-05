.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_65E710
public loc_65e727
public loc_65e72c
.text segment byte public use32 'CODE'
dummy_65E710:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax + 022h]
sub eax, 067h
je short loc_65e727
sub eax, 2
mov eax, 012Ch
jne short loc_65e72c
loc_65e727:
mov eax, 012Eh
loc_65e72c:
ret
db 090h,090h,090h
.text ends
end
